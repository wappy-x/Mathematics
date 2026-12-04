# The Schreier-Sims algorithm -- the check behind the card.  Nothing is imported.
# Points are numbered from 1.  A permutation is a tuple p with p[x] the image of
# x (slot 0 unused).  Products run right to left: mul(a, b) does b first, then a.
def mul(a, b): return tuple(a[x] for x in b)
def inv(a):
    r = [0] * len(a)
    for x, y in enumerate(a): r[y] = x
    return tuple(r)
def perm(n, *cycles):                       # build a permutation from its cycles
    p = list(range(n + 1))
    for c in cycles:
        for i, x in enumerate(c): p[x] = c[(i + 1) % len(c)]
    return tuple(p)
def show(p):                                # cycle notation, fixed points left out
    seen, out = set(), ""
    for x in range(1, len(p)):
        if x in seen or p[x] == x: continue
        c, y = [], x
        while y not in seen: seen.add(y); c.append(str(y)); y = p[y]
        out += "(" + " ".join(c) + ")"
    return out or "()"
def levels_of(base, T):                     # per base point: orbit -> coset representative
    L = []
    for i, b in enumerate(base):
        S = [t for t in T if all(t[c] == c for c in base[:i])]
        u, queue = {b: tuple(range(len(T[0])))}, [b]
        for x in queue:                     # breadth first, in the order found
            for s in S:
                if s[x] not in u: u[s[x]] = mul(s, u[x]); queue.append(s[x])
        L.append((b, S, u))
    return L
def sift(g, L, start=0, trace=None):        # divide out one base point at a time
    for i in range(start, len(L)):
        b, S, u = L[i]
        x = g[b]
        if x not in u: return g, i
        if trace is not None: trace.append((b, x, show(u[x]), show(mul(inv(u[x]), g))))
        g = mul(inv(u[x]), g)
    return g, len(L)
def schreier_sims(gens):
    e, base, T = tuple(range(len(gens[0]))), [], []
    def add(g):
        T.append(g)
        if all(g[c] == c for c in base): base.append(next(x for x in range(1, len(g)) if g[x] != x))
    for g in gens:
        if g != e: add(g)
    i, L, tests = len(base) - 1, levels_of(base, T), 0
    while i >= 0:                           # check levels from the bottom up
        b, S, u, found = *L[i], None
        for x in u:
            for s in S:                     # Schreier generator: back to b along the tree
                h = mul(inv(u[s[x]]), mul(s, u[x])); tests += 1
                r, j = sift(h, L, i + 1)
                if r != e: found = (r, j); break
            if found: break
        if found: add(found[0]); L = levels_of(base, T); i = found[1]
        else: i -= 1
    return base, T, L, tests
def order(L):
    n = 1
    for b, S, u in L: n *= len(u)
    return n
def closure(gens):                          # brute force: every product of generators
    e = tuple(range(len(gens[0]))); seen, queue = {e}, [e]
    for g in queue:
        for s in gens:
            h = mul(s, g)
            if h not in seen: seen.add(h); queue.append(h)
    return seen
def naive_order(gens, base):                # mistake: keep only given generators fixing the base
    n = 1
    for i, b in enumerate(base):
        S = [g for g in gens if all(g[c] == c for c in base[:i])]
        orb, reach = {b}, [b]
        for x in reach:
            for s in S:
                if s[x] not in orb: orb.add(s[x]); reach.append(s[x])
        n *= len(orb)
    return n
def yn(c): return "yes" if c else "no"
v, h = perm(6, (3, 6, 4, 5)), perm(6, (1, 3, 2, 4))   # faces U1 D2 F3 B4 L5 R6
mirror = perm(6, (1, 2))
base, T, L, tests = schreier_sims([h, v])      # base: faces 1, then 3
G = closure([h, v])
print(f"cube: v = {show(v)}, h = {show(h)}; base {base}")
for bp, S, u in L:
    print(f"level base point {bp}: orbit {list(u)} of length {len(u)}, strong generators used {len(S)}")
    print("  coset representatives: " + ", ".join(f"{x}:{show(u[x])}" for x in u))
b1, S1, u1 = L[0]
sch = [mul(inv(u1[s[x]]), mul(s, u1[x])) for x in u1 for s in S1]
print(f"Schreier generators at face 1: {len(sch)} pairs; the distinct ones: {sorted({show(g) for g in sch})}")
print(f"  face 6 with h: u_6 = {show(u1[6])}, h(6) = {h[6]}, u_6^-1 h u_6 = {show(mul(inv(u1[6]), mul(h, u1[6])))}")
print(f"strong generating set: {[show(t) for t in T]}; Schreier generators sifted: {tests}")
print(f"order by orbit lengths: {' x '.join(str(len(u)) for _, _, u in L)} = {order(L)}")
print(f"order by listing every product of v and h: {len(G)}")
stab1 = [g for g in G if g[1] == 1]
print(f"brute force: orbit of face 1 has {len({g[1] for g in G})} faces; {len(stab1)} rotations fix face 1, "
      f"moving face 3 to {sorted({g[3] for g in stab1})}; {sum(g[3] == 3 for g in stab1)} fix faces 1 and 3")
for name, g in (("mirror swap", mirror), ("rotation h v", mul(h, v))):
    trace = []
    r, j = sift(g, L, 0, trace)
    print(f"sift the {name} {show(g)}:")
    for bp, x, ux, rest in trace: print(f"  face {bp} goes to {x}; undo u_{x} = {ux}; left with {rest}")
    print(f"  residue {show(r)}: member {yn(r == tuple(range(7)))}; brute force says {yn(g in G)}")
full_base, _, fullL, _ = schreier_sims([h, v, mirror])
print(f"with the mirror added: {' x '.join(str(len(u)) for _, _, u in fullL)} = {order(fullL)}; "
      f"by listing {len(closure([h, v, mirror]))}")
r, _ = sift(mirror, L)
print(f"mistake 1, orbits in the whole group: face 1 has {len({g[1] for g in G})}, face 3 has "
      f"{len({g[3] for g in G})}: 6 x 6 = {len({g[1] for g in G}) * len({g[3] for g in G})}, not 24")
print(f"mistake 2, base [3, 1] keeping only given generators that fix face 3: {naive_order([h, v], [3, 1])}; "
      f"with Schreier generators: {order(schreier_sims([v, h])[2])}")
print(f"mistake 3, residue {show(r)} fixes faces 1 and 3, so a base-point test says member: "
      f"{yn(all(r[c] == c for c in base))}; it is not the identity")
house = []
for name, gs in (("S4", [perm(4, (1, 2, 3, 4)), perm(4, (1, 2))]), ("A5", [perm(5, (1, 2, 3)), perm(5, (1, 2, 3, 4, 5))])):
    house.append((order(schreier_sims(gs)[2]), len(closure(gs))))
    print(f"house example, {name} from {' and '.join(show(g) for g in gs)}: order {house[-1][0]}, by listing {house[-1][1]}")
rub = [perm(48, (1, 3, 8, 6), (2, 5, 7, 4), (9, 33, 25, 17), (10, 34, 26, 18), (11, 35, 27, 19)),
       perm(48, (9, 11, 16, 14), (10, 13, 15, 12), (1, 17, 41, 40), (4, 20, 44, 37), (6, 22, 46, 35)),
       perm(48, (17, 19, 24, 22), (18, 21, 23, 20), (6, 25, 43, 16), (7, 28, 42, 13), (8, 30, 41, 11)),
       perm(48, (25, 27, 32, 30), (26, 29, 31, 28), (3, 38, 43, 19), (5, 36, 45, 21), (8, 33, 48, 24)),
       perm(48, (33, 35, 40, 38), (34, 37, 39, 36), (3, 9, 46, 32), (2, 12, 47, 29), (1, 14, 48, 27)),
       perm(48, (41, 43, 48, 46), (42, 45, 47, 44), (14, 22, 30, 38), (15, 23, 31, 39), (16, 24, 32, 40))]
rbase, rT, rL, rtests = schreier_sims(rub)
fact = lambda k: k * fact(k - 1) if k else 1
loose = fact(8) * 3**8 * fact(12) * 2**12
print(f"Rubik's cube, {len(rub)} face turns on {len(rub[0]) - 1} stickers: base of {len(rbase)} stickers,\n  {len(rT)} strong generators, {rtests} Schreier generators sifted")
print(f"  orbit lengths {[len(u) for _, _, u in rL]}")
print(f"  order {order(rL):,}; by counting pieces 8! 3^7 12! 2^11 / 2 = {fact(8) * 3**7 * fact(12) * 2**11 // 2:,}")
print(f"mistake 4, every corner and edge placement taken as reachable: {loose:,}, {loose // order(rL)} times too many")
assert set(sch) == {g for g in G if g[1] == 1}                     # Schreier's lemma, against listing
assert order(L) == len(G) == 24 and [len(u) for _, _, u in L] == [6, 4]        # algorithm against listing
assert sift(mirror, L)[0] != tuple(range(7)) and mirror not in G                  # membership, two roads
assert sift(mul(h, v), L)[0] == tuple(range(7)) and mul(h, v) in G
assert order(fullL) == len(closure([h, v, mirror])) == 48
assert house == [(24, 24), (60, 60)]
assert order(rL) == fact(8) * 3**7 * fact(12) * 2**11 // 2                        # against the piece count
print("ALL CHECKS PASS")

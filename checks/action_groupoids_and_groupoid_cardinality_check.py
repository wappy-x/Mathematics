# Action groupoids -- the check behind the card.  Nothing is imported.  A group G
# acting on a set X gives the action groupoid X//G: one object per member of X and
# one arrow g: x -> g.x for every pair (g, x).  Road one builds the arrows, finds
# the components and counts the arrows from each object to itself; road two is the
# closed form |X| / |G|.  Fractions stay exact as (numerator, denominator) pairs.
def gcd(a, b):
    while b: a, b = b, a % b
    return a
def frac(n, d): g = gcd(n, d); return (n // g, d // g)
def add(p, q): return frac(p[0] * q[1] + q[0] * p[1], p[1] * q[1])
def show(p): return f"{p[0]}/{p[1]}" if p[1] > 1 else str(p[0])
def total(ws):
    s = (0, 1)
    for w in ws: s = add(s, w)
    return s
def perms(items):                  # every ordering of a list, in dictionary order
    if not items: return [[]]
    return [[x] + p for x in items for p in perms([y for y in items if y != x])]
def action(n, group):              # the arrows of X//G, written (g, source, target)
    return [(g, x, p[x]) for g, p in enumerate(group) for x in range(n)]
def groupoid(objs, arrows):        # components by search; loops at each object
    comp, comps = {}, []
    for s in objs:
        if s in comp: continue
        comp[s], members, todo = len(comps), [s], [s]
        while todo:
            x = todo.pop()
            for _, a, b in arrows:
                if a == x and b not in comp:
                    comp[b] = comp[s]; members.append(b); todo.append(b)
        comps.append(sorted(members))
    aut = {x: sum(1 for _, a, b in arrows if a == x and b == x) for x in objs}
    return comps, aut
def card(objs, arrows):            # one weight 1/|Aut| per component
    comps, aut = groupoid(objs, arrows)
    return total(frac(1, aut[c[0]]) for c in comps)
def graphs(n):                     # S_n relabelling the graphs on n vertices
    pairs = [(i, j) for i in range(n) for j in range(i + 1, n)]
    def move(p, g):
        return sum(1 << pairs.index(tuple(sorted((p[i], p[j]))))
                   for k, (i, j) in enumerate(pairs) if g >> k & 1)
    return 1 << len(pairs), [[move(p, g) for g in range(1 << len(pairs))]
                             for p in perms(list(range(n)))]

N = "abc"
Z2 = [[0, 1, 2], [1, 0, 2]]        # e leaves every point; s swaps a and b, fixes c
arr = action(3, Z2)
comps, aut = groupoid(range(3), arr)
print(f"Z/2 on a, b, c: objects 3, arrows {len(arr)} = 3 x 2")
print("arrows: " + " ".join(f"{'es'[g]}:{N[a]}->{N[b]}" for g, a, b in arr))
for c in comps:
    print(f"component {', '.join(N[x] for x in c)}: vertex group at {N[c[0]]} of order "
          f"{aut[c[0]]}, weight 1/{aut[c[0]]}")
k = card(range(3), arr)
print(f"cardinality {' + '.join('1/' + str(aut[c[0]]) for c in comps)} = {show(k)}; "
      f"|X| / |G| = 3 / 2 = {show(frac(3, 2))}")
fix = [sum(1 for x in range(3) if p[x] == x) for p in Z2]
print(f"orbit count X/G: {len(comps)} by listing, Burnside ({fix[0]} + {fix[1]}) / 2 = "
      f"{sum(fix) // 2}")
sk = [x for x in range(3) if x != 1]          # keep a and c, drop b
sarr = [t for t in arr if t[1] in sk and t[2] in sk]
print(f"skeleton on a, c: objects 2, arrows {len(sarr)}, cardinality {show(card(sk, sarr))}")
for nm, gp in (("Z/3 turning a, b, c", [[0, 1, 2], [1, 2, 0], [2, 0, 1]]),
               ("Z/2 moving nothing", [[0, 1, 2], [0, 1, 2]])):
    print(f"{nm}: {len(groupoid(range(3), action(3, gp))[0])} class(es), cardinality {show(card(range(3), action(3, gp)))}")
def orders(n):                    # S_n relabelling the n! linear orders of n points
    ps = perms(list(range(n)))
    return action(len(ps), [[ps.index([s[x] for x in q]) for q in ps] for s in ps])
lin = total(card(range(len(perms(list(range(n))))), orders(n)) for n in range(6))
bad = [show(total(frac(1, aut[x]) for x in range(3))),
       show(total(frac(aut[c[0]], 1) for c in comps)), str(len(comps)), show(lin)]
print(f"mistakes: every object {bad[0]}, |Aut| not 1/|Aut| {bad[1]}, orbits {bad[2]}, "
      f"linear orders, sizes 0 to 5, {bad[3]}")
for n in (3, 4):
    m, grp = graphs(n)
    garr = action(m, grp)
    gc, ga = groupoid(range(m), garr)
    gk = card(range(m), garr)
    print(f"graphs on {n} vertices: {m} labelled, {len(grp)} relabellings, {len(gc)} classes")
    print("  class sizes " + " ".join(str(len(c)) for c in gc))
    print("  symmetries  " + " ".join(str(ga[c[0]]) for c in gc))
    print(f"  cardinality {show(gk)}; {m} / {len(grp)} = {show(frac(m, len(grp)))}")
    assert gk == frac(m, len(grp)) and all(len(c) * ga[c[0]] == len(grp) for c in gc)
count = 0
for n in range(1, 6):              # every action of Z/m on a set of n points
    for p in perms(list(range(n))):
        for m in range(1, 7):
            pw = [list(range(n))]
            for _ in range(m - 1): pw.append([p[x] for x in pw[-1]])
            if [p[x] for x in pw[-1]] != list(range(n)): continue
            assert card(range(n), action(n, pw)) == frac(n, m)
            count += 1
print(f"every action of Z/m, m = 1 to 6, on 1 to 5 points: {count} actions, "
      f"cardinality |X|/m in each")
lst = [len(perms(list(range(n)))) for n in range(9)]   # n! by listing bijections
der = [sum(1 for p in perms(list(range(n))) if all(p[i] != i for i in range(n)))
       for n in range(9)]
print("bijections of an n-set, n = 0 to 8: " + " ".join(map(str, lst)))
fl, e, part = [1.0], 0.0, []
for n in range(21):
    if n: fl.append(fl[-1] * n)
    e += 1.0 / fl[n]; part.append(e)
print("cardinality summed to n = 0 .. 6: " + " ".join(f"{x:.6f}" for x in part[:7]))
D, f = [1, 0], 1
for n in range(2, 16): D.append((n - 1) * (D[-1] + D[-2]))
for n in range(1, 16): f *= n
print(f"to n = 20: {e:.12f}; derangement road 15! / D(15) = {f} / {D[15]} = {f / D[15]:.12f}")
sub = 0.0                          # a plain running sum, as in the Rust
for n in range(21):
    for j in range(n + 1): sub += 1.0 / (fl[j] * fl[n - j])
print(f"finite sets with a chosen subset: {sub:.12f}; e x e = {e * e:.12f}")
def rank2(rows, n):                # rank of a matrix over F2, rows as bit masks
    rows, r = rows[:], 0
    for c in range(n):
        piv = [i for i in range(r, n) if rows[i] >> c & 1]
        if not piv: continue
        rows[r], rows[piv[0]] = rows[piv[0]], rows[r]
        for i in range(n):
            if i != r and rows[i] >> c & 1: rows[i] ^= rows[r]
        r += 1
    return r
gl = [1]
for n in range(1, 7):
    g = 1
    for i in range(n): g *= 2 ** n - 2 ** i
    gl.append(g)
gll = [sum(1 for v in range(1 << n * n)
           if rank2([v >> (n * i) & ((1 << n) - 1) for i in range(n)], n) == n)
       for n in range(1, 4)]
print("|GL(n, F2)| by listing, n = 1 to 3: " + " ".join(map(str, gll)) +
      "; by formula, n = 0 to 6: " + " ".join(map(str, gl)))
fv = 0.0
for g in gl: fv += 1.0 / g
print(f"F2 vector spaces, cardinality to n = 6: {fv:.12f}")
assert k == frac(3, 2) and card(sk, sarr) == k and sum(fix) // 2 == len(comps)
assert lst == [int(x) for x in fl[:9]] and der[2:] == D[2:9]
assert abs(e - f / D[15]) < 1e-11 and abs(sub - e * e) < 1e-10
assert gll == gl[1:4]
print("ALL CHECKS PASS")

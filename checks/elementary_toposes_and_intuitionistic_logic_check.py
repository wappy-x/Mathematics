# Elementary toposes -- the check behind the card.  Nothing is imported.
# Sets in two stages: an object is (n0, n1, f), n0 things now, n1 later, f[x] = what thing x is later.
# Truth values Omega: 3 now (0 never, 1/2 only later, 1 from now on), 2 later; later(v) sends 1/2 to 1.
# Roads: subobjects listed directly against maps into Omega; implication by formula, by brute-force
# largest-W search and by Omega's table; exponentials built, then both sides of currying counted.
def functions(n, m):                      # every list of n outputs, each below m
    out = [()]
    for _ in range(n):
        out = [g + (v,) for g in out for v in range(m)]
    return out
def nat(X, Y):                            # all maps X -> Y: a now part and a later part that commute
    return [(a0, a1) for a0 in functions(X[0], Y[0]) for a1 in functions(X[1], Y[1])
            if all(a1[X[2][x]] == Y[2][a0[x]] for x in range(X[0]))]
def times(X, Y):                          # product, computed stage by stage
    return (X[0] * Y[0], X[1] * Y[1], tuple(X[2][i // Y[0]] * Y[1] + Y[2][i % Y[0]] for i in range(X[0] * Y[0])))
def expo(X, Y):                           # Y^X: now, all maps X -> Y; later, all functions on the later sets
    N, L = nat(X, Y), functions(X[1], Y[1])
    return (len(N), len(L), tuple(L.index(a1) for _, a1 in N))
OM = (3, 2, (0, 1, 1))
VN, VL = ["0", "1/2", "1"], ["0", "1"]
X = (3, 4, (0, 1, 2))                     # parcels A, B, C now; A, B, C, D later
NAMES = "ABCD"
FULL = (7, 15)
def subs(X):                              # a subobject: a set now and a set later, closed under f
    return [(u0, u1) for u0 in range(1 << X[0]) for u1 in range(1 << X[1])
            if all(u1 >> X[2][x] & 1 for x in range(X[0]) if u0 >> x & 1)]
def chi(U):                               # the characteristic map: each thing's truth value
    return (tuple(2 if U[0] >> x & 1 else (1 if U[1] >> X[2][x] & 1 else 0) for x in range(X[0])),
            tuple(U[1] >> y & 1 for y in range(X[1])))
def pull(a):                              # pull "true" back along a: the things whose value is 1
    return (sum(1 << x for x in range(X[0]) if a[0][x] == 2), sum(1 << y for y in range(X[1]) if a[1][y] == 1))
def meet(U, V): return (U[0] & V[0], U[1] & V[1])
def join(U, V): return (U[0] | V[0], U[1] | V[1])
def leq(U, V): return meet(U, V) == U
def imp(U, V):                            # road 1: later, not-U or V; now, the same and still so later
    i1 = (~U[1] | V[1]) & FULL[1]
    return (sum(1 << x for x in range(X[0]) if (not U[0] >> x & 1 or V[0] >> x & 1) and i1 >> X[2][x] & 1), i1)
def neg(U): return imp(U, (0, 0))
def hi(a, b, top): return top if a <= b else b       # implication on a chain of truth values
def show(U):
    return "now {" + ", ".join(NAMES[x] for x in range(X[0]) if U[0] >> x & 1) + "}, later {" + \
        ", ".join(NAMES[y] for y in range(X[1]) if U[1] >> y & 1) + "}"
SB = subs(X)
MAPS = nat(X, OM)
hits = [sum(X[2][x] == y for x in range(X[0])) for y in range(X[1])]
formula = 1
for k in hits:
    formula *= 1 + 2 ** k
print("== the topos of sets in two stages: parcels A, B, C now; A, B, C, D later ==")
print(f"Omega: {OM[0]} values now ({', '.join(VN)}), {OM[1]} later; later value of each: "
      + ", ".join(f"{VN[v]} -> {VL[OM[2][v]]}" for v in range(3)))
print(f"subobjects of X listed: {len(SB)}; maps X -> Omega listed: {len(MAPS)}; product formula: {formula}")
cl_ok = sum(pull(chi(U)) == U for U in SB) + sum(chi(pull(a)) == a for a in MAPS)
print(f"pullback of true along chi(U) gives back U: {sum(pull(chi(U)) == U for U in SB)} of {len(SB)}; "
      f"chi(pullback of a) gives back a: {sum(chi(pull(a)) == a for a in MAPS)} of {len(MAPS)}")
S = (0b001, 0b011)                        # delivered: A now; A and B later
print("S = delivered:", show(S))
print("chi(S) now:", ", ".join(f"{NAMES[x]} {VN[chi(S)[0][x]]}" for x in range(3)),
      "| later:", ", ".join(f"{NAMES[y]} {VL[chi(S)[1][y]]}" for y in range(4)))
nS, nnS, em = neg(S), neg(neg(S)), join(S, neg(S))
print("not S (never delivered):", show(nS))
print("not not S:", show(nnS))
print("S or not S:", show(em))
print("== the Heyting algebra of subobjects ==")
brute = {(U, V): max((W for W in SB if leq(meet(W, U), V)), key=lambda W: bin(W[0]).count("1") + bin(W[1]).count("1"))
         for U in SB for V in SB}
by_table = {(U, V): pull((tuple(hi(a, b, 2) for a, b in zip(chi(U)[0], chi(V)[0])),
                          tuple(hi(a, b, 1) for a, b in zip(chi(U)[1], chi(V)[1])))) for U in SB for V in SB}
agree = sum(imp(U, V) == brute[(U, V)] == by_table[(U, V)] for U in SB for V in SB)
largest = sum(all(leq(W, brute[(U, V)]) for W in SB if leq(meet(W, U), V)) for U in SB for V in SB)
print(f"U => V by formula, by largest-W search and by Omega's table agree: {agree} of {len(SB) ** 2} pairs; "
      f"search result above every W: {largest}")
adj = dist = 0
for W in SB:
    for U in SB:
        for V in SB:
            adj += leq(meet(W, U), V) == leq(W, imp(U, V))
            dist += meet(U, join(V, W)) == join(meet(U, V), meet(U, W))
print(f"W and U <= V exactly when W <= (U => V): {adj} of {len(SB) ** 3} triples; meet spreads over join: {dist}")
comp = sum(join(U, neg(U)) == FULL for U in SB)
stable = sum(neg(neg(U)) == U for U in SB)
print(f"subobjects with U or not U = X: {comp} of {len(SB)}; with not not U = U: {stable}")
LATER_ONLY = (0, 4, ())
cl = len(subs(LATER_ONLY))                # complemented: some V meets U in nothing and joins it to the whole
cl_comp = sum(any(meet(U, V) == (0, 0) and join(U, V) == (0, 15) for V in subs(LATER_ONLY)) for U in subs(LATER_ONLY))
print(f"an object with 4 things later and none now: {cl} subobjects, every one complemented")
print("== logic on Omega now ==")
print("p | not p | not not p | p or not p | (not not p) => p")
for p in range(3):
    n = hi(p, 0, 2)
    print(f"{VN[p]} | {VN[n]} | {VN[hi(n, 0, 2)]} | {VN[max(p, n)]} | {VN[hi(hi(n, 0, 2), p, 2)]}")
peirce = sum(hi(hi(hi(p, q, 2), p, 2), p, 2) == 2 for p in range(3) for q in range(3) for r in range(3))
dn_intro = sum(hi(p, hi(hi(p, 0, 2), 0, 2), 2) == 2 for p in range(3))
tri = sum(hi(hi(hi(p, 0, 2), 0, 2), 0, 2) == hi(p, 0, 2) for p in range(3))
print(f"Peirce's law true in {peirce} of 27 rows; p => not not p in {dn_intro} of 3; not not not p = not p in {tri} of 3")
print("== exponentials and power objects ==")
P = expo(X, OM)
print(f"power object P(X) = Omega^X: {P[0]} elements now, {P[1]} later; global elements: {P[0]}")
Z = (1, 2, (0,))                          # one thing now, which is p later; q appears later
def curry(g, Y):                          # the map Z -> Y^X that names g: Z x X -> Y, thing by thing
    N, L, w = nat(X, Y), functions(X[1], Y[1]), lambda h, z, n: h[z * n:(z + 1) * n]
    return (tuple(N.index((w(g[0], z, X[0]), w(g[1], Z[2][z], X[1]))) for z in range(Z[0])),
            tuple(L.index(w(g[1], z, X[1])) for z in range(Z[1])))
cur = []
for name, Y in [("Omega", OM), ("Z", Z)]:
    lhs, rhs = nat(times(Z, X), Y), nat(Z, expo(X, Y))
    cur.append((len(lhs), len(rhs), sorted(curry(g, Y) for g in lhs) == sorted(rhs)))
    print(f"Y = {name}: Hom(Z x X, Y) = {len(lhs)}, Hom(Z, Y^X) = {len(rhs)}")
TOP = [(j0, j1) for j0 in functions(3, 3) for j1 in functions(2, 2)
       if all(OM[2][j0[v]] == j1[OM[2][v]] for v in range(3)) and j0[2] == 2 and j1[1] == 1
       and all(j0[j0[v]] == j0[v] for v in range(3)) and all(j1[j1[v]] == j1[v] for v in range(2))
       and all(j0[min(a, b)] == min(j0[a], j0[b]) for a in range(3) for b in range(3))
       and all(j1[min(a, b)] == min(j1[a], j1[b]) for a in range(2) for b in range(2))]
print(f"Lawvere-Tierney topologies j: Omega -> Omega: {len(TOP)} of {3 ** 3 * 2 ** 2} candidates")
for j0, j1 in TOP:
    print("  now", " ".join(f"{VN[v]}->{VN[j0[v]]}" for v in range(3)), "| later",
          " ".join(f"{VL[v]}->{VL[j1[v]]}" for v in range(2)))
print(f"category of elements of X (the slice over X): {X[0] + X[1]} objects, {X[0]} arrows besides identities")
print("== what breaks ==")
two = len(nat(X, (2, 2, (0, 1))))
print(f"two truth values only: {two} maps classify {len(SB)} subobjects, {len(SB) - two} left out")
stage = (FULL[0] & ~S[0], FULL[1] & ~S[1])
print(f"complement stage by stage: {show(stage)}; a subobject: {'yes' if stage in SB else 'no'}; "
      f"subobjects whose stagewise complement is one: {sum((FULL[0] & ~U[0], FULL[1] & ~U[1]) in SB for U in SB)}")
print(f"parcels delivered now: S {bin(S[0]).count('1')}, not not S {bin(nnS[0]).count('1')}; "
      f"covered now by S or not S: {bin(em[0]).count('1')} of 3")
assert len(SB) == len(MAPS) == formula == 54 and cl_ok == 108          # two listings and a product formula
assert nS == (0b100, 0b1100) and nnS == (0b011, 0b011) and em == (0b101, 15)   # by hand: C; A, B; A, C
assert agree == largest == 54 ** 2 and adj == dist == 54 ** 3          # three roads; Heyting adjunction
assert comp == stable == two == 16
assert cl == cl_comp == 16                # every part of the later-only object is complemented
assert peirce == 24 and dn_intro == tri == 3 and P[:2] == (54, 16)
assert [(hi(p, 0, 2), max(p, hi(p, 0, 2)), hi(hi(hi(p, 0, 2), 0, 2), p, 2)) for p in range(3)] == [(2, 2, 2), (0, 1, 1), (0, 2, 2)]
assert cur == [(864, 864, True), (32, 32, True)]                       # currying, map by map
assert len(TOP) == 4 and ((0, 2, 2), (0, 1)) in TOP                    # identity, not not, closed, true
assert stage not in SB
print("ALL CHECKS PASS")

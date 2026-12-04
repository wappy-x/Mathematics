# Two-sided ideals, simple rings and primitive ideals -- the check behind the card.
# Standard library only; Fraction is exact rational arithmetic, nothing more.
# Matrices are 2 by 2 lists of rows.  Exact over Q and Z, brute force over F_3.
from fractions import Fraction as Fr
from itertools import product

def mul(A, B, p=0):
    C = [[sum(A[i][k] * B[k][j] for k in range(2)) for j in range(2)] for i in range(2)]
    return [[x % p for x in row] for row in C] if p else C

def add(*Ms):
    return [[sum(M[i][j] for M in Ms) for j in range(2)] for i in range(2)]

def sc(c, A):
    return [[c * x for x in row] for row in A]

def E(i, j):                                     # matrix unit: 1 in row i, column j
    return [[int((r, s) == (i, j)) for s in (1, 2)] for r in (1, 2)]

def app(A, v):
    return tuple(A[i][0] * v[0] + A[i][1] * v[1] for i in range(2))

def yn(claim):
    return "yes" if claim else "no"

def lattice_index(vecs):                         # Hermite reduction over Z: index of the span in Z^4
    rows, idx = [list(v) for v in vecs], 1
    for c in range(4):
        while True:
            nz = [r for r in rows if r[c] != 0]
            if not nz:
                return 0
            piv = min(nz, key=lambda r: abs(r[c]))
            others = [r for r in nz if r is not piv]
            if not others:
                break
            for r in others:
                q = r[c] // piv[c]
                for k in range(4):
                    r[k] -= q * piv[k]
        idx *= abs(piv[c])
        rows = [r for r in rows if r is not piv]
    return idx

flat = lambda A: A[0] + A[1]
I2, N = [[1, 0], [0, 1]], E(1, 2)
print("1. A left ideal of M_2(Q) that is not two-sided")
P = mul(E(1, 1), E(1, 2))
print(f"   E11 has second column 0; E11 * E12 = {P}, second column {[P[0][1], P[1][1]]}: outside")
print(f"   N = E12 squares to {mul(N, N)}, yet E21*N + N*E21 = {add(mul(E(2, 1), N), mul(N, E(2, 1)))}")
A, B = [[6, 10], [0, 15]], [[4, 6], [10, 0]]
print("2. Two-sided ideals of M_2(Z)")
e11 = add(mul(mul(E(1, 1), A), E(1, 1)), mul(mul(E(1, 1), A), E(2, 1)), sc(-1, mul(mul(E(1, 2), A), E(2, 1))))
one = add(e11, mul(mul(E(2, 1), e11), E(1, 2)))
print(f"   A = {A}, det {A[0][0]*A[1][1]-A[0][1]*A[1][0]}; E11AE11 = {mul(mul(E(1,1),A),E(1,1))[0][0]}E11, "
      f"E11AE21 = {mul(mul(E(1,1),A),E(2,1))[0][0]}E11, E12AE21 = {mul(mul(E(1,2),A),E(2,1))[0][0]}E11")
print(f"   6 + 10 - 15 gives {e11}; adding E21(that)E12 gives {one}")
units = [E(i, j) for i in (1, 2) for j in (1, 2)]
two_A = lattice_index([flat(mul(mul(X, A), Y)) for X in units for Y in units])
left_A = lattice_index([flat(mul(X, A)) for X in units])
two_B = lattice_index([flat(mul(mul(X, B), Y)) for X in units for Y in units])
print(f"   index in M_2(Z) of the two-sided ideal of A: {two_A}; of the left ideal M_2(Z)A: {left_A}")
print(f"   B = {B}: entries' gcd 2, two-sided ideal index {two_B} = 2^4, so it is M_2(2Z)")
print("3. Brute force over F_3: every subspace tested")
def subspaces(d, p=3):          # every subspace of F_p^d for d <= 4: the spans of at most two
    allv = list(product(range(p), repeat=d))    # vectors, and the vectors at right angles to each
    small = {frozenset(tuple(sum(c * g[t] for c, g in zip(cs, gens)) % p for t in range(d))
                       for cs in product(range(p), repeat=k))
             for k in range(3) for gens in product(allv, repeat=k)}
    dot = lambda u, v: sum(a * b for a, b in zip(u, v)) % p
    return small | {frozenset(v for v in allv if all(dot(v, w) == 0 for w in s)) for s in small}
def to_mat(v, tri):
    return [[v[0], v[1]], [0, v[2]]] if tri else [[v[0], v[1]], [v[2], v[3]]]
def ideals(tri):
    d = 3 if tri else 4
    ring = [to_mat(v, tri) for v in product(range(3), repeat=d)]
    key = lambda M: tuple(M[0][:]) + ((M[1][1],) if tri else tuple(M[1]))
    res = {"left": [], "two-sided": []}
    S_all = subspaces(d)
    for S in S_all:
        Ms = [to_mat(v, tri) for v in S]
        lft = all(key(mul(r, m, 3)) in S for r in ring for m in Ms)
        rgt = all(key(mul(m, r, 3)) in S for r in ring for m in Ms)
        res["left"] += [S] * lft
        res["two-sided"] += [S] * (lft and rgt)
    return res, ring, len(S_all)
M2, ringM, nM = ideals(False)
T2, ringT, nT = ideals(True)
print(f"   M_2(F_3): {nM} subspaces, {len(M2['left'])} left ideals, sizes {sorted(len(s) for s in M2['left'])}, "
      f"{len(M2['two-sided'])} two-sided, sizes {sorted(len(s) for s in M2['two-sided'])}")
print(f"   T_2(F_3): {nT} subspaces, {len(T2['two-sided'])} two-sided ideals, sizes {sorted(len(s) for s in T2['two-sided'])}")
nz = [r for r in ringM if r != [[0, 0], [0, 0]]]
comm = [r for r in ringM if all(mul(r, u, 3) == mul(u, r, 3) for u in ringM)]
prime_M = all(any(mul(mul(a, r, 3), b, 3) != [[0, 0], [0, 0]] for r in ringM) for a in nz for b in nz)
semi_T = all(mul(mul(N, r, 3), N, 3) == [[0, 0], [0, 0]] for r in ringT)
print(f"   matrices commuting with all of M_2(F_3): {len(comm)}, the scalars {[c[0][0] for c in comm]}")
print(f"   M_2(F_3) prime (aRb = 0 forces a or b = 0): {yn(prime_M)}; in T_2, N r N = 0 for all r: {yn(semi_T)}")
ann1 = frozenset((0, b, c) for b in range(3) for c in range(3))    # T acts on S1 = Q by a
ann2 = frozenset((a, b, 0) for a in range(3) for b in range(3))    # T acts on S2 = Q by c
def prod_in(X, Y, P):
    return all((lambda m: (m[0][0], m[0][1], m[1][1]))(mul(to_mat(x, 1), to_mat(y, 1), 3)) in P for x in X for y in Y)
TI = T2["two-sided"]
primes = [P for P in TI if len(P) < 27 and all(X <= P or Y <= P for X in TI for Y in TI if prod_in(X, Y, P))]
print(f"   prime ideals of T_2(F_3): sizes {sorted(len(P) for P in primes)}; "
      f"they are ann(S1), ann(S2): {yn(set(primes) == {ann1, ann2})}")
print(f"   ann(S1) meet ann(S2) = {sorted(ann1 & ann2)}, the radical J of matrices [[0, b], [0, 0]]")
print("4. Density in M_2(Q) acting on Q^2")
x1, x2, y1, y2 = (1, 2), (3, 4), (5, 6), (7, 8)
det = Fr(x1[0] * x2[1] - x2[0] * x1[1])
Xinv = [[x2[1] / det, -x2[0] / det], [-x1[1] / det, x1[0] / det]]
r_inv = mul([[y1[0], y2[0]], [y1[1], y2[1]]], Xinv)
show = lambda M: "[[{}, {}], [{}, {}]]".format(*M[0], *M[1])
r_rec = [[0, 0], [0, 0]]
for i, (xs, ys) in enumerate([([x1, x2], [y1, y2]), ([x2, x1], [y2, y1])]):
    ri = [[xs[1][1], -xs[1][0]], [0, 0]]         # the proof: kill the other vector, then steer
    si = [[ys[0][0] / Fr(app(ri, xs[0])[0]), 0], [ys[0][1] / Fr(app(ri, xs[0])[0]), 0]]
    r_rec = add(r_rec, mul(si, ri))
    print(f"   recipe {i + 1}: r{i + 1} = {show(ri)} kills {xs[1]}, sends {xs[0]} to {app(ri, xs[0])}; "
          f"s{i + 1} = {show(si)} sends that to {ys[0]}")
rng = range(-5, 6)
hits = [M for M in ([[a, b], [c, d]] for a, b, c, d in product(rng, repeat=4)) if app(M, x1) == y1 and app(M, x2) == y2]
print(f"   det X = {det}; Y X^-1 = {show(r_inv)}; the proof's recipe = {show(r_rec)}; integer search finds {len(hits)}: {show(hits[0])}")
print(f"   check: r(1,2) = {app(hits[0], x1)}, r(3,4) = {app(hits[0], x2)}")
dep = [M for M in ([[a, b], [c, d]] for a, b, c, d in product(rng, repeat=4)) if app(M, x1) == y1 and app(M, (2, 4)) == y2]
tri = [M for M in ([[a, b], [0, d]] for a, b, d in product(rng, repeat=3)) if app(M, (1, 0)) == (0, 1)]
print(f"   x2 = (2,4) = 2 x1: r x2 is forced to {tuple(2 * v for v in y1)}; matrices hitting (7, 8): {len(dep)}")
print(f"   T_2(Q) on Q^2 (faithful, not simple): upper triangular r with r e1 = e2: {len(tri)}")
assert one == I2 and two_A == 1 and left_A == 8100 and two_B == 16
assert len(M2["left"]) == 6 and len(M2["two-sided"]) == 2 and len(TI) == 5
assert nM == 212 and nT == 28 and len(comm) == 3 and prime_M and semi_T and set(primes) == {ann1, ann2}
assert r_inv == r_rec and hits == [[[-3, 4], [-4, 5]]] and r_inv == hits[0]
assert dep == [] and tri == []
print("ALL CHECKS PASS")

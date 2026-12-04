# Semisimple rings and Artin-Wedderburn -- the check behind the card.  Standard
# library only, every number an exact fraction.  A member of a group algebra
# Q[G] is a list of coefficients, one per group member, multiplied by the table.
from fractions import Fraction as F
from itertools import product
from math import gcd

def rank(rows):                                     # Gaussian elimination over Q
    rows, r = [[F(a) for a in row] for row in rows], 0
    for c in range(len(rows[0])):
        p = next((i for i in range(r, len(rows)) if rows[i][c] != 0), None)
        if p is None:
            continue
        rows[r], rows[p] = rows[p], rows[r]
        for i in range(len(rows)):
            if i != r and rows[i][c] != 0:
                f = rows[i][c] / rows[r][c]
                rows[i] = [a - f * b for a, b in zip(rows[i], rows[r])]
        r += 1
    return r

def algebra(table):                                 # product and basis of Q[G]
    n = len(table)
    def mul(x, y):
        z = [F(0)] * n
        for i in range(n):
            for j in range(n):
                z[table[i][j]] += x[i] * y[j]
        return z
    return mul, [[F(int(i == j)) for j in range(n)] for i in range(n)]

def add(*xs): return [sum(c) for c in zip(*xs)]
def scale(c, x): return [F(c) * a for a in x]
def piece_dim(mul, basis, e): return rank([mul(e, b) for b in basis])      # dimension of e * Q[G]
def centre_dim(mul, basis):                         # x with x*g = g*x for every g: solve for x
    rows = [[mul(b, g)[c] - mul(g, b)[c] for b in basis] for g in basis for c in range(len(basis))]
    return len(basis) - rank(rows)
def cyclic(n): return [[(i + j) % n for j in range(n)] for i in range(n)]
def mm(a, b): return [[sum(a[i][k] * b[k][j] for k in range(2)) for j in range(2)] for i in range(2)]
def yn(claim): return "yes" if claim else "no"
# ---- C[S3]: three roads to C x C x M_2(C) ----
P = [(0, 1, 2), (1, 2, 0), (2, 0, 1), (1, 0, 2), (0, 2, 1), (2, 1, 0)]
S3 = [[P.index(tuple(p[q[x]] for x in range(3))) for q in P] for p in P]
mul, B = algebra(S3)
sign = [(-1) ** sum(p[a] > p[b] for a in range(3) for b in range(a + 1, 3)) for p in P]
def std(p):                                         # p on the plane x + y + z = 0, basis e0-e1, e1-e2
    cols = []
    for v in ((1, -1, 0), (0, 1, -1)):
        w = [0, 0, 0]
        for x in range(3):
            w[p[x]] += v[x]
        cols.append((w[0], -w[2]))
    return [[cols[0][0], cols[1][0]], [cols[0][1], cols[1][1]]]
M = [std(p) for p in P]
phi = [[1, sign[g], M[g][0][0], M[g][0][1], M[g][1][0], M[g][1][1]] for g in range(6)]
hom = all(sign[S3[g][h]] == sign[g] * sign[h] and M[S3[g][h]] == mm(M[g], M[h]) for g in range(6) for h in range(6))
zc = centre_dim(mul, B)
splits = [(a, b, c) for a in range(1, 3) for b in range(a, 3) for c in range(b, 3) if a * a + b * b + c * c == 6]
inv = [row.index(0) for row in S3]
chis = [[1] * 6, sign, [M[g][0][0] + M[g][1][1] for g in range(6)]]
E = [[F(chi[0] * chi[inv[g]], 6) for g in range(6)] for chi in chis]
idem = all(mul(E[a], E[b]) == (E[a] if a == b else [0] * 6) for a in range(3) for b in range(3)) and add(*E) == B[0]
dims = [piece_dim(mul, B, e) for e in E]
fs3 = F(sum(chis[2][S3[g][g]] for g in range(6)), 6)
print(f"C[S3]: dimension 6; the turn and the swap commute: {yn(S3[1][3] == S3[3][1])}")
print(f"road 1, centre of Q[S3] has dimension {zc}; sums of {zc} squares making 6: {splits}")
print(f"road 2, trivial x sign x 2-by-2 respects all 36 products: {yn(hom)}; rank of the 6 x 6 map: {rank(phi)}")
print(f"road 3, characters {chis}")
print(f"  central idempotents square to themselves, multiply to 0, add to 1: {yn(idem)}; degree-2 one: {', '.join(map(str, E[2]))}")
print(f"  pieces e * Q[S3] have dimensions {dims} = squares of the degrees {[c[0] for c in chis]}")
# ---- R[Z/3] = R x C and Q[Z/4] = Q x Q x Q(i) ----
mul3, B3 = algebra(cyclic(3))
e1 = [F(1, 3)] * 3
e2 = add(B3[0], scale(-1, e1))
y = mul3(B3[1], e2)
ok3 = mul3(e1, e1) == e1 and mul3(e2, e2) == e2 and add(mul3(y, y), y, e2) == [0] * 3
disc = 1 - 4 * 1 * 1
real_roots = 1 + (2 if disc > 0 else 1 if disc == 0 else 0)
print(f"Q[Z/3]: pieces {[piece_dim(mul3, B3, e) for e in (e1, e2)]}; y = x*e2 obeys y^2 + y + 1 = 0: {yn(ok3)}")
print(f"  discriminant of t^2 + t + 1: {disc}; real roots of x^3 - 1: {real_roots}; over R: R x C")
mul4, B4 = algebra(cyclic(4))
E4 = [[F(1, 4)] * 4, [F(1, 4), F(-1, 4), F(1, 4), F(-1, 4)], [F(1, 2), 0, F(-1, 2), 0]]
w = mul4(B4[1], E4[2])
ok4 = all(mul4(e, e) == e for e in E4) and add(*E4) == B4[0] and mul4(w, w) == scale(-1, E4[2])
print(f"Q[Z/4]: pieces {[piece_dim(mul4, B4, e) for e in E4]}; w = x*e3 obeys w^2 = -1: {yn(ok4)}; Q x Q x Q(i)")
# ---- R[Q8] = R^4 x H, against the tile group D4 with the same character table ----
def qu(a, b):                                       # units 1, i, j, k as 0..3: (sign, unit)
    if a == 0 or b == 0:
        return 1, a + b
    if a == b:
        return -1, 0
    return (1 if (a, b) in ((1, 2), (2, 3), (3, 1)) else -1), 6 - a - b
def q8(g, h):                                       # member u + 4s is (-1)^s times unit u
    s, u = qu(g % 4, h % 4)
    return u + 4 * ((g // 4 + h // 4 + (s < 0)) % 2)
Q8 = [[q8(g, h) for h in range(8)] for g in range(8)]
D4 = [[(g % 4 + (h % 4 if g < 4 else -(h % 4))) % 4 + 4 * ((g // 4 + h // 4) % 2) for h in range(8)] for g in range(8)]
res = {}
for name, T, z, part in (("Q8", Q8, 4, (0, 1, 2, 3)), ("D4", D4, 2, (0, 1, 4, 5))):
    m, Bg = algebra(T)
    em = scale(F(1, 2), add(Bg[0], scale(-1, Bg[z])))   # (1 - z)/2, z the central member of order 2
    ep = add(Bg[0], scale(-1, em))
    q = [m(em, Bg[g]) for g in part]
    small = [add(*[scale(c, x) for c, x in zip(cs, q)]) for cs in product((-1, 0, 1), repeat=4) if any(cs)]
    zero = sum(m(x, v) == [0] * 8 for x in small for v in small)
    ind = F(sum({0: 2, z: -2}.get(T[g][g], 0) for g in range(8)), 8)
    quat = m(q[1], q[1]) == scale(-1, q[0]) and m(q[2], q[2]) == scale(-1, q[0]) and m(q[1], q[2]) == q[3]
    res[name] = (zero, ind, quat)
    print(f"R[{name}]: centre {centre_dim(m, Bg)}; pieces (1+z)/2, (1-z)/2: {piece_dim(m, Bg, ep)} + {piece_dim(m, Bg, em)}; "
          f"indicator {ind}; i^2 = j^2 = -1, ij = k: {yn(quat)}")
    print(f"  zero products xy = 0 among {len(small)} x {len(small)} small nonzero x, y in the 4-dim part: {zero}")
print(f"indicator of the 2-dim character of S3: {fs3}; so R[Q8] = R^4 x H, R[D4] = R^4 x M_2(R)")
# ---- the house example: T = upper triangular 2 x 2 over Q, beside M_2(Q) ----
U = [[[1, 0], [0, 0]], [[0, 1], [0, 0]], [[0, 0], [0, 1]]]          # E11, E12, E22
M2 = U + [[[0, 0], [1, 0]]]                                         # add E21
lines = sorted({(a // gcd(a, b) * (1 if (a, b) > (0, 0) else -1), b // gcd(a, b) * (1 if (a, b) > (0, 0) else -1))
                for a in range(-3, 4) for b in range(-3, 4) if a or b})
def kept(basis): return [v for v in lines if all(v[0] * (A[1][0] * v[0] + A[1][1] * v[1]) ==
                                                v[1] * (A[0][0] * v[0] + A[0][1] * v[1]) for A in basis)]
def ideal(basis, X): return rank([sum(mm(mm(A, X), C), []) for A in basis for C in basis])
J2 = mm(U[1], U[1])
tj = rank([sum(A, []) for A in U]) - rank([sum(U[1], [])])          # dim T - dim J
col = [rank([sum(mm(A, U[k]), []) for A in U]) for k in (0, 2)]
comm = [[a - b for a, b in zip(r, s)] for r, s in zip(mm(U[0], U[1]), mm(U[1], U[0]))]
print(f"T: of {len(lines)} lines in Q^2 searched, kept by T: {kept(U)}; kept by M_2(Q): {kept(M2)}")
print(f"T: two-sided ideal made by E12 has dimension {ideal(U, U[1])}; in M_2(Q): {ideal(M2, U[1])}")
print(f"T: J = Q*E12, J^2 = {J2}; T/J has dimension {tj}; columns T*E11, T*E22 have dimensions {col}")
print(f"T: E11*E12 - E12*E11 = {comm}")
print(f"mistake 1, R[Q8] read as R^4 x M_2(R): zero products {res['Q8'][0]} in its 4-dim part, {res['D4'][0]} in D4's")
print(f"mistake 2, R[Z/3] taken as R x R x R: real roots of x^3 - 1 are {real_roots}, not 3")
print(f"mistake 3, T taken as Q x Q: dimension {tj}, not 3; complements of the line (1, 0): {len(kept(U)) - 1}")
assert zc == 3 and splits == [(1, 1, 2)] and fs3 == 1               # road 1: centre and squares
assert hom and rank(phi) == 6                                       # road 2: an explicit isomorphism
assert idem and dims == [1, 1, 4] and ok3 and ok4                   # road 3: idempotents from characters
assert res["Q8"][2] and res["Q8"][0] == 0 and res["Q8"][1] == -1    # H: no zero divisors
assert res["D4"][0] > 0 and res["D4"][1] == 1                       # M_2: zero divisors
assert kept(U) == [(1, 0)] and kept(M2) == [] and J2 == [[0, 0], [0, 0]]
assert ideal(U, U[1]) == 1 and ideal(M2, U[1]) == 4 and col == [1, 2] and tj == 2
print("ALL CHECKS PASS")

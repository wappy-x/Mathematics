# Malcev algebras and G2 -- the check behind the card.  Standard library only, exact fractions.
# Roads: the Jacobi sum against 4 x the cross product and -6 x the associator; Malcev on basis
# triples against its polarised form on all quadruples; the derivations from the 64-unknown
# Leibniz system against the 21-unknown so(7) system and the span of Schafer's D(a, b);
# root lengths from a torus inside the derivations against G2's Cartan matrix.
from fractions import Fraction as Fr
from itertools import product

TAB = {(i, i): (-1, 0) for i in range(1, 8)}   # TAB[(i, j)] = (sign, k): e_i e_j = sign e_k, e_0 = 1
TAB.update({k: (1, i) for i in range(8) for k in ((0, i), (i, 0))})
for t in range(7):                          # Fano lines (i, i+1, i+3) mod 7: e_i e_(i+1) = e_(i+3)
    a, b, c = t % 7 + 1, (t + 1) % 7 + 1, (t + 3) % 7 + 1
    for x, y, z in ((a, b, c), (b, c, a), (c, a, b)):
        TAB[(x, y)], TAB[(y, x)] = (1, z), (-1, z)

def double(tab, n):                         # Cayley-Dickson: (a, b)(c, d) = (ac - d*b, da + bc*)
    cj, t = (lambda j: 1 if j == 0 else -1), {}
    for i, j in product(range(n), repeat=2):
        s, k = tab[(i, j)]; t[(i, j)] = (s, k); t[(i + n, j)] = (s * cj(j), k + n)
        s, k = tab[(j, i)]; t[(i, j + n)] = (s, k + n); t[(i + n, j + n)] = (-s * cj(j), k)
    return t
def mul(u, v, tab=TAB):
    w = [0] * len(u)
    for i, j in product(range(len(u)), repeat=2):
        if u[i] and v[j]:
            s, k = tab[(i, j)]; w[k] += s * u[i] * v[j]
    return w
add = lambda *vs: [sum(c) for c in zip(*vs)]
sc = lambda a, v: [a * x for x in v]
br = lambda u, v, tab=TAB: add(mul(u, v, tab), sc(-1, mul(v, u, tab)))
jac = lambda x, y, z, t=TAB: add(br(x, br(y, z, t), t), br(y, br(z, x, t), t), br(z, br(x, y, t), t))
malcev = lambda x, y, z, t=TAB: add(jac(x, y, br(x, z, t), t), sc(-1, br(jac(x, y, z, t), x, t)))  # J(x,y,[x,z]) - [J(x,y,z),x]
e = lambda i, n=8: [1 if k == i else 0 for k in range(n)]
show = lambda v: " + ".join(f"{c} e{k}" for k, c in enumerate(v) if c) or "0"
print("e1 e2 =", show(mul(e(1), e(2))), "; e2 e3 =", show(mul(e(2), e(3))), "; e3 e4 =", show(mul(e(3), e(4))))
J = jac(e(1), e(2), e(3)); A = add(mul(mul(e(1), e(2)), e(3)), sc(-1, mul(e(1), mul(e(2), e(3)))))
cross = lambda u, v: [0] + mul(u, v)[1:]
X = add(cross(e(1), cross(e(2), e(3))), cross(e(2), cross(e(3), e(1))), cross(e(3), cross(e(1), e(2))))
print("[e1, e2] =", show(br(e(1), e(2))), "; [e1, e2] / (e1 x e2) =", br(e(1), e(2))[4] // cross(e(1), e(2))[4])
print("Jacobi sum J(e1, e2, e3) =", show(J), "; cross-product sum =", show(X), "; associator =", show(A))
assert J == sc(4, X) == sc(-6, A) and J != [0] * 8
print("Malcev at (e1, e2, e3): J(e1, e2, [e1, e3]) =", show(jac(e(1), e(2), br(e(1), e(3)))), "; [J(e1, e2, e3), e1] =", show(br(J, e(1))))
im = range(1, 8)
badJ = sum(1 for i, j, k in product(im, repeat=3) if any(jac(e(i), e(j), e(k))))
onl = sum(1 for i, j, k in product(im, repeat=3) if len({i, j, k}) == 3 and TAB[(i, j)][1] == k)  # on a Fano line
badM = sum(1 for i, j, k in product(im, repeat=3) if any(malcev(e(i), e(j), e(k))))
pol = sum(1 for a, b, j, k in product(im, repeat=4) if any(add(malcev(add(e(a), e(b)), e(j), e(k)),
          sc(-1, malcev(e(a), e(j), e(k))), sc(-1, malcev(e(b), e(j), e(k))))))
print(f"basis triples: {7 ** 3}; Jacobi fails on {badJ} = {7 * 6 * 5} - {onl}; Malcev fails on {badM}; polarised Malcev fails on {pol} of {7 ** 4}")
assert badJ == 7 * 6 * 5 - onl and badM == 0 and pol == 0
S = double(TAB, 8)
badS = sum(1 for i, j, k in product(range(1, 16), repeat=3) if any(malcev(e(i, 16), e(j, 16), e(k, 16), S)))
print(f"sedenions, one more doubling: Malcev fails on {badS} of {15 ** 3} basis triples")
assert badS > 0
def nullspace(rows, n):                     # exact Gauss-Jordan; returns (basis, free columns)
    rows, piv, r = [[Fr(x) for x in row] for row in rows if any(row)], [], 0
    for c in range(n):
        p = next((i for i in range(r, len(rows)) if rows[i][c]), None)
        if p is None: continue
        rows[r], rows[p] = rows[p], rows[r]; rows[r] = [x / rows[r][c] for x in rows[r]]
        for i in range(len(rows)):
            if i != r and rows[i][c]: rows[i] = [x - rows[i][c] * y for x, y in zip(rows[i], rows[r])]
        piv.append(c); r += 1
    free = [c for c in range(n) if c not in piv]
    basis = []
    for f in free:
        v = [Fr(0)] * n; v[f] = Fr(1)
        for i, c in enumerate(piv): v[c] = -rows[i][f]
        basis.append(v)
    return basis, free
def leibniz():                              # unknown D[k][i] = coefficient of e_k in D(e_i), index 8k + i
    rows = []
    for i, j in product(range(8), repeat=2):
        s, m = TAB[(i, j)]; eq = [[0] * 64 for _ in range(8)]
        for k in range(8):
            eq[k][8 * k + m] += s
            s2, r2 = TAB[(k, j)]; eq[r2][8 * k + i] -= s2
            s3, r3 = TAB[(i, k)]; eq[r3][8 * k + j] -= s3
        rows += eq
    return rows
L = leibniz()
der, free = nullspace(L, 64)
print(f"Leibniz system: {len(L)} equations, 64 unknowns, rank {64 - len(der)}, derivations {len(der)}")
inso7 = all(D[8 * k] == 0 and D[k] == 0 and D[8 * k + i] == -D[8 * i + k] for D in der for k in range(8) for i in range(8))
pairs = [(p, q) for p in range(1, 8) for q in range(p + 1, 8)]
L21 = [[row[8 * p + q] - row[8 * q + p] for p, q in pairs] for row in L]
der21, _ = nullspace(L21, 21)
print(f"inside so(7): {inso7}; so(7) has {len(pairs)} maps, Leibniz leaves {len(der21)} = {len(pairs)} - {len(pairs) - len(der21)}")
mat = lambda f: [f(e(i))[k] for k in range(8) for i in range(8)]   # matrix of a map, as 64 entries
schafer = [mat(lambda x, a=a, b=b: add(br(br(e(a), e(b)), x), sc(-3, add(mul(mul(e(a), e(b)), x),
           sc(-1, mul(e(a), mul(e(b), x))))))) for a, b in pairs]
okS = all(sum(r * d for r, d in zip(row, D)) == 0 for D in schafer for row in L)
spanS = 21 - len(nullspace(list(map(list, zip(*schafer))), 21)[0])
print(f"Schafer derivations D(e_a, e_b) = [[e_a, e_b], x] - 3 (e_a, e_b, x): Leibniz {okS}, span {spanS}")
assert len(der) == len(der21) == spanS == 14 and inso7 and okS
blocks = {(4, 5), (5, 4), (2, 6), (6, 2), (1, 3), (3, 1)}  # planes that e7 turns: e7 e4 = e5, e7 e2 = e6, e7 e1 = e3
pin = [[1 if v == 8 * k + i else 0 for v in range(64)] for k in range(8) for i in range(8) if (k, i) not in blocks]
tor, _ = nullspace(L + pin, 64)
fix7 = nullspace(L + [[int(v == 8 * k + 7) for v in range(64)] for k in range(8)], 64)[0]
H = [[[D[8 * k + i] for i in range(8)] for k in range(8)] for D in tor]
print(f"torus: {len(tor)} commuting derivations; angles on (e4,e5), (e2,e6), (e1,e3):",
      "; ".join(f"H{n + 1} = ({h[5][4]}, {h[6][2]}, {h[3][1]})" for n, h in enumerate(H)))
print(f"derivations that fix e7: {len(fix7)}, the dimension of sl(3), 3 x 3 - 1 = {3 * 3 - 1}")
assert len(fix7) == 3 * 3 - 1 and len(tor) == 2 and all(h[5][4] + h[6][2] + h[3][1] == 0 for h in H)
mm = lambda P, Q: [[sum(P[i][k] * Q[k][j] for k in range(len(Q))) for j in range(len(Q[0]))] for i in range(len(P))]
G = [[[D[8 * k + i] for i in range(8)] for k in range(8)] for D in der]
def ad(h):                                  # ad h on g2, in the coordinates given by the free unknowns
    cols = [[x - y for a, b in zip(mm(h, g), mm(g, h)) for x, y in zip(a, b)] for g in G]
    return [[c[f] for c in cols] for f in free]
def roots(A1, A2, d):                       # real planes where A1 = p J and A2 = q J with J^2 = -1
    found, I = {}, [[int(i == j) for j in range(d)] for i in range(d)]
    for p, q in product(range(-4, 5), repeat=2):
        if (p, q) > (0, 0):
            rows = [[q * x - p * y for x, y in zip(r1, r2)] for r1, r2 in zip(A1, A2)]
            for M, s in ((A1, p), (A2, q)):
                rows += [[x + s * s * y for x, y in zip(r, i)] for r, i in zip(mm(M, M), I)]
            k = len(nullspace(rows, d)[0])
            if k: found[(p, q)] = found[(-p, -q)] = k // 2
    return found
A1, A2 = ad(H[0]), ad(H[1])
R = roots(A1, A2, 14); zero = len(nullspace(A1 + A2, 14)[0])
W7 = roots(H[0], H[1], 8)
K = [[-int(sum(mm(P, Q)[i][i] for i in range(14))) for Q in (A1, A2)] for P in (A1, A2)]   # minus the Killing
T = [[-int(sum(mm(P, Q)[i][i] for i in range(8))) for Q in H] for P in H]            # form: positive here
det = K[0][0] * K[1][1] - K[0][1] * K[1][0]
ip = lambda a, b: Fr(a[0] * K[1][1] * b[0] - a[0] * K[0][1] * b[1] - a[1] * K[1][0] * b[0] + a[1] * K[0][0] * b[1], det)
lens = sorted({ip(r, r) for r in R})
print(f"roots of g2 (alpha(H1), alpha(H2)): {sorted(R)}; zero weight {zero}; {len(R)} + {zero} = {len(R) + zero}")
print(f"minus Killing form on the torus {K}; minus trace on the octonions {T}; ratio {Fr(K[0][0], T[0][0])}")
short = sorted(r for r in R if ip(r, r) == lens[0])
print(f"squared lengths {lens[0]} and {lens[1]}, long / short = {lens[1] / lens[0]}; short roots = weights of e1..e7: {short == sorted(W7)}")
assert len(R) == 12 and zero == 2 and short == sorted(W7) and K == [[4 * x for x in r] for r in T] and lens[1] / lens[0] == 3
c4 = sorted({4 * ip(a, b) ** 2 / (ip(a, a) * ip(b, b)) for a in R for b in R})
pos = [r for r in R if 10 * r[0] + r[1] > 0]
simple = [r for r in pos if not any((r[0] - a[0], r[1] - a[1]) in pos for a in pos)]
simple.sort(key=lambda r: ip(r, r))
C = [[int(2 * ip(a, b) / ip(b, b)) for b in simple] for a in simple]
print(f"4 cos^2 between roots: {', '.join(map(str, c4))}; simple roots {simple}; Cartan matrix {C}")
assert C == [[2, -1], [-3, 2]] and len(pos) == 6
print("ALL CHECKS PASS")

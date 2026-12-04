# Cartan and Iwasawa decompositions -- the check behind the card.  Standard
# library only: math for sqrt, log, exp, atan2, acosh; fractions for exact LDL.
import math
from fractions import Fraction as Fr

def mul(a, b): return [[sum(a[i][t] * b[t][j] for t in range(len(b))) for j in range(len(b[0]))] for i in range(len(a))]
def tp(a): return [list(r) for r in zip(*a)]
def lin(a, b, s, t): return [[s * a[i][j] + t * b[i][j] for j in range(len(a))] for i in range(len(a))]
def eye(n): return [[float(i == j) for j in range(n)] for i in range(n)]
def diag(d): return [[d[i] if i == j else 0.0 for j in range(len(d))] for i in range(len(d))]
def gap(a, b): return max(abs(a[i][j] - b[i][j]) for i in range(len(a)) for j in range(len(a)))
def trace(a): return sum(a[i][i] for i in range(len(a)))
def det(a): return a[0][0] * a[1][1] - a[0][1] * a[1][0] if len(a) == 2 else sum(
    (-1) ** j * a[0][j] * det([r[:j] + r[j + 1:] for r in a[1:]]) for j in range(len(a)))
def f6(x): return f"{(0.0 if abs(x) < 5e-13 else x):.6f}"
def show(a): return "[" + ", ".join("[" + ", ".join(f6(x) for x in r) + "]" for r in a) + "]"
def yes(e): return "yes" if e < 1e-12 else "no"
def vec(v): return "(" + ", ".join(f6(x) for x in v) + ")"

def gram_schmidt(g):                         # columns of g -> g = k r, k orthonormal, r upper triangular
    n, cols, qs = len(g), tp(g), []
    r = [[0.0] * n for _ in range(n)]
    for j in range(n):
        w = cols[j][:]
        for i in range(j):
            r[i][j] = sum(qs[i][t] * cols[j][t] for t in range(n))
            w = [w[t] - r[i][j] * qs[i][t] for t in range(n)]
        r[j][j] = math.sqrt(sum(x * x for x in w))
        qs.append([x / r[j][j] if r[j][j] > 1e-12 else 0.0 for x in w])
    return tp(qs), r

def jacobi(s):                               # symmetric s -> eigenvalues (largest first), rotation v
    n, a, v = len(s), [r[:] for r in s], eye(len(s))
    for _ in range(30):
        for p in range(n):
            for q in range(p + 1, n):
                th = 0.5 * math.atan2(2 * a[p][q], a[q][q] - a[p][p])
                j = eye(n); j[p][p] = j[q][q] = math.cos(th); j[p][q] = math.sin(th); j[q][p] = -j[p][q]
                a, v = mul(tp(j), mul(a, j)), mul(v, j)
    order = sorted(range(n), key=lambda i: -a[i][i])
    v = [[v[i][c] for c in order] for i in range(n)]
    if det(v) < 0: v = [r[:-1] + [-r[-1]] for r in v]
    return [a[i][i] for i in order], v

def expm(x):                                 # exp by its power series, 40 terms
    out, term = eye(len(x)), eye(len(x))
    for k in range(1, 40):
        term = [[t / k for t in r] for r in mul(term, x)]
        out = lin(out, term, 1, 1)
    return out

print("the example g, a 3 by 3 matrix of determinant 1")
g = [[1.0, 2.0, 0.0], [0.0, 1.0, 0.0], [1.0, 0.0, 1.0]]
print(f"g = {show(g)}, det {det(g):.0f}")
print("Iwasawa G = KAN, road one: Gram-Schmidt on the columns")
k, r = gram_schmidt(g)
a = [r[i][i] for i in range(3)]
n = [[r[i][j] / r[i][i] for j in range(3)] for i in range(3)]
print(f"k = {show(k)}, det {det(k):.6f}")
print(f"a = diag{vec(a)}, product {f6(a[0] * a[1] * a[2])}")
print(f"n = {show(n)}")
print(f"k^T k = I and k a n = g to 1e-12: {yes(gap(mul(tp(k), k), eye(3)) + gap(mul(k, mul(diag(a), n)), g))}")
gi = [[Fr(int(x)) for x in row] for row in g]       # road two: exact LDL of the Gram matrix g^T g = n^T a^2 n
M = mul(tp(gi), gi)
D, L = [Fr(0)] * 3, [[Fr(int(i == j)) for j in range(3)] for i in range(3)]
for j in range(3):
    D[j] = M[j][j] - sum(L[t][j] ** 2 * D[t] for t in range(j))
    for i in range(j + 1, 3):
        L[j][i] = (M[j][i] - sum(L[t][j] * L[t][i] * D[t] for t in range(j))) / D[j]
print(f"road two, exact: g^T g = {[[int(x) for x in row] for row in M]}; a^2 = {[str(x) for x in D]}")
print(f"  n from exact LDL: {[[str(x) for x in row] for row in L]}")
print(f"  so a = diag(sqrt 2, sqrt 3, 1/sqrt 6) = {vec([math.sqrt(x) for x in D])}")
print("Cartan G = KAK, road one: Jacobi rotations on g^T g")
lam, v = jacobi([[float(x) for x in row] for row in M])
sig = [math.sqrt(x) for x in lam]
k1, k2 = mul(g, mul(v, diag([1 / s for s in sig]))), tp(v)
print(f"singular values sigma = {vec(sig)}, product {f6(sig[0] * sig[1] * sig[2])}, sum of squares {f6(sum(lam))}")
print(f"k = {show(k1)}, det {det(k1):.6f}")
print(f"k' = {show(k2)}, det {det(k2):.6f}")
print(f"k a k' = g to 1e-12: {yes(gap(mul(k1, mul(diag(sig), k2)), g))}")
c = [trace(M), sum(M[i][i] * M[j][j] - M[i][j] ** 2 for i in range(3) for j in range(i + 1, 3)), det(M)]
def cp(x): return x ** 3 - float(c[0]) * x ** 2 + float(c[1]) * x - float(c[2])
roots = []                                    # road two: bisection on the characteristic polynomial
for s in range(100 * int(c[0])):
    lo, hi = s / 100, (s + 1) / 100
    if cp(lo) * cp(hi) < 0:
        for _ in range(80):
            mid = (lo + hi) / 2
            lo, hi = (mid, hi) if cp(lo) * cp(mid) > 0 else (lo, mid)
        roots.append(lo)
roots.sort(reverse=True)
print(f"road two: lambda^3 - {c[0]} lambda^2 + {c[1]} lambda - {c[2]} = 0 has roots {vec(roots)}, square roots {vec([math.sqrt(x) for x in roots])}")
X = mul(v, mul(diag([math.log(s) for s in sig]), tp(v)))
kp = mul(g, expm(lin(X, X, -1, 0)))
print(f"polar form g = u exp(X): X = {show(X)}, trace {f6(trace(X))}")
print(f"exp(2X) = g^T g to 1e-12: {yes(gap(expm(lin(X, X, 2, 0)), M))}; polar u = {show(kp)}")
print(f"polar u = k k' from KAK to 1e-12: {yes(gap(kp, mul(k1, k2)))}")
Y = lin(g, eye(3), 1, -1)
sk, sy = lin(Y, tp(Y), 0.5, -0.5), lin(Y, tp(Y), 0.5, 0.5)
print(f"Y = g - I = {show(Y)} = skew part {show(sk)} + symmetric part {show(sy)}")
def br(x, y): return lin(mul(x, y), mul(y, x), 1, -1)
def unit(i, j): return [[float((r, s) == (i, j)) for s in range(3)] for r in range(3)]
basis = [unit(i, j) for i in range(3) for j in range(3) if i != j] + [diag([1.0, -1.0, 0.0]), diag([0.0, 1.0, -1.0])]
def coords(x): return [x[i][j] for i in range(3) for j in range(3) if i != j] + [x[0][0], x[0][0] + x[1][1]]
def ad(x): return tp([coords(br(x, b)) for b in basis])
def kill(x, y): return trace(mul(ad(x), ad(y)))
th, Z = (lambda x: lin(tp(x), x, -1, 0)), diag([1.0, -1.0, 0.0])
for lab, p, q in (("B(skew, skew)", sk, sk), ("B(sym, sym)", sy, sy), ("B(skew, sym)", sk, sy), ("B(Y, Y)", Y, Y)):
    print(f"{lab}: trace of ad ad {f6(kill(p, q))}; 6 tr(XY) {f6(6 * trace(mul(p, q)))}")
kb = [lin(unit(i, j), unit(j, i), 1, s) for s in (-1, 1) for i in range(3) for j in range(i + 1, 3)] + [Z, diag([1.0, 1.0, -2.0])]
gram = [[kill(x, y) for y in kb] for x in kb]
print(f"B on 3 skew (k), then 5 symmetric traceless (p) basis members: {', '.join(f'{gram[i][i]:.0f}' for i in range(8))}; "
      f"largest pairing of two different members {f6(max(abs(gram[i][j]) for i in range(8) for j in range(8) if i != j))}")
e_good, e_bad = gap(th(br(Y, Z)), br(th(Y), th(Z))), gap(tp(br(Y, Z)), br(tp(Y), tp(Z)))
print(f"theta(X) = -X^T keeps brackets: |theta[Y,H] - [theta Y, theta H]| = {f6(e_good)}")
print("house example: h = [[2, 1], [1, 1]] in SL(2,R)")
h = [[2.0, 1.0], [1.0, 1.0]]; hk, hr = gram_schmidt(h)
print(f"KAN: turn {f6(math.atan2(hk[1][0], hk[0][0]))} rad ({math.degrees(math.atan2(hk[1][0], hk[0][0])):.2f} deg), a = diag{vec([hr[0][0], hr[1][1]])}, n = [[1, {f6(hr[0][1] / hr[0][0])}], [0, 1]]")
hs = [math.sqrt(x) for x in jacobi(mul(tp(h), h))[0]]
z = complex(2j + 1) / complex(1j + 1)
dist = math.acosh(1 + abs(z - 1j) ** 2 / (2 * z.imag))
print(f"KAK: sigma = {vec(hs)}; 2 ln sigma_1 = {f6(2 * math.log(hs[0]))}")
print(f"h moves i to {f6(z.real)} + {f6(z.imag)} i, hyperbolic distance {f6(dist)}; 2 arccosh(3/2) = {f6(2 * math.acosh(1.5))}")
print("what breaks")
print(f"Iwasawa a read as singular values: {vec(a)} against {vec(sig)}")
print(f"theta(X) = +X^T as the involution: |theta[Y,H] - [theta Y, theta H]| = {f6(e_bad)}")
gm = [[-x for x in r[:1]] + r[1:] for r in g]
print(f"first column negated, det {det(gm):.0f}: Gram-Schmidt k has det {det(gram_schmidt(gm)[0]):.6f}, not a rotation")
gs = [r[:2] + [r[0] + r[1]] for r in g]
print(f"third column = first + second, det {det(gs):.0f}: third Gram-Schmidt length {f6(gram_schmidt(gs)[1][2][2])}")
assert abs(det(k) - 1) < 1e-12 and gap(mul(k, mul(diag(a), n)), g) < 1e-12           # k a n rebuilds g
assert all(abs(a[i] - math.sqrt(D[i])) < 1e-12 and abs(n[i][j] - L[i][j]) < 1e-12 for i in range(3) for j in range(3))
assert all(abs(lam[i] - roots[i]) < 1e-9 for i in range(3)) and abs(sig[0] * sig[1] * sig[2] - 1) < 1e-12
assert abs(det(k1) - 1) < 1e-12 and gap(mul(tp(k1), k1), eye(3)) < 1e-12 and gap(mul(k1, mul(diag(sig), k2)), g) < 1e-12
assert gap(expm(lin(X, X, 2, 0)), M) < 1e-9 and gap(kp, mul(k1, k2)) < 1e-9 and abs(trace(X)) < 1e-12
assert abs(kill(sy, sy) - 6 * trace(mul(sy, sy))) < 1e-9 and kill(sy, sy) > 0 > kill(sk, sk)
assert [x > 0 for x in (gram[i][i] for i in range(8))] == [False] * 3 + [True] * 5 and all(abs(gram[i][j]) < 1e-9 for i in range(8) for j in range(8) if i != j)
assert abs(kill(Y, Y) - 6 * trace(mul(Y, Y))) < 1e-9 and e_good < 1e-12 < e_bad
assert abs(dist - 2 * math.log(hs[0])) < 1e-12 and abs(dist - 2 * math.acosh(1.5)) < 1e-12
print("ALL CHECKS PASS")

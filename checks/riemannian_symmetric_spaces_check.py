# Riemannian symmetric spaces: curvature from brackets, checked against circles measured in the space.
# Standard library only. Matrices are lists of rows of complex numbers; every tool is written out.
from math import pi, log, sqrt, sin, cos, sinh, acosh

def mul(A, B): return [[sum(A[i][k] * B[k][j] for k in range(len(B))) for j in range(len(B[0]))] for i in range(len(A))]
def lin(A, B, s, t): return [[s * a + t * b for a, b in zip(r, q)] for r, q in zip(A, B)]
def br(A, B): return lin(mul(A, B), mul(B, A), 1, -1)            # the bracket [A, B] = AB - BA
def tr(A): return sum(A[i][i] for i in range(len(A)))
def eye(n): return [[complex(i == j) for j in range(n)] for i in range(n)]
def unit(n, i, j): return [[complex((a, b) == (i, j)) for b in range(n)] for a in range(n)]
def expm(A):                                                       # power series, 40 terms
    S = T = eye(len(A))
    for k in range(1, 40): T = lin(mul(T, A), T, 1 / k, 0); S = lin(S, T, 1, 1)
    return S
def ip(A, B, s): return (s * 2 * tr(mul(A, B))).real            # <A, B> = 2 tr(AB), sign s = -1 on the compact side
def rm(X, Y, Z): return lin(br(br(X, Y), Z), Z, -1, 0)           # Rm(X, Y)Z = -[[X, Y], Z]
def sec(X, Y, s): return ip(rm(X, Y, Y), X, s) / (ip(X, X, s) * ip(Y, Y, s) - ip(X, Y, s) ** 2)
def f(x): return 0.0 if abs(x) < 5e-13 else x
def show(A): return "[" + ", ".join("[" + ", ".join(f"{f(a.real):.4f}" for a in r) + "]" for r in A) + "]"
def gap(A, B): return max(abs(a - b) for r, q in zip(A, B) for a, b in zip(r, q))
def yn(ok): return "yes" if ok else "no"

X = [[0.5 + 0j, 0j], [0j, -0.5 + 0j]]                             # stretch along the axes
Y = [[0j, 0.5 + 0j], [0.5 + 0j, 0j]]                              # stretch along the diagonals
iX, iY = lin(X, X, 1j, 0), lin(Y, Y, 1j, 0)                       # the same directions on the compact dual
XY = br(X, Y)
print(f"<X, X> {ip(X, X, 1):.6f}, <Y, Y> {ip(Y, Y, 1):.6f}, <X, Y> {f(ip(X, Y, 1)):.6f}")
print(f"XY = {show(mul(X, Y))}, YX = {show(mul(Y, X))}")
skew = gap([[-XY[j][i] for j in range(2)] for i in range(2)], XY) < 1e-15 and abs(XY[0][1]) > 0
print(f"[X, Y] = {show(XY)}, nonzero and skew, so it lies in k, not p: {yn(skew)}")
print(f"Rm(X, Y)Y = {show(rm(X, Y, Y))}, equals -X: {yn(gap(rm(X, Y, Y), lin(X, X, -1, 0)) < 1e-15)}")
k_h, k_s = sec(X, Y, 1), sec(iX, iY, -1)
print(f"road 1, brackets: sec SL(2,R)/SO(2) {k_h:.6f}, sec SU(2)/SO(2) {k_s:.6f}")

# road 2: walk the circle of radius r around o in the matrix model P = g g^T, measure its length
# with ds^2 = +-(1/2) tr((P^-1 dP)^2), then find the constant curvature K that gives that length
def circle(r, s, N):
    c = 2 * r * (1 if s > 0 else 1j)
    P = lambda t, e: expm(lin(lin(X, Y, cos(t), sin(t)), X, e * c, 0))
    L = 0.0
    for k in range(N):
        a, b = 2 * pi * k / N, 2 * pi * (k + 1) / N
        M = mul(P((a + b) / 2, -1), lin(P(b, 1), P(a, 1), 1, -1))
        L += sqrt(s * 0.5 * tr(mul(M, M)).real)
    return L
def SK(K, r): return sin(sqrt(K) * r) / sqrt(K) if K > 0 else (sinh(sqrt(-K) * r) / sqrt(-K) if K < 0 else r)
def K_from(C, r):
    lo, hi = -4.0, 4.0
    for _ in range(100):
        mid = (lo + hi) / 2
        lo, hi = (mid, hi) if 2 * pi * SK(mid, r) > C else (lo, mid)
    return (lo + hi) / 2
for N in (16, 1024):
    ch, cs = circle(1.0, 1, N), circle(1.0, -1, N)
    print(f"road 2, circle r = 1, {N} steps: hyperbolic C {ch:.6f} so K {K_from(ch, 1.0):.6f}; sphere C {cs:.6f} so K {K_from(cs, 1.0):.6f}")
assert abs(K_from(ch, 1.0) - k_h) < 1e-4 and abs(K_from(cs, 1.0) - k_s) < 1e-4
print(f"exact: 2 pi sinh 1 = {2 * pi * sinh(1):.6f}, 2 pi sin 1 = {2 * pi * sin(1):.6f}")

# the house example: g = [[2, 1], [1, 1]] on the upper half-plane
def mob(A, z): return (A[0][0] * z + A[0][1]) / (A[1][0] * z + A[1][1])
def dH(z, w): return acosh(1 + abs(z - w) ** 2 / (2 * z.imag * w.imag))
def house(g):
    t = tr(g).real; lam = (t + sqrt(t * t - 4)) / 2; root = sqrt(t * t - 4) / 2
    L = lin(lin(g, eye(2), 1, -t / 2), g, log(lam) / root, 0)    # log g: g = (t/2) I + root N with N^2 = I
    assert gap(expm(L), g) < 1e-12
    return L, sqrt(ip(L, L, 1)), dH(1j, mob(g, 1j)), 2 * acosh(t / 2)
g = [[2 + 0j, 1 + 0j], [1 + 0j, 1 + 0j]]
Lg, d1, d2, d3 = house(g)
fx = ((1 - sqrt(5)) / 2, (1 + sqrt(5)) / 2)
print(f"house g: trace 3, eigenvalues {(3 + sqrt(5)) / 2:.6f} and {(3 - sqrt(5)) / 2:.6f}, fixed points {fx[0]:.6f} and {fx[1]:.6f}, axis centre 0.5 radius {sqrt(5) / 2:.6f}")
print(f"log g = {show(Lg)}; |log g| {d1:.6f}, half-plane d(i, g i) {d2:.6f}, 2 arccosh(3/2) {d3:.6f}")
assert abs(d1 - d2) < 1e-12 and abs(d1 - d3) < 1e-12
h = lin(lin(g, eye(2), 1, 1), g, 1 / sqrt(5), 0)                  # square root of g: (g + I) / sqrt(tr g + 2)
q, gi = mob(h, 1j), mob(g, 1j)
print(f"g i = {gi.real:.6f} + {gi.imag:.6f}i; midpoint q = h i = {q.real:.6f} + {q.imag:.6f}i; d(i, q) {dH(1j, q):.6f}, d(q, g i) {dH(q, gi):.6f}")
s_i = lambda z: -1 / z
sl = [(s_i(1j + e) - s_i(1j - e)) / (2 * e) for e in (1e-6, 1e-6j)]          # slope of s_i at i, across and up
s_q = lambda z: mob(h, s_i(mob([[h[1][1], -h[0][1]], [-h[1][0], h[0][0]]], z)))   # mirror at q = h (mirror at i) h^-1
ok = all(abs(s_q(s_i(z)) - mob(g, z)) < 1e-12 for z in (0.3 + 0.7j, -2 + 1j, 5 + 0.1j))
print(f"mirror at i: z -> -1/z, fixes i: {yn(abs(s_i(1j) - 1j) < 1e-15)}, slope at i {sl[0].real:.6f}; mirror at q after mirror at i equals g: {yn(ok)}")
print("figure, axis centre (0.5, 0) radius 1.118034, ends (-0.618034, 0) (1.618034, 0), points i (0, 1), q (1, 1), g i (1.5, 0.5)")
assert ok and abs(s_i(1j) - 1j) < 1e-15 and all(abs(v + 1) < 1e-6 for v in sl) and all(abs(abs(z - 0.5) - sqrt(5) / 2) < 1e-12 for z in (1j, q, gi)) and abs(dH(1j, q) - d1 / 2) < 1e-12

# what breaks
print(f"wrong: drop the minus sign, sec {-k_h:.6f}; metric tr(XY) instead of 2 tr(XY): sec {k_h * 2:.6f}, |log g| {d1 / sqrt(2):.6f}")
H, E = [[0.5 + 0j, 0j], [0j, -0.5 + 0j]], [[0j, 1 + 0j], [0j, 0j]]   # the AN group: x + iy -> y z + x, no mirror
vel = [(mob(expm(lin(A, A, 1e-6, 0)), 1j) - mob(expm(lin(A, A, -1e-6, 0)), 1j)) / 2e-6 for A in (H, E, Y)]
naive = -(br(br(H, E), E)[0][0].real * 2)                          # -<[[H, E], E], H>: minus its H-coefficient
print(f"velocities at i: H = X gives {vel[0].imag:.6f}i, E gives {vel[1].real:.6f}, Y gives {vel[2].real:.6f}")
print(f"wrong: AN group, [H, E] = E: {yn(gap(br(H, E), E) < 1e-15)}, naive sec {f(naive):.6f}, true {k_h:.6f}")
assert skew and abs(naive - k_h) > 0.5
d = lambda *a: [[complex(a[i]) if i == j else 0j for j in range(3)] for i in range(3)]
X3, F3 = d(0.5, -0.5, 0), d(1 / sqrt(12), 1 / sqrt(12), -2 / sqrt(12))
P12, P13 = [lin(unit(3, i, j), unit(3, j, i), 0.5, 0.5) for i, j in ((0, 1), (0, 2))]
planes = [(X3, P12), (X3, P13), (X3, F3)]
nc = [sec(A, B, 1) for A, B in planes]
cp = [sec(lin(A, A, 1j, 0), lin(B, B, 1j, 0), -1) for A, B in planes]
print("SL(3,R)/SO(3) planes: sec " + ", ".join(f"{f(v):.6f}" for v in nc) + "; SU(3)/SO(3): " + ", ".join(f"{f(v):.6f}" for v in cp))
assert abs(nc[2]) < 1e-12 and abs(nc[1] + 0.25) < 1e-12 and all(abs(a + b) < 1e-12 for a, b in zip(nc, cp))

# rank: dimension of the largest flat (commuting) subspace of p, by exact elimination
def rank(rows):
    rows, rk = [r[:] for r in rows], 0
    for c in range(len(rows[0])):
        piv = next((i for i in range(rk, len(rows)) if rows[i][c] != 0), None)
        if piv is None: continue
        rows[rk], rows[piv] = rows[piv], rows[rk]
        for i in range(len(rows)):
            if i != rk and rows[i][c] != 0:
                rows[i] = [rows[rk][c] * a - rows[i][c] * b for a, b in zip(rows[i], rows[rk])]
        rk += 1
    return rk
out = []
for n in (2, 3, 4, 5):
    basis = [[[int(a == b == i) - int(a == b == n - 1) for b in range(n)] for a in range(n)] for i in range(n - 1)]
    basis += [[[int({a, b} == {i, j}) for b in range(n)] for a in range(n)] for i in range(n) for j in range(i + 1, n)]
    Hn = [[(n + 1 - 2 * (a + 1)) * (a == b) for b in range(n)] for a in range(n)]
    cols = [sum(br(Hn, B), []) for B in basis]                     # [H, B] flattened, one column per basis matrix
    flat = len(basis) - rank([list(r) for r in zip(*cols)])
    assert len(basis) == (n * n - 1) - n * (n - 1) // 2 and flat == n - 1
    out.append(f"n = {n}: dim p {len(basis)}, rank {flat}")
print("SL(n,R)/SO(n): " + "; ".join(out))

ai = sqrt(2 * (log(((3 + sqrt(5)) / 2) ** 2)) ** 2)                 # affine-invariant distance from I to g g^T = g^2
print(f"covariance ruler: d(I, g g^T) {ai:.6f} = sqrt 2 x {d1:.6f}, so sec {k_h / 2:.6f}")
assert abs(ai - sqrt(2) * d1) < 1e-12
rs = [0.25 * k for k in range(9)]
print("chart r: " + ", ".join(f"{r:.2f}" for r in rs))
print("chart flat: " + ", ".join(f"{2 * pi * r:.2f}" for r in rs))
print("chart hyperbolic: " + ", ".join(f"{circle(r, 1, 1024):.2f}" for r in rs))
print("chart sphere: " + ", ".join(f"{circle(r, -1, 1024):.2f}" for r in rs))
gt, rt = [[5 + 0j, 2 + 0j], [2 + 0j, 1 + 0j]], 2.5                         # try: change the matrix or the radius
_, e1, _, e3 = house(gt)
cth, cts = circle(rt, 1, 1024), circle(rt, -1, 1024)
print(f"try: g = [[{gt[0][0].real:.0f}, {gt[0][1].real:.0f}], [{gt[1][0].real:.0f}, {gt[1][1].real:.0f}]]: |log g| {e1:.6f}, 2 arccosh({tr(gt).real / 2:g}) {e3:.6f}; r = {rt:g}: flat C {2 * pi * rt:.6f}, hyperbolic C {cth:.6f} K {K_from(cth, rt):.6f}, sphere C {cts:.6f} K {K_from(cts, rt):.6f}")
print("ALL CHECKS PASS")

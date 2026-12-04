# Unitary representations and group C*-algebras -- the check behind the card.
# Standard library only: math gives cos, sin, atan2, sqrt and pi.  The group is
# Z, with phi(n) = (1/2)^|n| and its density w(t) = (3/4)/(5/4 - cos t) on the
# circle; then the clock Z/12, and S3 as a group that is not abelian.  Every
# eigenvalue comes from the Jacobi solver written out below, never a library.
import math
PI = math.pi

def phi(n): return 0.5 ** abs(n)                 # the positive-definite function on Z
def flat(n): return 1.0 if abs(n) <= 1 else 0.0  # a candidate that fails
def w(t): return 0.75 / (1.25 - math.cos(t))     # density against dt / (2 pi)

def jacobi(a):                                   # eigenvalues of a real symmetric matrix
    a = [row[:] for row in a]; n = len(a)
    for _ in range(60):
        if sum(a[i][j] ** 2 for i in range(n) for j in range(n) if i != j) < 1e-26: break
        for p in range(n - 1):
            for q in range(p + 1, n):
                th = 0.5 * math.atan2(2 * a[p][q], a[q][q] - a[p][p])
                c, s = math.cos(th), math.sin(th)
                for k in range(n):
                    a[k][p], a[k][q] = c * a[k][p] - s * a[k][q], s * a[k][p] + c * a[k][q]
                for k in range(n):
                    a[p][k], a[q][k] = c * a[p][k] - s * a[q][k], s * a[p][k] + c * a[q][k]
    return sorted(a[i][i] for i in range(n))

def toeplitz(g, n): return [[g(k - j) for k in range(n)] for j in range(n)]

def pivots(a):                                   # Gaussian elimination, no pivoting
    a = [row[:] for row in a]; n = len(a); out = []
    for i in range(n):
        out.append(a[i][i])
        for r in range(i + 1, n):
            m = a[r][i] / a[i][i]
            for c in range(i, n): a[r][c] -= m * a[i][c]
    return out

def coeff(n, m):                                 # trapezoid rule for the integral of e^{int} w(t) dt/2pi
    re = sum(w(2 * PI * j / m) * math.cos(2 * PI * j * n / m) for j in range(m)) / m
    im = sum(w(2 * PI * j / m) * math.sin(2 * PI * j * n / m) for j in range(m)) / m
    return re, im

def gns_norm_sq(n):                              # largest <pi(f)c, pi(f)c> / <c, c> on n basis vectors
    t = toeplitz(phi, n)
    a = toeplitz(lambda m: 3 * phi(m) - phi(m - 2) - phi(m + 2), n)
    low = [[0.0] * n for _ in range(n)]          # Cholesky: t = low low^T
    for i in range(n):
        for j in range(i + 1):
            s = t[i][j] - sum(low[i][k] * low[j][k] for k in range(j))
            low[i][j] = math.sqrt(s) if i == j else s / low[j][j]
    def solve(b):                                # low x = b, forward substitution
        x = []
        for i in range(n): x.append((b[i] - sum(low[i][k] * x[k] for k in range(i))) / low[i][i])
        return x
    x = [solve([a[r][c] for r in range(n)]) for c in range(n)]   # columns of low^-1 a
    m = [solve([x[c][r] for c in range(n)]) for r in range(n)]   # low^-1 a low^-T
    return jacobi(m)[-1]

print("Z, phi(n) = (1/2)^|n|, density w(t) = (3/4)/(5/4 - cos t)")
print("phi(0..4):", " ".join(f"{phi(n):.6f}" for n in range(5)))
q = [coeff(n, 64) for n in range(5)]
print("trapezoid, 64 points:", " ".join(f"{r:.6f}" for r, _ in q))
err = max(max(abs(r - phi(n)), abs(i)) for n, (r, i) in enumerate(q))
print(f"largest gap, real and imaginary parts, below 1e-12: {'yes' if err < 1e-12 else 'no'}")
print(f"w at 0 and at pi: {w(0):.6f} and {w(PI):.6f}")
print("chart, w every 30 degrees:", ", ".join(f"{w(PI * d / 180):.6f}" for d in range(0, 361, 30)))
ev = jacobi(toeplitz(phi, 8))
print("Toeplitz [phi(j - k)], size 8, eigenvalues:", " ".join(f"{e:.6f}" for e in ev))
pv = pivots(toeplitz(phi, 8)); det = math.prod(pv)
print(f"elimination pivots: {pv[0]:.6f} then {pv[1]:.6f} seven times; determinant {det:.6f}")
print(f"product of the eigenvalues {math.prod(ev):.6f}; (3/4)^7 = {0.75 ** 7:.6f}")
evf = jacobi(toeplitz(flat, 8)); alt = [(-1) ** j for j in range(8)]
sq = sum(alt[j] * alt[k] * flat(k - j) for j in range(8) for k in range(8))
print(f"flat top, size 8: smallest eigenvalue {evf[0]:.6f}; 1 + 2 cos(8 pi/9) = {1 + 2 * math.cos(8 * PI / 9):.6f}")
print(f"flat top: squared length of (1, -1, 1, ..., -1) = {sq:.6f}; density 1 + 2 cos t at pi = {1 + 2 * math.cos(PI):.6f}")
s = 0.01; gaps = [2 * abs(math.sin(k * s / 2)) for k in range(1, 1001)]
kmax = 1 + gaps.index(max(gaps))
print(f"rotation by s = {s}: |lambda(s)e_1 - e_1| = {gaps[0]:.6f}; worst k up to 1000 is {kmax}, gap {gaps[kmax - 1]:.6f}")
f = {0: 1, 1: 1, 2: -1}
ff = {}
for a, x in f.items():
    for b, y in f.items(): ff[b - a] = ff.get(b - a, 0) + x * y      # f* convolved with f
print(f"f = d0 + d1 - d2: L1 size {sum(abs(v) for v in f.values())}; f*f = {dict(sorted(ff.items()))}, L1 size {sum(abs(v) for v in ff.values())}")
fhat = lambda t: complex(sum(v * math.cos(n * t) for n, v in f.items()), sum(v * math.sin(n * t) for n, v in f.items()))
sup = max(abs(fhat(2 * PI * j / 3600)) for j in range(3600))
print(f"largest |f^(t)| over 3600 angles {sup:.6f}, squared {sup * sup:.6f}; at t = pi/2: {abs(fhat(PI / 2)):.6f}")
g8, g32 = gns_norm_sq(8), gns_norm_sq(32)
r8, r32 = jacobi(toeplitz(lambda m: ff.get(m, 0), 8))[-1], jacobi(toeplitz(lambda m: ff.get(m, 0), 32))[-1]
print(f"|pi(f)|^2 in the GNS space of phi, 8 and 32 vectors: {g8:.6f}, {g32:.6f}")
print(f"|pi(f)|^2 in the regular representation, 8 and 32: {r8:.6f}, {r32:.6f}; 3 + 2 cos(pi/17) = {3 + 2 * math.cos(PI / 17):.6f}")
N = 12
p12 = [(0.5 ** n + 0.5 ** (N - n)) / (1 - 0.5 ** N) for n in range(N)]   # phi wrapped onto Z/12
c12 = jacobi([[p12[(k - j) % N] for k in range(N)] for j in range(N)])
d12 = sorted(w(2 * PI * j / N) for j in range(N))
print("Z/12: wrapped phi(0..3):", " ".join(f"{p12[n]:.6f}" for n in range(4)))
print("circulant eigenvalues, each twice but the ends:", " ".join(f"{c12[i]:.6f}" for i in range(0, N, 2)), f"{c12[-1]:.6f}")
print(f"same as w at the 12 hour angles: {'yes' if max(abs(x - y) for x, y in zip(c12, d12)) < 1e-9 else 'no'}")
f12 = [1, 1, -1] + [0] * (N - 3)
conv = lambda u, v: [sum(u[y] * v[(x - y) % N] for y in range(N)) for x in range(N)]
read = lambda u, j: sum(u[x] * complex(math.cos(2 * PI * j * x / N), math.sin(2 * PI * j * x / N)) for x in range(N))
hom = max(abs(read(conv(f12, p12), j) - read(f12, j) * read(p12, j)) for j in range(N))
print(f"each of the 12 characters turns convolution into a product, gap below 1e-12: {'yes' if hom < 1e-12 else 'no'}")
v = [1.0 + (i % 5) for i in range(N)]
for _ in range(300):
    u = conv(f12, v); u = [sum(f12[(y - x) % N] * u[y] for y in range(N)) for x in range(N)]
    nv = math.sqrt(sum(x * x for x in u)); v = [x / nv for x in u]
print(f"convolution by f on Z/12: largest stretch {math.sqrt(nv):.6f}; largest |character reading| {max(abs(read(f12, j)) for j in range(N)):.6f}")
S = [(0, 1, 2), (0, 2, 1), (1, 0, 2), (1, 2, 0), (2, 0, 1), (2, 1, 0)]
mul = lambda a, b: tuple(a[b[i]] for i in range(3)); inv = lambda a: tuple(sorted(range(3), key=lambda i: a[i]))
comm = {mul(mul(a, b), mul(inv(a), inv(b))) for a in S for b in S}
classes = {frozenset(mul(mul(g, a), inv(g)) for g in S) for a in S}
print(f"S3: {len(S)} members, commutators {len(comm)}, so {len(S) // len(comm)} characters; {len(classes)} classes; 1 + 1 + 2*2 = 6; commutative: {'yes' if all(mul(a, b) == mul(b, a) for a in S for b in S) else 'no'}")
assert err < 1e-12 and all(1 / 3 < e < 3 for e in ev)                  # Herglotz: phi is positive-definite
assert abs(det - 0.75 ** 7) < 1e-12 and abs(math.prod(ev) - det) < 1e-12  # elimination against eigenvalues
assert abs(evf[0] - (1 + 2 * math.cos(8 * PI / 9))) < 1e-9 and sq == -6  # the flat top fails
assert abs(sup * sup - 5) < 1e-12 and r8 < g8 < 5 and r32 < g32 < 5 and 5 - g32 < 0.05  # C* size of f is sqrt 5
assert max(abs(x - y) for x, y in zip(c12, d12)) < 1e-9 and hom < 1e-12 and abs(nv - 5) < 1e-9
assert len(classes) == 3 and len(comm) == 3 and kmax == 314
assert sum(abs(v) for v in ff.values()) == 5 and abs(r32 - 3 - 2 * math.cos(PI / 17)) < 1e-9  # regular road, closed form
print("ALL CHECKS PASS")

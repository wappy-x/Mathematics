# Symmetric cones -- the check behind the card.  Standard library only.
# The spin factor R + R^2: an element is x = (x0, a, b), the scalar part x0 and
# the vector part (a, b).  The same element is the symmetric 2-by-2 matrix
# [[x0 + a, b], [b, x0 - a]].  Every number is reached twice: by the Jordan
# algebra's own formulas, and by matrix arithmetic with a Jacobi rotation.
from math import sqrt, atan2, cos, sin, pi

def jp(x, y):                      # Jordan product of the spin factor
    return (x[0]*y[0] + x[1]*y[1] + x[2]*y[2], x[0]*y[1] + y[0]*x[1], x[0]*y[2] + y[0]*x[2])
def inner(x, y):                   # trace inner product <x, y> = tr(x o y)
    return 2.0 * (x[0]*y[0] + x[1]*y[1] + x[2]*y[2])
def lin(s, p, t, q):               # s p + t q
    return tuple(s*pi + t*qi for pi, qi in zip(p, q))
def frame(x):                      # eigenvalues and Jordan frame of x
    n = sqrt(x[1]*x[1] + x[2]*x[2])
    c1, c2 = (0.5, x[1]/(2*n), x[2]/(2*n)), (0.5, -x[1]/(2*n), -x[2]/(2*n))
    return x[0] + n, x[0] - n, c1, c2
def quad(w, y):                    # quadratic representation P(w)y = 2 w o (w o y) - (w o w) o y
    return lin(2.0, jp(w, jp(w, y)), -1.0, jp(jp(w, w), y))
def mat(x):                        # the element as a symmetric matrix
    return ((x[0] + x[1], x[2]), (x[2], x[0] - x[1]))
def mmul(A, B):
    return tuple(tuple(sum(A[i][k]*B[k][j] for k in range(2)) for j in range(2)) for i in range(2))
def jacobi(A):                     # one rotation diagonalises a symmetric 2-by-2 matrix
    t = 0.5 * atan2(2*A[0][1], A[0][0] - A[1][1]); c, s = cos(t), sin(t)
    l1 = c*c*A[0][0] + 2*s*c*A[0][1] + s*s*A[1][1]
    l2 = s*s*A[0][0] - 2*s*c*A[0][1] + c*c*A[1][1]
    return max(l1, l2), min(l1, l2)
def mdet(A): return A[0][0]*A[1][1] - A[0][1]*A[1][0]
def minv(A):
    d = mdet(A); return ((A[1][1]/d, -A[0][1]/d), (-A[1][0]/d, A[0][0]/d))
def msqrt(A):                      # (A + sqrt(det) I) / sqrt(tr + 2 sqrt(det)), for 2-by-2 only
    r = sqrt(mdet(A)); k = sqrt(A[0][0] + A[1][1] + 2*r)
    return ((( A[0][0] + r)/k, A[0][1]/k), (A[1][0]/k, (A[1][1] + r)/k))
def close(p, q): return max(abs(u - v) for u, v in zip(p, q)) < 1e-12
def flat(A): return (A[0][0], A[0][1], A[1][0], A[1][1])
def f(v): return ", ".join(f"{(t if abs(t) >= 5e-7 else 0.0):.6f}" for t in v)
def m(A): return f"[[{A[0][0]:.6f}, {A[0][1]:.6f}], [{A[1][0]:.6f}, {A[1][1]:.6f}]]"
def yn(c): return "yes" if c else "no"
RIM = [(1.0, cos(2*pi*i/3600), sin(2*pi*i/3600)) for i in range(3600)]   # rim of the cone at height 1

e, x, y = (1.0, 0.0, 0.0), (3.0, 1.0, 2.0), (2.0, 1.0, 0.0)
X = mat(x)
l1, l2, c1, c2 = frame(x)
j1, j2 = jacobi(X)
print(f"x = ({f(x)}); as a matrix X = {m(X)}")
nx = sqrt(x[1]**2 + x[2]**2)
print(f"table: mean variance {(X[0][0] + X[1][1])/2:.6f}, half the gap {(X[0][0] - X[1][1])/2:.6f}, "
      f"covariance {X[0][1]:.6f}; |(a, b)| = {nx:.6f}, a^2 + b^2 = {nx*nx:.6f} <= x0^2 = {x[0]**2:.6f}: {yn(nx <= x[0])}")
print(f"eigenvalues by the Jordan frame: {l1:.6f} and {l2:.6f}")
print(f"eigenvalues of X by a Jacobi rotation: {j1:.6f} and {j2:.6f}")
print(f"frame c1 = ({f(c1)}), c2 = ({f(c2)})")
print(f"c1 o c1 = c1: {yn(close(jp(c1, c1), c1))}; c2 o c2 = c2: {yn(close(jp(c2, c2), c2))}; "
      f"c1 o c2 = 0: {yn(close(jp(c1, c2), (0, 0, 0)))}; c1 + c2 = e: {yn(close(lin(1, c1, 1, c2), e))}")
print(f"l1 c1 + l2 c2 = ({f(lin(l1, c1, l2, c2))})")
print(f"c1 as a matrix = {m(mat(c1))}, a projection: {yn(close(flat(mmul(mat(c1), mat(c1))), flat(mat(c1))))}")
w = (0.0, -c1[2], c1[1])
print(f"L(c1) scales c1, c2, (0, {w[1]:.6f}, {w[2]:.6f}) by "
      + ", ".join(f"{inner(jp(c1, v), v) / inner(v, v):.6f}" for v in (c1, c2, w)))
print(f"trace: l1 + l2 = {l1 + l2:.6f}, 2 x0 = {2*x[0]:.6f}, tr X = {X[0][0] + X[1][1]:.6f}")
print(f"det: l1 l2 = {l1*l2:.6f}, x0^2 - a^2 - b^2 = {x[0]**2 - x[1]**2 - x[2]**2:.6f}, det X = {mdet(X):.6f}")
print(f"x o x - 6 x + 4 e = ({f(lin(1, lin(1, jp(x, x), -6, x), 4, e))})")
xinv = lin(1/l1, c1, 1/l2, c2)
print(f"inverse by the frame: ({f(xinv)}); x o x^-1 = ({f(jp(x, xinv))})")
print(f"X^-1 = {m(minv(X))}, matches the frame's inverse: {yn(close(flat(minv(X)), flat(mat(xinv))))}")
half = lin(sqrt(l1), c1, sqrt(l2), c2)
print(f"square root by the frame: ({f(half)}); as a matrix {m(mat(half))}")
print(f"square root of X by the 2-by-2 formula: {m(msqrt(X))}")
gy = quad(half, y)
G = mmul(mmul(msqrt(X), mat(y)), msqrt(X))
print(f"P(x^1/2) e = ({f(quad(half, e))}); P(x^1/2) y for y = ({f(y)}) is ({f(gy)})")
print(f"X^1/2 Y X^1/2 = {m(G)}")
print(f"det y = {mdet(mat(y)):.6f}, det P(x^1/2) y = {mdet(mat(gy)):.6f} = det x times det y")
print(f"P(x^-1/2) sends x back to ({f(quad(lin(1/sqrt(l1), c1, 1/sqrt(l2), c2), x))})")
grid = [(float(p), float(q), float(r)) for p in range(-3, 4) for q in range(-3, 4) for r in range(-3, 4)]
by_eig = [z for z in grid if z[0] - sqrt(z[1]**2 + z[2]**2) >= 0]
by_mat = [z for z in grid if mat(z)[0][0] + mat(z)[1][1] >= 0 and mdet(mat(z)) >= 0]
by_dual = [z for z in grid if min(inner(k, z) for k in RIM) >= -1e-9]
print(f"grid of {len(grid)} points; in the cone by eigenvalues {len(by_eig)}, by the matrix test "
      f"{len(by_mat)}, by <k, z> >= 0 on the rim {len(by_dual)}; same points: {yn(by_eig == by_mat == by_dual)}")
print(f"least <k, x> on the rim: sampled {min(inner(k, x) for k in RIM):.4f}, exact 2 l2 = {2*l2:.4f}")
bad = (1.0, 1.0, 2.0); b1, b2, _, _ = frame(bad)
print(f"mistake 1, (1, 1, 2) has positive coordinates: matrix {m(mat(bad))}, eigenvalues {b1:.6f} and {b2:.6f}, det {mdet(mat(bad)):.6f}")
naive = (1/3, 1.0, 0.5)
print(f"mistake 2, inverse entry by entry ({f(naive)}): x o it = ({f(jp(x, naive))}), not e")
XY, YX = mmul(X, mat(y)), mmul(mat(y), X)
sym = tuple((u + v) / 2 for u, v in zip(flat(XY), flat(YX)))
print(f"mistake 3, ordinary product XY = {m(XY)}; Jordan x o y = {m(mat(jp(x, y)))} = (XY + YX)/2: {yn(close(sym, flat(mat(jp(x, y)))))}")
J = ((0.0, 1.0), (-1.0, 0.0))
print(f"not Euclidean: J = {m(J)} has J o J = {m(mmul(J, J))}, minus the identity")
z = (1.0, 1.5, 0.0)
nd = min(inner((2*k[0], k[1], k[2]), z) for k in RIM)
print(f"mistake 4, narrow cone x0 >= 2|(a, b)|: least <k, z> for z = ({f(z)}) is {nd:.4f}, "
      f"yet z in the narrow cone: {yn(z[0] >= 2*sqrt(z[1]**2 + z[2]**2))}")
u = (x[1]/sqrt(5), x[2]/sqrt(5))
print(f"figure, slice radius at x0 = 3: 3.000000, at x0 = 1: 1.000000; point ({x[1]:.6f}, {x[2]:.6f}); "
      f"rim along u: ({3*u[0]:.6f}, {3*u[1]:.6f}) and ({-3*u[0]:.6f}, {-3*u[1]:.6f})")
assert abs(l1 - j1) < 1e-12 and abs(l2 - j2) < 1e-12              # frame against Jacobi
assert abs(l1*l2 - mdet(X)) < 1e-12 and close(jp(x, xinv), e)     # det and inverse, two roads
assert close(flat(minv(X)), flat(mat(xinv)))                      # inverse against the matrix inverse
assert abs(inner(x, y) - mmul(X, mat(y))[0][0] - mmul(X, mat(y))[1][1]) < 1e-12  # <x, y> = tr XY
assert close(flat(mat(half)), flat(msqrt(X))) and close(flat(mat(gy)), flat(G))
assert by_eig == by_mat == by_dual and len(by_eig) > 0            # self-dual on the grid
assert b2 < 0 and nd > 0 and not close(jp(x, naive), e) and close(sym, flat(mat(jp(x, y))))
print("ALL CHECKS PASS")

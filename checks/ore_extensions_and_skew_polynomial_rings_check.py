# Ore extensions -- the check behind the card.  Standard library only, exact fractions.
# Base ring: polynomials in t over Q(i).  A twist R = (conjugate?, sigma(t), delta mode),
# delta mode 0 = zero, 1 = d/dt, 2 = the identity map (not a sigma-derivation).
# An element of R[x; sigma, delta] is a list: entry k is the left coefficient of x^k.
from fractions import Fraction as F
Z = (F(0), F(0))
def g(a, b=0): return (F(a), F(b))
def cad(a, b): return (a[0] + b[0], a[1] + b[1])
def cmu(a, b): return (a[0] * b[0] - a[1] * b[1], a[0] * b[1] + a[1] * b[0])
def trim(p):
    while p and p[-1] in (Z, []): p.pop()
    return p
def add(p, q, op, z):
    at = lambda v, i: v[i] if i < len(v) else z
    return trim([op(at(p, i), at(q, i)) for i in range(max(len(p), len(q)))])
def padd(p, q): return add(p, q, cad, Z)
def oadd(f, h): return add(f, h, padd, [])
def pmul(p, q):
    r = [Z] * (len(p) + len(q))
    for i, a in enumerate(p):
        for j, b in enumerate(q): r[i + j] = cad(r[i + j], cmu(a, b))
    return trim(r)
def sig(p, R):  # sigma(p): conjugate the coefficients if asked, then put sigma(t) for t
    r = []
    for c in reversed(p): r = padd(pmul(r, R[1]), [(c[0], -c[1]) if R[0] else c])
    return r
def dlt(p, R):
    return [] if R[2] == 0 else p[:] if R[2] == 2 else trim([cmu(g(k), p[k]) for k in range(1, len(p))])
def xtimes(h, R):  # x * h, by the one rule  x b = sigma(b) x + delta(b)
    out = [[] for _ in range(len(h) + 1)]
    for n, b in enumerate(h):
        out[n + 1] = padd(out[n + 1], sig(b, R)); out[n] = padd(out[n], dlt(b, R))
    return trim(out)
def omul(f, h, R):  # road 1: rewrite every word into the normal form sum a_k x^k
    res = []
    for a in f:
        res = oadd(res, [pmul(a, c) for c in h]); h = xtimes(h, R)
    return res
def act(f, m, R):  # road 2: x acts on R itself by T = delta (or sigma when delta = 0)
    out = []
    for a in f:
        out = padd(out, pmul(a, m)); m = dlt(m, R) if R[2] else sig(m, R)
    return out
def E(*ts):  # E((coef, j, k), ...) = sum coef t^j x^k
    f = []
    for c, j, k in ts: f = oadd(f, [[] for _ in range(k)] + [[Z] * j + [c]])
    return f
def cs(c):
    a, b = c
    if b == 0: return str(a)
    bi = ("" if abs(b) == 1 else str(abs(b))) + "i"
    if a == 0: return ("-" if b < 0 else "") + bi
    return "(" + str(a) + ("-" if b < 0 else "+") + bi + ")"
def show(f, tn, xn):
    pw = lambda n, e: "" if e == 0 else n if e == 1 else f"{n}^{e}"
    ts = []
    for k in range(len(f) - 1, -1, -1):
        for j in range(len(f[k]) - 1, -1, -1):
            if f[k][j] == Z: continue
            m = " ".join(s for s in (pw(tn, j), pw(xn, k)) if s); c = cs(f[k][j])
            ts.append((c[:-1] if c in ("1", "-1") and m else c) + m)
    s = ts[0] if ts else "0"
    for t in ts[1:]: s += " - " + t[1:] if t[0] == "-" else " + " + t
    return s
def quat(f):  # C[x; conj] modulo x^2 + 1, read as a + bi + cj + dk with j = x, k = ix
    q = [F(0)] * 4
    for k, p in enumerate(f):
        c = p[0] if p else Z; s = -1 if k % 4 >= 2 else 1; o = 2 * (k % 2)
        q[o] += s * c[0]; q[o + 1] += s * c[1]
    return tuple(q)
def ham(p, q):  # the quaternion product, written out from i^2 = j^2 = k^2 = ijk = -1
    a, b, c, d = p; e, f, h, k = q
    return (a*e - b*f - c*h - d*k, a*f + b*e + c*k - d*h, a*h - b*k + c*e + d*f, a*k + b*h - c*f + d*e)
def qel(a, b, c, d): return E((g(a, b), 0, 0), (g(c, d), 0, 1))
def qs(q): return " ".join(str(v) for v in q)
X = E((g(1), 0, 1)); T = E((g(1), 1, 0)); T2 = E((g(1), 2, 0))

print("== C[x; conj]: x z = conj(z) x =="); CJ = (True, [Z, g(1)], 0)
IX = E((g(0, 1), 0, 1)); print("x i =", show(omul(X, E((g(0, 1), 0, 0)), CJ), "", "x"), "; (i x)(i x) =", show(omul(IX, IX, CJ), "", "x"))
z = E((g(2, 3), 0, 0)); xx = omul(X, X, CJ)
print("x^2 (2+3i) =", show(omul(xx, z, CJ), "", "x"), "; (2+3i) x^2 =", show(omul(z, xx, CJ), "", "x"))
assert omul(xx, z, CJ) == omul(z, xx, CJ)
p, q = qel(1, 2, 3, 4), qel(2, -1, 1, -3); pq = omul(p, q, CJ)
print("p =", show(p, "", "x"), "; q =", show(q, "", "x"))
print("p q in C[x; conj] =", show(pq, "", "x"))
print("the four pieces:", " | ".join(show(omul(E((a, 0, i)), E((b, 0, k)), CJ), "", "x") for a, i in ((g(1, 2), 0), (g(3, 4), 1)) for b, k in ((g(2, -1), 0), (g(1, -3), 1))))
print("degree", len(pq) - 1, "= 1 + 1; leading coefficient", cs(pq[-1][0]), "= (3+4i) conj(1-3i) =", cs(cmu(g(3, 4), g(1, 3))))
assert len(pq) - 1 == 2 and pq[-1][0] == cmu(g(3, 4), g(1, 3))
print("p q mod x^2 + 1 =", qs(quat(pq)), "; Hamilton's table:", qs(ham(quat(p), quat(q))))
assert quat(pq) == ham(quat(p), quat(q))
nrm = lambda u: sum(v * v for v in u)
print("norms:", nrm(quat(p)), "*", nrm(quat(q)), "=", nrm(quat(pq)))
assert nrm(quat(p)) * nrm(quat(q)) == nrm(quat(pq))
r3, m0 = qel(0, 5, -2, 1), [g(2, 3), g(1, -1)]
ok = omul(omul(p, q, CJ), r3, CJ) == omul(p, omul(q, r3, CJ), CJ) and act(pq, m0, CJ) == act(p, act(q, m0, CJ), CJ)
print("(p q) r = p (q r), and the operator road agrees:", ok); assert ok

print("== a quarter turn about the k axis: v -> u v conj(u) / |u|^2, u = 1 + k = 1 + ix =="); u, v, ub = qel(1, 0, 0, 1), qel(0, 2, 1, 5), qel(1, 0, 0, -1)
rot = quat(omul(omul(u, v, CJ), ub, CJ))
w = tuple(c / nrm(quat(u)) for c in rot)
print("v = 2i + j + 5k -> u v conj(u) =", qs(rot), "-> divided by 2:", qs(w))
assert w == tuple(c / 2 for c in ham(ham(quat(u), quat(v)), quat(ub))) and w == (0, -1, 2, 5)
ID = (False, [Z, g(1)], 0); print("no twist (x commutes): u conj(u) =", qs(quat(omul(u, ub, ID))), "; image of v:", qs(quat(omul(omul(u, v, ID), ub, ID))))

print("== quantum plane Q[y][x; sigma], sigma(y) = 2y =="); QP, Y = (False, [Z, g(2)], 0), T
yx, xy = omul(Y, X, QP), omul(X, Y, QP)
for name, f in (("x y", xy), ("(y x)(y x)", omul(yx, yx, QP)), ("(x y)(x y)", omul(xy, xy, QP)),
                ("x^2 y^2", omul(omul(X, X, QP), omul(Y, Y, QP), QP))):
    print(name, "=", show(f, "y", "x"))
assert omul(yx, yx, QP) == E((g(2), 2, 2)) and omul(xy, xy, QP) == E((g(8), 2, 2))
print("so (x y)(x y) =", omul(xy, xy, QP)[2][2][0] / omul(omul(X, X, QP), omul(Y, Y, QP), QP)[2][2][0], "x^2 y^2")
m1 = [g(1), g(1), Z, g(1)]; assert act(omul(yx, yx, QP), m1, QP) == act(yx, act(yx, m1, QP), QP)
print("on f(y) = 1 + y + y^3, (y x)(y x) gives", show([act(omul(yx, yx, QP), m1, QP)], "y", ""))

print("== Weyl algebra Q[x][d; id, d/dx]: d x = x d + 1 =="); WA, D = (False, [Z, g(1)], 1), X
d3 = omul(D, E((g(1), 3, 0)), WA)
print("d x^3 =", show(d3, "x", "d")); assert d3 == E((g(1), 3, 1), (g(3), 2, 0))
m2 = [g(2), Z, Z, Z, Z, g(1)]; print("on f = x^5 + 2: (d x^3) f =", show([act(d3, m2, WA)], "x", ""), "; (x^3 f)' by hand = 8x^7 + 6x^2")
assert act(d3, m2, WA) == [Z, Z, g(6), Z, Z, Z, Z, g(8)]
lhs, rhs = omul(T2, D, WA), omul(E((g(1), 1, 1), (g(-1), 0, 0)), T, WA)
print("left Ore witness: x^2 d =", show(lhs, "x", "d"), "; (x d - 1) x =", show(rhs, "x", "d"))
assert lhs == rhs

print("== what breaks =="); BD = (False, [Z, g(1)], 2)
a1, a2 = omul(X, T2, BD), omul(omul(X, T, BD), T, BD)
print("delta(r) = r: x (t t) =", show(a1, "t", "x"), "; (x t) t =", show(a2, "t", "x"), "; gap", show(oadd(a2, [[cmu(g(-1), c) for c in pc] for pc in a1]), "t", "x"))
assert a1 != a2
S0 = (False, [], 0); print("sigma(t) = 0: x t =", show(omul(X, T, S0), "t", "x"), "; degrees 1 + 0 but the product is 0")
assert omul(X, T, S0) == []
SQ = (False, [Z, Z, g(1)], 0); print("sigma(t) = t^2: x t =", show(omul(X, T, SQ), "t", "x"), "; t x =", show(omul(T, X, SQ), "t", "x"))
odd = lambda f: [j for pc in f for j, c in enumerate(pc) if c != Z and j % 2 == 1]
smp = [E((g(1), 1, 0), (g(3), 0, 1)), E((g(2), 3, 0), (g(-1), 1, 2), (g(5), 0, 0))]
xs, txs = [omul(X, s, SQ) for s in smp], [omul(omul(T, X, SQ), s, SQ) for s in smp]
print("x g:  ", " | ".join(show(f, "t", "x") for f in xs))
print("t x g:", " | ".join(show(f, "t", "x") for f in txs))
assert all(odd(f) == [] for f in xs) and all(len(odd(f)) == sum(len([c for c in pc if c != Z]) for pc in f) for f in txs)
print("x S has only even powers of t, t x S only odd ones, so they meet only in 0")
QP3, x3 = (False, [Z, g(3)], 0), omul(xx, X, CJ); yx3 = omul(Y, X, QP3); vk = quat(omul(omul(u, qel(0, 0, 0, 1), CJ), ub, CJ))
print("try: sigma(y) = 3y: (y x)(y x) =", show(omul(yx3, yx3, QP3), "y", "x"), "; x^3 (2+3i) =", show(omul(x3, z, CJ), "", "x"), "; k turns to", qs(tuple(c / 2 for c in vk)), "; (d x^3) 1 =", show([act(d3, [g(1)], WA)], "x", ""))
print("ALL CHECKS PASS")

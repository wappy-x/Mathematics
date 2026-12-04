# Affine sl(2) -- the check behind the card.  Standard library only.
# An element is (loops, c, d): loops maps m to the 2x2 matrix x_m of x_m t^m.
# Roads: the cocycle identity on basis triples and the Jacobi identity of the
# whole bracket; the cocycle as a formula and as a circle average; roots read
# from the algebra and grown by Weyl reflections; the Weyl group order against
# the determinant; Macdonald's identity as a product, a Weyl sum and a closed sum.
import cmath
N, M = 20, 3                             # q-order of the identity; loop window |m| <= M
E, F, H, Z0 = (0, 1, 0, 0), (0, 0, 1, 0), (1, 0, 0, -1), (0, 0, 0, 0)
A = [[2, -2], [-2, 2]]                   # the generalised Cartan matrix

def mul(x, y): return (x[0]*y[0] + x[1]*y[2], x[0]*y[1] + x[1]*y[3], x[2]*y[0] + x[3]*y[2], x[2]*y[1] + x[3]*y[3])
def lin(s, x, r, y): return tuple(s * a + r * b for a, b in zip(x, y))
def comm(x, y): return lin(1, mul(x, y), -1, mul(y, x))
def tr(x): return x[0] + x[3]
def coc(m, x, n, y, k=1):                # k=1: m [m+n=0] tr(xy); k=0: m dropped; k=2: no cocycle
    return (m if k == 1 else 1 if k == 0 else 0) * (m + n == 0) * tr(mul(x, y))
def br(X, Y, k=1):                       # [x t^m, y t^n] = [x,y] t^(m+n) + coc c;  [d, x t^m] = m x t^m
    (lx, cx, dx), (ly, cy, dy), L, c = X, Y, {}, 0
    def put(m, v): L[m] = lin(1, L.get(m, Z0), 1, v)
    for m, x in lx.items():
        put(m, lin(-dy * m, x, 0, x))
        for n, y in ly.items():
            put(m + n, comm(x, y)); c += coc(m, x, n, y, k)
    for n, y in ly.items(): put(n, lin(dx * n, y, 0, y))
    return ({m: v for m, v in sorted(L.items()) if v != Z0}, c, 0)
def plus(X, Y, s=1):
    L = dict(X[0])
    for m, y in Y[0].items(): L[m] = lin(1, L.get(m, Z0), s, y)
    return ({m: v for m, v in sorted(L.items()) if v != Z0}, X[1] + s * Y[1], X[2] + s * Y[2])
ZERO = ({}, 0, 0)
def show(X):
    ts = [(a, nm + (" t" if m == 1 else f" t^{m}" if m else "")) for m, x in X[0].items() for a, nm in ((x[1], "E"), (x[2], "F"), (x[0], "H"))]
    out = [("" if a == 1 else "-" if a == -1 else f"{a} ") + nm for a, nm in ts + [(X[1], "c"), (X[2], "d")] if a]
    return " + ".join(out).replace("+ -", "- ") if out else "0"
def yn(b): return "yes" if b else "no"
def one(m, x): return ({m: x}, 0, 0)

LOOPS = [(m, x) for m in range(-M, M + 1) for x in (E, F, H)]
B = [one(m, x) for m, x in LOOPS] + [({}, 1, 0), ({}, 0, 1)]
print(f"basis: E, F, H times t^m for m = {-M}..{M}, plus c and d: {len(B)} elements")
for k, name in ((1, "m [m+n=0] tr(xy)"), (0, "[m+n=0] tr(xy), no m")):
    anti = sum(coc(m, x, n, y, k) != -coc(n, y, m, x, k) for m, x in LOOPS for n, y in LOOPS)
    cyc = sum(coc(m + n, comm(x, y), p, z, k) + coc(n + p, comm(y, z), m, x, k) + coc(p + m, comm(z, x), n, y, k) != 0
              for m, x in LOOPS for n, y in LOOPS for p, z in LOOPS)
    jac = sum(plus(plus(br(a, br(b, c, k), k), br(b, br(c, a, k), k)), br(c, br(a, b, k), k)) != ZERO
              for a in B for b in B for c in B)
    print(f"cocycle {name}: antisymmetry fails on {anti} of {len(LOOPS)**2} pairs, identity on {cyc} of {len(LOOPS)**3} triples, Jacobi on {jac} of {len(B)**3}")
    assert (anti, cyc, jac) == (0, 0, 0) if k == 1 else min(anti, cyc, jac) > 0
X, Y = [(1, F), (0, lin(2, E, 0, E)), (2, lin(3, H, 0, H))], [(-1, E), (-2, H), (0, F)]
def at(P, th, der):                      # the loop as a complex matrix at angle th, or its th-derivative
    return [sum((1j * m if der else 1) * x[i] * cmath.exp(1j * m * th) for m, x in P) for i in range(4)]
avg = sum((lambda p, q: p[0]*q[0] + p[1]*q[2] + p[2]*q[1] + p[3]*q[3])(at(X, t, 1), at(Y, t, 0))
          for t in (2 * cmath.pi * j / 64 for j in range(64))) / 64 / 1j
form = sum(coc(m, x, n, y) for m, x in X for n, y in Y)
print(f"X = F t + 2 E + 3 H t^2, Y = E t^-1 + H t^-2 + F: c(X, Y) = {form}, circle average of tr(X'Y)/i over 64 points = {avg.real:.6f}")
assert abs(avg - form) < 1e-9 and form == -sum(coc(n, y, m, x) for m, x in X for n, y in Y)

e0, f0, e1, f1, d = one(1, F), one(-1, E), one(0, E), one(0, F), ({}, 0, 1)
h0, h1 = br(e0, f0), br(e1, f1)
print(f"e0 = F t, f0 = E t^-1, h0 = [e0, f0] = {show(h0)}; e1 = E, f1 = F, h1 = [e1, f1] = {show(h1)}")
print(f"[e0, f1] = {show(br(e0, f1))}, [e1, f0] = {show(br(e1, f0))}; h0 + h1 = {show(plus(h0, h1))}, "
      f"brackets to 0 with all {len(B)}: {yn(all(br(plus(h0, h1), b) == ZERO for b in B))}")
def ratio(P, Q): return next(a for a in range(-M - 4, M + 5) if P == plus(ZERO, Q, a))
Ae = [[ratio(br(h, e), e) for e in (e0, e1)] for h in (h0, h1)]
Af = [[-ratio(br(h, f), f) for f in (f0, f1)] for h in (h0, h1)]
print(f"Cartan matrix from [h_i, e_j] = a_ij e_j: {Ae}; from [h_i, f_j] = -a_ij f_j: {Af}; determinant {Ae[0][0]*Ae[1][1] - Ae[0][1]*Ae[1][0]}")
assert Ae == Af == A and br(d, e0) == e0 and br(d, e1) == ZERO
def ad(x, k, y): return y if k == 0 else br(x, ad(x, k - 1, y))
print(f"Serre: ad(e0) e1 = {show(ad(e0, 1, e1))}, ad(e0)^2 e1 = {show(ad(e0, 2, e1))}, ad(e0)^3 e1 = {show(ad(e0, 3, e1))}")
srr = [ad(e1, 3, e0), ad(f0, 3, f1), ad(f1, 3, f0)]
print(f"Serre: ad(e1)^3 e0 = {show(srr[0])}, ad(f0)^3 f1 = {show(srr[1])}, ad(f1)^3 f0 = {show(srr[2])}")
assert ad(e0, 3, e1) == ZERO and ad(e0, 2, e1) != ZERO and srr == [ZERO] * 3
print(f"drop c: [e0, f0] = {show(br(e0, f0, 2))}, so h0 + h1 = {show(plus(br(e0, f0, 2), h1))}")
wts = [tuple(ratio(br(h, one(m, E)), one(m, E)) for h in (h0, h1)) for m in range(-M, M + 1)]
print(f"drop d: E t^m for m = {-M}..{M} have (h0, h1)-weights {sorted(set(wts))}: one weight, {len(wts)} vectors")

def refl(i, b): return tuple(b[j] - (j == i) * (b[0] * A[i][0] + b[1] * A[i][1]) for j in range(2))
def word(w, b):
    for i in reversed(w): b = refl(i, b)
    return b
roots = {}
for m, x in LOOPS:
    X1 = one(m, x); a, w1 = ratio(br(d, X1), X1), ratio(br(h1, X1), X1)
    if (a, w1) != (0, 0): roots[(a, (w1 + 2 * a) // 2)] = roots.get((a, (w1 + 2 * a) // 2), 0) + 1
def norm(b): return sum(b[i] * A[i][j] * b[j] for i in range(2) for j in range(2))
real = sorted(b for b in roots if norm(b) == 2); imag = sorted(b for b in roots if norm(b) == 0)
print(f"roots a alpha0 + b alpha1 with |m| <= {M}: {len(real)} real, (beta,beta) = 2; {len(imag)} imaginary m delta, (beta,beta) = 0; multiplicities {sorted(set(roots.values()))}")
words = [()] + [tuple((s + j) % 2 for j in range(n)) for s in (0, 1) for n in range(1, 13)]
orbit = sorted({word(w, b) for w in words for b in ((1, 0), (0, 1)) if abs(word(w, b)[0]) <= M})
print(f"Weyl orbit of alpha0, alpha1 ({len(words)} words, |m| <= {M}): {len(orbit)} roots, equal to the real roots: {yn(orbit == real)}; "
      f"delta fixed by all: {yn(all(word(w, (1, 1)) == (1, 1) for w in words))}")
assert orbit == real and len(imag) == 2 * M and set(roots.values()) == {1} and all(word(w, (1, 1)) == (1, 1) for w in words)
print("(s0 s1)^k alpha1, k = 0..3:", [word((0, 1) * k, (0, 1)) for k in range(4)], "= alpha1 - 2k delta")

print("a b | det | trace s0s1 | order of s0s1 | type")
for p, q, nm in ((0, 0, "A1 x A1"), (1, 1, "A2"), (1, 2, "B2"), (1, 3, "G2"), (2, 2, "affine sl(2)"), (1, 4, "twisted affine A2"), (3, 3, "hyperbolic")):
    G = [[2, -p], [-q, 2]]
    def r(i, b): return tuple(b[j] - (j == i) * (b[0] * G[i][0] + b[1] * G[i][1]) for j in range(2))
    def s01(b): return r(0, r(1, b))
    tr01 = s01((1, 0))[0] + s01((0, 1))[1]
    order, u, v = 0, s01((1, 0)), s01((0, 1))
    for n in range(1, 25):
        if (u, v) == ((1, 0), (0, 1)): order = n; break
        u, v = s01(u), s01(v)
    det = 4 - p * q
    print(f"{p} {q} | {det} | {tr01} | {order if order else 'infinite'} | {'finite' if det > 0 else 'affine' if det == 0 else 'indefinite'}: {nm}")
    assert (order > 0) == (det > 0) and tr01 == p * q - 2

def pmul(P, Q):
    R = {}
    for (a, b), x in P.items():
        for (c, e), y in Q.items():
            if a + c <= N: R[(a + c, b + e)] = R.get((a + c, b + e), 0) + x * y
    return {k: v for k, v in R.items() if v}
def product(imag):                       # prod over positive roots of (1 - e^-beta)^mult; u = e^-alpha1, q = e^-delta
    P = pmul({(0, 0): 1}, {(0, 0): 1, (0, 1): -1})
    for m in range(1, N + 1):
        for f in [{(m, 1): -1}, {(m, -1): -1}] + [{(m, 0): -1}] * imag: P = pmul(P, {(0, 0): 1, **f})
    return P
Wsum = {(0, 0): 1}
for s in (0, 1):
    n, i = [0, 0], s
    for k in range(1, 4 * N):
        n[i] += 1 - (n[0] * A[i][0] + n[1] * A[i][1]); i = 1 - i
        if n[0] <= N: Wsum[(n[0], n[1] - n[0])] = Wsum.get((n[0], n[1] - n[0]), 0) + (-1) ** k
closed = {(k * (k - 1) // 2, k): (-1) ** k for k in range(-N, N + 2) if k * (k - 1) // 2 <= N}
terms = sorted(Wsum, key=lambda t: t[1])
print(f"Weyl side to q^{N}: {len(Wsum)} terms; u-powers {[t[1] for t in terms]}")
print(f"  q-powers {[t[0] for t in terms]}; signs {''.join('+' if Wsum[t] > 0 else '-' for t in terms)}")
P1 = product(1)
print(f"product side, {3 * N + 1} factors: {len(P1)} nonzero terms, equal to Weyl side: {yn(P1 == Wsum)}; closed sum (-1)^k u^k q^(k(k-1)/2) equal: {yn(closed == Wsum)}")
assert P1 == Wsum == closed
for mult in (0, 2):
    Pm = product(mult)
    bad = sorted(t for t in set(Pm) | set(Wsum) if Pm.get(t, 0) != Wsum.get(t, 0))
    print(f"imaginary multiplicity {mult}: first wrong term at q^{bad[0][0]} u^{bad[0][1]}, {len(bad)} coefficients wrong")
    assert bad
print("ALL CHECKS PASS")

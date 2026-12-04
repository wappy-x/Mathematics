# The Heisenberg group and Stone-von Neumann -- the check behind the card.
# Standard library only: complex numbers are Python's own, every matrix
# product is written out.  The group is triples (a, b, c) of whole numbers
# mod 3 with (a,b,c)(x,y,z) = (a+x, b+y, c+z+a*y); X shifts, Z is the clock.
from math import cos, sin, pi, exp

def mul(A, B):
    return [[sum(A[i][k] * B[k][j] for k in range(len(B))) for j in range(len(B[0]))]
            for i in range(len(A))]

def mpow(A, k):
    out = [[complex(i == j) for j in range(len(A))] for i in range(len(A))]
    for _ in range(k):
        out = mul(out, A)
    return out

def scale(s, A):
    return [[s * x for x in row] for row in A]

def close(A, B):
    return all(abs(x - y) < 1e-12 for ra, rb in zip(A, B) for x, y in zip(ra, rb))

def tr(A):
    return sum(A[i][i] for i in range(len(A)))

def c(z):                                   # one fixed format for a complex number
    return f"{round(z.real, 6) + 0.0:+.6f}{round(z.imag, 6) + 0.0:+.6f}i"

def yn(claim):
    return "yes" if claim else "no"

def group(n):
    els = [(a, b, k) for a in range(n) for b in range(n) for k in range(n)]
    op = lambda g, h: ((g[0] + h[0]) % n, (g[1] + h[1]) % n, (g[2] + h[2] + g[0] * h[1]) % n)
    inv = lambda g: ((-g[0]) % n, (-g[1]) % n, (g[0] * g[1] - g[2]) % n)
    return els, op, inv

def is_rep(rep, els, op):                   # rep(g h) = rep(g) rep(h) for every pair
    return all(close(rep(op(g, h)), mul(rep(g), rep(h))) for g in els for h in els)

def pairing(rep1, rep2, els):               # character inner product (1/|G|) sum tr1 conj(tr2)
    return sum(tr(rep1(g)) * tr(rep2(g)).conjugate() for g in els) / len(els)

w = complex(cos(2 * pi / 3), sin(2 * pi / 3))
X = [[complex(i == (j + 1) % 3) for j in range(3)] for i in range(3)]      # X e_j = e_(j+1)
Z = [[complex(i == j) * w ** j for j in range(3)] for i in range(3)]       # Z e_j = w^j e_j
G, op, inv = group(3)
rho = lambda g, k=1: scale(w ** (k * g[2]), mul(mpow(X, g[1]), mpow(Z, (k * g[0]) % 3)))
rho2 = lambda g: rho(g, 2)                                                 # the complex conjugate
print(f"omega = {c(w)}; group size {len(G)}")
print(f"ZX = omega XZ: {yn(close(mul(Z, X), scale(w, mul(X, Z))))}")
print(f"rho and its conjugate respect all {len(G) ** 2} products: {yn(is_rep(rho, G, op))} {yn(is_rep(rho2, G, op))}")
n11, n12 = pairing(rho, rho, G), pairing(rho, rho2, G)
print(f"<chi,chi> = {n11.real:.6f} (irreducible); <chi,conj chi> = {abs(n12):.6f} (different)")
centre = [g for g in G if all(op(g, h) == op(h, g) for h in G)]
comms = sorted({op(op(g, h), op(inv(g), inv(h))) for g in G for h in G})
classes = {frozenset(op(op(h, g), inv(h)) for h in G) for g in G}
print(f"centre {centre}; commutators {comms}")
print(f"conjugacy classes {len(classes)}; one-dimensional characters {len(G) // len(comms)}")
n1 = len(G) // len(comms)                                                  # sizes from counts, Step 4:
dims = [1] * n1 + [round((len(G) / len(centre)) ** 0.5)] * (len(classes) - n1)  # d^2 = |G| / |centre|
print(f"irreducibles {len(dims)} = classes {len(classes)}; sum of squares {sum(d * d for d in dims)}")
A = [g for g in G if g[1] == 0]                                            # maximal abelian subgroup
chi = lambda g: w ** g[2]
induced = lambda g: sum(chi(op(op(inv(h), g), h)) for h in G if op(op(inv(h), g), h)[1] == 0) / len(A)
print(f"induced from A = (a, 0, c), {len(A)} elements: character agrees on all 27: "
      f"{yn(all(abs(induced(g) - tr(rho(g))) < 1e-12 for g in G))}")
for g in [(0, 0, 0), (0, 0, 1), (0, 0, 2), (1, 0, 0), (0, 1, 0)]:
    print(f"  trace of rho{g} = {c(tr(rho(g)))}")

def intertwiner(Xp, Zp):                    # the proof as an algorithm
    n = len(Xp)
    proj = scale(1 / 3, [[sum(mpow(Zp, k)[i][j] for k in range(3)) for j in range(n)] for i in range(n)])
    m = round(tr(proj).real)                # multiplicity: the eigenvalue-1 space's size
    col = next(j for j in range(n) if any(abs(proj[i][j]) > 1e-9 for i in range(n)))
    v = [proj[i][col] for i in range(n)]
    v = [x / sum(abs(y) ** 2 for y in v) ** 0.5 for x in v]
    cols = [[sum(mpow(Xp, j)[i][k] * v[k] for k in range(n)) for i in range(n)] for j in range(3)]
    return m, [[cols[j][i] for j in range(3)] for i in range(n)]

Xinv = mpow(X, 2)
m, U = intertwiner(Z, Xinv)                 # a second pair: X' = Z, Z' = X^-1
Ustar = [[U[j][i].conjugate() for j in range(3)] for i in range(3)]
F = [[w ** (i * j) / 3 ** 0.5 for j in range(3)] for i in range(3)]
print(f"second pair X' = Z, Z' = X^-1 obeys Z'X' = omega X'Z': {yn(close(mul(Xinv, Z), scale(w, mul(Z, Xinv))))}")
print(f"intertwiner U, multiplicity {m}; U*U = I: {yn(close(mul(Ustar, U), mpow(X, 0)))}")
print(f"U X = X' U: {yn(close(mul(U, X), mul(Z, U)))}; U Z = Z' U: {yn(close(mul(U, Z), mul(Xinv, U)))}")
print(f"U equals the discrete Fourier transform: {yn(close(U, F))}; U[1][1] = {c(U[1][1])}")
Zg, Xg = rho((2, 1, 0)), rho((1, 1, 0))     # house matrix [[2, 1], [1, 1]] moves (1,0), (0,1)
mg, Ug = intertwiner(Xg, Zg)
Ugs = [[Ug[j][i].conjugate() for j in range(3)] for i in range(3)]
okg = close(mul(Zg, Xg), scale(w, mul(Xg, Zg))) and close(mul(Ug, X), mul(Xg, Ug)) and close(mul(Ug, Z), mul(Zg, Ug))
print(f"house matrix [[2, 1], [1, 1]] mod 3, det {(2 * 1 - 1 * 1) % 3}: new pair obeys the rule and "
      f"is intertwined: {yn(okg)}; multiplicity {mg}; unitary: {yn(close(mul(Ugs, Ug), mpow(X, 0)))}")
dsum = lambda A, B: [r + [0j] * 3 for r in A] + [[0j] * 3 + r for r in B]
X6, Z6 = dsum(X, X), dsum(Z, Z)
eig = [round(tr(scale(1 / 3, [[sum(w ** (-e * k) * mpow(Z6, k)[i][j] for k in range(3))
       for j in range(6)] for i in range(6)])).real) for e in range(3)]
print(f"breaks 1, rho + rho: <chi,chi> = {pairing(lambda g: dsum(rho(g), rho(g)), lambda g: dsum(rho(g), rho(g)), G).real:.6f}; "
      f"eigenspaces of Z {eig}; multiplicity {intertwiner(X6, Z6)[0]}")
chars1 = [(lambda e, f: (lambda g: [[w ** (e * g[0] + f * g[1])]]))(e, f) for e in range(3) for f in range(3)]
gram1 = [[pairing(s, t, G) for t in chars1] for s in chars1]               # centre acts trivially
ok1 = all(is_rep(t, G, op) for t in chars1)
print(f"breaks 2, hbar = 0 (ZX = XZ): {len(chars1)} one-dimensional representations: {yn(ok1)}; "
      f"Gram matrix is I: {yn(all(abs(gram1[i][j] - (i == j)) < 1e-12 for i in range(9) for j in range(9)))}")
G4, op4, _ = group(4)
X2, Z2 = [[0j, 1], [1, 0j]], [[1, 0j], [0j, -1]]
base = lambda g: scale((-1) ** g[2], mul(mpow(X2, g[1]), mpow(Z2, g[0])))
twists = [(lambda e, f: (lambda g: scale(1j ** (e * g[0] + f * g[1]), base(g))))(e, f)
          for e in range(2) for f in range(2)]
gram = [[pairing(s, t, G4) for t in twists] for s in twists]
print(f"breaks 3, mod 4, centre acting by (-1)^c: 4 two-dimensional representations: "
      f"{yn(all(is_rep(t, G4, op4) for t in twists))}; Gram matrix is I: "
      f"{yn(all(abs(gram[i][j] - (i == j)) < 1e-12 for i in range(4) for j in range(4)))}")
print(f"  trace at (2,0,0): {c(tr(twists[0]((2, 0, 0))))} vs {c(tr(twists[2]((2, 0, 0))))}")
hb, s, t, x, h = 1.0, 0.5, 2.0, 0.3, 1e-4                                  # the real line, hbar = 1
f = lambda y: complex(exp(-y * y / 2))
slide = lambda g: (lambda y: g(y + s * hb))                                # e^{isP}: slide by s hbar
modulate = lambda g: (lambda y: complex(cos(t * y), sin(t * y)) * g(y))    # e^{itQ}: times e^{ity}
VU, UV = slide(modulate(f))(x), modulate(slide(f))(x)                      # both orders, at x
Pf = lambda g, y: -1j * hb * (g(y + h) - g(y - h)) / (2 * h)
QPf, PQf = x * Pf(f, x), Pf(lambda y: y * f(y), x)
print(f"Weyl: ratio {c(VU / UV)}; e^(i hbar s t) = {c(complex(cos(hb * s * t), sin(hb * s * t)))}")
print(f"[Q,P]f / f at x = 0.3 by differences: {c((QPf - PQf) / f(x))}; i hbar = {c(1j * hb)}")
assert close(mul(Z, X), scale(w, mul(X, Z))) and is_rep(rho, G, op) and is_rep(rho2, G, op)
assert abs(n11 - 1) < 1e-12 and abs(n12) < 1e-12                          # irreducible, inequivalent
assert len(centre) == 3 and comms == centre and len(classes) == 11 == len(dims)
assert sum(d * d for d in dims) == len(G) and dims[-1] == len(X)           # 9 x 1 + 2 x 9 = 27
assert all(abs(induced(g) - tr(rho(g))) < 1e-12 for g in G)                # induced = Schrodinger
assert m == 1 and close(mul(U, X), mul(Z, U)) and close(mul(U, Z), mul(Xinv, U)) and close(U, F)
assert okg and mg == 1 and close(mul(Ugs, Ug), mpow(X, 0))
assert eig == [2, 2, 2] and ok1 and all(abs(gram[i][j] - (i == j)) < 1e-12 for i in range(4) for j in range(4))
assert abs(VU / UV - complex(cos(hb * s * t), sin(hb * s * t))) < 1e-12 and abs((QPf - PQf) / f(x) - 1j * hb) < 1e-6
print("ALL CHECKS PASS")

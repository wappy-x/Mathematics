# Linear algebraic groups -- the check behind the card.  Standard library only.
# Exact arithmetic throughout: fractions for the circle group over Q, whole
# numbers mod p over finite fields.  Nothing imported counts points or takes ranks.
from fractions import Fraction as F

def pt(v):                                   # a point or a row as text: (3/5, 4/5)
    return "(" + ", ".join(str(c) for c in v) + ")"

def mat(m):
    return "[" + ", ".join(pt(r) for r in m) + "]"

def cmul(a, b, p=0):                         # the circle's law: (x, y)(x', y')
    x, y = a[0] * b[0] - a[1] * b[1], a[0] * b[1] + b[0] * a[1]
    return (x % p, y % p) if p else (x, y)

def mmul(a, b, p=0):                         # 2 x 2 matrix product, row by column
    m = tuple(tuple(sum(a[i][k] * b[k][j] for k in range(2)) for j in range(2)) for i in range(2))
    return tuple(tuple(c % p for c in r) for r in m) if p else m

def rho(g, p=0):                             # translate x and y by g; read off coefficients
    e, j = (1, 0), (0, 1)                    # x is 1 at e and 0 at j; y the other way
    eg, jg = cmul(e, g, p), cmul(j, g, p)
    return ((eg[0], eg[1]), (jg[0], jg[1]))  # entry (r, c): function c's coefficient on basis r

def det(m, p=0):
    d = m[0][0] * m[1][1] - m[0][1] * m[1][0]
    return d % p if p else d

def yn(claim):
    return "yes" if claim else "no"

def circle(p):
    return [(x, y) for x in range(p) for y in range(p) if (x * x + y * y) % p == 1]

def mats(p):
    return [((a, b), (c, d)) for a in range(p) for b in range(p) for c in range(p) for d in range(p)]

P = 1000003                                  # a prime; ranks are taken mod P

def rank(rows):                              # row reduction mod P
    rows, rk = [list(r) for r in rows], 0
    for c in range(len(rows[0])):
        piv = next((i for i in range(rk, len(rows)) if rows[i][c]), None)
        if piv is None:
            continue
        rows[rk], rows[piv] = rows[piv], rows[rk]
        inv = pow(rows[rk][c], P - 2, P)
        for i in range(len(rows)):
            if i != rk and rows[i][c]:
                f = rows[i][c] * inv % P
                rows[i] = [(a - f * b) % P for a, b in zip(rows[i], rows[rk])]
        rk += 1
    return rk

def translates(f, n):                        # rows: f(x + g) for g < n, sampled at x < n
    return [[f(x + g) for x in range(n)] for g in range(n)]

g = (F(3, 5), F(4, 5))
g2, ginv, e = cmul(g, g), (g[0], -g[1]), (F(1), F(0))
ug = (g[0], g[1])                            # u = x + iy as (real, imaginary)
ug2 = (ug[0] * ug[0] - ug[1] * ug[1], 2 * ug[0] * ug[1])
uv = g[0] * g[0] + g[1] * g[1]               # (x + iy)(x - iy)
print(f"circle point g = {pt(g)}: {g[0]**2} + {g[1]**2} = {uv}")
print(f"g*g = {pt(g2)}; g*g^-1 = {pt(cmul(g, ginv))}; on the circle: {g2[0]**2} + {g2[1]**2} = {g2[0]**2 + g2[1]**2}")
print(f"u = x + iy: u(g)^2 = {pt(ug2)} = u(g*g); u(g) v(g) = {uv}")
print(f"rho(g) on span(x, y) = {mat(rho(g))}; rho(g*g) = {mat(rho(g2))}")
print(f"rho(g) rho(g) = rho(g*g): {yn(mmul(rho(g), rho(g)) == rho(g2))}; det rho(g) = {det(rho(g))}; rho(g^-1) = {mat(rho(ginv))}")
ga = lambda t: ((1, t), (0, 1))
print(f"G_a in GL_2: ga(2) ga(5) = {mat(mmul(ga(2), ga(5)))} = ga(7)")
print("p | circle points | G_m points p - 1 | p mod 4")
for p in (3, 5, 7, 13):
    c = circle(p)
    closed = all(cmul(a, b, p) in c for a in c for b in c)
    hom = all(mmul(rho(a, p), rho(b, p), p) == rho(cmul(a, b, p), p) for a in c for b in c)
    inj = len({rho(a, p) for a in c}) == len(c)
    print(f"{p} | {len(c)} | {p - 1} | {p % 4}; closed {yn(closed)}; rho one-to-one homomorphism {yn(hom and inj)}")
    assert closed and hom and inj and len(c) == (p - 1 if p % 4 == 1 else p + 1)
c5 = circle(5)                               # over F_5, i = 2 since 2^2 = -1
umap = {a: (a[0] + 2 * a[1]) % 5 for a in c5}
iso = sorted(umap.values()) == [1, 2, 3, 4] and all(
    umap[cmul(a, b, 5)] == umap[a] * umap[b] % 5 for a in c5 for b in c5)
print(f"F_5: u = x + 2y sends the circle onto 1, 2, 3, 4 and products to products: {yn(iso)}")
q = 3
M = mats(q)
GL = [m for m in M if det(m, q)]
SL = [m for m in GL if det(m, q) == 1]
B = [m for m in GL if m[1][0] == 0]
s = ((0, 1), (1, 0))
BsB = {mmul(mmul(b1, s, q), b2, q) for b1 in B for b2 in B}
O2 = [m for m in M if mmul(((m[0][0], m[1][0]), (m[0][1], m[1][1])), m, q) == ((1, 0), (0, 1))]
SO2 = [m for m in O2 if det(m, q) == 1]
slc = all(mmul(a, b, q) in SL for a in SL for b in SL)
print(f"F_{q}: 2x2 matrices {len(M)}; GL_2 {len(GL)}; formula (q^2-1)(q^2-q) = {(q*q-1)*(q*q-q)}")
print(f"F_{q}: SL_2 {len(SL)}; formula q(q^2-1) = {q*(q*q-1)}; GL_2 / (q - 1) = {len(GL) // (q - 1)}; closed {yn(slc)}")
print(f"F_{q}: B {len(B)}; BsB {len(BsB)}; B and BsB together {len(set(B) | BsB)}")
print(f"F_{q}: O_2 {len(O2)}; det +1 (SO_2) {len(SO2)}; det -1 {len(O2) - len(SO2)}; index {len(O2) // len(SO2)}")
assert len(GL) == (q*q-1)*(q*q-q) == 48 and len(SL) == q*(q*q-1) == 24 and slc
assert len(B) == 12 and len(BsB) == 36 and len(set(B) | BsB) == 48 and ((1, 1), (0, 1)) in B
assert len(SO2) == len(circle(3)) == 4 and len(O2) == 8
sq = lambda n: n * n % P
bump = lambda n: pow(1 + n * n, P - 2, P)
r1 = [rank(translates(sq, n)) for n in range(3, 8)]
r2 = [rank(translates(bump, n)) for n in range(3, 8)]
print(f"rank of n translates of t^2, n = 3..7: {r1}")
print(f"rank of n translates of 1/(1 + t^2), n = 3..7: {r2}")
shift = all(row == [(x * x + 2 * h * x + h * h) % P for x in range(7)] for h, row in enumerate(translates(sq, 7)))
print(f"translate of t^2 by h equals t^2 + 2h t + h^2, for h < 7 at t < 7: {yn(shift)}")
assert r1 == [3, 3, 3, 3, 3] and r2 == [3, 4, 5, 6, 7] and shift
print(f"mistake 1, circle taken as G_m over F_3: {len(circle(3))} points against {3 - 1}")
print(f"mistake 2, all 2x2 matrices as a group: {len(M) - len(GL)} of {len(M)} have no inverse")
print(f"mistake 3, O_2 taken as one piece: {len(O2) - len(SO2)} of its {len(O2)} points over F_3 have det -1")
print(f"mistake 4, translating 1/(1 + t^2): 7 translates span {r2[-1]} dimensions, still growing")
print("figure, circle e (1, 0) g (3/5, 4/5) g^2 (-7/25, 24/25) g^-1 (3/5, -4/5); "
      "hyperbola uv = 1 e (1, 1) a (2, 1/2) a^2 (4, 1/4) a^-1 (1/2, 2) -e (-1, -1)")
assert g2 == (F(-7, 25), F(24, 25)) and ug2 == g2 and uv == 1 and rho(ginv) == ((g[0], -g[1]), (g[1], g[0]))
assert rho(g) == ((g[0], g[1]), (-g[1], g[0])) and mmul(rho(g), rho(g)) == rho(g2) and cmul(g, ginv) == e and iso
print("ALL CHECKS PASS")

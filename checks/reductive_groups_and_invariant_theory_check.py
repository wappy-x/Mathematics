# Reductive groups and invariant theory -- the check behind the card.  Standard library only.
# Exact fractions for polynomials, ranks and orbits; floats only for the circle average.
from fractions import Fraction as F
import math

def padd(p, q, s=1):                         # p + s*q; a polynomial is {exponents: coefficient}
    r = dict(p)
    for m, c in q.items():
        r[m] = r.get(m, 0) + s * c
    return {m: c for m, c in r.items() if c != 0}
def pmul(p, q):
    r = {}
    for m, c in p.items():
        for n, d in q.items():
            k = tuple(a + b for a, b in zip(m, n))
            r[k] = r.get(k, 0) + c * d
    return {m: c for m, c in r.items() if c != 0}
def ev(p, pt):
    return sum(c * math.prod(v ** e for v, e in zip(pt, m)) for m, c in p.items())
def show(p, names="xy"):                     # leading term first: higher degree, then lex
    out = ""
    for m in sorted(p, key=lambda m: (-sum(m), [-e for e in m])):
        c, a, mono = p[m], abs(p[m]), "".join(v + (f"^{e}" if e > 1 else "") for v, e in zip(names, m) if e)
        term = mono if a == 1 and mono else (f"{a} {mono}" if a.denominator > 1 else f"{a}{mono}").strip()
        out += (" - " if c < 0 else " + ") + term if out else ("-" if c < 0 else "") + term
    return out or "0"
def fl(v):                                   # a list or matrix as text, fractions as 1/3
    return "[" + ", ".join(fl(x) if isinstance(x, (list, tuple)) else str(x) for x in v) + "]"
def R(p):                                    # G_m Reynolds operator: keep the weight-0 terms
    return {m: c for m, c in p.items() if m[0] == m[1]}
def circle_avg(p, n, pt):                    # average f(z x, y / z) over the n-th roots of unity
    zs = [complex(math.cos(2 * math.pi * j / n), math.sin(2 * math.pi * j / n)) for j in range(n)]
    return sum(ev({m: float(c) for m, c in p.items()}, (z * pt[0], pt[1] / z)) for z in zs) / n
def rank(cols):                              # exact row reduction over Q
    rows, rk = [list(r) for r in zip(*cols)], 0
    for c in range(len(cols)):
        piv = next((i for i in range(rk, len(rows)) if rows[i][c] != 0), None)
        if piv is None:
            continue
        rows[rk], rows[piv] = rows[piv], rows[rk]
        for i in range(len(rows)):
            if i != rk and rows[i][c] != 0:
                f = rows[i][c] / rows[rk][c]
                rows[i] = [a - f * b for a, b in zip(rows[i], rows[rk])]
        rk += 1
    return rk
def subst(p, imgs):                          # replace variable i by the polynomial imgs[i]
    out = {}
    for m, c in p.items():
        t = {(0,) * len(m): F(c)}
        for img, e in zip(imgs, m):
            for _ in range(e):
                t = pmul(t, img)
        out = padd(out, t)
    return out

f = {(2, 2): F(1), (3, 0): F(1), (0, 1): F(1)}
print(f"G_m on the plane, t.(x, y) = (tx, y/t); f = {show(f)}")
print(f"rod of 2 m at 3 kg per m, units changed by t = 100: {fl([2 * 100, F(3, 100)])}; xy = {2 * 3} and {200 * F(3, 100)}")
print(f"weights a - b of the terms: {[m[0] - m[1] for m in sorted(f, key=lambda m: -sum(m))]}")
print(f"Reynolds R(f) = {show(R(f))}; R(f)(2, 3) = {ev(R(f), (2, 3))}; f(2, 3) = {ev(f, (2, 3))}")
a8, a3 = circle_avg(f, 8, (2, 3)), circle_avg(f, 3, (2, 3))
print(f"circle average over 8 points at (2, 3): {a8.real:.6f}; over 3 points: {a3.real:.6f}")
gmi, pxy = [sum(1 for a in range(d + 1) if a == d - a) for d in range(9)], [1 - d % 2 for d in range(9)]
print(f"G_m invariants of degree 0..8: {gmi}; powers of xy: {pxy}")
assert abs(a8 - ev(R(f), (2, 3))) < 1e-9 and abs(a3 - 44) < 1e-9 and gmi == pxy   # weight-0 monomials are powers of xy
xy, one = {(1, 1): F(1)}, {(0, 0): F(1)}
g1, g2 = padd(xy, one, -1), padd(xy, {(0, 0): F(4)}, -1)
f1 = padd({m: c / 3 for m, c in g1.items()}, pmul({(1, 0): F(1)}, pmul(g1, g2)))
f2 = padd(one, f1, -1)
W1, W2 = [(1, 1), (2, F(1, 2)), (F(1, 3), 3)], [(1, 4), (2, 2), (4, 1), (8, F(1, 2))]
print(f"separate xy = 1 from xy = 4: f1 = {show(f1)}")
print(f"f1 on xy = 1: {fl([ev(f1, q) for q in W1])}; f2 = 1 - f1 on xy = 4: {fl([ev(f2, q) for q in W2])}")
print(f"f1 at (1, 2) and (2, 1), one orbit: {ev(f1, (1, 2))}, {ev(f1, (2, 1))}")
print(f"R(f1) = {show(R(f1))}: at (1, 2) and (2, 1) {ev(R(f1), (1, 2))}, {ev(R(f1), (2, 1))}; "
      f"R(f1) + R(f2) = {show(padd(R(f1), R(f2)))}")
assert all(ev(f1, q) == 0 for q in W1) and all(ev(f2, q) == 0 for q in W2)
assert R(f1) == {m: c / 3 for m, c in g1.items()} and padd(R(f1), R(f2)) == one
A, B, C = {(1, 0, 0): F(1)}, {(0, 1, 0): F(1)}, {(0, 0, 1): F(1)}
U = [A, padd(B, A, 2), padd(padd(A, B), C)]  # x -> x + y:  (a, b, c) -> (a, b + 2a, a + b + c)
L = [padd(padd(A, B), C), padd(B, C, 2), C]  # y -> x + y:  (a, b, c) -> (a + b + c, b + 2c, c)
disc = padd(pmul(B, B), pmul(A, C), -4)
print(f"SL_2 on ax^2 + bxy + cy^2: disc = {show(disc, 'abc')}; fixed by U and L: "
      f"{'yes' if subst(disc, U) == disc == subst(disc, L) else 'no'}")
q0 = [F(1), F(5), F(6)]
q2 = [ev(subst(subst(X, U), U), q0) for X in (A, B, C)]
print(f"x^2 + 5xy + 6y^2 = (x + 2y)(x + 3y): disc {ev(disc, q0)}; after x -> x + 2y: {fl(q2)}, disc {ev(disc, q2)}")
dims = []
for d in range(7):
    mons = [(i, j, d - i - j) for i in range(d + 1) for j in range(d + 1 - i)]
    cols = []
    for m in mons:
        du, dl = padd(subst({m: F(1)}, U), {m: F(1)}, -1), padd(subst({m: F(1)}, L), {m: F(1)}, -1)
        cols.append([du.get(n, 0) for n in mons] + [dl.get(n, 0) for n in mons])
    dims.append(len(mons) - rank(cols))
print(f"SL_2 invariants of degree 0..6 (kernel of U - 1 and L - 1): {dims}")
assert dims == [1 - d % 2 for d in range(7)] and subst(disc, U) == disc == subst(disc, L)
p = 7
pts = [(x, y) for x in range(p) for y in range(p)]
def orbits(act, ts):
    seen, out = set(), []
    for q in pts:
        if q not in seen:
            o = {act(q, t) for t in ts}
            seen |= o
            out.append(o)
    return out
gm = orbits(lambda q, t: (q[0] * t % p, q[1] * pow(t, -1, p) % p), range(1, p))
ga = orbits(lambda q, t: ((q[0] + t * q[1]) % p, q[1]), range(p))
fib0 = sorted(len(o) for o in gm if min(o)[0] * min(o)[1] % p == 0)
print(f"F_7, G_m: {len(gm)} orbits; xy takes {len({x * y % p for x, y in pts})} values; "
      f"fibre over 0 has orbits of sizes {fib0}")
lines = [(1, 0)] + [(u, 1) for u in range(p)]
kept = [v for v in lines if any(((v[0] + v[1]) % p, v[1]) == (s * v[0] % p, s * v[1] % p) for s in range(1, p))]
print(f"F_7, G_a: {len(ga)} orbits; y takes {len({y for x, y in pts})} values; "
      f"orbits over y = 0: {sum(1 for o in ga if min(o)[1] == 0)}, each of size 1")
print(f"F_7, G_a: lines through 0: {len(lines)}; kept by [[1, 1], [0, 1]]: {len(kept)} {fl(kept)}")
assert len(gm) == (p - 1) + 3 and fib0 == [1, 6, 6] and len(ga) == (p - 1) + p and kept == [(1, 0)]
assert all(len({x * y % p for x, y in o}) == 1 for o in gm)  # xy is constant on every G_m orbit
mats = [((a, b), (c, d)) for a in range(3) for b in range(3) for c in range(3) for d in range(3)]
mm = lambda x, y: tuple(tuple(sum(x[i][k] * y[k][j] for k in range(2)) % 3 for j in range(2)) for i in range(2))
gl = [m for m in mats if (m[0][0] * m[1][1] - m[0][1] * m[1][0]) % 3]
inv3 = {g: next(h for h in gl if mm(g, h) == ((1, 0), (0, 1))) for g in gl}
cls = {frozenset(mm(mm(g, m), inv3[g]) for g in gl) for m in mats}
td = {((m[0][0] + m[1][1]) % 3, (m[0][0] * m[1][1] - m[0][1] * m[1][0]) % 3) for m in mats}
print(f"GL_2(F_3), {len(gl)} members, conjugating 81 matrices: {len(cls)} orbits; (trace, det) takes {len(td)} values")
assert len(gl) == 48 and len(cls) == 3 * 3 + 3 and len(td) == 9
lam = lambda m, t=F(1, 10): ((m[0][0], t * m[0][1]), (m[1][0] / t, m[1][1]))  # diag(t, 1) m diag(1/t, 1)
print(f"lambda(t) = diag(t, 1), t = 1/10: [[1, 1], [0, 1]] -> {fl(lam(((1, 1), (0, 1))))}; "
      f"[[0, 1], [0, 0]] -> {fl(lam(((0, 1), (0, 0))))}")
wts = lambda q: sorted({2 - 2 * i for i in range(3) if q[i] != 0}, reverse=True)
sq = [ev(subst(X, [A, padd(B, A, -2), padd(padd(A, B, -1), C)]), [F(1), F(2), F(1)]) for X in (A, B, C)]
print(f"diag(t, 1/t) on forms: (x + y)^2 weights {wts([1, 2, 1])}; after x -> x - y it is {fl(sq)}, "
      f"weights {wts(sq)}; xy weights {wts([0, 1, 0])}, disc {ev(disc, [0, 1, 0])}")
assert sq == [1, 0, 0] and ev(disc, [1, 2, 1]) == 0
print(f"mistake 1, G_a: lines kept {len(kept)} of {len(lines)}, no kept complement; 7 closed orbits share y = 0")
print(f"mistake 2, every orbit a point: {len(gm)} orbits against {p} quotient points over F_7")
print(f"mistake 3, averaging over 3 points: {a3.real:.6f} instead of {a8.real:.6f}; x^3 survives")
print(f"mistake 4, one cocharacter only: (x + y)^2 shows weights {wts([1, 2, 1])}, yet disc = 0 and it is unstable")
print("ALL CHECKS PASS")

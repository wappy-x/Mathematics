# Group schemes by their points and by their coordinate rings: mu_n, alpha_p, G_a, G_m, GL_2.
# Standard library only, exact integers. A group scheme is (f, D, unit, S): coordinate ring Z[x]/(f),
# f monic (None: no equation); comultiplication x -> D(X, Y), with X = x (x) 1 and Y = 1 (x) x;
# counit x -> unit; antipode x -> S(x). Arithmetic is mod p, or over Z when p = 0.
from math import gcd

X, Y, Z, ONE = {(1, 0, 0): 1}, {(0, 1, 0): 1}, {(0, 0, 1): 1}, {(0, 0, 0): 1}
def md(c, p): return c % p if p else c
def clean(a, p): return {e: md(c, p) for e, c in a.items() if md(c, p)}
def add(a, b, p):
    r = dict(a)
    for e, c in b.items(): r[e] = r.get(e, 0) + c
    return clean(r, p)
def mul(a, b, p):
    r = {}
    for ea, ca in a.items():
        for eb, cb in b.items():
            e = (ea[0] + eb[0], ea[1] + eb[1], ea[2] + eb[2]); r[e] = r.get(e, 0) + ca * cb
    return clean(r, p)
def compose(g, subs, p):  # g(subs[0], subs[1], subs[2]), each subs a polynomial
    r = {}
    for e, c in g.items():
        t = {(0, 0, 0): c}
        for v in range(3):
            for _ in range(e[v]): t = mul(t, subs[v], p)
        r = add(r, t, p)
    return r
def red(a, f, p):  # reduce every variable modulo the monic f: x^n -> x^n - f(x)
    if f is None: return clean(a, p)
    n, a = len(f) - 1, dict(a)
    while True:
        big = [(e, v) for e in a for v in range(3) if e[v] >= n]
        if not big: return clean(a, p)
        e, v = big[0]; c = a.pop(e)
        for i, fi in enumerate(f[:-1]):
            e2 = list(e); e2[v] += i - n; e2 = tuple(e2); a[e2] = md(a.get(e2, 0) - c * fi, p)
        a = clean(a, p)
def poly1(cs): return {(i, 0, 0): c for i, c in enumerate(cs) if c}
def mu(n): return ([-1] + [0] * (n - 1) + [1], mul(X, Y, 0), 1, poly1([0] * (n - 1) + [1]))
def alpha(q): return ([0] * q + [1], add(X, Y, 0), 0, {(1, 0, 0): -1})
GA = (None, add(X, Y, 0), 0, {(1, 0, 0): -1})
BAD = ([-1, 0, 1], add(X, Y, 0), 0, {(1, 0, 0): -1})  # mistake: mu_2's ring with the additive law
def hopf(G, p):  # the four axioms, checked in the coordinate ring, no points used
    f, D, u, S = G; U = {(0, 0, 0): u} if u else {}
    ok = f is None or red(compose(poly1(f), [D, {}, {}], p), f, p) == {}
    co = red(compose(D, [D, Z, {}], p), f, p) == red(compose(D, [X, compose(D, [Y, Z, {}], p), {}], p), f, p)
    cu = red(compose(D, [X, U, {}], p), f, p) == red(X, f, p)
    an = red(compose(D, [S, X, {}], p), f, p) == clean(U, p)
    return ok, co, cu, an
def dm(a, b, p): return (a[0] * b[0] % p, (a[0] * b[1] + a[1] * b[0]) % p)  # dual numbers, e^2 = 0
def ev(g, xs, p):  # g at dual numbers xs = (x, y)
    r = (0, 0)
    for e, c in g.items():
        t = (c % p, 0)
        for v in range(2):
            for _ in range(e[v]): t = dm(t, xs[v], p)
        r = ((r[0] + t[0]) % p, (r[1] + t[1]) % p)
    return r
def points(G, p, dual):  # G(F_p) or G(F_p[e]) as solutions of f = 0, by enumeration
    f = G[0]; R = [(a, b) for a in range(p) for b in (range(p) if dual else [0])]
    return [r for r in R if f is None or ev(poly1(f), (r, (0, 0)), p) == (0, 0)]
def group_ok(G, pts, p):  # closure, unit and inverses, with the law read off D and S
    D, u, S = G[1], (G[2] % p, 0), G[3]
    cl = all(ev(D, (r, s), p) in pts for r in pts for s in pts)
    return cl and u in pts and all(ev(D, (ev(S, (r, (0, 0)), p), r), p) == u for r in pts)
def tangent_dim(G, p):  # dim of m/m^2 from the ring alone: 1 exactly when f'(unit) = 0 mod p
    f = G[0]; return 1 if f is None or sum(i * c * G[2] ** (i - 1) for i, c in enumerate(f) if i) % p == 0 else 0
yn = lambda b: "yes" if b else "NO"
def name(f): return "Z" if f == 0 else f"F_{f}"

print("rings: F_p = integers mod p; F_p[e] = dual numbers a + b e with e^2 = 0; Z exact")
for nm, G, p in [("mu_2", mu(2), 0), ("mu_2", mu(2), 2), ("mu_3", mu(3), 3), ("alpha_2", alpha(2), 2),
                 ("alpha_3", alpha(3), 3), ("G_a", GA, 0)]:
    h = hopf(G, p); assert all(h)
    print(f"{nm} over {name(p)}: Delta well defined {yn(h[0])}, coassociative {yn(h[1])}, counit {yn(h[2])}, antipode {yn(h[3])}")
rows = []
for nm, G, p in [("mu_2", mu(2), 3), ("mu_2", mu(2), 5), ("mu_2", mu(2), 2), ("alpha_2", alpha(2), 2),
                 ("mu_3", mu(3), 3), ("alpha_3", alpha(3), 3), ("G_a", GA, 3)]:
    P0, P1 = points(G, p, False), points(G, p, True); assert group_ok(G, P1, p)
    ker = [r for r in P1 if r[0] == G[2] % p]; d = tangent_dim(G, p); assert len(ker) == p ** d
    rows.append((nm, p, len(P0), len(P1)))
    show = ", ".join(((f"{a} + " if a else "") + (f"{b}e" if b > 1 else "e")) if b else str(a) for a, b in ker)
    print(f"{nm} over F_{p}: |G(F_{p})| = {len(P0)}, |G(F_{p}[e])| = {len(P1)}; above the unit: {show}; tangent dim {d}")
ee, tt = ev(mu(2)[1], ((1, 1), (1, 1)), 2), ev(mu(2)[1], ((2, 0), (2, 0)), 3); assert ee == tt == (1, 0)
print(f"products read off Delta: in mu_2(F_3), 2 x 2 = {tt[0]}; in mu_2(F_2[e]), (1 + e)(1 + e) = 1 + 2e = {ee[0]}")
for p in (2, 3, 5):  # mu_n for n = 2..6: points against gcd(n, p - 1), tangent dims against p | n
    c = [len(points(mu(n), p, False)) for n in range(2, 7)]; t = [tangent_dim(mu(n), p) for n in range(2, 7)]
    tb = [len([r for r in points(mu(n), p, True) if r[0] == 1]) for n in range(2, 7)]
    assert c == [gcd(n, p - 1) for n in range(2, 7)] and tb == [p ** d for d in t]
    print(f"mu_n over F_{p}, n = 2..6: points {c} = gcd(n, {p - 1}); tangent dims {t}; 1 exactly when {p} divides n")
print(f"mu_n over Q, n = 2..6: f'(1) = n = {list(range(2, 7))}, never 0, so tangent dims {[0] * 5} (Cartier)")
for nm, G, p in [("mu_2", mu(2), 2), ("mu_3", mu(3), 3), ("alpha_2", alpha(2), 2), ("alpha_3", alpha(3), 3)]:
    gl = []  # characters G -> G_m are the grouplike g in A: Delta(g) = g (x) g and counit(g) = 1
    for k in range(p ** p):
        cs = [k // p ** i % p for i in range(p)]; g = poly1(cs)
        if red(compose(g, [G[1], {}, {}], p), G[0], p) == mul(g, compose(g, [Y, {}, {}], p), p) and sum(c * G[2] ** i for i, c in enumerate(cs)) % p == 1:
            gl.append(" + ".join(("x" if i == 1 else f"x^{i}") if i else "1" for i, c in enumerate(cs) if c))
    assert len(gl) == (p if nm[0] == "m" else 1)
    print(f"characters of {nm} over F_{p}: {len(gl)}: {', '.join(gl)}")
q = 3; M = [(a, b, c, d) for a in range(q) for b in range(q) for c in range(q) for d in range(q)]
def mm(g, h): return ((g[0] * h[0] + g[1] * h[2]) % q, (g[0] * h[1] + g[1] * h[3]) % q, (g[2] * h[0] + g[3] * h[2]) % q, (g[2] * h[1] + g[3] * h[3]) % q)
GL = [g for g in M if (g[0] * g[3] - g[1] * g[2]) % q]; I = (1, 0, 0, 1)
def S2(g): di = pow((g[0] * g[3] - g[1] * g[2]) % q, q - 2, q); return (g[3] * di % q, -g[1] * di % q, -g[2] * di % q, g[0] * di % q)
sg = set(GL); assert all(mm(S2(g), g) == I and mm(g, h) in sg for g in GL for h in GL)
assert all(mm(mm(g, h), k) == mm(g, mm(h, k)) for g in GL for h in GL for k in GL[::4])
B = [g for g in GL if g[2] == 0]; s = (0, 1, 1, 0); BsB = {mm(mm(b, s), c) for b in B for c in B}
assert len(GL) == (q * q - 1) * (q * q - q) and len(B) == (q - 1) ** 2 * q and BsB.isdisjoint(B) and len(BsB) + len(B) == len(GL)
print(f"GL_2 over F_3: {len(GL)} points = (9 - 1)(9 - 3); |B| = {len(B)}, |BsB| = {len(BsB)}, B and BsB fill GL_2: yes")
def dd(g, h): return ((g[0] * g[3] - g[1] * g[2]) % q, (g[0] * h[3] + h[0] * g[3] - g[1] * h[2] - h[1] * g[2]) % q)  # det(g + e h)
def dmm(a, b): return mm(a[0], b[0]), tuple((x + y) % q for x, y in zip(mm(a[0], b[1]), mm(a[1], b[0])))  # (g + e h)(g' + e h')
dual = [(g, h) for g in M for h in M]  # g + e h over F_3[e]: a unit when det(g + e h) has nonzero real part
units = [(g, h) for g, h in dual if dd(g, h)[0]]; kd = [h for g, h in dual if g == I]  # inverse: S(g) - e S(g) h S(g)
assert all(dmm((g, h), (S2(g), tuple(-x % q for x in mm(mm(S2(g), h), S2(g))))) == (I, (0, 0, 0, 0)) for g, h in units)
assert len(units) == len(GL) * 3 ** 4 and all(dd(I, h) == (1, (h[0] + h[3]) % q) for h in kd)  # det(I + e h) = 1 + e tr h
print(f"GL_2 over F_3[e]: {len(units)} points = 48 x 81; above the identity: {len(kd)} = 3^4, tangent dim 4 = dim GL_2")
f2 = red(compose(poly1(BAD[0]), [BAD[1], {}, {}], 0), BAD[0], 0)
print(f"mistake 1, additive law on mu_2: f(X + Y) mod (X^2 - 1, Y^2 - 1) = {f2.get((1, 1, 0), 0)}XY + {f2.get((0, 0, 0), 0)}, not 0")
P3 = points(BAD, 3, False); bad = [(r[0], s[0]) for r in P3 for s in P3 if ev(BAD[1], (r, s), 3) not in P3]
assert not hopf(BAD, 0)[0] and bad
print(f"   over F_3 the points are {[r[0] for r in P3]}, but {bad[0][0]} + {bad[0][1]} = {sum(bad[0]) % 3} is not one")
sq = mul(poly1([-1, 1]), poly1([-1, 1]), 2); assert sq == clean(poly1(mu(2)[0]), 2)
print(f"mistake 2, mu_2 over F_2, where x^2 - 1 = (x - 1)^2: {rows[2][2]} point, looks trivial; over F_2[e]: {rows[2][3]}")
a2z = red(compose(poly1(alpha(2)[0]), [alpha(2)[1], {}, {}], 0), alpha(2)[0], 0); assert a2z and not hopf(alpha(2), 0)[0]
print(f"mistake 3, alpha_2 over Z: x^2 = 0 with the additive law: (X + Y)^2 reduces to {a2z[(1, 1, 0)]}XY, not 0")
print(f"mistake 4, all 2 x 2 matrices over F_3: {len(M)}, of which {len(M) - len(GL)} have no inverse: no antipode")
print("bars: " + "; ".join(f"{nm}/F_{p} {a} {b}" for nm, p, a, b in rows))
print("ALL CHECKS PASS")

# Jordan decomposition and unipotent groups -- the check behind the card.
# Standard library only.  Exact fractions over Q, whole numbers mod p over F_p.
# The split g = g_s g_u is found by Newton's iteration on the squarefree part of
# the characteristic polynomial: no eigenvalues are looked up or guessed.
from fractions import Fraction as F
from itertools import product

def mat(m): return "[" + ", ".join("[" + ", ".join(str(x) for x in r) + "]" for r in m) + "]"
def eye(n): return [[F(int(i == j)) for j in range(n)] for i in range(n)]
def mul(a, b, p=0):
    m = [[sum(a[i][k] * b[k][j] for k in range(len(b))) for j in range(len(b[0]))] for i in range(len(a))]
    return [[x % p for x in r] for r in m] if p else m
def lin(a, b, c=1): return [[x + c * y for x, y in zip(r, s)] for r, s in zip(a, b)]   # a + c b
def mpow(a, k, p=0):
    r = eye(len(a))
    for _ in range(k): r = mul(r, a, p)
    return r
def inv(a):                                   # Gauss-Jordan over Q
    n = len(a); m = [list(r) + e for r, e in zip(a, eye(n))]
    for c in range(n):
        piv = next(i for i in range(c, n) if m[i][c] != 0)
        m[c], m[piv] = m[piv], m[c]
        m[c] = [x / m[c][c] for x in m[c]]
        for i in range(n):
            if i != c: m[i] = [x - m[i][c] * y for x, y in zip(m[i], m[c])]
    return [r[n:] for r in m]
def charpoly(a):                              # Faddeev-LeVerrier; coefficients, top first
    n, c, m = len(a), [F(1)], [[F(0)] * len(a) for _ in a]
    for k in range(1, n + 1):
        m = lin(mul(a, m), eye(n), c[-1])
        c.append(-sum(mul(a, m)[i][i] for i in range(n)) / k)
    return c
def pdivmod(a, b):                            # quotient and remainder, leading zeros dropped
    a, q = list(a), []
    while len(a) >= len(b):
        f = a[0] / b[0]; q.append(f); a = [x - f * y for x, y in zip(a, b + [0] * (len(a) - len(b)))][1:]
    while a and a[0] == 0: a = a[1:]
    return q, a
def pgcd(a, b):                               # monic greatest common divisor
    while b: a, b = b, pdivmod(a, b)[1]
    return [x / a[0] for x in a]
def deriv(a): return [x * (len(a) - 1 - i) for i, x in enumerate(a[:-1])]
def peval(c, a):                              # Horner, with a square matrix for t
    r = [[F(0)] * len(a) for _ in a]
    for x in c: r = lin(mul(r, a), eye(len(a)), x)
    return r
def ptxt(c):                                  # t^2 - 4t + 4, leading term first
    out = ""
    for i, x in enumerate(c):
        e = len(c) - 1 - i; a = abs(x)
        if x == 0: continue
        body = ("" if a == 1 and e else str(a)) + ("t" if e else "") + (f"^{e}" if e > 1 else "")
        out += ("-" if x < 0 else "") + body if not out else (" - " if x < 0 else " + ") + body
    return out
def yn(c): return "yes" if c else "no"
def split(a):                                 # Newton: s <- s - p(s) p'(s)^-1
    chi = charpoly(a); p = pdivmod(chi, pgcd(chi, deriv(chi)))[0]; s, steps = a, 0
    while any(any(r) for r in peval(p, s)):
        s = lin(s, mul(peval(p, s), inv(peval(deriv(p), s))), -1); steps += 1; assert steps <= 12, "no convergence"
    return s, mul(inv(s), a), chi, p, steps
def unip(u): return not any(any(r) for r in mpow(lin(u, eye(len(u)), -1), len(u)))
def M(rows): return [[F(x) for x in r] for r in rows]
def order(m, p): return next(k for k in range(1, 50) if mpow(m, k, p) == eye(len(m)))

g = M([[2, 1], [0, 2]]); I2 = eye(2)
gs, gu, chi, p, st = split(g)
print(f"g = {mat(g)}; characteristic polynomial {ptxt(chi)}; squarefree part {ptxt(p)}")
print(f"g_s = {mat(gs)}, g_u = {mat(gu)}, g_n = g - g_s = {mat(lin(g, gs, -1))}")
print(f"g_s g_u = {mat(mul(gs, gu))}, g_u g_s = {mat(mul(gu, gs))}; g_u unipotent: {yn(unip(gu))}")
assert gs == M([[2, 0], [0, 2]]) and gu == M([[1, F(1, 2)], [0, 1]]) and mul(gs, gu) == mul(gu, gs) == g
print(f"g^10 = {mat(mpow(g, 10))} = 1024 x {mat(mpow(gu, 10))}")
assert mpow(g, 10) == [[1024 * x for x in r] for r in M([[1, 5], [0, 1]])]
def rep(a):                                   # a faithful 3-dim representation: P (a + det a) P^-1
    P = M([[1, 0, 1], [0, 1, 1], [0, 0, 1]]); d = a[0][0] * a[1][1] - a[0][1] * a[1][0]
    return mul(mul(P, [a[0] + [0], a[1] + [0], [0, 0, d]]), inv(P))
def sym2(a):                                  # the action on x^2, xy, y^2
    (x, y), (z, w) = a
    return [[x * x, x * y, y * y], [2 * x * z, x * w + y * z, 2 * y * w], [z * z, z * w, w * w]]
R = rep(g); Rs, Ru, chiR, pR, stR = split(R)
fR = peval([F(1, 2), -2, 4], R)              # f(t) = 2 + (t - 2)^2 / 2, by hand
print(f"rep(g) = {mat(R)}; characteristic polynomial {ptxt(chiR)}; squarefree part {ptxt(pR)}")
print(f"Newton steps: {stR}; rep(g)_s = {mat(Rs)}; rep(g)_u = {mat(Ru)}")
print(f"f(rep(g)) = rep(g)_s: {yn(fR == Rs)}; rep(g_s) = rep(g)_s: {yn(rep(gs) == Rs)}; rep(g_u) = rep(g)_u: {yn(rep(gu) == Ru)}")
assert fR == Rs == rep(gs) and Ru == rep(gu) and unip(Ru) and mul(Rs, Ru) == mul(Ru, Rs) and stR == 1
S = sym2(g); Ss, Su = split(S)[:2]
print(f"Sym2(g) = {mat(S)}; its split: {mat(Ss)} times {mat(Su)}")
print(f"Sym2(g_s) = its g_s: {yn(sym2(gs) == Ss)}; Sym2(g_u) = its g_u: {yn(sym2(gu) == Su)}; det g = {g[0][0] * g[1][1]} = 4 x 1")
assert sym2(gs) == Ss and sym2(gu) == Su and sym2(mul(g, M([[1, 0], [1, 1]]))) == mul(S, sym2(M([[1, 0], [1, 1]])))
h = M([[1, 1], [0, 2]]); hs, hu = split(h)[:2]; d = M([[1, 0], [0, 2]]); du = mul(inv(d), h)
print(f"h = {mat(h)}: h_s = {mat(hs)}, h_u = {mat(hu)}; diagonal guess d u = {mat(mul(d, du))}, u d = {mat(mul(du, d))}")
assert hs == h and hu == I2 and mul(d, du) != mul(du, d)
s2, u2 = M([[1, 1], [-2, 2]]), M([[1, 0], [1, 1]])
print(f"non-commuting split s' u' = {mat(mul(s2, u2))}: trace s' = {s2[0][0] + s2[1][1]}, u' s' = {mat(mul(u2, s2))}")
assert mul(s2, u2) == g and unip(u2) and split(s2)[0] == s2 and mul(u2, s2) != g
a, b = M([[1, 1], [0, 1]]), M([[1, 0], [1, 1]]); ab = mul(a, b)
st = lin(a, I2, -1) + lin(b, I2, -1)         # stack a - I over b - I; its rank by 2 x 2 minors
rk = 2 if any(r[0] * t[1] - r[1] * t[0] for r in st for t in st) else (1 if any(any(r) for r in st) else 0)
print(f"a b = {mat(ab)}, trace {ab[0][0] + ab[1][1]}; unipotent: {yn(unip(ab))}; common fixed space dimension {2 - rk}")
assert not unip(ab) and rk == 2
ordp = [order([[1, 1], [0, 1]], q) for q in (2, 3, 5, 7)]
print(f"over F_2, F_3, F_5, F_7: [[1, 1], [0, 1]] has order {ordp[0]}, {ordp[1]}, {ordp[2]}, {ordp[3]}")
assert ordp == [2, 3, 5, 7]
g3 = [[2, 1], [0, 2]]; o = order(g3, 3)
print(f"over F_3: g has order {o}; g^3 = {mat(mpow(g3, 3, 3))}, g^4 = {mat(mpow(g3, 4, 3))}")
assert o == 6 and mpow(g3, 3, 3) == [[2, 0], [0, 2]] and mpow(g3, 4, 3) == [[1, 2], [0, 1]]
GL = [[[x, y], [z, w]] for x, y, z, w in product(range(3), repeat=4) if (x * w - y * z) % 3]
ss = [m for m in GL if (m[0][1] == m[1][0] == 0 and m[0][0] == m[1][1]) or ((m[0][0] + m[1][1]) ** 2 - 4 * (m[0][0] * m[1][1] - m[0][1] * m[1][0])) % 3]
uu = [m for m in GL if mpow(lin(m, eye(2), -1), 2, 3) == [[0, 0], [0, 0]]]
pairs = [sum(1 for s in ss for u in uu if mul(s, u, 3) == mul(u, s, 3) == m) for m in GL]
print(f"GL_2(F_3): {len(GL)} elements, {len(ss)} semisimple, {len(uu)} unipotent, {len([m for m in GL if m not in ss and m not in uu])} neither")
oks = all((order(m, 3) % 3 != 0) == (m in ss) for m in GL); oku = all((order(m, 3) in (1, 3, 9)) == (m in uu) for m in GL)
nB = (sum(1 for m in uu if m[1][0] == 0), sum(1 for m in GL if m[1][0] == 0)); print(f"exactly one split for each element: {yn(set(pairs) == {1})}; semisimple = order prime to 3: {yn(oks)}")
print(f"unipotent = order a power of 3: {yn(oku)}; unipotent members of B: {nB[0]} of {nB[1]}")
assert len(GL) == 48 and len(ss) == 32 and len(uu) == 9 and set(pairs) == {1} and oks and oku and nB == (3, 12)
U = [[[1, x, y], [0, 1, z], [0, 0, 1]] for x, y, z in product(range(2), repeat=3)]
ords = sorted(order(m, 2) for m in U)
cent = [m for m in U if all(mul(m, n, 2) == mul(n, m, 2) for n in U)]
A, B = U[4], U[1]                            # I + E12 and I + E23
comm = mul(mul(A, B, 2), mul(A, B, 2), 2)    # over F_2, A and B are their own inverses
print(f"U_3(F_2): {len(U)} elements, orders {ords}, centre {len(cent)}, commutator of I + E12 and I + E23 = {mat(comm)}")
assert ords == [1, 2, 2, 2, 2, 2, 4, 4] and len(cent) == 2 and comm == [[1, 0, 1], [0, 1, 0], [0, 0, 1]]
Qm = [[0, 1, 1], [1, 0, 1], [1, 1, 1]]
vecs = [list(v) for v in product(range(2), repeat=3) if any(v)]
def col(v): return [[x] for x in v]
def inv2(a): return next(m for m in ([list(c[0:3]), list(c[3:6]), list(c[6:9])] for c in product(range(2), repeat=9)) if mul(m, a, 2) == eye(3))
G2 = [mul(mul(Qm, m, 2), inv2(Qm), 2) for m in U]       # U_3(F_2) in a hidden basis
v1 = [v for v in vecs if all(mul(m, col(v), 2) == col(v) for m in G2)]
v2 = [v for v in vecs if v != v1[0] and all(mul(m, col(v), 2) in (col(v), col([(x + y) % 2 for x, y in zip(v, v1[0])])) for m in G2)]
v3 = next(v for v in vecs if v not in v1 + v2 and v != [(x + y) % 2 for x, y in zip(v1[0], v2[0])])
P3 = [list(r) for r in zip(v1[0], v2[0], v3)]
P3i = inv2(P3)
tri = all(t[1][0] == t[2][0] == t[2][1] == 0 and t[0][0] == t[1][1] == t[2][2] == 1 for t in (mul(mul(P3i, m, 2), P3, 2) for m in G2))
print(f"conjugated group: fixed vectors {v1}, second flag vectors {v2}; basis v1, v2, v3 = {v1[0]}, {v2[0]}, {v3}")
print(f"in that basis every member is upper unitriangular: {yn(tri)}")
assert len(v1) == 1 and tri and v1[0] == [0, 1, 1] == [r[0] for r in Qm]   # the fixed vector is where Qm sends e1
L = M([[0, 1, F(-1, 2)], [0, 0, 1], [0, 0, 0]]); X = lin(M(U[5]), eye(3), -1)
logu = lin(X, mul(X, X), F(-1, 2))           # log(I + X) = X - X^2/2 when X^3 = 0
print(f"log {mat(U[5])} = {mat(logu)}; exp of it gives the matrix back: {yn(lin(lin(eye(3), logu), mul(logu, logu), F(1, 2)) == U[5])}")
assert logu == L and lin(lin(eye(3), L), mul(L, L), F(1, 2)) == M(U[5])
print("ALL CHECKS PASS")

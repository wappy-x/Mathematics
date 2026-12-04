# Tori: characters, cocharacters and weights -- the check behind the card.  Standard library only.
# T is the diagonal torus of SL_3: diag(t1, t2, t3) with t1 t2 t3 = 1.  A character is an exponent
# vector m in Z^3, read modulo (1, 1, 1); a cocharacter is a vector a in Z^3 with a1 + a2 + a3 = 0.
from fractions import Fraction as Q
from itertools import product
def char(m, t):                                   # chi_m(t) = t1^m1 t2^m2 t3^m3, exactly
    out = Q(1)
    for mi, ti in zip(m, t): out *= Q(ti) ** mi
    return out
def mat(a, b): return [[sum(a[i][l] * b[l][j] for l in range(3)) for j in range(3)] for i in range(3)]
def unit(i, j): return [[Q(int((r, c) == (i, j))) for c in range(3)] for r in range(3)]
def fr(x): return str(x) if x.denominator > 1 else str(x.numerator)
t = [Q(2), Q(3), Q(1, 6)]
D = [[t[i] if i == j else Q(0) for j in range(3)] for i in range(3)]
Dinv = [[1 / t[i] if i == j else Q(0) for j in range(3)] for i in range(3)]
E = [(1, 0, 0), (0, 1, 0), (0, 0, 1)]
def sub(u, v): return tuple(x - y for x, y in zip(u, v))
print(f"t = diag(2, 3, 1/6), det = {fr(t[0] * t[1] * t[2])}")
print(f"character e1 - e2 at t: {fr(char((1, -1, 0), t))}; its other name (2, 0, 1): {fr(char((2, 0, 1), t))}")
print(f"character (1, 1, 1) at t: {fr(char((1, 1, 1), t))}, so it is zero in X*(T) = Z^3 / Z(1, 1, 1)")
lam, s = (1, -1, 0), Q(5)
pair = sum(x * y for x, y in zip((1, -1, 0), lam))
print(f"cocharacter (1, -1, 0): s -> diag(s, 1/s, 1); e1 - e2 after it at s = 5: {fr(char((1, -1, 0), [s ** a for a in lam]))} = 5^{pair}")
print(f"pairing <e1 - e2, (1, -1, 0)> = {pair}; <(2, 0, 1), (1, -1, 0)> = {sum(x * y for x, y in zip((2, 0, 1), lam))}")
# Road 1: conjugate each matrix unit E_ij by t, exactly, and read off the scalar
weights, adj = {}, []
for i, j in product(range(3), range(3)):
    c = mat(mat(D, unit(i, j)), Dinv)
    scal = c[i][j]
    assert all(c[r][k] == (scal if (r, k) == (i, j) else 0) for r in range(3) for k in range(3))
    assert scal == char(sub(E[i], E[j]), t)                    # the scalar is chi_{e_i - e_j}(t)
    adj.append(fr(scal)); w = sub(E[i], E[j]); weights[w] = weights.get(w, 0) + 1
print(f"Ad(t) on the 9 matrix units E_11, E_12, ..., E_33: {', '.join(adj)}")
print(f"weight 0 has dimension {weights[(0, 0, 0)]}; nonzero weights: {sum(1 for w in weights if w != (0, 0, 0))} lines")
# Road 2: weight multiplicities from character orthogonality on the finite torus T(F_7), 36 points
p, g = 7, 3                                       # 3 generates the 6 nonzero residues mod 7
def coords(w): return ((w[0] - w[2]) % 6, (w[1] - w[2]) % 6)   # t3 = 1/(t1 t2)
mult = {}
for a, b in product(range(6), range(6)):
    total = 0
    for x, y in product(range(6), range(6)):
        tt = [pow(g, x, p), pow(g, y, p), pow(g, (-x - y) % 6, p)]
        trace = sum(tt[i] * pow(tt[j], p - 2, p) for i in range(3) for j in range(3))
        total += pow(g, (-a * x - b * y) % 6, p) * trace
    if total % p: mult[(a, b)] = total * pow(36, p - 2, p) % p
print(f"multiplicities over F_7 by orthogonality: {sorted(mult.items())}")
assert mult == {coords(w): k for w, k in weights.items()}                     # two roads agree
# Road 3: every character of G_m^2 is a monomial: test f(st) = f(s) f(t) on (F_13^*)^2
P, EXP = 13, list(product((-1, 0, 1), repeat=2))
pts = [(x, y) for x in range(1, P) for y in range(1, P)]
def ev(f, q): return sum(c * pow(q[0], e[0] % 12, P) * pow(q[1], e[1] % 12, P) for c, e in zip(f, EXP)) % P
found = []
for f in product(range(3), repeat=9):
    if any(f) and all(ev(f, (u[0] * v[0] % P, u[1] * v[1] % P)) == ev(f, u) * ev(f, v) % P
                      for u in pts for v in pts):
        found.append([e for c, e in zip(f, EXP) if c])
print(f"characters among the {3 ** 9 - 1} Laurent polynomials tried: {len(found)}, each a single monomial: "
      f"{'yes' if all(len(m) == 1 for m in found) else 'NO'}")
assert sorted(m[0] for m in found) == sorted(EXP)
def rank_mod(rows, q):                            # Gaussian elimination mod a prime
    rows, r = [list(x) for x in rows], 0
    for c in range(len(rows[0])):
        piv = next((k for k in range(r, len(rows)) if rows[k][c] % q), None)
        if piv is None: continue
        rows[r], rows[piv] = rows[piv], rows[r]; inv = pow(rows[r][c], q - 2, q)
        for k in range(len(rows)):
            if k != r and rows[k][c] % q:
                f = rows[k][c] * inv % q; rows[k] = [(x - f * y) % q for x, y in zip(rows[k], rows[r])]
        r += 1
    return r
chars36 = [[pow(g, (a * x + b * y) % 6, p) for x in range(6) for y in range(6)] for a in range(6) for b in range(6)]
r36 = rank_mod(chars36, p)
print(f"the 36 characters of (F_7^*)^2 as vectors: rank {r36} ({'linearly independent' if r36 == 36 else 'DEPENDENT'})")
assert r36 == 36                                  # Dedekind: distinct characters are independent
# mu_6 and characteristic 3: points of x^6 = 1 over F_7, F_13 and F_9 = F_3[i], i^2 = -1
def mul9(u, v): return ((u[0] * v[0] - u[1] * v[1]) % 3, (u[0] * v[1] + u[1] * v[0]) % 3)
def pow9(u, n):
    out = (1, 0)
    for _ in range(n): out = mul9(out, u)
    return out
mu7 = [x for x in range(1, 7) if pow(x, 6, 7) == 1]
mu9 = [u for u in product(range(3), repeat=2) if pow9(u, 6) == (1, 0)]
fun7 = {tuple(pow(x, j, 7) for x in mu7) for j in range(12)}
fun9 = {tuple(pow9(u, j) for u in mu9) for j in range(12)}
mu13 = [x for x in range(1, 13) if pow(x, 6, 13) == 1]
print(f"mu_6: points over F_7 {len(mu7)}, over F_13 {len(mu13)}, over F_9 {len(mu9)}")
print(f"distinct characters x -> x^j on those points: F_7 {len(fun7)} (Z/6), F_9 {len(fun9)} (Z/2: the 3-part is lost)")
assert (len(mu7), len(mu13), len(mu9)) == (6, 6, 2) and len(fun7) == 6 and len(fun9) == 2   # char 3: x^6 - 1 = (x^2 - 1)^3
# Rigidity: the normaliser of the diagonal torus over F_3, by brute force
def normaliser(n):
    diag = [[[(-1 if (i == j == k) else 1) if i == j else 0 for j in range(n)] for i in range(n)] for k in range(n)]
    good, inv = 0, 0
    for e in product(range(3), repeat=n * n):
        m = [list(e[i * n:(i + 1) * n]) for i in range(n)]
        cols = [[m[i][j] for i in range(n)] for j in range(n)]
        if rank_mod(cols, 3) < n: continue
        inv += 1                                  # m normalises iff each m d has the pattern d' m
        if all(any(all((sum(m[i][l] * d[l][j] for l in range(n)) - s[i] * m[i][j]) % 3 == 0
                       for i in range(n) for j in range(n)) for s in product((1, 2), repeat=n)) for d in diag):
            good += 1
    return inv, good
for n in (2, 3):
    inv, nt = normaliser(n)
    print(f"GL_{n}(F_3): {inv} matrices; normaliser of the diagonal torus: {nt}; torus {2 ** n}; quotient {nt // 2 ** n}")
    assert nt // 2 ** n == (2 if n == 2 else 6)
# The circle x^2 + y^2 = 1 over R: complex conjugation sends u = x + iy to x - iy = 1/u
x, y = Q(3, 5), Q(4, 5)
print(f"point (3/5, 4/5): u = 3/5 + 4/5 i, u times its conjugate = {fr(x * x + y * y)}")
fixed = [m for m in range(-5, 6) if m == -m]
print(f"characters u^m with m in -5..5 fixed by conjugation (m -> -m): {fixed}")
circle = {}
for q in (3, 5, 7, 11, 13):
    pts_c = circle[q] = sum(1 for a in range(q) for b in range(q) if (a * a + b * b) % q == 1)
    eps = 1 if pow(q - 1, (q - 1) // 2, q) == 1 else -1
    print(f"circle over F_{q}: {pts_c} points; Frobenius acts on X* by {eps:+d}; q - ({eps:+d}) = {q - eps}")
    assert pts_c == q - eps
# Figure: the weights of Ad on sl_3, drawn in the plane perpendicular to (1, 1, 1), e1 - e2 at (100, 0)
def plane(w): return (50 * (w[0] - w[1]), 50 * (w[0] + w[1] - 2 * w[2]) / 3 ** 0.5)
roots = sorted((w for w in weights if w != (0, 0, 0)), key=lambda w: plane(w)[1] * 1000 + plane(w)[0])
print("figure, roots: " + "; ".join(f"{w} ({plane(w)[0]:.2f}, {plane(w)[1]:.2f})" for w in roots))
print(f"figure, weights of k^3: " + "; ".join(f"e{i + 1} ({plane(E[i])[0]:.2f}, {plane(E[i])[1]:.2f})" for i in range(3)))
# What breaks
print(f"mistake 1, X*(T) taken as Z^3: (1, 1, 1) looks nonzero, but at t it is {fr(char((1, 1, 1), t))}")
bad = [s ** a for a in (1, 0, 0)]                # the cocharacter (1, 0, 0) at s = 5; det is the character (1, 1, 1)
print(f"mistake 2, (1, 0, 0) as a cocharacter: s = 5 gives diag({', '.join(fr(x) for x in bad)}) with det {fr(char((1, 1, 1), bad))}, not in SL_3")
assert char((1, 1, 1), bad) == 5
print(f"mistake 3, the circle called split over F_3: q - 1 = {3 - 1} points, but it has {circle[3]}")
print(f"mistake 4, mu_6 read off its points in characteristic 3: {len(mu9)} points, order 6")
print("ALL CHECKS PASS")

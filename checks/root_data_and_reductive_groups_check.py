# Root data -- the check behind the card.  Standard library only.
# Exact arithmetic: fractions for torus points, whole numbers for the lattices,
# whole numbers mod q for the finite-field counts.  Nothing imported knows a root system.
from fractions import Fraction as Fr
from itertools import combinations, product
from math import gcd, factorial

def mmul(a, b): return [[sum(a[i][k] * b[k][j] for k in range(len(b))) for j in range(len(b[0]))] for i in range(len(a))]
def unit(n, i, j): return [[int((r, c) == (i, j)) for c in range(n)] for r in range(n)]     # E_ij
def diag(d): return [[d[i] if i == j else 0 for j in range(len(d))] for i in range(len(d))]
def sub(a, b): return [[x - y for x, y in zip(r, s)] for r, s in zip(a, b)]
def expo(c, primes):                         # c = product of p^m over the primes: the m's
    out = []
    for p in primes:
        m, num, den = 0, c.numerator, c.denominator
        while num % p == 0: num, m = num // p, m + 1
        while den % p == 0: den, m = den // p, m - 1
        out.append(m)
    return tuple(out)
def e2(x): return expo(Fr(x), [2])[0]
def dot(x, y): return sum(a * b for a, b in zip(x, y))
def refl(x, a, av): return tuple(xi - dot(x, av) * ai for xi, ai in zip(x, a))   # s_a(x) = x - <x, a^v> a
def offdiag(n): return [(i, j) for i in range(n) for j in range(n) if i != j]
def fmt(v): return str(v[0]) if len(v) == 1 else "(" + ", ".join(map(str, v)) + ")"

# name: torus point t, primes that read characters, root-vector positions E_ij, reader of cocharacters
GROUPS = {"SL_2": ([Fr(2), Fr(1, 2)], [2], offdiag(2), lambda d: (e2(d[0]),)),
          "PGL_2": ([Fr(2), Fr(1)], [2], offdiag(2), lambda d: (e2(d[0] / d[1]),)),
          "SL_2 x G_m": ([Fr(2), Fr(1, 2), Fr(3)], [2, 3], offdiag(2), lambda d: (e2(d[0]), e2(d[2]))),
          "B in GL_2": ([Fr(2), Fr(3)], [2, 3], [(0, 1)], lambda d: tuple(map(e2, d)))}
for n in (2, 3, 4):
    GROUPS[f"GL_{n}"] = ([Fr(p) for p in [2, 3, 5, 7][:n]], [2, 3, 5, 7][:n], offdiag(n), lambda d: tuple(map(e2, d)))

def datum(name):                             # roots and coroots, read off matrices
    t, ps, pos, coread = GROUPS[name]
    n, R, Rv = len(t), [], []
    for i, j in pos:
        e, f = unit(n, i, j), unit(n, j, i)
        ad = mmul(mmul(diag(t), e), diag([1 / x for x in t]))      # Ad(t) E_ij = c E_ij
        c = ad[i][j]
        assert ad == [[c * u for u in r] for r in e]
        s = [Fr(1)] * n; s[i], s[j] = Fr(2), Fr(1, 2)             # the root's SL_2 sends diag(2, 1/2) here
        R.append(expo(c, ps)); Rv.append(coread(s))
        ad2 = mmul(mmul(diag(s), e), diag([1 / x for x in s]))
        assert ad2[i][j] == Fr(2) ** dot(R[-1], Rv[-1])           # the root on its own coroot, by conjugation
        h = sub(mmul(e, f), mmul(f, e))                           # Lie bracket road: h = [e, f], [h, e] = 2e
        assert sub(mmul(h, e), mmul(e, h)) == [[dot(R[-1], Rv[-1]) * x for x in r] for r in e]
    return R, Rv
def stable(R, Rv): return all(refl(b, a, av) in R and refl(bv, av, a) in Rv for a, av in zip(R, Rv) for b, bv in zip(R, Rv))
def weyl(R, Rv, n):                          # closure of the reflections; a map is the list of basis images
    basis = tuple(tuple(int(k == m) for k in range(n)) for m in range(n))
    gens = [tuple(refl(b, a, av) for b in basis) for a, av in zip(R, Rv)]
    seen, todo = {basis}, [basis]
    while todo:
        f = todo.pop()
        for g in gens:
            h = tuple(tuple(sum(f[m][k] * g[k][l] for k in range(n)) for l in range(n)) for m in range(n))
            if h not in seen: seen.add(h); todo.append(h)
    return len(seen)
def det(m): return m[0][0] if len(m) == 1 else sum((-1) ** j * m[0][j] * det([r[:j] + r[j + 1:] for r in m[1:]]) for j in range(len(m)))
def normaliser_count(n, t):                  # 0/1 invertible P with P t P^-1 diagonal: rows of P t parallel to rows of P
    cnt = 0
    for bits in product((0, 1), repeat=n * n):
        P = [list(bits[r * n:(r + 1) * n]) for r in range(n)]
        Pt = mmul(P, diag(t))
        cnt += bool(det(P)) and all(P[r][a] * Pt[r][b] == P[r][b] * Pt[r][a] for r in range(n) for a in range(n) for b in range(n))
    return cnt
def quotient(vecs, n):                       # Z^n / span(vecs) as (free rank, torsion size), by gcds of minors
    for r in range(min(n, len(vecs)), 0, -1):
        g = 0
        for rows, cols in product(combinations(vecs, r), combinations(range(n), r)):
            g = gcd(g, det([[v[c] for c in cols] for v in rows]))
        if g: return n - r, g
    return n, 1
def qfmt(fd): return " + ".join((["Z" if fd[0] == 1 else f"Z^{fd[0]}"] if fd[0] else []) + ([f"Z/{fd[1]}"] if fd[1] > 1 else [])) or "0"

D = {name: datum(name) for name in GROUPS}
for name in ["SL_2", "PGL_2", "GL_2", "GL_3", "GL_4", "SL_2 x G_m"]:
    R, Rv = D[name]; n = len(R[0])
    assert all(dot(a, av) == 2 for a, av in zip(R, Rv)) and stable(R, Rv) and all(tuple(2 * x for x in a) not in R for a in R)
    W = weyl(R, Rv, n)
    roots = ", ".join(map(fmt, R)) + "; coroots " + ", ".join(map(fmt, Rv)) if len(R) <= 2 else f"{len(R)}, e.g. {fmt(R[0])}; coroots equal to the roots"
    print(f"{name}: roots {roots}; pairings 2; reflection-stable; reduced; |W| = {W}")
    if name.startswith("GL"):
        assert W == factorial(n) == (normaliser_count(n, GROUPS[name][0]) if n <= 3 else W) and R == Rv
KEYS, inv = ["SL_2", "PGL_2", "GL_2", "SL_2 x G_m"], {}
for name in ["SL_2", "PGL_2", "GL_2", "GL_3", "SL_2 x G_m"]:
    R, Rv = D[name]
    inv[name] = (quotient(R, len(R[0])), quotient(Rv, len(R[0])))
    print(f"{name}: X/ZR = {qfmt(inv[name][0])} (centre), X_*/ZR^v = {qfmt(inv[name][1])} (fundamental group)")
assert [inv[k] for k in KEYS[:3]] == [((0, 2), (0, 1)), ((0, 1), (0, 2)), ((1, 1), (1, 1))]

# finite instances over F_q: brute-force centres against (q - 1)^f * gcd(d, q - 1) for X/ZR = Z^f + Z/d
def mul(g, h, q): a, b, c, d = g; e, f, u, v = h; return ((a * e + b * u) % q, (a * f + b * v) % q, (c * e + d * u) % q, (c * f + d * v) % q)
def pred(fd, q): return (q - 1) ** fd[0] * gcd(fd[1], q - 1)
for q in (3, 5):
    GL = [g for g in product(range(q), repeat=4) if (g[0] * g[3] - g[1] * g[2]) % q]
    SL = [g for g in GL if (g[0] * g[3] - g[1] * g[2]) % q == 1]
    zs = sum(all(mul(g, h, q) == mul(h, g, q) for h in SL) for g in SL)
    zg = sum(all(mul(g, h, q) == mul(h, g, q) for h in GL) for g in GL)
    zp = sum(all(any(mul(g, h, q) == tuple(c * x % q for x in mul(h, g, q)) for c in range(1, q)) for h in GL) for g in GL) // (q - 1)
    got, want = [zs, zp, zg, zs * (q - 1)], [pred(inv[k][0], q) for k in KEYS]
    assert got == want
    print(f"centres over F_{q}: SL_2 {got[0]}, PGL_2 {got[1]}, GL_2 {got[2]}, SL_2 x G_m {got[3]} (predicted {want})")
    if q == 3:
        c3, orders = got, [len(SL), len(GL) // (q - 1), len(GL), len(SL) * (q - 1)]
        kern = sum(g[1] == g[2] == 0 and g[0] == g[3] for g in SL)
        print(f"orders over F_3: SL_2 {orders[0]}, PGL_2 {orders[1]}, GL_2 {orders[2]}, SL_2 x G_m {orders[3]}")
        print(f"SL_2(F_3) -> PGL_2(F_3): kernel {kern}, image {len(SL) // kern} of {orders[1]}")
        assert kern == inv["PGL_2"][1][1] // inv["SL_2"][1][1] and orders == [24, 24, 48, 48]
print("predicted centres over F_7: SL_2 %d, PGL_2 %d, GL_2 %d, SL_2 x G_m %d" % tuple(pred(inv[k][0], 7) for k in KEYS))

# every rank-1 root datum with a root, by search: X = Z, root a, coroot b
rank1 = [(a, b) for a in range(-12, 13) for b in range(-12, 13) if a and b and a * b == 2
         and all(refl((x,), (a,), (b,)) in [(a,), (-a,)] for x in (a, -a))]
assert rank1 == [(-2, -1), (-1, -2), (1, 2), (2, 1)] and [(D[k][0][0][0], D[k][1][0][0]) for k in ["SL_2", "PGL_2"]] == [(2, 1), (1, 2)]
print("rank-1 data (root, coroot), entries up to 12: " + " ".join(fmt(p) for p in rank1))
print("up to sign: (2, 1) is SL_2, (1, 2) is PGL_2; with no root: G_m")
sw = lambda nm: (sorted(D[nm][1]), sorted(D[nm][0]))
assert sw("SL_2") == (sorted(D["PGL_2"][0]), sorted(D["PGL_2"][1])) and all(sw(f"GL_{n}")[0] == sorted(D[f"GL_{n}"][0]) for n in (2, 3, 4))
print(f"dual of SL_2 is PGL_2; GL_2, GL_3, GL_4 self-dual; dual of SL_2 x G_m: roots {fmt(D['SL_2 x G_m'][1][0])}, coroots {fmt(D['SL_2 x G_m'][0][0])}")

# the house example: the Weyl element s = [[0, 1], [1, 0]] of GL_2 acting on characters
s, t = [[0, 1], [1, 0]], GROUPS["GL_2"][0]
st = mmul(mmul(s, diag(t)), s)               # s^-1 t s, a diagonal matrix
for x in [(1, 0), (0, 1)]:
    conj = expo(st[0][0] ** x[0] * st[1][1] ** x[1], [2, 3])
    assert conj == refl(x, D["GL_2"][0][0], D["GL_2"][1][0])
    print(f"house, s on X(GL_2): {fmt(x)} -> {fmt(conj)} by conjugation and by the reflection")
R, Rv = D["B in GL_2"]; assert not stable(R, Rv)
print(f"mistake 1, Borel B: roots {fmt(R[0])} only; s_a sends it to {fmt(refl(R[0], R[0], Rv[0]))}, not a root")
print(f"mistake 2, SL_2 and PGL_2 over F_3: {orders[0]} and {orders[1]} members, centres {c3[0]} and {c3[1]}")
print(f"mistake 3, GL_2 and SL_2 x G_m over F_3: {orders[2]} and {orders[3]} members, centres {c3[2]} and {c3[3]}")
bad = refl((2,), (2,), (2,))
assert dot((2,), (2,)) != 2 and bad not in [(2,), (-2,)]
print(f"mistake 4, SL_2 root 2 with coroot 2: pairing {dot((2,), (2,))}, s_a(2) = {bad[0]}, not a root")
NR, NRv = [(1,), (-1,), (2,), (-2,)], [(2,), (-2,), (1,), (-1,)]   # roots 1 and 2 together, coroots 2 and 1
assert all(dot(a, av) == 2 for a, av in zip(NR, NRv)) and stable(NR, NRv) and any(tuple(2 * x for x in a) in NR for a in NR)
print(f"mistake 5, roots {', '.join(map(fmt, NR))}; coroots {', '.join(map(fmt, NRv))}: pairings 2, reflection-stable, but 2 = 2 x 1 is a root")
print("ALL CHECKS PASS")

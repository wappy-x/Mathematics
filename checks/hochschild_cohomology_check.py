# Hochschild cohomology -- the check behind the card.  Nothing imported knows
# the answer.  An algebra is a table tab[i][j] = coordinates of b_i b_j; the bar
# complex, its exact ranks, the periodic resolution and separability are built here.
from itertools import product
from math import comb, factorial, gcd

def rank(vecs, p=0):                     # exact rank: over Q by integer elimination, or mod a prime p
    basis = []
    for v in vecs:
        v = [x % p for x in v] if p else list(v)
        for c, b in basis:
            if v[c]:
                v = [b[c] * x - v[c] * y for x, y in zip(v, b)]
                g = p or gcd(*v) or 1
                v = [x % p for x in v] if p else [x // g for x in v]
        c = next((i for i, x in enumerate(v) if x), None)
        if c is not None:
            basis.append((c, v))
    return len(basis)

def unit(m, k):
    return [int(i == k) for i in range(m)]

def act(tab, e, a):                      # e = sum of b_i (x) b_j acting on a: b_i a b_j
    m, out = len(tab), [0] * len(tab)
    for i, j, k, s, t in product(range(m), repeat=5):
        out[t] += e[m * i + j] * a[k] * tab[i][k][s] * tab[s][j][t]
    return out

def mul(tab, u, w):
    m = len(tab)
    return [sum(u[i] * w[j] * tab[i][j][k] for i in range(m) for j in range(m)) for k in range(m)]

def delta(tab, f, n):                    # the Hochschild coboundary of an n-cochain f
    m, out = len(tab), {}
    for I in product(range(m), repeat=n + 1):
        v = mul(tab, unit(m, I[0]), f[I[1:]])
        for i in range(1, n + 1):
            for c, coef in enumerate(tab[I[i - 1]][I[i]]):
                if coef:
                    v = [a + (-1) ** i * coef * b for a, b in zip(v, f[I[:i - 1] + (c,) + I[i + 1:]])]
        w = mul(tab, f[I[:n]], unit(m, I[n]))
        out[I] = [a + (-1) ** (n + 1) * b for a, b in zip(v, w)]
    return out

flat = lambda f, m, n: [x for t in product(range(m), repeat=n) for x in f[t]]
cochain = lambda m, n, vals: {t: vals.get(t, [0] * m) for t in product(range(m), repeat=n)}

def dmat(tab, n):                        # columns: coboundaries of the unit n-cochains
    m = len(tab)
    return [flat(delta(tab, cochain(m, n, {J: unit(m, k)}), n), m, n + 1)
            for J in product(range(m), repeat=n) for k in range(m)]

def hh(tab, top, p=0):                   # road one: dim HH^n from the bar complex
    m = len(tab)
    r = [rank(dmat(tab, n), p) for n in range(top + 1)]
    return [m ** (n + 1) - r[n] - (r[n - 1] if n else 0) for n in range(top + 1)], r

x2 = lambda t: [[[1, 0], [0, 1]], [[0, 1], [t, 0]]]   # k[x]/(x^2 - t), basis 1, x
D = x2(0)
M2 = [[unit(4, 2 * (r // 2) + s % 2) if r % 2 == s // 2 else [0] * 4 for s in range(4)]
      for r in range(4)]                 # basis E11, E12, E21, E22: E_ij E_kl = [j = k] E_il
ONE2 = [1, 0, 0, 1]

def separable(tab, one, p=0):            # road three: some e in A (x) A with a e = e a, mu(e) = 1?
    m, cols = len(tab), []
    for i, j in product(range(m), repeat=2):
        cols.append([tab[k][i][a] * (b == j) - (a == i) * tab[j][k][b]
                     for k in range(m) for a, b in product(range(m), repeat=2)] + tab[i][j])
    return rank(cols, p) == rank(cols + [[0] * m ** 3 + one], p)

def tmul(e, f):                          # product in D^e = D (x) D, index 2 i + j
    out = [0] * 4
    for (i, j), (k, l) in product(product(range(2), repeat=2), repeat=2):
        if i + k < 2 and j + l < 2:
            out[2 * (i + k) + j + l] += e[2 * i + j] * f[2 * k + l]
    return out

def periodic(p=0):                       # road two: the 2-periodic resolution of D over D^e
    u, v = [0, -1, 1, 0], [0, 1, 1, 0]   # x(x)1 - 1(x)x and x(x)1 + 1(x)x
    Lu, Lv = ([tmul(e, unit(4, b)) for b in range(4)] for e in (u, v))
    mu = lambda e: [sum(e[2 * i + j] * D[i][j][a] for i in range(2) for j in range(2)) for a in range(2)]
    exact = (tmul(u, v) == [0] * 4 and rank(Lu) == rank(Lv) == rank([mu(unit(4, b)) for b in range(4)]) == 2
             and all(mu(c) == [0, 0] for c in Lu))
    ru, rv = (rank([act(D, e, unit(2, k)) for k in range(2)], p) for e in (u, v))  # a -> x a -+ a x
    return exact, [2 - ru] + [(2 - rv) - ru if n % 2 else (2 - ru) - rv for n in range(1, 5)]

def wmul(a, b):                          # Weyl words x^i d^j: d^j x^k = sum t! C(k,t) C(j,t) x^(k-t) d^(j-t)
    (i, j), (k, l) = a, b
    return {(i + k - t, j + l - t): factorial(t) * comb(k, t) * comb(j, t) for t in range(min(j, k) + 1)}

def weyl_centre(N, p=0):                 # words with i, j <= N commuting with x and with d
    keys, cols = list(product(range(N + 2), repeat=2)), []
    for w in product(range(N + 1), repeat=2):
        cols.append([wmul(g, w).get(k, 0) - wmul(w, g).get(k, 0) for g in ((1, 0), (0, 1)) for k in keys])
    return (N + 1) ** 2 - rank(cols, p)

def group(p):                           # H^n(Z/2, k[G]) with s acting by a -> s a s
    T = [act(x2(1), [0, 0, 0, 1], unit(2, k)) for k in range(2)]
    rt = rank([[a - (i == k) for i, a in enumerate(c)] for k, c in enumerate(T)], p)   # t - 1
    rn = rank([[a + (i == k) for i, a in enumerate(c)] for k, c in enumerate(T)], p)   # N = 1 + t
    return [2 - rt] + [(2 - rn) - rt if n % 2 else (2 - rt) - rn for n in range(1, 5)]

dq, rq = hh(D, 4)
d2, r2 = hh(x2(1), 4, 2)
ok, pq = periodic()
ok2, p2 = periodic(2)
print(f"A = Q[x]/(x^2): cochain dimensions {[2 ** (n + 1) for n in range(5)]}; ranks of delta_0..delta_4: {rq}")
print(f"dim HH^0..HH^4, bar resolution: {dq}")
print(f"periodic resolution exact: {'yes' if ok else 'no'}; dim HH^0..HH^4: {pq}")
f1 = cochain(2, 2, {(1, 1): [1, 0]})     # deformation x^2 = t
f2 = cochain(2, 2, {(1, 1): [0, 1]})     # x^2 = t x
g = cochain(2, 1, {(1,): [1, 0]})
B1 = dmat(D, 1)
print(f"f(x, x) = 1: delta f = 0: {'yes' if set(map(tuple, delta(D, f1, 2).values())) == {(0, 0)} else 'no'}; "
      f"a coboundary: {'yes' if rank(B1 + [flat(f1, 2, 2)]) == rank(B1) else 'no'}")
dg = delta(D, g, 1)
print(f"f(x, x) = x: a coboundary: {'yes' if rank(B1 + [flat(f2, 2, 2)]) == rank(B1) else 'no'}; "
      f"g(x) = 1 gives delta g(x, x) = {dg[(1, 1)]}, twice f")
print(f"separable: Q[x]/(x^2): {'yes' if separable(D, [1, 0]) else 'no'}; Q[x]/(x^2 - 1): "
      f"{'yes' if separable(x2(1), [1, 0]) else 'no'}; M_2(Q): {'yes' if separable(M2, ONE2) else 'no'}")
dt, _ = hh(x2(1), 2)
dm, rm = hh(M2, 2)
print(f"Q[x]/(x^2 - 1) = Q[Z/2], dim HH^0..HH^2: {dt}")
print(f"M_2(Q): cochain dimensions {[4 ** (n + 1) for n in range(3)]}; ranks of delta_0..delta_2: {rm}; dim HH^0..HH^2: {dm}")
print(f"M_2(Q): all derivations {16 - rm[1]}, inner derivations {rm[0]}")
print(f"F_2[Z/2] = F_2[y]/(y^2), y = 1 + s: dim HH^0..HH^4, bar: {d2}; periodic: {p2}")
hg, hq = group(2), group(0)
print(f"H^n(Z/2, k[G] by conjugation), cyclic formula, n = 0..4: over F_2 {hg}; over Q {hq}")
wq, w3 = weyl_centre(3), weyl_centre(3, 3)
print(f"Weyl algebra, words x^i d^j with i, j <= 3: centre over Q {wq}, over F_3 {w3}")
assert dq == pq == [2, 1, 1, 1, 1] and ok and ok2          # bar against periodic resolution
assert d2 == p2 == hg == [2] * 5                            # char 2: Hochschild against group cohomology
assert dm == [1, 0, 0] and separable(M2, ONE2) and not separable(D, [1, 0])
assert dt == [2, 0, 0] and hq == [2, 0, 0, 0, 0] and separable(x2(1), [1, 0])         # bar against separability
assert dg[(1, 1)] == [0, 2] and rank(B1 + [flat(f1, 2, 2)]) == rank(B1) + 1
assert wq == 1 and w3 == 4
print("ALL CHECKS PASS")

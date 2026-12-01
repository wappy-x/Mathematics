# The spectral sequence of a double complex, on Tor(Z/4, Z/6).  Standard library only.
# Homology over Z comes from a Smith normal form written out below; homology of
# finite groups comes from listing every element.  Nothing imported knows Tor.
from itertools import product
from math import gcd

def snf(M):
    """Diagonal of the Smith normal form of an integer matrix (a list of rows)."""
    A = [r[:] for r in M]; m = len(A); n = len(A[0]) if m else 0; d = []; t = 0
    while t < min(m, n):
        nz = [(abs(A[i][j]), i, j) for i in range(t, m) for j in range(t, n) if A[i][j]]
        if not nz: break
        _, i, j = min(nz)
        A[t], A[i] = A[i], A[t]
        for r in A: r[t], r[j] = r[j], r[t]
        clean = True
        for i in range(t + 1, m):
            q = A[i][t] // A[t][t]; A[i] = [a - q * b for a, b in zip(A[i], A[t])]
            clean = clean and A[i][t] == 0
        for j in range(t + 1, n):
            q = A[t][j] // A[t][t]
            for r in A: r[j] -= q * r[t]
            clean = clean and A[t][j] == 0
        if not clean: continue
        bad = [i for i in range(t + 1, m) for j in range(t + 1, n) if A[i][j] % A[t][t]]
        if bad: A[t] = [a + b for a, b in zip(A[t], A[bad[0]])]; continue
        d.append(abs(A[t][t])); t += 1
    return d

def homology(c, D):
    """Free complex, ranks c[k], matrices D[k]: C_k -> C_(k-1). Returns H_k as text."""
    s = {k: snf(D[k]) for k in D if c[k] and c[k - 1]}
    out = []
    for k in range(len(c)):
        rk = c[k] - len(s.get(k, [])) - len(s.get(k + 1, []))
        tors = [f"Z/{e}" for e in s.get(k + 1, []) if e > 1]
        out.append(" + ".join(["Z"] * rk + tors) or "0")
    return out

def total(cells, dh, dv):
    """Total complex of a double complex of copies of Z: d = dh + (-1)^p dv."""
    top = max(p + q for p, q in cells)
    basis = [[x for x in sorted(cells) if sum(x) == n] for n in range(top + 1)]
    D = {}
    for n in range(1, top + 1):
        M = [[0] * len(basis[n]) for _ in basis[n - 1]]
        for j, (p, q) in enumerate(basis[n]):
            for tgt, a in (((p - 1, q), dh.get((p, q), 0)), ((p, q - 1), (-1) ** p * dv.get((p, q), 0))):
                if tgt in basis[n - 1]: M[basis[n - 1].index(tgt)][j] += a
        D[n] = M
    return [len(b) for b in basis], D

def finite_h(src, mid, tgt, A, B):
    """Order of ker(B: mid -> tgt) / im(A: src -> mid); each group a product of Z/k."""
    els = lambda mods: product(*[range(k) for k in mods])
    app = lambda M, x, mods: tuple(sum(a * b for a, b in zip(r, x)) % k for r, k in zip(M, mods))
    ker = sum(1 for x in els(mid) if not any(app(B, x, tgt)))
    return ker // len({app(A, x, mid) for x in els(src)})

def square(m, n):  # Z --m--> Z tensor Z --n--> Z: four copies of Z
    return {(0, 0): 1, (1, 0): 1, (0, 1): 1, (1, 1): 1}, {(1, 0): m, (1, 1): m}, {(0, 1): n, (1, 1): n}

def pages(cells, dh, dv):
    """Read off the square: E1 = each column's (row's) homology; E2 = homology of the map induced on E1."""
    col = [homology([1, 1], {1: [[dv[(p, 1)]]]}) for p in (0, 1)]
    row = [homology([1, 1], {1: [[dh[(1, q)]]]}) for q in (0, 1)]
    e2c = (finite_h([dv[(1, 1)]], [dv[(0, 1)]], [], [[dh[(1, 0)]]], []), finite_h([], [dv[(1, 1)]], [dv[(0, 1)]], [[]], [[dh[(1, 0)]]]))
    e2r = (finite_h([dh[(1, 1)]], [dh[(1, 0)]], [], [[dv[(0, 1)]]], []), finite_h([], [dh[(1, 1)]], [dh[(1, 0)]], [[]], [[dv[(0, 1)]]]))
    return col, row, e2c, e2r  # E2 orders: columns-first (0,0), (1,0); rows-first (0,0), (0,1)

m, n = 4, 6
cells, dh, dv = square(m, n)
c, D = total(cells, dh, dv)
H, g = homology(c, D), gcd(m, n)
print(f"example: M = Z/{m} resolved by Z --{m}--> Z, N = Z/{n} resolved by Z --{n}--> Z")
print(f"total complex ranks in degrees 0, 1, 2: {c}; basis of degree 1: e(0,1), e(1,0)")
print(f"total d1 = {D[1]}, total d2 = {D[2]}, d1 d2 = {D[1][0][0] * D[2][0][0] + D[1][0][1] * D[2][1][0]}")
print(f"road 1, total complex by Smith form: H0 = {H[0]}, H1 = {H[1]}, H2 = {H[2]}")
print(f"H1 class: kernel of d1 spanned by ({m // g}, {-n // g}); d2 is {g} times it")
col, row, e2c, e2r = pages(cells, dh, dv)
print(f"road 2, column-first E1: column 0 rows 0, 1 = {col[0]}; column 1 rows 0, 1 = {col[1]}")
print(f"road 2, column-first E2 from Z/{n} --{m}--> Z/{n}: kernel {[x for x in range(n) if m * x % n == 0]}, image {sorted({m * x % n for x in range(n)})}: (0,0) order {e2c[0]}, (1,0) order {e2c[1]}")
print(f"road 3, row-first E1: row 0 columns 0, 1 = {row[0]}; row 1 columns 0, 1 = {row[1]}")
print(f"road 3, row-first E2 from Z/{m} --{n}--> Z/{m}: kernel {[x for x in range(m) if n * x % m == 0]}, image {sorted({n * x % m for x in range(m)})}: (0,0) order {e2r[0]}, (0,1) order {e2r[1]}")
print(f"road 4, gcd({m}, {n}) = {g}")
assert H[:3] == [("0" if g == 1 else f"Z/{g}")] * 2 + ["0"]
assert e2c == (g, g) and e2r == (g, g) and col[0] == [f"Z/{n}", "0"] and row[0] == [f"Z/{m}", "0"]
agree = 0
for a, b in product(range(1, 13), repeat=2):
    h, want = homology(*total(*square(a, b))), ("0" if gcd(a, b) == 1 else f"Z/{gcd(a, b)}")
    agree += h[:2] == [want, want] and pages(*square(a, b))[2] == pages(*square(a, b))[3] == (gcd(a, b), gcd(a, b))
print(f"sweep m, n = 1..12: total, column-first and row-first agree with Z/gcd in {agree} of 144")
assert agree == 144
for a, b in ((4, 9), (6, 6), (12, 18)): print(f"try: Z/{a}, Z/{b}: H0, H1 = {homology(*total(*square(a, b)))[:2]}")
# what breaks 1: a double complex whose diagonal 1 holds two E-infinity entries
k = 2
ce, De = total({(0, 1): 1, (0, 2): 1, (1, 0): 1, (1, 1): 1}, {(1, 1): 1}, {(0, 2): k, (1, 1): k})
ek = homology([1, 1], {1: [[k]]})  # each column is Z --k--> Z
print(f"extension: E-infinity (0,1) = {ek[0]}, (1,0) = {ek[0]}; total H1 = {homology(ce, De)[1]}")
assert homology(ce, De)[1] == f"Z/{k * k}" and ek[0] == f"Z/{k}"
# what breaks 2: resolve Z/4 by Z/3 --4--> Z/12 (not free), tensor with Z --6--> Z
row0 = finite_h([], [3], [6], [[]], [[4]])
tot1 = finite_h([3], [3, 12], [12], [[-6], [4]], [[4, 6]])
print(f"non-free: row 0 alone reads Tor1 order {row0}; total H1 order {tot1}")
assert row0 == 1 and tot1 == 2
# what breaks 3 and 4: no sign on dv (cancel it); stopping at E1
_, Dn = total(cells, {(1, 0): m, (1, 1): m}, {(0, 1): n, (1, 1): -n})
dd = Dn[1][0][0] * Dn[2][0][0] + Dn[1][0][1] * Dn[2][1][0]
print(f"no sign: d1 d2 = {dd}; stop at E1: H0 read as {col[0][0]}, H1 read as {col[1][0]}")
assert dd == 2 * m * n and col[0][0] != H[0]
# what breaks 5: a staircase where d2 is not zero; stopping at E2
sh, sv = {(2, 0): 1, (1, 1): 1}, {(1, 1): 1}
cs, Ds = total({(2, 0): 1, (1, 0): 1, (1, 1): 1, (0, 1): 1}, sh, sv)
z = sh[(2, 0)] // sv[(1, 1)]  # lift: d(e(2,0) + z e(1,1)) has no (1,0) part
print(f"staircase: E1 column 1 = {homology([1, 1], {1: [[sv[(1, 1)]]]})}, so E2 holds Z at (2,0) and (0,1)")
print(f"staircase: zig-zag d2 from (2,0) to (0,1) = {sh[(1, 1)] * z}; total H0, H1, H2 = {homology(cs, Ds)}")
assert homology(cs, Ds) == ["0", "0", "0"]; assert abs(sh[(1, 1)] * z) == 1
# house example: R = F2[x]/(x^2), M = N = F2, each resolved by ... R --x--> R --x--> R
def rank2(M):
    M, r = [x[:] for x in M], 0
    for j in range(len(M[0]) if M else 0):
        piv = next((i for i in range(r, len(M)) if M[i][j]), None)
        if piv is None: continue
        M[r], M[piv] = M[piv], M[r]
        M = [[a ^ b for a, b in zip(x, M[r])] if i != r and x[j] else x for i, x in enumerate(M)]
        r += 1
    return r
def d_house(t, h=True):  # Tot_t: R at (p, t - p), basis 1, x; x sends 1 to x and x to 0
    M = [[0] * (2 * t + 2) for _ in range(2 * t)]
    for p in range(t + 1):
        for s in (p - 1, p)[1 - h:]:  # horizontal to (p-1, t-p) unless h is off, vertical to (p, t-p-1)
            if 0 <= s < t: M[2 * s + 1][2 * p] ^= 1
    return M
dims = [2 * (t + 1) - rank2(d_house(t)) - rank2(d_house(t + 1)) for t in range(6)]
e1 = [2 * (t + 1) - rank2(d_house(t, False)) - rank2(d_house(t + 1, False)) for t in range(6)]  # columns only
dd0 = all(not any(sum(a * b for a, b in zip(r, c)) % 2 for r in d_house(t - 1) for c in zip(*d_house(t))) for t in range(2, 7))
print(f"house example over F2[x]/(x^2): page 1 (columns only), dimensions on diagonals 0..5 = {e1}")
print(f"house example: total H0..H5 dimensions over F2 = {dims}; d o d = 0 mod 2: {'yes' if dd0 else 'no'}")
assert dims == e1 == [1] * 6 and dd0
print("ALL CHECKS PASS")

# Engel's and Lie's theorems -- the check behind the card.  Standard library only.  Matrices are
# flat lists of whole numbers; p = 0 is exact arithmetic over the rationals, p = 2 is mod 2.
# Road 1: bracket chains, by exact rank.  Road 2: a common flag found by search, then the family
# conjugated into triangular form.  Road 3: ad v tested on a grid, and products counted.
from functools import reduce
from itertools import combinations, product
from math import gcd
def E(n, i, j):                                   # matrix unit: 1 at row i, column j
    return [1 if k == (i - 1) * n + j - 1 else 0 for k in range(n * n)]
def mul(a, b, n):
    return [sum(a[i * n + k] * b[k * n + j] for k in range(n)) for i in range(n) for j in range(n)]
def red(v, p):
    return [x % p for x in v] if p else list(v)
def br(a, b, n, p=0):                             # the bracket ab - ba
    return red([x - y for x, y in zip(mul(a, b, n), mul(b, a, n))], p)
def rank(vs, p=0):                                # exact row reduction, never dividing
    rows, r = [red(v, p) for v in vs], 0
    for c in range(len(rows[0]) if rows else 0):
        piv = next((i for i in range(r, len(rows)) if rows[i][c]), None)
        if piv is None:
            continue
        rows[r], rows[piv] = rows[piv], rows[r]
        for i in range(r + 1, len(rows)):
            row = red([rows[r][c] * x - rows[i][c] * y for x, y in zip(rows[i], rows[r])], p)
            g = reduce(gcd, row, 0)
            rows[i] = [x // g for x in row] if g and not p else row
        r += 1
    return r
def basis(vs, p=0):                               # keep each vector that adds to the span
    out = []
    for v in vs:
        if rank(out + [v], p) > len(out):
            out.append(v)
    return out
def series(g, n, p=0, lower=True):                # lower central (lower) or derived series
    dims, cur = [len(g)], g
    while True:
        nxt = basis([br(a, b, n, p) for a in (g if lower else cur) for b in cur], p)
        dims.append(len(nxt))
        if len(nxt) in (0, len(cur)):
            return dims
        cur = nxt
def ad_power(v, w, n, k):                         # (ad v)^k w = [v, [v, ... [v, w]]]
    for _ in range(k):
        w = br(v, w, n)
    return w
def ad_nilpotent(v, g, n):                        # (ad v)^dim kills every basis vector
    return all(not any(ad_power(v, w, n, len(g))) for w in g)
def engel_count(g, n):                            # grid: coefficients -2 to 2 on the basis
    grid = product(range(-2, 3), repeat=len(g))
    return sum(ad_nilpotent([sum(c * m[i] for c, m in zip(cs, g)) for i in range(n * n)], g, n) for cs in grid)
def minor(m, n, r, c):
    return [m[i * n + j] for i in range(n) for j in range(n) if i != r and j != c]
def det(m, n):                                    # cofactor expansion
    return m[0] if n == 1 else sum((-1) ** j * m[j] * det(minor(m, n, 0, j), n - 1) for j in range(n))
def adj(m, n):                                    # adjugate = inverse times determinant
    return [1] if n == 1 else [(-1) ** (i + j) * det(minor(m, n, j, i), n - 1) for i in range(n) for j in range(n)]
def apply(m, v, n):
    return [sum(m[i * n + k] * v[k] for k in range(n)) for i in range(n)]
def prim(cs, n):                                  # gcd of the k by k minors; 1 = extends to det 1 or -1
    k = len(cs)
    return reduce(gcd, [det([cs[j][i] for i in rs for j in range(k)], k) for rs in combinations(range(n), k)], 0)
def flag(fam, n, strict):                         # Engel (strict) or Lie: grow a common flag
    prev = []
    for k in range(n):
        for v in [list(v) for v in product(range(2, -3, -1), repeat=n)]:
            span = prev + ([] if strict else [v])
            if prim(prev + [v], n) == 1 and all(rank(span + [apply(X, v, n)]) == rank(span) for X in fam):
                prev.append(v)
                break
    Q = [prev[j][i] for i in range(n) for j in range(n)]
    s = det(Q, n)                                 # s = 1 or -1, so Q^-1 = s adj(Q)
    return prev, [[s * x for x in mul(mul(adj(Q, n), X, n), Q, n)] for X in fam]
def rows(m, n):
    return str([m[i * n:(i + 1) * n] for i in range(n)])
def upper(T, n, d):                               # zero below diagonal d (d = 1: strictly)
    return all(T[i * n + j] == 0 for i in range(n) for j in range(n) if j < i + d)
def yn(claim):
    return "yes" if claim else "no"

# The Heisenberg algebra n: x = E12, y = E23, z = E13, then disguised by P (det 1).
n3 = [E(3, 1, 2), E(3, 2, 3), E(3, 1, 3)]
P = [1, 1, 0, 1, 2, 1, 0, 1, 2]
X, Y, Z = [mul(mul(P, m, 3), adj(P, 3), 3) for m in n3]
print(f"det P = {det(P, 3)}; X = {rows(X, 3)}, Y = {rows(Y, 3)}, Z = {rows(Z, 3)}")
print(f"[X, Y] = Z: {yn(br(X, Y, 3) == Z)}; [X, Z] = 0: {yn(not any(br(X, Z, 3)))}; [Y, Z] = 0: {yn(not any(br(Y, Z, 3)))}")
lc_n, dr_n = series([X, Y, Z], 3), series([X, Y, Z], 3, lower=False)
print(f"road 1, Heisenberg: lower central dims {lc_n}, derived dims {dr_n}")
fl, Ts = flag([X, Y, Z], 3, True)
print(f"road 2, Engel flag: v1 = {fl[0]}, v2 = {fl[1]}, v3 = {fl[2]}")
for name, T in zip("XYZ", Ts):
    print(f"  {name} in the basis v1, v2, v3: {rows(T, 3)}")
strict = all(upper(T, 3, 1) for T in Ts)
triples = sum(not any(mul(mul(a, b, 3), c, 3)) for a in [X, Y, Z] for b in [X, Y, Z] for c in [X, Y, Z])
eng_n = engel_count(n3, 3)
print(f"  all three strictly upper triangular: {yn(strict)}; products of three that vanish: {triples} of 27")
print(f"road 3, Engel test: ad v nilpotent for {eng_n} of 125 grid elements")

# The 2-dimensional algebra [x, y] = y: x = E11, y = E12, disguised by P2 (det 1).
P2 = [2, 1, 1, 1]
X2, Y2 = [mul(mul(P2, m, 2), adj(P2, 2), 2) for m in [E(2, 1, 1), E(2, 1, 2)]]
print(f"[x, y] = y: X = {rows(X2, 2)}, Y = {rows(Y2, 2)}; [X, Y] = Y: {yn(br(X2, Y2, 2) == Y2)}")
lc_r, dr_r = series([X2, Y2], 2), series([X2, Y2], 2, lower=False)
print(f"road 1: lower central dims {lc_r} (stuck), derived dims {dr_r}; (ad X)^5 Y = Y: {yn(ad_power(X2, Y2, 2, 5) == Y2)}")
fl2, T2 = flag([X2, Y2], 2, False)
eng_r = engel_count([E(2, 1, 1), E(2, 1, 2)], 2)
print(f"road 2, Lie: common eigenvector v1 = {fl2[0]}, v2 = {fl2[1]}")
print(f"  X becomes {rows(T2[0], 2)}, Y becomes {rows(T2[1], 2)}; weight on v1: x -> {T2[0][0]}, y -> {T2[1][0]}")
print(f"road 3, Engel test: ad v nilpotent for {eng_r} of 25 grid elements")

# House example: sl(3), its upper triangular part b, and the corollary [b, b] nilpotent.
sl3 = [E(3, i, j) for i in range(1, 4) for j in range(1, 4) if i != j]
sl3 += [[a - b for a, b in zip(E(3, k, k), E(3, k + 1, k + 1))] for k in (1, 2)]
b3 = [m for m in sl3 if upper(m, 3, 0)]
bb = basis([br(a, c, 3) for a in b3 for c in b3])
d_sl3, d_b, l_b, l_bb = series(sl3, 3, lower=False), series(b3, 3, lower=False), series(b3, 3), series(bb, 3)
print(f"sl(3): derived dims {d_sl3}; b: derived dims {d_b}, lower central dims {l_b}")
print(f"[b, b]: dim {len(bb)}, strictly upper: {yn(all(upper(m, 3, 1) for m in bb))}, lower central dims {l_bb}")

# Traps: a basis of nilpotent matrices; characteristic 2; the real numbers.
e, f, m = E(2, 1, 2), E(2, 2, 1), [1, 1, -1, -1]
h = br(e, f, 2)
d_sl2 = series([e, f, m], 2, lower=False)
print(f"sl(2) basis e, f, m = {rows(m, 2)}: all square to zero: {yn(not any(mul(e, e, 2) + mul(f, f, 2) + mul(m, m, 2)))}")
print(f"  yet derived dims {d_sl2}; (e + f)^2 = {rows(mul([0, 1, 1, 0], [0, 1, 1, 0], 2), 2)}")
print(f"  Engel test on sl(2): ad v nilpotent for {engel_count([e, f, h], 2)} of 125 grid elements")
lc2 = series([e, f, h], 2, 2)
eig = [v for v in [[1, 0], [0, 1], [1, 1]] if all(rank([v, apply(M, v, 2)], 2) == 1 for M in [e, f, h])]
print(f"sl(2) over F2: h mod 2 = {rows(red(h, 2), 2)}; lower central dims {lc2}; common eigenvectors: {len(eig)} of 3")
print(f"  f sends (1, 0), the only eigenvector line of e, to {apply(f, [1, 0], 2)}")
J = [0, -1, 1, 0]
print(f"so(2) over R: J^2 = {rows(mul(J, J, 2), 2)}; eigenvalue equation t^2 + 1 = 0, discriminant {0 - 4 * det(J, 2)}")
assert lc_n == [3, 1, 0] and dr_n == [3, 1, 0] and br(X, Y, 3) == Z   # road 1: step 2
assert strict and triples == 27 and eng_n == 125 and Ts[1] == [0, 0, 3, 0, 0, -1, 0, 0, 0]
assert lc_r == [2, 1, 1] and dr_r == [2, 1, 0] and eng_r == 5 and ad_power(X2, Y2, 2, 5) == Y2
assert upper(T2[0], 2, 0) and upper(T2[1], 2, 0) and T2[0][0] == 1 and T2[1][0] == 0
assert d_sl3 == [8, 8] and d_b == [5, 3, 1, 0] and l_b == [5, 3, 3] and l_bb == [3, 1, 0]
assert d_sl2 == [3, 3] and not any(mul(m, m, 2)) and lc2 == [3, 1, 0] and eig == [] and engel_count([e, f, h], 2) == 17
print("ALL CHECKS PASS")

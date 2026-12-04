# Ore localisation and Goldie's theorem -- the check behind the card.
# Standard library only; Fraction is exact rational arithmetic, nothing more.
# Matrices are 2 by 2 lists of rows.  Free-algebra elements are dicts word -> coefficient.
from fractions import Fraction as Fr
from itertools import product

def mul(A, B):
    return [[A[i][0] * B[0][j] + A[i][1] * B[1][j] for j in range(2)] for i in range(2)]

def det(A):
    return A[0][0] * A[1][1] - A[0][1] * A[1][0]

def adj(A):                                        # adjugate: adj(A) A = A adj(A) = det(A) I
    return [[A[1][1], -A[0][1]], [-A[1][0], A[0][0]]]

def inv(A):                                        # inverse over Q, from the adjugate
    return [[Fr(x, det(A)) for x in row] for row in adj(A)]

def sc(c, A):
    return [[c * x for x in row] for row in A]

def show(A):
    return "[" + ", ".join("[" + ", ".join(str(x) for x in row) + "]" for row in A) + "]"

def rank(rows):                                    # Gaussian elimination over Q, exact
    rows, r = [[Fr(x) for x in row] for row in rows], 0
    for c in range(len(rows[0]) if rows else 0):
        p = next((i for i in range(r, len(rows)) if rows[i][c] != 0), None)
        if p is None:
            continue
        rows[r], rows[p] = rows[p], rows[r]
        for i in range(len(rows)):
            if i != r and rows[i][c] != 0:
                f = rows[i][c] / rows[r][c]
                rows[i] = [u - f * v for u, v in zip(rows[i], rows[r])]
        r += 1
    return r

def pmul(f, g, commute=False):                     # multiply free-algebra elements
    out = {}
    for u, a in f.items():
        for v, b in g.items():
            w = "".join(sorted(u + v)) if commute else u + v
            out[w] = out.get(w, 0) + a * b
    return {w: c for w, c in out.items() if c != 0}

def words(n):                                      # all words in x, y of length <= n, shortest first
    out, layer = [""], [""]
    for _ in range(n):
        layer = [w + c for w in layer for c in "xy"]
        out += layer
    return out

def yn(claim):
    return "yes" if claim else "no"

# 1. M_2(Z) inside M_2(Q): move a denominator from the right to the left
s, a = [[2, 1], [0, 3]], [[1, 0], [1, 2]]
d = det(s)
s1, a1 = sc(d, [[1, 0], [0, 1]]), mul(a, adj(s))   # road one: s' = det(s) I, a' = a adj(s)
q = mul(a, inv(s))
print(f"s = {show(s)}, det s = {d}; a = {show(a)}")
print(f"a s^-1 = {show(q)};  s^-1 a = {show(mul(inv(s), a))}")
print(f"road one: s' = {show(s1)}, a' = {show(a1)}; s'a = {show(mul(s1, a))}, a's = {show(mul(a1, s))}")
key, best = None, None                             # road two: search s' with entries -6..6
for e in product(range(-6, 7), repeat=4):          # smallest |det|, then entries, then fewest signs
    t = [[e[0], e[1]], [e[2], e[3]]]
    if det(t) != 0 and all(x.denominator == 1 for row in mul(t, q) for x in row):
        k = (abs(det(t)), max(map(abs, e)), det(t) < 0, sum(x < 0 for x in e), e)
        if key is None or k < key:
            key, best = k, t
a2 = [[int(x) for x in row] for row in mul(best, q)]
print(f"road two, search: s' = {show(best)}, det {det(best)}, a' = {show(a2)}; s'a = {show(mul(best, a))}, a's = {show(mul(a2, s))}")
t, b = [[1, 1], [-1, 1]], [[0, 1], [1, 0]]         # product of two left fractions
u, c = sc(det(t), [[1, 0], [0, 1]]), mul(a, adj(t))
ore_prod = mul(inv(mul(u, s)), mul(c, b))
direct = mul(mul(inv(s), a), mul(inv(t), b))
print(f"(s^-1 a)(t^-1 b) with t = {show(t)}, b = {show(b)}: Ore rewrite u = {show(u)}, c = {show(c)}")
print(f"  (us)^-1 (cb) = {show(ore_prod)};  direct over Q = {show(direct)}")
qq = [[Fr(1, 2), Fr(1, 3)], [Fr(0), Fr(1)]]        # every rational matrix is a left fraction
print(f"{show(qq)} = (6I)^-1 {show(sc(6, qq))}")
box = [[[e[0], e[1]], [e[2], e[3]]] for e in product(range(-2, 3), repeat=4)]
zero = [[0, 0], [0, 0]]
zd = [m for m in box if any(x != zero and (mul(x, m) == zero or mul(m, x) == zero) for x in box)]
sing = [m for m in box if det(m) == 0]
print(f"M_2(Z), entries -2..2: {len(box)} matrices, {len(sing)} with det 0, {len(zd)} zero divisors in the box")
rows3 = [[1, 0], [0, 1], [1, 1]]                   # (1, 1) = (1, 0) + (0, 1)
print(f"left ideals R A, A with one row (1,0), (0,1), (1,1): rows have rank {rank(rows3)}, so these three do not sum directly")

# 2. The free algebra Q<x, y>: x R and y R meet only in 0
W2, W3 = words(2), words(3)
def matrix(cols):
    return [[col.get(w, 0) for col in cols] for w in W3]
right = [{"x" + w: 1} for w in W2] + [{"y" + w: -1} for w in W2]
left = [{w + "x": 1} for w in W2] + [{w + "y": -1} for w in W2]
print(f"(a, b) -> xa - yb on words of length <= 2: {2 * len(W2)} unknowns, rank {rank(matrix(right))}")
print(f"(a, b) -> ax - by on words of length <= 2: {2 * len(W2)} unknowns, rank {rank(matrix(left))}")
W1 = words(1)
coef = list(product((-1, 0, 1), repeat=3))
def solutions(commute, side):
    n = 0
    for ca, cb in product(coef, coef):
        f = {w: k for w, k in zip(W1, ca) if k}
        g = {w: k for w, k in zip(W1, cb) if k}
        lhs = pmul({"x": 1}, f, commute) if side == "R" else pmul(f, {"x": 1}, commute)
        rhs = pmul({"y": 1}, g, commute) if side == "R" else pmul(g, {"y": 1}, commute)
        n += lhs == rhs
    return n
sr, sl, sc_ = solutions(False, "R"), solutions(False, "L"), solutions(True, "R")
print(f"brute force, coefficients -1..1 on 1, x, y: {len(coef) ** 2} pairs; xa = yb {sr}, ax = by {sl}; commuting x, y: {sc_}")
chain = [{w + "y" + "x" * i: 1} for i in range(5) for w in W1]
W7 = words(6)
print(f"left ideals R y x^i, i = 0..4, sampled by w y x^i with w = 1, x, y: {len(chain)} words, rank {rank([[col.get(w, 0) for col in chain] for w in W7])}, no word shared")

# 3. The house example T: upper triangular, Artinian, not semiprime
tri = [[[e[0], e[1]], [0, e[2]]] for e in product(range(-2, 3), repeat=3)]
tzd = [m for m in tri if any(x != zero and (mul(x, m) == zero or mul(m, x) == zero) for x in tri)]
unit = [m for m in tri if m[0][0] * m[1][1] != 0]
J = [[0, 1], [0, 0]]
JTJ = [mul(mul(J, e), J) for e in ([[1, 0], [0, 0]], J, [[0, 0], [0, 1]])]
print(f"T, entries -2..2: {len(tri)} matrices, {len(tri) - len(tzd)} regular, {len(unit)} invertible in T")
print(f"J = {show(J)}: J^2 = {show(mul(J, J))}; J T J = 0 on the basis: {yn(all(m == zero for m in JTJ))}")
print(f"mistake, take s' = s and a' = a: s a = {show(mul(s, a))}, a s = {show(mul(a, s))}")
print(f"mistake, invert E11 = [[1, 0], [0, 0]]: E22 E11 = {show(mul([[0, 0], [0, 1]], [[1, 0], [0, 0]]))}, so E22 would be 0")

assert mul(s1, a) == mul(a1, s) and mul(best, a) == mul(a2, s)          # both witnesses satisfy s'a = a's
assert abs(det(best)) == abs(d)                                        # search finds |det s'| = |det s|
assert rank(rows3) == 2                                                # three rows in a plane: not direct
assert ore_prod == direct                                               # Ore product = rational product
assert sorted(map(str, zd)) == sorted(map(str, sing))                   # regular <=> det != 0
assert rank(matrix(right)) == 2 * len(W2) and rank(matrix(left)) == 2 * len(W2)
assert sr == 1 and sl == 1 and sc_ == 3                                 # free: only zero; commuting: 3
assert rank([[col.get(w, 0) for col in chain] for w in W7]) == len(chain)
assert len(tri) - len(tzd) == len(unit) == 80 and mul(J, J) == zero
print("ALL CHECKS PASS")

# Jordan algebras and the Albert algebra -- the check behind the card.  Nothing
# is imported.  Every number is a whole number: J(x, y) = xy + yx is twice the
# Jordan product x o y, so each identity is tested exactly, with no rounding.
MASK = (1 << 64) - 1
STATE = [20261130]                         # SplitMix64 seed, written out below

def rand_small():                          # a whole number from -3 to 3
    STATE[0] = (STATE[0] + 0x9E3779B97F4A7C15) & MASK
    z = STATE[0]
    z = ((z ^ (z >> 30)) * 0xBF58476D1CE4E5B9) & MASK
    z = ((z ^ (z >> 27)) * 0x94D049BB133111EB) & MASK
    return (z ^ (z >> 31)) % 7 - 3

# Octonion units e0 = 1 and e1..e7, with e_i e_(i+1) = e_(i+3), indices mod 7.
TABLE = [[(1, a + b) if a == 0 or b == 0 else (-1, 0) for b in range(8)] for a in range(8)]
for i in range(7):
    a, b, c = i + 1, (i + 1) % 7 + 1, (i + 3) % 7 + 1
    for p, q, r in ((a, b, c), (b, c, a), (c, a, b)):
        TABLE[p][q], TABLE[q][p] = (1, r), (-1, r)

def omul(x, y):                            # product of two octonions, 64 terms
    out = [0] * 8
    for a in range(8):
        for b in range(8):
            s, c = TABLE[a][b]
            out[c] += s * x[a] * y[b]
    return out

def conj(x):
    return [x[0]] + [-v for v in x[1:]]

def mmul(X, Y):                            # matrix product, octonion entries
    n = len(X)
    return [[[sum(omul(X[i][k], Y[k][j])[c] for k in range(n)) for c in range(8)]
             for j in range(n)] for i in range(n)]

def J(X, Y):                               # J(X, Y) = XY + YX = 2 (X o Y)
    A, B = mmul(X, Y), mmul(Y, X)
    return [[[p + q for p, q in zip(A[i][j], B[i][j])] for j in range(len(X))] for i in range(len(X))]

def real(rows):                            # a real matrix as octonion entries
    return [[[v] + [0] * 7 for v in row] for row in rows]

def show(M, scale=1):                      # real parts, divided exactly by scale
    assert all(e[0] % scale == 0 and not any(e[1:]) for row in M for e in row)
    return [[e[0] // scale for e in row] for row in M]

def hermitian(n):                          # random n-by-n Hermitian octonion matrix
    X = [[None] * n for _ in range(n)]
    for i in range(n):
        X[i][i] = [rand_small()] + [0] * 7
        for j in range(i + 1, n):
            X[i][j] = [rand_small() for _ in range(8)]
            X[j][i] = conj(X[i][j])
    return X

def jordan_gap(X, Y):                      # nonzero coordinates of 8 x (left - right)
    XX = J(X, X)
    L, R = J(J(X, Y), XX), J(X, J(Y, XX))
    return sum(1 for i in range(len(X)) for j in range(len(X)) for c in range(8) if L[i][j][c] != R[i][j][c])

def rank(rows):                            # exact rank by whole-number elimination
    rows, r = [list(v) for v in rows], 0
    for col in range(len(rows[0])):
        piv = next((k for k in range(r, len(rows)) if rows[k][col]), None)
        if piv is None:
            continue
        rows[r], rows[piv] = rows[piv], rows[r]
        for k in range(len(rows)):
            if k != r and rows[k][col]:
                f, g = rows[k][col], rows[r][col]
                rows[k] = [g * u - f * w for u, w in zip(rows[k], rows[r])]
        r += 1
    return r

def spin(x, y):                            # spin factor: (a, v) o (b, w) = (ab + v.w, aw + bv)
    return (x[0] * y[0] + sum(p * q for p, q in zip(x[1], y[1])),
            [x[0] * q + y[0] * p for p, q in zip(x[1], y[1])])

x, y, z = real([[1, 2], [2, 3]]), real([[0, 1], [1, 0]]), real([[1, 0], [0, 0]])
xy, yx = show(mmul(x, y)), show(mmul(y, x))
print(f"x = {show(x)}, y = {show(y)}; xy = {xy}, yx = {yx}")
print(f"x o y = (xy + yx)/2 = {show(J(x, y), 2)}; xy symmetric: {'yes' if xy[0][1] == xy[1][0] else 'no'}")
sx, sy = (2, [-1, 2]), (0, [0, 1])         # (a, (v1, v2)) stands for [[a + v1, v2], [v2, a - v1]]
a, v = spin(sx, sy)
print(f"spin factor road: (2, (-1, 2)) o (0, (0, 1)) = ({a}, {tuple(v)}) -> {[[a + v[0], v[1]], [v[1], a - v[0]]]}")
print(f"x o x = {show(J(x, x), 2)} = x squared {show(mmul(x, x))}")
left, right = show(J(J(x, y), J(x, x)), 8), show(J(x, J(y, J(x, x))), 8)
print(f"Jordan identity: (x o y) o (x o x) = {left}, x o (y o (x o x)) = {right}")
asl, asr = show(J(J(x, y), z), 4), show(J(x, J(y, z)), 4)
print(f"z = {show(z)}: (x o y) o z = {asl}, x o (y o z) = {asr}")
print(f"flexible: (x o y) o x = {show(J(J(x, y), x), 4)} = x o (y o x) = {show(J(x, J(y, x)), 4)}")
print(f"commutator xy - yx = {[[xy[i][j] - yx[i][j] for j in range(2)] for i in range(2)]}")
u, w = (rand_small(), [rand_small() for _ in range(5)]), (rand_small(), [rand_small() for _ in range(5)])
uu = spin(u, u)
gap = [p - q for p, q in zip([spin(spin(u, w), uu)[0]] + spin(spin(u, w), uu)[1],
                             [spin(u, spin(w, uu))[0]] + spin(u, spin(w, uu))[1])]
print(f"spin factor R + R^5, u = {u[0]}, {u[1]}: Jordan identity gap {gap}")
norm = u[0] ** 2 - sum(t * t for t in u[1])
quad = [p - 2 * u[0] * q for p, q in zip([uu[0]] + uu[1], [u[0]] + u[1])]
print(f"u o u - 2a u = {quad}, which is -(a^2 - |v|^2) = {-norm} times 1")
dims = []
for d in (1, 2, 4, 8):                     # Hermitian 3-by-3 over R, C, H, O
    vecs = []
    for i in range(3):
        for j in range(3):
            for k in range(d):
                E = [[[0] * d for _ in range(3)] for _ in range(3)]
                E[i][j][k] += 1
                E[j][i][k] += 1 if k == 0 else -1
                vecs.append([t for row in E for e in row for t in e])
    dims.append(rank(vecs))
    print(f"Hermitian 3-by-3 over dimension {d}: rank count {dims[-1]}, formula 3 + 3 x {d} = {3 + 3 * d}")
trials = [jordan_gap(hermitian(3), hermitian(3)) for _ in range(4)]
print(f"Albert algebra, 4 random pairs, entries -3..3: Jordan identity gaps {trials} of 72 coordinates")
X = hermitian(3)
X2, X3 = J(X, X), J(X, J(X, X))            # 2 x^2 and 4 x^3
L5, R5 = J(X2, X3), J(X, J(X, X3))         # 16 (x^2 o x^3) and 16 (x o x^4), degree 5
pw = sum(1 for i in range(3) for j in range(3) for c in range(8) if L5[i][j][c] != R5[i][j][c])
tr = sum(X2[i][i][0] for i in range(3)) // 2
sq = sum(X[i][i][0] ** 2 for i in range(3)) + 2 * sum(t * t for i in range(3) for j in range(i + 1, 3) for t in X[i][j])
print(f"Albert powers: x^2 o x^3 against x o x^4, gaps {pw}; trace(x o x) = {tr}, sum of squares = {sq}")
bad = [jordan_gap(hermitian(4), hermitian(4)) for _ in range(4)]
print(f"Hermitian 4-by-4 octonion matrices, 4 random pairs: Jordan identity gaps {bad} of 128")
s = real([[0, 1], [-1, 0]])
print(f"not formally real: s = {show(s)}, s o s + 1 o 1 = {[[p + q for p, q in zip(r1, r2)] for r1, r2 in zip(show(J(s, s), 2), [[1, 0], [0, 1]])]}")
print(f"wrong counts: all 9 entries octonions {9 * 8}; both triangles counted {3 + 6 * 8}; right {3 + 3 * 8}")
print(f"house example: sl(3) has 9 - 1 = {9 - 1} dimensions; F4, the Albert algebra's symmetry group, has 52 (stated)")
assert show(J(x, y), 2) == [[a + v[0], v[1]], [v[1], a - v[0]]]   # matrix road = spin road
assert left == right and asl != asr and xy != yx                    # identity holds, association fails
assert gap == [0] * 6 and quad == [-norm, 0, 0, 0, 0, 0]          # u o u = 2a u - N(u) 1
assert dims == [6, 9, 15, 27] and trials == [0, 0, 0, 0] and pw == 0 and tr == sq
assert all(b > 0 for b in bad)                                      # 4-by-4 octonion fails
print("ALL CHECKS PASS")

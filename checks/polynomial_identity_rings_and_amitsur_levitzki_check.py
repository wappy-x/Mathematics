# Polynomial identities -- the check behind the card.  Standard library only.
# Matrices are lists of integer rows.  Three roads: exact evaluation on a spanning set
# (enough for a multilinear polynomial), the rank of the evaluation map on all multilinear
# words of one degree, and seeded random integer matrices (SplitMix64, the same in Rust).
from functools import reduce
from itertools import permutations, product
P, M64 = 1_000_003, (1 << 64) - 1

def mul(a, b):
    n = len(a)
    return [[sum(a[i][k] * b[k][j] for k in range(n)) for j in range(n)] for i in range(n)]
def lin(a, b, t=1): return [[x + t * y for x, y in zip(r, s)] for r, s in zip(a, b)]
def unit(i, j, n): return [[int((r, c) == (i, j)) for c in range(n)] for r in range(n)]
def word(ms): return reduce(mul, ms)
def sign(p): return (-1) ** sum(p[i] > p[j] for i in range(len(p)) for j in range(i + 1, len(p)))
def zero(a): return not any(any(r) for r in a)
def s(ms):                                             # standard polynomial s_k
    out = [[0] * len(ms[0]) for _ in ms[0]]
    for p in permutations(range(len(ms))):
        out = lin(out, word([ms[i] for i in p]), sign(p))
    return out
def br(a, b): return lin(mul(a, b), mul(b, a), -1)  # the commutator ab - ba

# Road 1: the staircase e11, e12, e22, e23, ... has exactly one ordering that multiplies to nonzero.
stair = lambda n: [unit(k // 2, (k + 1) // 2, n) for k in range(2 * n - 1)]
st = stair(2)
print("staircase in M_2: e11, e12, e22")
for p in permutations(range(3)):
    print(f"order {''.join(str(i + 1) for i in p)} sign {sign(p):+d} product {word([st[i] for i in p])}")
print(f"s_3(e11, e12, e22) = {s(st)}; dimension bound s_{2 * 2 + 1}, Amitsur-Levitzki s_4")
assert s(st) == unit(0, 1, 2)
for n in (3, 4):
    st = stair(n)
    perms = list(permutations(range(2 * n - 1)))
    nz = sum(not zero(word([st[i] for i in p])) for p in perms)
    print(f"staircase in M_{n}: {len(perms)} orderings, {nz} nonzero, s_{2 * n - 1} = e1{n}: {s(st) == unit(0, n - 1, n)}; dimension bound s_{n * n + 1}, Amitsur-Levitzki s_{2 * n}")
    assert nz == 1 and s(st) == unit(0, n - 1, n)

# Road 2: a multilinear polynomial vanishes on an algebra iff it vanishes on a basis.
E2 = [unit(i, j, 2) for i in range(2) for j in range(2)]
T2 = [unit(0, 0, 2), unit(0, 1, 2), unit(1, 1, 2)]
tup = list(product(range(4), repeat=4))
rep = sum(len(set(t)) < 4 for t in tup)
assert all(zero(s([E2[i] for i in t])) for t in tup)
print(f"s_4 on the M_2 basis: {len(tup)} tuples, {rep} with a repeat, {len(tup) - rep} without, all zero")

def insert(basis, v):                                  # echelon form mod P; True if v is new
    v = {k: c % P for k, c in v.items() if c % P}
    while v:
        k = min(v)
        if k not in basis:
            inv = pow(v[k], P - 2, P)
            basis[k] = {kk: c * inv % P for kk, c in v.items()}
            return True
        c = v[k]
        for kk, b in basis[k].items():
            v[kk] = (v.get(kk, 0) - c * b) % P
            if v[kk] == 0:
                del v[kk]
    return False
def rank(vs):
    basis = {}
    return sum(insert(basis, v) for v in vs)
def ident_dim(B, d):                                   # d! minus the rank of evaluation on basis tuples
    perms, n, rows = list(permutations(range(d))), len(B[0]), []
    for t in product(B, repeat=d):
        ws = [word([t[i] for i in p]) for p in perms]
        rows += [{j: w[r][c] for j, w in enumerate(ws) if w[r][c]} for r in range(n) for c in range(n)]
    return len(perms) - rank(rows)
dm = [ident_dim(E2, d) for d in (1, 2, 3, 4)]
dt = [ident_dim(T2, d) for d in (1, 2, 3, 4)]
print(f"multilinear identities, degree 1 to 4: M_2 {dm}, T_2 {dt}")
assert dm == [0, 0, 0, 1] and dt == [0, 0, 0, 6]
idx = {p: j for j, p in enumerate(permutations(range(4)))}
def pair_vec(a, b, c, d):                              # [x_a, x_b][x_c, x_d] over the 24 words
    v = {}
    for p, q, g in ((a, b, 1), (b, a, -1)):
        for r, t, h in ((c, d, 1), (d, c, -1)):
            v[idx[(p, q, r, t)]] = g * h
    return v
pairs = [(a, b) + tuple(x for x in range(4) if x not in (a, b)) for a in range(4) for b in range(a + 1, 4)]
vecs, s4 = [pair_vec(*q) for q in pairs], {j: sign(p) for p, j in idx.items()}
van = all(zero(mul(br(t[a], t[b]), br(t[c], t[d]))) for t in product(T2, repeat=4) for a, b, c, d in pairs)
print(f"T_2: {len(pairs)} products [x_a, x_b][x_c, x_d], rank {rank(vecs)}, rank with s_4 {rank(vecs + [s4])}, all zero on T_2: {van}")
assert rank(vecs) == 6 and rank(vecs + [s4]) == 6 and van

# Multilinearising [x, y]^2 = 0 on T_2, and setting the copies equal again.
f = lambda x1, x2, y1, y2: lin(lin(mul(br(x1, y1), br(x2, y2)), mul(br(x1, y2), br(x2, y1))),
                               lin(mul(br(x2, y1), br(x1, y2)), mul(br(x2, y2), br(x1, y1))))
lz = all(zero(f(*t)) for t in product(T2, repeat=4))
e12, e21 = E2[1], E2[2]
print(f"linearised [x, y]^2 zero on all 81 T_2 basis tuples: {lz}; on M_2 f(e12, e12, e21, e21) = {f(e12, e12, e21, e21)}, [e12, e21]^2 = {mul(br(e12, e21), br(e12, e21))}")
assert lz and f(e12, e12, e21, e21) == [[4, 0], [0, 4]]

# The Wagner-Hall identity: a 2 by 2 commutator squares to a scalar.
x, y = [[1, 2], [3, 4]], [[0, 1], [1, 0]]
c = br(x, y)
det = c[0][0] * c[1][1] - c[0][1] * c[1][0]
print(f"x = {x}, y = {y}, xy = {mul(x, y)}, yx = {mul(y, x)}, c = {c}, trace {c[0][0] + c[1][1]}, det {det}, c^2 = {mul(c, c)}")
assert mul(c, c) == [[-det, 0], [0, -det]]

# Road 3: seeded random integer matrices, entries -9 to 9.
state = 2026
def rnd():
    global state
    state = (state + 0x9E3779B97F4A7C15) & M64
    z = ((state ^ (state >> 30)) * 0xBF58476D1CE4E5B9) & M64
    z = ((z ^ (z >> 27)) * 0x94D049BB133111EB) & M64
    return z ^ (z >> 31)
def rmat(n, upper=False): return [[rnd() % 19 - 9 if c >= r or not upper else 0 for c in range(n)] for r in range(n)]
N, tally = 200, [0, 0, 0, 0]
for _ in range(N):
    a, b, cc, d = (rmat(2) for _ in range(4))
    tally[0] += zero(s([a, b, cc, d]))
    tally[1] += zero(s([a, b, cc]))
    tally[2] += zero(br(mul(br(a, b), br(a, b)), cc))
    u = [rmat(2, True) for _ in range(4)]
    tally[3] += zero(mul(br(u[0], u[1]), br(u[2], u[3])))
s6 = sum(zero(s([rmat(3) for _ in range(6)])) for _ in range(20))
print(f"random 2 by 2, {N} trials: s_4 zero {tally[0]}, s_3 zero {tally[1]}, [[x, y]^2, z] zero {tally[2]}")
print(f"random T_2, {N} trials: [x, y][z, w] zero {tally[3]}; random 3 by 3, 20 trials: s_6 zero {s6}")
assert tally == [N, 0, N, N] and s6 == 20

# What breaks.
g = lambda m: lin(word([m, m, m]), mul(m, m), -1)
print(f"mistake, x^3 - x^2 on the 4 units: zero {sum(zero(g(e)) for e in E2)} of 4; at 2I: {g([[2, 0], [0, 2]])}")
cc = br(unit(0, 1, 3), unit(1, 0, 3))
hall3 = br(mul(cc, cc), unit(0, 2, 3))
print(f"mistake, [[x, y]^2, z] on M_3 at e12, e21, e13: {hall3}")
assert sum(zero(g(e)) for e in E2) == 4 and g([[2, 0], [0, 2]]) == [[4, 0], [0, 4]] and hall3 == unit(0, 2, 3)
def qmul(a, b):                                        # quaternions as [1, i, j, k] parts
    (a1, a2, a3, a4), (b1, b2, b3, b4) = a, b
    return [a1*b1 - a2*b2 - a3*b3 - a4*b4, a1*b2 + a2*b1 + a3*b4 - a4*b3,
            a1*b3 - a2*b4 + a3*b1 + a4*b2, a1*b4 + a2*b3 - a3*b2 + a4*b1]
qi, qj = [0, 1, 0, 0], [0, 0, 1, 0]
qc = [p - q for p, q in zip(qmul(qi, qj), qmul(qj, qi))]
print(f"mistake, s_2 = xy - yx on the quaternions at i, j: {qc}")
print(f"mistake, [x, y][z, w] on M_2 at e12, e21, e12, e21: {mul(br(e12, e21), br(e12, e21))}")
assert qc == [0, 0, 0, 2] and mul(br(e12, e21), br(e12, e21)) == [[1, 0], [0, 1]]
print("ALL CHECKS PASS")

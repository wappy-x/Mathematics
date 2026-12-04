# Morita equivalence -- the check behind the card.  Nothing is imported.  Rings are
# spans of small integer matrices over Q; every dimension is a rank, found by exact
# integer row reduction.  Roads: solve for module maps against the count a x b; rebuild
# a module from its corner against its dimension; centres and ideals by solving.
def gcd(a, b):
    while b:
        a, b = b, a % b
    return abs(a)

def rank(rows):                                  # exact rank over Q, integer arithmetic only
    rows, r = [list(x) for x in rows if any(x)], 0
    for c in range(len(rows[0]) if rows else 0):
        piv = next((i for i in range(r, len(rows)) if rows[i][c]), None)
        if piv is None:
            continue
        rows[r], rows[piv] = rows[piv], rows[r]
        for i in range(len(rows)):
            if i != r and rows[i][c]:
                a, b = rows[r][c], rows[i][c]
                rows[i] = [a * x - b * y for x, y in zip(rows[i], rows[r])]
                g = 0
                for x in rows[i]:
                    g = gcd(g, x)
                if g:
                    rows[i] = [x // g for x in rows[i]]
        r += 1
    return r

def E(i, j, n=2):
    return [[1 if (r, c) == (i, j) else 0 for c in range(n)] for r in range(n)]

def mul(A, B):
    return [[sum(A[i][k] * B[k][j] for k in range(len(B))) for j in range(len(B[0]))] for i in range(len(A))]

def sub(A, B):
    return [[x - y for x, y in zip(r, s)] for r, s in zip(A, B)]

def flat(A):
    return [x for r in A for x in r]

def kron(A, d):                                  # A acting on V^n, V = Q^d: column vectors of V
    n = len(A)
    return [[A[i // d][j // d] if i % d == j % d else 0 for j in range(n * d)] for i in range(n * d)]

def act(A, x):
    return [sum(a * y for a, y in zip(row, x)) for row in kron(A, len(x) // len(A))]

def span_dim(mats):
    return rank([flat(m) for m in mats])

def ideal_dim(alg, x):                           # dimension of the two-sided ideal R x R
    return span_dim([mul(mul(a, x), b) for a in alg for b in alg])

def centre_dim(alg):                             # solve X B = B X for X in the span, every B
    cols = [sum((flat(sub(mul(Bi, Bj), mul(Bj, Bi))) for Bj in alg), []) for Bi in alg]
    return len(alg) - rank(cols)

def hom_dim(a, b):                               # M_2(Q)-maps (Q^a)^2 -> (Q^b)^2, by solving
    cols = []
    for r in range(2 * b):
        for c in range(2 * a):
            U = [[1 if (i, j) == (r, c) else 0 for j in range(2 * a)] for i in range(2 * b)]
            cols.append(sum((flat(sub(mul(kron(A, b), U), mul(U, kron(A, a)))) for A in M2), []))
    return 4 * a * b - rank(cols)

def hnf2(rows):                                  # basis of a lattice in Z^2, Euclid on columns
    rows = [list(r) for r in rows]
    while sum(1 for r in rows if r[0]) > 1:
        rows.sort(key=lambda r: (r[0] == 0, abs(r[0])))
        q = rows[1][0] // rows[0][0]
        rows[1] = [x - q * y for x, y in zip(rows[1], rows[0])]
    top = next(r for r in rows if r[0])
    g = 0
    for r in rows:
        if not r[0]:
            g = gcd(g, r[1])
    if top[0] < 0:
        top = [-top[0], -top[1]]
    return [[top[0], top[1] % g], [0, g]]

def yn(c):
    return "yes" if c else "no"

M2 = [E(0, 0), E(0, 1), E(1, 0), E(1, 1)]
T = [E(0, 0), E(0, 1), E(1, 1)]
QQ = [E(0, 0), E(1, 1)]
e, I2 = E(0, 0), [[1, 0], [0, 1]]
A, B, x = [[1, 2], [3, 4]], [[0, 1], [-1, 2]], [1, -2, 3, 4, 0, 5]
mod_ok = act(mul(A, B), x) == act(A, act(B, x)) and act(I2, x) == x
rank_e6, rank_e2 = rank(kron(e, 3)), rank(kron(e, 1))
counit = rank([act(p, [1 if k == s else 0 for k in range(6)]) for p in (E(0, 0), E(1, 0)) for s in range(3)])
homs = [hom_dim(a, b) for a in (1, 2, 3) for b in (1, 2, 3)]
prods = [a * b for a in (1, 2, 3) for b in (1, 2, 3)]
full, corner = ideal_dim(M2, e), span_dim([mul(mul(e, a), e) for a in M2])
comm = sub(mul(E(0, 1), E(1, 0)), mul(E(1, 0), E(0, 1)))
ideals = [ideal_dim(M2, b) for b in M2]
TeT = [ideal_dim(T, f) for f in (E(0, 0), E(1, 1), I2)]
eTe = [span_dim([mul(mul(f, a), f) for a in T]) for f in (E(0, 0), E(1, 1))]
J2 = mul(E(0, 1), E(0, 1))
p2sq = hnf2([[4, 0], [2, 2], [-4, 2]])           # (2, 1 + r)^2 with r^2 = -5, as a + b r
norm2 = [(a, b) for a in range(-2, 3) for b in range(-2, 3) if a * a + 5 * b * b == 2]

print("V = Q^3 as column vectors V^2: (AB)x = A(Bx) and 1x = x on a test vector:", yn(mod_ok))
print(f"dim V^2 = {len(x)} = 2 x 3; e = E11 keeps rank {rank_e6} of it, so eV^2 = V")
print(f"column module Q^2: e keeps rank {rank_e2}, so it comes from V = Q")
print(f"counit Re (x) eM -> M for M = V^2: 2 x 3 = {2 * 3} products of rank {counit}")
print(f"Hom over M_2(Q) from (Q^a)^2 to (Q^b)^2, a, b = 1..3, by solving: {homs}")
print(f"Hom over Q from Q^a to Q^b, the count a x b:                   {prods}")
print(f"full idempotent: dim M_2(Q) e M_2(Q) = {full} of 4; corner e M_2(Q) e: dim {corner}")
print(f"centre of M_2(Q) by solving: dim {centre_dim(M2)} (the scalars); centre of Q: dim {centre_dim([[[1]]])}")
print(f"E12 E21 - E21 E12 = {comm}: M_2(Q) is not commutative")
print(f"two-sided ideal made by each of E11, E12, E21, E22: dims {ideals}: M_2(Q) is simple")
print(f"house ring T: dim {span_dim(T)}; J = span E12 has J^2 = {J2}; centre dim {centre_dim(T)}")
print(f"T e T for e = E11, E22, 1: dims {TeT} of 3; corners e T e: dims {eTe}")
print(f"Q x Q with e = (1, 0): R e R dim {ideal_dim(QQ, e)} of 2; e times (0, 1) = {mul(e, E(1, 1))}")
print(f"centre of Q x Q: dim {centre_dim(QQ)}, against {centre_dim([[[1]]])} for Q")
print(f"p2 = (2, 1 + sqrt-5): p2^2 has lattice basis {p2sq} = 2 Z[sqrt-5]; a^2 + 5b^2 = 2: {norm2}")
print("mistake 1, commutativity carried across: Q is commutative, the commutator above is not 0")
print(f"mistake 2, dimension carried across: the 6-dim module comes from dim {rank_e6}, not 6")
print(f"mistake 3, a corner that is not full: E11 T E11 = Q (dim {eTe[0]}), but T e T is {TeT[0]} of 3")
print(f"mistake 4, same centre taken as enough: T, Q both centre dim 1; T/J = Q x Q has centre dim {centre_dim(QQ)}: 2 simples")
assert homs == prods                                       # solved Hom dims against a x b
assert rank_e6 == 3 and counit == 6 and rank_e2 == 1       # corner rebuilds V; counit onto
assert full == 4 and corner == 1 and ideals == [4, 4, 4, 4]
assert centre_dim(M2) == 1 and centre_dim(QQ) == 2 and centre_dim(T) == 1
assert TeT == [2, 2, 3] and eTe == [1, 1] and ideal_dim(QQ, e) == 1
assert p2sq == [[2, 0], [0, 2]] and norm2 == [] and mod_ok and comm != [[0, 0], [0, 0]]
print("ALL CHECKS PASS")

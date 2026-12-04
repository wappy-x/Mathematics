# Units and idempotents -- the check behind the card.  Nothing is imported; every number
# is an exact integer.  An operator on sequences is an infinite matrix; the code keeps a
# 16 by 16 window and compares only its top 8 by 8 corner, which no product here reaches
# past.  Roads: matrix products against acting on a sequence directly; brute force over
# finite rings against the determinant and against counting formulas.
M, N, P = 16, 8, 5

def mat(f, n=M):
    return [[f(i, j) for j in range(n)] for i in range(n)]

def mul(a, b, m=0):                      # do b first, then a; reduce mod m if m > 0
    n = len(a)
    c = [[sum(a[i][k] * b[k][j] for k in range(n)) for j in range(n)] for i in range(n)]
    return [[v % m for v in row] for row in c] if m else c

def add(a, b, s=1):
    return [[p + s * q for p, q in zip(r, t)] for r, t in zip(a, b)]

def top(a):
    return [row[:N] for row in a[:N]]

def power(a, k):
    out = I
    for _ in range(k):
        out = mul(out, a)
    return out

def act(a, v):                           # the first N entries of a applied to v
    return [sum(a[i][j] * v[j] for j in range(M)) for i in range(N)]

def yn(claim):
    return "yes" if claim else "no"

I = mat(lambda i, j: int(i == j))
L = mat(lambda i, j: int(j == i + 1))    # (Lx)_i = x_(i+1): drop the first entry
S = mat(lambda i, j: int(i == j + 1))    # (Sx)_0 = 0, (Sx)_i = x_(i-1): push right
E00 = mat(lambda i, j: int(i == j == 0)) # keeps x_0 only, written down directly
e = add(I, mul(S, L), -1)                # e = 1 - SL, computed
x = [(n + 1) ** 2 for n in range(M)]
print(f"x = {x[:N]}")
print(f"Lx = {act(L, x)}; Sx = {act(S, x)}")
print(f"L(Sx) = {act(mul(L, S), x)}; S(Lx) = {act(mul(S, L), x)}")
print(f"LS = 1: {yn(top(mul(L, S)) == top(I))}; SL = 1 - e with e keeping x_0 only: "
      f"{yn(top(e) == top(E00))}; Le = 0: {yn(top(mul(L, e)) == top(mat(lambda i, j: 0)))}")
inverses = []
for k in range(4):
    b = add(S, mul(e, power(L, k)))      # Jacobson's b_k = S + e L^k
    inverses.append(b)
    direct = [x[k]] + x[:N - 1]          # (x_k, x_0, x_1, ...), read off the definition
    assert act(b, x) == direct and top(mul(L, b)) == top(I)
    print(f"b_{k} = S + e L^{k}: b_{k} x = {act(b, x)}; L b_{k} = 1: yes")
distinct = len({str(top(b)) for b in inverses})
print(f"distinct right inverses among b_0..b_3: {distinct}")
units_ok = True
for i in range(4):
    for j in range(4):
        eij = mul(mul(power(S, i), e), power(L, j))
        units_ok &= top(eij) == top(mat(lambda r, c: int(r == i and c == j)))
print(f"S^i e L^j is the one-entry matrix E_ij for i, j < 4: {yn(units_ok)}")
# Matrices over the commutative ring Z/4: every one-sided inverse is two-sided.
mats = [[[a, b], [c, d]] for a in range(4) for b in range(4) for c in range(4) for d in range(4)]
one = [[1, 0], [0, 1]]
pairs = [(A, B) for A in mats for B in mats if mul(A, B, 4) == one]
two_sided = all(mul(B, A, 4) == one for A, B in pairs)
odd_det = sum((A[0][0] * A[1][1] - A[0][1] * A[1][0]) % 2 for A in mats)
print(f"M_2(Z/4): {len(mats)} matrices, {len(pairs)} pairs with AB = 1, all with BA = 1: {yn(two_sided)}")
print(f"matrices with odd determinant: {odd_det}; formula 256 x (1/2) x (3/4) = {256 * 3 // 8}")
A, B = [[1, 2], [3, 3]], [[3, 2], [1, 1]]
print(f"A = {A}, det {(A[0][0] * A[1][1] - A[0][1] * A[1][0]) % 4}, B = {B}: "
      f"AB = {mul(A, B, 4)}, BA = {mul(B, A, 4)}")
# The upper triangular ring T_2(F_5): members (a, b, c) mean [[a, b], [0, c]].
def tm(u, v):
    return (u[0] * v[0] % P, (u[0] * v[1] + u[1] * v[2]) % P, u[2] * v[2] % P)
T = [(a, b, c) for a in range(P) for b in range(P) for c in range(P)]
idem = [u for u in T if tm(u, u) == u]
central = [u for u in T if all(tm(u, v) == tm(v, u) for v in T)]
cent_idem = [u for u in idem if u in central]
print(f"T_2(F_{P}): {len(T)} members, {len(idem)} idempotents (formula 2 + 2 x {P} = {2 + 2 * P}), "
      f"central idempotents {cent_idem}")
f = (1, 3, 0)
g = ((1 - f[0]) % P, -f[1] % P, (1 - f[2]) % P)
corners = [len({tm(tm(p, r), q) for r in T}) for p in (f, g) for q in (f, g)]
print(f"Peirce corners for e = [[1, 3], [0, 0]] over F_{P}: sizes {corners}, product "
      f"{corners[0] * corners[1] * corners[2] * corners[3]}")
r, ez = [[2, 5], [0, 7]], [[1, 3], [0, 0]]
fz = add(one, ez, -1)
pieces = [mul(mul(p, r), q) for p in (ez, fz) for q in (ez, fz)]
total = add(add(pieces[0], pieces[1]), add(pieces[2], pieces[3]))
print(f"over Q, e = {ez}, 1 - e = {fz}, r = {r}")
print(f"ere = {pieces[0]}, er(1-e) = {pieces[1]}")
print(f"(1-e)re = {pieces[2]}, (1-e)r(1-e) = {pieces[3]}; the four add to {total}")
# Z/6 splits by its central idempotents 3 and 4.
z6 = [u for u in range(6) if u * u % 6 == u]
crt = sorted(u for s in (0, 1) for t in (0, 1) for u in range(6) if u % 2 == s and u % 3 == t)
image = {(3 * u % 6, 4 * u % 6) for u in range(6)}
hom = all((3 * u * v % 6, 4 * u * v % 6) == (3 * u * 3 * v % 6, 4 * u * 4 * v % 6)
          for u in range(6) for v in range(6))     # products go to products, part by part
print(f"Z/6 idempotents {z6}; by remainders mod 2 and mod 3: {crt}")
print(f"r -> (3r, 4r): {len(image)} distinct pairs in {{0, 3}} x {{0, 2, 4}}, products kept: {yn(hom)}")
# Q[C_2]: a + bg with g^2 = 1, stored as (a, b); e = (1 + g)/2 is handled as 2e = 1 + g.
def gm(u, v):
    return (u[0] * v[0] + u[1] * v[1], u[0] * v[1] + u[1] * v[0])
sq = gm((1, 1), (1, 1))
grid = [(a, b) for a in range(-3, 4) for b in range(-3, 4)]
split = all(((u[0] + u[1]) * (v[0] + v[1]), (u[0] - u[1]) * (v[0] - v[1]))
            == (gm(u, v)[0] + gm(u, v)[1], gm(u, v)[0] - gm(u, v)[1]) for u in grid for v in grid)
print(f"Q[C_2]: (1 + g)^2 = {sq[0]} + {sq[1]}g, twice 1 + g, so e = (1 + g)/2 is idempotent; "
      f"a + bg -> (a + b, a - b) keeps products: {yn(split)}")
# What breaks.
E11, E22 = [[1, 0], [0, 0]], [[0, 0], [0, 1]]   # splitting by E_11 keeps only the corners E_11 r E_11 and E_22 r E_22
naive = [(mul(mul(E11, m), E11)[0][0], mul(mul(E22, m), E22)[1][1]) for m in ([[2, 5], [0, 7]], [[2, 0], [0, 7]])]
print(f"mistake 1: S(Lx) = {act(mul(S, L), x)}, not x: the entry {x[0]} is lost")
print(f"mistake 2: b_0 x and b_1 x start {act(inverses[0], x)[0]} and {act(inverses[1], x)[0]}")
print(f"mistake 3: splitting T by E_11 sends [[2, 5], [0, 7]] and [[2, 0], [0, 7]] to {naive}")
print(f"mistake 4: E_12 squared = {tm((0, 1, 0), (0, 1, 0))}; E_11 E_12 = {tm((1, 0, 0), (0, 1, 0))}, "
      f"E_12 E_11 = {tm((0, 1, 0), (1, 0, 0))}")
assert top(mul(L, S)) == top(I) and top(e) == top(E00) and distinct == 4
assert units_ok and two_sided and len(pairs) == odd_det == 96
assert len(idem) == 2 + 2 * P and cent_idem == [(0, 0, 0), (1, 0, 1)]
assert corners == [5, 5, 1, 5] and total == r and naive[0] == naive[1] == (2, 7)
assert z6 == crt == [0, 1, 3, 4] and len(image) == 6 and hom
assert sq == (2, 2) and split
print("ALL CHECKS PASS")

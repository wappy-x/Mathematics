# The Weyl group and the Bruhat decomposition -- the check behind the card.
# Nothing is imported.  Matrices over F_p (p prime) are tuples of rows.  Road one
# puts every invertible matrix in its cell by row reduction with B on both sides;
# road two builds each double coset B w B as the set of products b1 w b2; road
# three counts flags from |G|/|B| and from the q-count sum over permutations.
def mul(X, Y, p):
    n = len(X)
    return tuple(tuple(sum(X[i][k] * Y[k][j] for k in range(n)) % p for j in range(n)) for i in range(n))

def inv(X, p):                              # Gauss-Jordan mod p; None if singular
    n = len(X); M = [list(X[i]) + [int(i == j) for j in range(n)] for i in range(n)]
    for c in range(n):
        r = next((r for r in range(c, n) if M[r][c]), None)
        if r is None: return None
        M[c], M[r] = M[r], M[c]; f = pow(M[c][c], p - 2, p)
        M[c] = [x * f % p for x in M[c]]
        for i in range(n):
            if i != c and M[i][c]: M[i] = [(a - M[i][c] * b) % p for a, b in zip(M[i], M[c])]
    return tuple(tuple(row[n:]) for row in M)

def mats(n, p):                             # every n x n matrix over F_p
    out = [()]
    for _ in range(n * n): out = [m + (x,) for m in out for x in range(p)]
    return [tuple(m[i * n:(i + 1) * n] for i in range(n)) for m in out]

def perms(n):                               # permutations of 0..n-1 in lexicographic order
    if n == 0: return [()]
    return [(a,) + tuple(b if b < a else b + 1 for b in r) for a in range(n) for r in perms(n - 1)]

def pmat(w):                                # permutation matrix: column j has its 1 in row w[j]
    return tuple(tuple(int(w[j] == i) for j in range(len(w))) for i in range(len(w)))

def yn(c): return "yes" if c else "no"
def name(w): return "".join(str(x + 1) for x in w)  # 1-based: the row of the 1 in each column

def inversions(w): return sum(w[j] > w[k] for j in range(len(w)) for k in range(j + 1, len(w)))

def roots_flipped(w):                       # positive roots e_j - e_k (j < k) that w makes negative
    n = len(w)                              # w sends e_j - e_k to the vector e_w(j) - e_w(k)
    img = [[int(i == w[j]) - int(i == w[k]) for i in range(n)] for j in range(n) for k in range(j + 1, n)]
    return sum(next(x for x in v if x) < 0 for v in img)   # negative: first nonzero coordinate is -1

def bubble(w):                              # adjacent swaps needed to sort w: a second road to length
    w, s = list(w), 0
    for _ in w:
        for i in range(len(w) - 1):
            if w[i] > w[i + 1]: w[i], w[i + 1] = w[i + 1], w[i]; s += 1
    return s

def cell(g, p):                             # road one: row ops from B on the left, column ops on the right
    M, n, w = [list(r) for r in g], len(g), []
    for j in range(n):
        r = max(i for i in range(n) if M[i][j])          # lowest nonzero entry in column j
        for i in range(r):                               # clear above it: add a lower row to a higher one
            f = M[i][j] * pow(M[r][j], p - 2, p) % p
            M[i] = [(a - f * b) % p for a, b in zip(M[i], M[r])]
        for c in range(j + 1, n):                        # clear right of it: add a left column to a right one
            f = M[r][c] * pow(M[r][j], p - 2, p) % p
            for i in range(n): M[i][c] = (M[i][c] - f * M[i][j]) % p
        w.append(r)
    assert sum(x != 0 for row in M for x in row) == n    # what is left is monomial
    return tuple(w), tuple(tuple(r) for r in M)

def study(n, p):
    G = [g for g in mats(n, p) if inv(g, p)]
    B = [g for g in G if all(g[i][j] == 0 for i in range(n) for j in range(i))]
    T = [g for g in B if all(g[i][j] == 0 for i in range(n) for j in range(n) if i != j)]
    NT = [g for g in G if all(all(h[i][j] == 0 for i in range(n) for j in range(n) if i != j)
                              for h in (mul(mul(g, t, p), inv(g, p), p) for t in T))]
    by_rows = {}
    for g in G: by_rows[cell(g, p)[0]] = by_rows.get(cell(g, p)[0], 0) + 1
    by_sets = {w: len({mul(mul(b1, pmat(w), p), b2, p) for b1 in B for b2 in B}) for w in perms(n)}
    return G, B, T, NT, by_rows, by_sets

for n, p in [(2, 3), (3, 2)]:
    G, B, T, NT, by_rows, by_sets = study(n, p)
    print(f"GL_{n}(F_{p}): |G| = {len(G)}, |B| = {len(B)}, |T| = {len(T)}, |N(T)| = {len(NT)}")
    print("  w    length  |BwB| by rows  |BwB| by sets  flags |BwB|/|B|  q^length")
    for w in perms(n):
        l = inversions(w)
        print(f"  {name(w):4} {l:6}  {by_rows[w]:13}  {by_sets[w]:13}  {by_rows[w] // len(B):15}  {p ** l:8}")
        assert by_rows[w] == by_sets[w] == len(B) * p ** l and l == roots_flipped(w) == bubble(w)
    assert sum(by_sets.values()) == len(G)              # the cells cover G, no overlap
    print(f"  cells add up: {' + '.join(str(by_sets[w]) for w in perms(n))} = {len(G)}; flags |G|/|B| = {len(G) // len(B)}")
    if (n, p) == (2, 3):
        print(f"  lower-left entry nonzero: {sum(g[1][0] != 0 for g in G)} matrices; "
              f"row reduction of [[2, 1], [1, 1]] -> {[list(r) for r in cell(((2, 1), (1, 1)), 3)[1]]}")
    if (n, p) == (3, 2): T32, B32, NT32, cells32 = T, B, NT, {g: cell(g, 2)[0] for g in G}

G, B, T, NT, _, _ = study(3, 3)
print(f"Weyl group: GL_3(F_3) |N(T)|/|T| = {len(NT)}/{len(T)} = {len(NT) // len(T)}; every member of N(T) monomial: "
      f"{yn(all(sum(x != 0 for r in g for x in r) == 3 for g in NT))}")
assert len(NT) // len(T) == 6 and all(sum(x != 0 for r in g for x in r) == 3 for g in NT)
T7 = [(a, b, c) for a in range(1, 7) for b in range(1, 7) for c in range(1, 7)]
a = (2, 1, 0)
orbit = []
for w in perms(3):                          # (w.chi)(t) = chi(w^-1 t w): find the exponents that match
    wa = tuple(a[w.index(i)] for i in range(3))
    assert all(pow(t[w[0]], a[0], 7) * pow(t[w[1]], a[1], 7) * pow(t[w[2]], a[2], 7) % 7 ==
               pow(t[0], wa[0], 7) * pow(t[1], wa[1], 7) * pow(t[2], wa[2], 7) % 7 for t in T7)
    orbit.append(wa)
print(f"W on characters of T, chi = t1^2 t2 over F_7: orbit {orbit}")
print("q-count: n  q  sum q^length  product of (1 + ... + q^(i-1))  |GL_n|/|B|")
for n in [2, 3, 4]:
    for q in [2, 3, 7]:
        s = sum(q ** inversions(w) for w in perms(n))
        prod = 1
        for i in range(1, n + 1): prod *= sum(q ** k for k in range(i))
        gl = 1
        for i in range(n): gl *= q ** n - q ** i
        ratio = gl // ((q - 1) ** n * q ** (n * (n - 1) // 2))
        print(f"         {n}  {q}  {s:12}  {prod:31}  {ratio:10}")
        assert s == prod == ratio
print(f"cells of GL_3 by length 0, 1, 2, 3: {[sum(inversions(w) == l for w in perms(3)) for l in range(4)]}")
S = [(1, 0, 2), (0, 2, 1)]                  # the simple swaps s1, s2
inB = lambda g: all(g[i][j] == 0 for i in range(3) for j in range(i))
ok = all(cells32[mul(mul(pmat(s), b, 2), pmat(w), 2)] in (w, tuple(s[x] for x in w))
         for s in S for w in perms(3) for b in B32)
print(f"BN axiom sBw inside BwB or BswB, GL_3(F_2), 2 x 6 pairs x 8 b: {yn(ok)}; "
      f"s1 B s1 = B: {yn(all(inB(mul(mul(pmat(S[0]), b, 2), pmat(S[0]), 2)) for b in B32))}, "
      f"s2 B s2 = B: {yn(all(inB(mul(mul(pmat(S[1]), b, 2), pmat(S[1]), 2)) for b in B32))}")
assert ok and not any(all(inB(mul(mul(pmat(s), b, 2), pmat(s), 2)) for b in B32) for s in S)
print(f"mistake 1, Weyl group read in GL_3(F_2): |N(T)|/|T| = {len(NT32)}/{len(T32)} = {len(NT32) // len(T32)}, not 6")
print(f"mistake 2, every cell taken as |B|^2 = {len(B32) ** 2}: {len(perms(3))} x {len(B32) ** 2} = "
      f"{len(perms(3)) * len(B32) ** 2}, not {len(cells32)}")
wrong = sum(2 ** (1 if w == (2, 1, 0) else inversions(w)) for w in perms(3))
print(f"mistake 3, the swap (1 3) given length 1: flags {wrong}, not 21")
mz = lambda X, Y: tuple(tuple(sum(X[i][k] * Y[k][j] for k in range(2)) for j in range(2)) for i in range(2))
BZ = [((a, x), (0, d)) for a in (1, -1) for d in (1, -1) for x in range(-3, 4)]   # B over Z, corner -3..3
low = sorted({mz(mz(b1, pmat((1, 0))), b2)[1][0] for b1 in BZ for b2 in BZ} | {b[1][0] for b in BZ})
g = ((5, 2), (2, 1))
print(f"mistake 4, over the integers [[5, 2], [2, 1]]: det {g[0][0] * g[1][1] - g[0][1] * g[1][0]}, lower-left {g[1][0]}; "
      f"B and BsB over Z, corners -3..3: lower-left entries {low}")
assert g[1][0] not in low and low == [-1, 0, 1]   # 2 is no product of two units +-1
print("ALL CHECKS PASS")

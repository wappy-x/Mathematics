# Group homology and the Schur multiplier -- the check behind the card.  Nothing is imported.
# Every group is a multiplication table, element 0 the identity.  Roads: (1) the bar complex over Z,
# (2) Hopf's formula by words, (3) extensions by brute force, (4) Fox derivatives mod p and SL(2,5).
def gcd(a, b):
    while b: a, b = b, a % b
    return abs(a)
def span(gens, mul, e):                        # every product of the generators
    els = [e]
    for a in els: els += [b for b in (mul(a, g) for g in gens) if b not in els]
    return els
def table(gens, mul, e):                       # the multiplication table of the span
    els = span(gens, mul, e)
    return [[els.index(mul(g, h)) for h in els] for g in els], [els.index(g) for g in gens]
def inv(T, g): return T[g].index(0)
def power(T, g, k): return value(T, [g], [(0, 1)] * k)
def order(T, g): return next(k for k in range(1, len(T) + 1) if power(T, g, k) == 0)
def orders(T): o = [order(T, g) for g in range(len(T))]; return " ".join(f"{k}:{o.count(k)}" for k in sorted(set(o)))
def derived(T):                                # the subgroup the commutators generate
    n = len(T); gens = sorted({T[T[x][y]][T[inv(T, x)][inv(T, y)]] for x in range(n) for y in range(n)})
    return span(gens, lambda a, g: T[a][g], 0)
def centre(T): return [z for z in range(len(T)) if all(T[z][g] == T[g][z] for g in range(len(T)))]
def invariants(M):                             # Z^rows / column span: rank, torsion
    M, diag = [r[:] for r in M], []
    while M and M[0] and any(any(r) for r in M):
        _, i, j = min((abs(M[i][j]), i, j) for i in range(len(M)) for j in range(len(M[0])) if M[i][j]); p = M[i][j]
        rows = [k for k in range(len(M)) if k != i and M[k][j]]
        cols = [l for l in range(len(M[0])) if l != j and M[i][l]]
        for k in rows:
            q = M[k][j] // p; M[k] = [a - q * b for a, b in zip(M[k], M[i])]
        for l in ([] if rows else cols):
            q = M[i][l] // p
            for row in M: row[l] -= q * row[j]
        if not rows and not cols:
            diag.append(abs(p)); M = [r[:j] + r[j + 1:] for k, r in enumerate(M) if k != i]
    for i, j in [(i, j) for i in range(len(diag)) for j in range(i + 1, len(diag))]:   # Smith form
        g = gcd(diag[i], diag[j]); diag[i], diag[j] = g, diag[i] * diag[j] // g
    return len(diag), sorted(d for d in diag if d > 1)
def name(free, tors): return " + ".join(["Z"] * free + [f"Z/{d}" for d in tors]) or "0"
def bar(T, top):                               # H_1 (and H_2) of Z (x)_G (bar resolution)
    n = len(T); d2 = [[0] * n * n for _ in range(n)]
    for c in range(n * n):
        g, h = divmod(c, n); d2[h][c] += 1; d2[T[g][h]][c] -= 1; d2[g][c] += 1
    r2, t1 = invariants(d2); out = [(n - r2, t1)]
    if top == 2:
        d3 = [[0] * n ** 3 for _ in range(n * n)]
        for c in range(n ** 3):
            g, h, k = c // (n * n), c // n % n, c % n
            d3[h * n + k][c] += 1; d3[T[g][h] * n + k][c] -= 1; d3[g * n + T[h][k]][c] += 1; d3[g * n + h][c] -= 1
        r3, t2 = invariants(d3); out.append((n * n - r2 - r3, t2))
    return out
def rank_mod(rows, p):                         # rank over F_p, by row reduction
    rows, rank = [[x % p for x in r] for r in rows], 0
    for c in range(len(rows[0])):
        s = next((i for i in range(rank, len(rows)) if rows[i][c]), None)
        if s is None: continue
        rows[rank], rows[s] = rows[s], rows[rank]; iv = pow(rows[rank][c], p - 2, p)
        for i in range(rank + 1, len(rows)):
            f = rows[i][c] * iv % p; rows[i] = [(x - f * y) % p for x, y in zip(rows[i], rows[rank])]
        rank += 1
    return rank
def fox_h2(T, gens, rels, p):                  # dim H_2(G; F_p) from a presentation
    n, d, r = len(T), len(gens), len(rels)
    A = [[0] * (r * n) for _ in range(d * n)]   # Fox derivatives, as a matrix over Z
    for j, w in enumerate(rels):
        for g in range(n):
            pre = g
            for s, ex in w:
                if ex == 1: A[s * n + pre][j * n + g] += 1; pre = T[pre][gens[s]]
                else: pre = T[pre][inv(T, gens[s])]; A[s * n + pre][j * n + g] -= 1
    aug = [[int(c // n == j) for c in range(r * n)] for j in range(r)]
    E = [[sum(ex for s, ex in w if s == i) for w in rels] for i in range(d)]
    return r - rank_mod(E, p) - (rank_mod(A + aug, p) - rank_mod(A, p))
def reduce(w):                                 # free reduction of a word
    out = []
    for x in w: out = out[:-1] if out and out[-1] == (x[0], -x[1]) else out + [x]
    return out
def value(T, gens, w):                         # a word multiplied out in G
    v = 0
    for s, ex in w: v = T[v][gens[s] if ex == 1 else inv(T, gens[s])]
    return v
X, Y, XI, YI = (0, 1), (1, 1), (0, -1), (1, -1); C = [X, Y, XI, YI]    # C is [x, y]
pm = lambda p, q: tuple(p[i] for i in q)
qm = lambda a, b: (a[0]*b[0]-a[1]*b[1]-a[2]*b[2]-a[3]*b[3], a[0]*b[1]+a[1]*b[0]+a[2]*b[3]-a[3]*b[2],
                   a[0]*b[2]-a[1]*b[3]+a[2]*b[0]+a[3]*b[1], a[0]*b[3]+a[1]*b[2]-a[2]*b[1]+a[3]*b[0])
sm = lambda u, v: ((u[0]*v[0]+u[1]*v[2]) % 5, (u[0]*v[1]+u[1]*v[3]) % 5, (u[2]*v[0]+u[3]*v[2]) % 5, (u[2]*v[1]+u[3]*v[3]) % 5)
Z4, _ = table([1], lambda a, b: (a + b) % 4, 0)
V4, gv = table([1, 2], lambda a, b: a ^ b, 0)
D4, gd = table([(1, 2, 3, 0), (0, 3, 2, 1)], pm, (0, 1, 2, 3))          # quarter turn, diagonal flip
Q8, gq = table([(0, 1, 0, 0), (0, 0, 1, 0)], qm, (1, 0, 0, 0))          # quaternions i, j
A5, ga = table([(1, 0, 3, 2, 4), (0, 2, 4, 3, 1)], pm, (0, 1, 2, 3, 4))  # a = (01)(23), b = (124)
SL, _ = table([(1, 1, 0, 1), (0, 4, 1, 0)], sm, (1, 0, 0, 1))           # det-1 matrices mod 5
res = {}
for nm, T, top in [("Z/4", Z4, 2), ("Z/2 x Z/2", V4, 2), ("D4", D4, 1)]:
    res[nm] = bar(T, top)
    print(f"bar complex, {nm}: H_1 = {name(*res[nm][0])}" + (f", H_2 = {name(*res[nm][1])}" if top == 2 else "")
          + f"; |G| / |[G,G]| = {len(T)} / {len(derived(T))} = {len(T) // len(derived(T))}")
h1v, h2v = res["Z/2 x Z/2"]
assert res["Z/4"] == [(0, [4]), (0, [])] and h1v == (0, [2, 2]) and h2v == (0, [2]) and res["D4"] == [(0, [2, 2])]
same = reduce([X, X, Y, XI, XI, YI]) == reduce([X] + C + [XI] + C)
print(f"Hopf, upper bound: [x^2, y] = x [x,y] x^-1 [x,y] in the free group: {"yes" if same else "no"}")
for nm, T, gens in [("D4", D4, [gd[1], D4[gd[1]][gd[0]]]), ("Q8", Q8, gq)]:
    im = [value(T, gens, w) for w in ([X, X], [Y, Y], C)]
    cen = all(z in centre(T) for z in im)
    print(f"Hopf, lower bound via {nm}: orders of the images of x^2, y^2, [x,y]: "
          f"{[order(T, z) for z in im]}, all central: {"yes" if cen else "no"}")
    assert same and cen and im[2] != 0                                    # road 2: Hopf's formula
bit = lambda f, g, h: f >> (4 * g + h) & 1
cocycles = [f for f in range(1 << 16) if all(bit(f, h, k) ^ bit(f, g, h ^ k) ^ bit(f, g ^ h, k) ^ bit(f, g, h) == 0
                                             for g in range(4) for h in range(4) for k in range(4))]
cobound = {sum(((c >> g & 1) ^ (c >> h & 1) ^ (c >> (g ^ h) & 1)) << (4 * g + h) for g in range(4) for h in range(4)) for c in range(16)}
reps, seen, kinds = [], set(), {}
for f in cocycles:
    if f in seen: continue
    reps.append(f); seen |= {f ^ b for b in cobound}
    E, _ = table([(a, g) for a in (0, 1) for g in range(4)],
                 lambda u, v: ((u[0] + v[0] + bit(f, u[1], v[1])) % 2, u[1] ^ v[1]), (bit(f, 0, 0), 0))
    ab, o4 = len(centre(E)) == 8, [order(E, u) for u in range(8)].count(4)
    k = {(True, 0): "Z/2 x Z/2 x Z/2", (True, 4): "Z/4 x Z/2", (False, 2): "D4", (False, 6): "Q8"}[(ab, o4)]; kinds[k] = kinds.get(k, 0) + 1
hom, ext = gcd(h2v[1][0], 2), gcd(h1v[1][0], 2) * gcd(h1v[1][1], 2)
print(f"Z/2 x Z/2 by Z/2: {len(cocycles)} cocycles / {len(cobound)} coboundaries = {len(reps)} classes; "
      f"Hom(H_2, Z/2) x Ext(H_1, Z/2) = {hom} x {ext} = {hom * ext}")
print("  classes by group: " + ", ".join(f"{k} {v}" for k, v in sorted(kinds.items())))
assert len(reps) == hom * ext == 8 and kinds["D4"] + kinds["Q8"] == 4    # road 3: universal coefficients
dims = [fox_h2(A5, ga, [[X, X], [Y, Y, Y], [X, Y] * 5], p) for p in (2, 3, 5)]
dimv = fox_h2(V4, gv, [[X, X], [Y, Y], C], 2)
print(f"A5 = <a, b | a^2, b^3, (ab)^5>: {len(A5)} elements; dim H_2(A5; F_p) for p = 2, 3, 5: {dims}")
print(f"A5: commutator subgroup {len(derived(A5))} elements, so H_1(A5) = 0; element orders {orders(A5)}")
Z = centre(SL); quot = [next(k for k in range(1, 11) if power(SL, g, k) in Z) for g in range(len(SL))]
quot = " ".join(f"{k}:{quot.count(k) // 2}" for k in sorted(set(quot)))
print(f"SL(2,5): {len(SL)} elements, commutator subgroup {len(derived(SL))}, centre {len(Z)} elements")
print(f"SL(2,5) element orders {orders(SL)}; mod the centre {quot}")
inv_sl, inv_a5 = [order(SL, g) for g in range(120)].count(2), [order(A5, g) for g in range(60)].count(2)
print(f"involutions: SL(2,5) {inv_sl}, A5 {inv_a5}, A5 x Z/2 {2 * inv_a5 + 1}")
assert dims == [1, 0, 0] and dimv == 3 and len(derived(A5)) == 60 and len(derived(SL)) == 120 and len(Z) == 2
assert quot == orders(A5) and inv_sl == 1                                # road 4: SL(2,5) realises Z/2
print(f"mistake 1, H_2 with F_2 coefficients read as H_2: dimension {dimv}, truth Z/2 (dimension 1)")
print(f"mistake 2, central extensions of Z/2 x Z/2 counted by H_2 alone: {hom}, truth {len(reps)}")
print(f"mistake 3, A5 x Z/2 taken for the extension: {2 * inv_a5 + 1} involutions, SL(2,5) has {inv_sl}")
print("ALL CHECKS PASS")

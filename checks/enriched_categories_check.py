# Enriched categories -- the check behind the card.  Nothing is imported.
# Three towns: roads A-B 5 km, B-C 3 km, A-C 10 km.  Enriched over distances
# with + as the tensor, composition is the triangle inequality, and the free
# enriched category on the roads is the shortest-route table.  Road one squares
# the road table in the min-plus sense, road two lists every route, road three
# runs Bellman-Ford; a search over every integer table then checks "free".
INF = 10 ** 9
T = "ABC"
W = [[0, 5, 10], [5, 0, 3], [10, 3, 0]]       # road lengths; 0 = stay put
n = len(W)

def compose(X, Y, join, tensor):     # (X then Y)(a, c) = join over b of X(a, b) tensor Y(b, c)
    out = []
    for a in range(len(X)):
        row = []
        for c in range(len(Y[0])):
            acc = tensor(X[a][0], Y[0][c])
            for b in range(1, len(Y)):
                acc = join(acc, tensor(X[a][b], Y[b][c]))
            row.append(acc)
        out.append(row)
    return out

def mp(X, Y): return compose(X, Y, min, lambda x, y: INF if INF in (x, y) else x + y)
def show(M): return "; ".join(f"{T[i]} {M[i]}" for i in range(len(M)))

print("roads: A-B 5 km, B-C 3 km, A-C 10 km")
print(f"W, the road table: {show(W)}")
D = mp(W, W)
print(f"road 1, min-plus square W.W: {show(D)}")
print(f"(A, C) entry: min({W[0][0]} + {W[0][2]}, {W[0][1]} + {W[1][2]}, {W[0][2]} + {W[2][2]}) = {D[0][2]}")
cube = mp(D, W)
print(f"min-plus cube equals the square: {'yes' if cube == D else 'no'}")

def routes(a, c, seen):              # every route from a to c that repeats no town
    if a == c: return [[c]]
    return [[a] + r for b in range(n) if b not in seen and W[a][b] < INF and b != a
            for r in routes(b, c, seen + [b])]
rs = routes(0, 2, [0])
lens = [sum(W[r[i]][r[i + 1]] for i in range(len(r) - 1)) for r in rs]
print("road 2, every route A to C: " + ", ".join(f"{'-'.join(T[t] for t in r)} {l}" for r, l in zip(rs, lens))
      + f"; shortest {min(lens)}")
bf = [0] + [INF] * (n - 1)
for _ in range(n - 1):               # Bellman-Ford: relax every road, n - 1 rounds
    for u in range(n):
        for v in range(n):
            if u != v and bf[u] + W[u][v] < bf[v]: bf[v] = bf[u] + W[u][v]
print(f"road 3, Bellman-Ford from A, {n - 1} rounds: {bf}")

def bad(M): return [(a, b, c) for a in range(n) for b in range(n) for c in range(n) if M[a][c] > M[a][b] + M[b][c]]
print(f"triangle failures: in W.W {len(bad(D))} of {n ** 3}; in W {len(bad(W))}: "
      + ", ".join(f"{T[a]}{T[b]}{T[c]} {W[a][c]} > {W[a][b]} + {W[b][c]}" for a, b, c in bad(W)))
print(f"identities: d(a, a) = 0 for every town: {'yes' if all(D[i][i] == 0 for i in range(n)) else 'no'}")
off = [(a, b) for a in range(n) for b in range(n) if a != b]
tables, below, found = 0, True, False
def search(k, M):                    # every integer table with 0 <= d <= w, d(a, a) = 0
    global tables, below, found
    if k == len(off):
        if not bad(M):
            tables += 1
            below = below and all(M[a][b] <= D[a][b] for a, b in off)
            found = found or M == D
        return
    a, b = off[k]
    for v in range(W[a][b] + 1):
        M[a][b] = v
        search(k + 1, M)
search(0, [[0] * n for _ in range(n)])
print(f"free: integer tables with d <= w, zero diagonal and the triangle inequality: {tables}; "
      f"all below W.W: {'yes' if below else 'no'}; W.W among them: {'yes' if found else 'no'}")
yon = sum(D[b][a] == max(max(D[b][x] - D[a][x], 0) for x in range(n)) for a in range(n) for b in range(n))
print(f"Yoneda: d(b, a) = max over x of (d(b, x) - d(a, x), cut at 0) on {yon} of {n * n} pairs")
fun = sum(max(D[0][c] - D[0][b], 0) <= D[b][c] for b in range(n) for c in range(n))
print(f"V-functor d(A, -): d(A, c) - d(A, b), cut at 0, <= d(b, c) on {fun} of {n * n} pairs")

dv = [1, 2, 3, 4, 6, 12]
hasse = [(1, 2), (1, 3), (2, 4), (2, 6), (3, 6), (4, 12), (6, 12)]
H = [[x == y or (x, y) in hasse for y in dv] for x in dv]
counts, P = [], H
for _ in range(3):
    counts.append(sum(map(sum, P)))
    P = compose(P, P, lambda x, y: x or y, lambda x, y: x and y)
div = [[y % x == 0 for y in dv] for x in dv]
trans = sum(div[a][b] and div[b][c] and not div[a][c] for a in range(6) for b in range(6) for c in range(6))
print(f"truth values: Hasse edges {len(hasse)}; true entries at powers 1, 2, 4: {counts}; "
      f"power 4 equals 'divides': {'yes' if P == div else 'no'}; transitivity failures {trans} of 216")

F2 = [[[a, b], [c, d]] for a in (0, 1) for b in (0, 1) for c in (0, 1) for d in (0, 1)]
def mm(X, Y): return compose(X, Y, lambda x, y: (x + y) % 2, lambda x, y: x * y)
def add(X, Y): return [[(X[i][j] + Y[i][j]) % 2 for j in (0, 1)] for i in (0, 1)]
bil = sum(mm(add(f, g), h) != add(mm(f, h), mm(g, h)) or mm(h, add(f, g)) != add(mm(h, f), mm(h, g))
          for f in F2 for g in F2 for h in F2)
print(f"Ab-enriched: 2 x 2 matrices over F2: {len(F2)}; composition bilinear, failures {bil} of {len(F2) ** 3}")

print(f"mistake 1, stop at W: d(A, C) = {W[0][2]}, not {D[0][2]}")
ordinary = compose(W, W, lambda x, y: x + y, lambda x, y: x * y)
print(f"mistake 2, ordinary matrix product: (A, C) entry {ordinary[0][2]}")
N = [[INF if i == j else W[i][j] for j in range(n)] for i in range(n)]
N2 = mp(N, N)
print(f"mistake 3, no stay-put arrows: W.W gives (A, B) = {N2[0][1]}, (A, A) = {N2[0][0]}")
G = [[0, 5, 10], [5, 0, -3], [10, -3, 0]]
pw, neg = G, []
for _ in range(4):
    pw = mp(pw, G)
    neg.append(pw[0][2])
print(f"mistake 4, B-C road of -3: (A, C) at powers 2, 3, 4, 5: {neg}")
mx, grow = W, []
for _ in range(4):
    mx = compose(mx, W, max, lambda x, y: x + y)
    grow.append(mx[0][2])
print(f"mistake 5, max in place of min: (A, C) at powers 2, 3, 4, 5: {grow}")
fs = [(0, 0), (0, 1), (1, 0), (1, 1)]          # every function {0, 1} -> {0, 1}, as its table
def fc(f, g): return (g[f[0]], g[f[1]])        # f, then g
def fx(f, g): return ((f[0] + g[0]) % 2, (f[1] + g[1]) % 2)
fail = sum(fc(fx(f, g), h) != fx(fc(f, h), fc(g, h)) for f in fs for g in fs for h in fs)
print(f"mistake 6, functions on {{0, 1}} added pointwise mod 2: bilinearity failures {fail} of {len(fs) ** 3}")

assert D[0][2] == 8 and D == [[0, 5, 8], [5, 0, 3], [8, 3, 0]]     # by hand
assert min(lens) == D[0][2] == bf[2] and bf == D[0] and cube == D
assert bad(D) == [] and len(bad(W)) == 2 and below and found
assert yon == n * n and fun == n * n and P == div and trans == 0 and bil == 0
assert N2[0][1] == 13 and ordinary[0][2] == 15 and neg[-1] < neg[0] and grow[-1] > grow[0] and fail > 0
print("ALL CHECKS PASS")

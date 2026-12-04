# Coxeter groups -- the check behind the card.  Standard library only.  M[i][j] is the m
# with (s_i s_j)^m = 1, and 0 stands for infinity.  The Tits representation turns M into
# reflection matrices; lengths, walls, orders and finiteness are each reached two ways.
import math, itertools
N = 4                                   # S_N, the Coxeter group A_(N-1)
W0 = (3, 1, 4, 2)                       # the permutation 3142, one-line form
TRIANGLES = [(2, 3, 3), (2, 3, 4), (2, 3, 5), (3, 3, 3), (2, 4, 4), (2, 3, 6), (2, 3, 7), (2, 3, 0), (0, 3, 3)]
CAP = 3000                              # a closure still growing here is called infinite
def bmat(M):                            # the cosine matrix: 1 on the diagonal, -cos(pi/m) off it
    return [[1.0 if i == j else (-1.0 if M[i][j] == 0 else -math.cos(math.pi / M[i][j]))
             for j in range(len(M))] for i in range(len(M))]
def det(A):                             # Gaussian elimination with row swaps
    A, d = [r[:] for r in A], 1.0
    for k in range(len(A)):
        p = max(range(k, len(A)), key=lambda r: abs(A[r][k]))
        if abs(A[p][k]) < 1e-12: return 0.0
        if p != k: A[k], A[p], d = A[p], A[k], -d
        d *= A[k][k]
        for r in range(k + 1, len(A)):
            f = A[r][k] / A[k][k]
            for c in range(k, len(A)): A[r][c] -= f * A[k][c]
    return d
def posdef(B): return all(det([r[:k] for r in B[:k]]) > 1e-9 for k in range(1, len(B) + 1))
def mul(A, C): return [[sum(A[i][k] * C[k][j] for k in range(len(C))) for j in range(len(C[0]))] for i in range(len(A))]
def key(A): return tuple(round(x * 1e6) for r in A for x in r)
def eye(n): return [[float(i == j) for j in range(n)] for i in range(n)]
def f6(x): return f"{x + 0.0:.6f}"
def yn(c): return "yes" if c else "no"
def gens(M):                            # sigma_i(v) = v - 2 B(e_i, v) e_i, as a matrix
    B, out = bmat(M), []
    for i in range(len(M)):
        g = eye(len(M)); g[i] = [g[i][j] - 2 * B[i][j] for j in range(len(M))]; out.append(g)
    return out
def power(g, k): return g if k == 1 else mul(power(g, k - 1), g)
def order(g): return next(k for k in range(1, 99) if key(power(g, k)) == key(eye(len(g))))
def closure(M, cap=CAP):                # breadth first: key -> (matrix, inverse, length)
    S, I = gens(M), eye(len(M))
    seen, level = {key(I): (I, I, 0)}, [I]
    while level and len(seen) < cap:
        nxt, level = [(mul(g, s), mul(s, seen[key(g)][1]), seen[key(g)][2] + 1) for g in level for s in S], []
        for h, hi, l in nxt:
            if key(h) not in seen: seen[key(h)] = (h, hi, l); level.append(h)
    return seen, not level              # the elements, and whether the closure finished
def walls(els):                         # positive roots, and for each w the mirrors between C and wC:
    n = len(els[0][0])                  # a mirror separates them when w^-1 sends its root negative
    roots = {tuple(round(x * 1e6) for x in r): r for g, _ in els for r in zip(*g)}
    pos = [r for r in roots.values() if min(r) > -1e-9]
    return pos, [sum(1 for a in pos if sum(gi[i][j] * a[j] for i in range(n) for j in range(n)) < 0) for _, gi in els]

# Part 1: S_4 as the Coxeter group A_3, three roads to every length.
A = [[1 if i == j else (3 if abs(i - j) == 1 else 2) for j in range(N - 1)] for i in range(N - 1)]
S, start = gens(A), tuple(range(1, N + 1))
perm, queue = {start: (eye(N - 1), eye(N - 1), [])}, [start]
for p in queue:                         # s_i on the right swaps places i and i + 1
    for i in range(N - 1):
        q = list(p); q[i], q[i + 1] = q[i + 1], q[i]; q = tuple(q)
        if q not in perm:
            g, gi, wd = perm[p]; perm[q] = (mul(g, S[i]), mul(S[i], gi), wd + [i + 1]); queue.append(q)
inv = {p: [(p[i], p[j]) for i in range(N) for j in range(i + 1, N) if p[i] > p[j]] for p in perm}
pos, wl = walls([(g, gi) for g, gi, _ in perm.values()])
wall = dict(zip(perm, wl))
top, longest = N * (N - 1) // 2, tuple(range(N, 0, -1))
by_len, by_inv = ([sum(1 for p in perm if f(p) == L) for L in range(top + 1)] for f in (lambda p: len(perm[p][2]), lambda p: len(inv[p])))
poly = [1]                              # (1 + t)(1 + t + t^2)...: multiply the coefficient lists
for k in range(2, N + 1): poly = [sum(poly[max(0, d - k + 1):d + 1]) for d in range(len(poly) + k - 1)]
cyc = len({min(itertools.accumulate(range(N), lambda j, _: longest[j - 1], initial=i)) for i in range(1, N + 1)})
w = "".join(map(str, W0))
print(f"diagram A{N - 1}: m = 3 for neighbours, m = 2 otherwise; 2B = {[[round(2 * x) for x in r] for r in bmat(A)]}")
print("order of s_i s_j in the matrices:", ", ".join(f"s{i + 1}s{j + 1} {order(mul(S[i], S[j]))}" for i, j in itertools.combinations(range(N - 1), 2)))
print(f"S{N}: {len(perm)} permutations, {len({key(g) for g, _, _ in perm.values()})} distinct matrices, {len(pos)} mirrors")
print(f"{w}: inversions {inv[W0]}: {len(inv[W0])}")
print(f"{w}: shortest word {' '.join('s' + str(i) for i in perm[W0][2])}, length {len(perm[W0][2])}; walls crossed {wall[W0]}")
same = all(len(perm[p][2]) == len(inv[p]) == wall[p] for p in perm)
print(f"length = inversions = walls for all {len(perm)}: {yn(same)}")
print("elements by length, breadth first:", by_len)
print("elements by inversions:           ", by_inv)
print("coefficients of the product:      ", poly)
print(f"longest {''.join(map(str, longest))}: length {len(perm[longest][2])}; swaps of any two places {N - cyc}")

# Part 2: the figure, A2 drawn in the plane: six chambers, three mirrors.
al = [(1.0, 0.0), (-0.5, math.sqrt(3) / 2)]
proots = al + [(0.5, math.sqrt(3) / 2)]
x0 = (0.5, math.sqrt(3) / 2)            # centre of the chamber C, on the unit circle
pts = [(x0, "e")]
for x, wd in pts:                       # reflect each centre in both simple mirrors
    for i, a in enumerate(al):
        d = 2 * (x[0] * a[0] + x[1] * a[1]); y = (x[0] - d * a[0], x[1] - d * a[1])
        if all(abs(y[0] - z[0]) + abs(y[1] - z[1]) > 1e-9 for z, _ in pts): pts.append((y, f"s{i + 1} " + wd.replace("e", "")))
fig = [(wd.strip(), y, 0 if wd == "e" else len(wd.split()),
        sum(1 for a in proots if (y[0] * a[0] + y[1] * a[1]) * (x0[0] * a[0] + x0[1] * a[1]) < 0)) for y, wd in pts]
for wd, y, l, k in fig: print(f"figure, chamber {wd:8} centre ({f6(y[0])}, {f6(y[1])}): length {l}, walls {k}")

# Part 3: two mirrors.  I2(m) is finite with 2m elements; m = inf is not.
dih = [(m, det(bmat([[1, m], [m, 1]])), closure([[1, m], [m, 1]])) for m in (3, 4, 5, 6, 8)]
print("I2(m), det B and elements:", "; ".join(f"m = {m}: {f6(d)}, {len(c[0])}" for m, d, c in dih))
At = gens([[1, 0], [0, 1]]); r5 = [[round(x) for x in r] for r in power(mul(At[0], At[1]), 5)]
inf_el, inf_done = closure([[1, 0], [0, 1]])
print(f"A~1 (m = inf): det B {f6(det(bmat([[1, 0], [0, 1]])))}; (s1 s2)^5 = {r5}; "
      f"length <= 10: {sum(1 for v in inf_el.values() if v[2] <= 10)} elements, finished: {yn(inf_done)}")

# Part 4: three mirrors.  Finite exactly when the triangle's angles sum past pi.
def tri(p, q, r): return [[1, q, p], [q, 1, r], [p, r, 1]]
def show(m): return "inf" if m == 0 else str(m)
rows = []
for p, q, r in TRIANGLES:
    B, ex = bmat(tri(p, q, r)), round(sum(0 if m == 0 else 1 / m for m in (p, q, r)) - 1, 12)
    els3, done = closure(tri(p, q, r))
    head, ok = f"({show(p)}, {show(q)}, {show(r)}): det B {f6(det(B))}, 1/p + 1/q + 1/r - 1 = {f6(ex)}, ", True
    if done:
        pos3, wl3 = walls([(g, gi) for g, gi, _ in els3.values()])
        ok = [v[2] for v in els3.values()] == wl3 and max(wl3) == len(pos3)
        print(head + f"finite: {len(els3)} elements, 4 / excess {f6(4 / ex)}, longest {max(wl3)} = {len(pos3)} mirrors, length = walls: {yn(ok)}")
    else: print(head + ("flat" if abs(ex) < 1e-12 else f"hyperbolic, area {f6(-math.pi * ex)}") + f", still growing at {CAP}")
    rows.append((posdef(B), ex > 1e-12, done, len(els3), ex, ok))

# Part 5: every connected positive-definite diagram of rank 3 and 4, labels 2 to 7.
DEG = {"A3": (2, 3, 4), "B3": (2, 4, 6), "H3": (2, 6, 10), "A4": (2, 3, 4, 5), "D4": (2, 4, 4, 6), "B4": (2, 4, 6, 8), "F4": (2, 6, 8, 12), "H4": (2, 12, 20, 30)}
found = {}
for n in (3, 4):
    pairs, kinds = list(itertools.combinations(range(n), 2)), {}
    for labs in itertools.product(range(2, 8), repeat=len(pairs)):
        M = [[1] * n for _ in range(n)]
        for (i, j), m in zip(pairs, labs): M[i][j] = M[j][i] = m
        comp = {0}
        for _ in range(n): comp |= {j for i in comp for j in range(n) if M[i][j] > 2}
        if len(comp) == n and posdef(bmat(M)):  # a renumbered diagram has the same shape key
            kinds[tuple(sorted(tuple(sorted(m for m in M[i] if m > 2)) for i in range(n)))] = M
    found[n] = sorted(len(closure(M, 20000)[0]) for M in kinds.values())
    print(f"rank {n}: {len(kinds)} diagrams; orders by closure {found[n]}; product of degrees",
          ", ".join(f"{k} {o}" for o, k in sorted((math.prod(d), k) for k, d in DEG.items() if len(d) == n)))

assert by_len == by_inv == poly and len(perm) == math.factorial(N)      # three counts of S_N
assert same and len(pos) == top == len(perm[longest][2])                 # length = walls
assert all(len(c[0]) == 2 * m and c[1] for m, _, c in dih) and not inf_done
assert r5 == [[11, -10], [10, -9]]                                       # closed form [[2c+1, -2c], [2c, 1-2c]]
assert all(pd == sph == dn for pd, sph, dn, _, _, _ in rows)             # positive definite <=> finite
assert all(n3 == round(4 / ex) and ok for _, _, dn, n3, ex, ok in rows if dn)
assert all(f == sorted(math.prod(d) for d in DEG.values() if len(d) == n) for n, f in found.items())
assert all(k == l for _, _, l, k in fig) and sorted(l for _, _, l, _ in fig) == [0, 1, 1, 2, 2, 3]
print("ALL CHECKS PASS")

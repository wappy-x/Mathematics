# Gromov-Hausdorff distance -- the check behind the card.  Standard library only.
# A finite metric space is a table of distances.  Road one searches every
# correspondence (every pairing in which each point has a partner); road two
# builds an actual common space and measures the Hausdorff distance in it.
import itertools, math

PI = math.pi

def simplex(n):                          # n points, every two at distance 1
    return [[0.0 if i == j else 1.0 for j in range(n)] for i in range(n)]

def roots(n):                            # n-th roots of unity, arc distance
    return [[min(abs(i - j), n - abs(i - j)) * 2 * PI / n for j in range(n)] for i in range(n)]

def diam(A):
    return max(max(row) for row in A)

def dis(A, B, R):                        # distortion: worst mismatch of distances
    return max(abs(A[x][u] - B[y][v]) for (x, y) in R for (u, v) in R)

def gh_brute(A, B):                      # every correspondence holds graph(f) + graph(h)
    a, b, best = len(A), len(B), float("inf")
    for f in itertools.product(range(b), repeat=a):
        for h in itertools.product(range(a), repeat=b):
            R = set((i, f[i]) for i in range(a)) | set((h[j], j) for j in range(b))
            best = min(best, dis(A, B, R))
    return best / 2

def gh_all_relations(A, B):              # 2^(ab) subsets, keep the correspondences
    a, b, best, count = len(A), len(B), float("inf"), 0
    pairs = [(i, j) for i in range(a) for j in range(b)]
    for mask in range(1, 2 ** len(pairs)):
        R = [p for k, p in enumerate(pairs) if mask >> k & 1]
        if {x for x, _ in R} == set(range(a)) and {y for _, y in R} == set(range(b)):
            count += 1
            best = min(best, dis(A, B, R))
    return best / 2, count

def glue(A, B, R, r):                    # one metric on A and B together, from R
    a, b = len(A), len(B)
    Z = [[0.0] * (a + b) for _ in range(a + b)]
    for i in range(a + b):
        for j in range(a + b):
            if i < a and j < a: Z[i][j] = A[i][j]
            elif i >= a and j >= a: Z[i][j] = B[i - a][j - a]
            else:
                x, y = (i, j - a) if i < a else (j, i - a)
                Z[i][j] = min(A[x][u] + r + B[v][y] for (u, v) in R)
    return Z

def circle_bounds(n, m):                 # circle sampled at 2*n*m points, midpoints included
    G = 2 * n * m
    pts = [2 * PI * k / G for k in range(G)]
    arcd = lambda s, t: min(abs(s - t), 2 * PI - abs(s - t))
    root = [2 * PI * k / n for k in range(n)]
    haus = max(min(arcd(p, q) for q in root) for p in pts)
    R = []                               # each sample paired with its nearest root(s)
    for p in pts:
        near = min(arcd(p, q) for q in root)
        R += [(p, q) for q in root if arcd(p, q) <= near + 1e-12]
    distort = max(abs(arcd(p, s) - arcd(q, t)) for (p, q) in R for (s, t) in R)
    return haus, distort / 2

def net_formula(n, eps):                 # fewest closed eps-balls covering C_n
    k = min(int(eps * n / (2 * PI) + 1e-12), (n - 1) // 2)
    return -(-n // (2 * k + 1))

def net_greedy(n, eps):                  # walk round from every start, best count
    D, best = roots(n), n
    for s in range(n):
        covered, used, i = [False] * n, 0, s
        while not all(covered):
            j = i                        # farthest point ahead that still covers i
            while D[i][(j + 1) % n] <= eps + 1e-12 and (j + 1) % n != i: j = (j + 1) % n
            used += 1
            for t in range(n):
                if D[j][t] <= eps + 1e-12: covered[t] = True
            i = next((t for t in range(s, s + n) if not covered[t % n]), s) % n
        best = min(best, used)
    return best

P1, T2, T3, T4, C3, C6, C12 = simplex(1), simplex(2), simplex(3), simplex(4), roots(3), roots(6), roots(12)
print("one point vs triangle: brute %.6f, diam/2 %.6f" % (gh_brute(P1, T3), diam(T3) / 2))
print("one point vs C_12: brute %.6f, diam/2 %.6f" % (gh_brute(P1, C12), diam(C12) / 2))
g23, g23all, ncorr = gh_brute(T2, T3), *gh_all_relations(T2, T3)
print("two points vs triangle: by maps %.6f, all %d correspondences %.6f" % (g23, ncorr, g23all))
Rbest = [(0, 0), (0, 1), (1, 2)]
Z = glue(T2, T3, Rbest, 0.5)
yn = lambda c: "yes" if c else "no"
tri = all(Z[i][k] <= Z[i][j] + Z[j][k] + 1e-12 for i in range(5) for j in range(5) for k in range(5))
hz = max(max(min(Z[i][j] for j in range(2, 5)) for i in range(2)), max(min(Z[i][j] for j in range(2)) for i in range(2, 5)))
cross = [Z[i][j] for i in range(2) for j in range(2, 5)]
print("glued space: triangle rule %s, Hausdorff %.6f, cross distances %.6f to %.6f" % (yn(tri), hz, min(cross), max(cross)))
print("n, Hausdorff in circle, half distortion, pi/n, diameter floor, gap floor")
rows = []
for n in (3, 4, 6, 12, 24):
    h, hd = circle_bounds(n, 4)
    low, gap = (PI - diam(roots(n))) / 2, min(roots(n)[0][1:]) / 2   # gap: rim is connected
    rows.append((n, h, hd, gap))
    print("%d, %.6f, %.6f, %.6f, %.6f, %.6f" % (n, h, hd, PI / n, low, gap))
print("C_12 to circle exactly %.6f rad = %.1f degrees; neighbouring marks %.6f apart" % (PI / 12, 180 / 12, C12[0][1]))
g36 = gh_brute(C3, C6)
print("C_3 vs C_6: brute %.6f, Hausdorff of C_3 inside C_6 %.6f, diameter bound %.6f" % (g36, PI / 3, (diam(C6) - diam(C3)) / 2))
nets = [net_formula(n, 0.5) for n in range(1, 1001)]
same = all(net_formula(n, 0.5) == net_greedy(n, 0.5) for n in range(1, 61))
print("eps 0.5 nets for C_n, n = 3, 6, 12, 13, 100: %s; max over n <= 1000: %d at n = %d; formula = greedy: %s"
      % ([nets[n - 1] for n in (3, 6, 12, 13, 100)], max(nets), nets.index(max(nets)) + 1, yn(same)))
print("circle: net %d balls; packing cap 2*pi/eps = %.4f" % (math.ceil(PI / 0.5), 2 * PI / 0.5))
print("surfaces K >= 0, diam <= pi: cap (2 pi/eps)^2 = %.4f; unit sphere, k = 1: 2/(1 - cos(eps/2)) = %.4f"
      % ((2 * PI / 0.5) ** 2, 2 / (1 - math.cos(0.25))))
g34 = gh_brute(T3, T4)
print("simplices: diameter 1, eps 0.5 nets need n balls; gh(T3, T4) = %.6f, gh(T2, T3) = %.6f" % (g34, g23))
fmap = dis(T2, T3, [(0, 0), (1, 1)])
print("mistakes: forget the half %.6f; one-way map only %.6f; C_3 inside C_6 %.6f" % (2 * g23, fmap / 2, PI / 3))
xy = lambda t: "(%.2f, %.2f)" % (210 + 150 * math.sin(t), 210 - 150 * math.cos(t))
print("figure, centre (210, 210), radius 150, roots 0 1 3 at %s %s %s, farthest point %s"
      % (xy(0), xy(PI / 6), xy(PI / 2), xy(PI / 12)))
assert abs(gh_brute(P1, T3) - diam(T3) / 2) < 1e-12 and abs(gh_brute(P1, C12) - PI / 2) < 1e-12
assert abs(g23 - 0.5) < 1e-12 and abs(g23all - g23) < 1e-12 and tri and abs(hz - 0.5) < 1e-12
assert all(abs(h - PI / n) < 1e-9 and abs(hd - PI / n) < 1e-9 and abs(gap - h) < 1e-9 for (n, h, hd, gap) in rows)
assert abs(g36 - (diam(C6) - diam(C3)) / 2) < 1e-12 and g36 < PI / 3 - 0.1
assert same and max(nets) == int(2 * PI / 0.5) and abs(g34 - 0.5) < 1e-12
print("ALL CHECKS PASS")

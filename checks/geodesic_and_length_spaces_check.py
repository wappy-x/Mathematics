# Length and geodesic spaces: measure paths from a distance, and see when a shortest path exists.
import math

def d1(p, q):  # taxicab distance: blocks east plus blocks north
    return abs(p[0] - q[0]) + abs(p[1] - q[1])

def d2(p, q):  # straight-line distance
    return math.sqrt((p[0] - q[0]) ** 2 + (p[1] - q[1]) ** 2)

def chain(pts, d):  # one partition sum: add the distances between consecutive points
    return sum(d(pts[i], pts[i + 1]) for i in range(len(pts) - 1))

def binom(n, k):  # n choose k from factorials written out
    f = [1]
    for i in range(1, n + 1):
        f.append(f[-1] * i)
    return f[n] // (f[k] * f[n - k])

def pascal(m, n):  # routes on an m by n grid, each corner the sum of its west and south neighbours
    row = [1] * (m + 1)
    for _ in range(n):
        for i in range(1, m + 1):
            row[i] += row[i - 1]
    return row[m]

def dijkstra(nn, adj, s):  # shortest distances from node s in a graph with weighted edges
    dist, done = [math.inf] * nn, [False] * nn
    dist[s] = 0.0
    for _ in range(nn):
        u = min((i for i in range(nn) if not done[i]), key=lambda i: dist[i])
        done[u] = True
        for v, w in adj[u]:
            dist[v] = min(dist[v], dist[u] + w)
    return dist

A, B, R13 = (0.0, 0.0), (3.0, 2.0), math.sqrt(13.0)
print(f"taxicab plane, (0, 0) to (3, 2): d1 = {d1(A, B):.6f} blocks, straight line {d2(A, B):.6f}")
routes = []
for code in range(32):  # every string of 5 steps; bit 1 = one block east, bit 0 = one block north
    steps = [(code >> i) & 1 for i in range(5)]
    if sum(steps) == 3:
        pts = [(0.0, 0.0)]
        for s in steps:
            x, y = pts[-1]
            pts.append((x + 1, y) if s else (x, y + 1))
        routes.append(pts)
lens = [chain(r, d1) for r in routes]
print(f"grid routes: listed {len(routes)}, C(5,2) {binom(5, 2)}, Pascal table {pascal(3, 2)}; d1 lengths min {min(lens):.6f} max {max(lens):.6f}")
assert len(routes) == binom(5, 2) == pascal(3, 2) == 10
assert max(abs(L - d1(A, B)) for L in lens) < 1e-12
for g in (1, 2, 3):  # grid of spacing 1/g block: more and more shortest routes
    print(f"  spacing 1/{g} block: Pascal table {pascal(3 * g, 2 * g)}, C({5 * g},{2 * g}) {binom(5 * g, 2 * g)}")
    assert pascal(3 * g, 2 * g) == binom(5 * g, 2 * g)
for x in (0.5, 1.5, 2.5):
    m = (x, 2.5 - x)
    print(f"  midpoint ({m[0]:.1f}, {m[1]:.1f}): d1 to start {d1(A, m):.6f}, to end {d1(m, B):.6f}")
    assert abs(d1(A, m) - 2.5) < 1e-12
    assert abs(d1(m, B) - 2.5) < 1e-12
for n in (1, 10, 100):  # the straight diagonal, measured with each metric
    pts = [(3.0 * i / n, 2.0 * i / n) for i in range(n + 1)]
    print(f"  diagonal in {n:3d} equal pieces: d1 length {chain(pts, d1):.6f}, straight-line length {chain(pts, d2):.6f}")
    assert abs(chain(pts, d1) - 5.0) < 1e-9
    assert abs(chain(pts, d2) - R13) < 1e-9
print("staircases of k steps, straight-line metric: length, largest gap to the diagonal (measured, 6/(k sqrt 13))")
for k in (1, 10, 100):
    pts = [(0.0, 0.0)]
    for i in range(k):
        pts += [(3.0 * (i + 1) / k, 2.0 * i / k), (3.0 * (i + 1) / k, 2.0 * (i + 1) / k)]
    gap = max(abs(2 * x - 3 * y) / R13 for x, y in pts)
    print(f"  k {k:3d}: length {chain(pts, d2):.6f}, gap {gap:.6f}, {6 / (k * R13):.6f}")
    assert abs(chain(pts, d2) - 5.0) < 1e-9
    assert abs(gap - 6 / (k * R13)) < 1e-12
print(f"  limit path, the diagonal: length {R13:.6f}, below the staircases' 5.000000")
print("circle with the chord metric, (1, 0) to (-1, 0): chord 2.000000; upper half cut into n pieces")
prev = 0.0
for n in (1, 2, 4, 16, 256):
    pts = [(math.cos(math.pi * i / n), math.sin(math.pi * i / n)) for i in range(n + 1)]
    s, cf = chain(pts, d2), 2 * n * math.sin(math.pi / (2 * n))
    print(f"  n {n:3d}: sum of chords {s:.6f}, 2n sin(pi/2n) {cf:.6f}")
    assert abs(s - cf) < 1e-12
    assert s > prev
    prev = s
print(f"  limit pi = {math.pi:.6f}; gap at n = {n}: {math.pi - prev:.6f}")
assert 0 < math.pi - prev < 1e-4
best = min((max(d2((math.cos(t), math.sin(t)), (1.0, 0.0)), d2((math.cos(t), math.sin(t)), (-1.0, 0.0))), j)
           for j in range(1801) for t in [math.radians(j / 10)])
print(f"  best midpoint on the circle: at {best[1] / 10:.1f} deg, worst distance {best[0]:.6f}; a midpoint needs 1.000000")
assert abs(best[0] - math.sqrt(2.0)) < 1e-12
P, Q = (-1.0, 0.0), (1.0, 0.0)
print(f"plane without the origin, (-1, 0) to (1, 0): d2 = {d2(P, Q):.6f}; detour through (0, h)")
for h in (0.1, 0.01, 0.001):
    L = chain([P, (0.0, h), Q], d2)
    ex = 2 * h * h / (math.sqrt(1 + h * h) + 1)
    print(f"  h {h:.3f}: length {L:.6f}, extra {L - 2:.6f}, 2h^2/(sqrt(1+h^2)+1) {ex:.6f}, largest gap to the segment {h:.3f}")
    assert abs((L - 2) - ex) < 1e-12
    assert L > d2(P, Q)
print("two points p, q joined by edges of lengths 1 + 1/n; x_n is the point 1/2 from p on edge n")
for N in (10, 100, 1000):
    adj = [[] for _ in range(N + 2)]  # node 0 = p, node 1 = q, node n + 1 = x_n
    for n in range(1, N + 1):
        adj[0].append((n + 1, 0.5)); adj[n + 1].append((0, 0.5))
        adj[1].append((n + 1, 0.5 + 1 / n)); adj[n + 1].append((1, 0.5 + 1 / n))
    dist = dijkstra(N + 2, adj, 0)
    print(f"  first {N:4d} edges: d(p, q) by Dijkstra {dist[1]:.6f}, 1 + 1/N {1 + 1 / N:.6f}")
    assert abs(dist[1] - (1 + 1 / N)) < 1e-12
dx = dijkstra(N + 2, adj, 2)
print("  d(x_1, x_m), m = 2..6: " + " ".join(f"{dx[m + 1]:.6f}" for m in range(2, 7)) + "; formula min(1, 2 + 1/m) = 1")
assert max(abs(dx[m + 1] - min(1.0, 2.0 + 1 / m)) for m in range(2, 7)) < 1e-12
print("figure, grid (0,0) at (40, 230), 80 px a block, (3,2) at (280, 70); (-1,0) at (340, 200), hole (460, 200), "
      + "(1,0) at (580, 200); detour tops y " + " ".join(f"{200 - 120 * h:.1f}" for h in (0.5, 0.25, 0.1)))
print("ALL CHECKS PASS")

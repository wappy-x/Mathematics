# Hyperbolic groups and thin triangles -- the check behind the card. Standard library only.
# Slimness of a triangle = the largest distance from a point on one side to the other two sides.
from math import acosh, asinh, sinh, cosh, log, sqrt, pi, cos, sin, exp
MASK, seed = (1 << 64) - 1, [20261130]
def rnd():                                    # SplitMix64, written out so Rust matches
    z = seed[0] = (seed[0] + 0x9E3779B97F4A7C15) & MASK
    z = ((z ^ (z >> 30)) * 0xBF58476D1CE4E5B9) & MASK
    z = ((z ^ (z >> 27)) * 0x94D049BB133111EB) & MASK
    return z ^ (z >> 31)
def unif(): return (rnd() >> 11) / 9007199254740992.0
def inv(w): return w[::-1].swapcase()         # a capital letter is the inverse letter
def red(w):                                   # free reduction: cancel x X and X x
    out = []
    for ch in w:
        if out and out[-1] == ch.swapcase(): out.pop()
        else: out.append(ch)
    return "".join(out)
def randword(n, abc, w=""):                   # a random reduced word of n letters
    while len(w) < n:
        ch = abc[rnd() % len(abc)]; w += "" if w and w[-1] == ch.swapcase() else ch
    return w
def slim(sides, dist):                        # max over side points of the distance to the other two sides
    return max(min(dist(p, q) for j in range(3) if j != i for q in sides[j])
               for i in range(3) for p in sides[i])
# 1. A tree: the Cayley graph of the free group on a, b. Geodesics are unique; triangles are tripods.
def tside(u, v): g = red(inv(u) + v); return [red(u + g[:k]) for k in range(len(g) + 1)]
tdist = lambda x, y: len(red(inv(x) + y))
tree = max(slim([tside(u, v), tside(v, w), tside(w, u)], tdist)
           for u, v, w in [[randword(rnd() % 13, "aAbB") for _ in range(3)] for _ in range(60)])
print(f"tree (free group on a, b): 60 random triangles, largest slimness {tree}")
assert tree == 0
# 2. The grid Z^2: corners (0,0), (n,0), (0,n), third side a staircase. Road 1 by L1 distance, road 2 by BFS.
def grid_sides(n):
    stair = [p for j in range(n) for p in ((n - j, j), (n - j, j + 1))] + [(0, n)]
    return [[(k, 0) for k in range(n + 1)], stair, [(0, k) for k in range(n + 1)]]
l1 = lambda p, q: abs(p[0] - q[0]) + abs(p[1] - q[1])
def bfs_slim(n):                              # graph distance in the grid, box [-n, 2n]^2
    sides, best = grid_sides(n), 0
    for i in range(3):
        D = {p: 0 for j in range(3) if j != i for p in sides[j]}; frontier = list(D)
        while frontier:
            nxt = []
            for (x, y) in frontier:
                for q in ((x + 1, y), (x - 1, y), (x, y + 1), (x, y - 1)):
                    if q not in D and -n <= q[0] <= 2 * n and -n <= q[1] <= 2 * n: D[q] = D[(x, y)] + 1; nxt.append(q)
            frontier = nxt
        best = max(best, max(D[p] for p in sides[i]))
    return best
for n in (2, 4, 8, 16, 32):
    s = slim(grid_sides(n), l1)
    print(f"grid n = {n:2d}: slimness {s:2d} (L1), {bfs_slim(n):2d} (BFS), n/2 = {n // 2}")
    assert s == n // 2 == bfs_slim(n)
qp = [(0, 0)]                                  # a bent path: staircase up to (8, 8), staircase down to (16, 0)
for ch in "ur" * 8 + "rd" * 8: x, y = qp[-1]; qp.append((x + (ch == "r"), y + (ch == "u") - (ch == "d")))
assert all(2 * l1(qp[i], qp[j]) >= j - i for i in range(33) for j in range(i + 1, 33))
print(f"grid bent path (0,0)->(8,8)->(16,0): length {len(qp) - 1}, every stretch <= 2 x distance, strays {max(y for x, y in qp)} from the geodesic")
kn = lambda x, y: abs(x[2] - y[2]) if x[:2] == y[:2] else min(  # every element a generator: one edge joins any two
    dx + 4 * (e != f) + dy for e, dx in ((x[0], x[2]), (x[1], 4 - x[2])) for f, dy in ((y[0], y[2]), (y[1], 4 - y[2])))
every = slim([[(p, q, k) for k in range(5)] for p, q in (((0, 0), (8, 0)), ((8, 0), (0, 8)), ((0, 8), (0, 0)))], kn) / 4
print(f"wrong: grid with every element a generator, sides one edge long, points every quarter edge: slimness {every}")
# 3. The hyperbolic plane. Road 1: closed form for the ideal triangle -1, 1, infinity in the half-plane.
hp = lambda x, y, a, b: acosh(1 + ((x - a) ** 2 + (y - b) ** 2) / (2 * y * b))
def tern(f, lo, hi, n):                       # where a one-dip function is smallest, by ternary search
    for _ in range(n):
        m1, m2 = lo + (hi - lo) / 3, hi - (hi - lo) / 3
        lo, hi = (lo, m2) if f(m1) < f(m2) else (m1, hi)
    return (lo + hi) / 2
def to_line(x, y, a):                         # distance to the vertical geodesic Re z = a, and its foot
    u = tern(lambda u: hp(x, y, a, exp(u)), -30.0, 30.0, 100); return hp(x, y, a, exp(u)), exp(u)
ideal = max(min(to_line(cos(t), sin(t), 1.0)[0], to_line(cos(t), sin(t), -1.0)[0]) for t in [pi * k / 2000 for k in range(1, 2000)])
foot = to_line(0.0, 1.0, 1.0)[1]
print(f"ideal triangle: arcsinh 1 = {asinh(1.0):.6f}, ln(1 + sqrt 2) = {log(1 + sqrt(2)):.6f}, searched {ideal:.6f}")
print(f"figure, half-plane: top point (0, 1), foot on Re z = 1 at (1, {foot:.6f}), arc centre (1, 0); grid n = 8: far point (4, 4)")
assert abs(ideal - log(1 + sqrt(2))) < 1e-7 and abs(foot - sqrt(2)) < 1e-6
# Road 2: finite triangles on the hyperboloid t^2 - x^2 - y^2 = 1, geodesics as sinh blends.
hd = lambda p, q: acosh(max(1.0, p[0] * q[0] - p[1] * q[1] - p[2] * q[2]))   # cosh d = the Minkowski product
def geo(p, q, t):
    d = hd(p, q); a, b = sinh((1 - t) * d) / sinh(d), sinh(t * d) / sinh(d)
    return (a * p[0] + b * q[0], a * p[1] + b * q[1], a * p[2] + b * q[2])
to_seg = lambda x, p, q: hd(x, geo(p, q, tern(lambda t: hd(x, geo(p, q, t)), 0.0, 1.0, 60)))  # convex along it
def hslim(P, M, sides):
    return max(min(to_seg(x, P[(i + 1) % 3], P[(i + 2) % 3]), to_seg(x, P[(i + 2) % 3], P[i]))
               for i in sides for x in [geo(P[i], P[(i + 1) % 3], k / M) for k in range(M + 1)])
polar = lambda r, th: (cosh(r), sinh(r) * cos(th), sinh(r) * sin(th)); last = 0.0
for L in (1, 2, 4, 8, 16):
    s = hslim([polar(asinh(sqrt((cosh(L) - 1) / 1.5)), 2 * pi * k / 3) for k in range(3)], 400, [0])
    print(f"equilateral side {L:2d}: slimness {s:.6f}")
    assert last < s < log(1 + sqrt(2)); last = s
def peak(P, i):   # along side i the distance to one other side rises from 0, to the other falls to 0: one peak
    a, b, c = P[i], P[(i + 1) % 3], P[(i + 2) % 3]; f = lambda t: min(to_seg(geo(a, b, t), c, a), to_seg(geo(a, b, t), b, c))
    return f(tern(lambda t: -f(t), 0.0, 1.0, 60))
tris = [[polar(6 * unif(), 2 * pi * unif()) for _ in range(3)] for _ in range(12)]
s200, s400 = (max(hslim(P, M, [0, 1, 2]) for P in tris) for M in (200, 400))
worst = max(peak(P, i) for P in tris for i in range(3))
print(f"12 random triangles, radius up to 6, largest slimness: {s200:.6f} (200 steps a side), {s400:.6f} (400 steps), "
      f"{worst:.6f} (each side's peak); half-disc area bound arccosh 2 = {acosh(2.0):.6f}")
assert worst < log(1 + sqrt(2)) and s400 <= worst + 1e-9   # the sharp bound holds; no sample beats the peak
# 4. Dehn's algorithm: genus-2 surface group <a, b, c, d | abAB cdCD> against Z^2 = <a, b | abAB>.
def table(r):
    cyc = [c[i:] + c[:i] for c in (r, inv(r)) for i in range(len(r))]
    return {c[:k]: inv(c[k:]) for c in cyc for k in range(len(r), len(r) // 2, -1)}
def dehn(w, tab, top):
    steps = 0
    while True:
        hit = next(((i, k) for i in range(len(w)) for k in range(top, top // 2, -1) if w[i:i + k] in tab and len(w[i:i + k]) == k), None)
        if hit is None: return w, steps
        i, k = hit; w = red(w[:i] + tab[w[i:i + k]] + w[i + k:]); steps += 1
R = "abABcdCD"; T2 = table(R); assert len(T2) == 64   # 16 cyclic words x 4 lengths: no long piece repeats
w0 = "a" + R + "A" + "c" + R + "C"; left, steps = dehn(w0, T2, 8)
print(f"worked word {w0}: length {len(w0)}, Dehn steps {steps}, letters left {len(left)}")
assert steps == 2 and left == ""
mx_len, mx_ratio = 0, 0.0
for _ in range(300):
    w = ""
    for _ in range(1 + rnd() % 6):
        g = randword(rnd() % 4, "aAbBcCdD"); w += g + (R if rnd() % 2 else inv(R)) + inv(g)
    w = red(w); left, steps = dehn(w, T2, 8)
    assert left == "" and 2 * steps <= len(w)
    mx_len = max(mx_len, len(w)); mx_ratio = max(mx_ratio, steps / max(1, len(w)))
print(f"300 random words equal to 1, longest {mx_len} letters: all reach the empty word; most steps per letter {mx_ratio:.4f}")
for nt in ("ab", "abAB", "abABcd"): assert dehn(nt, T2, 8)[0] != ""
z2 = "a" * 8 + "b" * 8 + "A" * 8 + "B" * 8
left, steps = dehn(z2, table("abAB"), 4)
pts = [(0, 0)]
for ch in z2: x, y = pts[-1]; pts.append((x + {"a": 1, "A": -1}.get(ch, 0), y + {"b": 1, "B": -1}.get(ch, 0)))
shoe = abs(sum(pts[i][0] * pts[i + 1][1] - pts[i + 1][0] * pts[i][1] for i in range(len(z2)))) // 2
cells = sum(1 for i in range(-1, 9) for j in range(-1, 9) if sum(1 for k in range(len(z2)) if pts[k][0] == pts[k + 1][0] > i
            and min(pts[k][1], pts[k + 1][1]) == j) % 2)
print(f"grid word a^8 b^8 A^8 B^8: Dehn stalls after {steps} steps at length {len(left)}; area {shoe} (shoelace), {cells} (cell count)")
assert steps == 0 and shoe == cells == 64
# 5. The house example: a -> [[1,2],[0,1]] and b -> [[1,0],[2,1]] in SL(2, Z) give a free group.
M = {"a": (1, 2, 0, 1), "A": (1, -2, 0, 1), "b": (1, 0, 2, 1), "B": (1, 0, -2, 1)}
mul = lambda p, q: (p[0] * q[0] + p[1] * q[2], p[0] * q[1] + p[1] * q[3], p[2] * q[0] + p[3] * q[2], p[2] * q[1] + p[3] * q[3])
level, seen = [("", (1, 0, 0, 1))], {(1, 0, 0, 1)}
for _ in range(6):
    level = [(w + ch, mul(m, M[ch])) for w, m in level for ch in "aAbB" if not (w and w[-1] == ch.swapcase())]
    seen |= {m for w, m in level}
print(f"SL(2, Z): reduced words in a, b of length <= 6: {len(seen)} different matrices (free group count 1457)")
assert len(seen) == 1457 and (-1, 0, 0, -1) not in seen
print("ALL CHECKS PASS")

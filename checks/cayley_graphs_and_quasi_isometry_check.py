# Cayley graphs and quasi-isometry -- the check behind the card.  Only math is
# imported.  Part 1 measures words in Z^2 for two generating sets, by search in
# the Cayley graph and by closed form.  Part 2 runs the Svarc-Milnor recipe for
# Z sliding along the line.  Part 3 builds the genus-2 surface group from the
# regular octagon in the hyperbolic plane and compares word length with distance.
import math

def acosh(x): return math.log(x + math.sqrt(x * x - 1.0))
def atanh(x): return 0.5 * math.log((1.0 + x) / (1.0 - x))
def cosh(x): return 0.5 * (math.exp(x) + math.exp(-x))
def yn(c): return "yes" if c else "no"

def lengths(steps, radius):              # breadth-first search from the identity
    dist = {(0,) * len(steps[0]): 0}
    front = list(dist)
    for n in range(1, radius + 1):
        new = []
        for v in front:
            for s in steps:
                w = tuple(a + b for a, b in zip(v, s))
                if w not in dist:
                    dist[w] = n
                    new.append(w)
        front = new
    return dist

def walk(word):                          # the vertices a word visits from (0, 0)
    pts = [(0, 0)]
    for a, b in word:
        pts.append((pts[-1][0] + a, pts[-1][1] + b))
    return " ".join(f"({x},{y})" for x, y in pts)

# ---- Part 1: Z^2 with S1 = (1,0), (0,1) and S2 = (1,0), (1,1) ----
S1, S2 = [(1, 0), (0, 1)], [(1, 0), (1, 1)]
d1 = lengths(S1 + [(-a, -b) for a, b in S1], 30)
d2 = lengths(S2 + [(-a, -b) for a, b in S2], 30)
cx = S2[1][0]
box = [(x, y) for x in range(-6, 7) for y in range(-6, 7)]
nz = [b for b in box if b != (0, 0)]
form1 = {(x, y): abs(x) + abs(y) for x, y in box}
form2 = {(x, y): abs(x - cx * y) + abs(y) for x, y in box}
K12, K21 = max(d1[s] for s in S2), max(d2[s] for s in S1)
r12, r21 = max(d1[b] / d2[b] for b in nz), max(d2[b] / d1[b] for b in nz)
x, y = 3, 2
print(f"Z2: (3, 2) has word length {d1[(x, y)]} for S1 and {d2[(x, y)]} for S2 "
      f"(closed forms {form1[(x, y)]} and {form2[(x, y)]})")
print(f"Z2: search equals closed form on all {len(box)} elements with |x|, |y| <= 6: "
      f"S1 {yn(all(d1[b] == form1[b] for b in box))}, S2 {yn(all(d2[b] == form2[b] for b in box))}")
print(f"Z2: longest S2 generator in S1 letters {K12}; longest S1 generator in S2 letters {K21}")
print(f"Z2: largest |g|_S1 / |g|_S2 = {r12:.1f}, at (1, 1): {d1[(1, 1)]} / {d2[(1, 1)]}; "
      f"largest |g|_S2 / |g|_S1 = {r21:.1f}, at (0, 1): {d2[(0, 1)]} / {d1[(0, 1)]}")
print(f"figure, S1 path {walk([S1[0]] * x + [S1[1]] * y)}; S2 path {walk([S2[0]] * (x - cx * y) + [S2[1]] * y)}")

# ---- Part 2: Z acting on the line by translation; the Svarc-Milnor recipe ----
D = 0.5                                  # balls of radius D round the integers cover R
S = [n for n in range(-5, 6) if n != 0 and abs(n) <= 2 * D + 1]
dz = lengths([(s,) for s in S], 40)
ok = all(dz[(n,)] == (abs(n) + 1) // 2 for n in range(-50, 51))
sm = all(dz[(n,)] <= abs(n) + 1 and abs(n) <= max(S) * dz[(n,)] for n in range(-50, 51))
print(f"Z on R: D = {D}; S = {{s : |s| <= 2D + 1, s != 0}} = {S}; mu = {max(S)}")
print(f"Z on R: search gives ceil(|n|/2) for |n| <= 50: {yn(ok)}; |7|_S = {dz[(7,)]}")
print(f"Z on R: |n|_S <= |n| + 1 and |n| <= {max(S)} |n|_S for all |n| <= 50: {yn(sm)}")

# ---- Part 3: the regular octagon with 45-degree corners, on the hyperboloid ----
r = acosh(1.0 + math.sqrt(2.0))          # inradius: centre to the middle of a side
R1 = acosh(1.0 / math.tan(math.pi / 8) ** 2)               # circumradius, road one
R2 = atanh(math.tanh(r) / math.cos(math.pi / 8))           # circumradius, road two
def simpson(n):                          # area as 8 wedges in polar coordinates
    a, h, t = -math.pi / 8, math.pi / 4 / n, math.tanh(r)
    f = lambda p: 1.0 / math.sqrt(1.0 - (t / math.cos(p)) ** 2) - 1.0
    s = f(a) + f(-a) + sum((4 if i % 2 else 2) * f(a + i * h) for i in range(1, n))
    return 8.0 * s * h / 3.0
gb = 6.0 * math.pi - 8.0 * math.pi / 4   # Gauss-Bonnet: (8 - 2) pi minus the corners
print(f"octagon: inradius {r:.12f}; circumradius {R1:.12f} and {R2:.12f}")
print(f"octagon: area by Gauss-Bonnet {gb:.12f} = -2 pi chi with chi = 1 - 4 + 1 = {1 - 4 + 1}")
print(f"octagon: area by Simpson, 32 steps {simpson(32):.12f}, 256 steps {simpson(256):.12f}")

L = [1.0, 1.0, -1.0]                     # the Lorentz form x^2 + y^2 - z^2
def mul(A, v): return [sum(A[i][k] * v[k] for k in range(3)) for i in range(3)]
def side_mirror(k):                      # reflection in the geodesic through side k
    th = math.pi * k / 4
    m = [cosh(r) * math.cos(th), cosh(r) * math.sin(th), math.sqrt(cosh(r) ** 2 - 1.0)]
    return [[(1.0 if i == j else 0.0) - 2.0 * m[i] * L[j] * m[j] for j in range(3)] for i in range(3)]
def centre_mirror(k):                    # reflection in the line through x0 and side k's middle
    c, s = math.cos(math.pi * k / 2), math.sin(math.pi * k / 2)
    return [[c, s, 0.0], [s, -c, 0.0], [0.0, 0.0, 1.0]]
gens = []
for j in (0, 1, 4, 5):                   # side j is glued to side j + 2
    A, B = side_mirror(j + 2), centre_mirror(j + 1)
    g = [[sum(A[i][k] * B[k][l] for k in range(3)) for l in range(3)] for i in range(3)]
    gens += [g, [[g[l][i] * L[i] * L[l] for l in range(3)] for i in range(3)]]
x0 = [0.0, 0.0, 1.0]
moves = [acosh(mul(g, x0)[2]) for g in gens]
print(f"octagon: each of the 8 side pairings moves x0 by {min(moves):.12f} to {max(moves):.12f}; 2 r = {2 * r:.12f}")
key = lambda v: tuple(math.floor(c * 1e4 + 0.5) for c in v)
seen, front, rows = {key(x0)}, [x0], []
for n in range(1, 6):                    # spheres in the Cayley graph, found as orbit points
    new = []
    for v in front:
        for g in gens:
            w = mul(g, v)
            if key(w) not in seen:
                seen.add(key(w))
                new.append(w)
    ds = [acosh(w[2]) for w in new]
    rows.append((n, len(new), min(ds), max(ds), sum(d <= 2 * R1 + 1 for d in ds)))
    front = new
print(f"genus 2: covering radius D = {R1:.6f}; Svarc-Milnor set S: d(x0, g x0) <= 2D + 1 = {2 * R1 + 1:.6f}")
for n, c, lo, hi, s in rows:
    print(f"genus 2: word length {n}: {c:5d} elements, distance {lo:.6f} to {hi:.6f}, "
          f"ratio {lo / n:.4f} to {hi / n:.4f}, in S {s}")
print(f"genus 2: free group on 4 letters has {8 * 7 ** 3} words of length 4; the octagon's one rule merges 8 pairs")

# ---- What breaks ----
big = lengths([(s,) for s in range(-1000, 1001) if s], 1)
n70 = 70
m70 = -math.floor(n70 * math.sqrt(2.0) + 0.5)
best = min(range(1, 101), key=lambda n: abs(-math.floor(n * math.sqrt(2.0) + 0.5) + n * math.sqrt(2.0)))
gap = min(math.hypot(n, 100.0) for n in range(-200, 201))
print(f"break 1, every integer a generator: |1000| = {big[(1000,)]}, so the graph has diameter 1")
print(f"break 2, Z2 on R by x + m + n sqrt 2 (not proper): g = ({m70}, {n70}) has word length {abs(m70) + n70} "
      f"but moves 0 by {abs(m70 + n70 * math.sqrt(2.0)):.6f}; best n <= 100 is {best}")
print(f"break 3, Z on R2 by horizontal shifts (not cocompact): (0, 100) lies {gap:.1f} from the orbit")
print(f"break 4, rounding R to Z with no additive constant: 0.499 and 0.501 go to "
      f"{math.floor(0.499 + 0.5)} and {math.floor(0.501 + 0.5)}, stretch {1 / (0.501 - 0.499):.1f}")

assert all(d1[b] == form1[b] for b in box) and all(d2[b] == form2[b] for b in box)
assert all(d1[b] <= K12 * d2[b] and d2[b] <= K21 * d1[b] for b in box) and r12 == K12 and r21 == K21
assert ok and sm and dz[(7,)] == 4
assert abs(R1 - R2) < 1e-9 and abs(simpson(256) - gb) < 1e-5 < abs(simpson(32) - gb)
assert all(abs(m - 2 * r) < 1e-9 for m in moves)
assert [c for _, c, *_ in rows[:4]] == [8, 56, 392, 8 * 7 ** 3 - 8]
assert all(hi <= n * 2 * r + 1e-9 and n <= 4 * (lo + 1) for n, _, lo, hi, _ in rows)
assert best == n70
print("ALL CHECKS PASS")

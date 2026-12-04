# SL(2,R) and the hyperbolic plane -- the check behind the card.  Standard library
# only: math gives sqrt, log, cos, sin, acos and atan2.  A table g = [[a, b], [c, d]]
# with ad - bc = 1 moves a point z = x + iy (y > 0) of the upper half-plane to
# (az + b)/(cz + d), written out in real arithmetic so Python and Rust agree.
import math

def mul(p, q): return [[p[i][0] * q[0][j] + p[i][1] * q[1][j] for j in range(2)] for i in range(2)]
def tr(g): return g[0][0] + g[1][1]
def act(g, z):
    (a, b), (c, d) = g
    x, y = z
    den = (c * x + d) * (c * x + d) + (c * y) * (c * y)
    return (((a * x + b) * (c * x + d) + a * c * y * y) / den, y / den)
def ratio(z, w): return ((z[0] - w[0]) * (z[0] - w[0]) + (z[1] - w[1]) * (z[1] - w[1])) / (2 * z[1] * w[1])
def acosh(u): return math.log(u + math.sqrt(u * u - 1))
def dist(z, w): return acosh(1 + ratio(z, w))       # half-plane distance: cosh d = 1 + ratio
def deg(t): return t * 180 / math.pi
def rot(t): return [[math.cos(t), -math.sin(t)], [math.sin(t), math.cos(t)]]
def f6(x): return f"{x:.6f}"
def pt(z): return f"{f6(z[0])} + {f6(z[1])}i"
def mat(g): return "[[" + "], [".join(", ".join(f"{v + 0.0:.0f}" for v in row) for row in g) + "]]"
def kind(g): return "elliptic" if abs(tr(g)) < 2 - 1e-12 else ("hyperbolic" if abs(tr(g)) > 2 + 1e-12 else "parabolic")
def kan(g):                                     # Gram-Schmidt on the columns: g = k(th) a n
    (a, b), (c, d) = g
    th = math.atan2(c, a)
    k = rot(th)
    r = mul([[k[0][0], k[1][0]], [k[0][1], k[1][1]]], g)        # k^T g is a triangle
    return th, r[0][0] * r[0][0], r[0][1] / r[0][0], r
state, MASK = 2026, 2**64 - 1
def rand():                                     # SplitMix64, written out; uniform in [0, 1)
    global state
    state = (state + 0x9E3779B97F4A7C15) & MASK
    z = ((state ^ (state >> 30)) * 0xBF58476D1CE4E5B9) & MASK
    z = ((z ^ (z >> 27)) * 0x94D049BB133111EB) & MASK
    return ((z ^ (z >> 31)) >> 11) / 2.0**53
def rand_sl2():
    a, b, c = 0.5 + 1.5 * rand(), 4 * rand() - 2, 4 * rand() - 2
    return [[a, b], [c, (1 + b * c) / a]]

g, I0 = [[2.0, 1.0], [1.0, 1.0]], (0.0, 1.0)
print(f"part 1: the house example g = {mat(g)} acting on the upper half-plane")
(a, b), (c, d) = g
t, gi = tr(g), [[d, -b], [-c, a]]
print(f"trace {t:.0f}, det {a * d - b * c:.0f}, trace^2 - 4 = {t * t - 4:.0f}: g is {kind(g)}")
s5 = math.sqrt(t * t - 4)                       # fixed points solve c z^2 + (d - a) z - b = 0
zp, zm = ((a - d) + s5) / (2 * c), ((a - d) - s5) / (2 * c)
fw, bw = I0, I0
for _ in range(40): fw, bw = act(g, fw), act(gi, bw)
print(f"fixed points from the quadratic: {f6(zp)} and {f6(zm)}")
print(f"road two, 40 steps from i: g lands at {pt(fw)}, g^-1 at {pt(bw)}")
orbit = [act(gi, I0), I0, act(g, I0), act(g, act(g, I0))]
print("orbit of i, n = -1, 0, 1, 2: " + "; ".join(pt(z) for z in orbit))
print(f"axis: half-circle with centre {f6((zp + zm) / 2)}, radius {f6((zp - zm) / 2)}; orbit points from the centre: "
      + ", ".join(f6(math.sqrt((z[0] - 0.5) * (z[0] - 0.5) + z[1] * z[1])) for z in orbit))
steps = [dist(orbit[n], orbit[n + 1]) for n in range(3)]
print("each step along the orbit, by the half-plane distance: " + ", ".join(f6(s) for s in steps))
lam, ell, mult = (t + s5) / 2, 2 * acosh(t / 2), 1 / ((c * zp + d) * (c * zp + d))
print(f"translation length: 2 arccosh({t:.0f}/2) = {f6(ell)}; 2 ln(eigenvalue {f6(lam)}) = {f6(2 * math.log(lam))}")
print(f"cosh d(i, g i) = {f6(1 + ratio(I0, orbit[2]))}, d = {f6(steps[1])}; at z+ g stretches by g'(z+) = {f6(mult)}, -ln of it = {f6(-math.log(mult))}")
best, arg = 9e9, I0
for i in range(301):                            # road three: smallest move over a grid of points
    for j in range(1, 201):
        z = (-1 + i / 100, j / 100)
        r = ratio(z, act(g, z))
        if r < best: best, arg = r, z
print(f"grid of 60200 points: smallest d(z, g z) = {f6(acosh(1 + best))} at z = {pt(arg)}, {f6(math.sqrt((arg[0] - 0.5) * (arg[0] - 0.5) + arg[1] * arg[1]))} from the axis centre")
iso = 0
for _ in range(1000):                           # every table in SL(2,R) keeps the distance
    h, z = rand_sl2(), (4 * rand() - 2, 0.1 + 3 * rand())
    w = (4 * rand() - 2, 0.1 + 3 * rand())
    iso += abs(dist(act(h, z), act(h, w)) - dist(z, w)) < 1e-12
print(f"1000 random tables h and point pairs z, w: d(hz, hw) = d(z, w) to 1e-12 in {iso} of 1000")
print("part 2: the three kinds, sorted by |trace|")
S, E, P = [[0.0, -1.0], [1.0, 0.0]], [[1.0, -1.0], [1.0, 0.0]], [[1.0, 1.0], [0.0, 1.0]]
for name, h in (("s", S), ("e", E), ("p", P), ("g", g)):
    print(f"{name} = {mat(h)}: trace {tr(h):.0f}, trace^2 - 4 = {tr(h) * tr(h) - 4:.0f}, {kind(h)}")
angles = []
for name, h in (("s", S), ("e", E)):
    (a2, b2), (c2, d2) = h
    z0 = ((a2 - d2) / (2 * c2), math.sqrt(4 - tr(h) * tr(h)) / (2 * abs(c2)))
    ang = (deg(2 * math.acos(abs(tr(h)) / 2)), deg(-2 * math.atan2(c2 * z0[1], c2 * z0[0] + d2)))
    angles.append(ang)
    print(f"{name}: fixed point {pt(z0)}, moved by {f6(dist(z0, act(h, z0)))}; turn 2 arccos(|trace|/2) = {f6(ang[0])} degrees, derivative angle {f6(ang[1])}")
print(f"e^3 = {mat(mul(mul(E, E), E))}: three turns of {angles[1][0]:.0f} degrees make {3 * angles[1][0]:.0f}")
moves = [dist((0.0, y), act(P, (0.0, y))) for y in (1.0, 10.0, 100.0)]
print(f"p fixes only {'infinity' if P[1][0] == 0 else f6((P[0][0] - P[1][1]) / (2 * P[1][0]))}; it moves points at height 1, 10, 100 by " + ", ".join(f6(m) for m in moves))
print("part 3: Iwasawa, g = k a n (slide, then stretch, then turn)")
th, y1, x1, r = kan(g)
print(f"Gram-Schmidt: first column length {f6(math.sqrt(a * a + c * c))}, k turns by {f6(th)} rad = {f6(deg(th))} degrees")
print(f"k^T g = [[{f6(r[0][0])}, {f6(r[0][1])}], [{f6(abs(r[1][0]))}, {f6(r[1][1])}]]: a = diag({f6(r[0][0])}, {f6(r[1][1])}), n = [[1, {f6(x1)}], [0, 1]]")
A, B, C = a * a + c * c, a * b + c * d, b * b + d * d          # road two: Cholesky of g^T g = n^T a^2 n
print(f"road two, Cholesky: g^T g = [[{A:.0f}, {B:.0f}], [{B:.0f}, {C:.0f}]] = n^T a^2 n gives a^2 = diag({f6(A)}, {f6(1 / A)}), n entry {f6(B / A)}; corner {f6(A * (B / A) * (B / A) + 1 / A)}")
p1 = act([[1.0, x1], [0.0, 1.0]], I0)
p2 = act([[math.sqrt(y1), 0.0], [0.0, 1 / math.sqrt(y1)]], p1)
p3 = act(rot(th), p2)
print(f"i -> n -> {pt(p1)} -> a -> {pt(p2)} -> k -> {pt(p3)}; g i directly = {pt(orbit[2])}")
print(f"cosh d from i: to {pt(p2)} {f6(1 + ratio(I0, p2))}, to {pt(p3)} {f6(1 + ratio(I0, p3))} (k turns about i)")
nkan = 0
for _ in range(1000):                           # rebuild h from k a n; compare with Cholesky
    h = rand_sl2()
    th2, y2, x2, _ = kan(h)
    back = mul(mul(rot(th2), [[math.sqrt(y2), 0.0], [0.0, 1 / math.sqrt(y2)]]), [[1.0, x2], [0.0, 1.0]])
    A2, B2 = h[0][0] * h[0][0] + h[1][0] * h[1][0], h[0][0] * h[0][1] + h[1][0] * h[1][1]
    nkan += max(abs(back[i][j] - h[i][j]) for i in range(2) for j in range(2)) + abs(A2 - y2) + abs(B2 / A2 - x2) < 1e-12
print(f"1000 random tables h: k a n rebuilds h and matches Cholesky to 1e-12 in {nkan} of 1000")
print("part 4: Cartan, g = k a k' (turn, stretch up the imaginary axis, turn)")
A, B, C = a * a + b * b, a * c + b * d, c * c + d * d          # g g^T, eigen-split by hand
al, yk = math.atan2(2 * B, A - C) / 2, (A + C + math.sqrt((A - C) * (A - C) + 4 * B * B)) / 2
kb = mul(mul([[1 / math.sqrt(yk), 0.0], [0.0, math.sqrt(yk)]], rot(-al)), g)
be = math.atan2(kb[1][0], kb[0][0])
print(f"g g^T = [[{A:.0f}, {B:.0f}], [{B:.0f}, {C:.0f}]]: top eigenvalue y = {f6(yk)}, a = diag({f6(math.sqrt(yk))}, {f6(1 / math.sqrt(yk))})")
print(f"first turn {f6(al)} rad = {f6(deg(al))} degrees, second turn {f6(be)} rad; ln y = {f6(math.log(yk))}")
print(f"road two: cosh d(i, g i) = (a^2 + b^2 + c^2 + d^2)/2 = {f6((A + C) / 2)}, d = {f6(acosh((A + C) / 2))}")
ncar = 0
for _ in range(1000):
    (p, q), (u, v) = rand_sl2()
    Ah, Bh, Ch = p * p + q * q, p * u + q * v, u * u + v * v
    ncar += abs(math.log((Ah + Ch + math.sqrt((Ah - Ch) * (Ah - Ch) + 4 * Bh * Bh)) / 2) - dist(I0, act([[p, q], [u, v]], I0))) < 1e-12
print(f"1000 random tables h: ln y = d(i, h i) to 1e-12 in {ncar} of 1000")
print("what breaks")
neg = [[-v for v in row] for row in g]
print(f"-g: trace {tr(neg):.0f}, so 'trace < 2' calls it elliptic; it sends i to {pt(act(neg, I0))}, the same map as g")
print(f"arccosh({t:.0f}/2) without the 2: {f6(acosh(t / 2))}, half of the slide {f6(ell)}")
off = act(g, (0.0, 2.0))
print(f"measured off the axis: g sends 2i to {pt(off)}, d(2i, g 2i) = {f6(dist((0.0, 2.0), off))}, more than {f6(ell)}")
print(f"k a n numbers read as g i: {pt((x1, y1))}, but g i = {pt(orbit[2])}, {f6(dist((x1, y1), orbit[2]))} away")
print(f"det 2 table [[2, 0], [0, 1]]: raw trace 3 gives {f6(2 * acosh(1.5))}; trace/sqrt(det) = {f6(3 / math.sqrt(2))} gives {f6(2 * acosh(1.5 / math.sqrt(2)))} = ln 2 = d(i, 2i) {f6(dist(I0, (0.0, 2.0)))}")
print("figure, " + "; ".join(f"{f6(z[0])} {f6(z[1])}" for z in [(zm, 0.0), (zp, 0.0)] + orbit + [(0.0, 2.0), off]))
assert abs(fw[0] - zp) < 1e-9 and abs(bw[0] - zm) < 1e-9 and fw[1] < 1e-9           # iteration against the quadratic
assert all(abs(s - ell) < 1e-12 for s in steps) and abs(2 * math.log(lam) - ell) < 1e-12 and abs(-math.log(mult) - ell) < 1e-12
assert ell - 1e-12 <= acosh(1 + best) < ell + 1e-3                    # grid search against the trace formula
assert iso == nkan == ncar == 1000
assert all(abs(u + v) < 1e-9 for u, v in angles) and moves[0] > moves[1] > moves[2] > 0
assert abs(p3[0] - orbit[2][0]) < 1e-12 and abs(p3[1] - orbit[2][1]) < 1e-12 and abs(r[1][0]) < 1e-12
assert abs(math.log(yk) - steps[1]) < 1e-12 and abs(acosh((A + C) / 2) - ell) < 1e-12
assert kind(neg) == "hyperbolic" and dist((0.0, 2.0), off) > ell + 0.1
print("ALL CHECKS PASS")

# Ratner's theorems and the Oppenheim conjecture -- the check behind the card.
# Standard library only.  Part 1 hunts small values of Q = x^2 + y^2 - sqrt2 z^2
# at whole-number points by two roads.  Part 2 runs a horocycle on a compact
# hyperbolic triangle and compares the time it spends in five bands with their
# areas.  Part 3 checks a unipotent matrix keeps Q.  Then the broken cases.
import math
R2, PHI = math.sqrt(2.0), (1.0 + math.sqrt(5.0)) / 2.0
def brute_min(N, a, b, c):              # road 1: every point of the box (signs don't matter)
    best = (1e18, 0, 0, 0)
    for x in range(N + 1):
        for y in range(N + 1):
            for z in range(N + 1):
                q = abs(a * x * x + b * y * y + c * z * z)
                if (x, y, z) != (0, 0, 0) and 1e-9 < q < best[0]:
                    best = (q, x, y, z)
    return best
def records(N):                         # road 2: for each x <= y, only the two z nearest the cone
    best = {}
    for x in range(N + 1):
        for y in range(x, N + 1):
            s = x * x + y * y
            z0 = int(math.sqrt(s / R2))
            for z in (z0, z0 + 1):
                k = max(y, z)
                if 0 < k <= N:
                    q = abs(s - R2 * z * z)
                    if q < best.get(k, (1e18,))[0]:
                        best[k] = (q, x, y, z)
    out, m = [], 1e18
    for k in sorted(best):
        if best[k][0] < m:
            m = best[k][0]
            out.append((k,) + best[k])
    return out
def box_min(recs, N):
    return [r for r in recs if r[0] <= N][-1]
def solve_x(N):                         # road 3: for each (y, z), only the two x nearest the cone
    best = 1e18
    for y in range(N + 1):
        for z in range(N + 1):
            t = R2 * z * z - y * y
            x0 = int(math.sqrt(t)) if t > 0 else 0
            for x in (x0, x0 + 1):
                if 0 < max(x, y, z) and x <= N and abs(x * x - t) < best: best = abs(x * x - t)
    return best
recs = records(3000)
print("Part 1: Q = x^2 + y^2 - sqrt2 z^2, smallest |Q| over nonzero points with |x|,|y|,|z| <= N")
for r in recs:
    print(f"record at N = {r[0]:4d}: (x, y, z) = ({r[2]}, {r[3]}, {r[4]}), |Q| = {r[1]:.6f}")
for N in (10, 30, 100, 300, 1000, 3000):
    r = box_min(recs, N)
    print(f"box N = {N:4d}: min |Q| = {r[1]:.6f}, N x min = {N * r[1]:.3f}")
b100 = brute_min(100, 1.0, 1.0, -R2)
print(f"brute force over the 1030301 points with 0 <= x, y, z <= 100 (signs do not change Q): min |Q| = {b100[0]:.6f} at {b100[1:]}")
x, y, z = 93, 155, 152
print(f"by hand: {x}^2 + {y}^2 = {x*x + y*y}, {z}^2 = {z*z}, sqrt2 x {z*z} = {R2 * z * z:.6f}")
assert abs(b100[0] - box_min(recs, 100)[1]) < 1e-12           # two roads, one minimum
assert box_min(recs, 300)[1] < 0.01 < box_min(recs, 100)[1]   # below 0.01 needs a box past 100
third = [solve_x(N) for N in (300, 1000, 3000)]
print("solving for x from each (y, z) instead: min |Q| for N = 300, 1000, 3000: " + ", ".join(f"{m:.6f}" for m in third))
assert all(abs(m - box_min(recs, N)[1]) < 1e-12 for m, N in zip(third, (300, 1000, 3000)))  # roads 2 and 3 agree
assert third[0] > third[1] > third[2]                          # the minimum falls strictly as the box grows
# Part 2: the (pi/7, pi/2, pi/3) triangle in the Poincare disc; sides: real axis, ray at pi/7, circle
A = math.pi / 7
coshc = math.cos(math.pi / 3) / math.sin(A)                   # hyperbolic law of cosines, beta = pi/2
coshb = (math.cos(math.pi / 2) + math.cos(A) * math.cos(math.pi / 3)) / (math.sin(A) * math.sin(math.pi / 3))
tb = math.sqrt((coshc - 1) / (coshc + 1))                      # disc radius of vertex B, tanh(c/2)
tc = math.sqrt((coshb - 1) / (coshb + 1))                      # disc radius of vertex C
D = (tb * tb + 1) / (2 * tb); RR = D - tb                      # third side: centre D, radius RR
C2, S2, CA, SA = math.cos(2 * A), math.sin(2 * A), math.cos(A), math.sin(A)
def fold(u, v):                         # reflect into the triangle; reflections tile the disc
    while True:
        if v < 0: v = -v
        elif u * SA - v * CA < 0: u, v = C2 * u + S2 * v, S2 * u - C2 * v
        elif (u - D) ** 2 + v * v < RR * RR:
            q = (u - D) ** 2 + v * v
            u, v = D + RR * RR * (u - D) / q, RR * RR * v / q
        else: return u, v
CUTS = [f / 6.0 for f in (0.2, 0.4, 0.6, 0.8)]                  # cosh(rho) - 1 at area shares 0.2 .. 0.8
horo = lambda xx: (xx * xx / (xx * xx + 4.0), -2.0 * xx / (xx * xx + 4.0))  # xx + i, Cayley map z -> (z - i)/(z + i)
def shares(T, steps):                   # horocycle Im z = 1 at unit speed, sampled for time T
    cnt = [0] * 5
    for k in range(steps):
        xx = T * (k + 0.5) / steps
        u, v = fold(*horo(xx))
        h = 2 * (u * u + v * v) / (1 - u * u - v * v)          # cosh(distance to the pi/7 corner) - 1
        cnt[sum(h > c for c in CUTS)] += 1
    return [c / steps for c in cnt]
def simpson_area(n):                    # area element 4 r dr dth / (1 - r^2)^2, integrated in r by hand
    f = lambda t: 2 / (1 - (D * math.cos(t) - math.sqrt((D * math.cos(t)) ** 2 - 1)) ** 2) - 2
    h = A / n
    return h / 3 * sum((1 if i in (0, n) else 4 if i % 2 else 2) * f(i * h) for i in range(n + 1))
print("Part 2: horocycle on the compact (pi/7, pi/2, pi/3) triangle surface")
print(f"area by Gauss-Bonnet pi - pi/7 - pi/2 - pi/3 = {math.pi / 42:.6f}; by Simpson = {simpson_area(2000):.6f}")
print(f"vertex C on the third side: distance from centre {math.hypot(tc * CA - D, tc * SA):.6f}, radius {RR:.6f}")
print(f"band share of area (by the sector formula): {6 * CUTS[0]:.6f} each, five bands")
print(f"genus-3 surface: area 4 pi (3 - 1) = {8 * math.pi:.6f} = {8 * math.pi / (math.pi / 42):.0f} triangles")
runs = {T: shares(T, 200000) for T in (100, 1000, 10000)}
for T in runs:
    print(f"time T = {T:5d}: shares " + ", ".join(f"{s:.4f}" for s in runs[T])
          + f"; worst gap {max(abs(s - 0.2) for s in runs[T]):.4f}")
assert abs(simpson_area(2000) - math.pi / 42) < 1e-9                    # two roads to the area
assert abs(math.hypot(tc * CA - D, tc * SA) - RR) < 1e-12               # the triangle closes up
assert max(abs(s - 0.2) for s in runs[10000]) < 0.005 < max(abs(s - 0.2) for s in runs[100])
assert CUTS[-1] < coshc - 1          # every sector of the band formula stays inside the triangle
assert all(abs((horo(s)[0] - 0.5) ** 2 + horo(s)[1] ** 2 - 0.25) < 1e-12 for s in (0.5, 7.0, 300.0))  # circle touching the edge at 1
# Part 3: in w = 2^(1/4) z, Q = x^2 + y^2 - w^2; u(s) = I + sX + s^2 X^2 / 2 is unipotent
NIL = [[0, -1, 1], [1, 0, 0], [1, 0, 0]]
mul = lambda P, M: [[sum(P[i][k] * M[k][j] for k in range(3)) for j in range(3)] for i in range(3)]
N2 = mul(NIL, NIL); N3 = mul(N2, NIL)
Q0 = lambda v: v[0] ** 2 + v[1] ** 2 - v[2] ** 2
v0 = [93.0, 155.0, 2 ** 0.25 * 152]
print("Part 3: unipotent flow u(s) on the form, starting at the record point (93, 155, 152)")
print(f"X^3 = {N3}, so u(s) is a polynomial in s")
for s in (0.5, 3.0):
    u = [[(i == j) + s * NIL[i][j] + s * s * N2[i][j] / 2 for j in range(3)] for i in range(3)]
    w = [sum(u[i][j] * v0[j] for j in range(3)) for i in range(3)]
    print(f"s = {s}: moved to ({w[0]:.4f}, {w[1]:.4f}, {w[2]:.4f}), Q = {Q0(w):.6f}")
    assert abs(Q0(w) - Q0(v0)) < 1e-6 and abs(Q0(v0) - recs[4][1]) < 1e-9
assert N3 == [[0] * 3] * 3
print(f"house example: trace 3 stretches by 2 arccosh(3/2) = {2 * math.acosh(1.5):.6f}; [[1, s], [0, 1]] has trace 2")
print("What breaks")
rat = brute_min(100, 1, 1, -2)
print(f"rational x^2 + y^2 - 2z^2, box 100: smallest nonzero |Q| = {rat[0]:.6f}; Q(1, 1, 1) = {1 + 1 - 2}")
two = min((abs(x * x - PHI * PHI * y * y), x, y) for x in range(1001) for y in range(1001) if x or y)
print(f"two variables x^2 - phi^2 y^2, box 1000: smallest |Q| = {two[0]:.6f} at ({two[1]}, {two[2]})")
dfn = brute_min(30, 1.0, 1.0, R2)
print(f"definite x^2 + y^2 + sqrt2 z^2, box 30: smallest |Q| = {dfn[0]:.6f}")
def modular_height(xx):                 # fold x + i into the modular domain |x| <= 1/2, |z| >= 1
    zr, zi = xx, 1.0
    while True:
        zr -= math.floor(zr + 0.5)
        if zr * zr + zi * zi < 1 - 1e-12: zr, zi = -zr / (zr * zr + zi * zi), zi / (zr * zr + zi * zi)
        else: return zi
above = sum(modular_height(10000 * (k + 0.5) / 200000) > 2 for k in range(200000)) / 200000
print(f"non-compact modular surface: horocycle through i closes after time 1; time above height 2 = {above:.6f}, area share {1.5 / math.pi:.6f}")
assert rat[0] == 1 and two[0] > 0.99 and dfn[0] == 1 and above == 0
print("ALL CHECKS PASS")

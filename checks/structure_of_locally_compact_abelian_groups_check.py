# Structure of locally compact abelian groups -- the check behind the card.
# Standard library only: math gives sqrt, floor, log, pi and gcd.  Two subgroups
# of the plane are tested: H1, made by (1, 0), (0, 1) and (sqrt2, 0), whose
# closure is R x Z, and H2, made by (1, 0) and (sqrt2, 1), a lattice.  Then
# three compactly generated groups are split as R^a x Z^b x K, and the broken
# cases from the card's table are printed.
import math

S2 = math.sqrt(2)
def f6(x): return f"{x:.6f}"
def frac(x): return x - math.floor(x)
def near(x): return abs(x - math.floor(x + 0.5))       # distance to the nearest whole number

print("part 1: the subgroup Z + alpha Z of the line is cyclic or dense")
small = min(2 * m + 3 * n for m in range(-20, 21) for n in range(-20, 21) if 2 * m + 3 * n > 0)
print(f"alpha = 3/2: smallest positive m + n alpha over |m|, |n| <= 20 is {small}/2; gcd(2, 3)/2 = {math.gcd(2, 3)}/2, so the group is (1/2)Z")
res = {}
for N in (10, 100, 1000):
    pts = sorted(frac(n * S2) for n in range(N + 1))    # road two: the points n sqrt2 on a circle of length 1
    gaps = [b - a for a, b in zip(pts, pts[1:])] + [1 + pts[0] - pts[-1]]
    best = min(range(1, N + 1), key=lambda n: near(n * S2))  # road one: every n, distance to a whole number
    kinds = len({round(g, 9) for g in gaps})
    miss = min(near(n * S2 - 0.3) for n in range(N + 1))      # target 0.3, with m free
    res[N] = (near(best * S2), min(gaps), max(gaps), kinds, miss)
    print(f"alpha = sqrt2, N = {N}: smallest |m + n sqrt2| for 1 <= n <= N is {f6(near(best * S2))} at n = {best}; smallest gap {f6(min(gaps))}")
    print(f"   {kinds} gap lengths, largest {f6(max(gaps))}; target (0.3, 2) missed by {f6(miss)}")
print(f"target (0.3, 2.5): every point of H1 has a whole second coordinate, so the miss is {f6(min(abs(k - 2.5) for k in range(-5, 6)))} for every N")
print("closure of H1 = R x Z: a = 1 (the line R x 0), b = 1 (the step (0, 1))")

print("part 2: H2, made by (1, 0) and (sqrt2, 1), is a lattice")
print(f"determinant of the two generators: 1 x 1 - sqrt2 x 0 = {f6(1 * 1 - S2 * 0)}")
lens = sorted(math.hypot(m + n * S2, n) for m in range(-20, 21) for n in range(-20, 21) if (m, n) != (0, 0))
first = lens[0]
second = min(math.hypot(m + n * S2, n) for m in range(-20, 21) for n in range(-20, 21) if n != 0)
b1, b2 = [1.0, 0.0], [S2, 1.0]
while True:                                           # Gauss reduction, written out
    if b2[0] ** 2 + b2[1] ** 2 < b1[0] ** 2 + b1[1] ** 2: b1, b2 = b2, b1
    mu = math.floor((b1[0] * b2[0] + b1[1] * b2[1]) / (b1[0] ** 2 + b1[1] ** 2) + 0.5)
    if mu == 0: break
    b2 = [b2[0] - mu * b1[0], b2[1] - mu * b1[1]]
print(f"brute force over |m|, |n| <= 20: shortest vector {f6(first)}, shortest off the x-axis {f6(second)}")
print(f"Gauss reduction: basis ({f6(b1[0])}, {f6(b1[1])}) and ({f6(b2[0])}, {f6(b2[1])}), lengths {f6(math.hypot(*b1))} and {f6(math.hypot(*b2))}")
disc = {}
for R in (10, 30):
    c = sum(1 for n in range(-R, R + 1) for m in range(-3 * R, 3 * R + 1) if (m + n * S2) ** 2 + n * n <= R * R)
    disc[R] = c
    print(f"points of H2 in the disc of radius {R}: {c}; area / determinant = pi R^2 = {math.pi * R * R:.2f}")
def unit_count(N, third):                             # points within distance 1, coefficients up to N
    c = 2 if third else 0                             # H1: the points (0, 1) and (0, -1)
    for n in range(-N, N + 1):
        x0 = -n * S2
        for m in range(math.floor(x0) - 1, math.floor(x0) + 3):
            if abs(m) <= N and (m + n * S2) ** 2 + (0 if third else n * n) <= 1: c += 1
    return c
c1 = [unit_count(N, True) for N in (10, 100, 1000)]
c2 = [unit_count(N, False) for N in (10, 100, 1000)]
print(f"points within distance 1 of 0, coefficients up to N = 10, 100, 1000: H2 {c2}, H1 {c1}")
p = (3 + 5 * S2, 5.0)
types2 = [(a, b) for a in range(3) for b in range(3) if a + b <= 2]
types3 = sum(1 for a in range(4) for b in range(4) if a + b <= 3)
print(f"closed subgroups up to coordinates: in R^2 the types (a, b) are {types2}, {len(types2)} in all; in R^3 there are {types3}")
print(f"3(1, 0) + 5(sqrt2, 1) = ({f6(p[0])}, {f6(p[1])}); new coordinates (x - sqrt2 y, y) = ({f6(p[0] - S2 * p[1])}, {f6(p[1])})")

print("part 3: compactly generated groups, split as R^a x Z^b x K")
def phi(x, y): return (x - S2 * y, frac(y))           # R^2 / <(sqrt2, 1)>  ->  R x circle
err = 0.0
for i in range(1, 1001):
    p, q = ((i * 0.37) % 7, (i * 0.53) % 5), ((i * 0.71) % 3, (i * 0.29) % 11)
    s, a, b = phi(p[0] + q[0], p[1] + q[1]), phi(*p), phi(*q)
    err = max(err, abs(s[0] - a[0] - b[0]), near(s[1] - a[1] - b[1]))
v = phi(S2, 1.0)
print(f"R^2/<(sqrt2, 1)>: phi(sqrt2, 1) = ({f6(abs(v[0]))}, {f6(v[1])}); phi(p + q) - phi(p) - phi(q) over 1000 pairs, worst {f6(err)}; a = 1, b = 0, K = circle")
print(f"nonzero reals: -8 x 0.25 = -2; logs {f6(math.log(8))} + ({f6(math.log(0.25))}) = {f6(math.log(8) + math.log(0.25))} = ln 2 = {f6(math.log(2))}; signs - x + = -; a = 1, b = 0, K = {{1, -1}}")
def split2(x):
    v = 0
    while x % 2 == 0: x, v = x // 2, v + 1
    return v, x
(v1, u1), (v2, u2), (v3, u3) = split2(12), split2(40), split2(480)
print(f"nonzero 2-adics: 12 = 2^{v1} x {u1}, 40 = 2^{v2} x {u2}, 480 = 2^{v3} x {u3}; powers add {v1} + {v2} = {v1 + v2}, units multiply {u1} x {u2} = {u1 * u2}; a = 0, b = 1, K = 2-adic units")

print("what breaks")
print(f"H1 read as a lattice: within distance 1 of 0 it has {c1[0]}, {c1[1]}, {c1[2]} points as N grows; a lattice keeps a fixed count")
dep = min(near(n * S2) for n in range(1, 1001))
print(f"(1, 0), (sqrt2, 0) read as a lattice: determinant {f6(1 * 0 - S2 * 0)}; a nonzero member of length {f6(dep)}, dense in R x 0")
L = 1
for k in range(1, 21):
    L = L * k // math.gcd(L, k)
    if k == 10: L10 = L
pp = math.prod(max(q ** e for e in range(1, 6) if q ** e <= 20) for q in (2, 3, 5, 7, 11, 13, 17, 19))
print(f"discrete Q: 1/1, ..., 1/10 make (1/{L10})Z; 1/1, ..., 1/20 make (1/{L})Z; prime powers up to 20 multiply to {pp}; 1/23 is outside: {L % 23 != 0}")
g, h = [[2, 1], [1, 1]], [[1, 1], [0, 1]]
def mul(a, b): return [[a[i][0] * b[0][j] + a[i][1] * b[1][j] for j in range(2)] for i in range(2)]
print(f"SL(2,R) read as abelian: g = {g}, trace 3, stretch 2 arccosh(3/2) = {f6(2 * math.acosh(1.5))}; gh = {mul(g, h)}, hg = {mul(h, g)}")

assert small == math.gcd(2, 3)                                       # brute force against gcd
assert all(abs(r[0] - r[1]) < 1e-12 for r in res.values())           # smallest element = smallest gap
assert all(r[3] <= 3 and r[4] <= r[2] / 2 + 1e-12 for r in res.values())  # three gaps; miss within half a gap
assert res[10][0] > res[100][0] > res[1000][0]
assert abs(first - math.hypot(*b1)) < 1e-12 and abs(second - math.hypot(*b2)) < 1e-12  # brute force against Gauss
assert all(abs(disc[R] / (math.pi * R * R) - 1) < 0.05 for R in (10, 30))
assert c2 == [3, 3, 3] and c1[0] < c1[1] < c1[2]
assert err < 1e-9 and abs(v[0]) < 1e-12 and v[1] == 0.0
assert abs(math.log(8) + math.log(0.25) - math.log(2)) < 1e-12 and (v3, u3) == (v1 + v2, u1 * u2)
assert (len(types2), types3) == (3 * 4 // 2, 4 * 5 // 2)               # count against (n + 1)(n + 2)/2
assert L == pp and L10 == 2520 and mul(g, h) != mul(h, g)
print("ALL CHECKS PASS")

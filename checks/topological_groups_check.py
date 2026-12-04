# Topological groups -- the check behind the card.  Standard library only:
# math gives sqrt, atan2, cos, sin and acosh.  Three groups are tested: GL(2,R)
# (2 by 2 tables with nonzero determinant), the 2-adic integers Z_2 kept to 12
# binary digits, and the subgroup H = Z + sqrt2 Z of the real line.
import math

def det(a): return a[0][0] * a[1][1] - a[0][1] * a[1][0]
def mul(a, b): return [[a[i][0] * b[0][j] + a[i][1] * b[1][j] for j in range(2)] for i in range(2)]
def inv(a): d = det(a); return [[a[1][1] / d, -a[0][1] / d], [-a[1][0] / d, a[0][0] / d]]
def rot(t): return [[math.cos(t), -math.sin(t)], [math.sin(t), math.cos(t)]]
def big(a): return max(abs(a[i][j]) for i in range(2) for j in range(2))
def mix(a, b, s, t): return [[s * a[i][j] + t * b[i][j] for j in range(2)] for i in range(2)]
def f6(x): return f"{x:.6f}"

state, MASK = 2026, 2**64 - 1
def rand():                                   # SplitMix64, written out; uniform in [-1, 1)
    global state
    state = (state + 0x9E3779B97F4A7C15) & MASK
    z = ((state ^ (state >> 30)) * 0xBF58476D1CE4E5B9) & MASK
    z = ((z ^ (z >> 27)) * 0x94D049BB133111EB) & MASK
    return ((z ^ (z >> 31)) >> 11) / 2.0**53 * 2.0 - 1.0

print("part 1: GL(2,R), split by the sign of the determinant")
g, m, eye = [[2.0, 1.0], [1.0, 1.0]], [[0.0, 1.0], [1.0, 0.0]], [[1.0, 0.0], [0.0, 1.0]]
print(f"g = [[2, 1], [1, 1]]: det {det(g):.0f}, trace {g[0][0] + g[1][1]:.0f}; mirror m = [[0, 1], [1, 0]]: det {det(m):.0f}")
lo, hi = 0.0, 1.0                             # road one: bisection on the straight line g -> m
for _ in range(60):
    mid = (lo + hi) / 2
    lo, hi = (mid, hi) if det(mix(g, m, 1 - mid, mid)) > 0 else (lo, mid)
print(f"straight line g -> m hits det 0 at t = {f6(lo)}; road two, 1 - 1/sqrt2 = {f6(1 - 1 / math.sqrt(2))}")
th = math.atan2(g[1][0], g[0][0])             # g = rot(th) * r, with r upper triangular
r = mul(rot(-th), g)
print(f"g = turn by {f6(th)} rad times [[{f6(r[0][0])}, {f6(r[0][1])}], [{f6(r[1][0] + 0.0)}, {f6(r[1][1])}]]")
low, sl = 9.0, 0.0
for s in range(1001):                         # unwind the turn, slide the triangle to I
    t = s / 1000
    p = mul(rot((1 - t) * th), [[(1 - t) * r[0][0] + t, (1 - t) * r[0][1]], [0.0, (1 - t) * r[1][1] + t]])
    low = min(low, det(p))
    sl = max(sl, abs(det(mix(p, p, 0.5 / math.sqrt(det(p)), 0.5 / math.sqrt(det(p)))) - 1))
print(f"path g -> I through 1001 points: smallest det {f6(low)}; rescaled to det 1, worst |det - 1| {f6(sl)}")
print(f"house example: g in SL(2,R) stretches its geodesic by 2 arccosh(3/2) = {f6(2 * math.acosh(1.5))}")
pos = agree = 0
for _ in range(2000):                         # cosets of GL+: same piece iff a^-1 b has det > 0
    a = [[rand(), rand()], [rand(), rand()]]
    b = [[rand(), rand()], [rand(), rand()]]
    pos += det(a) > 0
    agree += (det(mul(inv(a), b)) > 0) == ((det(a) > 0) == (det(b) > 0))
print(f"2000 random tables: {pos} with det > 0, {2000 - pos} with det < 0; a^-1 b in GL+ exactly when signs agree: {agree} of 2000, so 2 cosets")
e0, gi = [[1.0, -1.0], [2.0, 1.0]], inv(g)
d_inv, d_mul = big(mul(mul(gi, e0), gi)), big(mix(mul(g, e0), mul(e0, g), 1, 1))
print(f"g^-1 = [[{gi[0][0]:.0f}, {gi[0][1]:.0f}], [{gi[1][0]:.0f}, {gi[1][1]:.0f}]]; slopes from the derivative: inverse {f6(d_inv)}, square {f6(d_mul)}")
rates = []
for lab, eps in (("1e-2", 1e-2), ("1e-4", 1e-4), ("1e-6", 1e-6)):
    ge = mix(g, e0, 1, eps)
    ri, rm = big(mix(inv(ge), gi, 1, -1)) / eps, big(mix(mul(ge, ge), mul(g, g), 1, -1)) / eps
    rates.append((ri, rm))
    print(f"nudge g by {lab} * E: inverse moves {f6(ri)} * nudge, square moves {f6(rm)} * nudge")

print("part 2: the 2-adic integers Z_2, kept to 12 binary digits (4096 points)")
N, M = 12, 4096
def val(x):                                   # how many 2s divide x; 0 counts as 12
    x %= M
    if x == 0: return N
    v = 0
    while x % 2 == 0: x, v = x // 2, v + 1
    return v
counts = []
for k in (1, 2, 3, 4):
    ball = [x for x in range(M) if val(x) >= k]                # the ball |x|_2 <= 2^-k
    counts.append((M // len(ball), len({x % 2**k for x in range(M)}), 2**k))
    print(f"ball 2^{k} Z_2: {len(ball)} points, index {counts[-1][0]}; reduction mod 2^{k} takes {counts[-1][1]} values")
ball = [x for x in range(M) if val(x) >= 3]
cosets = {tuple(sorted((y + b) % M for b in ball)) for y in range(M)}
sub = all(val(a - b) >= 3 for a in ball for b in ball)
outside = [y for y in range(M) if val(y) < 3]
apart = sum(all(val(y + b) < 3 for b in ball) for y in outside)
print(f"2^3 Z_2 closed under subtraction: {'yes' if sub else 'no'}; distinct cosets {len(cosets)}")
print(f"points outside 2^3 Z_2: {len(outside)}; each one's own coset misses the ball: {apart} of {len(outside)}")
split = sum(1 for x in range(256) for y in range(x + 1, 256)    # y in x + 2^v Z_2, not in x + 2^(v+1) Z_2
            if (y - x) % 2**val(y - x) == 0 and (y - x) % 2**(val(y - x) + 1) != 0)
print(f"pairs below 256 split by the clopen ball x + 2^(v+1) Z_2, v = 2s dividing y - x: {split} of {256 * 255 // 2}")
print(f"sizes |2^j|_2 for j = 4, 8, 11: {f6(2.0**-4)}, {f6(2.0**-8)}, {f6(2.0**-11)}; smallest ball kept, 2^11 Z_2, still has {M >> 11} points")

print("part 3: the subgroup H = Z + sqrt2 Z of the real line")
s2, pell, p, q = math.sqrt(2), [], 1, 1
while q < 20000:                              # road one: Pell steps (a, b) -> (a + 2b, a + b)
    pell.append((p, q))
    p, q = p + 2 * q, p + q
shown = [(p, q) for p, q in pell if q <= 408]
print("b:             " + " ".join(f"{q:>8}" for _, q in shown))
print("|b sqrt2 - a|: " + " ".join(f"{abs(q * s2 - p):.6f}" for p, q in shown))
print("1/(a + b s2):  " + " ".join(f"{1 / (p + q * s2):.6f}" for p, q in shown))
best, records = 1.0, []                       # road two: every n up to 408, keep the records
for n in range(1, 409):
    d = abs(n * s2 - round(n * s2))
    if d < best: best, records = d, records + [n]
print(f"brute force over n = 1..408: record holders {records}, smallest gap {f6(best)}")
near = []
for rad in (0.01, 0.001, 0.0001):
    p, q = next((p, q) for p, q in pell if 1 / (p + q * s2) < rad)
    d = (1 if p * p - 2 * q * q < 0 else -1) / (p + q * s2)    # b sqrt2 - a, from Pell
    k = round(0.5 / d)
    A, B = -k * p, k * q                                       # the member A + B sqrt2 that is printed
    near.append(abs((A * A - 2 * B * B) / (A - B * s2) - 0.5))  # A + B sqrt2 rebuilt from A and B alone
    print(f"within {rad} of 1/2: {A} + ({B}) sqrt2, off by {near[-1]:.9f}")
print(f"for contrast, the closed subgroup Z: distance from 1/2 to Z = {f6(min(abs(0.5 - z) for z in range(-3, 4)))}")

print("what breaks")
print(f"Sorgenfrey line: negation pulls [0, 0.5) back to (-0.5, 0]; d/2 in [0, d) but outside it for d = 0.1, 0.01, 0.001: "
      + ", ".join("yes" if not (-0.5 < e / 2 <= 0) else "no" for e in (0.1, 0.01, 0.001)))
print(f"R/H: the cosets of 0 and 1/2 come within {near[-1]:.9f}, so no two open sets part them")
print(f"Z_2 read as discrete: the ball around 0 of size 2^-11 still holds {M >> 11} points; true Z_2 holds infinitely many")
print(f"det < 0 piece read as a subgroup: m * m = I has det {det(mul(m, m)):.0f}, back in GL+")
assert abs(lo - (1 - 1 / math.sqrt(2))) < 1e-12                       # bisection against the formula
assert abs(low - det(g)) < 1e-12           # det on the path is concave in t, so its least value is at the ends
assert abs(2 * math.acosh(1.5) - 2 * math.log((3 + math.sqrt(5)) / 2)) < 1e-12   # stretch = 2 log(top eigenvalue)
assert agree == 2000 and 900 < pos < 1100
assert abs(rates[-1][0] - d_inv) < 1e-4 and abs(rates[-1][1] - d_mul) < 1e-4  # nudges against derivatives
assert len(cosets) == M // len(ball) == 8 and sub and apart == len(outside)
assert all(i == r == t for i, r, t in counts) and split == 256 * 255 // 2   # 2-adic size against remainders
assert records == [q for _, q in shown]                                # brute force against Pell
assert all(abs(abs(q * s2 - p) - 1 / (p + q * s2)) < 1e-9 for p, q in shown)
assert all(x < rad for x, rad in zip(near, (0.01, 0.001, 0.0001)))
print("ALL CHECKS PASS")

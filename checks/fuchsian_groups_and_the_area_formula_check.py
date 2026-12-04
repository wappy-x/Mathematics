# Fuchsian groups and the area formula -- the check behind the card.  Standard library only.
# Roads to each area: the signature formula, Gauss-Bonnet on the angles, an integral, a count of tiles.
import math
from fractions import Fraction as Fr
from itertools import combinations_with_replacement as cwr

def f6(x): return f"{x:.6f}"
def pi_str(q): return f"pi*{q} = {f6(math.pi * q)}"

# ---- 1. discreteness: integer tables cannot come close to I; translations by m + n*sqrt2 can ----
small = [(a, b, c, d) for a in range(-3, 4) for b in range(-3, 4) for c in range(-3, 4) for d in range(-3, 4)
         if a * d - b * c == 1 and (a, b, c, d) not in ((1, 0, 0, 1), (-1, 0, 0, -1))]
gap = min(min((a - 1) ** 2 + b * b + c * c + (d - 1) ** 2, (a + 1) ** 2 + b * b + c * c + (d + 1) ** 2) for a, b, c, d in small)
print("SL(2,Z): elements with entries in -3..3:", len(small) + 2, " least squared distance from +-I:", gap)
assert gap == 1
def least_shift(N): return min(abs(m + n * math.sqrt(2)) for n in range(1, N + 1) for m in range(-2 * N, 2 * N))
s12, s70 = least_shift(12), least_shift(70); print("<T, T_sqrt2>: least nonzero shift, |n| <= 12:", f6(s12), " |n| <= 70:", f6(s70))
assert s70 < s12 / 5
for name, tr in (("S", 0), ("ST", 1)):
    print(f"trace {name} = {tr}: elliptic, turn {f6(2 * math.acos(tr / 2))} rad, order {round(math.pi / math.acos(tr / 2))} in PSL")

# ---- 2. the Dirichlet polygon of SL(2,Z) about p = 2i is the region F: |x| <= 1/2, |z| >= 1 ----
def cosh_d(z, w): return 1 + abs(z - w) ** 2 / (2 * z.imag * w.imag)
def act(g, z): return (g[0] * z + g[1]) / (g[2] * z + g[3])
p = 2j
gens = [g for g in small if abs(act(g, p) - p) > 1e-9]
pts = inside = bad = 0
for i in range(131):
    for j in range(200):
        z = complex(-0.9 + i * 0.0139, 0.25 + j * 0.0137)
        in_d = all(cosh_d(z, p) <= cosh_d(z, act(g, p)) for g in gens)
        in_f = abs(z.real) <= 0.5 and abs(z) >= 1
        pts += 1; inside += in_d; bad += in_d != in_f
print("Dirichlet test:", pts, "grid points,", inside, "in the polygon,", bad, "disagree with F")
assert bad == 0 and inside > 1000

# ---- 3. reading a polygon: side pairings -> vertex cycles -> cone orders, cusps, genus ----
def read(name, angles, pairs):
    n = len(angles); up = list(range(n))
    def root(v):
        while up[v] != v: v = up[v]
        return v
    for i, j in pairs:                      # side i (v_i -> v_i+1) glued to side j, reversed
        up[root(i)] = root((j + 1) % n); up[root((i + 1) % n)] = root(j)
    cyc = {}
    for v in range(n): cyc.setdefault(root(v), []).append(v)
    orders, cusps, chi_terms = [], 0, Fr(0)
    for vs in cyc.values():
        s = sum(angles[v] for v in vs)      # angle sum of the cycle, in units of pi
        if s == 0: cusps += 1; chi_terms += 1
        else: m = Fr(2) / s; assert m.denominator == 1; orders += [m.numerator] if m > 1 else []; chi_terms += 1 - 1 / m
    genus = (2 - (len(cyc) - n // 2 + 1)) // 2
    gb = Fr(n - 2) - sum(angles)            # Gauss-Bonnet, K = -1: area = (n - 2) pi - angles
    formula = 2 * (2 * genus - 2 + chi_terms)
    print(f"{name}: {n} sides, cycles {sorted(cyc.values())}, cone orders {sorted(orders)}, cusps {cusps}, genus {genus}")
    print(f"  angle sum pi*{sum(angles)}, bracket {formula / 2}; area by Gauss-Bonnet {pi_str(gb)}; by the formula {pi_str(formula)}")
    assert gb == formula
    return gb
a_mod = read("modular F", [Fr(0), Fr(1, 3), Fr(1), Fr(1, 3)], [(0, 3), (1, 2)])
a_kite = read("(2,3,7) kite", [Fr(2, 7), Fr(1, 2), Fr(2, 3), Fr(1, 2)], [(0, 3), (1, 2)])
a_oct = read("genus-2 octagon", [Fr(1, 4)] * 8, [(0, 2), (1, 3), (4, 6), (5, 7)])

# ---- 4. the same areas by integrating dx dy / y^2 (half-plane) and 4 dA / (1 - |z|^2)^2 (disc) ----
def simpson(f, a, b, n):
    h = (b - a) / n
    return h / 3 * sum((1 if k in (0, n) else 4 if k % 2 else 2) * f(a + k * h) for k in range(n + 1))
for n in (4, 40):
    print(f"F by integral of 1/sqrt(1 - x^2), {n} steps:", f6(simpson(lambda x: 1 / math.sqrt(1 - x * x), -0.5, 0.5, n)))
def triangle(A, C, n):  # angle A at 0, right angle on the real axis, angle C on the ray at angle A
    rB = math.tanh(math.acosh(math.cos(C) / math.sin(A)) / 2)
    c0 = (1 + rB * rB) / (2 * rB); R0 = math.sqrt(c0 * c0 - 1)
    rho = lambda t: c0 * math.cos(t) - math.sqrt((c0 * math.cos(t)) ** 2 - 1)
    area = simpson(lambda t: 2 * rho(t) ** 2 / (1 - rho(t) ** 2), 0, A, n)
    Cz = rho(A) * complex(math.cos(A), math.sin(A)); t = 1j * (Cz - c0)
    t = t if (t * complex(math.cos(A), -math.sin(A))).imag < 0 else -t
    u = -Cz / abs(Cz); ang = math.acos((u.real * t.real + u.imag * t.imag) / abs(t))
    return area, ang, rB, abs(Cz), c0, R0
for n in (20, 400):
    k, angC = triangle(math.pi / 7, math.pi / 3, n)[:2]
    o = triangle(math.pi / 8, math.pi / 8, n)[0]
    print(f"{n} steps: kite = 2 triangles {f6(2 * k)}, octagon = 16 triangles {f6(16 * o)}, angle at C {f6(math.degrees(angC))} deg")
assert abs(2 * k - math.pi * a_kite) < 1e-8 and abs(16 * o - math.pi * a_oct) < 1e-6 and abs(angC - math.pi / 3) < 1e-9
_, _, rB, rC, c0, R0 = triangle(math.pi / 7, math.pi / 3, 200)
print("figure, rB", f6(rB), "rC", f6(rC), "arc centre", f6(c0), "arc radius", f6(R0))

# ---- 5. counting tiles: #{g in SL(2,Z): a^2+b^2+c^2+d^2 <= X} against the ball's area 2 pi (X/2 - 1) ----
def egcd(a, c):  # (u, v) with a u + c v = gcd(a, c)
    if c == 0: return (1 if a > 0 else -1), 0
    u, v = egcd(c, a % c); return v, u - (a // c) * v
def count(X):
    tot = 0
    for a in range(-math.isqrt(X), math.isqrt(X) + 1):
        for c in range(-math.isqrt(X - a * a), math.isqrt(X - a * a) + 1):
            if math.gcd(a, c) != 1: continue
            d0, b0 = egcd(a, c); b0 = -b0           # a d0 - b0 c = 1
            q = a * a + c * c; k0 = -((a * b0 + c * d0) // q)
            for sgn in (1, -1):
                k = k0 if sgn == 1 else k0 - 1
                while (b0 + k * a) ** 2 + (d0 + k * c) ** 2 + q <= X: tot += 1; k += sgn
    return tot
for X in (3000, 30000):
    N = count(X)
    print(f"X = {X}: {N} elements; area per tile 2 pi (X - 2) / N = {f6(2 * math.pi * (X - 2) / N)}")
assert abs(2 * math.pi * (X - 2) / N - math.pi / 3) < 0.001

# ---- 6. Hurwitz: the least positive 2g - 2 + sum(1 - 1/m) over signatures (0 = cusp) ----
sigs = [(2 * g - 2 + sum(Fr(1) if m == 0 else 1 - Fr(1, m) for m in t), g, t)
        for g in range(3) for r in range(5) for t in cwr(list(range(2, 44)) + [0], r)]
best = []
for v, g, t in sorted((s for s in sigs if s[0] > 0), key=lambda s: s[0]):
    if not best or v != best[-1][0]: best.append((v, g, t))
for v, g, t in best[:3]:
    print(f"signature ({g}; {', '.join('inf' if m == 0 else str(m) for m in t)}): bracket {v}, area {pi_str(2 * v)}")
assert best[0][0] == Fr(1, 42) and (best[0][1], best[0][2]) == (0, (2, 3, 7))
print("Hurwitz bound 84(g-1) for g = 2, 3, 7:", [84 * (g - 1) for g in (2, 3, 7)], "; genus 3: area 8 pi / (pi/21) =", 2 * (2 * 3 - 2) / a_kite)

# ---- 7. Klein's quartic: PSL(2,7) is a (2,3,7) quotient of order 168; Gamma(7) has 24 cusps, genus 3 ----
def mul(x, y): return tuple(sum(x[2 * i + k] * y[2 * k + j] for k in range(2)) % 7 for i in range(2) for j in range(2))
def norm(x): return min(x, tuple((-e) % 7 for e in x))
sl = [x for x in ((a, b, c, d) for a in range(7) for b in range(7) for c in range(7) for d in range(7)) if (x[0] * x[3] - x[1] * x[2]) % 7 == 1]
def order(x): return next(k for k in range(1, 9) if norm(power(x, k)) == (1, 0, 0, 1))
def power(x, k): return x if k == 1 else mul(power(x, k - 1), x)
x, y = (0, 6, 1, 0), (0, 6, 1, 1)
seen, todo = {(1, 0, 0, 1)}, [(1, 0, 0, 1)]
while todo:
    e = todo.pop()
    for w in (norm(mul(e, h)) for h in (x, y)):
        if w not in seen: seen.add(w); todo.append(w)
cusps7 = len({norm((u, v, 0, 0)) for u in range(7) for v in range(7) if (u, v) != (0, 0)})
g7 = (Fr(len(seen), 6) - cusps7 + 2) / 2
print(f"SL(2,7): {len(sl)} tables, PSL(2,7): {len(sl) // 2}; orders x {order(x)}, y {order(y)}, xy {order(mul(x, y))}; <x, y> has {len(seen)}")
print(f"Gamma(7): index {len(seen)}, area {pi_str(Fr(len(seen), 3))}, cusps {cusps7}, genus {g7}")
assert len(seen) == len(sl) // 2 == 84 * (3 - 1) and (order(x), order(y), order(mul(x, y))) == (2, 3, 7) and g7 == 3
gam2 = sum(1 for a in range(2) for b in range(2) for c in range(2) for d in range(2) if (a * d - b * c) % 2 == 1)
print(f"Gamma(2): index {gam2}, area {pi_str(gam2 * a_mod)}, signature (0; inf, inf, inf) gives {pi_str(Fr(2) * (-2 + 3))}")
assert gam2 * a_mod == 2 * (-2 + 3)
# ---- what breaks ----
print("drop the cusp:", pi_str(2 * (-2 + Fr(1, 2) + Fr(2, 3))), "; 1/m for 1 - 1/m:", pi_str(2 * (-2 + Fr(1, 2) + Fr(1, 3) + Fr(1, 7))))
print("one corner pi/3 read as order 6:", pi_str(2 * (-2 + Fr(1, 2) + Fr(5, 6) + 1)), "; Hurwitz at genus 1: 84(1-1) =", 84 * (1 - 1))
print("ALL CHECKS PASS")

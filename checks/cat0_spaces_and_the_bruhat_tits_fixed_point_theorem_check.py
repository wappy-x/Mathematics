# CAT(0) spaces and the Bruhat-Tits fixed point -- the check behind the card.
# Standard library only: every distance, midpoint and centre is computed here.
import math

def cn_gap(dxm, dxy, dxz, dyz):        # right side minus left side of the CN inequality
    return dxy ** 2 / 2 + dxz ** 2 / 2 - dyz ** 2 / 4 - dxm ** 2

# 1. A tripod in a metric tree: legs 1, 2, 3 units from the centre o.
LEGS = [1.0, 2.0, 3.0]
def tree_d(p, q):                      # a point is (leg, distance from o)
    return abs(p[1] - q[1]) if p[0] == q[0] else p[1] + q[1]
def on_side(i, j, s):                  # the point s along the side from corner i to corner j
    return (i, LEGS[i] - s) if s <= LEGS[i] else (j, s - LEGS[i])
a, b, c = LEGS[1] + LEGS[2], LEGS[0] + LEGS[2], LEGS[0] + LEGS[1]
rx = (c * c + b * b - a * a) / (2 * c)
FLAT = [(0.0, 0.0), (c, 0.0), (rx, math.sqrt(b * b - rx * rx))]   # comparison triangle
pts = []
for i, j, L in [(0, 1, c), (1, 2, a), (0, 2, b)]:
    for k in range(int(L * 4) + 1):
        s = k / 4
        fx = FLAT[i][0] + s / L * (FLAT[j][0] - FLAT[i][0])
        fy = FLAT[i][1] + s / L * (FLAT[j][1] - FLAT[i][1])
        pts.append((on_side(i, j, s), (fx, fy)))
gaps = [math.dist(p[1], q[1]) - tree_d(p[0], q[0]) for p in pts for q in pts]
tree_med = tree_d((0, LEGS[0]), on_side(1, 2, a / 2))
flat_med = math.sqrt(b * b / 2 + c * c / 2 - a * a / 4)
print(f"tripod legs {LEGS[0]:.0f}, {LEGS[1]:.0f}, {LEGS[2]:.0f}: sides {c:.0f}, {b:.0f}, {a:.0f}; comparison triangle corner ({rx:.0f}, {FLAT[2][1]:.0f})")
print(f"tree median {tree_med:.6f} vs flat median {flat_med:.6f}; CN: {tree_med ** 2:.6f} <= {tree_med ** 2 + cn_gap(tree_med, c, b, a):.6f}")
print(f"pairs of points tested {len(gaps)}, violations {sum(g < -1e-12 for g in gaps)}, "
      f"largest room {max(gaps):.6f}")

# 2. Hyperbolic plane: equilateral triangle, side 2, three roads to its median.
def hp_cosh(z, w):                     # cosh of half-plane distance, z = (x, y), y > 0
    return 1 + ((z[0] - w[0]) ** 2 + (z[1] - w[1]) ** 2) / (2 * z[1] * w[1])
def hp_d(z, w):
    return math.acosh(hp_cosh(z, w))
med_a = math.acosh((math.cosh(2) + math.cosh(2)) / (2 * math.cosh(1)))  # road A
E, lo, hi = math.e, 1e-9, math.pi / 2  # road B: corners i and i e^2, third corner on |z| = e
for _ in range(200):
    mid = (lo + hi) / 2
    lo, hi = (mid, hi) if hp_d((E * math.cos(mid), E * math.sin(mid)), (0, 1)) > 2 else (lo, mid)
xc = (E * math.cos(lo), E * math.sin(lo))
med_b = hp_d(xc, (0, E))
R = math.acosh(math.sqrt((math.cosh(2) + 0.5) / 1.5))      # road C: centre to corner
r = math.acosh(math.cosh(R) / math.cosh(1))                 # centre to side midpoint
med_c, ang = R + r, math.acos((math.cosh(2) ** 2 - math.cosh(2)) / math.sinh(2) ** 2)  # ang: corner angle
print(f"hyperbolic median: law of cosines {med_a:.6f}, half-plane coordinates {med_b:.6f}, "
      f"centre {R:.6f} + {r:.6f} = {med_c:.6f}")
print(f"flat median sqrt 3 = {math.sqrt(3):.6f}; CN: {med_a ** 2:.6f} <= {2 + 2 - 1:.6f}; corner angle {math.degrees(ang):.2f} deg, flat triangle with base 2 and those base angles: median {math.tan(ang):.6f}")
print(f"third corner in the half-plane ({xc[0]:.6f}, {xc[1]:.6f}); cosh 2 = {math.cosh(2):.6f}, "
      f"cosh 1 = {math.cosh(1):.6f}, ratio {math.cosh(2) / math.cosh(1):.6f}")
vr, mr = math.tanh(R / 2), math.tanh(r / 2)
D = (1 + vr * vr) / vr
print(f"figure, disc corner radius {vr:.6f}, side midpoint radius {mr:.6f}, "
      f"side arc centre {D:.6f}, arc radius {math.sqrt(D * D - 1):.6f}")

# 3. Covariance matrices A, B, C (percent squared), affine-invariant distance.
A, B, C = (16, 2, 4), (36, 9, 9), (9, -3, 9)        # (top-left, off-diagonal, bottom-right)
det = lambda P: P[0] * P[2] - P[1] ** 2
def spd_d(P, Q):                       # sqrt of the sum of log^2 of the eigenvalues of P^-1 Q
    tr = (P[0] * Q[2] + P[2] * Q[0] - 2 * P[1] * Q[1]) / det(P)
    disc = math.sqrt(tr * tr / 4 - det(Q) / det(P))
    return math.hypot(math.log(tr / 2 + disc), math.log(tr / 2 - disc))
sa, sb = math.sqrt(det(A)), math.sqrt(det(B))
S = tuple(sb * p + sa * q for p, q in zip(A, B))
M = tuple(t * math.sqrt(sa * sb / det(S)) for t in S)        # A # B, the 2-by-2 formula
print(f"midpoint of A and B: [[{M[0]:.4f}, {M[1]:.4f}], [{M[1]:.4f}, {M[2]:.4f}]]; "
      f"d(A, M) {spd_d(A, M):.6f}, d(M, B) {spd_d(M, B):.6f}, d(A, B) {spd_d(A, B):.6f}")
spd_gap = cn_gap(spd_d(C, M), spd_d(C, A), spd_d(C, B), spd_d(A, B))
print(f"CN at C: {spd_d(C, M) ** 2:.6f} <= {spd_d(C, M) ** 2 + spd_gap:.6f}")

# 4. Fixed points.  Quarter turn of the 4-regular tree, centre o, to depth 3.
V = [()] + [(i,) for i in range(4)]
V += [v + (k,) for v in V[1:] for k in range(3)]
V += [v + (k,) for v in V[5:] for k in range(3)]
def vd(u, v):
    n = 0
    while n < min(len(u), len(v)) and u[n] == v[n]: n += 1
    return len(u) + len(v) - 2 * n
turn = lambda v: v if not v else ((v[0] + 1) % 4,) + v[1:]
cands = [(v, 0.0) for v in V] + [(v, 0.5) for v in V if v]  # vertices, edge midpoints
def pd(p, w):                          # (v, h): h along the edge from v towards o
    return vd(p[0], w) if p[1] == 0 else min(vd(p[0], w), vd(p[0][:-1], w)) + 0.5
orbit = [(0, 1), (1, 1), (2, 1), (3, 1)]
rad = {p: max(pd(p, w) for w in orbit) for p in cands}
best = min(rad.values())
centres = [p for p in cands if rad[p] == best]
fixed = [(v, 0.0) for v in V if turn(v) == v]
name = lambda p: "o" + "".join(f"-{k}" for k in p[0]) + (" (edge midpoint)" if p[1] else "")
print(f"tree: {len(V)} vertices, orbit of {name((orbit[0], 0))} has {len(orbit)} points; smallest radius "
      f"{best:.1f} at {', '.join(map(name, centres))}; fixed by the turn: {', '.join(map(name, fixed))}")
crad = {t / 2: max(min(abs(t / 2 - k), 4 - abs(t / 2 - k)) for k in range(4)) for t in range(8)}
cbest = min(crad.values())
print(f"4-cycle, quarter turn: smallest radius {cbest:.1f} at {', '.join(f'{t:.1f}' for t in crad if crad[t] == cbest)}")
# Modular group: S z = -1/z and g = ST, z -> -1/(z + 1), acting on the half-plane.
def mob(z, m):                         # m = (a, b, c, d): z -> (a z + b) / (c z + d)
    nr, ni = m[0] * z[0] + m[1], m[0] * z[1]
    dr, di = m[2] * z[0] + m[3], m[2] * z[1]
    q = dr * dr + di * di
    return ((nr * dr + ni * di) / q, (ni * dr - nr * di) / q)
G, so = (0, -1, 1, 1), mob((0, 2), (0, -1, 1, 0))   # G is ST; so is S applied to 2i
print(f"S: orbit of 2i is 2i and ({so[0]:.6f}, {so[1]:.6f}); midpoint height {math.sqrt(2 * so[1]):.6f}, radius {hp_d((0, 2), (0, 1)):.6f}")
orb = [(0.0, 2.0), mob((0.0, 2.0), G), mob(mob((0.0, 2.0), G), G)]
rho = (-0.5, math.sqrt(3) / 2)                 # road A: z^2 + z + 1 = 0
def klein_to_hp(u, v):
    k = 1 + math.sqrt(max(0.0, 1 - u * u - v * v))
    p, q = u / k, v / k
    Dn = (1 - p) ** 2 + q * q
    return (-2 * q / Dn, (1 - p * p - q * q) / Dn)
f = lambda u, v: max(hp_cosh(klein_to_hp(u, v), w) for w in orb)
def tern(fn, lo, hi):                  # minimum of a one-dip function on [lo, hi]
    for _ in range(100):
        m1, m2 = lo + (hi - lo) / 3, hi - (hi - lo) / 3
        lo, hi = (lo, m2) if fn(m1) < fn(m2) else (m1, hi)
    return (lo + hi) / 2
inner = lambda u: tern(lambda v: f(u, v), -0.999999 * math.sqrt(1 - u * u), 0.999999 * math.sqrt(1 - u * u))
u0 = tern(lambda u: f(u, inner(u)), -0.999999, 0.999999)
cen = klein_to_hp(u0, inner(u0))       # road B: centre of the smallest ball round the orbit
avg = (sum(z[0] for z in orb) / 3, sum(z[1] for z in orb) / 3)
print("ST orbit of 2i: " + ", ".join(f"({z[0]:.6f}, {z[1]:.6f})" for z in orb))
print(f"fixed point from z^2 + z + 1 = 0: ({rho[0]:.6f}, {rho[1]:.6f}); smallest ball centre ({cen[0]:.6f}, {cen[1]:.6f}), radius {hp_d(cen, orb[0]):.6f}")
print(f"coordinate average ({avg[0]:.6f}, {avg[1]:.6f}) is {hp_d(avg, rho):.6f} from the fixed point and moves {hp_d(avg, mob(avg, G)):.6f}")
print(f"T: z -> z + 1 moves i by {', '.join(f'{hp_d((0, 1), (n, 1)):.6f}' for n in (1, 10, 100))} after 1, 10, 100 steps")
arc = lambda u, v: 6371.0 * math.acos(max(-1.0, min(1.0, sum(p * q for p, q in zip(u, v)))))
NP, SP, Y, Z, MYZ = (0, 0, 1), (0, 0, -1), (1, 0, 0), (0, 1, 0), (0.5 ** 0.5, 0.5 ** 0.5, 0)
side, gmed = arc(Y, Z), arc(NP, MYZ)
glob_gap = cn_gap(gmed, side, side, side)
print(f"globe, pole and two equator points 90 deg apart: side {side:.2f} km, median {gmed:.2f} km, "
      f"flat median {math.sqrt(0.75 * side ** 2):.2f} km")
print(f"antipodal map: north pole {arc(NP, Y):.2f} km and south pole {arc(SP, Y):.2f} km from (0 E); "
      f"{arc(NP, Z):.2f} and {arc(SP, Z):.2f} km from (90 E)")

assert max(abs(med_a - med_b), abs(med_a - med_c), abs(math.tan(ang) - math.tanh(med_a) / math.sinh(1))) < 1e-9  # three roads; tan(angle) from the half triangle
assert med_a < math.sqrt(3) and tree_med < flat_med                  # thinner than flat
assert min(gaps) > -1e-12 and glob_gap < 0                          # tree holds; globe fails
assert abs(D - math.sqrt(D * D - 1) - mr) < 1e-12                    # arc passes the side midpoint
assert abs(spd_d(A, M) - spd_d(A, B) / 2) < 1e-9 and spd_gap > 0
assert centres == fixed == [((), 0.0)] and best == 2                 # tree: centre = fixed vertex
assert math.dist(cen, rho) < 1e-6 and hp_d(cen, mob(cen, G)) < 1e-6  # half-plane: centre = fixed
print("ALL CHECKS PASS")

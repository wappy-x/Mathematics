# Weyl's character formula, proved -- the check behind the card.  Standard
# library only.  SU(2): the integration formula's weight (2/pi) sin^2 t against
# random points on the whole group (the unit 3-sphere).  SU(3): characters on
# its torus with weight |Delta|^2 / 6.  U(3): Weyl's ratio of alternating sums
# against Schur polynomials counted by tableaux.  The denominator identity.
from math import sin, cos, acos, pi, sqrt

def f6(x):
    s = f"{x:.6f}"
    return "0.000000" if s == "-0.000000" else s

def chi(n, t):                       # spin-n/2 character from its n + 1 weights
    return sum(cos((n - 2 * k) * t) for k in range(n + 1))

M = 64                               # trapezoid points on [0, 2 pi): exact for these waves
TS = [2 * pi * j / M for j in range(M)]
def su2(f, weight=True):             # integral over SU(2) of a class function f(t)
    if weight:                       # (1/|W|) (1/2pi) int |Delta|^2 f, |Delta|^2 = 4 sin^2 t
        return sum(4 * sin(t) ** 2 * f(t) for t in TS) / M / 2
    return sum(f(t) for t in TS) / M # the flat torus average: the usual mistake

print(f"spin 1 at t = 1 rad: weights 1 + 2 cos 2 = {f6(chi(2, 1.0))}, Weyl ratio sin 3 / sin 1 = {f6(sin(3.0) / sin(1.0))}")
for n in range(6):
    for t in (0.3, 1.0, 2.5):
        assert abs(chi(n, t) - sin((n + 1) * t) / sin(t)) < 1e-12   # two roads, one character
for m in range(4):
    row = [su2(lambda t: chi(m, t) * chi(n, t)) for n in range(4)]
    print(f"<chi_{m}, chi_n> for n = 0..3, weight (2/pi) sin^2 t: " + ", ".join(f6(g) for g in row))
    assert all(abs(row[n] - (m == n)) < 1e-12 for n in range(4))
flat, no_w = su2(lambda t: chi(2, t) ** 2, False), 2 * su2(lambda t: chi(2, t) ** 2)
print(f"spin 1 norm, flat weight 1/pi: {f6(flat)}; |Delta|^2 without the 1/|W|: {f6(no_w)}")
print(f"four spin-1/2 particles, integral of (2 cos t)^4: {f6(su2(lambda t: chi(1, t) ** 4))} spin-0 states")

state = 2026                         # SplitMix64, seed 2026: uniform points in the 4-ball
def unit():
    global state
    state = (state + 0x9E3779B97F4A7C15) & 0xFFFFFFFFFFFFFFFF
    z = ((state ^ (state >> 30)) * 0xBF58476D1CE4E5B9) & 0xFFFFFFFFFFFFFFFF
    z = ((z ^ (z >> 27)) * 0x94D049BB133111EB) & 0xFFFFFFFFFFFFFFFF
    return 2 * ((z ^ (z >> 31)) >> 11) * 2.0 ** -53 - 1
N, got, s1, s2, low, bins = 200000, 0, 0.0, 0.0, 0, [0] * 12
while got < N:                       # a unit quaternion = a member of SU(2); Haar = round volume
    x = [unit() for _ in range(4)]
    r2 = sum(v * v for v in x)
    if r2 > 1 or r2 < 1e-12:
        continue
    got += 1
    c2 = x[0] * x[0] / r2            # cos^2 t, where t is the rotation angle
    v = (4 * c2 - 1) ** 2            # chi_2 = 1 + 2 cos 2t = 4 cos^2 t - 1
    s1, s2 = s1 + v, s2 + v * v
    low += x[0] > 0 and 2 * c2 >= 1  # t < 45 degrees
    bins[min(11, int(acos(x[0] / sqrt(r2)) / (pi / 12)))] += 1
mean, se = s1 / N, sqrt((s2 / N - (s1 / N) ** 2) / N)
p, exact = low / N, 0.25 - 1 / (2 * pi)
print(f"Monte Carlo, {N} random members of SU(2): mean chi_2^2 = {f6(mean)} (standard error {f6(se)})")
print(f"P(angle < 45 deg): Monte Carlo {f6(p)}, Weyl weight 1/4 - 1/(2 pi) = {f6(exact)}")
print(f"a fair random turn of space is under 90 deg: 2 x {f6(exact)} = {f6(2 * exact)}; a flat angle says 0.500000")
assert abs(mean - 1) < 4 * se and abs(p - exact) < 4 * sqrt(exact * (1 - exact) / N)
print("chart, Weyl weight (2/pi) sin^2 t: " + ", ".join(f"{2 / pi * sin((k + 0.5) * pi / 12) ** 2:.3f}" for k in range(12)))
print("chart, Monte Carlo density:        " + ", ".join(f"{b / N / (pi / 12):.3f}" for b in bins))
print(f"chart, flat weight 1/pi:           {1 / pi:.3f}")

G = 24                               # SU(3) torus grid, t3 = -t1 - t2
def su3(f, weight=True):
    tot = 0.0
    for j in range(G):
        for k in range(G):
            a = (2 * pi * j / G, 2 * pi * k / G, -2 * pi * (j + k) / G)
            d = [a[0] - a[1], a[0] - a[2], a[1] - a[2]]
            w = (2 - 2 * cos(d[0])) * (2 - 2 * cos(d[1])) * (2 - 2 * cos(d[2])) / 6
            tot += f(a, d) * (w if weight else 1)
    return tot / G / G
c8 = lambda a, d: 2 + 2 * sum(cos(e) for e in d)             # the 8 from its 8 weights
cs, sn = lambda a: sum(cos(e) for e in a), lambda a: sum(sin(e) for e in a)
vol, n3, n8 = su3(lambda a, d: 1), su3(lambda a, d: cs(a) ** 2 + sn(a) ** 2), su3(lambda a, d: c8(a, d) ** 2)
x81, fl8 = su3(c8), su3(lambda a, d: c8(a, d) ** 2, False)
sq3 = su3(lambda a, d: cs(a) ** 2 - sn(a) ** 2)             # real part of chi_3^2
cube = su3(lambda a, d: cs(a) ** 3 - 3 * cs(a) * sn(a) ** 2) # real part of chi_3^3
print(f"SU(3), weight |Delta|^2/6: volume {f6(vol)}, <3,3> {f6(n3)}, <8,8> {f6(n8)}, <8,1> {f6(x81)}")
print(f"SU(3), flat torus average of chi_8^2: {f6(fl8)}; multiplicities squared 6 x 1 + 2^2 = {6 + 2 ** 2}")
print(f"colourless states: 3 x 3bar {f6(n3)}, 3 x 3 {f6(sq3)}, 3 x 3 x 3 {f6(cube)}")
for got_, want in ((vol, 1), (n3, 1), (n8, 1), (x81, 0), (fl8, 10), (sq3, 0), (cube, 1)):
    assert abs(got_ - want) < 1e-9

def perms(n):                        # every reordering of 0..n-1, with its sign
    if n == 1:
        return [([0], 1)]
    return [(p[:i] + [n - 1] + p[i:], s * (-1) ** (n - 1 - i)) for p, s in perms(n - 1) for i in range(n)]
def alt(e, z):                       # alternating sum over S_n: det[z_i^(e_j)]
    tot = 0
    for p, s in perms(len(z)):
        for i in range(len(z)):
            s *= z[i] ** e[p[i]]
        tot += s
    return tot
def tableaux(lam, z, fill=None, i=0): # semistandard tableaux: (sum of z^content, count)
    fill = {} if fill is None else fill
    cells = [(r, c) for r in range(len(lam)) for c in range(lam[r])]
    if i == len(cells):
        out = 1
        for v in fill.values():
            out *= z[v]
        return out, 1
    r, c = cells[i]
    tot = (0, 0)
    for v in range(max(fill.get((r, c - 1), 0), fill.get((r - 1, c), -1) + 1), len(z)):
        s, k = tableaux(lam, z, {**fill, (r, c): v}, i + 1)
        tot = (tot[0] + s, tot[1] + k)
    return tot

z = (1, 2, 3)
prev = [1, 6, 11, 25, 60, 85, 90, 239, 444, 575]             # 23-08-04's column
for i, (a, b) in enumerate([(a, s - a) for s in range(4) for a in range(s, -1, -1)]):
    lam = (a + b, b, 0)
    ratio = alt([lam[j] + 2 - j for j in range(3)], z) // alt([2, 1, 0], z)
    val, cnt = tableaux(lam, z)
    print(f"U(3) {lam} = SU(3) ({a}, {b}): {cnt} tableaux; at (1, 2, 3): tableaux {val}, Weyl ratio {ratio}")
    assert val == ratio == prev[i] and 2 * cnt == (a + 1) * (b + 1) * (a + b + 2)
by_weights = 2 * 6 + sum(z[i] * 6 // z[j] for i in range(3) for j in range(3) if i != j)
print(f"the 8 at (1, 2, 3) from its weights: (2 + sum z_i/z_j) x det = {by_weights // 6} x 6 = {by_weights}")
assert by_weights == 60
for zz in ((1, 2, 3), (1, 2, 3, 4), (2, 3, 5, 7)):
    prod = 1
    for i in range(len(zz)):
        for j in range(i + 1, len(zz)):
            prod *= zz[i] - zz[j]
    a_rho = alt(list(range(len(zz) - 1, -1, -1)), zz)
    print(f"denominator identity at {zz}: sum over {len(perms(len(zz)))} reorderings {a_rho}, product {prod}")
    assert a_rho == prod
rot, o2 = 0.0, 0.0                   # trivial against det on O(2): rotations, then reflections
for t in TS:
    d_rot = cos(t) * cos(t) + sin(t) * sin(t)              # det [[c, -s], [s, c]]
    d_ref = -cos(t) * cos(t) - sin(t) * sin(t)             # det [[c, s], [s, -c]]
    rot, o2 = rot + d_rot / M, o2 + (d_rot + d_ref) / M / 2
print(f"O(2), not connected: <trivial, det> from rotations alone {f6(rot)}, over all of O(2) {f6(o2)}")
assert abs(rot - 1) < 1e-12 and abs(o2) < 1e-12
print(f"mistake, dropping rho for spin 1: sin 2t / sin t at t -> 0 gives {f6(chi(1, 0))} states, not {f6(chi(2, 0))}")
print("ALL CHECKS PASS")

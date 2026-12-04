# Kleinian and Schottky groups -- the check behind the card.  Standard library only.
# a(z) = (2z+3)/(z+2) pairs the circles |z+2| = 1 and |z-2| = 1; b(z) = (2z+3i)/(-iz+2)
# pairs |z+2i| = 1 and |z-2i| = 1.  Roads: exact matrices counted by breadth-first search
# against the reduced-word count; ping-pong images of 0; nested discs from a circle formula
# against fixed points from a quadratic; the figure-eight volume by two integrals.
import math

def cmul(p, q): return (p[0] * q[0] - p[1] * q[1], p[0] * q[1] + p[1] * q[0])
def cadd(p, q): return (p[0] + q[0], p[1] + q[1])
def cdiv(p, q):
    d = q[0] * q[0] + q[1] * q[1]
    return ((p[0] * q[0] + p[1] * q[1]) / d, (p[1] * q[0] - p[0] * q[1]) / d)
def mmul(m, n):                          # 2-by-2 complex matrices, stored row by row
    return (cadd(cmul(m[0], n[0]), cmul(m[1], n[2])), cadd(cmul(m[0], n[1]), cmul(m[1], n[3])),
            cadd(cmul(m[2], n[0]), cmul(m[3], n[2])), cadd(cmul(m[2], n[1]), cmul(m[3], n[3])))
def neg(m): return tuple((-x[0], -x[1]) for x in m)
def mob(m, z):                           # the Mobius map; None is the point at infinity
    if z is None: return None if m[2] == (0, 0) else cdiv(m[0], m[2])
    den = cadd(cmul(m[2], z), m[3])
    return None if den == (0, 0) else cdiv(cadd(cmul(m[0], z), m[1]), den)
def fz(z): return "inf" if z is None else f"{z[0] + 0.0:.6f}{z[1] + 0.0:+.6f}i"
def yn(c): return "yes" if c else "no"
L = "aAbB"                               # A and B are the inverses of a and b
INV = {"a": "A", "A": "a", "b": "B", "B": "b"}
G = {"a": ((2, 0), (3, 0), (1, 0), (2, 0)), "A": ((2, 0), (-3, 0), (-1, 0), (2, 0)),
     "b": ((2, 0), (0, 3), (0, -1), (2, 0)), "B": ((2, 0), (0, -3), (0, 1), (2, 0))}
CEN = {"a": (2, 0), "A": (-2, 0), "b": (0, 2), "B": (0, -2)}   # disc x maps the outside of disc X into
I2 = ((1, 0), (0, 0), (0, 0), (1, 0))
for x in "ab":
    print(f"det {x} = {fz(cadd(cmul(G[x][0], G[x][3]), neg((cmul(G[x][1], G[x][2]),))[0]))}, trace {x} = {fz(cadd(G[x][0], G[x][3]))}")
for x, pts in [("a", [(-1, 0), (-3, 0), (-2, 1), (-2, 0), None]), ("b", [(0, -1), (0, -3), (1, -2), (0, -2), None])]:
    print(f"{x}: " + ", ".join(f"{fz(z)} -> {fz(mob(G[x], z))}" for z in pts))
print(f"a(-1.5) = {fz(mob(G['a'], (-1.5, 0)))}: inside |z+2| = 1 goes outside |z-2| = 1")
print(f"fixed points of a: +-sqrt 3 = +-{math.sqrt(3):.6f}, multipliers 1/(z+2)^2 = "
      f"{1 / (2 + math.sqrt(3)) ** 2:.6f} and {1 / (2 - math.sqrt(3)) ** 2:.6f}")
# road 1: distinct group elements by breadth-first search on exact matrices (up to sign)
key = lambda m: max(m, neg(m))
seen, front, spheres = {key(I2)}, [I2], []
for n in range(1, 9):
    new = []
    for g in front:
        for x in L:
            h = mmul(g, G[x])
            if key(h) not in seen:
                seen.add(key(h)); new.append(h)
    front = new; spheres.append(len(new))
print("distinct maps of word length n = 1..8: " + ", ".join(map(str, spheres)))
print(f"  formula 4 x 3^(n-1): {yn(spheres == [4 * 3 ** (n - 1) for n in range(1, 9)])}; "
      f"strings of length 8: {4 ** 8}, group elements: {spheres[7]}")
# road 2: ping-pong -- every reduced word sends 0 into the disc of its first letter
words = list(L); allw = list(words)
for n in range(2, 7):
    words = [x + w for w in words for x in L if x != INV[w[0]]]
    allw += words
def act(w, z): return mob(G[w[0]], z if len(w) == 1 else act(w[1:], z))
ping = all(math.hypot(act(w, (0, 0))[0] - CEN[w[0]][0], act(w, (0, 0))[1] - CEN[w[0]][1]) < 1 for w in allw)
print(f"ping-pong: {len(allw)} reduced words of length 1..6 send 0 into their first letter's disc: {yn(ping)}")
print(f"  abAB(0) = {fz(act('abAB', (0, 0)))}, a(0) = {fz(act('a', (0, 0)))}")
# nested discs D_xw = x(D_w): image circle of |z-c| = r under a map of determinant 1
def disc(m, d):
    c, r = (d[0], d[1]), d[2]
    t = cadd(cmul(m[2], c), m[3])
    den = t[0] * t[0] + t[1] * t[1] - (m[2][0] ** 2 + m[2][1] ** 2) * r * r
    num = cadd(cmul(cadd(cmul(m[0], c), m[1]), (t[0], -t[1])), cmul(cmul(m[0], (m[2][0], -m[2][1])), (-r * r, 0)))
    return (num[0] / den, num[1] / den, r / abs(den))
lev = [{x: (float(CEN[x][0]), float(CEN[x][1]), 1.0) for x in L}]
for n in range(2, 9):
    lev.append({x + w: disc(G[x], d) for w, d in lev[-1].items() for x in L if x != INV[w[0]]})
inside = lambda d, e: math.hypot(d[0] - e[0], d[1] - e[1]) + d[2] < e[2]
nest = all(inside(d, lev[n - 1][w[:-1]]) for n in range(1, 8) for w, d in lev[n].items())
apart = all(math.hypot(d[0] - e[0], d[1] - e[1]) > d[2] + e[2] for n in range(4)
            for i, d in enumerate(lev[n].values()) for j, e in enumerate(lev[n].values()) if i < j)
print("level n = 1..8: discs, largest radius, smallest radius")
for n in range(8):
    rs = [d[2] for d in lev[n].values()]
    print(f"  {n + 1}  {len(rs):5d}  {max(rs):.6e}  {min(rs):.6e}")
rmin = [min(d[2] for d in lev[n].values()) for n in range(8)]
print(f"  each disc inside its parent: {yn(nest)}; levels 1..4 pairwise disjoint: {yn(apart)}; "
      f"smallest-radius ratio {rmin[7] / rmin[6]:.6f}")
orth = all(abs(d[0] ** 2 + d[1] ** 2 - d[2] ** 2 - 3) < 1e-9 for l in lev for d in l.values())
print(f"  every disc of levels 1..8 meets |z| = sqrt 3 at right angles, |c|^2 = 3 + r^2: {yn(orth)}")
# fixed points: the attracting fixed point of a cyclically reduced word lies in its disc
def csqrt(z):
    r = math.hypot(z[0], z[1])
    return (math.sqrt((r + z[0]) / 2), math.copysign(math.sqrt(max(r - z[0], 0) / 2), z[1]))
def attract(m):                          # roots of r z^2 + (s - p) z - q = 0, keep |rz + s| > 1
    p, q, r, s = m
    pm = cadd(p, neg((s,))[0]); rt = csqrt(cadd(cmul(pm, pm), cmul((4, 0), cmul(q, r))))
    for sg in (1, -1):
        z = cdiv(cadd(pm, (sg * rt[0], sg * rt[1])), cmul((2, 0), r))
        if math.hypot(*cadd(cmul(r, z), s)) > 1: return z
def matw(w): return G[w[0]] if len(w) == 1 else mmul(G[w[0]], matw(w[1:]))
cyc = [[w for w in lev[n] if w[0] != INV[w[-1]]] for n in range(5)]
fixok = all(inside((*attract(matw(w)), 0.0), lev[n][w]) for n in range(5) for w in cyc[n])
print(f"cyclically reduced words n = 1..5: {', '.join(str(len(c)) for c in cyc)}; "
      f"formula 3^n + 2 + (-1)^n: {', '.join(str(3 ** n + 2 + (-1) ** n) for n in range(1, 6))}")
print(f"  attracting fixed point of each inside its own disc: {yn(fixok)}; "
      f"of ab: {fz(attract(matw('ab')))}, of b: {fz(attract(G['b']))}")
# Hausdorff dimension estimate: the s where level n and level n+1 give the same sum of r^s
def delta(n):
    lo, hi = 0.0, 2.0
    for _ in range(60):
        mid = (lo + hi) / 2
        if sum(d[2] ** mid for d in lev[n].values()) > sum(d[2] ** mid for d in lev[n - 1].values()): lo = mid
        else: hi = mid
    return lo
dims = [delta(n) for n in range(4, 8)]
print("dimension estimate from levels (4,5) (5,6) (6,7) (7,8): " + ", ".join(f"{v:.6f}" for v in dims))
print(f"quotient surface: sphere minus {len(lev[0])} discs, chi = 2 - {len(lev[0])} = {2 - len(lev[0])}, "
      f"circles glued in pairs, genus {1 - (2 - len(lev[0])) // 2}")
S, T = ((0, 0), (-1, 0), (1, 0), (0, 0)), ((1, 0), (1, 0), (0, 0), (1, 0))
ST = mmul(S, T)
print(f"modular group: S^2 = -I: {yn(mmul(S, S) == neg(I2))}, (ST)^3 = -I: {yn(mmul(ST, mmul(ST, ST)) == neg(I2))}")
# figure-eight knot (Riley): exact entries u + v w with w^2 = -1 - w
def em(p, q): return (p[0] * q[0] - p[1] * q[1], p[0] * q[1] + p[1] * q[0] - p[1] * q[1])
def emm(m, n): return tuple(cadd(em(m[i], n[j]), em(m[i + 1], n[j + 2])) for i in (0, 2) for j in (0, 1))
x8, y8, X8, Y8 = [((1, 0), (u, 0), (0, v), (1, 0)) for u, v in [(1, 0), (0, -1), (-1, 0), (0, 1)]]
w8 = emm(emm(X8, y8), emm(x8, Y8))
print(f"figure-eight: x = [[1,1],[0,1]], y = [[1,0],[-w,1]], W = x^-1 y x y^-1; Wx = yW exactly: "
      f"{yn(emm(w8, x8) == emm(y8, w8))}; trace x = trace y = {x8[0][0] + x8[3][0]}")
t3, h = math.pi / 3, math.pi / 6000      # Lobachevsky: -int_0^t log|2 sin u| du, log(2u) part exact
smooth = lambda u: math.log(math.sin(u) / u) if u > 0 else 0.0
simp = h / 3 * sum((1 if k in (0, 2000) else 4 if k % 2 else 2) * smooth(k * h) for k in range(2001))
lob1 = -(t3 * math.log(2 * t3) - t3) - simp
lob2 = 0.5 * sum(math.sin(2 * k * t3) / (k * k) for k in range(1, 200001))
print(f"regular ideal tetrahedron 3 L(pi/3): integral {3 * lob1:.9f}, series {3 * lob2:.9f}; "
      f"figure-eight volume {6 * lob1:.9f}")
print("figure, level 1: " + "; ".join(f"{w} {d[0]:.3f} {d[1]:.3f} {d[2]:.3f}" for w, d in lev[0].items()))
for n in (1, 2):
    items = list(lev[n].items())
    for i in range(0, len(items), 6):
        print(f"figure, level {n + 1}: " + "; ".join(f"{w} {d[0] + 0.0:.3f} {d[1] + 0.0:.3f} {d[2]:.3f}" for w, d in items[i:i + 6]))
assert spheres == [4 * 3 ** (n - 1) for n in range(1, 9)]                  # search = word count
assert ping and nest and apart and orth                                     # ping-pong discs
assert fixok and [len(c) for c in cyc] == [3 ** n + 2 + (-1) ** n for n in range(1, 6)]
assert abs(rmin[7] / rmin[6] - 1 / (2 + math.sqrt(3)) ** 2) < 1e-6          # multiplier of a
assert abs(dims[3] - dims[2]) < 1e-6 and abs(dims[0] - dims[3]) < 1e-5
assert emm(w8, x8) == emm(y8, w8) and abs(lob1 - lob2) < 1e-9
assert mmul(S, S) == neg(I2) and mmul(ST, mmul(ST, ST)) == neg(I2)
print("ALL CHECKS PASS")

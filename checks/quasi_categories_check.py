# Quasi-categories -- the check behind the card.  Only sin, cos, atan2 and pi are imported.
# Part 1, nerves.  The nerve of a finite category is built from its composition table:
# an n-simplex (n >= 1) is a chain of n composable arrows, a 0-simplex is (object,).
# Horns are found by brute force over every family of faces that agree where they meet;
# fillers by searching every n-simplex.  A binomial count is the second road.
# Part 2, the singular set of the circle.  A path is stored by its lift to the real line,
# in turns; the circle point at time t is (cos 2 pi p(t), sin 2 pi p(t)).
from math import sin, cos, atan2, pi

def poset(m):                        # 0 < 1 < ... < m: one arrow a -> b whenever a <= b
    arr = [(a, b) for a in range(m + 1) for b in range(a, m + 1)]
    return dict(obj=m + 1, arr=arr, idn=[arr.index((x, x)) for x in range(m + 1)],
                comp=lambda g, f: arr.index((arr[f][0], arr[g][1])))
def cyclic(q):                       # the group Z/q, adding mod q, as a one-object category
    return dict(obj=1, arr=[(0, 0)] * q, idn=[0], comp=lambda g, f: (g + f) % q)

def simplices(C, n):
    if n == 0: return [(x,) for x in range(C['obj'])]
    out = [(f,) for f in range(len(C['arr']))]
    for _ in range(n - 1):
        out = [s + (f,) for s in out for f in range(len(C['arr'])) if C['arr'][s[-1]][1] == C['arr'][f][0]]
    return out
def face(C, i, x, n):                # d_i: delete vertex i; inside, compose the two arrows that meet there
    if n == 1: return (C['arr'][x[0]][1 - i],)
    if i == 0: return x[1:]
    if i == n: return x[:-1]
    return x[:i - 1] + (C['comp'](x[i], x[i - 1]),) + x[i + 1:]
def odometer(S, r):                  # every r-tuple from S, last place fastest
    out = [()]
    for _ in range(r): out = [t + (s,) for t in out for s in S]
    return out
def horns(C, n, k):                  # every map from the horn: faces i != k agreeing on shared faces
    S, Z, idx = simplices(C, n - 1), simplices(C, n), [i for i in range(n + 1) if i != k]
    found = []
    for fam in odometer(S, n):
        x = dict(zip(idx, fam))
        if all(face(C, i, x[j], n - 1) == face(C, j - 1, x[i], n - 1) for i in idx for j in idx if i < j):
            found.append((x, sum(all(face(C, i, z, n) == x[i] for i in idx) for z in Z)))
    return found
def classes(E, rel):                 # connected pieces of a relation, by spreading the smallest label
    lab, moved = {e: e for e in E}, True
    while moved:
        moved = False
        for a, b in rel:
            m = min(lab[a], lab[b])
            if (lab[a], lab[b]) != (m, m): lab[a] = lab[b] = m; moved = True
    return lab

P2, Z3, verdict, inner = poset(2), cyclic(3), {}, {}
print(f"simplices of N(0<1<2) in dims 0-3: {[len(simplices(P2, n)) for n in range(4)]}; "
      f"binomial C(n+3, 2): {[(n + 3) * (n + 2) // 2 for n in range(4)]}")
for C, nm in ((P2, "N(0<1<2)"), (Z3, "N(Z/3)")):
    allk = []
    for n in (2, 3):
        row = []
        for k in range(n + 1):
            H = horns(C, n, k); allk.append((n, k, H))
            row.append(f"k={k}: {len(H)} horns, {sum(c == 1 for _, c in H)} one filler, {sum(c == 0 for _, c in H)} none")
        print(f"{nm} dim {n}: " + "; ".join(row))
    verdict[nm] = (all(c >= 1 for n, k, H in allk if 0 < k < n for _, c in H), all(c >= 1 for _, _, H in allk for _, c in H))
    inner[nm] = all(c == 1 for n, k, H in allk if 0 < k < n for _, c in H)
    print(f"{nm}: every inner horn has exactly one filler: {'yes' if inner[nm] else 'no'}; quasi-category: "
          f"{'yes' if verdict[nm][0] else 'no'}; Kan complex: {'yes' if verdict[nm][1] else 'no'}")
bad = [x for x, c in horns(P2, 2, 0) if c == 0]
A = P2['arr']
print("outer horns at vertex 0 with no filler (a->b, a->c; missing b->c):",
      ", ".join(f"{A[x[2][0]][0]}->{A[x[2][0]][1]} & {A[x[1][0]][0]}->{A[x[1][0]][1]}" for x in bad))
for m in (2, 3):                     # second road: closed forms against brute force
    Cm = poset(m); i2, o2 = horns(Cm, 2, 1), horns(Cm, 2, 0)
    f_in, f_out = (m + 3) * (m + 2) * (m + 1) // 6, (m + 1) * (m + 2) * (2 * m + 3) // 6
    print(f"N(0<..<{m}): inner 2-horns {len(i2)} (formula {f_in}); outer at 0: {len(o2)} (formula {f_out}); "
          f"unfillable {sum(c == 0 for _, c in o2)} (formula {f_out - f_in})")
    assert len(i2) == f_in and len(o2) == f_out and sum(c == 0 for _, c in o2) == f_out - f_in

def ho(C, strict=True):              # homotopy category: f ~ g when a 2-simplex has faces (identity, g, f)
    E, T = simplices(C, 1), simplices(C, 2)
    rel = [(face(C, 2, s, 2), face(C, 1, s, 2)) for s in T if not strict or s[1] in C['idn']]
    lab = classes(E, rel); good = pairs = 0
    for f in E:
        for g in E:
            if C['arr'][f[0]][1] != C['arr'][g[0]][0]: continue
            fills = {lab[face(C, 1, z, 2)] for z in T if face(C, 0, z, 2) == g and face(C, 2, z, 2) == f}
            pairs += 1; good += len(fills) == 1 and fills == {lab[(C['comp'](g[0], f[0]),)]}
    return len(set(lab.values())), pairs, good
hP, hZ = ho(P2), ho(Z3)
for nm, C, h in (("N(0<1<2)", P2, hP), ("N(Z/3)", Z3, hZ)):
    print(f"homotopy category of {nm}: objects {C['obj']}, arrow classes {h[0]} (category has {len(C['arr'])}); "
          f"composite class well defined and equal to the category's in {h[2]} of {h[1]} composable pairs")
print(f"drop the identity edge from the relation: N(0<1<2) gets {ho(P2, False)[0]} classes, N(Z/3) gets {ho(Z3, False)[0]}")

def turns(p, N=2000):                # winding read from circle points alone: add up the small angle steps
    tot, prev = 0.0, (1.0, 0.0)
    for j in range(N + 1):
        a = 2 * pi * p(j / N); pt = (cos(a), sin(a))
        if j: tot += atan2(prev[0] * pt[1] - prev[1] * pt[0], prev[0] * pt[0] + prev[1] * pt[1])
        prev = pt
    return tot / (2 * pi)
def concat(p, q): return lambda t: p(2 * t) if t < 0.5 else p(1) + q(2 * t - 1)
def reverse(p): return lambda t: p(1 - t) - p(1)
f, g = (lambda t: t), (lambda t: t * t)
H = [("steady, 2 turns", lambda t: 2 * t), ("f then g, double speed", concat(f, g)),
     ("slow start", lambda t: 2 * t ** 3), ("backs up first", lambda t: 2 * t - 0.6 * sin(2 * pi * t)),
     ("only 1 turn", lambda t: t), ("3 turns", lambda t: 3 * t)]
def cone_gap(h, NS, NU):             # cone filler on a grid; largest step between neighbours, in turns
    def beta(u):                     # lift of the triangle's edge: f, then g, then h backwards
        return f(u) if u <= 1 else 1 + g(u - 1) if u <= 2 else 2 + h(3 - u) - h(1)
    row = [beta(3 * j / NU) for j in range(NU)]
    pts = [[1 + s / NS * (b - 1) for b in row] for s in range(NS + 1)]
    gap = lambda a, b: min((a - b) % 1, (b - a) % 1)
    return max(max(gap(r[j], r[(j + 1) % NU]) for r in pts for j in range(NU)),
               max(gap(pts[s][j], pts[s + 1][j]) for s in range(NS) for j in range(NU)))
wf, wg = turns(f), turns(g)
print(f"loops at the base point: f(t) = t winds {round(wf)}, g(t) = t^2 winds {round(wg)}")
res = []
for nm, h in H:
    b = turns(lambda t: (f(3 * t) if t <= 1 / 3 else 1 + g(3 * t - 1) if t <= 2 / 3 else 2 + h(3 - 3 * t) - h(1)))
    c1, c2 = cone_gap(h, 20, 300), cone_gap(h, 40, 600); res.append((round(b), c1, c2))
    print(f"edge 02 = {nm}: end point {h(1):.0f}; boundary loop winds {round(b)}; cone filler largest step "
          f"{c1:.4f} then {c2:.4f}: {'a filler' if c2 < 0.1 else 'no filler'}")
print("the four composites at t = 0.75:", ", ".join(f"{h(0.75):.3f}" for _, h in H[:4]))
stages = [turns(lambda t, a=a, b=b, s=s: (1 - s / 10) * a(t) + s / 10 * b(t)) for i, (_, a) in enumerate(H[:4])
          for _, b in H[i + 1:4] for s in range(11)]
print(f"composites joined by straight-line homotopies: 6 pairs, 66 stages, windings from {min(stages):.4f} to {max(stages):.4f}")
loops = [(w, lambda t, w=w: w * t) for w in range(-2, 3)]
adds = sum(round(turns(concat(p, q))) == v + w for v, p in loops for w, q in loops)
inv = sum(round(turns(concat(p, reverse(p)))) == 0 for _, p in loops)
print(f"homotopy category at the base point: composite of loops winding v and w winds v + w in {adds} of 25; "
      f"loop then its reverse winds 0 in {inv} of 5")
print("figure, inner 0(60,240) 1(150,80) 2(240,240); outer 0(300,240) 2(390,80) 1(480,240)")

assert [len(simplices(P2, n)) for n in range(4)] == [3, 6, 10, 15] and len(bad) == 4
assert inner["N(0<1<2)"] and inner["N(Z/3)"] and verdict["N(0<1<2)"] == (True, False) and verdict["N(Z/3)"] == (True, True)
assert hP == (6, 10, 10) and hZ == (3, 9, 9) and ho(P2, False)[0] == 3 and ho(Z3, False)[0] == 1
assert abs(wf - 1) < 1e-9 and abs(wg - 1) < 1e-9 and [r[0] for r in res] == [0, 0, 0, 0, 1, -1]
assert all(r[2] < r[1] < 0.1 for r in res[:4]) and all(r[2] > 0.45 for r in res[4:])
assert all(abs(s - 2) < 1e-9 for s in stages) and adds == 25 and inv == 5
print("ALL CHECKS PASS")

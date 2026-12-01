# Descent and stacks -- the check behind the card.  Only math is imported, for
# the figure.  A belt 400 cm round is sampled every 5 cm: 80 points.  Strip U
# runs from -10 cm to 210 cm, strip V from 190 cm to 410 cm, so they overlap
# in two splices: A round 0 cm and B round 200 cm.  A line bundle with a length
# on each fibre is glued from plain strips by a sign on each piece of each
# overlap: +1 keeps the face, -1 flips it.  Road 1 lists all gluing data, keeps
# those passing the cocycle test and sorts them into gauge orbits.  Road 2
# glues the two unit vectors over every point and measures the glued edges.
# Road 3 counts gluings for any finite group against its conjugacy classes.
import math
N, STEP = 80, 5

def arc(a, b): return frozenset((p // STEP) % N for p in range(a, b + 1, STEP))

def pieces(s):                         # connected pieces, each a set of points
    left, out = set(s), []
    while left:
        todo, comp = [min(left)], set()
        while todo:
            x = todo.pop()
            if x in left:
                left.discard(x); comp.add(x); todo += [(x + 1) % N, (x - 1) % N]
        out.append(frozenset(comp))
    return sorted(out, key=min)

def find(par, x):
    while par[x] != x: x = par[x]
    return x

def signs(m, k): return tuple(1 - 2 * ((m >> t) & 1) for t in range(k))

def val(d, slots, i, j, x):            # the sign d puts on U_i and U_j at x
    return next(s for s, (a, b, P) in zip(d, slots) if (a, b) == (i, j) and x in P)

def descent(cover):                    # road 1
    n, r = len(cover), range(len(cover))
    slots = [(i, j, P) for i in r for j in r for P in pieces(cover[i] & cover[j])]
    tri = [(i, j, k, min(P)) for i in r for j in r for k in r
           for P in pieces(cover[i] & cover[j] & cover[k])]
    gslots = [(i, P) for i in r for P in pieces(cover[i])]
    every = [signs(m, len(slots)) for m in range(2 ** len(slots))]
    good = [d for d in every if all(val(d, slots, i, j, x) * val(d, slots, j, k, x)
                                    == val(d, slots, i, k, x) for i, j, k, x in tri)]
    gauges = [signs(m, len(gslots)) for m in range(2 ** len(gslots))]
    def act(g, d):                     # phi_ij becomes g_i phi_ij g_j
        gv = lambda i, x: next(s for s, (a, P) in zip(g, gslots) if a == i and x in P)
        return tuple(gv(i, min(P)) * s * gv(j, min(P)) for s, (i, j, P) in zip(d, slots))
    seen, classes = set(), []
    for d in good:
        if d not in seen:
            orbit = {act(g, d) for g in gauges}
            seen |= orbit
            classes.append((d, len(orbit), sum(act(g, d) == d for g in gauges)))
    return slots, len(every), good, len(gauges), classes

def glue(cover, slots, d):             # road 2: fibre sizes and edge lengths
    nodes = [(i, x, s) for i in range(len(cover)) for x in sorted(cover[i]) for s in (1, -1)]
    idx = {v: t for t, v in enumerate(nodes)}
    same = list(range(len(nodes)))
    for i, x, s in nodes:
        for j in range(len(cover)):
            if x in cover[j]:
                a, b = find(same, idx[(j, x, s)]), find(same, idx[(i, x, val(d, slots, i, j, x) * s)])
                same[a] = b
    near = same[:]
    for i, x, s in nodes:
        if (x + 1) % N in cover[i]:
            a, b = find(near, idx[(i, x, s)]), find(near, idx[(i, (x + 1) % N, s)])
            near[a] = b
    fibre = [len({find(same, idx[v]) for v in nodes if v[1] == x}) for x in range(N)]
    roots = [find(near, p) for p in {find(same, t) for t in range(len(nodes))}]
    return min(fibre), max(fibre), sorted(STEP * roots.count(r) for r in set(roots))

def comp(p, q): return tuple(p[q[t]] for t in range(len(q)))
def inv(p): return tuple(sorted(range(len(p)), key=lambda t: p[t]))

def by_gluing(G):                      # road 3: data (a, b), gauge (g, h)
    act = lambda g, h, a: comp(comp(g, a), inv(h))
    seen, auts = set(), []
    for a in G:
        for b in G:
            if (a, b) not in seen:
                seen |= {(act(g, h, a), act(g, h, b)) for g in G for h in G}
                auts.append(sum((act(g, h, a), act(g, h, b)) == (a, b) for g in G for h in G))
    return sorted(auts)

def by_conjugacy(G):
    seen, cents = set(), []
    for a in G:
        if a not in seen:
            seen |= {comp(comp(g, a), inv(g)) for g in G}
            cents.append(sum(comp(g, a) == comp(a, g) for g in G))
    return sorted(cents)

sg = lambda s: "+1" if s > 0 else "-1"
SP = [(-10, 210), (190, 410), (-5, 5)]
U, V, W = (arc(a, b) for a, b in SP)
print("belt: %d points, %d cm apart, %d cm round; U from %d to %d cm, V from %d to %d cm" % (N, STEP, N * STEP, *SP[0], *SP[1]))
cm = lambda x: STEP * (x - N if x > 3 * N // 4 else x)
print("splices: " + ", ".join("%s at %s cm" % (n, " ".join(str(cm(x)) for x in sorted(P, key=cm))) for n, P in zip("AB", pieces(U & V))))
slots, total, good, ng, classes = descent([U, V])
print("cover U, V: %d sign slots, %d gluing sets, %d pass the cocycle test" % (len(slots), total, len(good)))
AB = lambda d: "(%s, %s)" % (sg(val(d, slots, 0, 1, 0)), sg(val(d, slots, 0, 1, 40)))
for d in good:
    lo, hi, edges = glue([U, V], slots, d)
    prod = val(d, slots, 0, 1, 0) * val(d, slots, 0, 1, 40)
    assert lo == hi == 2 and len(edges) == (2 if prod > 0 else 1)
    print("glue %s on (A, B): product %s, fibre 2 points, edges %s cm: %s"
          % (AB(d), sg(prod), " and ".join(map(str, edges)), {1: "cylinder", -1: "Mobius band"}[prod]))
print("re-trivialisations: %d" % ng)
for d, orb, aut in classes:
    print("class of %s: orbit %d, automorphisms %d" % (AB(d), orb, aut))
num = sum(ng // a for d, o, a in classes); assert num == len(good) == 4 and len(classes) == 2 and num % ng == 0
print("groupoid cardinality: %s = %d/%d = %d" % (" + ".join("1/%d" % a for d, o, a in classes), num, ng, num // ng))
slots3, total3, good3, ng3, classes3 = descent([U, V, W])
print("cover U, V, W (patch W, %d to %d cm): %d slots, %d gluing sets, %d pass" % (*SP[2], len(slots3), total3, len(good3)))
print("  re-trivialisations %d, classes %d, automorphisms %s, cardinality %d/%d"
      % (ng3, len(classes3), " ".join(str(a) for d, o, a in classes3), len(good3), ng3))
assert len(classes3) == 2 and [a for d, o, a in classes3] == [2, 2]
shadow = [len(descent([S])[4]) for S in (U, V, U & V)]
print("classes on U %d, on V %d, on the splices %d (automorphisms %d)" % (*shadow, descent([U & V])[4][0][2]))
print("a sheaf of classes predicts %d on the belt; the belt has %d" % (shadow[0] * shadow[1], len(classes)))
assert shadow == [1, 1, 1] and len(classes) == 2
for name, G in [("Z/2", [(0, 1), (1, 0)]), ("Z/3", [(0, 1, 2), (1, 2, 0), (2, 0, 1)]),
                ("S3", [(0, 1, 2), (0, 2, 1), (1, 0, 2), (1, 2, 0), (2, 0, 1), (2, 1, 0)])]:
    a, c, L = by_gluing(G), by_conjugacy(G), len(G) ** 2
    assert a == c and sum(L // t for t in a) == L
    print("group %s: %d gluings, %d classes, automorphisms %s, sum 1/|Aut| = %d/%d"
          % (name, L, len(a), " ".join(map(str, a)), sum(L // t for t in a), L))
    assert name != "Z/2" or a == [aut for d, o, aut in classes]
print("mistake 1, cocycle test dropped: %d gluing sets, not %d" % (total, len(good)))
bad = tuple(-1 if {i, j} == {0, 2} else 1 for i, j, P in slots3); assert bad not in good3
print("mistake 2, patch glued -1 to U, +1 to V: fibre over the patch has %d point, not 2"
      % glue([U, V, W], slots3, bad)[0])
print("mistake 3, re-trivialisation forgotten: %d bundles, not %d" % (len(good), len(classes)))
print("mistake 4, classes treated as a sheaf: %d class on the belt, not %d" % (shadow[0], len(classes)))
pt = lambda r, p: "(%.1f, %.1f)" % (210 + r * math.sin(math.pi * p / 200), 150 - r * math.cos(math.pi * p / 200))
print("figure, U r=110 from %s to %s; V r=90 from %s to %s"
      % (pt(110, -10), pt(110, 210), pt(90, 190), pt(90, 410)))
print("ALL CHECKS PASS")

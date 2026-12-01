# Kan complexes and geometric realisation -- the check behind the card.  Nothing
# is imported.  A small category is a list of arrows (source, target) and a rule
# for composing them.  Its nerve is built simplex by simplex, every horn is
# found by brute force, and that Kan test is set against the groupoid test.

def cat_from_monoid(names, mul):          # one object, 0; mul[g][f] is "f, then g"
    return [(0, 0)] * len(names), (lambda g, f: mul[g][f]), [0]

def simplices(cat, nmax):                 # an n-simplex: start object, n arrows in a row
    arrows, comp, objs = cat
    xs = [[(x, ()) for x in objs]]
    for n in range(1, nmax + 1):
        xs.append([(x0, a + (b,)) for x0, a in xs[-1] for b in range(len(arrows))
                   if arrows[b][0] == (arrows[a[-1]][1] if a else x0)])
    return xs

def face(cat, s, i):                      # d_i: leave out vertex i
    arrows, comp, objs = cat
    x0, a = s
    if i == 0: return (arrows[a[0]][1], a[1:])
    if i == len(a): return (x0, a[:-1])
    return (x0, a[:i - 1] + (comp(a[i], a[i - 1]),) + a[i + 1:])

def horns(cat, xs, n, k):                 # every horn: compatible faces, all but face k
    idx = [i for i in range(n + 1) if i != k]
    found = [()]
    for i in idx:                         # build the tuple one face at a time
        found = [t + (y,) for t in found for y in xs[n - 1]
                 if all(face(cat, y, p) == face(cat, t[q], i - 1) for q, p in enumerate(idx[:len(t)]))]
    fill = {}
    for s in xs[n]:
        key = tuple(face(cat, s, i) for i in idx)
        fill.setdefault(key, []).append(s)
    return [(h, fill.get(h, [])) for h in found]

def report(name, cat, nmax):
    xs = simplices(cat, nmax)
    arrows, comp, objs = cat
    ident = {x: next(f for f in range(len(arrows)) if arrows[f] == (x, x)
                     and all(comp(f, g) == g for g in range(len(arrows)) if arrows[g][1] == x)) for x in objs}
    grpd = all(any(arrows[g] == (arrows[f][1], arrows[f][0]) and comp(g, f) == ident[arrows[f][0]]
                   and comp(f, g) == ident[arrows[f][1]] for g in range(len(arrows))) for f in range(len(arrows)))
    table, kan, inner = {}, True, True
    for n in range(1, nmax + 1):
        rows = [horns(cat, xs, n, k) for k in range(n + 1)]
        table[n] = rows
        bad = [sum(1 for h, f in r if not f) for r in rows]
        kan = kan and not any(bad)
        inner = inner and not any(bad[1:n])
        if name: print(f"  dim {n}: horns by k {[len(r) for r in rows]}, unfillable {bad}, "
                       f"fillers of one horn {min(len(f) for r in rows for h, f in r)} to "
                       f"{max(len(f) for r in rows for h, f in r)}")
    return xs, table, kan, inner, grpd

def yn(c): return "yes" if c else "no"

KEEP_WIPE = cat_from_monoid(["keep", "wipe"], [[0, 1], [1, 1]])     # keep = 1, wipe = 0 in ({0, 1}, x)
KEEP_FLIP = cat_from_monoid(["keep", "flip"], [[0, 1], [1, 0]])     # Z/2: keep = 0, flip = 1
results = {}
for name, cat, words in [("A, keep and wipe = the monoid ({0, 1}, x)", KEEP_WIPE, ["keep", "wipe"]),
                         ("B, keep and flip = the group Z/2", KEEP_FLIP, ["keep", "flip"])]:
    print(f"bit register {name}")
    xs, table, kan, inner, grpd = report(name, cat, 4)
    results[words[1]] = (xs, table, kan, inner, grpd)
    print(f"  groupoid by inverse search: {yn(grpd)}; Kan by horn search to dim 4: {yn(kan)}; "
          f"every inner horn fills: {yn(inner)}")
    line = []
    for (y1, y2), fl in table[2][0]:      # horn at k = 0: y2 = f (0 to 1), y1 = h (0 to 2)
        line.append(f"({words[y2[1][0]]}, {words[y1[1][0]]}) -> [{', '.join(words[s[1][1]] for s in fl)}]")
    print("  horns at k = 0 as (f, h), fillers g: " + "; ".join(line))

xs, table, _, _, _ = results["flip"]
unique = all(len(f) == 1 for n in table if n > 1 for r in table[n] for h, f in r)
counted = all(len(r) == len(xs[n]) == 2 ** n for n in table if n > 1 for r in table[n])
formula = all(f[0][1][1] == (y1[1][0] - y2[1][0]) % 2 for (y1, y2), f in table[2][0])
print(f"Z/2, dims 2 to 4: every horn has exactly one filler: {yn(unique)}; horns of each kind = n-simplices = 2^n: "
      f"{yn(counted)}; filler g = h - f by formula: {yn(formula)}")

monoids, agree, groups = 0, 0, 0          # every monoid on {0, 1, 2} with 0 as the unit
for cells in range(81):
    m = [[0, 1, 2], [1, 0, 0], [2, 0, 0]]
    m[1][1], m[1][2], m[2][1], m[2][2] = cells % 3, cells // 3 % 3, cells // 9 % 3, cells // 27
    if all(m[m[a][b]][c] == m[a][m[b][c]] for a in range(3) for b in range(3) for c in range(3)):
        _, _, kan, _, grpd = report("", cat_from_monoid(["e", "a", "b"], m), 3)
        monoids, agree, groups = monoids + 1, agree + (kan == grpd), groups + grpd
print(f"monoids on {{0, 1, 2}} with unit 0, among {3 ** 4} tables: {monoids}; groups among them: {groups}; "
      f"Kan to dim 3 exactly when a group: {agree} of {monoids}")

ORDER = [(i, j) for i in range(3) for j in range(3) if i <= j]      # the poset 0 < 1 < 2
POSET = (ORDER, lambda g, f: ORDER.index((ORDER[f][0], ORDER[g][1])), [0, 1, 2])
print("nerve of 0 < 1 < 2")
pxs, ptab, pkan, _, pgrpd = report("poset", POSET, 3)
counts = [len(x) for x in pxs[:3]]
nondeg = [sum(1 for x0, a in pxs[n] if all(ORDER[b][0] != ORDER[b][1] for b in a)) for n in range(3)]
print(f"  simplices in dims 0, 1, 2: {counts}; non-degenerate: {nondeg}; Euler characteristic "
      f"{nondeg[0] - nondeg[1] + nondeg[2]}; Kan: {yn(pkan)}; edge 0 -> 1: {yn((0, 1) in ORDER)}, "
      f"edge 1 -> 0: {yn((1, 0) in ORDER)}")

def ratios(t):                            # s is the smaller of t1 / (1 - t1) and t2 / (1 - t2)
    return [t[i] / (1 - t[i]) if t[i] < 1 else 0 for i in (1, 2)]
def retract(t):                           # project from p = (-1, 1, 1), past the missing face
    s = min(ratios(t))
    return (t[0] + s * (t[0] + 1), t[1] + s * (t[1] - 1), t[2] + s * (t[2] - 1))
grid = [(i / 10, j / 10, (10 - i - j) / 10) for i in range(11) for j in range(11 - i)]
lands = all(min(r[1], r[2]) < 1e-12 and r[0] > -1e-12 and abs(sum(r) - 1) < 1e-12 for r in map(retract, grid))
fixed = all(max(abs(a - b) for a, b in zip(retract(t), t)) < 1e-12 for t in grid if min(t[1], t[2]) == 0)
Q = (0.2, 0.5, 0.3)
rq, rs = retract(Q), ratios(Q)
print(f"retraction of the triangle onto the horn at vertex 0: {len(grid)} grid points, all land on the horn: "
      f"{yn(lands)}; horn points fixed: {yn(fixed)}")
print(f"  q = ({Q[0]:.1f}, {Q[1]:.1f}, {Q[2]:.1f}), s = min({rs[0]:.4f}, {rs[1]:.4f}) = {min(rs):.4f}, "
      f"goes to ({rq[0]:.4f}, {rq[1]:.4f}, {rq[2]:.4f})")
V = [(60.0, 300.0), (360.0, 300.0), (210.0, 300.0 - 300.0 * 0.8660254037844386)]
def pt(t): return f"({sum(c * v[0] for c, v in zip(t, V)):.1f}, {sum(c * v[1] for c, v in zip(t, V)):.1f})"
print(f"figure, v0 {pt((1, 0, 0))} v1 {pt((0, 1, 0))} v2 {pt((0, 0, 1))} p {pt((-1, 1, 1))} "
      f"q {pt(Q)} r(q) {pt(rq)}")
_, wtab, wkan, winner, _ = results["wipe"]
outer = [sum(1 for h, f in r if not f) for r in (ptab[2][0], ptab[2][2])]
ins = [len(r) for n in wtab for r in wtab[n][1:n]]
print(f"mistake 1, inner horns only: keep and wipe fills all {sum(ins)} inner horns to dim 4, yet wipe has no inverse")
print(f"mistake 2, filler read as unique: horn (wipe, wipe) has {len(wtab[2][0][3][1])} fillers")
print(f"mistake 3, nerve of 0 < 1 < 2 read as Kan: outer 2-horns with no filler, k = 0: {outer[0]}, k = 2: {outer[1]}")
assert agree == monoids == 11 and groups == 1                # horn search = inverse search
assert not wkan and winner and results["flip"][2] and results["flip"][4] and sum(ins) == 68
assert all(f for r in wtab[4] for h, f in r) and all(f for r in ptab[3] for h, f in r)   # 4-horns of a nerve fill
assert all(f for h, f in ptab[2][1]) and all(f for h, f in wtab[2][1])                 # inner 2-horns: composition
assert [[len(f) for h, f in r] for r in wtab[2][:1]] == [[1, 0, 1, 2]]         # only (wipe, keep) fails
assert unique and counted and formula                                         # Z/2: 2^n horns, one filler each
assert counts == [3, 6, 10] and nondeg == [3, 3, 1] and not pkan and not pgrpd and outer == [4, 4]
assert lands and fixed and abs(min(rs) - 3 / 7) < 1e-12 and abs(rq[0] - 5 / 7) < 1e-12 and abs(rq[1] - 2 / 7) < 1e-12
print("ALL CHECKS PASS")

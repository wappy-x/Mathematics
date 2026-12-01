# Simplicial sets and nerves -- the check behind the card.  Nothing is imported.
# A category is a table: objects 0..n-1, arrows as (source, target), composites
# and identities.  An n-simplex of its nerve is a start object and n arrows in
# a row.  A simplicial set here is a list of nerves; with two, it is their
# product.  Counts, the simplicial identities and maps are all tested.

def lists(ls):                  # every tuple with one entry from each list
    out = [()]
    for l in ls:
        out = [t + (c,) for t in out for c in l]
    return out

def poset(elems, leq):          # one arrow a -> b whenever a <= b
    arr = [(a, b) for a in range(len(elems)) for b in range(len(elems)) if leq(elems[a], elems[b])]
    comp = {(g, f): arr.index((arr[f][0], arr[g][1])) for f in range(len(arr))
            for g in range(len(arr)) if arr[f][1] == arr[g][0]}
    return dict(n=len(elems), arr=arr, comp=comp, id=[arr.index((c, c)) for c in range(len(elems))])

P = poset([0, 1, 2], lambda a, b: a <= b)
Z2 = dict(n=1, arr=[(0, 0), (0, 0)], comp={(g, f): g ^ f for f in (0, 1) for g in (0, 1)}, id=[0])
SQ = poset([(a, b) for a in (0, 1) for b in (0, 1)], lambda u, v: u[0] <= v[0] and u[1] <= v[1])

def simp1(C, n):                # strings of n arrows in a row
    out = [(c, ()) for c in range(C["n"])]
    for _ in range(n):
        out = [(c, fs + (f,)) for c, fs in out for f in range(len(C["arr"]))
               if C["arr"][f][0] == (C["arr"][fs[-1]][1] if fs else c)]
    return out

def face1(C, drop, i, x):       # d_i: drop an end, or compose at object i
    c, fs = x
    if i == 0:
        return (C["arr"][fs[0]][1], fs[1:])
    if i == len(fs):
        return (c, fs[:-1])
    mid = fs[i] if drop else C["comp"][(fs[i], fs[i - 1])]
    return (c, fs[:i - 1] + (mid,) + fs[i + 1:])

def degen1(C, i, x):            # s_i: put an identity at object i
    c, fs = x
    return (c, fs[:i] + (C["id"][C["arr"][fs[i - 1]][1] if i else c],) + fs[i:])

simp = lambda X, n: lists([simp1(C, n) for C, _ in X])
d = lambda X, i, x: tuple(face1(C, dr, i, y) for (C, dr), y in zip(X, x))
s = lambda X, i, x: tuple(degen1(C, i, y) for (C, _), y in zip(X, x))
nerve = lambda C, drop=False: [(C, drop)]

def nondeg(X, n):               # x = s_i y forces y = d_i x, so test s_i d_i x = x
    return [x for x in simp(X, n) if all(s(X, i, d(X, i, x)) != x for i in range(n))]

def choose(n, k):
    out = 1
    for j in range(k):
        out = out * (n - j) // (j + 1)
    return out

def identity_failures(X, top=3):  # all five simplicial identities, every simplex up to dim top
    tests = []
    for n in range(top + 1):
        for x in simp(X, n):
            for j in range(n + 1):
                y = s(X, j, x)
                for i in range(j):
                    tests.append(d(X, i, y) == s(X, j - 1, d(X, i, x)))
                tests += [d(X, j, y) == x, d(X, j + 1, y) == x]
                for i in range(j + 2, n + 2):
                    tests.append(d(X, i, y) == s(X, j, d(X, i - 1, x)))
                for i in range(j + 1):
                    tests.append(s(X, i, y) == s(X, j + 1, s(X, i, x)))
                for i in range(j if n >= 2 else 0):
                    tests.append(d(X, i, d(X, j, x)) == d(X, j - 1, d(X, i, x)))
    return tests.count(False), len(tests)

def simplicial_maps(X, Y, top):   # road one: maps on simplices up to dim top, level by level
    maps = [dict(zip(simp(X, 0), ys)) for ys in lists([simp(Y, 0)] * len(simp(X, 0)))]
    for n in range(1, top + 1):
        grown = []
        for f in maps:
            options = []
            for x in simp(X, n):
                faces = [f[d(X, i, x)] for i in range(n + 1)]
                forced = [s(Y, i, f[d(X, i, x)]) for i in range(n) if s(X, i, d(X, i, x)) == x]
                options.append([y for y in simp(Y, n) if [d(Y, i, y) for i in range(n + 1)] == faces
                                and all(y == z for z in forced)])
            grown += [{**f, **dict(zip(simp(X, n), ys))} for ys in lists(options)]
        maps = grown
    return len(maps)

def functors(C, D):             # road two: every object map and arrow map, both laws tested
    count = 0
    for ob in lists([range(D["n"])] * C["n"]):
        opts = [[g for g in range(len(D["arr"])) if D["arr"][g] == (ob[a], ob[b])] for a, b in C["arr"]]
        for A in lists(opts):
            count += all(A[C["id"][c]] == D["id"][ob[c]] for c in range(C["n"])) and \
                all(A[h] == D["comp"][(A[g], A[f])] for (g, f), h in C["comp"].items())
    return count

NP, NZ, dims = nerve(P), nerve(Z2), range(5)
allP, ndP = [len(simp(NP, n)) for n in dims], [len(nondeg(NP, n)) for n in dims]
allZ, ndZ = [len(simp(NZ, n)) for n in dims], [len(nondeg(NZ, n)) for n in dims]
word = lambda C, y: str(y[0]) + "".join(str(C["arr"][f][1]) for f in y[1])
print("nerve of 0 < 1 < 2, 2-simplices:", " ".join(word(P, x[0]) + "*" * (x in nondeg(NP, 2)) for x in simp(NP, 2)))
print(f"  all simplices, dims 0-4: {allP}; by C(n+3, 2): {[choose(n + 3, 2) for n in dims]}")
print(f"  nondegenerate:           {ndP}; by C(3, n+1): {[choose(3, n + 1) for n in dims]}")
ezP = [sum(choose(n, m) * ndP[m] for m in range(n + 1)) for n in dims]
print(f"  rebuilt from nondegenerate ones, sum of C(n, m) x nd_m: {ezP}")
has_id = lambda x: any(f in P["id"] for f in x[0][1])
same = all((x in nondeg(NP, n)) != has_id(x) for n in dims for x in simp(NP, n))
print(f"  degenerate exactly when some arrow is an identity: {'yes' if same else 'no'}")
print(f"nerve of the two-element group: all {allZ}, nondegenerate {ndZ}")
ezZ = [sum(choose(n, m) * ndZ[m] for m in range(n + 1)) for n in dims]
print(f"  rebuilt from nondegenerate ones: {ezZ}; 2^n: {[2 ** n for n in dims]}")
rep = lambda fs: 0 in fs or any(fs[k] == fs[k + 1] for k in range(len(fs) - 1))
wrongZ = [sum(1 for x in simp(NZ, n) if not rep(x[0][1])) for n in range(3)]
print(f"mistake, (g, g) called degenerate: nondegenerate {wrongZ}, rebuilt 2-simplices "
      f"{sum(choose(2, m) * wrongZ[m] for m in range(3))}, not {allZ[2]}")
print(f"mistake, only strictly increasing lists: {ndP[2]} two-simplex, not {allP[2]}")
fails = []
for name, X in (("0 < 1 < 2", NP), ("the group", NZ), ("the group, inner face drops", nerve(Z2, True))):
    fails.append(identity_failures(X))
    print(f"simplicial identities, nerve of {name}: {fails[-1][1]} tested up to dim 3, {fails[-1][0]} fail")
ONE = poset([0, 1], lambda a, b: a <= b)
N1 = nerve(ONE)
cnt = [[len(simp(X, n)) for n in range(3)] for X in (N1 + N1, nerve(SQ))]
ndp = [[len(nondeg(X, n)) for n in range(3)] for X in (N1 + N1, nerve(SQ))]
print(f"square: N[1] x N[1] all {cnt[0]}, nondegenerate {ndp[0]}; nerve of the product order {cnt[1]}, {ndp[1]}")
print("  its two triangles:", ", ".join(" x ".join(word(ONE, y) for y in x) for x in nondeg(N1 + N1, 2)))
print("maps C -> D  | functors | simplicial maps through dim 1, 2, 3 | 2-simplices of N(D)")
for cn, C in (("0<1<2", P), ("group", Z2)):
    for dn, D in (("0<1<2", P), ("group", Z2)):
        fun, thr = functors(C, D), [simplicial_maps(nerve(C), nerve(D), t) for t in (1, 2, 3)]
        extra = len(simp(nerve(D), 2)) if C is P else "-"
        print(f"  {cn} -> {dn} | {fun:2} | {thr[0]:2} {thr[1]:2} {thr[2]:2} | {extra}")
        assert fun == thr[1] == thr[2]                       # the nerve loses nothing
        assert C is not P or fun == len(simp(nerve(D), 2))   # functors out of 0<1<2 are 2-simplices
assert allP == [choose(n + 3, 2) for n in dims] and ndP == [choose(3, n + 1) for n in dims]
assert ezP == allP and ezZ == allZ == [2 ** n for n in dims] and ndZ == [1] * 5 and same
assert fails[0][0] == fails[1][0] == 0 < fails[2][0]
assert cnt[0] == cnt[1] and ndp[0] == ndp[1] == [4, 5, 2]
print("ALL CHECKS PASS")

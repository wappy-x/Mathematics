# Bound quiver algebras -- the check behind the card.  Standard library only.  An algebra is a multiplication
# table on a basis over F_p.  Road 1 counts the paths of a quiver that avoid the zero relations.  Road 2 reads
# the quiver off the table alone: the radical J by the units test, J^2, primitive idempotents e_i, arrows
# i -> j = dim e_j J e_i - dim e_j J^2 e_i.  Road 3 is Gabriel's map from paths to the algebra: onto, with
# kernel inside R^2.  Road 4 counts Ext^1(S_i, S_j) as derivations modulo inner ones, never using J^2.
from itertools import product, permutations

def echelon(vs, p):                       # independent rows spanning vs, mod p
    rows = []
    for v in vs:
        v = [x % p for x in v]
        for r in rows:
            k = next(i for i, x in enumerate(r) if x)
            v = [(a - v[k] * b) % p for a, b in zip(v, r)]
        if any(v):
            k = next(i for i, x in enumerate(v) if x)
            rows.append([x * pow(v[k], p - 2, p) % p for x in v])
    return rows

dim = lambda vs, p: len(echelon(vs, p))
def mul(A, u, v):                         # product of two elements, by the table
    p, n, T, _ = A
    return [sum(a * b * T[i][j][k] for (i, a), (j, b) in product(enumerate(u), enumerate(v)) if a and b) % p for k in range(n)]

def poly(p, f):                           # F_p[x]/(f), f monic, constant term first
    d = len(f) - 1
    def red(k):                           # remainder of x^k, as d coefficients
        c = [int(i == k) for i in range(max(k + 1, d))]
        for top in range(len(c) - 1, d - 1, -1):
            a = c[top]
            for i in range(d + 1):
                c[top - d + i] -= a * f[i]
        return [x % p for x in c[:d]]
    return (p, d, [[red(i + j) for j in range(d)] for i in range(d)], red(0))

def units(p, us):                         # span of matrix units E_ab, (a, b) in us
    prod = lambda u, v: [int(u[1] == v[0] and w == (u[0], v[1])) for w in us]   # E_ab E_cd = E_ad if b = c, or dropped
    return (p, len(us), [[prod(u, v) for v in us] for u in us], [int(a == b) for a, b in us])

def paths(nv, arrows, rels, top):         # road 1: paths of length <= top, no relation inside
    bad = lambda w: any(w[k:k + len(r)] == r for r in rels for k in range(len(w) - len(r) + 1))
    out, front = [], [(i, i, ()) for i in range(nv)]
    while front:
        out += front
        front = [(s, arrows[a][1], w + (a,)) for s, t, w in front for a in range(len(arrows))
                 if arrows[a][0] == t and len(w) < top and not bad(w + (a,))]
    return out

def read(A):                              # roads 2 and 3, from the table alone
    p, n, T, one = A
    els = [list(x) for x in product(range(p), repeat=n)]
    basis = [[int(i == k) for i in range(n)] for k in range(n)]
    seen = {}
    unit = lambda x: seen.setdefault(tuple(x), dim([mul(A, x, b) for b in basis], p) == n)
    J = echelon([x for x in els if all(unit([(o - y) % p for o, y in zip(one, mul(A, r, x))])
                                       for r in els)], p)
    pw = [J]
    while pw[-1]:
        pw.append(echelon([mul(A, a, b) for a in J for b in pw[-1]], p))
    J2, m = (pw[1] if len(pw) > 1 else []), len(pw)
    idem = [e for e in els if any(e) and mul(A, e, e) == e]
    prim = [e for e in idem if not any(f != e and mul(A, e, f) == f == mul(A, f, e) for f in idem)]
    def complete(ch):                     # orthogonal primitive idempotents adding up to 1
        if [sum(c) % p for c in zip(*ch)] == one:
            return ch
        for f in prim:
            r = all(not any(mul(A, f, c) + mul(A, c, f)) for c in ch) and complete(ch + [f])
            if r:
                return r
    E = complete([])
    side, nv = (lambda X, i, j: [mul(A, mul(A, E[j], x), E[i]) for x in X]), len(E)
    Q = [[dim(side(J, i, j), p) - dim(side(J2, i, j), p) for j in range(nv)] for i in range(nv)]
    P = [dim([mul(A, b, e) for b in basis], p) for e in E]
    chi = [[next((c for c in range(p) if dim(J + [[(x - c * y) % p for x, y in zip(mul(A, u, e), e)]], p) == len(J)), None)
            for u in basis] for e in E]               # road 4: u acts on S_i as the number chi_i(u), if split
    ext = None if None in sum(chi, []) else [[n - dim([[T[a][b][w] - chi[j][a] * (w == b) - chi[i][b] * (w == a) for w in range(n)]
          for a, b in product(range(n), repeat=2)], p) - (chi[i] != chi[j]) for j in range(nv)] for i in range(nv)]
    arr = []                              # Gabriel: lift a basis of each e_j (J/J^2) e_i
    for i, j in product(range(nv), repeat=2):
        base = side(J2, i, j)
        for c in side(J, i, j):
            if dim(base + [c], p) > dim(base, p):
                base, arr = base + [c], arr + [(i, j, c)]
    walks, front = [], [(i, E[i], 0) for i in range(nv)]
    while front:
        walks += front
        front = [(j, mul(A, c, v), L + 1) for t, v, L in front for i, j, c in arr if i == t and L < m]
    vals, low = [v for _, v, _ in walks], [v for _, v, L in walks if L <= 1]
    return dict(n=n, pw=[len(x) for x in pw], Q=Q, P=P, arr=arr, m=m, walks=len(walks), ext=ext,
                onto=dim(vals, p) == n, ker=len(vals) - dim(vals, p), inR2=dim(low + J2, p) == len(low) + len(J2),
                top=all(not any(v) for _, v, L in walks if L == m))

yn = lambda b: "yes" if b else "no"
fmt = lambda Q: " ".join(f"{i + 1}->{j + 1}" for i, j in product(range(len(Q)), repeat=2) for _ in range(Q[i][j])) or "none"
def report(name, A, given=None):
    r = read(A)
    Q, P, sig, d1 = r["Q"], r["P"], None, None
    if given:
        nv, arrows, rels = given
        ps = paths(nv, arrows, rels, 9)
        d1, P1 = len(ps), [sum(1 for s, _, _ in ps if s == i) for i in range(nv)]
        adj = [[arrows.count((i, j)) for j in range(nv)] for i in range(nv)]
        sig = next((s for s in permutations(range(nv)) if nv == len(P)
                    and all(Q[s[i]][s[j]] == adj[i][j] and P[s[i]] == P1[i]
                            for i in range(nv) for j in range(nv))), None)
        Q, P = (adj, P1) if sig else (Q, P)
    o = sig or range(len(P))                  # road 2 vertex sig[i] is road 1 vertex i
    print(f"{name}: dim {r['n']}, dim J^k for k = 1, 2, ...: {r['pw']}, vertices {len(P)}, arrows {fmt(Q)}, dim P_i {P}")
    if given: print(f"  road 1, paths of the bound quiver: {d1}, by start {P1}; same quiver: {yn(sig)}")
    if r["ext"]: print(f"  road 4, Ext^1(S_i, S_j) by derivations, one arrow i->j per dimension: {fmt([[r['ext'][s][t] for t in o] for s in o])}; "
                       f"same as road 2: {yn(r['ext'] == r['Q'])}")
    print(f"  Gabriel map on paths of length <= {r['m']}: paths {r['walks']}, onto: {yn(r['onto'])}, "
          f"kernel dim {r['ker']}, kernel inside R^2: {yn(r['inR2'])}, R^{r['m']} sent to 0: {yn(r['top'])}")
    return r, sig, d1

LOOP, A3, U = [(0, 0)], [(0, 1), (1, 2)], [(1, 1), (2, 2), (3, 3), (2, 1), (3, 2)]
ex = [("dual numbers F_2[x]/(x^2)", poly(2, [0, 0, 1]), (1, LOOP, [(0, 0)])),
      ("group algebra F_2[Z/2]", poly(2, [1, 0, 1]), (1, LOOP, [(0, 0)])),
      ("group algebra F_3[Z/2]", poly(3, [2, 0, 1]), (2, [], [])),
      ("truncated F_2[x]/(x^3)", poly(2, [0, 0, 0, 1]), (1, LOOP, [(0, 0, 0)])),
      ("triangular 3 by 3, F_2", units(2, U + [(3, 1)]), (3, A3, [])),
      ("bound A_3, ba = 0, F_2", units(2, U), (3, A3, [(0, 1)]))]
res = [report(*e) for e in ex]
y = res[1][0]["arr"][0][2]
print(f"F_2[Z/2]: the loop goes to y = {y} (1 + g), and y*y = {mul(ex[1][1], y, y)}")
f4 = report("mistake 1, F_4 = F_2[t]/(t^2 + t + 1) over F_2", poly(2, [1, 1, 1]), (1, [], []))[0]
sp = report("mistake 2, F_2[x]/(x^2 - x)", poly(2, [0, 1, 1]))[0]
loop, wide = len(paths(1, LOOP, [], 9)), len(paths(3, A3 + [(0, 2)], [], 9))
print(f"mistake 3, one loop with I = 0: paths of length <= 9: {loop}, and one more each step")
print(f"mistake 4, arrows read from J, not J/J^2: {res[4][0]['pw'][0]} arrows, "
      f"path algebra dim {wide}, not {res[4][0]['n']}")
assert all(sig and d1 == r["n"] for r, sig, d1 in res)         # road 1 against road 2
assert all(r["ext"] == r["Q"] for r, _, _ in res) and sp["ext"] == sp["Q"]   # road 4 against road 2
assert all(r["onto"] and r["inR2"] and r["top"] for r, _, _ in res)   # road 3: Gabriel's map
assert [r[0]["ker"] for r in res] == [1, 1, 0, 1, 0, 1]        # one relation, or none
assert res[5][0]["P"] in ([2, 2, 1], [1, 2, 2]) and res[2][0]["pw"] == [0] and y == [1, 1]
assert len(f4["P"]) == 1 and f4["n"] == 2 and not f4["onto"]  # not split: theorem fails
assert len(sp["P"]) == 2 and sp["Q"] == [[0, 0], [0, 0]] and loop == 10 and wide == 7
print("ALL CHECKS PASS")

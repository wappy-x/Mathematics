# Sheaves on a site -- the check behind the card.  Standard library only.  A space is a list
# of open sets, each a bitmask of points.  A presheaf is (n, res): n[u] sections over open u,
# numbered 0..n[u]-1, and res[(u, v)][x], the section x cut down to v.  Road 1: the plus
# construction twice.  Road 2: locally constant functions counted directly.  Road 3: maps.
from itertools import product

TWO = [0b00, 0b01, 0b10, 0b11]             # discrete {a, b}: empty, {a}, {b}, X
SIER, THREE = [0b00, 0b01, 0b11], list(range(8))   # Sierpinski: empty, {a}, {a,b}; discrete {a,b,c}
NAME = {0b00: "empty", 0b01: "{a}", 0b10: "{b}", 0b11: "{a,b}", 7: "{a,b,c}"}

def sub(v, u): return v & u == v
def down(sp, u): return [i for i, v in enumerate(sp) if sub(v, u)]

def sieves(sp, u):                         # opens inside u, closed under shrinking
    d = down(sp, u)
    for bits in range(1 << len(d)):
        s = [d[j] for j in range(len(d)) if bits >> j & 1]
        if all(k in s for i in s for k in down(sp, sp[i])):
            yield tuple(s)

def covers(sp, u, s, rule):
    union = 0
    for i in s: union |= sp[i]
    if rule == "all": return True                           # every sieve covers
    if rule == "chaotic": return sp.index(u) in s           # only u itself covers
    if rule == "nonempty" and not s: return False           # the empty cover banned
    return union == u                                       # the usual open covers

def const(sp, k):
    return [k] * len(sp), {(i, j): list(range(k)) for i in range(len(sp)) for j in down(sp, sp[i])}

def times(P, Q):                           # the product presheaf: pairs, cut down side by side
    return ([a * b for a, b in zip(P[0], Q[0])], {k: [P[1][k][x // Q[0][k[0]]] * Q[0][k[1]] +
            Q[1][k][x % Q[0][k[0]]] for x in range(P[0][k[0]] * Q[0][k[0]])] for k in P[1]})

def matching(sp, P, s):                    # families that agree when cut down
    for fam in product(*[range(P[0][i]) for i in s]):
        x = dict(zip(s, fam))
        if all(P[1][(i, j)][x[i]] == x[j] for i in s for j in s if sub(sp[j], sp[i])):
            yield x

def plus(sp, P, rule):                     # colimit of matching families over covers
    (n, res), cls, reps = P, {}, {}
    for i, u in enumerate(sp):
        cs = [s for s in sieves(sp, u) if covers(sp, u, s, rule)]
        reps[i] = []
        for s in cs:
            for x in matching(sp, P, s):
                key = (s, tuple(sorted(x.items())))
                for c, (s2, x2) in enumerate(reps[i]):   # same germ: agree on a cover
                    if any(set(t) <= set(s) & set(s2) and all(x[j] == x2[j] for j in t)
                           for t in cs):
                        cls[(i, key)] = c
                        break
                else:
                    cls[(i, key)] = len(reps[i])
                    reps[i].append((s, x))
    n2, res2 = [len(reps[i]) for i in range(len(sp))], {}
    for i, u in enumerate(sp):
        for j in down(sp, u):
            row = []
            for s, x in reps[i]:
                t = tuple(k for k in s if sub(sp[k], sp[j]))
                row.append(cls[(j, (t, tuple((k, x[k]) for k in t)))])
            res2[(i, j)] = row
    unit = {(i, a): cls[(i, (tuple(down(sp, u)), tuple((k, res[(i, k)][a])
            for k in down(sp, u))))] for i, u in enumerate(sp) for a in range(n[i])}
    return (n2, res2), unit

def sheafify(sp, P, rule):                 # returns P+, P++ and the unit P -> P++
    P1, e1 = plus(sp, P, rule)
    P2, e2 = plus(sp, P1, rule)
    return P1, P2, {k: e2[(k[0], e1[k])] for k in e1}

def is_sheaf(sp, P, rule, separated_only=False):
    for i, u in enumerate(sp):
        for s in sieves(sp, u):
            if covers(sp, u, s, rule):
                amal = {}
                for a in range(P[0][i]):
                    amal.setdefault(tuple(P[1][(i, j)][a] for j in s), []).append(a)
                if any(len(v) > 1 for v in amal.values()): return False
                if not separated_only and len(amal) != len(list(matching(sp, P, s))): return False
    return True

def locally_constant(sp, u, k):            # road 2: functions constant near each point
    pts = [p for p in range(3) if u >> p & 1]
    near = {p: min((v for v in sp if v >> p & 1), key=lambda v: bin(v).count("1")) for p in pts}
    return sum(all(f[pts.index(p)] == f[pts.index(q)] for p in pts for q in pts if near[p] >> q & 1)
               for f in product(range(k), repeat=len(pts)))

def nat(sp, P, Q):                          # every natural map P -> Q, by brute force
    for comps in product(*[list(product(range(Q[0][i]), repeat=P[0][i])) for i in range(len(sp))]):
        if all(comps[j][P[1][(i, j)][a]] == Q[1][(i, j)][comps[i][a]]
               for i in range(len(sp)) for j in down(sp, sp[i]) for a in range(P[0][i])):
            yield comps

print("presheaf P: constant, value set Z/2 = {0, 1}, on discrete {a, b}")
P = const(TWO, 2)
P1, P2, eta = sheafify(TWO, P, "open")
for i, u in enumerate(TWO):
    lc = locally_constant(TWO, u, 2)
    print(f"over {NAME[u]}: P {P[0][i]}, P+ {P1[0][i]}, P++ {P2[0][i]}, locally constant {lc}")
    assert P2[0][i] == lc                  # road 1 (plus twice) against road 2 (direct)
fams = [len(list(matching(TWO, Q, (0, 1, 2)))) for Q in (P, P1)]
print("matching families on the cover {a},{b}: for P", fams[0], "| for P+", fams[1])
flags = [(is_sheaf(TWO, Q, "open", True), is_sheaf(TWO, Q, "open")) for Q in (P, P1, P2)]
yn = lambda f: ", ".join("yes" if b else "no" for b in f)
print("separated, sheaf: P", yn(flags[0]), "| P+", yn(flags[1]), "| P++", yn(flags[2]))
assert flags == [(False, False), (True, False), (True, True)]
assert fams[1] == P2[0][1] * P2[0][2]      # a sheaf's sections over X are free pairs

F = ([1, 2, 3, 6], {(0, 0): [0], (1, 1): [0, 1], (2, 2): [0, 1, 2], (3, 3): list(range(6)),
     (1, 0): [0, 0], (2, 0): [0, 0, 0], (3, 0): [0] * 6, (3, 1): [x // 3 for x in range(6)],
     (3, 2): [x % 3 for x in range(6)]})          # 2 values at a, 3 at b, pairs over X
print("test sheaf F: sections over each open", *F[0])
assert is_sheaf(TWO, F, "open")
left, right = list(nat(TWO, P2, F)), list(nat(TWO, P, F))
pulled = {tuple(tuple(th[i][eta[(i, a)]] for a in range(P[0][i])) for i in range(4)) for th in left}
print("maps aP -> F", len(left), "| maps P -> F", len(right), "| distinct after the unit", len(pulled))
assert len(left) == len(pulled) and pulled == set(right)   # composing with the unit: a bijection
Q3 = sheafify(TWO, const(TWO, 3), "open")[1]
PQ = sheafify(TWO, times(P, const(TWO, 3)), "open")[1]
print("product: a(P x Q) over X", PQ[0][3], "| aP x aQ over X", P2[0][3] * Q3[0][3])
assert PQ[0] == [a * b for a, b in zip(P2[0], Q3[0])]
A1 = sheafify(TWO, const(TWO, 1), "open")[1][0]
print("terminal: a(1) over each open", *A1)
print("what breaks: one plus only, over X", P1[0][3])
broke = {rule: sheafify(TWO, P, rule)[1][0] for rule in ("nonempty", "all", "chaotic")}
for rule, n in broke.items():
    print(f"what breaks: coverage {rule}, over X {n[3]}, over empty {n[0]}")
assert A1 == [1, 1, 1, 1] and P1[0] == [1, 2, 2, 2]           # by hand: a(1) = 1, and Step 1
assert [(n[3], n[0]) for n in broke.values()] == [(2, 2), (1, 1), (2, 2)]   # by hand: What breaks
T3 = sheafify(THREE, const(THREE, 2), "open")[1][0][7], locally_constant(THREE, 7, 2)
print("try: three points, over {a,b,c}", T3[0], "| direct", T3[1])
print("try: values Z/3, over {a,b}", Q3[0][3])
S2, lc = sheafify(SIER, const(SIER, 2), "open")[1], [locally_constant(SIER, u, 2) for u in SIER]
print("try: Sierpinski, over empty, {a}, {a,b}:", *S2[0], "| direct", *lc)
assert S2[0] == lc and T3[0] == T3[1] and Q3[0] == [locally_constant(TWO, u, 3) for u in TWO]  # road 1 = road 2
print("ALL CHECKS PASS")

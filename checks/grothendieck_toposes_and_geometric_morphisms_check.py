# Grothendieck toposes and geometric morphisms -- the check behind the card.
# Standard library only.  A space is (points, opens).  A functor or presheaf on
# the opens is (sizes, maps): sizes[i] elements over opens[i], numbered from 0.
# Road 1: points of the topos found by brute force over functors.  Road 2: the
# points of the space and their stalks.  Road 3: stalks as the Kan-extension
# formula F (x) M, and the adjunction counted on both sides.
from itertools import product

E, H, X = frozenset(), frozenset({1}), frozenset({0, 1})
SIER = ([0, 1], [E, H, X])         # 0 = still running, 1 = halted
DISC = (["a", "b"], [E, frozenset("a"), frozenset("b"), frozenset("ab")])
INDISC = (["a", "b"], [E, frozenset("ab")])

def sieves(opens, U):              # families of opens inside U, closed under shrinking
    ins = [V for V in opens if V <= U]
    fams = [frozenset(V for V, b in zip(ins, bits) if b) for bits in product([0, 1], repeat=len(ins))]
    return [S for S in fams if all(W in S for V in S for W in ins if W <= V)]

def covers(S, V):                  # the members of S inside V have union V
    return frozenset().union(*[W for W in S if W <= V]) == V

def closed(opens, U):              # sieves with j(S) = S, j(S) = the opens S covers
    return [S for S in sieves(opens, U) if S == frozenset(V for V in opens if V <= U and covers(S, V))]

def functors(opens, cap=2):        # every functor from the opens, by inclusion, to sets of size <= cap
    n = len(opens)
    pairs = [(i, j) for i in range(n) for j in range(n) if opens[i] < opens[j]]
    for sizes in product(range(cap + 1), repeat=n):
        for pick in product(*[product(range(sizes[j]), repeat=sizes[i]) for i, j in pairs]):
            mp = dict(zip(pairs, pick)) | {(i, i): tuple(range(sizes[i])) for i in range(n)}
            if all(mp[i, k][m] == mp[j, k][mp[i, j][m]] for i, j in pairs
                   for j2, k in pairs if j2 == j for m in range(sizes[i])):
                yield sizes, mp

def flat(opens, M):                # elements exist, and any two come from one element lower down
    s, mp = M
    els = [(i, m) for i in range(len(opens)) for m in range(s[i])]
    return bool(els) and all(any(opens[k] <= opens[i] and opens[k] <= opens[j] and mp[k, i][r] == m
                                 and mp[k, j][r] == q for k, r in els) for i, m in els for j, q in els)

def cover_ok(opens, M):            # each covering sieve's images fill M(U)
    s, mp = M
    ix = {V: i for i, V in enumerate(opens)}
    return all(len({mp[ix[V], k][m] for V in S for m in range(s[ix[V]])}) == s[k]
               for k, U in enumerate(opens) for S in sieves(opens, U) if covers(S, U))

def at_point(opens, p):            # M_p(V) = one element if p is in V, else none
    s = tuple(1 if p in V else 0 for V in opens)
    return s, {(i, j): (0,) * s[i] for i in range(len(opens)) for j in range(len(opens)) if opens[i] <= opens[j]}

def key(M):
    return M[0], tuple(sorted(M[1].items()))

def tensor(opens, F, M):           # F (x) M: triples (V, section, element), glued along inclusions
    (fs, res), (ms, mp) = F, M
    up = {}
    def find(x):
        while up.get(x, x) != x:
            x = up[x]
        return x
    for (i, j), g in mp.items():
        for a in range(fs[j]):
            for m in range(ms[i]):
                up[find((i, res[j, i][a], m))] = find((j, a, g[m]))
    return len({find((i, a, m)) for i in range(len(opens)) for a in range(fs[i]) for m in range(ms[i])})

def times(F, G):                   # product, open by open
    (fs, fr), (gs, gr) = F, G
    return tuple(a * b for a, b in zip(fs, gs)), {k: tuple(fr[k][x // gs[k[0]]] * gs[k[1]] + gr[k][x % gs[k[0]]]
                                                         for x in range(fs[k[0]] * gs[k[0]])) for k in fr}

def sheaf(now, later, f):          # a sheaf on Sierpinski: 1 over {}, `later` over {1}, `now` over {0,1}
    return (1, later, now), {(0, 0): (0,), (1, 1): tuple(range(later)), (2, 2): tuple(range(now)),
                             (1, 0): (0,) * later, (2, 0): (0,) * now, (2, 1): f}

def homs(A, B):                    # all functions from a set of size A to one of size B
    return list(product(range(B), repeat=A))

def sheaf_maps(F, G):              # (g now, h later) with G's restriction after g = h after F's
    (fs, fr), (gs, gr) = F, G
    return [(g, h) for g in homs(fs[2], gs[2]) for h in homs(fs[1], gs[1])
            if all(gr[2, 1][g[a]] == h[fr[2, 1][a]] for a in range(fs[2]))]

def yn(c):
    return "yes" if c else "no"

pts, opens = SIER
inside, cl = [sum(1 for V in opens if V <= U) for U in opens], [len(closed(opens, U)) for U in opens]
print("Sierpinski space: points 0 (still running), 1 (halted); opens {}, {1}, {0,1}")
print(f"truth values over {{}}, {{1}}, {{0,1}}: opens inside {inside}; closed sieves {cl}; "
      f"all sieves {[len(sieves(opens, U)) for U in opens]}")
JOBS, f = sheaf(3, 2, (0, 0, 1)), (0, 0, 1)       # compile, test, deploy now; pass, fail later
print("jobs sheaf: 3 jobs over {0,1}, 2 exit codes over {1}, restriction (0, 0, 1)")
subs = [(a, b) for a in range(8) for b in range(4) if all(b >> f[x] & 1 for x in range(3) if a >> x & 1)]
maps = [(g, h) for g in product([E, H, X], repeat=3) for h in product([E, H], repeat=2)
        if all(g[x] & H == h[f[x]] for x in range(3))]
chis = {(tuple(X if a >> x & 1 else (H if b >> f[x] & 1 else E) for x in range(3)),
         tuple(H if b >> y & 1 else E for y in range(2))) for a, b in subs}
print(f"subsheaves: {len(subs)}; natural maps into Omega: {len(maps)}; one map per subsheaf: {yn(chis == set(maps))}")
nbhd = [JOBS[0][opens.index(min((U for U in opens if p in U), key=len))] for p in pts]
print(f"stalks from the smallest open around each point: at 0 {nbhd[0]}, at 1 {nbhd[1]}")
rows, bad = {}, {}
for name, (P, O) in [("Sierpinski", SIER), ("discrete {a,b}", DISC), ("indiscrete {a,b}", INDISC)]:
    cands = list(functors(O))
    fl = [M for M in cands if flat(O, M)]
    ok, bad[name] = [M for M in fl if cover_ok(O, M)], [M for M in fl if not cover_ok(O, M)]
    space = {key(at_point(O, p)) for p in P}
    rows[name] = (len(fl), len(ok), len(P), len(space), {key(M) for M in ok} == space)
    print(f"{name}: functors {len(cands)}; flat {len(fl)}; flat and respecting covers {len(ok)}; "
          f"space points {len(P)}, giving {len(space)} distinct functors; same functors: {yn(rows[name][4])}")
cut = [M[0] for M in bad["discrete {a,b}"]]
print(f"discrete {{a,b}}, flat but breaking covers: sizes {cut}, the functors F -> F({{a,b}}) and F -> F({{}})")
pts_M = [at_point(opens, p) for p in pts]
tens = [tensor(opens, JOBS, M) for M in pts_M]
print(f"stalks as F (x) M_p, the Kan-extension formula: at 0 {tens[0]}, at 1 {tens[1]}")
sq = [tensor(opens, times(JOBS, JOBS), M) for M in pts_M]
print(f"products kept: F x F has {sq[0]} at 0 = 3 x 3 and {sq[1]} at 1 = 2 x 2")
skys = [sheaf(2, 1, (0, 0)), sheaf(2, 2, (0, 1))]           # p_* of a 2-element set, at 0 and at 1
adj = [(len(homs(tens[p], 2)), len(sheaf_maps(JOBS, skys[p]))) for p in pts]
for p in pts:
    print(f"adjunction at {p}: stalk to a 2-set {adj[p][0]}, sheaf maps into the skyscraper {adj[p][1]}")
print(f"mistake 1, presheaves with no cover rule: {rows['Sierpinski'][0]} points, not 2")
print(f"mistake 2, indiscrete space: topos points {rows['indiscrete {a,b}'][1]}, space points 2")
ZERO = {(i, 0): (0,) * n for i, n in [(1, 2), (2, 2), (3, 4)]}  # 1 + 1 on discrete {a,b}: 2 at a, 2 at b
TWO = (1, 2, 2, 4), ZERO | {(i, i): tuple(range(n)) for i, n in enumerate((1, 2, 2, 4))} | \
      {(3, 1): tuple(x // 2 for x in range(4)), (3, 2): tuple(x % 2 for x in range(4))}
glob = len([(s, t) for s in range(2) for t in range(2) if ZERO[1, 0][s] == ZERO[2, 0][t]])
gs = tensor(DISC[1], TWO, bad["discrete {a,b}"][0])
print(f"mistake 3, F -> F({{a,b}}) as a point: 1 + 1 has {glob} matching pairs, so it goes to {gs}, not 1 + 1 = 2")
both = ((0, 1, 2), {(0, 0): (), (1, 1): (0,), (2, 2): (0, 1), (0, 1): (), (0, 2): (), (1, 2): (1,)})
lump = tensor(opens, sheaf(1, 1, (0,)), both)
print(f"mistake 4, sum of the two stalks: the one-point sheaf goes to {lump}, not 1")
assert inside == cl == [1, 2, 3] and len(subs) == len(maps) == 15 and chis == set(maps)
assert rows["Sierpinski"][1:] == (2, 2, 2, True) and rows["discrete {a,b}"][1:] == (2, 2, 2, True)
assert rows["indiscrete {a,b}"][1] == 1 and rows["indiscrete {a,b}"][3] == 1 and rows["Sierpinski"][0] == 3
assert tens == nbhd == [3, 2] and sq == [9, 4] and all(a == b for a, b in adj)
assert cut == [(0, 0, 0, 1), (1, 1, 1, 1)] and gs == 4 and lump == 2
print("ALL CHECKS PASS")

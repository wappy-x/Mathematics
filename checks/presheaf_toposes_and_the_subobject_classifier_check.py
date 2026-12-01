# Presheaf categories -- the check behind the card.  Nothing is imported.
# A directed graph is a presheaf on the category with objects V, E and arrows
# s, t : V -> E.  The truth values are built from sieves and, separately, from
# subgraphs; then every subgraph is classified by a map into them, both ways.

def product(choices, repeat):   # every tuple of length repeat drawn from choices
    out = [()]
    for _ in range(repeat):
        out = [t + (c,) for t in out for c in choices]
    return out
def category(arrows):           # arrows: name -> (from, to); identities start "id"
    def comp(g, f):             # g after f; the categories here have no other composites
        return f if g.startswith("id") else g if f.startswith("id") else None
    return arrows, comp
def into(cat, c):
    return [a for a, (_, cod) in cat[0].items() if cod == c]

def sieves(cat, c):             # road one: arrow sets into c, closed under precomposing
    arrows, comp = cat
    out = []
    for bits in product([0, 1], repeat=len(into(cat, c))):
        S = frozenset(a for a, b in zip(into(cat, c), bits) if b)
        if all(comp(f, g) in S for f in S for g in into(cat, arrows[f][0])):
            out.append(S)
    return sorted(out, key=lambda S: (len(S), sorted(S)))
def restrict(cat, S, f):        # pull a sieve on cod f back along f
    return frozenset(g for g in into(cat, cat[0][f][0]) if cat[1](f, g) in S)

def name(S, c):                 # a sieve holding an identity holds every arrow into c
    full = any(a.startswith("id") for a in S)
    if c == "V":
        return "true" if full else "false"
    return "all" if full else "none" if not S else "{" + ",".join(sorted(S)) + "}"

GC = category({"idV": ("V", "V"), "idE": ("E", "E"), "s": ("V", "E"), "t": ("V", "E")})
KC = category({"idN": ("now", "now"), "idL": ("later", "later"), "r": ("later", "now")})
GOP = category({"idV": ("V", "V"), "idE": ("E", "E"), "s": ("E", "V"), "t": ("E", "V")})  # arrows read forwards

# a graph: (vertices, {edge: (source, target)})
OMEGA = (sieves(GC, "V"), {S: (restrict(GC, S, "s"), restrict(GC, S, "t")) for S in sieves(GC, "E")})
BOOL = ([False, True], {"F": (False, False), "T": (True, True)})       # the two truth values of sets
ENDS = (OMEGA[0], {S: st for S, st in OMEGA[1].items() if "idE" not in S})  # edge truth read from ends only
I = ([1, 2], {"e": (1, 2)})                                           # one service, station 1 to 2
RAIL = (["Leeds", "York", "Hull"], {"LY": ("Leeds", "York"), "YL": ("York", "Leeds"),
                                    "YH": ("York", "Hull"), "HL": ("Hull", "Leeds")})

def subgraphs(G):               # every vertex set and edge set, kept if each edge's ends are in
    V, E = G[0], list(G[1])
    out = []
    for bits in product([0, 1], repeat=len(V) + len(E)):
        Av = {v for v, b in zip(V, bits) if b}
        Ae = {e for e, b in zip(E, bits[len(V):]) if b}
        if all(G[1][e][0] in Av and G[1][e][1] in Av for e in Ae):
            out.append((frozenset(Av), frozenset(Ae)))
    return out

def maps(X, Y):                 # every graph map X -> Y, by listing all functions
    XV, XE, YE = X[0], list(X[1]), list(Y[1])
    out = []
    for fv in product(Y[0], repeat=len(XV)):
        m = dict(zip(XV, fv))
        for fe in product(YE, repeat=len(XE)):
            if all(Y[1][y] == (m[X[1][x][0]], m[X[1][x][1]]) for x, y in zip(XE, fe)):
                out.append((m, dict(zip(XE, fe))))
    return out

def chi(X, A):                  # the classifying map of the subgraph A = (Av, Ae)
    Av, Ae = A
    mv = {v: frozenset(["idV"]) if v in Av else frozenset() for v in X[0]}
    me = {e: frozenset((["idE"] if e in Ae else []) + (["s"] if X[1][e][0] in Av else [])
                       + (["t"] if X[1][e][1] in Av else [])) for e in X[1]}
    return mv, me

def true_part(X, phi):          # pull the point "true" back along phi
    return (frozenset(v for v in X[0] if phi[0][v]),
            frozenset(e for e in X[1] if "idE" in phi[1][e]))
def times(X, Y):                # the product graph: pairs of vertices, pairs of edges
    return ([(a, b) for a in X[0] for b in Y[0]],
            {(e, f): ((X[1][e][0], Y[1][f][0]), (X[1][e][1], Y[1][f][1])) for e in X[1] for f in Y[1]})

def power(Y, X):                # Y^X by the Yoneda formula: (Y^X)(c) = maps y(c) x X -> Y
    yV, yE = (["idV"], {}), (["s", "t"], {"idE": ("s", "t")})
    verts = [tuple(m[("idV", v)] for v in X[0]) for m, _ in maps(times(yV, X), Y)]
    edges = {}
    for k, (m, _) in enumerate(maps(times(yE, X), Y)):
        edges[k] = (tuple(m[("s", v)] for v in X[0]), tuple(m[("t", v)] for v in X[0]))
    return verts, edges

def count(X, Y):                # graph maps counted vertex map by vertex map, a separate road
    total = 0
    for fv in product(Y[0], repeat=len(X[0])):
        m, ways = dict(zip(X[0], fv)), 1
        for a, b in X[1].values():
            ways *= sum(1 for st in Y[1].values() if st == (m[a], m[b]))
        total += ways
    return total

print("truth values at V:", [name(S, "V") for S in OMEGA[0]], " at E:", [name(S, "E") for S in OMEGA[1]])
for S, (a, b) in OMEGA[1].items():
    print(f"  edge {name(S, 'E'):6} runs {name(a, 'V'):5} -> {name(b, 'V')}")
yE_subs = subgraphs((["s", "t"], {"idE": ("s", "t")}))
print(f"road two: subgraphs of y(V) {len(subgraphs((['idV'], {})))}, of y(E) {len(yE_subs)}")
print("two-stage sets: sieves at now", [name(S, "now") for S in sieves(KC, "now")],
      "at later", [name(S, "later") for S in sieves(KC, "later")])
print("arrows read forwards (cosieves): values at V", len(sieves(GOP, "V")), "at E", len(sieves(GOP, "E")))
A1 = (frozenset([1]), frozenset())
m1 = chi(I, A1)
print(f"one service, subgraph 'station 1 only': 1 -> {name(m1[0][1], 'V')}, 2 -> {name(m1[0][2], 'V')}, e -> {name(m1[1]['e'], 'E')}")
works = (frozenset(["Leeds", "York"]), frozenset(["LY"]))
mw = chi(RAIL, works)
print("engineering day, stations:", ", ".join(f"{v} {name(mw[0][v], 'V')}" for v in RAIL[0]))
print("engineering day, services:", ", ".join(f"{e} {name(mw[1][e], 'E')}" for e in RAIL[1]))
by_open = []
for bits in product([0, 1], repeat=3):                      # rail subgraphs, grouped by open stations
    open_ = frozenset(v for v, b in zip(RAIL[0], bits) if b)
    n = sum(1 for A in subgraphs(RAIL) if A[0] == open_)
    by_open.append(f"{'+'.join(v for v in RAIL[0] if v in open_) or 'none'} {n}")
print("rail subgraphs by open stations:", ", ".join(by_open))
for label, X in (("one service", I), ("rail", RAIL)):
    subs, phis = subgraphs(X), maps(X, OMEGA)
    back = all(chi(X, true_part(X, p)) == p for p in phis)
    forth = all(true_part(X, chi(X, A)) == A for A in subs)
    print(f"{label}: subgraphs {len(subs)}, maps to Omega {len(phis)}, counted {count(X, OMEGA)}, "
          f"round trips {'yes' if back and forth else 'no'}")
    print(f"  mistake, any vertex and edge sets: {2 ** (len(X[0]) + len(X[1]))}; "
          f"maps to two truth values: {len(maps(X, BOOL))}; to ends-only Omega: {len(maps(X, ENDS))}")
    assert len(subs) == len(phis) == count(X, OMEGA)     # three roads, one count
    assert back and forth                                   # subgraph -> map -> subgraph, and back
P = power(OMEGA, I)
lhs, rhs = count(times(RAIL, I), OMEGA), count(RAIL, P)
print(f"exponential Omega^I: {len(P[0])} vertices, {len(P[1])} edges; maps rail x I -> Omega {lhs}, "
      f"rail -> Omega^I {rhs}, subgraphs of rail x I {len(subgraphs(times(RAIL, I)))}")
yE_as_sieves = sorted(sorted(set(A[0]) | ({"idE"} if A[1] else set())) for A in yE_subs)
assert [len(OMEGA[0]), len(OMEGA[1]), len(P[0]), len(P[1])] == [2, 5, 4, 20]   # by hand: 2 x 2 and 5 x 2 x 2
assert yE_as_sieves == sorted(sorted(S) for S in OMEGA[1])  # sieves on E = subgraphs of y(E)
assert times(RAIL, I)[1] == {(x, "e"): ((a, 1), (b, 2)) for x, (a, b) in RAIL[1].items()}  # rail x I, by hand
assert [name(m1[0][1], "V"), name(m1[0][2], "V"), name(m1[1]["e"], "E")] == ["true", "false", "{s}"]
assert [len(sieves(KC, "now")), len(sieves(GOP, "V")), len(sieves(GOP, "E"))] == [3, 5, 2]
assert lhs == rhs == len(subgraphs(times(RAIL, I))) == 170  # currying, the classifier, and 5 x 34 by hand
print("ALL CHECKS PASS")

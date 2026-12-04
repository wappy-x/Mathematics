# p-groups, nilpotent groups and the Frattini subgroup -- the check behind the
# card.  Every group is a set of shuffles of a few points, built from its
# generators.  Subgroups, centres, both central series, maximal subgroups and
# fewest generators are all found by brute force, then set against the theorems.
from itertools import combinations

def mul(a, b):                          # do b first, then a
    return tuple(a[i] for i in b)

def inv(a):                             # the undo: sends a[i] back to i
    return tuple(sorted(range(len(a)), key=lambda i: a[i]))

def comm(a, b):                         # the commutator a^-1 b^-1 a b
    return mul(mul(inv(a), inv(b)), mul(a, b))

def span(gens, n):                      # the subgroup a list of shuffles generates
    e = tuple(range(n))
    seen, todo = {e}, [e]
    while todo:
        x = todo.pop()
        for g in gens:
            y = mul(g, x)
            if y not in seen:
                seen.add(y)
                todo.append(y)
    return frozenset(seen)

def cycles(n, *cs):                     # a shuffle of n points, written as cycles
    p = list(range(n))
    for c in cs:
        for i, x in enumerate(c):
            p[x] = c[(i + 1) % len(c)]
    return tuple(p)

def subgroups(G, n):                    # cyclic subgroups, then joins until nothing new
    subs = {span([g], n) for g in G}
    while True:
        more = subs | {span(list(A | B), n) for A in subs for B in subs}
        if more == subs:
            return subs
        subs = more

def order(g):
    k, x = 1, g
    while x != tuple(range(len(g))):
        x, k = mul(g, x), k + 1
    return k

def normaliser(G, H):
    return frozenset(g for g in G if all(mul(mul(g, h), inv(g)) in H for h in H))

def study(G, n, small):
    e, subs = tuple(range(n)), subgroups(G, n)
    up = [frozenset([e])]                # upper series: Z(i+1) = what is central modulo Z(i)
    while True:
        z = frozenset(g for g in G if all(comm(g, x) in up[-1] for x in G))
        if z == up[-1]:
            break
        up.append(z)
    low = [G]                            # lower series: gamma(i+1) = [gamma(i), G]
    while True:
        c = span([comm(a, x) for a in low[-1] for x in G], n)
        if c == low[-1]:
            break
        low.append(c)
    primes = [q for q in range(2, len(G) + 1) if len(G) % q == 0 and all(q % m for m in range(2, q))]
    top = {q: max(q ** k for k in range(6) if len(G) % q ** k == 0) for q in primes}
    syl = {q: [H for H in subs if len(H) == top[q]] for q in primes}
    proper = [H for H in subs if len(H) < len(G)]
    maxl = [H for H in proper if not any(H < K for K in proper)]
    s = dict(G=G, up=up, low=[len(c) for c in low], syl=syl, maxl=maxl, phi=frozenset.intersection(*maxl),
             nil=[up[-1] == G, len(low[-1]) == 1, all(len(v) == 1 for v in syl.values())],
             grow=all(len(normaliser(G, H)) > len(H) for H in proper), orders=sorted(order(g) for g in G))
    s["sq"] = span([mul(g, g) for g in G] + [comm(a, b) for a in G for b in G], n)
    if small:                            # every generating set, by brute force over all subsets
        gens = [S for k in range(len(G)) for S in combinations(sorted(G), k) if span(list(S), n) == G]
        s["d"] = min(len(S) for S in gens)
        s["irred"] = sorted({len(S) for S in gens if all(span(list(S[:i] + S[i + 1:]), n) != G for i in range(len(S)))})
    return s

yn = lambda b: "yes" if b else "no"
r, f = cycles(4, (0, 1, 2, 3)), cycles(4, (1, 3))
groups = [("Z/8", [cycles(8, range(8))], 8), ("Z/4 x Z/2", [cycles(6, (0, 1, 2, 3)), cycles(6, (4, 5))], 6),
          ("(Z/2)^3", [cycles(6, (0, 1)), cycles(6, (2, 3)), cycles(6, (4, 5))], 6), ("D4", [r, f], 4),
          ("Q8", [cycles(8, (0, 1, 3, 6), (2, 5, 7, 4)), cycles(8, (0, 2, 3, 7), (1, 4, 6, 5))], 8)]
res = {}
for name, gens, n in groups:
    s = res[name] = study(span(gens, n), n, True)
    print(f"{name}: centre {len(s['up'][1])}; upper {[len(z) for z in s['up']]}; lower {s['low']}; "
          f"class {len(s['up']) - 1}; nilpotent by upper, lower, Sylow: {' '.join(map(yn, s['nil']))}")
    print(f"   maximal {len(s['maxl'])}; Frattini {len(s['phi'])}; P^2[P,P] {len(s['sq'])}; "
          f"quotient {len(s['G']) // len(s['phi'])} = 2^{s['d']}; fewest generators {s['d']}; irredundant sizes {s['irred']}")
    print(f"   element orders {s['orders']}; normalisers grow: {yn(s['grow'])}")
e4 = tuple(range(4))
key, names, rk = ["1", "r", "r2", "r3", "f", "rf", "r2f", "r3f"], {}, e4
for k in range(4):                       # name r^k as rk, and r^k after the flip f as rkf
    names[rk], names[mul(rk, f)], rk = key[k], key[k + 4], mul(r, rk)
show = lambda H: "{" + ", ".join(sorted((names[h] for h in H), key=key.index)) + "}"
d4 = res["D4"]
print("D4 maximal subgroups:", "  ".join(sorted(show(H) for H in d4["maxl"])))
print(f"D4 Frattini subgroup, their overlap: {show(d4['phi'])}; equals the centre: {yn(d4['phi'] == d4['up'][1])}")
s3 = study(span([cycles(3, (0, 1)), cycles(3, (0, 1, 2))], 3), 3, True)
t = span([cycles(3, (0, 1))], 3)
print(f"S3: centre {len(s3['up'][-1])}; upper {[len(z) for z in s3['up']]} stalls; lower {s3['low']} stalls; "
      f"nilpotent by upper, lower, Sylow: {' '.join(map(yn, s3['nil']))}")
print(f"   Sylow 2-subgroups {len(s3['syl'][2])}, Sylow 3-subgroups {len(s3['syl'][3])}; "
      f"{{1, (0 1)}} has normaliser of size {len(normaliser(s3['G'], t))}; normalisers grow: {yn(s3['grow'])}")
S4 = span([cycles(4, (0, 1)), r], 4)
s4 = study(S4, 4, False)
P2 = s4["syl"][2][0]
sp = study(P2, 4, False)
print(f"S4: centre {len(s4['up'][-1])}; nilpotent by upper, lower, Sylow: {' '.join(map(yn, s4['nil']))}; "
      f"Sylow 2-subgroups {len(s4['syl'][2])}, Sylow 3-subgroups {len(s4['syl'][3])}")
print(f"   a Sylow 2-subgroup: order {len(P2)}, class {len(sp['up']) - 1}, element orders {sp['orders']}")
A4 = span([cycles(4, (0, 1, 2)), cycles(4, (1, 2, 3))], 4)
P3 = span([cycles(4, (0, 1, 2))], 4)
N = normaliser(S4, P3)
NH = {mul(a, b) for a in N for b in A4}
print(f"Frattini argument in S4: H = A4 of order {len(A4)}, P of order {len(P3)} inside it, N(P) of order {len(N)}, "
      f"N(P) meets A4 in {len(N & A4)}; N(P)A4 has {len(NH)} members")
z6 = study(span([cycles(6, range(6))], 6), 6, True)
print(f"mistake 1, log base 2 of the order of D4: {len(d4['G']).bit_length() - 1} generators; true count {d4['d']}")
zc = span([comm(a, b) for a in res['Z/8']['G'] for b in res['Z/8']['G']], 8)
print(f"mistake 2, Z/8 with [P,P] alone for the Frattini subgroup: [P,P] has {len(zc)} member, "
      f"quotient {8 // len(zc)}, so {(8 // len(zc)).bit_length() - 1} generators; true count {res['Z/8']['d']}")
print(f"mistake 3, Z/6 is no p-group: Frattini {len(z6['phi'])}, quotient {6 // len(z6['phi'])}; "
      f"irredundant generating sets of sizes {z6['irred']}")
for name, _, _ in groups:
    s = res[name]
    assert s["phi"] == s["sq"]                                       # intersection of maximals = P^2[P,P]
    assert len(s["G"]) // len(s["phi"]) == 2 ** s["d"] and s["irred"] == [s["d"]]  # Burnside: quotient 2^d, d by search
    assert len(s["maxl"]) == 2 ** s["d"] - 1                         # maximal subgroups = hyperplanes
    assert s["nil"] == [True, True, True] and s["grow"]
assert [len(res[g]["up"]) - 1 for g, _, _ in groups] == [1, 1, 1, 2, 2]
assert len({tuple(res[g]["orders"]) for g, _, _ in groups}) == 5      # five different groups
assert s3["nil"] == [False, False, False] and not s3["grow"] and len(s3["syl"][2]) == 3
assert sp["orders"] == d4["orders"] and len(NH) == len(S4) == 24
assert z6["irred"] == [1, 2]
print("ALL CHECKS PASS")

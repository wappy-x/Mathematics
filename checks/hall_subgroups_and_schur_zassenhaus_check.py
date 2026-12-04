# Hall subgroups and Schur-Zassenhaus -- the check behind the card.  Standard
# library only.  Shuffles are tuples p, p[i] = where point i goes; p*q does q
# first.  Road 1 builds complements by averaging transversals (the proof);
# road 2 finds every subgroup by brute force over pairs of generators; road 3
# counts the conjugates of one subgroup.  All three must agree.
from itertools import permutations, product

def mul(p, q): return tuple(p[i] for i in q)
def inv(p):
    r = [0] * len(p)
    for i, x in enumerate(p): r[x] = i
    return tuple(r)
def closure(gens):                           # the subgroup a set of shuffles makes
    e = tuple(range(len(gens[0]))); out, todo = {e}, [e]
    while todo:
        x = todo.pop()
        for g in gens:
            y = mul(g, x)
            if y not in out: out.add(y); todo.append(y)
    return frozenset(out)
def even(p): return sum(p[i] > p[j] for i in range(len(p)) for j in range(i + 1, len(p))) % 2 == 0
def cyc(p):                                  # cycle notation, points 1 to n
    seen, s = set(), ""
    for i in range(len(p)):
        if i in seen or p[i] == i: continue
        c, j = [], i
        while j not in seen: seen.add(j); c.append(str(j + 1)); j = p[j]
        s += "(" + "".join(c) + ")"
    return s or "e"
def gen(H): return "<" + cyc(min(x for x in H if x != tuple(range(len(x))))) + ">"
def subgroups(G, k):                         # road 2: every subgroup made by two members
    return sorted({H for a in G for b in G for H in [closure([a, b])] if len(H) == k}, key=sorted)
def conjugates(G, H): return {frozenset(mul(mul(g, h), inv(g)) for h in H) for g in G}
def derived(G):                              # sizes down the commutator chain
    sizes = [len(G)]
    while True:
        D = closure([mul(mul(inv(a), inv(b)), mul(a, b)) for a in G for b in G])
        if len(D) == len(G): return sizes
        G = D; sizes.append(len(G))
def yn(c): return "yes" if c else "no"

S4 = list(permutations(range(4))); A4 = [p for p in S4 if even(p)]
A5 = [p for p in permutations(range(5)) if even(p)]
D15 = sorted(closure([tuple((i + 1) % 15 for i in range(15)), tuple(-i % 15 for i in range(15))]))
e4 = tuple(range(4)); V = closure([(1, 0, 3, 2), (2, 3, 0, 1)])
cosets = sorted({frozenset(mul(n, t) for n in V) for t in A4}, key=min)
print(f"A4 has {len(A4)} members; V = {sorted(cyc(v) for v in V)}; index {len(cosets)}")
cube = {v: mul(v, mul(v, v)) for v in V}
print(f"cubing on V sends each member to itself: {yn(all(cube[v] == v for v in V))}, so it is a bijection")
trans = list(product(*[sorted(c) for c in cosets]))
def diff(S, T):                              # the product of s t^-1 over the cosets, in V
    d = e4
    for s, t in zip(S, T): d = mul(d, mul(s, inv(t)))
    return d
def coset_of(x): return next(i for i, c in enumerate(cosets) if x in c)
def act(g, T):                               # g times every member, re-sorted by coset
    r = [None] * len(T)
    for t in T: r[coset_of(mul(g, t))] = mul(g, t)
    return tuple(r)
C3 = closure([(1, 2, 0, 3)]); T0 = tuple(next(x for x in c if x in C3) for c in cosets)
cls = {}
for T in trans: cls.setdefault(diff(T, T0), []).append(T)
print(f"transversals: {len(cosets[0])}^{len(cosets)} = {len(trans)}; T0 = {[cyc(t) for t in T0]}")
print(f"classes (same difference from T0): {len(cls)}, sizes {[len(c) for c in cls.values()]}")
shift = all(diff(act(n, T0), T0) == cube[n] for n in V)
print(f"n*T0 differs from T0 by n^3, for every n in V: {yn(shift)}")
def fix(T): return frozenset(g for g in A4 if diff(act(g, T), T) == e4)   # who keeps T's class
stab = sorted({fix(c[0]) for c in cls.values()}, key=sorted)
print(f"the class of T0 is fixed by {gen(fix(T0))}; the class of (12)(34)*T0 by {gen(fix(act((1, 0, 3, 2), T0)))}")
print(f"stabilisers of the 4 classes (road 1): {[gen(H) for H in stab]}")
brute = [H for H in subgroups(A4, 3) if len(H & V) == 1]
print(f"complements of V by brute force (road 2): {[gen(H) for H in brute]}")
conjV = sorted(conjugates(V, stab[0]), key=sorted)
print(f"conjugates of {gen(stab[0])} by members of V (road 3): {[gen(H) for H in conjV]}")
print(f"three roads, one list of complements: {yn(stab == brute == conjV)}")
def hall(name, G, primes):
    n = len(G); print(f"{name}: order {n}; derived chain sizes {derived(list(G))}")
    for r in range(1, len(primes)):
        for pi in [c for c in product(primes, repeat=r) if list(c) == sorted(set(c))]:
            k = 1
            for p in pi:
                while n % (k * p) == 0 and (n // k) % p == 0: k *= p
            Hs = subgroups(G, k); nc = len(conjugates(G, Hs[0])) if Hs else 0
            print(f"  pi = {{{", ".join(map(str, pi))}}}: Hall order {k}, found {len(Hs)}, conjugates of the first {nc}")
            out[(name, k)] = (len(Hs), nc)
out = {}
hall("D15", D15, [2, 3, 5]); hall("S4", S4, [2, 3]); hall("A5", A5, [2, 3, 5])
H15 = subgroups(D15, 15)[0]
print(f"D15 is the 30 symmetries of a 15-gon; its group of order 15 is cyclic: {yn(any(len(closure([g])) == 15 for g in H15))}")
orders = {}
for g in A5:
    k, x = 1, g
    while x != tuple(range(5)): x = mul(g, x); k += 1
    orders[k] = orders.get(k, 0) + 1
C5 = closure([(1, 2, 3, 4, 0)])
nC5 = sum(1 for g in A5 if conjugates([g], C5) == {C5})
print(f"A5 element orders {dict(sorted(orders.items()))}: none of order 15, so no cyclic group of 15")
print(f"A5 normaliser of <(12345)> has order {nC5} < 20, so no group of 20 (its Sylow 5 would be normal)")
Z4 = sorted(closure([(1, 2, 3, 0)])); N2 = closure([(2, 3, 0, 1)])
z4c = [H for H in subgroups(Z4, 2) if len(H & N2) == 1]
print(f"mistake 1, 4-clock with N = {{0, 2}}, orders 2 and 2: complements {len(z4c)}")
Nv = closure([(1, 0, 3, 2)]); vc = [H for H in subgroups(sorted(V), 2) if len(H & Nv) == 1]
print(f"mistake 2, V over <(12)(34)>: complements {len(vc)}, conjugate in V: {yn(vc[1] in conjugates(V, vc[0]))}")
print(f"mistake 3, A5 has Hall orders 15 and 20? found {out[('A5', 15)][0]} and {out[('A5', 20)][0]}")
print(f"mistake 4, A4 has order 6 (2-part of 12 is 4)? found {len(subgroups(A4, 6))}")
assert stab == brute == conjV and fix(T0) == C3 and len(stab) == 4 and [len(c) for c in cls.values()] == [16] * 4
assert all(out[("D15", k)][0] > 0 for k in [2, 3, 5, 6, 10, 15]) and out[("D15", 6)] == (5, 5)
assert all(a == b for a, b in out.values() if a) and out[("S4", 8)] == (3, 3)
assert any(len(closure([g])) == 15 for g in H15) and 15 not in orders and nC5 == 10
assert out[("A5", 12)] == (5, 5) and len(z4c) == 0 and len(vc) == 2
assert derived(D15)[-1] == derived(S4)[-1] == 1 and derived(A5) == [60]   # solvable, solvable, not
assert out[("A5", 15)][0] == out[("A5", 20)][0] == 0 and not subgroups(A4, 6)
assert vc[1] not in conjugates(V, vc[0])                     # V's two complements: not conjugate
print("ALL CHECKS PASS")

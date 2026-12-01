# Algebras for a monad -- the check behind the card.  Nothing is imported.
# Part 1 finds the list-monad algebras on the bits {0, 1} by brute force over
# every table on lists up to length 3, and the monoids on {0, 1} from binary
# operations, and matches them.  Part 2 does the Maybe monad and its Kleisli
# arrows.  Part 3 does vector spaces over F2.  Part 4 counts spaces on small
# sets, where the discrete-space adjunction gives the identity monad.
B = (0, 1)
NAMES = {6: "parity (2-hour clock)", 9: "parity, labels swapped", 8: "all clear (AND)", 14: "any alarm (OR)"}

def lists(n):                           # every bit list of length 0 to n, shortest first
    out, layer = [()], [()]
    for _ in range(n):
        layer = [l + (b,) for l in layer for b in B]
        out += layer
    return out

L3 = lists(3)
POS = {l: i for i, l in enumerate(L3)}

def nests(k, room):                     # every list of k chunks, joined length at most room
    if k == 0:
        return [()]
    return [(c,) + r for c in L3 if len(c) <= room for r in nests(k - 1, room - len(c))]

NESTS = [n for k in range(4) for n in nests(k, 3)]

def join(n):                            # mu, flatten: join a list of lists end to end
    out = ()
    for c in n:
        out += c
    return out

def ev(t, l): return (t >> POS[l]) & 1  # a table t gives each short list one bit
def unit_law(t): return all(ev(t, (b,)) == b for b in B)
def flat_law(t): return all(ev(t, join(n)) == ev(t, tuple(ev(t, c) for c in n)) for n in NESTS)
def op(c, x, y): return (c >> (2 * x + y)) & 1   # binary operation number c, 0 to 15
def fold(c, e, xs):                     # multiply a list out, from the identity
    acc = e
    for x in xs:
        acc = op(c, acc, x)
    return acc
def table(c, e): return sum(fold(c, e, l) << POS[l] for l in L3)
def yn(claim): return "yes" if claim else "no"

tables = range(2 ** len(L3))
algebras = [t for t in tables if unit_law(t) and flat_law(t)]
only_unit = sum(1 for t in tables if unit_law(t))
flat_only = [t for t in tables if flat_law(t) and t not in algebras]
only_flat = len(flat_only) + len(algebras)
assoc = [c for c in range(16) if all(op(c, op(c, x, y), z) == op(c, x, op(c, y, z))
                                     for x in B for y in B for z in B)]
monoids = [(c, e) for c in assoc for e in B if all(op(c, e, x) == x == op(c, x, e) for x in B)]
back = sorted((sum(ev(t, (x, y)) << (2 * x + y) for x in B for y in B), ev(t, ())) for t in algebras)
print(f"bit lists up to length 3: {len(L3)}; tables on them: {len(tables)}")
print(f"flatten law checked on {len(NESTS)} lists of chunks")
print(f"tables keeping the unit law: {only_unit}; the flatten law: {only_flat}; both: {len(algebras)}")
print(f"the {len(flat_only)} tables keeping only the flatten law are constant: {yn(flat_only == [0, 2 ** 15 - 1])}")
print(f"binary operations: 16; associative: {len(assoc)}; with an identity, monoids: {len(monoids)}")
print(f"labelled structures with a constant and an operation, no laws: {16 * 2}")
for c, e in monoids:
    print(f"monoid {NAMES[c]}: 00->{op(c,0,0)} 01->{op(c,0,1)} 10->{op(c,1,0)} 11->{op(c,1,1)}, "
          f"identity {e}; its fold is an algebra: {yn(table(c, e) in algebras)}")
print(f"every algebra read back as (operation, identity) is a monoid: {yn(back == sorted(monoids))}")
FUNS = [(0, 0), (0, 1), (1, 0), (1, 1)]   # every function from bits to bits
maps = [(i, j, h) for i, s in enumerate(algebras) for j, t in enumerate(algebras) for h in FUNS
        if all(h[ev(s, l)] == ev(t, tuple(h[x] for x in l)) for l in L3)]
hom_a = [sum(1 for m in maps if m[:2] == (i, j)) for i in range(4) for j in range(4)]
order = sorted(monoids, key=lambda m: table(*m))
hom_m = [sum(1 for h in FUNS if h[e] == f and all(h[op(c, x, y)] == op(d, h[x], h[y]) for x in B for y in B))
         for c, e in order for d, f in order]
print(f"algebra maps over the 16 pairs: {sum(hom_a)}; monoid maps: {sum(hom_m)}; pair by pair equal: {yn(hom_a == hom_m)}")
msg, cut = [1, 0, 1, 1, 0, 0, 1], 2         # the 7-bit code of the letter Y
parts = [fold(6, 0, msg[:cut]), fold(6, 0, msg[cut:])]
print(f"parity of {msg}: whole {fold(6, 0, msg)}; chunks {msg[:cut]} {msg[cut:]} give {parts}, then {fold(6, 0, parts)}")
def major(xs): return 1 if 2 * sum(xs) > len(xs) else 0
chunks = [(1, 1, 0), (1, 1, 0), (0, 0, 0, 0, 0)]
votes = [major(c) for c in chunks]
print(f"majority: whole list {major(join(chunks))}; chunk votes {votes}, then {major(votes)}")
print(f"majority table up to length 3 keeps the flatten law: "
      f"{yn(flat_law(sum(major(l) << POS[l] for l in L3)))}")

N, TB = 2, (0, 1, 2)                    # Maybe: 0, 1 are just 0, just 1; 2 is nothing
def mu(m): return m if m < 3 else N     # Maybe of Maybe: 0..2 = just m, 3 = nothing
maybe_alg = [a for a in [(p, q, r) for p in B for q in B for r in B]
             if a[0] == 0 and a[1] == 1 and all(a[mu(m)] == a[a[m] if m < 3 else N] for m in range(4))]
print(f"Maybe: maps from 0, 1, nothing to bits: 8; algebras: {len(maybe_alg)}; "
      f"chosen points {[a[N] for a in maybe_alg]}")
free_maps = [h for h in [(p, q, r) for p in TB for q in TB for r in TB]
             if all(h[mu(m)] == mu(h[m] if m < 3 else 3) for m in range(4))]
kleisli = [(p, q) for p in TB for q in TB]
print(f"Kleisli arrows from bits to Maybe bits: {len(kleisli)}; maps of free algebras: {len(free_maps)} of 27; "
      f"each is its Kleisli arrow plus nothing to nothing: {yn(sorted(h[:2] for h in free_maps) == kleisli)}")

def f2_law(a, n, plus):                 # n points; subsets as masks; flatten a set of subsets by plus
    if any(a[1 << x] != x for x in range(n)): return False        # the unit law
    for s in range(2 ** 2 ** n):
        mu_s, ta = 0, 0
        for sub in range(2 ** n):
            if s >> sub & 1: mu_s, ta = plus(mu_s, sub), plus(ta, 1 << a[sub])
        if a[mu_s] != a[ta]: return False
    return True
XOR, OR = (lambda p, q: p ^ q), (lambda p, q: p | q)  # F2: keep odd counts; OR: plain union
f2, f2u = ([a for a in [(p, q, r, w) for p in B for q in B for r in B for w in B] if f2_law(a, 2, op)] for op in (XOR, OR))
print(f"F2 vector-space structures on bits: {len(f2)}; zero is {[a[0] for a in f2]}; "
      f"with union flattening instead: {len(f2u)}; free one on 2 letters has {2 ** 2} members")
adds, ors = [0] * 16, [0] * 16          # F2^2 as the 4 points 0..3: add a subset out, or OR it out
for S, x in [(S, x) for S in range(16) for x in range(4) if S >> x & 1]:
    adds[S] ^= x; ors[S] |= x
k4 = [f2_law(t, 4, p) for t in (adds, ors) for p in (XOR, OR)]
print(f"on the 4 points of F2^2: adding out keeps odd-count flattening: {yn(k4[0])}, union: {yn(k4[1])}; "
      f"OR-ing out keeps odd-count: {yn(k4[2])}, union: {yn(k4[3])}")

def topologies(n):                      # families of subsets of n points closed under union, meet
    full, subs = 2 ** n - 1, range(2 ** n)
    fams = [[s for s in subs if f >> s & 1] for f in range(2 ** 2 ** n)]
    return [f for f in fams if 0 in f and full in f and all(a | b in f and a & b in f for a in f for b in f)]
T2 = topologies(2)
def cont(f, s, t): return all(sum(1 << x for x in B if v >> f[x] & 1) in s for v in t)
pairs = [(f, s, t) for s in T2 for t in T2 for f in [(0, 1), (1, 0)] if cont(f, s, t)]
homeo = [p for p in pairs if cont(p[0], p[2], p[1])]
disc, indisc = [0, 1, 2, 3], [0, 3]
id_alg = [a for a in FUNS if all(a[x] == x for x in B) and all(a[a[x]] == a[x] for x in B)]
print(f"topologies on 2 points: {len(T2)}; on 3 points: {len(topologies(3))}; "
      f"identity-monad algebras on 2 points: {len(id_alg)}")
print(f"continuous bijections between them: {len(pairs)}; homeomorphisms: {len(homeo)}")
print(f"functions from indiscrete to discrete bits: 4; continuous: "
      f"{sum(1 for f in [(0, 0), (0, 1), (1, 0), (1, 1)] if cont(f, indisc, disc))}")
bij = [m for m in maps if m[2][0] != m[2][1]]
print(f"bijective algebra maps among the 4 algebras: {len(bij)}; inverse also an algebra map: "
      f"{yn(all((j, i, h) in maps for i, j, h in bij))}")
assert len(algebras) == 4 and len(monoids) == 4               # brute force against monoid search
assert sorted(table(c, e) for c, e in monoids) == algebras and back == sorted(monoids)
assert hom_a == hom_m and len(assoc) == 8                     # the maps match pair by pair
assert fold(6, 0, msg) == fold(6, 0, parts) and major(join(chunks)) != major(votes)
assert [a[N] for a in maybe_alg] == [0, 1] and sorted(h[:2] for h in free_maps) == kleisli
assert len(f2) == 2 and len(T2) == 4 and len(topologies(3)) == 29   # 29: the known count
assert k4 == [True, False, False, True]                       # odd counts are F2's own flattening
assert len(homeo) < len(pairs) and id_alg == [(0, 1)] and all((j, i, h) in maps for i, j, h in bij)
print("ALL CHECKS PASS")

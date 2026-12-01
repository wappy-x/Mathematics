# Sites and Grothendieck topologies -- the check behind the card.  Nothing is imported.
# A small category is a list of arrows (dom, cod) with a table for "f after g"; a sieve
# is a set of arrows into one object, kept as a bit mask.  Every claim is reached twice:
# filter against close up, brute force against a formula, union rule against canonical.

def make_cat(names, arrows, comp):
    return names, arrows, [[comp(f, g) if arrows[f][0] == arrows[g][1] else -1
                            for g in range(len(arrows))] for f in range(len(arrows))]

def bits(m):
    return [i for i in range(m.bit_length()) if m >> i & 1]
def into(cat, c):
    return [f for f, (d, k) in enumerate(cat[1]) if k == c]
def families(cat, c):                      # every set of arrows into c, as masks
    fs = into(cat, c)
    return [sum(1 << fs[i] for i in range(len(fs)) if k >> i & 1) for k in range(1 << len(fs))]

def sieves(cat, c):                        # road one: keep the families closed under shrinking
    t = cat[2]
    return [m for m in families(cat, c)
            if all(t[f][g] < 0 or m >> t[f][g] & 1 for f in bits(m) for g in range(len(t)))]

def generated(cat, c):                     # road two: close every family up, drop repeats
    t = cat[2]
    return sorted({m | sum({1 << t[f][g] for f in bits(m) for g in range(len(t)) if t[f][g] >= 0})
                   for m in families(cat, c)})

def pullback(cat, s, f):                   # the arrows g into dom f with f after g in s
    return sum(1 << g for g in into(cat, cat[1][f][0]) if s >> cat[2][f][g] & 1)

def axioms(cat, J):                        # None if J is a topology, else the first failure
    objs = range(len(cat[0]))
    for c in objs:
        if sum(1 << f for f in into(cat, c)) not in J[c]:
            return ("1", c, 0, 0)
    for c in objs:
        for s in J[c]:
            for f in into(cat, c):
                if pullback(cat, s, f) not in J[cat[1][f][0]]:
                    return ("2", c, s, f)
        for s in J[c]:
            for r in sieves(cat, c):
                if r not in J[c] and all(pullback(cat, r, f) in J[cat[1][f][0]] for f in bits(s)):
                    return ("3", c, s, r)
    return None

def all_topologies(cat):                   # road one: try every choice of covering sieves
    pairs = [(c, s) for c in range(len(cat[0])) for s in sieves(cat, c)]
    found = []
    for k in range(1 << len(pairs)):
        J = [[s for i, (c2, s) in enumerate(pairs) if c2 == c and k >> i & 1] for c in range(len(cat[0]))]
        if axioms(cat, J) is None:
            found.append(J)
    return found

def from_objects(cat, K):                  # road two: S covers c when it holds every arrow from K
    return [[s for s in sieves(cat, c) if all(s >> f & 1 for f in into(cat, c) if K >> cat[1][f][0] & 1)]
            for c in range(len(cat[0]))]

OPEN = [0, 1, 2, 3]                        # open sets of {a, b} as point masks: {}, {a}, {b}, {a,b}
NAME = ["{}", "{a}", "{b}", "{a,b}"]
ARR = [(v, u) for u in OPEN for v in OPEN if v & ~u == 0]
X = make_cat(NAME, ARR, lambda f, g: ARR.index((ARR[g][0], ARR[f][1])))

def union(s):                              # the points lying in some member of a sieve
    return sum({p for f in bits(s) for p in (1, 2) if ARR[f][0] & p})
pts = lambda m: bin(m).count("1")          # how many points an open set holds
def rule(test):                            # covering sieves on each open set, by a test on (S, U)
    return [[s for s in sieves(X, c) if test(s, OPEN[c])] for c in range(4)]
def show(s):
    return "[" + ", ".join(NAME[ARR[f][0]] for f in bits(s)) + "]"
def canonical_ok(J):                       # y(W) a sheaf: members all inside W force U inside W
    return all((OPEN[c] | w) == w for c in range(4) for s in J[c] for w in OPEN
               if all((ARR[f][0] | w) == w for f in bits(s)))

cover = rule(lambda s, u: union(s) == u)
print("sieves on {a,b}: %d of %d families of its open subsets" % (len(sieves(X, 3)), len(families(X, 3))))
for s in sieves(X, 3):
    print("  %-24s covers {a,b}: %s" % (show(s), "yes" if s in cover[3] else "no"))
for c in range(4):
    print("open set %-6s %d sieves, %d covering" % (NAME[c], len(sieves(X, c)), len(cover[c])))
print("sieves in all: %d, covering in all: %d" % (sum(len(sieves(X, c)) for c in range(4)), sum(map(len, cover))))
print("open-cover rule passes the three axioms:", "yes" if axioms(X, cover) is None else "no")
tops = all_topologies(X)
by_d = [from_objects(X, K) for K in range(16)]
print("topologies on the site, by brute force over 2^14 rules: %d" % len(tops))
print("topologies built from a set of open sets K: %d, the same list: %s"
      % (len(by_d), "yes" if sorted(tops) == sorted(by_d) else "no"))
print("the open-cover rule is the one with K = {a}, {b}:", "yes" if by_d[2 | 4] == cover else "no")
good = [J for J in tops if canonical_ok(J)]
canon = [sorted({s for J in good for s in J[c]}) for c in range(4)]
print("canonical topology (largest with every y(W) a sheaf) equals the open-cover rule:",
      "yes" if canon == cover else "no")
no_empty = rule(lambda s, u: union(s) == u and s != 0)
print("refusing the empty sieve on {}: %d covering sieves, topology %s, canonical %s"
      % (sum(len(j) for j in no_empty), "yes" if axioms(X, no_empty) is None else "no",
         "yes" if no_empty == canon else "no"))
half = axioms(X, rule(lambda s, u: 2 * pts(union(s)) >= pts(u)))
print("mistake, half the points cover: axiom %s fails: %s on %s pulled back to %s gives %s"
      % (half[0], show(half[2]), NAME[half[1]], NAME[ARR[half[3]][0]], show(pullback(X, half[2], half[3]))))
most = axioms(X, rule(lambda s, u: pts(u) - pts(union(s)) <= 1))
print("mistake, one point may be missed: axiom %s fails: %s covers %s, locally %s does too, yet misses %d points"
      % (most[0], show(most[2]), NAME[most[1]], show(most[3]), pts(OPEN[most[1]]) - pts(union(most[3]))))
none = axioms(X, [[] for c in range(4)])
print("mistake, no sieve covers: axiom %s fails at %s" % (none[0], NAME[none[1]]))
GA = [(0, 0), (0, 1), (0, 1), (1, 1)]      # the graph shape: idV, s, t : V -> E, idE
G = make_cat(["V", "E"], GA, lambda f, g: g if f in (0, 3) else f)
gt, gd = all_topologies(G), [from_objects(G, K) for K in range(4)]
print("graph shape: sieves on V %d, on E %d; topologies %d by brute force, %d from sets of objects, same: %s"
      % (len(sieves(G, 0)), len(sieves(G, 1)), len(gt), len(gd), "yes" if sorted(gt) == sorted(gd) else "no"))
def euclid(a, b):                          # (x, y, g) with x*a + y*b = g = gcd(a, b)
    if b == 0:
        return (1, 0, a)
    x, y, g = euclid(b, a % b)
    return (y, x - (a // b) * y, g)

primes = [p for p in range(2, 50) if all(p % q for q in range(2, p))]
for f, g in [(2, 3), (2, 6)]:
    x, y, d = euclid(f, g)
    miss = [p for p in primes if f % p == 0 and g % p == 0]
    print("Zariski: D(%d), D(%d): %d*%d + %d*%d = %d; primes below 50 dividing both: %s"
          % (f, g, x, f, y, g, d, miss))
pts_brute = {p: 2 if any((x * x + 1) % p == 0 for x in range(p)) else 1 for p in primes[1:10]}
pts_mod4 = {p: 2 if p % 4 == 1 else 1 for p in primes[1:10]}
shared = {p: [x for x in range(p) if (x * x + 1) % p == 0 and 2 * x % p == 0] for p in primes[:10]}
print("etale: points of Spec Z[i] over p:", " ".join("%d:%d" % (p, pts_brute[p]) for p in primes[1:10]))
print("  roots of x^2 + 1 shared with its derivative 2x: p = 2 %s, odd p up to 29 %s"
      % (shared[2], sorted({x for p in primes[1:10] for x in shared[p]})))

assert all(sieves(X, c) == generated(X, c) for c in range(4)) and sieves(G, 1) == generated(G, 1)
assert [len(sieves(X, c)) for c in range(4)] == [2, 3, 3, 6] and [len(j) for j in cover] == [2, 1, 1, 2]
assert axioms(X, cover) is None and sorted(tops) == sorted(by_d) and len(tops) == 16
assert canon == cover and no_empty != canon and axioms(X, no_empty) is None
assert half[0] == "2" and most[0] == "3" and none[0] == "1"
assert [len(sieves(G, 0)), len(sieves(G, 1)), len(gt)] == [2, 5, 4]
assert euclid(2, 3) == (-1, 1, 1) and pts_brute == pts_mod4 and shared[2] == [1]
assert sorted(gt) == sorted(gd) and all(shared[p] == [] for p in primes[1:10])
print("ALL CHECKS PASS")

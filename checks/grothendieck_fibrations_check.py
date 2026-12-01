# Fibrations and the Grothendieck construction -- the check behind the card.
# Nothing is imported.  The base B is 0 -> 1: two tables and one foreign key.
# Table 1 holds staff a, b, c; table 0 holds teams x, y; the key sends a, b to
# x and c to y.  Every fibre here is a preorder, so an arrow of the total
# category is fixed by its base arrow, its source and its target.
BASE = [(0, 0), (1, 1), (0, 1)]                      # (source, target); (0, 1) is u
KEY = {"a": "x", "b": "x", "c": "y"}

def reindex(f, X):                                   # F(f) on objects of fibre f[1]
    return KEY[X] if f == (0, 1) else X

def build(fibre, rel):                               # the Grothendieck construction
    objs = [(i, X) for i in (0, 1) for X in fibre[i]]
    arrs = [(f, (f[0], Y), (f[1], X)) for f in BASE for X in fibre[f[1]]
            for Y in fibre[f[0]] if (Y, reindex(f, X)) in rel[f[0]]]
    return objs, arrs

def cartesian(arrs, phi):                            # road one: the universal property
    f, e1, e = phi
    for g, e2, t in arrs:
        if t != e:
            continue
        for h in BASE:                               # every h with f o h = g
            if h[0] == e2[0] and h[1] == e1[0] and (h[0], f[1]) == g:
                if sum(1 for a in arrs if a == (h, e2, e1)) != 1:
                    return False
    return True

def show(a):
    f, (j, Y), (i, X) = a
    return f"{Y}->{X}"

refl = lambda S: {(s, s) for s in S}
T = {0: ["x", "y"], 1: ["a", "b", "c"]}
disc = {0: refl(T[0]), 1: refl(T[1])}                # discrete fibres: a presheaf
richer = {0: refl(T[0]) | {("x", "y")}, 1: refl(T[1]) | {("a", "b")}}
u = (0, 1)

objs, arrs = build(T, disc)                          # the category of elements
over_u = [a for a in arrs if a[0] == u]
print(f"category of elements: {len(objs)} objects, {len(over_u)} non-identity arrows: "
      + ", ".join(show(a) for a in over_u))
lifts = {X: [show(a) for a in over_u if a[2] == (1, X) and cartesian(arrs, a)] for X in T[1]}
print("cartesian lifts of u ending at a, b, c: " + "; ".join(f"{X}: {lifts[X]}" for X in T[1]))
print(f"formula lift D(u)(e): {[KEY[X] + '->' + X for X in T[1]]}")
fib = all(any(a[0] == f and a[2] == e and cartesian(arrs, a) for a in arrs)
          for f in BASE for e in objs if e[0] == f[1])
print(f"every base arrow lifts at every object above its target: {'yes' if fib else 'no'}")
starts = [show(a) for a in over_u if a[1] == (0, "x")]
dang = [a for a in arrs if a[1] != (0, "y") and a[2] != (0, "y")]
n_dang = sum(1 for a in dang if a[0] == u and a[2] == (1, "c") and cartesian(dang, a))
print(f"mistake 1, row y deleted: lifts of u ending at c = {n_dang}, not a fibration")
print(f"mistake 2, arrows over u starting at x: {len(starts)} {starts}, so no unique push forward")

objs2, arrs2 = build(T, richer)                      # fibres with one arrow each
counts = [sum(1 for a in arrs2 if a[0] == f) for f in BASE]
print(f"Grothendieck construction: {len(objs2)} objects, {len(arrs2)} arrows "
      f"({counts[1]} over id_1, {counts[0]} over id_0, {counts[2]} over u)")
cart_up = {show(a) for a in arrs2 if a[0] == u and cartesian(arrs2, a)}
cart_iso = {show(a) for a in arrs2 if a[0] == u and a[1][1] == reindex(u, a[2][1])}
print(f"cartesian over u, by universal property: {sorted(cart_up)}; by 'fibre part is an "
      f"identity': {sorted(cart_iso)}")
bad = ((0, 1), (0, "x"), (1, "c"))
print(f"mistake 3, arrow x->c over u is cartesian: {'yes' if cartesian(arrs2, bad) else 'no'}"
      f" (y->c has {sum(1 for a in arrs2 if a == ((0, 0), (0, 'y'), (0, 'x')))} factorisations through it)")
chosen = {X: next(a[1][1] for a in arrs2 if a[0] == u and a[2] == (1, X)
                  and cartesian(arrs2, a)) for X in T[1]}
ok_ab = ((0, 0), (0, chosen["a"]), (0, chosen["b"])) in arrs2
print(f"reindexing read back from chosen lifts: {chosen}; a->b goes to "
      f"{chosen['a']}->{chosen['b']} in fibre 0: {'yes' if ok_ab else 'no'}")

def gcd(a, b):                                       # Euclid's algorithm
    while b:
        a, b = b, a % b
    return a

def linear_maps(k):                                  # brute force: all Z/k -> Z/6, over Z -> Z/6
    total = 0
    for code in range(6 ** k):
        h = [(code // 6 ** m) % 6 for m in range(k)]
        if all(h[(m + n) % k] == (h[m] + h[n]) % 6 for m in range(k) for n in range(k)) and \
           all(h[(r * m) % k] == (r % 6) * h[m] % 6 for r in range(12) for m in range(k)):
            total += 1
    return total

def via_lift(k):                                     # maps Z/k -> phi*N: where does 1 go?
    return sum(1 for v in range(6) if (k % 6) * v % 6 == 0)

ks = list(range(1, 7))
brute, lift, euclid = [linear_maps(k) for k in ks], [via_lift(k) for k in ks], [gcd(k, 6) for k in ks]
print(f"maps Z/k -> N over Z -> Z/6, k = 1..6, by brute force: {brute}")
print(f"the same, as Z-linear maps into N read as a Z-module: {lift}; gcd(k, 6): {euclid}")
into_Z = sum(1 for v in range(-12, 13) if 4 * v == 0)
print(f"mistake 4, through the quotient Z -> Z/6 instead: maps Z/4 -> Z = {into_Z}, against {brute[3]}")

E = {"a": "x", "b": "x", "c": "y"}                   # pullback along a point, and composites
g = {1: "x", 2: "x", 3: "y"}                         # projects 1, 2, 3 run by teams x, x, y
f = {"s": 1, "t": 3}                                 # milestones s, t of projects 1 and 3
fibre_x = sorted(e for e in E if E[e] == "x")
gE = [(p, e) for p in g for e in E if g[p] == E[e]]
fgE = [(m, pe) for m in f for pe in gE if f[m] == pe[0]]
direct = [(m, e) for m in f for e in E if g[f[m]] == E[e]]
flat = sorted((m, pe[1]) for m, pe in fgE)
print(f"fibre over x = pullback along the point x: {fibre_x}")
print(f"pull back along team of project: {len(gE)} pairs; then along project of milestone: "
      f"{len(fgE)}; along the composite at once: {len(direct)}")
print(f"nested and direct pullbacks equal as sets: {'yes' if sorted(fgE) == sorted(direct) else 'no'};"
      f" equal after forgetting the project: {'yes' if flat == sorted(direct) else 'no'}")

assert lifts == {"a": ["x->a"], "b": ["x->b"], "c": ["y->c"]} and fib     # road 1 = formula
assert len(objs) == 5 and len(over_u) == 3 and len(starts) == 2 and n_dang == 0
assert cart_up == cart_iso == {"x->a", "x->b", "y->c"} and len(arrs2) == 11
assert chosen == KEY and ok_ab                                            # F(u) recovered
assert brute == lift == euclid                                            # three roads agree
assert len(gE) == 5 and len(fgE) == len(direct) == 3 and flat == sorted(direct)
print("ALL CHECKS PASS")

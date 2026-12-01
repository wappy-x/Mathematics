# Model categories -- the check behind the card.  Nothing is imported but
# itertools.product, which only lists tuples.  Chain complexes of abelian
# groups in degrees 0 and up.  X = Z/2 in degree 0 is not cofibrant; its
# replacement is QX = (Z --x2--> Z) in degrees 1 and 0, with q = reduce mod 2.
# Arrows in the homotopy category from Z/m to Z/n[1] are counted four ways.
from itertools import product

B = 5                                     # integers searched: -5..5
INTS = range(-B, B + 1)

def yn(claim):
    return "yes" if claim else "no"

def classes(values, moves, n):            # orbits of c under c -> c + move mod n
    seen, count = set(), 0
    for c in values:
        if c not in seen:
            count += 1
            seen |= {(c + t) % n for t in moves}
    return count

def hom(a, b):                            # maps Z/a -> Z/b, as the image c of 1;
    return [c for c in range(b) if a * c % b == 0]   # a = 0 is Z, b = 1 the zero group

def homotopy_road(m, n):                  # chain maps QX_m -> Z/n[1], up to homotopy
    maps = hom(0, n)                      # f_1(1) = c, any c; f_0 = 0 is forced
    return classes(maps, [m * t for t in range(n)], n)   # h_0(1) = t moves c by m t

def injective_road(m, n, D=12):           # target replaced: Z/n -> Q/Z --xn--> Q/Z
    hom_q = hom(m, D)                                     # maps Z/m -> Q/Z, as k/D
    hit = {n * k % D for k in hom_q}                      # image of xn on those maps
    return len(hom_q) // len(hit)

def extension_road(m, n):                 # symmetric 2-cocycles modulo coboundaries
    cells = [(a, b) for a in range(1, m) for b in range(1, m)]
    def f_of(vals):
        f = {(a, b): 0 for a in range(m) for b in range(m)}
        f.update(zip(cells, vals))
        return f
    def cocycle(f):
        return all(f[a, b] == f[b, a] and (f[a, b] + f[(a + b) % m, c] - f[b, c]
                   - f[a, (b + c) % m]) % n == 0
                   for a in range(m) for b in range(m) for c in range(m))
    cocycles = sum(1 for vals in product(range(n), repeat=len(cells)) if cocycle(f_of(vals)))
    bounds = {tuple((g[a] + g[b] - g[(a + b) % m]) % n for a, b in cells)
              for g in ((0,) + rest for rest in product(range(n), repeat=m - 1))}
    return cocycles, len(bounds), cocycles // len(bounds)

def gcd(a, b):                            # Euclid, the textbook value of Ext^1(Z/m, Z/n)
    while b:
        a, b = b, a % b
    return a

# the replacement: q is onto in each degree (degree 1 of Z/2 is 0), and a quasi-iso
onto1, onto0 = True, all(any(x % 2 == r for x in INTS) for r in range(2))
h1 = [x for x in INTS if 2 * x == 0]
cone = (all(x == 0 for x in INTS if -2 * x == 0)                 # Cone(q): Z -> Z -> Z/2,
        and all(any(-2 * y == x for y in INTS) for x in INTS if x % 2 == 0)  # maps -2, mod 2
        and onto0)                        # exact in degrees 2, 1 and 0
print("cofibrant replacement QX: Z --x2--> Z in degrees 1 and 0; q reduces mod 2")
print(f"q onto in degree 1: {yn(onto1)}; in degree 0: {yn(onto0)}")
print(f"H_1(QX), integers x in -{B}..{B} with 2x = 0: {h1}")
print(f"cone of q exact in degrees 2, 1 and 0, so q is a quasi-isomorphism: {yn(cone)}")
# lifting: every map QX -> Z/2 lifts through q to a chain map QX -> QX
lifts = [any(2 * a == 2 * b and b % 2 == c for a in INTS for b in INTS) for c in range(2)]
print(f"lifting: maps QX -> Z/2: {len(lifts)}; each lifts through q: {yn(all(lifts))}")
# Z/2 is not cofibrant: chain maps Z/2 -> QX send 1 to k with k + k = 0
back = [k for k in INTS if 2 * k == 0]
id_lifts = [k for k in back if k % 2 == 1]
print(f"chain maps Z/2 -> QX: {len(back)}; lifts of the identity of Z/2 through q: {len(id_lifts)}")
naive_maps = [(f1, f0) for f1 in hom(1, 2) for f0 in hom(2, 1)]  # degrees 1 and 0
naive = classes([f1 for f1, _ in naive_maps], [0 * h for h in hom(2, 2)], 2)  # h_0 meets d = 0
print(f"chain maps Z/2 -> Z/2[1]: {len(naive_maps)}; up to homotopy: {naive}")
print(f"chain maps QX -> Z/2[1]: {len(hom(0, 2))}; up to homotopy: {homotopy_road(2, 2)}")
cz, bz, ez = extension_road(2, 2)
print(f"extensions of Z/2 by Z/2: cocycles {cz}, coboundaries {bz}, classes {ez}")
print("m n | homotopy classes | injective road | extensions | gcd")
rows = []
for m, n in product((2, 3, 4), repeat=2):
    row = (homotopy_road(m, n), injective_road(m, n), extension_road(m, n)[2], gcd(m, n))
    rows.append(row)
    print(f"{m} {n} | {row[0]} | {row[1]} | {row[2]} | {row[3]}")
# mistake 2: chain maps QX -> QX are (a, b) with 2a = 2b; homotopy moves both by 2h
ends = [(a, b) for a in INTS for b in INTS if 2 * a == 2 * b]
reps = []                                 # a ~ a' when a - a' = 2h for an integer h
for a, _ in ends:
    if not any(a - r == 2 * h for r in reps for h in INTS):
        reps.append(a)
end_classes = len(reps)
print(f"mistake 1, source not replaced: {naive} class, against {homotopy_road(2, 2)}")
print(f"mistake 2, homotopy forgotten: chain maps QX -> QX with entries in -{B}..{B}: "
      f"{len(ends)}; up to homotopy: {end_classes}")
print(f"mistake 3, 0 -> Z/2 taken as a cofibration: lifts of the identity: {len(id_lifts)}")
assert cone and h1 == [0] and all(lifts)                         # q: trivial fibration
assert id_lifts == [] and naive == 1 == len(naive_maps)     # Z/2 is not cofibrant
assert all(r[0] == r[1] == r[2] == r[3] for r in rows)            # four roads agree
assert homotopy_road(2, 2) == 2 and (cz, bz, ez) == (2, 1, 2)
assert len(ends) == 2 * B + 1 and end_classes == gcd(2, 2)
print("ALL CHECKS PASS")

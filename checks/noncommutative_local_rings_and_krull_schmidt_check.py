# Local rings and Krull-Schmidt -- the check behind the card.  Nothing is
# imported.  Every group, ring and map here is finite or exact, and is searched
# in full: Fitting's split on Z/12 and on all 1024 maps of G = Z/4 + Z/2 + Z/2,
# local and non-local endomorphism rings, every way to split G, and the
# failure over Z[sqrt(-5)], where modules have infinite length.
def fitting(f, elems, zero):         # f as a dict; returns n, kernel and image of f^n
    g, n = dict((x, x) for x in elems), 0
    while True:
        g, n = dict((x, f[g[x]]) for x in elems), n + 1
        g2 = dict((x, g[g[x]]) for x in elems)
        ker, im = sorted(x for x in elems if g[x] == zero), sorted(set(g.values()))
        if ker == sorted(x for x in elems if g2[x] == zero) and im == sorted(set(g2.values())):
            return n, ker, im
Z12 = list(range(12))
dbl = dict((x, 2 * x % 12) for x in Z12)
print("Fitting on Z/12 = Z/4 + Z/3, f(x) = 2x; Z/4 sits as [0, 3, 6, 9], Z/3 as [0, 4, 8]")
for k in (1, 2, 3):
    fk = dict((x, pow(2, k) * x % 12) for x in Z12)
    ker, im = sorted(x for x in Z12 if fk[x] == 0), sorted(set(fk.values()))
    print(f"f^{k} = {pow(2, k) % 12}x: kernel {ker}, image {im}, overlap {sorted(set(ker) & set(im))}")
n2, ker2, im2 = fitting(dbl, Z12, 0)
print(f"stable from n = {n2}: f on the kernel 3 -> {dbl[3]} -> {dbl[dbl[3]]}; on the image 4 -> {dbl[4]} -> {dbl[8]}")
sizes = [(k, len(fitting(dict((x, k * x % 12) for x in Z12), Z12, 0)[1])) for k in Z12]
print("all 12 maps x -> kx, size of the nilpotent part:", " ".join(f"{k}:{s}" for k, s in sizes))
chain = lambda n: max((1 + chain(d) for d in range(1, n) if n % d == 0), default=0)  # subgroups of Z/n <-> divisors
print(f"length of Z/12: the longest chain of subgroups 0 < ... < Z/12 has {chain(12)} steps (12 = 2 x 2 x 3)")
G = [(a, b, c) for a in range(4) for b in range(2) for c in range(2)]
O = (0, 0, 0)
def add(x, y):
    return ((x[0] + y[0]) % 4, (x[1] + y[1]) % 2, (x[2] + y[2]) % 2)
def span(gens):
    s, grow = {O}, True
    while grow:
        new = set(add(x, g) for x in s for g in gens) | s
        grow, s = len(new) > len(s), new
    return frozenset(s)
subs = sorted(set(span([x, y, z]) for x in G for y in G for z in G), key=len)
def splits(H):                       # H = A + B with A, B nonzero, A & B = 0
    return any(len(A) * len(B) == len(H) and A & B == {O} and A < H and B < H
               for A in subs for B in subs if len(A) > 1 and len(B) > 1)
indec = [H for H in subs if len(H) > 1 and not splits(H)]
cyclic = all(any(span([h]) == H for h in H) for H in indec)
yn = lambda c: "yes" if c else "no"
decs, k = [], len(indec)
def search(start, chosen, order):    # road one: every set of indecomposables that builds G
    if order == 16 and len(span([h for H in chosen for h in H])) == 16:
        decs.append(sorted((len(H) for H in chosen), reverse=True))
    for i in range(start, k):
        if order * len(indec[i]) <= 16:
            search(i + 1, chosen + [indec[i]], order * len(indec[i]))
search(0, [], 1)
print(f"G = Z/4 + Z/2 + Z/2: {len(G)} elements, {len(subs)} subgroups, {k} indecomposable, all cyclic: {yn(cyclic)}")
print(f"ways to split G into indecomposables: {len(decs)}; piece orders {decs[0]} in every one: {yn(all(d == decs[0] for d in decs))}")
alt = [span([(1, 0, 0)]), span([(2, 1, 0)]), span([(0, 1, 1)])]
print(f"one of them: <(1,0,0)> + <(2,1,0)> + <(0,1,1)>, orders {[len(H) for H in alt]}, "
      f"builds G: {yn(len(span([h for H in alt for h in H])) == 16)}")
two = lambda x: add(x, x)
g2, twoG = [x for x in G if two(x) == O], set(two(x) for x in G)
fourG = set(two(two(x)) for x in G)
print(f"road two, sizes: |G[2]| = {len(g2)} so 3 pieces; |2G| = {len(twoG)} so 1 piece of order 4 or more; |4G| = {len(fourG)}")
times = lambda n, x: ((n * x[0]) % 4, (n * x[1]) % 2, (n * x[2]) % 2)
count, allok = [0, 0, 0], True
for u in G:
    for v in g2:
        for w in g2:
            f = dict((x, add(add(times(x[0], u), times(x[1], v)), times(x[2], w))) for x in G)
            _, ker, im = fitting(f, G, O)
            fi = sorted(f[x] for x in im)
            allok &= len(ker) * len(im) == 16 and set(ker) & set(im) == {O} and fi == im
            count[0 if len(ker) == 1 else 1 if len(im) == 1 else 2] += 1
print(f"endomorphisms of G: {len(G) * len(g2) ** 2}; automorphisms {count[0]}, nilpotent {count[1]}, split both ways {count[2]}; "
      f"kernel + image = G every time: {yn(allok)}; splittings again, by orbits: {count[0]} / (2 x 2) = {count[0] // 4}")
units4 = [a for a in range(4) if any(a * b % 4 == 1 for b in range(4))]
non4 = [a for a in range(4) if a not in units4]
nilp4 = [a for a in range(4) if pow(a, 4, 4) == 0]
print(f"End(Z/4) = Z/4: units {units4}, non-units {non4} = nilpotents {nilp4}, 2 + 2 = {(2 + 2) % 4}, "
      f"closed: {yn(all((a + b) % 4 in non4 for a in non4 for b in non4))}")
non6 = [a for a in range(6) if all(a * b % 6 != 1 for b in range(6))]
print(f"Z/6: non-units {non6}; 2 + 3 = {(2 + 3) % 6}, a unit: {yn((2 + 3) % 6 not in non6)}, so Z/6 is not local")
def mm(X, Y, n):                     # n by n matrices over F_2, as tuples of rows
    return tuple(tuple(sum(X[i][t] * Y[t][j] for t in range(n)) % 2 for j in range(n)) for i in range(n))
def madd(X, Y):
    return tuple(tuple((a + b) % 2 for a, b in zip(r, s)) for r, s in zip(X, Y))
def local(ring, n):
    one = tuple(tuple(int(i == j) for j in range(n)) for i in range(n))
    units = [X for X in ring if any(mm(X, Y, n) == one for Y in ring)]
    non = [X for X in ring if X not in units]
    ideal = all(madd(X, Y) in non and mm(X, R, n) in non and mm(R, X, n) in non
                for X in non for Y in non for R in ring)
    return len(units), len(non), ideal
ml = lambda X: [list(r) for r in X]
lr = lambda t: f"units {t[0]}, non-units {t[1]}, non-units an ideal: {yn(t[2])}"
M2 = [((a, b), (c, d)) for a in range(2) for b in range(2) for c in range(2) for d in range(2)]
L = [((a, b, c), (0, a, d), (0, 0, a)) for a in range(2) for b in range(2) for c in range(2) for d in range(2)]
T2 = [X for X in M2 if X[1][0] == 0]
E11, E22 = ((1, 0), (0, 0)), ((0, 0), (0, 1))
print(f"End(Z/2 + Z/2) = 2 by 2 over F_2: {lr(local(M2, 2))}; E11 + E22 = {ml(madd(E11, E22))}")
print(f"T over F_2, upper triangular: {lr(local(T2, 2))}")
print(f"L, 3 by 3 over F_2 with equal diagonal: {lr(local(L, 3))}")
E12, E23 = ((0, 1, 0), (0, 0, 0), (0, 0, 0)), ((0, 0, 0), (0, 0, 1), (0, 0, 0))
nilL = all(mm(mm(X, X, 3), X, 3) == ((0,) * 3,) * 3 for X in L if X[0][0] == 0)
print(f"in L: E12 E23 = {ml(mm(E12, E23, 3))}, E23 E12 = {ml(mm(E23, E12, 3))}; every non-unit cubes to 0: {yn(nilL)}")
def qm(x, y):                        # (a, b) is a + b sqrt(-5)
    return (x[0] * y[0] - 5 * x[1] * y[1], x[0] * y[1] + x[1] * y[0])
def qa(*xs):
    return (sum(x[0] for x in xs), sum(x[1] for x in xs))
s, t, sb, two_ = (1, 1), (2, 0), (1, -1), (2, 0)
nrm = lambda x: x[0] ** 2 + 5 * x[1] ** 2           # the norm a^2 + 5b^2; a unit has norm 1
norm2 = [(a, b) for a in range(-3, 4) for b in range(-3, 4) if nrm((a, b)) == 2]
Imod2 = {tuple(c % 2 for c in qm(s, (a, b))) for a in range(2) for b in range(2)}   # I mod 2R, as R = Z + Z sqrt(-5)
sq = [qm(t, t), qm(t, s), qm(s, s)]
print(f"Z[sqrt(-5)], I = (2, 1 + sqrt(-5)): R/I has 4 / {len(Imod2)} = {4 // len(Imod2)} elements; elements of norm 2 = {norm2}, so I is not principal")
print(f"I^2 generators 4, 2 + 2sqrt(-5), -4 + 2sqrt(-5): {sq}; 2 = {qa(sq[1], qm((-1, 0), sq[2]), qm((-1, 0), sq[0]))}")
det = qa(qm(s, sb), qm((-1, 0), qm(t, t)))
print(f"matrix [[1 + sqrt(-5), 2], [2, 1 - sqrt(-5)]]: determinant {qm(s, sb)} - {qm(t, t)} = {det}")
def phi(r, u):                       # R + R -> I + I, matrix [[1 + sqrt(-5), 2], [2, 1 - sqrt(-5)]], det 2
    return qa(qm(r, s), qm(u, t)), qa(qm(r, two_), qm(u, sb))
def psi(x, y):                       # the inverse, halving at the end
    p, q = qa(qm(x, sb), qm(y, (-2, 0))), qa(qm(x, (-2, 0)), qm(y, s))
    assert all(c % 2 == 0 for c in p + q)
    return (p[0] // 2, p[1] // 2), (q[0] // 2, q[1] // 2)
Rb = [((1, 0), (0, 0)), ((0, 1), (0, 0)), ((0, 0), (1, 0)), ((0, 0), (0, 1))]
Ib = [(t, (0, 0)), (s, (0, 0)), ((0, 0), t), ((0, 0), s)]
back = all(psi(*phi(*v)) == v for v in Rb) and all(phi(*psi(*v)) == v for v in Ib)
print(f"R + R -> I + I: (1, 0) -> {phi((1, 0), (0, 0))}, (0, 1) -> {phi((0, 0), (1, 0))}; "
      f"inverse lands in R + R, both round trips the identity: {yn(back)}")
print(f"End(R) = R is not local: 3 and -2 have norms {nrm((3, 0))} and {nrm((-2, 0))}, not 1, so are non-units; 3 + (-2) = {3 - 2}")
f1 = sorted(x for x in Z12 if dbl[x] == 0)
print(f"mistake 1, stop at n = 1: kernel {f1} and image share {sorted(set(f1) & set(dbl.values()))}, not a split")
print(f"mistake 2, a decomposable piece: Z/2 + Z/2 has non-units E11, E22 adding to the unit {ml(madd(E11, E22))}")
print(f"mistake 3, infinite length: R + R = I + I with I not R, since norm-2 elements = {norm2}")
assert ker2 == [0, 3, 6, 9] and im2 == [0, 4, 8] and n2 == 2                        # Fitting by hand
assert sorted(set(s for _, s in sizes)) == [1, 3, 4, 12] and allok                  # every map splits
assert decs and all(d == [4, 2, 2] for d in decs) and len(decs[0]) == len(g2).bit_length() - 1  # two roads
assert cyclic and len(twoG) == 2 and len(fourG) == 1 and non4 == nilp4 == [0, 2]
assert nilL and local(L, 3) == (8, 8, True) and not local(M2, 2)[2] and not local(T2, 2)[2]
assert det == (2, 0) and norm2 == [] and all(c % 2 == 0 for x in sq for c in x) and back
assert count == [192, 128, 704] and len(decs) == 48 == count[0] // 4   # orbit count: |Aut G| / (2 x 2)
assert chain(12) == 3 and non6 == [0, 2, 3, 4] and 4 // len(Imod2) == 2 and nrm((3, 0)) == 9 and nrm((-2, 0)) == 4
print("ALL CHECKS PASS")

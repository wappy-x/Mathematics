# Triangulated categories -- the check behind the card.  Standard library only.
# Every group is cyclic, Z/n, with n = 0 meaning Z, searched on the window [-W, W].
# Hom(Z/t, B[i]) is read off the resolution 0 -> Z -t-> Z -> Z/t -> 0: it is H^i of [B -t-> B].
from itertools import product
from math import gcd
W = 40

def elems(n, w=W): return list(range(n)) if n else list(range(-w, w + 1))
def red(n, x): return x % n if n else x
def ker(t, n): return [x for x in elems(n) if red(n, t * x) == 0]           # H^0: what t kills
def cls(t, n, x): return min(v for v in (red(n, x + t * y) for y in elems(n)) if v >= 0)
def coker(t, n): return sorted({cls(t, n, x) for x in elems(n)})            # H^1: what t misses

def terms(t, m):  # Hom(Z/t, -) on Z -m-> Z -> Z/m -> Z[1]: seven terms, Hom then Ext^1, then Ext^2 = 0
    return [ker(t, 0), ker(t, 0), ker(t, m), coker(t, 0), coker(t, 0), coker(t, m), [0]]

def apply(k, x, t, m):  # road 1: the six maps of the long sequence
    if k == 0: return m * x
    if k == 1: return red(m, x)
    if k == 2:  # the connecting map, by the snake chase: lift, apply t, pull back along "times m"
        return cls(t, 0, next(p for p in elems(0) if m * p == t * x))
    if k == 3: return cls(t, 0, m * x)
    if k == 4: return cls(t, m, x)
    return 0

def exact_at(t, m, k):
    T = terms(t, m)
    assert all(apply(k, x, t, m) in T[k + 1] for x in T[k])
    return {apply(k - 1, x, t, m) for x in T[k - 1]} == {x for x in T[k] if apply(k, x, t, m) == 0}

def alt(sizes):  # product of the sizes in even places over the product in odd places, in lowest terms
    a, b = 1, 1
    for i, s in enumerate(sizes):
        if i % 2 == 0: a *= s
        else: b *= s
    g = gcd(a, b)
    return f"{a // g}/{b // g}"
def yn(b): return "yes" if b else "no"

t, m = 2, 2
T = terms(t, m)
sizes = [len(x) for x in T]
print("road 1, Hom(Z/2,-) on Z -2-> Z -> Z/2 -> Z[1]")
names = ["Hom(Z/2,Z)", "Hom(Z/2,Z)", "Hom(Z/2,Z/2)", "Ext1(Z/2,Z)", "Ext1(Z/2,Z)", "Ext1(Z/2,Z/2)", "Ext2(Z/2,Z)"]
for nm, s in zip(names, sizes): print(f"  {nm:<14} {s} element(s)")
print(f"  maps on the class 1: delta -> {apply(2, 1, t, m)}, times 2 -> {apply(3, 1, t, m)}, mod 2 -> {apply(4, 1, t, m)}")
ex = [exact_at(t, m, k) for k in range(1, 6)]
print(f"  exact at places 1-5: {' '.join(yn(e) for e in ex)}; sizes, alternating product: {alt(sizes)}")
assert sizes == [1, 1, 2, 2, 2, 2, 1] and all(ex) and alt(sizes) == "1/1"
assert apply(2, 1, t, m) == 1 and apply(3, 1, t, m) == 0 and apply(4, 1, t, m) == 1

# road 2: Yoneda.  Ext^1(Z/2, B) = symmetric 2-cocycles Z/2 x Z/2 -> B modulo coboundaries, by brute force.
def is_cocycle(n, f):
    F = lambda a, b: f[2 * a + b]
    return F(0, 1) == F(1, 0) and all(red(n, F(a, b) + F((a + b) % 2, c) - F(b, c) - F(a, (b + c) % 2)) == 0
                                      for a, b, c in product((0, 1), repeat=3))
def cob(n, h): return tuple(red(n, h[a] + h[b] - h[(a + b) % 2]) for a, b in product((0, 1), repeat=2))
def is_cob(n, f, w): return any(cob(n, h) == tuple(red(n, v) for v in f) for h in product(elems(n, w), repeat=2))
def ext_classes(n, w):
    reps = []
    for f in product(elems(n, w), repeat=4):
        if is_cocycle(n, f) and not any(is_cob(n, [a - b for a, b in zip(f, r)], 2 * w + 2) for r in reps):
            reps.append(f)
    return reps
def max_order(n, f):  # the extension group E = B x Z/2, (b,a)+(b',a') = (b+b'+f(a,a'), a+a')
    def add(p, q): return (red(n, p[0] + q[0] + f[2 * p[1] + q[1]]), (p[1] + q[1]) % 2)
    best = 0
    for g in product(range(n), range(2)):
        k, s = 1, g
        while s != (0, 0): s, k = add(s, g), k + 1
        best = max(best, k)
    return best
rZ, r2 = ext_classes(0, 2), ext_classes(2, 1)
s = lambda a: a                                              # section of Z -> Z/2 for the extension Z -2-> Z
yon = tuple((s(a) + s(b) - s((a + b) % 2)) // 2 for a, b in product((0, 1), repeat=2))
homs = sum(all((h[(a + b) % 2] - h[a] - h[b]) % 2 == 0 for a, b in product((0, 1), repeat=2)) for h in product((0, 1), repeat=2))
print(f"road 2, Yoneda: extension classes in Ext1(Z/2,Z): {len(rZ)}, in Ext1(Z/2,Z/2): {len(r2)}")
print(f"  additive maps Z/2 -> Z/2 among all 4 functions: {homs}")
print(f"  delta(id) = Z -2-> Z -> Z/2, cocycle {list(yon)}, split: {yn(is_cob(0, yon, 3))}")
print(f"  pushed along times 2: cocycle {[2 * v for v in yon]}, split: {yn(is_cob(0, [2 * v for v in yon], 3))}")
print(f"  pushed along mod 2: split: {yn(is_cob(2, yon, 1))}, largest order in E: {max_order(2, [v % 2 for v in yon])}"
      f" (split E: {max_order(2, (0, 0, 0, 0))})")
assert is_cocycle(0, yon) and len(rZ) == sizes[3] and len(r2) == sizes[5] and homs == sizes[2]
assert not is_cob(0, yon, 3) and is_cob(0, [2 * v for v in yon], 3) and not is_cob(2, yon, 1)
assert max_order(2, [v % 2 for v in yon]) == 4 and max_order(2, (0, 0, 0, 0)) == 2

# octahedral axiom on Z -2-> Z -3-> Z: cones Z/2, Z/3, Z/6, and the new triangle Z/2 -> Z/6 -> Z/3
c2, c3, c6 = coker(2, 0), coker(3, 0), coker(6, 0)
u = lambda x: cls(6, 0, 3 * x)                     # cone(x2) -> cone(x6): induced by "times 3"
v = lambda x: cls(3, 0, x)                         # cone(x6) -> cone(x3): induced by the identity
well = all(u(cls(2, 0, x)) == cls(6, 0, 3 * x) and v(cls(6, 0, x)) == cls(3, 0, x) for x in elems(0))
oct_ex = (len({u(x) for x in c2}) == len(c2) and {v(x) for x in c6} == set(c3)
          and {u(x) for x in c2} == {x for x in c6 if v(x) == 0})
crt = len({(x % 2, x % 3) for x in c6})
ext32 = len(coker(3, 2))                           # Ext1(Z/3, Z/2): where the third map lives
print(f"octahedron: cone sizes {len(c2)}, {len(c3)}, {len(c6)}; u = {[u(x) for x in c2]}, v = {[v(x) for x in c6]}")
print(f"  well defined: {yn(well)}; 0 -> Z/2 -> Z/6 -> Z/3 -> 0 exact: {yn(oct_ex)}")
print(f"  |Ext1(Z/3,Z/2)| = {ext32}, so the third map is 0; pairs (x mod 2, x mod 3): {crt}")
oz = [len(ker(2, 2)), len(ker(2, 6)), len(ker(2, 3)), len(coker(2, 2)), len(coker(2, 6)), len(coker(2, 3))]
print(f"  Hom(Z/2,-) on Z/2 -> Z/6 -> Z/3: sizes {oz}, alternating product: {alt(oz + [1])}")
assert (len(c2), len(c3), len(c6)) == (2, 3, 6) and well and oct_ex and ext32 == 1 and crt == 6
assert alt(oz + [1]) == "1/1"

# what breaks
fill = [c for c in coker(2, 0) if all(c * (a % 2) * (b % 2) == -c * ((a // 2) + (b // 2) - (a + b) // 2)
                                     for a in elems(0) for b in elems(0))]  # h o (mod 2) splits on Z
order4 = min(k for k in range(1, 9) if cls(4, 0, k) == 0)
print(f"breaks: Hom only, sizes 1, 1, 2 then 0, alternating product: {alt(sizes[:3])}")
img1 = {apply(1, x, t, m) for x in T[1]}         # with the third arrow 0, its kernel is all of Hom(Z/2,Z/2)
print(f"breaks: third arrow 0: at Hom(Z/2,Z/2) the kernel has {len(T[2])} elements, the image {len(img1)}")
print(f"breaks: cone of 0: Z/2 -> Z/2 read as its cokernel: Hom(Z/2,-) has {len(ker(2, 2))} elements,"
      f" true {len(ker(2, 2)) * len(coker(2, 2))}")
print(f"breaks: fill-ins of the zero square into 0 -> Z[1] -> Z[1] -> 0: {len(fill)}")
print(f"breaks: cone of times 4 (times 2, twice): order of 1 is {order4}; in Z/2 + Z/2 it is at most 2")
assert alt(sizes[:3]) == "2/1" and len(T[2]) == 2 and len(img1) == 1 and len(fill) == 2 and order4 == 4

# try changing
for tt, mm in ((2, 3), (4, 2), (3, 2)):
    S = [len(x) for x in terms(tt, mm)]
    assert all(exact_at(tt, mm, k) for k in range(1, 6)) and alt(S) == "1/1"
    print(f"try: Hom(Z/{tt},-) on Z -{mm}-> Z -> Z/{mm}: sizes {S}, image of delta"
          f" {sorted({apply(2, x, tt, mm) for x in terms(tt, mm)[2]})}")
print("ALL CHECKS PASS")

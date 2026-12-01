# Abelian categories, checked by brute force: kernels, cokernels, and the image computed two ways.
# Three categories: modules over R = F2[x]/(x^2); free abelian groups; filtered vector spaces over F2.
# A vector over F2 is a bitmask; a linear map is the list of images of the basis vectors.
from itertools import product

def apply(f, v):
    out, i = 0, 0
    while v:
        if v & 1:
            out ^= f[i]
        v, i = v >> 1, i + 1
    return out

def rank(vecs):  # Gaussian elimination over F2: road 2 for every size
    rows, r = list(vecs), 0
    for bit in range(8):
        piv = next((i for i in range(r, len(rows)) if rows[i] >> bit & 1), None)
        if piv is None:
            continue
        rows[r], rows[piv] = rows[piv], rows[r]
        rows = [w ^ rows[r] if i != r and w >> bit & 1 else w for i, w in enumerate(rows)]
        r += 1
    return r

def linear_maps(n, m):
    return [list(c) for c in product(range(2 ** m), repeat=n)]

def compare(f, n):  # road 1: build coim = A/ker, send each class [a] to f(a); count what goes wrong
    ker = [v for v in range(2 ** n) if apply(f, v) == 0]
    classes = {frozenset(v ^ k for k in ker) for v in range(2 ** n)}
    values = [{apply(f, v) for v in c} for c in classes]
    well_defined = all(len(s) == 1 for s in values)
    im = {apply(f, v) for v in range(2 ** n)}
    bijective = well_defined and len({min(s) for s in values}) == len(classes) == len(im)
    return len(ker), len(classes), len(im), bijective

# ---- 1. modules over R = F2[x]/(x^2): a module is (dimension over F2, what x does to each basis vector)
MODS = {"F2": (1, [0]), "R": (2, [2, 0]), "R+F2": (3, [2, 0, 0])}
def r_linear(f, a, b):
    return all(apply(f, a[1][i]) == apply(b[1], f[i]) for i in range(a[0]))
def hom(a, b):
    return [f for f in linear_maps(a[0], b[0]) if r_linear(f, a, b)]
total = good = 0
for (na, a), (nb, b) in product(MODS.items(), repeat=2):
    for f in hom(a, b):
        k, c, i, ok = compare(f, a[0])
        r = rank(f)
        assert (k, i) == (2 ** (a[0] - r), 2 ** r), "brute-force sizes against Gaussian elimination"
        total, good = total + 1, good + ok
print(f"modules: R-linear maps among F2, R, R+F2: {total}; image both ways agrees for {good}")
print("  arrows by pair: " + ", ".join(f"{na}->{nb} {len(hom(a, b))}" for (na, a), (nb, b) in product(MODS.items(), repeat=2)))
print("  members: " + ", ".join(f"|{na}| = {2 ** a[0]}" for na, a in MODS.items()))
assert good == total
R = MODS["R"]
k, c, i, ok = compare([2, 0], 2)  # times x on R: 1 -> x, x -> 0
print(f"times x on R: |ker| = {k}, |coim| = {c}, |im| = {i}, comparison bijective: {ok}")
F, F2 = MODS["R+F2"], MODS["F2"]
comp = [[apply(g, v) for v in f] for f in hom(R, F) for g in hom(F, R)]  # g after f: where the basis of R goes
sums = [[u ^ w for u, w in zip(f, f2)] for f in hom(R, F) for f2 in hom(R, F)]
closed = all(r_linear(h, R, R) for h in comp) and all(r_linear(h, R, F) for h in sums)
corners = [len(hom(s, t)) for s in (R, F2) for t in (R, F2)]  # Hom(R,R), Hom(R,F2), Hom(F2,R), Hom(F2,F2)
i1, i2, p1, p2 = [1, 2], [4], [1, 2, 0], [0, 0, 1]  # biproduct R+F2 with inclusions and projections
idsum = [apply(i1, apply(p1, v)) ^ apply(i2, apply(p2, v)) for v in range(8)]
print(f"additive: {len(comp)} composites and {len(sums)} sums of R-linear maps are R-linear: {closed}")
print(f"  biproduct: |Hom(R+F2, R+F2)| = {len(hom(F, F))} = {' * '.join(map(str, corners))}; "
      f"i1 p1 + i2 p2 = identity: {idsum == list(range(8))}")
assert closed, "composites and sums tested against what x does"
assert len(hom(F, F)) == corners[0] * corners[1] * corners[2] * corners[3], "Hom of a biproduct against its corners"
assert idsum == list(range(8)), "i1 p1 + i2 p2 against the identity"

# ---- 2. finitely generated free abelian groups Z^m, maps = integer matrices; times n on Z
W = 12
def free_story(n):
    win = range(-W, W + 1)  # a map Z -> Z^m is the image of 1, a vector in the window
    killed = [g for m in (1, 2) for g in product(win, repeat=m) if any(g) and all(n * x == 0 for x in g)]
    mono = all(a == b for a in win for b in win if n * a == n * b)
    ab_cok = len({v % n for v in win})  # the Ab cokernel Z/n, counted by residues
    inverses = [h for h in win if n * h == 1]
    return len(killed), mono, ab_cok, len(inverses)
for n in (2, 3):
    killed, mono, ab_cok, inv = free_story(n)
    print(f"free groups, times {n} on Z: nonzero maps out of Z it kills: {killed}, so cokernel 0 and epi; "
          f"mono: {mono}; inverses: {inv}")
    print(f"  coim = Z, im = Z, comparison = times {n}; the cokernel among all abelian groups, Z/{n}, has {ab_cok} members")
    assert (killed, mono, ab_cok, inv) == (0, True, n, 0), "window search against the torsion argument"
print(f"members killed by 2: Z/2 has {sum(2 * v % 2 == 0 for v in range(2))}, "
      f"Z (window) has {sum(2 * v == 0 for v in range(-W, W + 1))}")

# ---- 3. filtered vector spaces over F2: (V, F) with F a subspace; maps send F into F'
def subspaces(n):
    return sorted({frozenset({apply(list(g), v) for v in range(2 ** len(g))})
                   for k in range(n + 1) for g in product(range(2 ** n), repeat=k)}, key=len)
OBJ = [(n, s) for n in (0, 1, 2) for s in subspaces(n)]
def fhom(a, b):
    return [f for f in linear_maps(a[0], b[0]) if all(apply(f, v) in b[1] for v in a[1])]
def dims_ok(f, a, b):  # road 1: comparison is iso exactly when f(F) fills F' meet im f
    im = {apply(f, v) for v in range(2 ** a[0])}
    return len({apply(f, v) for v in a[1]}) == len(b[1] & im)
def preimage_ok(f, a, b):  # road 2, in the source: everything f sends into F' is in F + ker f
    ker = [v for v in range(2 ** a[0]) if apply(f, v) == 0]
    return {v for v in range(2 ** a[0]) if apply(f, v) in b[1]} <= {u ^ k for u in a[1] for k in ker}
nmaps = nbij = nbad_bij = nbad = 0
for a, b in product(OBJ, repeat=2):
    for f in fhom(a, b):
        nmaps += 1
        nbad += not dims_ok(f, a, b)
        assert dims_ok(f, a, b) == preimage_ok(f, a, b), "target test against source test"
        if a[0] == b[0] and rank(f) == a[0]:  # zero kernel and zero cokernel
            nbij += 1
            inv = [g for g in fhom(b, a) if all(apply(g, apply(f, v)) == v for v in range(2 ** a[0]))]
            assert (len(inv) == 1) == dims_ok(f, a, b), "inverse search against the dimension test"
            nbad_bij += not inv
print(f"filtered: {len(OBJ)} objects of dimension <= {max(a[0] for a in OBJ)}, {nmaps} maps, comparison fails for {nbad}")
print(f"  zero kernel and zero cokernel: {nbij} maps; no inverse for {nbad_bij}")
A, B = (1, frozenset({0})), (1, frozenset({0, 1}))
inv = [g for g in fhom(B, A) if apply(g, 1) == 1]
print(f"identity (k, 0) -> (k, k): |ker| = {sum(apply([1], v) == 0 for v in range(2))}, |coker| = {2 ** (1 - rank([1]))}, "
      f"|f(F)| = {len({apply([1], v) for v in A[1]})}, |F' meet im| = {len(B[1])}, "
      f"maps back: {len(fhom(B, A))}, inverses: {len(inv)}")
assert dims_ok([1], A, B) is False and inv == [] and len(OBJ) == 8
print("ALL CHECKS PASS")

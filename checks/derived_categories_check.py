# Derived categories -- the check behind the card.  Standard library only.
# Every number on the card is printed here.  Minors, ranks, chain maps, homotopies
# and carry rules are written out; nothing imported knows homology or Ext.
from math import gcd, prod

def det(M):                                    # Laplace expansion, small integer matrices
    if not M: return 1
    return sum((-1) ** j * M[0][j] * det([r[:j] + r[j + 1:] for r in M[1:]]) for j in range(len(M)))

def subsets(n, k, s=0):                        # k-element index lists from s..n-1
    if k == 0: return [[]]
    return [[i] + t for i in range(s, n) for t in subsets(n, k - 1, i + 1)]

def factors(M):                                # invariant factors: d_k = gcd of k-by-k minors
    out, prev = [], 1
    for k in range(1, min(len(M), len(M[0]) if M else 0) + 1):
        g = 0
        for R in subsets(len(M), k):
            for C in subsets(len(M[0]), k):
                g = gcd(g, det([[M[i][j] for j in C] for i in R]))
        if g == 0: break
        out.append(g // prev); prev = g
    return out

def rank_mod(M, p):                            # rank over F_p by row reduction
    A = [[x % p for x in r] for r in M]; rk = 0
    for c in range(len(A[0]) if A else 0):
        piv = next((i for i in range(rk, len(A)) if A[i][c]), None)
        if piv is None: continue
        A[rk], A[piv] = A[piv], A[rk]
        inv = pow(A[rk][c], p - 2, p); A[rk] = [x * inv % p for x in A[rk]]
        for i in range(len(A)):
            if i != rk and A[i][c]:
                f = A[i][c]; A[i] = [(x - f * y) % p for x, y in zip(A[i], A[rk])]
        rk += 1
    return rk

def mul(A, B): return [[sum(A[i][k] * B[k][j] for k in range(len(B))) for j in range(len(B[0]))] for i in range(len(A))]

def roofs(m, n, w=40):   # Hom_K([Z -m-> Z], N[1]), N = Z/n, or Z on [-w, w] if n = 0: f ~ f + m h; count classes
    E = range(n) if n else range(-w, w + 1)
    return len({min(v for v in ((f + m * h) % n if n else f + m * h for h in E) if v >= 0) for f in E})

def grp_maps(a, b, w=40):   # images of 1 under group maps Z/a -> Z/b; b = 0 is Z on [-w, w]; Z/1 is the zero group
    return [g for g in (range(b) if b else range(-w, w + 1)) if (a * g % b if b else a * g) == 0]

def carry_rules(m, n):   # extensions of Z/m by Z/n: symmetric normalised cocycles / coboundaries
    pairs = [(a, b) for a in range(1, m) for b in range(a, m)]
    def val(f, a, b): return 0 if a == 0 or b == 0 else f[pairs.index((min(a, b), max(a, b)))]
    coc = 0
    for code in range(n ** len(pairs)):
        f = [code // n ** i % n for i in range(len(pairs))]
        coc += all((val(f, a, b) + val(f, (a + b) % m, c) - val(f, b, c) - val(f, a, (b + c) % m)) % n == 0
                   for a in range(m) for b in range(m) for c in range(m))
    cob = set()
    for code in range(n ** (m - 1)):
        g = [0] + [code // n ** i % n for i in range(m - 1)]
        cob.add(tuple((g[a] + g[b] - g[(a + b) % m]) % n for a, b in pairs))
    return coc // len(cob)

print("part 1: over Z, C = [Z -2-> Z] in degrees -1, 0")
print("H^-1(C) free rank", 1 - len(factors([[2]])), " H^0(C) torsion", factors([[2]]))
back = len(grp_maps(2, 0))                                  # chain maps Z/2 -> C: a map Z/2 -> Z in degree 0
cmaps = [(a, b) for a in range(-6, 7) for b in range(-6, 7) if b * 2 == 2 * a]       # chain maps C -> C: b d = d a
selfmaps = len({min((a - 2 * h, b - 2 * h) for h in range(-6, 7) if a - 2 * h >= 0) for a, b in cmaps})  # mod (h d, d h)
print("chain maps Z/2 -> C:", back, " Hom_K(C, C) classes:", selfmaps)
assert back == 1 and selfmaps == 2
print("part 2: Hom_D(Z/m, Z/n[1]) by roofs, by gcd, by carry rules")
for m, n in [(2, 2), (4, 6), (3, 4), (3, 9)]:
    r, c = roofs(m, n), carry_rules(m, n)
    print(f"  m={m} n={n}: {r} {gcd(m, n)} {c}")
    assert r == gcd(m, n) == c
inc = [2 * a % 4 for a in range(2)]                          # Z/2 -> Z/4, 1 -> 2
yk, yc = sum(1 for a in range(2) if inc[a] == 0), 4 // len(set(inc))
print("Yoneda roof top [Z/2 -> Z/4]: H^-1 size", yk, " H^0 size", yc)
assert yk == 1 and yc == 2
print("part 3: over Z, X = [Z -> Z^2 -> Z^2] in degrees -2, -1, 0")
def z_complex(d1, d2=[[2], [2]], show=False):   # homology from minors; Hom_D(X, F_p[n]) two ways
    dims, maps, H, rows = [1, 2, 2], [[[0]], d2, d1, [[0, 0]]], [], []   # zero maps at both ends
    for i in range(3):
        fin, fout = factors(maps[i]), factors(maps[i + 1])
        H.append((dims[i] - len(fin) - len(fout), [e for e in fin if e > 1]))
        if show: print(f"  H^{i - 2}: free rank {H[-1][0]}, torsion {H[-1][1]}")
    for p in (2, 3):
        direct = [dims[2 - n] - rank_mod(maps[2 - n], p) - rank_mod(maps[3 - n], p) for n in range(3)]
        split = [H[2 - n][0] + sum(e % p == 0 for e in H[2 - n][1]) + (sum(e % p == 0 for e in H[3 - n][1]) if n else 0)
                 for n in range(3)]
        rows.append((p, direct, split))
    return rows
d2, d1 = [[2], [2]], [[3, -3], [0, 0]]                       # d^-2 and d^-1, as matrices
assert mul(d1, d2) == [[0], [0]]
for p, direct, split in z_complex(d1, show=True):
    print(f"  p={p}: Hom_D(X, F_p[n]) n=0..2 direct {direct} split {split}")
    assert direct == split
U, Ui = [[1, 1], [1, 0]], [[0, 1], [1, -1]]                   # new basis of X^-1 and its inverse
print("  new basis: d^-2 =", mul(Ui, d2), " d^-1 =", mul(d1, U), " det U =", det(U))
assert mul(U, Ui) == [[1, 0], [0, 1]] and mul(Ui, d2) == [[2], [0]] and mul(d1, U) == [[0, 3], [0, 0]]
print("part 4: over A = F2[x]/(x^2), elements a + b x as (a, b)")
A = [(a, b) for a in range(2) for b in range(2)]
def amul(u, v): return (u[0] * v[0] % 2, (u[0] * v[1] + u[1] * v[0]) % 2)   # (a + b x)(c + d x), x^2 = 0
def x_times(v): return amul((0, 1), v)
def proj(v): return v[0]                                      # A -> F2 = A/xA
def ev(r, v): return (r[0] * v[0] + r[1] * v[1]) % 2                 # the F2-linear map r : A -> F2 at v
homs = [r for r in A if all(ev(r, x_times(v)) == 0 for v in A)]           # A-linear: r(x v) = x r(v) = 0
s = sum(homs[1][0] * x_times(v)[0] + homs[1][1] * x_times(v)[1] for v in A) % 2   # induced map on Hom(A, F2)
kx, cx = [v for v in A if x_times(v) == (0, 0)], 4 // len({x_times(v) for v in A})
print("Hom_A(A, F2) size", len(homs), " map induced by x:", s, " X = [A -x-> A]: H^-1 size", len(kx), " H^0 size", cx)
assert kx == sorted({x_times(v) for v in A}) and len(homs) == 2 and s == 0     # ker x = im x: resolution exact
def hom_dims(L, top):    # H^n Hom([A -x-> ... -x-> A] with L terms, F2), n = 0..top
    return [(1 if n < L else 0) - (s if 0 < n < L else 0) - (s if n < L - 1 else 0) for n in range(top + 1)]
def listed(L, top):   # A-linear chain maps [A -x-> ... -x-> A] (L terms) -> F2[n], modulo homotopy, by listing
    tab, z = (lambda r, w: tuple(ev(r, w(v)) for v in A)), (0,) * 4          # a map A -> F2 as its 4 values
    coc = [{z} | {tab(r, lambda v: v) for r in homs if n < L and (n == L - 1 or tab(r, x_times) == z)} for n in range(top + 1)]
    cob = [{z} | {tab(r, x_times) for r in homs if 0 < n < L} for n in range(top + 1)]   # h after d, h : X^(1-n) -> F2
    return [(len(c) // len(b)).bit_length() - 1 for c, b in zip(coc, cob)]
ext = hom_dims(9, 4)
X_dims = hom_dims(2, 3)
split = [ext[n] + (ext[n - 1] if n else 0) for n in range(4)]
print("Ext^n(F2, F2) n=0..3:", ext[:4], " Hom_D(X, F2[n]):", X_dims, " if split:", split)
print("  again, listing A-linear chain maps X -> F2[n] up to homotopy:", listed(2, 3))
assert X_dims == listed(2, 3) and hom_dims(3, 3) == listed(3, 3) and X_dims != split and split[2] == 2
splice = all(x_times(v) == amul((proj(v), 0), (0, 1)) for v in A)   # A -> F2 -> A (1 -> x) is times x
exact = len(kx) == 2 and {proj(v) for v in A} == {0, 1}
print("splice of t with t equals A -x-> A:", splice, " 0 -> F2 -> A -> A -> F2 -> 0 exact:", exact)
print("t^2 class in Ext^2: cocycle 1, coboundaries rank", s, "-> nonzero:", s == 0)
assert splice and exact
print("what breaks")
zt, zt1 = {0: 2}, {-1: 2}      # Z/2 in degree 0, Z/2[1] in degree -1, the zero group Z/1 elsewhere; every d is 0
noinv = prod(len(grp_maps(zt.get(i, 1), zt1.get(i, 1))) for i in range(-3, 3))   # a map per degree; d h + h d = 0
print("  Hom in K, no inverses: Hom_K(Z/2, Z/2[1]) has", noinv, "element(s), Hom_D has", roofs(2, 2))
bad = len({min(g + 2 * h for h in grp_maps(4, 0)) for g in grp_maps(2, 0)})   # f: Z/2 -> Z, moved by h(d 1) = h(2)
print("  top [Z/2 -> Z/4] to Z[1]: Hom_K has", bad, "element(s); Ext^1(Z/2, Z) has", roofs(2, 0), "by roofs,",
      factors([[2]])[0], "by minors")
assert noinv == 1 < roofs(2, 2) and bad == 1 < roofs(2, 0) == factors([[2]])[0]
print("  split assumed over A: Hom_D(X, F2[2]) predicted", split[2], "actual", X_dims[2])
print("  boundaries xA have size", len(kx), "but free A-modules have size 4^k")
print("try: m=4 n=9 roofs", roofs(4, 9), "; d^-1 = [[6,-6],[0,0]]: H^0 torsion", factors([[6, -6], [0, 0]]),
      "Hom_D(X, F2[n])", z_complex([[6, -6], [0, 0]])[0][1])
print("try: [A -x-> A -x-> A] Hom_D n=0..3", hom_dims(3, 3), " if split", [ext[n] + (ext[n - 2] if n > 1 else 0) for n in range(4)])
print("ALL CHECKS PASS")

# Derived functors and delta-functors -- the check behind the card.  Nothing is imported.
# The ring A = F2[x]/(x^2) has four members 0, 1, x, 1 + x.  An A-module is a
# pair (dim, X): a vector space over F2 and the matrix X of "multiply by x".
# Ext^n_A(F2, F2) by three roads through three different sequences: a projective
# resolution with Hom(-, F2), an injective resolution with Hom(F2, -), and
# dimension shifting, one kernel at a time, starting from 0 -> K -> A -> F2 -> 0.  Then Tor, the rings Z and F2[x],
# the vanishing that makes Ext universal, and four ways to get it wrong.

def mul(P, Q):
    return [[sum(P[i][k] * Q[k][j] for k in range(len(Q))) % 2 for j in range(len(Q[0]))] for i in range(len(P))]

def mats(r, c):                          # every r x c matrix over F2
    return [[[(code >> (i * c + j)) & 1 for j in range(c)] for i in range(r)] for code in range(2 ** (r * c))]

def homs(M, N):                          # A-linear maps M -> N: F X_M = X_N F, found by listing every matrix
    return [F for F in mats(N[0], M[0]) if mul(F, M[1]) == mul(N[1], F)]

def key(F):
    return tuple(map(tuple, F))

def log2(n):
    return n.bit_length() - 1

def cohomology(groups, maps):            # dims of ker(maps[n]) / im(maps[n-1]); the last group maps to 0
    dims = []
    for n, G in enumerate(groups):
        zero = None if n == len(maps) else key([[0] * len(maps[n](G[0])[0])] * len(maps[n](G[0])))
        ker = len(G) if n == len(maps) else sum(1 for g in G if key(maps[n](g)) == zero)
        im = 1 if n == 0 else len({key(maps[n - 1](g)) for g in groups[n - 1]})
        dims.append(log2(ker) - log2(im))
    return dims

F2 = (1, [[0]])                          # x acts as 0
A = (2, [[0, 0], [1, 0]])                # basis 1, x: x * 1 = x, x * x = 0
S = (2, [[0, 0], [0, 0]])                # F2 + F2, side by side
eps, first = [[1, 0]], [[1], [0]]       # A -> F2 (x -> 0), F2 -> S (first slot)
X, TOP = A[1], 7

print("ring A = F2[x]/(x^2):", len(mats(2, 1)), "members; x times x is zero:", mul(X, X) == [[0, 0], [0, 0]])
print("sizes: Hom(A,F2) =", len(homs(A, F2)), " Hom(F2,A) =", len(homs(F2, A)), " Hom(A,A) =", len(homs(A, A)))
vecs = mats(2, 1)                        # exactness of ... -> A --x--> A --x--> A --eps--> F2 -> 0
ker_x = {key(v) for v in vecs if mul(X, v) == [[0], [0]]}
im_x = {key(mul(X, v)) for v in vecs}
ker_eps = {key(v) for v in vecs if mul(eps, v) == [[0]]}
print("resolution: ker(eps) = im(x):", ker_eps == im_x, " ker(x) = im(x):", ker_x == im_x, " size", len(im_x), "= {0, x}")
assert ker_eps == im_x and ker_x == im_x and len(ker_x) == 2

def kernel(e):                           # ker(e : A -> M): its x-action and its inclusion into A
    vs = [v for v in vecs if not any(map(any, mul(e, v)))]
    v, xv = max(vs), mul(X, max(vs))
    assert len(vs) == 2 and xv in ([[0], [0]], v)          # one-dimensional, and x maps it into itself
    return (1, [[0 if xv == [[0], [0]] else 1]]), v

K, iota = kernel(eps)                    # K = ker(eps), found, not typed in
print(f"K = ker(eps) is spanned by {iota} in the basis 1, x;  x acts on K as {K[1]};  same as on F2: {K == F2}")
assert K == F2 and iota == [[0], [1]]

def ext_by_projective(N, top=TOP):      # Hom(A, N) --(. x)--> Hom(A, N) --> ..., one spare term
    return cohomology([homs(A, N)] * (top + 2), [lambda f: mul(f, X)] * (top + 1))[:top + 1]

def ext_by_injective(M, top=TOP):       # 0 -> F2 --iota--> A --x--> A --x--> ...; apply Hom(M, -)
    return cohomology([homs(M, A)] * (top + 2), [lambda g: mul(X, g)] * (top + 1))[:top + 1]

proj, inj = ext_by_projective(F2), ext_by_injective(F2)
shift, cover = [log2(len(homs(F2, F2)))], eps            # Ext^0 = Hom(F2, F2), listed
for n in range(1, TOP + 1):              # Ext^n(F2) = Ext^1(M), M the kernel found one step earlier
    Kn, inc = kernel(cover)              # 0 -> Kn -> A -> M -> 0, then Ext^1(M) = coker(Hom(A) -> Hom(Kn))
    shift.append(cohomology([homs(A, F2), homs(Kn, F2)], [lambda f: mul(f, inc)])[1])
    cover = next(g for g in homs(A, Kn) if len({key(mul(g, v)) for v in vecs}) == 2 ** Kn[0])

def vec_coset(v, sub):                   # canonical member of v + sub
    return min(tuple((a + b) % 2 for a, b in zip(v, w)) for w in sub)

xA = [tuple(r[0] for r in mul(X, v)) for v in vecs]       # Tor_n(F2, F2) = homology of A/xA --x--> A/xA
cos = sorted({vec_coset(tuple(r[0] for r in v), xA) for v in vecs})
dx = lambda c: vec_coset(tuple(r[0] for r in mul(X, [[c[0]], [c[1]]])), xA)
tor = [log2(sum(1 for c in cos if dx(c) == vec_coset((0, 0), xA)) if n else len(cos))
       - log2(len({dx(c) for c in cos})) for n in range(TOP + 1)]

def length_one(size, times):             # over Z or F2[x]: Hom(R, N) = N and 0 -> R --times--> R -> N
    return cohomology([list(range(size))] * 2, [lambda a: [[times * a % size]]])
ext_z = length_one(2, 2) + [0] * (TOP - 1)                       # Z/2 over Z: Z/2 --x2--> Z/2
ext_kx = length_one(2, 0) + [0] * (TOP - 1)                      # F2 over F2[x]: x acts as 0
print("dimension over F2 of Ext^n(F2, F2), and of Tor_n(F2, F2) over A")
print("n   over Z   over F2[x]   over A: projective injective shift   Tor over A")
for n in range(TOP + 1):
    print(f"{n}   {ext_z[n]}        {ext_kx[n]}                    {proj[n]}         {inj[n]}       {shift[n]}       {tor[n]}")
assert proj == inj == shift == tor == [1] * (TOP + 1)
assert ext_z[2] == ext_kx[2] == 0 and ext_z[:2] == ext_kx[:2] == [1, 1] and proj[2] == 1

def extends(J, inc, T):                  # does every A-map J -> T extend along J --inc--> A?
    return {key(mul(f, inc)) for f in homs(A, T)} == {key(g) for g in homs(J, T)}
ideals = [((1, [[0]]), iota), (A, [[1, 0], [0, 1]])]           # (x) and A; 0 extends trivially
inj_A, inj_F2 = all(extends(J, i, A) for J, i in ideals), all(extends(J, i, F2) for J, i in ideals)
proj_F2 = any(mul(eps, g) == [[1]] for g in homs(F2, A))        # does F2 -> F2 lift through A?
print("Baer test: A injective:", inj_A, " F2 injective:", inj_F2, " F2 projective:", proj_F2)
assert inj_A and not inj_F2 and not proj_F2
vanish_A = ext_by_projective(A, 4)                               # Ext^n(F2, A): A is injective
vanish_P = cohomology([homs(A, F2)], [])                         # Ext^n(A, F2): A is projective
print("effaceable: Ext^n(F2, A) for n = 0..4:", vanish_A, " Ext^0(A, F2):", vanish_P[0], "and A resolves itself")
assert vanish_A == [1, 0, 0, 0, 0]
i_star = len({key(mul(iota, g)) for g in homs(F2, F2)})          # Hom(F2,F2) -> Hom(F2,A)
p_star = len({key(mul(eps, g)) for g in homs(F2, A)})            # Hom(F2,A) -> Hom(F2,F2)
delta0 = proj[0] - log2(p_star)                                  # rank of delta forced by exactness
print("long exact sequence of 0 -> F2 -> A -> F2 -> 0: rank iota_* =", log2(i_star),
      " rank pi_* =", log2(p_star), " rank delta_0 =", delta0, "= dim Ext^1 =", proj[1])
assert log2(i_star) == 1 and delta0 == proj[1] and vanish_A[1] == 0

bad_res = cohomology([homs(A, F2), homs(K, F2)], [lambda f: mul(f, iota)]) + [0]   # 0 -> K -> A: no P_2
aug = cohomology([homs(F2, F2)] + [homs(A, F2)] * 3, [lambda f: mul(f, eps)] + [lambda f: mul(f, X)] * 2)
split = cohomology([homs(S, F2), homs(F2, F2)], [lambda f: mul(f, first)])[1]
print("mistake 1, stop at the non-projective K: Ext^2 =", bad_res[2], "not", proj[2])
print("mistake 2, keep M in the complex: Ext^0 =", aug[0], "not", proj[0])
print("mistake 3, shift through F2 + F2, not A: Ext^1 =", split, "not", proj[1])
print("mistake 4, borrow the F2[x] answer: Ext^2 =", ext_kx[2], "not", proj[2])
assert bad_res[:2] == proj[:2] and aug[0] == 0 and split == 0 and ext_kx[2] != proj[2]
print("ALL CHECKS PASS")

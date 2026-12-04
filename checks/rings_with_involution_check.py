# Rings with involution -- the check behind the card.  Standard library only.
# An involution * reverses products, (xy)* = y* x*, and undoes itself, x** = x.
# Roads: brute force over grids of elements; the rank of sigma - 1 and sigma + 1 against n(n + 1)/2 and
# n(n - 1)/2; a search for the form B with sigma(X) = B^-1 X^T B; quaternions inside 2 by 2 matrices;
# the blocks of Q[S_3].  Every value is an exact integer.
from itertools import product, permutations
from math import gcd

def rank(rows, m=0):              # exact rank: over Q when m = 0 (rows kept gcd-reduced), else mod the prime m
    M = [list(r) for r in rows]; rk = 0
    for c in range(len(M[0])):
        if m: M = [[x % m for x in r] for r in M]
        piv = next((r for r in range(rk, len(M)) if M[r][c]), None)
        if piv is None: continue
        M[rk], M[piv] = M[piv], M[rk]
        for r in range(len(M)):
            if r != rk and M[r][c]:
                f, p = M[r][c], M[rk][c]
                M[r] = [x * p - y * f for x, y in zip(M[r], M[rk])]
                g = 1 if m else gcd(*M[r])
                if g > 1: M[r] = [x // g for x in M[r]]
        rk += 1
    return rk

def kernel_dim(L, basis, m=0):    # dimension of the kernel of a linear map, from the images of a basis
    return len(basis) - rank([L(e) for e in basis], m)

def mul(A, B): return [[sum(A[r][k] * B[k][c] for k in range(len(B))) for c in range(len(B[0]))] for r in range(len(A))]
def tr(A): return [list(r) for r in zip(*A)]
def flat(A): return [x for r in A for x in r]
def units(n): return [[[1 if (r, c) == (a, b) else 0 for c in range(n)] for r in range(n)] for a in range(n) for b in range(n)]
def Jn(n): return [[1 if c == r + 1 and r % 2 == 0 else -1 if r == c + 1 and c % 2 == 0 else 0 for c in range(n)] for r in range(n)]
def symp(X): J = Jn(len(X)); return mul(mul(J, tr(X)), tr(J))      # J X^T J^-1, and J^-1 = J^T
def adj(X): return [[X[1][1], -X[0][1]], [-X[1][0], X[0][0]]]
def dims(s, n, m=0):              # (symmetric dimension, skew dimension) of an involution s on M_n
    E = units(n)
    return (kernel_dim(lambda X: [a - b for a, b in zip(flat(s(X)), flat(X))], E, m),
            kernel_dim(lambda X: [a + b for a, b in zip(flat(s(X)), flat(X))], E, m))

G = [[[a, b], [c, d]] for a, b, c, d in product((-1, 0, 1), repeat=4)]    # 81 matrices, 6561 pairs
for name, s in (("transpose", tr), ("adj", adj)):
    rev = all(s(mul(X, Y)) == mul(s(Y), s(X)) for X in G for Y in G); inv = all(s(s(X)) == X for X in G)
    keep = sum(s(mul(X, Y)) == mul(s(X), s(Y)) for X in G for Y in G)
    print(f"{name} on 6561 pairs: (XY)* = Y*X* {'yes' if rev else 'no'}, X** = X {'yes' if inv else 'no'}; (XY)* = X*Y* on {keep}")
    assert rev and inv and keep < 6561
assert all(adj(X) == symp(X) for X in G)            # the formula [[d, -b], [-c, a]] is J X^T J^-1
print(f"adj [[1, 2], [3, 4]] = {adj([[1, 2], [3, 4]])} = J X^T J^-1 = {symp([[1, 2], [3, 4]])}")
for n in (2, 3, 4):
    o = dims(tr, n); sp = dims(symp, n) if n % 2 == 0 else ("none", "none")
    print(f"M_{n}: transpose sym {o[0]} skew {o[1]}; symplectic sym {sp[0]} skew {sp[1]}; n(n+1)/2 = {n*(n+1)//2}, n(n-1)/2 = {n*(n-1)//2}")
    assert o == (n * (n + 1) // 2, n * (n - 1) // 2) and (n % 2 or sp == (n * (n - 1) // 2, n * (n + 1) // 2))
for name, s in (("transpose", tr), ("adj", adj)):     # Skolem-Noether: sigma(X) = B^-1 X^T B, and B^T = +B or -B
    Bs = [B for B in G if B[0][0] * B[1][1] != B[0][1] * B[1][0] and all(mul(B, s(E)) == mul(tr(E), B) for E in units(2))]
    sign = "+1, orthogonal" if all(tr(B) == B for B in Bs) else "-1, symplectic" if all(tr(B) == [[-x for x in r] for r in B] for B in Bs) else "?"
    print(f"{name}: forms B with B sigma(X) = X^T B, entries -1..1: {Bs}; B^T = {sign}")
    assert len(Bs) == 2 and sign == ("+1, orthogonal" if name == "transpose" else "-1, symplectic")

def qmul(x, y, a, b):             # (a, b): basis 1, i, j, k = ij with i^2 = a, j^2 = b, ij = -ji
    x0, x1, x2, x3 = x; y0, y1, y2, y3 = y
    return [x0*y0 + a*x1*y1 + b*x2*y2 - a*b*x3*y3, x0*y1 + x1*y0 - b*x2*y3 + b*x3*y2,
            x0*y2 + x2*y0 + a*x1*y3 - a*x3*y1, x0*y3 + x3*y0 + x1*y2 - x2*y1]
def conj(x): return [x[0], -x[1], -x[2], -x[3]]
Q4 = [list(t) for t in product((-1, 0, 1), repeat=4)]
rev = all(conj(qmul(x, y, -1, -1)) == qmul(conj(y), conj(x), -1, -1) for x in Q4 for y in Q4)
E4 = [[1 if r == c else 0 for c in range(4)] for r in range(4)]
hs = (kernel_dim(lambda e: [a - b for a, b in zip(conj(e), e)], E4), kernel_dim(lambda e: [a + b for a, b in zip(conj(e), e)], E4))
p = [1, 2, 3, 4]
print(f"H: (xy)* = y*x* on 6561 pairs {'yes' if rev else 'no'}; sym {hs[0]} skew {hs[1]}; (1 + 2i + 3j + 4k)(1 - 2i - 3j - 4k) = {qmul(p, conj(p), -1, -1)}")
assert rev and hs == (1, 3) and qmul(p, conj(p), -1, -1) == [sum(t * t for t in p), 0, 0, 0]
for (a, b, I, J, m) in ((1, 3, [[1, 0], [0, -1]], [[0, 3], [1, 0]], 0), (-1, -1, [[0, -1], [1, 0]], [[1, 1], [1, -1]], 3)):
    md = lambda A: [[v % m for v in r] for r in A] if m else A
    phi = lambda x: md([[x[0] * (r == c) + x[1] * I[r][c] + x[2] * J[r][c] + x[3] * mul(I, J)[r][c] for c in range(2)] for r in range(2)])
    hom = all(phi(qmul(x, y, a, b)) == md(mul(phi(x), phi(y))) for x in Q4 for y in Q4)
    match = all(phi(conj(x)) == md(adj(phi(x))) for x in Q4)
    X = phi(p); nm = qmul(p, conj(p), a, b)[0]; dt = X[0][0] * X[1][1] - X[0][1] * X[1][0]
    if m: dt, nm = dt % m, nm % m
    print(f"({a}, {b}) in 2 by 2 matrices{' mod 3' if m else ''}: products kept {'yes' if hom else 'no'}; phi(x*) = adj phi(x) for 81 x {'yes' if match else 'no'}; det phi(1 + 2i + 3j + 4k) = {dt}, norm {nm}")
    assert hom and match and dt == nm

S3 = list(permutations(range(3))); ix = {g: t for t, g in enumerate(S3)}
def comp(g, h): return tuple(g[h[t]] for t in range(3))          # g after h
def ginv(g): return tuple(sorted(range(3), key=lambda t: g[t]))
def gmul(u, v):
    w = [0] * 6
    for g in S3:
        for h in S3: w[ix[comp(g, h)]] += u[ix[g]] * v[ix[h]]
    return w
def gstar(u): return [u[ix[ginv(g)]] for g in S3]
E6 = [[1 if t == s else 0 for t in range(6)] for s in range(6)]
gd = (kernel_dim(lambda e: [a - b for a, b in zip(gstar(e), e)], E6), kernel_dim(lambda e: [a + b for a, b in zip(gstar(e), e)], E6))
r, s = (1, 2, 0), (1, 0, 2); er, es = E6[ix[r]], E6[ix[s]]
order_kept = gstar(gmul(er, es)) == gmul(gstar(er), gstar(es))
grev = all(gstar(gmul(u, v)) == gmul(gstar(v), gstar(u)) and gstar(gstar(u)) == u for u in E6 for v in E6)   # both sides bilinear: basis pairs settle it
rho = {(0, 1, 2): [[1, 0], [0, 1]]}; gens = {r: [[0, -1], [1, -1]], s: [[0, 1], [1, 0]]}
while len(rho) < 6:
    for g in list(rho):
        for h, M in gens.items(): rho.setdefault(comp(g, h), mul(rho[g], M))
hom = all(rho[comp(g, h)] == mul(rho[g], rho[h]) for g in S3 for h in S3)
B = [[sum(mul(tr(rho[g]), rho[g])[i][j] for g in S3) for j in range(2)] for i in range(2)]
inv_form = all(mul(B, rho[ginv(g)]) == mul(tr(rho[g]), B) for g in S3)
blk = kernel_dim(lambda X: flat([[u - v for u, v in zip(a, b)] for a, b in zip(mul(B, X), mul(tr(X), B))]), units(2))
print(f"Q[S_3], g -> g^-1: sym {gd[0]} skew {gd[1]}; (uv)* = v*u*, u** = u on {len(E6) ** 2} basis pairs: {'yes' if grev else 'no'}; (rs)* = r*s*: {'yes' if order_kept else 'no'}; rho a homomorphism: {'yes' if hom else 'no'}")
print(f"  invariant form B = {B}, B^T = B: {'yes' if tr(B) == B else 'no'}; B rho(g^-1) = rho(g)^T B for all 6 g: {'yes' if inv_form else 'no'}; blocks 1 + 1 + {blk} = {2 + blk}")
assert gd == (5, 1) and grev and not order_kept and hom and tr(B) == B and inv_form and 2 + blk == gd[0]

C = [[[[1 if (r, c, t) == (a, b, u) else 0 for t in range(2)] for c in range(2)] for r in range(2)] for a in range(2) for b in range(2) for u in range(2)]
def ct(X): return [[[X[c][r][0], -X[c][r][1]] for c in range(2)] for r in range(2)]   # entries a + bi as [a, b]
def fl(X): return [v for row in X for e in row for v in e]
def cmul(X, Y): return [[[sum(X[r][k][0] * Y[k][c][0] - X[r][k][1] * Y[k][c][1] for k in range(2)), sum(X[r][k][0] * Y[k][c][1] + X[r][k][1] * Y[k][c][0] for k in range(2))] for c in range(2)] for r in range(2)]
CG = [[[a, b], [c, d]] for a, b, c, d in product(([0, 0], [1, 0], [0, 1], [-1, -1]), repeat=4)]   # entries 0, 1, i, -1 - i
crev = all(ct(cmul(X, Y)) == cmul(ct(Y), ct(X)) for X in CG for Y in CG) and all(ct(ct(X)) == X for X in CG)
ch = (kernel_dim(lambda X: [u - v for u, v in zip(fl(ct(X)), fl(X))], C), kernel_dim(lambda X: [u + v for u, v in zip(fl(ct(X)), fl(X))], C))
iI = [[[0, 1], [0, 0]], [[0, 0], [0, 1]]]
print(f"M_2(Q(i)), conjugate transpose: (XY)* = Y*X*, X** = X on {len(CG) ** 2} pairs {'yes' if crev else 'no'}; (iI)* = {ct(iI)}, centre moved; Hermitian Q-dim {ch[0]}, skew-Hermitian Q-dim {ch[1]}")
assert crev and ch == (4, 4) and ct(iI) != iI
F2 = [[[a, b], [c, d]] for a, b, c, d in product((0, 1), repeat=4)]
symF, skwF = [X for X in F2 if tr(X) == X], [X for X in F2 if tr(X) == [[(-v) % 2 for v in r] for r in X]]
print(f"M_2(F_2), transpose: sym dim {dims(tr, 2, 2)[0]}, skew dim {dims(tr, 2, 2)[1]}; {len(symF)} symmetric, {len(skwF)} skew, the same set: {'yes' if symF == skwF else 'no'}")
assert dims(tr, 2, 2) == (3, 3) and len(symF) == 8 and symF == skwF

nz = [X for X in G if X != [[0, 0], [0, 0]]]; N = [[0, 1], [0, 0]]
tT = min(sum(v * v for v in flat(X)) for X in nz); tA = min(sum(mul(X, adj(X))[t][t] for t in range(2)) for X in nz)
hq = min(qmul(x, conj(x), -1, -1)[0] for x in Q4 if x != [0, 0, 0, 0])
print(f"positivity on the 80 nonzero grid matrices: least Tr(X X^T) = {tT}, least Tr(X adj X) = {tA}; N = {N}: N adj N = {mul(N, adj(N))}; least x x* in H = {hq}")
assert tT == 1 and tA == -4 and mul(N, adj(N)) == [[0, 0], [0, 0]] and hq == 1
A = [[1, 2], [2, 4]]; M = tr(A)                     # A+ = M / 25, with 25 = Tr(A^T A)
AM, MA = mul(A, M), mul(M, A); v = [[1], [2]]
eqs = (mul(AM, A) == [[25 * x for x in r] for r in A], mul(MA, M) == [[25 * x for x in r] for r in M], tr(AM) == AM, tr(MA) == MA)
print(f"A = {A}: A+ = A^T/{sum(x * x for x in flat(A))}; Penrose equations {' '.join('yes' if e else 'no' for e in eqs)}; A A+ = (1/25){AM} = (1/5){mul(v, tr(v))}")
assert all(eqs) and AM == [[5 * x for x in r] for r in mul(v, tr(v))] and sum(x * x for x in flat(A)) == 25
R7 = [[[a, b], [c, d]] for a, b, c, d in product(range(-3, 4), repeat=4)]
mpT = [Y for Y in R7 if mul(mul(N, Y), N) == N and mul(mul(Y, N), Y) == Y and tr(mul(N, Y)) == mul(N, Y) and tr(mul(Y, N)) == mul(Y, N)]
mpA = [Y for Y in R7 if mul(mul(N, Y), N) == N and adj(mul(N, Y)) == mul(N, Y)]
print(f"N = {N}, Y with entries -3..3 ({len(R7)} matrices): Moore-Penrose for transpose {mpT}; for adj, Y with N Y N = N and N Y adj-symmetric: {len(mpA)}")
assert mpT == [[[0, 0], [1, 0]]] and mpA == []
X, Y = [[1, 2], [3, 4]], [[0, 1], [1, 0]]
print(f"what breaks: X = {X}, Y = {Y}: (XY)^T = {tr(mul(X, Y))}, X^T Y^T = {mul(tr(X), tr(Y))}, Y^T X^T = {mul(tr(Y), tr(X))}")
assert tr(mul(X, Y)) == mul(tr(Y), tr(X)) != mul(tr(X), tr(Y))
print("ALL CHECKS PASS")

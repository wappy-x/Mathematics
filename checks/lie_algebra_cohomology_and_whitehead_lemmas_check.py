# Lie algebra cohomology: the Chevalley-Eilenberg complex in degrees 0 to 3, derivations
# counted directly, a central extension built and tested, and Weyl's complement found by the Casimir.
from fractions import Fraction as Fr
from itertools import combinations, product
from math import gcd, comb
def rank(rows, p=0):  # exact rank: over the rationals (p = 0) or the integers mod p
    m = [[x % p if p else x for x in r] for r in rows]
    rk = 0
    for c in range(len(m[0]) if m else 0):
        piv = next((i for i in range(rk, len(m)) if m[i][c]), None)
        if piv is None:
            continue
        m[rk], m[piv] = m[piv], m[rk]
        a = m[rk][c]
        for i in range(rk + 1, len(m)):
            b = m[i][c]
            if b:
                row = [a * x - b * y for x, y in zip(m[i], m[rk])]
                m[i] = [x % p for x in row] if p else [x // (gcd(*row) or 1) for x in row]
        rk += 1
    return rk
def sign(S, idx):  # value of the basic alternating cochain on S at the arguments idx
    if sorted(idx) != list(S):
        return 0
    inv = sum(1 for a in range(len(idx)) for b in range(a + 1, len(idx)) if idx[a] > idx[b])
    return -1 if inv % 2 else 1
def d_matrix(br, act, k):  # the Chevalley-Eilenberg map d: C^k -> C^(k+1)
    n, dm = len(br), len(act[0])
    src, rows = list(combinations(range(n), k)), []
    for T in combinations(range(n), k + 1):
        for out in range(dm):
            row = []
            for S in src:
                for m in range(dm):
                    v = sum((-1) ** i * act[T[i]][out][m] for i in range(k + 1) if T[:i] + T[i + 1:] == S)
                    if out == m:
                        for i, j in combinations(range(k + 1), 2):
                            rest = [t for t in T if t not in (T[i], T[j])]
                            v += sum((-1) ** (i + j) * c * sign(S, [q] + rest) for q, c in enumerate(br[T[i]][T[j]]) if c)
                    row.append(v)
            rows.append(row)
    return rows
def matmul(A, B):
    return [[sum(A[i][t] * B[t][j] for t in range(len(B))) for j in range(len(B[0]))] for i in range(len(A))]
def cohomology(br, act, p=0, top=3):
    n, dm = len(br), len(act[0])
    ds = [d_matrix(br, act, k) for k in range(top + 2)]
    for k in range(top):  # d after d is zero: the formula's own consistency check
        if ds[k] and ds[k + 1]:
            assert not any(any(x for x in r) for r in matmul(ds[k + 1], ds[k])), "d d must vanish"
    r = [rank(d, p) for d in ds]
    return [comb(n, k) * dm - r[k] - (r[k - 1] if k else 0) for k in range(top + 1)]
def make(n, pairs):  # structure constants from the brackets [x_i, x_j] = vector
    br = [[[0] * n for _ in range(n)] for _ in range(n)]
    for (i, j), v in pairs.items():
        br[i][j], br[j][i] = list(v), [-x for x in v]
    return br
triv = lambda n: [[[0]] for _ in range(n)]
adj = lambda br: [[[br[i][m][o] for m in range(len(br))] for o in range(len(br))] for i in range(len(br))]
def derivations(br, p=0):  # D[x, y] = [Dx, y] + [x, Dy], solved directly for the n*n entries of D
    n, eqs = len(br), []
    for i, j, o in product(range(n), repeat=3):
        row = [0] * (n * n)
        for q in range(n):
            row[o * n + q] += br[i][j][q]
            row[q * n + i] -= br[q][j][o]
            row[q * n + j] -= br[i][q][o]
        eqs.append(row)
    inner = rank([[br[i][m][o] for o in range(n) for m in range(n)] for i in range(n)], p)
    return n * n - rank(eqs, p), inner
ab2 = make(2, {})
heis = make(3, {(0, 1): (0, 0, 1)})                       # x, y, z with [x, y] = z
sl2 = make(3, {(0, 1): (0, 2, 0), (0, 2): (0, 0, -2), (1, 2): (1, 0, 0)})   # H, E, F
so3 = make(3, {(0, 1): (0, 0, 1), (1, 2): (1, 0, 0), (2, 0): (0, 1, 0)})    # rotation rates L1, L2, L3
units = [(i, j) for i in range(3) for j in range(3) if i != j]
def sl3coords(M):  # traceless 3x3 matrix -> coordinates in E_ij (6), H1, H2
    return [M[i][j] for i, j in units] + [M[0][0], M[0][0] + M[1][1]]
basis3 = [[[int((r, c) == u) for c in range(3)] for r in range(3)] for u in units]
basis3 += [[[1, 0, 0], [0, -1, 0], [0, 0, 0]], [[0, 0, 0], [0, 1, 0], [0, 0, -1]]]
sl3 = [[sl3coords([[a - b for a, b in zip(r1, r2)] for r1, r2 in zip(matmul(X, Y), matmul(Y, X))]) for Y in basis3] for X in basis3]
rows = [("abelian plane R^2, trivial R", ab2, triv(2), 2), ("Heisenberg h, trivial R", heis, triv(3), 3),
        ("Heisenberg h, adjoint h", heis, adj(heis), 3), ("sl(2), trivial", sl2, triv(3), 3),
        ("sl(2), adjoint", sl2, adj(sl2), 3), ("so(3), on R^3 (rigid motions)", so3, adj(so3), 3),
        ("sl(3), trivial (gluons)", sl3, triv(8), 3), ("span(E), on C^2 by E: Hom(U, W)", make(1, {}), triv(1), 1)]
print("Chevalley-Eilenberg dimensions          H^0 H^1 H^2 H^3")
res = {}
for name, br, act, top in rows:
    res[name] = cohomology(br, act, 0, top)
    print(f"{name:<38}" + "".join(f"{h:>4}" for h in res[name]))
print(f"{'sl(2), adjoint, integers mod 2':<38}" + "".join(f"{h:>4}" for h in cohomology(sl2, adj(sl2), 2, 1)))
print("\nderivations, solved directly          Der inner outer")
der = {}
for name, br, p in [("Heisenberg h", heis, 0), ("sl(2)", sl2, 0), ("sl(3)", sl3, 0), ("sl(2) mod 2", sl2, 2)]:
    der[name] = derivations(br, p)
    print(f"{name:<38}{der[name][0]:>4}{der[name][1]:>6}{der[name][0] - der[name][1]:>6}")
print(f"mistake: every derivation of h called outer   H^1 = {der['Heisenberg h'][0]}")
print(f"mistake: inner counted as dim h, ad z kept    H^1 = {der['Heisenberg h'][0] - len(heis)}")
print(f"try: plane Der, inner {derivations(ab2)}; sl(2) mod 3 Der, inner {derivations(sl2, 3)}")
# the central extension of R^2 by the cocycle c(x, y) = 1: the bracket ([u, v], c(u, v)) on x, y, z
cc = [[0, 1], [-1, 0]]                                    # c(x, y) = 1, c(y, x) = -1
ext = [[(ab2[a][b] + [cc[a][b]]) if a < 2 and b < 2 else [0, 0, 0] for b in range(3)] for a in range(3)]
jac = all(sum(ext[a][b][q] * ext[q][c][o] + ext[b][c][q] * ext[q][a][o] + ext[c][a][q] * ext[q][b][o]
              for q in range(3)) == 0 for a in range(3) for b in range(3) for c in range(3) for o in range(3))
derived = rank([ext[a][b] for a in range(3) for b in range(3)])
print(f"\nextension of R^2 by c(x,y)=1: Jacobi holds {jac}, dim [g^, g^] = {derived} (split would give 0), equals h: {ext == heis}")
# Weyl's theorem on V = C^2 (x) C^2 for sl(2): W = symmetric part, U = V/W trivial; basis e11, e12, e21, e22
s1 = {"H": [[1, 0], [0, -1]], "E": [[0, 1], [0, 0]], "F": [[0, 0], [1, 0]]}
V = {k: [[Fr(M[a][c] * (b == d) + M[b][d] * (a == c)) for c in range(2) for d in range(2)] for a in range(2) for b in range(2)] for k, M in s1.items()}
names = ["H", "E", "F"]
tr = lambda A: sum(A[i][i] for i in range(4))
G = [[tr(matmul(V[a], V[b])) for b in names] for a in names]       # trace form; on W it equals this, U adds 0
minor = lambda r, c: [[G[a][b] for b in range(3) if b != c] for a in range(3) if a != r]
cof = lambda r, c: (-1) ** (r + c) * (minor(r, c)[0][0] * minor(r, c)[1][1] - minor(r, c)[0][1] * minor(r, c)[1][0])
detG = sum(G[0][c] * cof(0, c) for c in range(3))
Ginv = [[cof(j, i) / detG for j in range(3)] for i in range(3)]       # dual basis y_i = sum_j Ginv[i][j] x_j
cas = [[sum(Ginv[i][j] * matmul(V[names[i]], V[names[j]])[r][c] for i in range(3) for j in range(3)) for c in range(4)] for r in range(4)]
act = lambda A, v: [sum(A[r][c] * v[c] for c in range(4)) for r in range(4)]
s = [Fr(0), Fr(1), Fr(0), Fr(0)]                                    # a careless section: 1 -> e12
f = {k: act(V[k], s) for k in names}                                # the 1-cocycle f(x) = x.s(1), lands in W
lam = act(cas, f["E"])[0] / f["E"][0]
v = [x / lam for x in act(cas, s)]                                  # (1/lam) sum x_i f(y_i) = (1/lam) c.s
fix = [a - b for a, b in zip(s, v)]
show = lambda w: "(" + ", ".join(f"{float(x) + 0.0:.3f}" for x in w) + ")"
print(f"trace-form Gram on H, E, F: {[[int(x) for x in r] for r in G]}")
print(f"cocycle f(H), f(E), f(F): {show(f['H'])} {show(f['E'])} {show(f['F'])}")
print(f"Casimir value lambda = {float(lam):.3f}, dim g / dim W = {3 / 3:.3f}")
print(f"correction v = {show(v)}, complement s - v = {show(fix)}")
killed = [act(V[k], fix) for k in names]
kernel_dim = 4 - rank([[int(x) for x in r] for k in names for r in V[k]])
print(f"H, E, F on s - v: {' '.join(show(w) for w in killed)}; vectors killed by all three: {kernel_dim} dimension")
assert res["abelian plane R^2, trivial R"][:3] == [1, 2, 1], "H^2(R^2, R) is one-dimensional"
assert der["Heisenberg h"] == (6, 2) and res["Heisenberg h, adjoint h"][1] == 4, "two roads to H^1(h, h) = 4"
assert der["sl(2)"] == (3, 3) and res["sl(2), adjoint"][1] == 0, "two roads to H^1(sl2, sl2) = 0"
assert res["sl(2), trivial"] == [1, 0, 0, 1] and res["sl(3), trivial (gluons)"] == [1, 0, 0, 1], "Whitehead, and H^3 survives"
assert der["sl(3)"] == (8, 8) and der["sl(2) mod 2"] == (6, 2), "char 0 matters"
assert res["so(3), on R^3 (rigid motions)"] == [0, 0, 0, 0] and res["span(E), on C^2 by E: Hom(U, W)"][1] == 1
assert jac and derived == 1 and ext == heis, "the extension is a Lie algebra and is not split"
assert all(x == 0 for w in killed for x in w) and any(fix) and kernel_dim == 1 and lam == Fr(3, 3), "Weyl complement"
print("ALL CHECKS PASS")

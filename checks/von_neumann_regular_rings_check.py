# Von Neumann regular rings -- the check behind the card.  Standard library only.
# A finite ring is its list of members with addition and multiplication tables.
# Each ring is tested by separate searches: a weak inverse y with aya = a, an idempotent
# e with Ra = Re, the flatness test aR meet Ra = aRa, the radical J by the units test,
# reduced, strongly regular and unit-regular.  Matrices over Q use exact fractions.
from fractions import Fraction as Fr
from itertools import product

def ring(p, n, mul, one):
    el = list(product(range(p), repeat=n))
    ix = {e: i for i, e in enumerate(el)}
    add = [[ix[tuple((x + y) % p for x, y in zip(a, b))] for b in el] for a in el]
    mt = [[ix[tuple(c % p for c in mul(a, b))] for b in el] for a in el]
    neg = [ix[tuple(-x % p for x in a)] for a in el]
    return el, add, mt, neg, ix[one]
yn = lambda c: "yes" if c else "no"
def props(R):
    el, add, mt, neg, one = R
    N = range(len(el))
    winv = [sum(mt[mt[a][y]][a] == a for y in N) for a in N]           # weak inverses of a
    left = [frozenset(mt[r][a] for r in N) for a in N]                   # Ra
    right = [frozenset(mt[a][r] for r in N) for a in N]                  # aR
    idem = [e for e in N if mt[e][e] == e]
    idgen = [any(left[a] == left[e] for e in idem) for a in N]
    sand = [frozenset(mt[mt[a][t]][a] for t in N) for a in N]            # aRa = (aR)(Ra)
    flat = [right[a] & left[a] == sand[a] for a in N]
    units = {x for x in N if any(mt[x][y] == one == mt[y][x] for y in N)}
    J = [x for x in N if all(add[one][neg[mt[r][x]]] in units for r in N)]
    red = not any(x != 0 and mt[x][x] == 0 for x in N)                   # index 0 is zero
    strong = all(any(mt[mt[a][a]][y] == a for y in N) for a in N)
    ureg = all(any(mt[mt[a][u]][a] == a for u in units) for a in N)
    return dict(winv=winv, idgen=idgen, flat=flat, J=len(J), red=red, strong=strong, ureg=ureg,
                left=left, right=right, sand=sand)
tri = lambda a, b: (a[0] * b[0], a[0] * b[1] + a[1] * b[2], a[2] * b[2])     # [[a, b], [0, d]] as (a, b, d)
m22 = lambda a, b: (a[0] * b[0] + a[1] * b[2], a[0] * b[1] + a[1] * b[3], a[2] * b[0] + a[3] * b[2], a[2] * b[1] + a[3] * b[3])
def grp(T):                                                              # group ring over a group table
    n = range(len(T))
    return lambda a, b: tuple(sum(a[i] * b[j] for i in n for j in n if T[i][j] == k) for k in n)
cyc = lambda m: [[(i + j) % m for j in range(m)] for i in range(m)]
S3 = [(0, 1, 2), (0, 2, 1), (1, 0, 2), (1, 2, 0), (2, 0, 1), (2, 1, 0)]
s3 = [[S3.index(tuple(g[h[k]] for k in range(3))) for h in S3] for g in S3]
zm = lambda a, b: (a[0] * b[0],)
rings = [("Z/4", 4, 1, zm, (1,)), ("Z/6", 6, 1, zm, (1,)), ("Z/12", 12, 1, zm, (1,)),
         ("F_2^3", 2, 3, lambda a, b: tuple(x * y for x, y in zip(a, b)), (1, 1, 1)),
         ("F_2[C_3]", 2, 3, grp(cyc(3)), (1, 0, 0)), ("F_2[S_3]", 2, 6, grp(s3), (1, 0, 0, 0, 0, 0)),
         ("T_2(F_2)", 2, 3, tri, (1, 0, 1)), ("T_2(F_3)", 3, 3, tri, (1, 0, 1)),
         ("M_2(F_2)", 2, 4, m22, (1, 0, 0, 1)), ("M_2(F_3)", 3, 4, m22, (1, 0, 0, 1))]
for name, p, n, mul, one in rings:
    R = ring(p, n, mul, one)
    d = props(R)
    reg = all(d["winv"])
    print(f"{name}: {len(R[0])} members; regular: {yn(reg)}; every Ra = Re: {yn(all(d['idgen']))}; "
          f"every aR meet Ra = aRa: {yn(all(d['flat']))}; |J| = {d['J']}; reduced: {yn(d['red'])}; "
          f"strongly regular: {yn(d['strong'])}; unit-regular: {yn(d['ureg'])}")
    assert [w > 0 for w in d["winv"]] == d["idgen"] == d["flat"]           # three roads, element by element
    assert reg == (d["J"] == 1) and d["strong"] == (reg and d["red"])      # finite rings are Artinian
    assert (not d["strong"] or d["ureg"]) and (not d["ureg"] or reg)
    if not reg:
        a = d["flat"].index(False)
        print(f"  first a with no weak inverse: {list(R[0][a])}; |aR meet Ra| = {len(d['right'][a] & d['left'][a])}, "
              f"|aRa| = {len(d['sand'][a])}, so R/Ra is not flat")
    if name.startswith("M_2"):
        el = R[0]
        rank = lambda x: 0 if not any(x) else (2 if (x[0] * x[3] - x[1] * x[2]) % p else 1)
        cnt = sorted({(rank(x), d["winv"][i]) for i, x in enumerate(el)})
        print(f"  weak inverses of a rank-r matrix: {cnt}; formula {p}^(4 - r^2): {[p ** (4 - r * r) for r in range(3)]}")
        assert cnt == [(r, p ** (4 - r * r)) for r in range(3)]
sq = [n for n in range(2, 31) if all(any((a * y * a - a) % n == 0 for y in range(n)) for a in range(n))]
free = [n for n in range(2, 31) if all(n % (k * k) for k in range(2, n + 1))]
print(f"Z/n for n = 2..30, regular: {sq}; squarefree: {yn(sq == free)}")
print(f"Z/6: a^3 mod 6 for a = 0..5: {[a ** 3 % 6 for a in range(6)]}; Z/4: 2*y*2 mod 4 for y = 0..3: {[4 * y % 4 for y in range(4)]}")
assert sq == free and [a ** 3 % 6 for a in range(6)] == list(range(6))
# M_2(Q): exact fractions
fm = lambda x: "[[" + ", ".join(str(v) for v in x[:2]) + "], [" + ", ".join(str(v) for v in x[2:]) + "]]"
tr, sc = lambda x: (x[0], x[2], x[1], x[3]), lambda k, x: tuple(k * v for v in x)
A = tuple(Fr(v) for v in (1, 2, 2, 4))
Y = sc(Fr(1, 25), A)
pen = lambda X: [m22(m22(A, X), A) == A, m22(m22(X, A), X) == X, tr(m22(A, X)) == m22(A, X), tr(m22(X, A)) == m22(X, A)]
print(f"A = {fm(A)}: det {A[0] * A[3] - A[1] * A[2]}; A^2 = {fm(m22(A, A))} = 5A: {yn(m22(A, A) == sc(5, A))}")
print(f"y = A/25 = {fm(Y)}; AyA = {fm(m22(m22(A, Y), A))}; Penrose's four equations: {", ".join(yn(c) for c in pen(Y))}")
c, wv = (1, 2), (1, 2)                                                   # A = c w^T, full-rank factors
MP = tuple(Fr(wv[i] * c[j], (c[0] ** 2 + c[1] ** 2) * (wv[0] ** 2 + wv[1] ** 2)) for i in range(2) for j in range(2))
print(f"Moore-Penrose by factors w c^T / (|c|^2 |w|^2) = {fm(MP)}; equals A/25: {yn(MP == Y)}")
E = m22(Y, A)
print(f"e = yA = {fm(E)}; e^2 = e: {yn(m22(E, E) == E)}; Ae = A: {yn(m22(A, E) == A)}")
E11, U = tuple(map(Fr, (1, 0, 0, 0))), tuple(map(Fr, (1, 1, -1, 0)))
print(f"E11 = {fm(E11)}: A E11 A = A: {yn(m22(m22(A, E11), A) == A)}; Penrose's four: {", ".join(yn(c) for c in pen(E11))}")
print(f"U = {fm(U)}, det {U[0] * U[3] - U[1] * U[2]}: AUA = A: {yn(m22(m22(A, U), A) == A)}")
b = (Fr(3), Fr(5))                                                       # least squares for Ax = b
x = (Y[0] * b[0] + Y[1] * b[1], Y[2] * b[0] + Y[3] * b[1])
Ax = (A[0] * x[0] + A[1] * x[1], A[2] * x[0] + A[3] * x[1])
res, proj = (b[0] - Ax[0], b[1] - Ax[1]), tuple(Fr(b[0] * c[0] + b[1] * c[1], 5) * v for v in c)
print(f"least squares, b = (3, 5): x = A^+ b = ({x[0]}, {x[1]}); Ax = ({Ax[0]}, {Ax[1]}); "
      f"projection of b on the line through (1, 2) = ({proj[0]}, {proj[1]}); b - Ax = ({res[0]}, {res[1]}), dot (1, 2) = {res[0] + 2 * res[1]}")
assert Ax == proj and res[0] + 2 * res[1] == 0
assert pen(Y) == [True] * 4 and MP == Y and m22(E, E) == E and m22(m22(A, U), A) == A and not all(pen(E11))
for p in (3, 5):                                                         # every X over F_p, brute force
    md = lambda x: tuple(v % p for v in x)
    Ap = md((1, 2, 2, 4))
    allX = list(product(range(p), repeat=4))
    w = [X for X in allX if md(m22(m22(Ap, X), Ap)) == Ap]
    mp = [X for X in w if md(m22(m22(X, Ap), X)) == X and tr(md(m22(Ap, X))) == md(m22(Ap, X))
          and tr(md(m22(X, Ap))) == md(m22(X, Ap))]
    print(f"over F_{p}: |c|^2 |w|^2 = 25 = {25 % p} mod {p}; weak inverses of A: {len(w)}; Moore-Penrose inverses: {len(mp)} {[list(X) for X in mp]}")
    assert len(w) == p ** 3 and len(mp) == (1 if 25 % p else 0)
ok = all(tri((0, 1, 0), tri(y, (0, 1, 0))) == (0, 0, 0) for y in product(range(-3, 4), repeat=3))
print(f"T_2(Q): e12 y e12 = 0 for all 343 upper triangular y with entries -3..3: {yn(ok)}")
s = lambda i: i + 1                                                      # shift on basis e_0, e_1, ...
t = lambda i: None if i == 0 else i - 1                                  # back-shift; None is the zero vector
ts1 = all(t(s(i)) == i for i in range(6))
sts = all(s(t(s(i))) == s(i) for i in range(6))
hit0 = any(s(i) == 0 for i in range(6))                                  # is e_0 an image of s?
print(f"shift s, back-shift t on e_0..e_5: ts = 1: {yn(ts1)}; sts = s: {yn(sts)}; e_0 in the image of s: {yn(hit0)}, so st is not 1")
assert ok
assert ts1
assert sts
assert not hit0
print("ALL CHECKS PASS")

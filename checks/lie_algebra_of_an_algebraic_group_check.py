# The Lie algebra of an algebraic group -- the check behind the card.  Nothing
# is imported.  A number in k[eps, eta], with eps^2 = eta^2 = 0, is a list of
# four coefficients, of 1, eps, eta and eps eta; a dual number a + b eps uses
# the first two.
# All arithmetic is in whole numbers, or mod a prime p when p is not 0: exact.
def red(a, p): return [x % p for x in a] if p else list(a)
def add(a, b, p=0): return red([x + y for x, y in zip(a, b)], p)
def mul(a, b, p=0):
    return red([a[0] * b[0], a[0] * b[1] + a[1] * b[0], a[0] * b[2] + a[2] * b[0],
                a[0] * b[3] + a[1] * b[2] + a[2] * b[1] + a[3] * b[0]], p)
def det(M, p=0):                              # Laplace expansion along the top row
    if len(M) == 1: return M[0][0]
    out = [0, 0, 0, 0]
    for j in range(len(M)):
        t = mul(M[0][j], det([r[:j] + r[j + 1:] for r in M[1:]], p), p)
        out = add(out, t if j % 2 == 0 else [-x for x in t], p)
    return out
def mm(A, B, p=0):                            # matrix product, entries in k[eps, eta]
    n = len(A)
    out = [[[0] * 4 for _ in range(n)] for _ in range(n)]
    for i in range(n):
        for j in range(n):
            for k in range(n): out[i][j] = add(out[i][j], mul(A[i][k], B[k][j], p), p)
    return out
def lift(G, X, s=1, p=0):                     # G + eps X (s = 1) or G + eta X (s = 2)
    return [[red([G[i][j]] + [X[i][j] if s == t else 0 for t in (1, 2, 3)], p)
             for j in range(len(G))] for i in range(len(G))]
def part(M, s): return [[x[s] for x in r] for r in M]
def tp(M): return [list(r) for r in zip(*M)]
def ident(n): return [[int(i == j) for j in range(n)] for i in range(n)]
def imul(A, B, p=0): return part(mm(lift(A, A, 0, p), lift(B, B, 0, p), p), 0)
def neg(A): return [[-x for x in r] for r in A]
def br(A, B): return [[x - y for x, y in zip(r, s)] for r, s in zip(imul(A, B), imul(B, A))]
def tr(A): return sum(A[i][i] for i in range(len(A)))
def gcd(a, b): return gcd(b, a % b) if b else abs(a)
def mats(n, p): return [[[k // p ** (n * i + j) % p for j in range(n)] for i in range(n)] for k in range(p ** (n * n))]
def tangents(G, p):                           # every X with det(G + eps X) = 1 in F_p[eps]
    return [X for X in mats(len(G), p) if det(lift(G, X, 1, p), p) == [1, 0, 0, 0]]
def by_group(A, B):                           # the group commutator in Z[eps, eta]
    g, gi, h, hi = lift(I2, A, 1), lift(I2, neg(A), 1), lift(I2, B, 2), lift(I2, neg(B), 2)
    assert part(mm(g, gi), 0) == I2 and part(mm(g, gi), 1) == Z2      # I - eps A undoes I + eps A
    c = mm(mm(mm(g, h), gi), hi)
    assert part(c, 0) == I2 and part(c, 1) == Z2 and part(c, 2) == Z2
    return part(c, 3)
I2, Z2 = ident(2), [[0, 0], [0, 0]]
X, W, S = [[1, 2], [3, -1]], [[1, 2], [3, 0]], [[0, 1], [1, 0]]
H, E, F = [[1, 0], [0, -1]], [[0, 1], [0, 0]], [[0, 0], [1, 0]]
print("field: Q, exact, unless F_p is named; eps and eta are dual symbols, eps^2 = eta^2 = 0")
for name, Y in (("X", X), ("W", W)):
    big = [[100 * I2[i][j] + Y[i][j] for j in range(2)] for i in range(2)]
    d, num = det(lift(I2, Y)), det(lift(big, Y, 0))[0]
    print(f"{name} = {Y}, trace {tr(Y)}: det(I + {name}/100) = {num // gcd(num, 10000)}/{10000 // gcd(num, 10000)};"
          f" det(I + eps {name}) = {d[0]} + {d[1]} eps")
print("-- Lie(SL_n): three roads --")
same = all(det(lift(ident(n), Y, 1, p), p)[:2] == [1, tr(Y) % p] for n, p in ((2, 5), (3, 3)) for Y in mats(n, p))
print(f"road 1, det(I + eps Y) = 1 + eps tr Y for all 625 Y over F_5 and all 19683 3x3 Y over F_3: {'yes' if same else 'no'}")
counts = [(n, p, len(tangents(ident(n), p))) for n, p in ((2, 3), (2, 5), (3, 3))]
print("road 2, dual-number count at I: " + "; ".join(f"SL_{n} over F_{p}: {c}" for n, p, c in counts))
grad = [I2[1][1], -I2[1][0], -I2[0][1], I2[0][0]]           # d(ad - bc) = (d, -c, -b, a)
ker = sum(1 for Y in mats(2, 3) if (grad[0] * Y[0][0] + grad[1] * Y[0][1] + grad[2] * Y[1][0] + grad[3] * Y[1][1]) % 3 == 0)
dim = next(k for k in range(5) if 3 ** k == ker)
print(f"road 3, gradient of ad - bc at I: {grad}; its kernel over F_3 has {ker} = 3^{dim} members, so rank {4 - dim} and dimension {dim}")
print("-- the bracket, from the group commutator in Q[eps, eta] --")
for (a, A), (b, B) in ((("h", H), ("e", E)), (("h", H), ("f", F)), (("e", E), ("f", F))):
    print(f"[{a}, {b}]: commutator gives I + eps eta {by_group(A, B)}; {a}{b} - {b}{a} = {br(A, B)}")
T = [H, E, F, X, W]
agree = all(by_group(A, B) == br(A, B) for A in T for B in T)
anti = all(br(A, B) == neg(br(B, A)) and br(A, A) == Z2 for A in T for B in T)
jac = all(all(x == 0 for r in [[u + v + w for u, v, w in zip(*rows)] for rows in
          zip(br(A, br(B, C)), br(B, br(C, A)), br(C, br(A, B)))] for x in r) for A in T for B in T for C in T)
traces = sorted({tr(br(A, B)) for A in T for B in T})
print(f"5 test matrices h, e, f, X, W: commutator = XY - YX on all 25 pairs: {'yes' if agree else 'no'}")
print(f"antisymmetry: {'yes' if anti else 'no'}; Jacobi on all 125 triples: {'yes' if jac else 'no'}; traces of brackets: {traces}")
SH, SI = [[1, 1], [0, 1]], [[1, -1], [0, 1]]
print(f"adjoint: Ad(shear) h = {imul(imul(SH, H), SI)}, trace {tr(imul(imul(SH, H), SI))}")
ads = [part(mm(mm(lift(I2, H), lift(Y, Y, 0)), lift(I2, neg(H))), 1) for Y in (E, H, F)]
print(f"(I + eps h) Y (I - eps h), eps part, for Y = e, h, f: {ads[0]}, {ads[1]}, {ads[2]}: ad(h) = "
      f"{ads[0][0][1]}, {ads[1][0][0]}, {ads[2][1][0]} times Y")
print("-- Lie(O_n): (I + eps Y)^T (I + eps Y) = I + eps (Y^T + Y) --")
orth = {}
for n, p in ((2, 3), (2, 5), (3, 3), (2, 2)):
    sols = [Y for Y in mats(n, p) if mm(tp(lift(ident(n), Y, 1, p)), lift(ident(n), Y, 1, p), p) == lift(ident(n), ident(n), 0, p)]
    skew = [Y for Y in mats(n, p) if all((Y[i][j] + Y[j][i]) % p == 0 for i in range(n) for j in range(n))]
    orth[(n, p)] = len(sols) if sols == skew else -1
print("dual-number count = count of Y with Y^T = -Y: " + "; ".join(f"O_{n} over F_{p}: {c}" for (n, p), c in orth.items()))
naive = sum(1 for Y in mats(2, 2) if Y[0][0] == Y[1][1] == 0 and (Y[0][1] + Y[1][0]) % 2 == 0)
print(f"O_2 over F_2, skew with zero diagonal (the multiples of J): {naive}, against {orth[(2, 2)]} dual-number solutions")
print("-- smooth by translation: every point of SL_2(F_p) looks like I --")
smooth = []
for p in (3, 5):
    pts = [G for G in mats(2, p) if det(lift(G, G, 0, p), p)[0] == 1]
    sl = tangents(I2, p)
    ok = all(sorted(tangents(G, p)) == sorted(imul(G, Y, p) for Y in sl) == sorted(
        Y for Y in mats(2, p) if (G[1][1] * Y[0][0] - G[1][0] * Y[0][1] - G[0][1] * Y[1][0] + G[0][0] * Y[1][1]) % p == 0)
        for G in pts)
    smooth.append((len(pts), len(sl), ok))
    print(f"SL_2(F_{p}): {len(pts)} points; at each, dual count = G times sl_2 = gradient kernel, {len(sl)} directions: {'yes' if ok else 'no'}")
G5, J = [[3, -4], [4, 3]], [[0, -1], [1, 0]]
GJ = imul(G5, J)
on = mm(tp(lift(G5, GJ)), lift(G5, GJ)) == lift([[25, 0], [0, 25]], Z2, 0)
print(f"figure, circle radius 1; I = (1, 0) tangent (0, 1); g = ({G5[0][0]}/5, {G5[1][0]}/5) tangent ({GJ[0][0]}/5, {GJ[1][0]}/5); gJ tangent: {'yes' if on else 'no'}")
print("-- characteristic p --")
mu = {}
for p in (2, 3):
    sq = [(a, b) for a in range(p) for b in range(p) if mul([a, b, 0, 0], [a, b, 0, 0], p) == [1, 0, 0, 0]]
    mu[p] = (sorted({a for a, b in sq}), sum(1 for a, b in sq if a == 1))
    print(f"mu_2 over F_{p}: points {mu[p][0]}; solutions 1 + b eps: {mu[p][1]}")
def f9(s, t): return [(s[0] * t[0] - s[1] * t[1]) % 3, (s[0] * t[1] + s[1] * t[0]) % 3]   # F_9 = F_3[i], i^2 = -1
def cube(t): return f9(f9(t, t), t)
F9 = [[a, b] for a in range(3) for b in range(3)]
addit = all(cube([(s[0] + t[0]) % 3, (s[1] + t[1]) % 3]) == [(x + y) % 3 for x, y in zip(cube(s), cube(t))] for s in F9 for t in F9)
axis = [(a, b) for a in range(3) for b in range(3) if [0, b, 0, 0] == [0] * 4]
tang = [(a, b) for a in range(3) for b in range(3) if add([0, b, 0, 0], [-x for x in mul(mul([0, a, 0, 0], [0, a, 0, 0]), [0, a, 0, 0])], 3) == [0] * 4]
print(f"C = (t, t^3) in F_9^2 closed under +: {'yes' if addit else 'no'} (81 pairs); over Z (1 + 1)^3 = {2 ** 3}, 1^3 + 1^3 = 2")
print(f"dual points (a eps, b eps) on y = x^3 over F_3: {tang}; on the x-axis y = 0: {axis}")
print(f"t = i puts (i, {cube([0, 1])[1]}i) on C, off the x-axis: C and the axis are different groups")
print("-- house example: GL_2 over F_3 --")
gl = [G for G in mats(2, 3) if det(lift(G, G, 0, 3), 3)[0] != 0]
nb = sum(1 for G in gl if G[1][0] == 0)
print(f"|GL_2(F_3)| = {len(gl)}, |B| = {nb}; directions at I: GL_2 {3 ** 4}, B "
      f"{sum(1 for Y in mats(2, 3) if Y[1][0] == 0)}, T {sum(1 for Y in mats(2, 3) if Y[1][0] == Y[0][1] == 0)}")
print(f"mistake 1, trace-zero S = {S} used as a group element: det(I + S) = {det(lift([[1, 1], [1, 1]], S, 0))[0]}, not 1")
print(f"mistake 2, the product for the bracket: h h = {imul(H, H)}, trace {tr(imul(H, H))}, outside sl_2")
assert same and [c for n, p, c in counts] == [3 ** 3, 5 ** 3, 3 ** 8] and ker == 3 ** 3   # three roads agree with n^2 - 1
assert by_group(H, E) == imul([[2, 0], [0, 2]], E) and by_group(E, F) == H and agree and anti and jac
assert traces == [0] and ads == [imul([[2, 0], [0, 2]], E), Z2, imul([[-2, 0], [0, -2]], F)]
assert orth == {(2, 3): 3, (2, 5): 5, (3, 3): 27, (2, 2): 8} and naive == 2 and on and addit and tang == axis == [(0, 0), (1, 0), (2, 0)]
assert smooth == [(p * (p * p - 1), p ** 3, True) for p in (3, 5)] and mu == {2: ([1], 2), 3: ([1, 2], 1)}
assert len(gl) == (9 - 1) * (9 - 3) and nb == 2 * 2 * 3 and det(lift([[1, 1], [1, 1]], S, 0))[0] == 0 and tr(imul(H, H)) == 2
print("ALL CHECKS PASS")

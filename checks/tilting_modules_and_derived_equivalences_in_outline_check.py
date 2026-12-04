# Tilting in outline -- the check behind the card.  Nothing is imported.  Field Q.
# A representation of a quiver is a dimension per vertex and a matrix per arrow.  Hom and
# Ext^1 come from one linear map (Ringel's exact sequence), its rank found by exact integer
# row reduction.  Roads: Hom/Ext of real representations; the BGP reflection formula on
# dimension vectors; the Euler form carried isometrically from A to B; Coxeter polynomials.
def gcd(a, b):
    while b:
        a, b = b, a % b
    return abs(a)
def rank(rows):                                  # exact rank over Q, integer arithmetic only
    rows, r = [list(x) for x in rows if any(x)], 0
    for c in range(len(rows[0]) if rows else 0):
        piv = next((i for i in range(r, len(rows)) if rows[i][c]), None)
        if piv is None:
            continue
        rows[r], rows[piv] = rows[piv], rows[r]
        for i in range(len(rows)):
            if i != r and rows[i][c]:
                a, b = rows[r][c], rows[i][c]
                rows[i] = [a * x - b * y for x, y in zip(rows[i], rows[r])]
                g = 0
                for x in rows[i]:
                    g = gcd(g, x)
                rows[i] = [x // g for x in rows[i]] if g else rows[i]
        r += 1
    return r
def rep(arrows, d):                              # 0/1 dimension vector, identity on each arrow
    return d, [[[1 if d[i] and d[j] else 0] * d[i] for _ in range(d[j])] for i, j in arrows]
def hom_ext(arrows, M, N):    # 0 -> Hom -> sum Hom(M_i, N_i) -> sum_(i->j) Hom(M_i, N_j) -> Ext^1 -> 0
    (d, Ma), (e, Na) = M, N
    var = {k: n for n, k in enumerate((i, r, c) for i in range(len(d)) for r in range(e[i]) for c in range(d[i]))}
    eqs = []
    for a, (i, j) in enumerate(arrows):
        for r in range(e[j]):
            for c in range(d[i]):
                row = [0] * len(var)
                for k in range(d[j]):
                    row[var[(j, r, k)]] += Ma[a][k][c]
                for k in range(e[i]):
                    row[var[(i, k, c)]] -= Na[a][r][k]
                eqs.append(row)
    rk = rank(eqs)
    return len(var) - rk, len(eqs) - rk
def V(s):
    return tuple(int(ch) for ch in s)
def S(v):
    return "".join(str(x) for x in v)
def euler(arrows, x, y):                         # <x, y> = sum x_i y_i - sum over arrows x_i y_j
    return sum(a * b for a, b in zip(x, y)) - sum(x[i] * y[j] for i, j in arrows)
def matmul(A, B):
    return [[sum(A[i][k] * B[k][j] for k in range(len(B))) for j in range(len(B[0]))] for i in range(len(A))]
def coxeter_poly(n, arrows):                     # char poly of -C E^T; also checks E C = I
    E = [[(i == j) - sum(1 for a in arrows if a == (i, j)) for j in range(n)] for i in range(n)]
    adj = [[sum(1 for a in arrows if a == (i, j)) for j in range(n)] for i in range(n)]
    C, P = [[int(i == j) for j in range(n)] for i in range(n)], [[int(i == j) for j in range(n)] for i in range(n)]
    for _ in range(n):
        P = matmul(P, adj)
        C = [[C[i][j] + P[i][j] for j in range(n)] for i in range(n)]
    assert matmul(E, C) == [[int(i == j) for j in range(n)] for i in range(n)]
    A = [[-x for x in row] for row in matmul(C, [list(r) for r in zip(*E)])]
    c, Mk = [1], [[0] * n for _ in range(n)]
    for k in range(1, n + 1):                    # Faddeev-LeVerrier, exact in integers
        Mk = [[x + (c[-1] if i == j else 0) for j, x in enumerate(row)] for i, row in enumerate(matmul(A, Mk))]
        c.append(-sum(matmul(A, Mk)[i][i] for i in range(n)) // k)
    return c, sum(sum(r) for r in C)
def study(name, arrows, B, T, inds, refl):
    n = len(T[0])
    R = [rep(arrows, V(t)) for t in T]
    homT = [[hom_ext(arrows, a, b)[0] for b in R] for a in R]
    selfext = sum(hom_ext(arrows, a, b)[1] for a in R for b in R)
    print(f"{name}: T = {' + '.join(T)}; summands {len(T)} = vertices {n}; Ext^1(T, T) total {selfext}")
    print(f"  Hom(T_a, T_b): {homT}; dim End(T) = {sum(map(sum, homT))}")
    images, torsion = [], []
    for m in inds:
        M = rep(arrows, V(m))
        h, x = [hom_ext(arrows, t, M)[0] for t in R], [hom_ext(arrows, t, M)[1] for t in R]
        kind = "torsion" if not any(x) else "torsion-free" if not any(h) else "neither"
        phi = tuple(a - b for a, b in zip(h, x))
        assert phi == refl(V(m)) and kind != "neither"    # Hom - Ext against the reflection formula
        images.append(tuple(h) if kind == "torsion" else tuple(x))
        torsion += [m] if kind == "torsion" else []
        print(f"  M = {m}: Hom(T, M) = {S(h)}, Ext^1(T, M) = {S(x)}, {kind}; reflection gives {phi}")
    bricks = [hom_ext(B, rep(B, v), rep(B, v)) for v in images]
    box = [tuple(v) for v in box_vectors(n)]
    iso = all(euler(B, refl(x), refl(y)) == euler(arrows, x, y) for x in box for y in box)
    print(f"  B-modules made: {sorted(S(v) for v in images)}; End over B of each: {sorted(set(bricks))}")
    print(f"  Euler form kept, <s x, s y>_B = <x, y>_A, on all {len(box) ** 2} pairs in [-2, 2]^{n}: {iso}")
    assert len(set(images)) == len(inds) and set(bricks) == {(1, 0)} and iso and selfext == 0
    return homT, torsion, images
def box_vectors(n):
    out = [[]]
    for _ in range(n):
        out = [v + [k] for v in out for k in range(-2, 3)]
    return out
A2, B2 = [(0, 1)], [(1, 0)]
A3, B3 = [(0, 1), (1, 2)], [(0, 1), (2, 1)]
s2 = lambda d: (d[0], d[0] - d[1])
s3 = lambda d: (d[0], d[1], d[1] - d[2])
roots3 = ["100", "010", "001", "110", "011", "111"]
h2, tor2, im2 = study("A_2, 1 -> 2", A2, B2, ["11", "10"], ["10", "01", "11"], s2)
xy = hom_ext(B2, rep(B2, (0, 1)), rep(B2, (1, 0)))[0] + hom_ext(B2, rep(B2, (0, 1)), rep(B2, (1, 1)))[0]
print(f"  over B: Hom(01, 10) + Hom(01, 11) = {xy}: torsion 01 maps to nothing torsion-free")
h3, tor3, im3 = study("A_3, 1 -> 2 -> 3", A3, B3, ["111", "011", "010"], roots3, s3)
tiltT = [rep(A3, V(t)) for t in ["001", "111", "100"]]
hT = [[hom_ext(A3, a, b)[0] for b in tiltT] for a in tiltT]
eT = sum(hom_ext(A3, a, b)[1] for a in tiltT for b in tiltT)
print(f"tilted: T = 001 + 111 + 100 over A_3; Ext^1(T, T) total {eT}; Hom(T_a, T_b): {hT}; dim End = {sum(map(sum, hT))}")
cox = [("A_2: 1 -> 2", 2, A2), ("A_2: 2 -> 1", 2, B2), ("k x k", 2, []), ("A_3: 1 -> 2 -> 3", 3, A3),
       ("A_3: 1 -> 2 <- 3", 3, B3), ("A_3: 1 <- 2 -> 3", 3, [(1, 0), (1, 2)])]
for nm, n, ar in cox:
    c, paths = coxeter_poly(n, ar)
    print(f"Coxeter polynomial of {nm}: coefficients {c}; dim of path algebra {paths}")
p1 = hom_ext(A2, rep(A2, (1, 0)), rep(A2, (0, 1)))
p2 = hom_ext(A3, rep(A3, (1, 1, 0)), rep(A3, (0, 0, 1)))
s2h = [hom_ext(A2, rep(A2, V(t)), rep(A2, (0, 1))) for t in ["11", "10"]]
print(f"mistake 1, T = S1 + S2: Ext^1(S1, S2) = {p1[1]}, so T is not tilting")
print(f"mistake 2, APR at the non-simple P2 = 011: T = 111 + 001 + 110 has Ext^1(110, 001) = {p2[1]}")
print(f"mistake 3, T = P1 alone: summands 1 against 2 vertices; End(T) = Q, dim {h2[0][0]}")
print(f"mistake 4, Hom(T, -) alone: Hom(T, 01) = {S(h for h, _ in s2h)}; Ext^1(T, 01) = {S(x for _, x in s2h)}")
assert h2 == [[1, 1], [0, 1]] and tor2 == ["10", "11"] and xy == 0
assert h3 == [[1, 0, 0], [1, 1, 1], [0, 0, 1]] and tor3 == ["100", "010", "110", "011", "111"]
assert eT == 0 and hT == [[1, 1, 0], [0, 1, 1], [0, 0, 1]] and p1 == (0, 1) and p2 == (0, 1)
assert coxeter_poly(2, A2)[0] == coxeter_poly(2, B2)[0] != coxeter_poly(2, [])[0]
assert len({tuple(coxeter_poly(3, ar)[0]) for _, n, ar in cox[3:6]}) == 1
assert coxeter_poly(2, A2)[0] == [1] * 3 and coxeter_poly(3, A3)[0] == [1] * 4    # A_n: (x^(n+1) - 1)/(x - 1)
print("ALL CHECKS PASS")

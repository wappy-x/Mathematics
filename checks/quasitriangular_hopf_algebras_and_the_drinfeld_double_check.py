# Quasitriangular Hopf algebras and the Drinfeld double -- the check behind the card.
# Standard library only.  k[Z/2] is checked over F_p; D(G) has whole-number structure constants,
# and its modules are built over F_7, which holds 1/2 and the cube roots of 1.
from itertools import permutations, product
def rank(rows, p):                                   # Gaussian elimination mod p
    rows, r = [[v % p for v in row] for row in rows], 0
    for c in range(len(rows[0])):
        piv = next((i for i in range(r, len(rows)) if rows[i][c]), None)
        if piv is None: continue
        rows[r], rows[piv] = rows[piv], rows[r]
        iv = pow(rows[r][c], p - 2, p); rows[r] = [v * iv % p for v in rows[r]]
        for i in range(len(rows)):
            if i != r and rows[i][c]: f = rows[i][c]; rows[i] = [(a - f * b) % p for a, b in zip(rows[i], rows[r])]
        r += 1
    return r
sg = lambda v, p: v - p if v > p // 2 else v                 # a residue as a signed number
# ---- part 1: k[Z/2] = span(1, g); a tensor is a list indexed by the bits of the g-powers ----
def zmul(a, b, p):
    c = [0] * len(a)
    for i, j in product(range(len(a)), repeat=2): c[i ^ j] = (c[i ^ j] + a[i] * b[j]) % p
    return c
def emb(R, legs, n=3):                     # leg 1 of R on slots legs[0], leg 2 on slots legs[1]
    t, m = [0] * 2 ** n, [sum(1 << (n - 1 - s) for s in L) for L in legs]
    for i, j in product(range(2), repeat=2): t[i * m[0] + j * m[1]] = R[2 * i + j]
    return t
def qt(R, p):    # invertible?  (Delta x id)R = R13 R23?  (id x Delta)R = R13 R12?  Yang-Baxter?
    R12, R13, R23 = emb(R, [[0], [1]]), emb(R, [[0], [2]]), emb(R, [[1], [2]])
    return (rank([zmul(R, [int(k == i) for k in range(4)], p) for i in range(4)], p) == 4,
            emb(R, [[0, 1], [2]]) == zmul(R13, R23, p), emb(R, [[0], [1, 2]]) == zmul(R13, R12, p),
            zmul(zmul(R12, R13, p), R23, p) == zmul(zmul(R23, R13, p), R12, p))
print("k[Z/2]: 2R on (1x1, 1xg, gx1, gxg) = (1, 1, 1, -1)")
for p in (3, 5, 7):
    h = pow(2, p - 2, p); R = [h, h, h, p - h]
    print(f"F_{p}: R R = 1 {zmul(R, R, p) == [1, 0, 0, 0]}, invertible/QT2/QT3/Yang-Baxter {qt(R, p)}")
    assert zmul(R, R, p) == [1, 0, 0, 0] and all(qt(R, p))
vals = [sg(sum(R[2 * i + j] * s ** i * t ** j for i in range(2) for j in range(2)) % p, p) for s, t in product((1, -1), repeat=2)]
print("R on triv x triv, triv x sign, sign x triv, sign x sign:", *vals)
u = [sum(R[2 * i + j] for i in range(2) for j in range(2) if i ^ j == t) % p for t in range(2)]  # sum S(b_i) a_i, S(g) = g
print("Drinfeld element u = sum S(b_i) a_i =", "g" if u == [0, 1] else u)
cnt = [sum(all(qt(list(R), q)[:3]) for R in product(range(q), repeat=4)) for q in (2, 3, 5, 7)]
print("R-matrices of k[Z/2] by search over all p^4: F_2 F_3 F_5 F_7 =", *cnt)
bad = rank([zmul([h] * 4, [int(k == i) for k in range(4)], p) for i in range(4)], p)
print("wrong sign 2R' = (1, 1, 1, 1): rank", bad, "of 4, not invertible")
assert vals == [1, 1, 1, -1] and u == [0, 1] and cnt == [1, 2, 2, 2] and bad == 1
# ---- part 2: the Drinfeld double D(G); basis element b = x*n + g stands for delta_x g ----
def double(N):
    G = list(permutations(range(N))); n = len(G); ix = {g: i for i, g in enumerate(G)}
    m = [[ix[tuple(G[a][G[b][k]] for k in range(N))] for b in range(n)] for a in range(n)]
    e = ix[tuple(range(N))]; inv = [m[a].index(e) for a in range(n)]
    return G, n, m, e, inv, lambda g, y: m[m[g][y]][inv[g]]
def bmul(a, b):                            # (delta_x g)(delta_y k) = [x = g y g^-1] delta_x gk
    (x, g), (y, k) = divmod(a, n), divmod(b, n)
    return x * n + m[g][k] if x == cj(g, y) else None
def tmul(A, B):                            # product in D (x) ... (x) D, keys are tuples of basis elements
    C = {}
    for (ka, va), (kb, vb) in product(A.items(), B.items()):
        k = tuple(bmul(a, b) for a, b in zip(ka, kb))
        if None not in k: C[k] = C.get(k, 0) + va * vb
    return C
Dl = lambda b: {(y * n + b % n, z * n + b % n): 1 for y in range(n) for z in range(n) if m[y][z] == b // n}
mat = lambda A, B: [[sum(A[i][k] * B[k][j] for k in range(len(B))) % 7 for j in range(len(B[0]))] for i in range(len(A))]
kron = lambda A, B: [[A[i // len(B)][j // len(B)] * B[i % len(B)][j % len(B)] % 7 for j in range(len(A) * len(B))] for i in range(len(A) * len(B))]
summ = lambda Ms, d: [[sum(M[i][j] for M in Ms) % 7 for j in range(d)] for i in range(d)]
def module(x, rep, d):                     # k[G] (x)_{k[Z(x)]} rho, basis t_i (x) v, degree t_i x t_i^-1
    T = list({cj(g, x): g for g in reversed(range(n))}.values())    # one t per conjugate of x
    def act(b):
        y, g = divmod(b, n); M = [[0] * (len(T) * d) for _ in range(len(T) * d)]
        for i, t in enumerate(T):
            j = next(j for j, s in enumerate(T) if cj(s, x) == cj(m[g][t], x))
            z = rep(m[inv[T[j]]][m[g][t]])          # g t_i = t_j z with z in Z(x)
            for a, c in product(range(d), repeat=2): M[j * d + a][i * d + c] = z[a][c] * (cj(T[j], x) == y)
        return M
    return [act(b) for b in range(n * n)]
def hom(A1, A2):                           # dimension of {X : X A1(b) = A2(b) X for all b}, over F_7
    d1, d2 = len(A1[0]), len(A2[0])          # unknown v = (row v // d1, column v % d1) of X
    rows = [[P[v % d1][c] * (v // d1 == r) - Q[r][v // d1] * (v % d1 == c) for v in range(d1 * d2)]
            for P, Q in zip(A1, A2) for r in range(d2) for c in range(d1)]
    return d1 * d2 - rank(rows, 7)
def simples():                             # one module per (class rep x, simple module of Z(x))
    out = []
    for x in [x for x in range(n) if all(cj(g, y) != x for y in range(x) for g in range(n))]:
        Z = [z for z in range(n) if m[z][x] == m[x][z]]
        if all(m[a][b] == m[b][a] for a in Z for b in Z):        # Z(x) is cyclic here: characters
            for c in Z:                                          # a generator c: P lists its powers
                P = [e]
                while m[P[-1]][c] != e: P.append(m[P[-1]][c])
                if len(P) == len(Z): break
            w = pow(3, 6 // len(Z), 7); reps = [(lambda z, k=k: [[pow(w, k * P.index(z), 7)]], 1) for k in range(len(Z))]
        else:                                                    # Z(x) = S_3: trivial, sign, standard
            sgn = lambda z: [[(-1) ** sum(G[z][i] > G[z][j] for i in range(3) for j in range(i + 1, 3)) % 7]]
            std = lambda z: [[(int(G[z][i] == r) - int(G[z][2] == r)) % 7 for i in range(2)] for r in range(2)]
            reps = [(lambda z: [[1]], 1), (sgn, 1), (std, 2)]
        out += [(x, module(x, r, d)) for r, d in reps]
    return out
def braid(A, B):                           # c = flip . R on A (x) B, and the plain flip
    dA, dB = len(A[0]), len(B[0])
    P = [[int(j == (i % dA) * dB + i // dA) for j in range(dA * dB)] for i in range(dA * dB)]
    return mat(P, summ([kron(A[a], B[b]) for a, b in R], dA * dB)), P
for N, name in ((3, "S_3"), (2, "Z/2")):
    G, n, m, e, inv, cj = double(N); one = [x * n + e for x in range(n)]
    R = {(g * n + e, x * n + g): 1 for g in range(n) for x in range(n)}          # R = sum_g delta_g (x) g
    Ri = {(g * n + e, x * n + inv[g]): 1 for g in range(n) for x in range(n)}
    inv_ok = tmul(R, Ri) == {(a, b): 1 for a in one for b in one}
    qt1 = all(tmul(R, Dl(b)) == tmul({(k[1], k[0]): 1 for k in Dl(b)}, R) for b in range(n * n))
    R12, R13, R23 = ({r[:s] + (u,) + r[s:]: 1 for r in R for u in one} for s in (2, 1, 0))
    qt2 = {(a, c, k[1]): 1 for k in R for a, c in Dl(k[0])} == tmul(R13, R23)
    qt3 = {(k[0], b, c): 1 for k in R for b, c in Dl(k[1])} == tmul(R13, R12)
    ybe = tmul(tmul(R12, R13), R23) == tmul(tmul(R23, R13), R12)
    print(f"D({name}): dimension {n * n} = |G|^2, R R^-1 = 1 {inv_ok}; QT1 on all {n * n} basis elements {qt1}")
    print(f"D({name}): QT2 {qt2}, QT3 {qt3}, Yang-Baxter R12 R13 R23 = R23 R13 R12 {ybe}")
    assert inv_ok and qt1 and qt2 and qt3 and ybe
    S = simples(); dims = [len(M[0]) for _, M in S]
    ok = all(mat(M[a], M[b]) == (M[bmul(a, b)] if bmul(a, b) is not None else [[0] * len(M[0]) for _ in M[0]])
             for _, M in S for a in range(n * n) for b in range(n * n))
    assert ok and [[hom(A, B) for _, B in S] for _, A in S] == [[int(i == j) for j in range(len(S))] for i in range(len(S))]
    sizes = {x: len({cj(g, x) for g in range(n)}) for x, _ in S}
    for x, cl in sizes.items():
        print(f"class size {cl}, centraliser order {n // cl}: simple dimensions", *[len(M[0]) for y, M in S if y == x])
    print(f"{len(S)} simples, modules {ok}, Hom table = identity True; squares", " + ".join(str(d * d) for d in dims), "=", sum(d * d for d in dims))
    gens = [{(y * n + e,): 1} for y in range(n)] + [{(x * n + g,): 1 for x in range(n)} for g in range(n)]
    cols = [[tmul({(b,): 1}, h).get((c,), 0) - tmul(h, {(b,): 1}).get((c,), 0) for h in gens for c in range(n * n)] for b in range(n * n)]
    pairs = [(a, b) for a in range(n) for b in range(n) if m[a][b] == m[b][a]]
    orbits = len({min((cj(g, a), cj(g, b)) for g in range(n)) for a, b in pairs})
    print(f"centre dimension {n * n - rank(cols, 7)}, commuting pairs {len(pairs)}, orbits {orbits}")
    assert sum(d * d for d in dims) == n * n and n * n - rank(cols, 7) == len(S) == orbits
    if N == 2:
        c1, _ = braid(S[1][1], S[2][1]); c2, _ = braid(S[2][1], S[1][1])
        print("toric code e x m: double braid c(m,e) c(e,m) =", sg(mat(c2, c1)[0][0], 7))
        assert mat(c2, c1) == [[6]]; continue
    V = S[3][1]; c, P = braid(V, V); dV = len(c); I = [[int(i == j) for j in range(dV)] for i in range(dV)]
    rT = [summ([kron(V[a], V[d]) for a, d in Dl(b)], dV) for b in range(36)]   # D acts on V (x) V via Delta
    lin = all(mat(c, X) == mat(X, c) for X in rT)
    order, C = 1, c
    while C != I: C, order = mat(C, c), order + 1
    flip = sum(mat(P, X) == mat(X, P) for X in rT)
    print(f"V = (transpositions, trivial), dim {len(V[0])}: c module map {lin}, invertible {rank(c, 7) == dV}, order of c on V x V {order}")
    print(f"plain flip commutes with {flip} of 36 basis elements")
    print("wrong pairing (class with all irreps of G): squares sum to", sum(cl * cl for cl in sizes.values()) * n)
    assert lin and rank(c, 7) == dV and order == 3 and flip == 24
print("ALL CHECKS PASS")

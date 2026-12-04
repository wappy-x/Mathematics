# The Kronecker quiver -- the check behind the card.  Nothing is imported.
# A representation of a quiver with r arrows 1 -> 2 and dimension vector (m, n) over F_p is
# r matrices of size n by m; a pair (P, Q) of invertible matrices sends each M to Q M P.
# Roads: brute-force classes over F_2 to F_7 against Kronecker's list with P^1's closed points
# counted apart; the Jordan bridge against similarity classes; Tits forms by exact determinants.
def mul(X, Y, a, b, c, p):            # (a by b) times (b by c), flat row-major tuples, mod p
    return tuple(sum(X[i * b + k] * Y[k * c + j] for k in range(b)) % p
                 for i in range(a) for j in range(c))
def tuples(p, L):                      # every length-L tuple over F_p, in lexicographic order
    out = [()]
    for _ in range(L):
        out = [t + (v,) for t in out for v in range(p)]
    return out
def rank(X, r, c, p):                  # Gaussian elimination mod p
    rows, rk = [list(X[i * c:(i + 1) * c]) for i in range(r)], 0
    for j in range(c):
        piv = next((i for i in range(rk, r) if rows[i][j]), None)
        if piv is None: continue
        rows[rk], rows[piv] = rows[piv], rows[rk]
        inv = pow(rows[rk][j], p - 2, p)
        rows[rk] = [v * inv % p for v in rows[rk]]
        for i in range(r):
            if i != rk and rows[i][j]:
                f = rows[i][j]
                rows[i] = [(a - f * b) % p for a, b in zip(rows[i], rows[rk])]
        rk += 1
    return rk
def gl(n, p, GL={}):                   # the invertible n by n matrices over F_p, kept in GL
    if (n, p) not in GL: GL[(n, p)] = [X for X in tuples(p, n * n) if rank(X, n, n, p) == n]
    return GL[(n, p)]
def nilpotent(P, n, p):                # P to the n-th power is zero
    X = tuple(int(i == j) for i in range(n) for j in range(n))
    for _ in range(n): X = mul(X, P, n, n, n, p)
    return not any(X)
def classify(r, m, n, p):              # one representative per class: the least in its orbit
    L, seen, classes = n * m, set(), []
    for rep in tuples(p, r * L):
        if rep in seen: continue
        Ms = [rep[i * L:(i + 1) * L] for i in range(r)]
        seen |= {sum((mul(mul(Q, M, n, n, m, p), P, n, m, m, p) for M in Ms), ())
                 for P in gl(m, p) for Q in gl(n, p)}
        classes.append(Ms)
    return classes
def indecomposable(Ms, m, n, p):       # local endomorphism ring: each map is a unit or nilpotent
    units_m, units_n = set(gl(m, p)), set(gl(n, p))
    for P in tuples(p, m * m):
        MP = [mul(M, P, n, m, m, p) for M in Ms]
        for Q in tuples(p, n * n):
            if all(mul(Q, M, n, n, m, p) == X for M, X in zip(Ms, MP)):
                if not ((P in units_m and Q in units_n) or (nilpotent(P, m, p) and nilpotent(Q, n, p))):
                    return False
    return True
def kronecker_list(m, n, p):           # Kronecker: one at each real root; at (n, n) closed points
    if abs(m - n) == 1: return 1
    if m != n or n == 0: return 0
    quad = sum(1 for c1 in range(p) for c0 in range(p)                # x^2 + c1 x + c0, no root
               if all((x * x + c1 * x + c0) % p for x in range(p)))
    return p + 1 + (quad if n == 2 else 0)        # p + 1 points of degree 1, quad of degree 2
def tits(x, y, r=2): return x * x + y * y - r * x * y
print("Kronecker quiver: two arrows 1 -> 2; a representation is a pair (A, B) of n by m matrices")
for p, dims in [(2, [(a, b) for a in range(4) for b in range(4) if 0 < a + b <= 5]),
                (3, [(a, b) for a in range(3) for b in range(3) if 0 < a + b])]:
    for m, n in dims:
        cls = classify(2, m, n, p)
        ind = [Ms for Ms in cls if indecomposable(Ms, m, n, p)]
        q, pred = tits(m, n), kronecker_list(m, n, p)
        print(f"F_{p} ({m}, {n}): pairs {p ** (2 * m * n)}, classes {len(cls)}, "
              f"indecomposable {len(ind)}, Kronecker's list {pred}, q = {q}")
        assert len(ind) == pred and q == (m - n) ** 2 and (len(ind) > 0) == (q in (0, 1))   # q: the gap squared
        if (m, n) == (1, 1) and p == 3: print("F_3 (1, 1) points (a : b):", *(f"({M[0][0]} : {M[1][0]})" for M in ind))
        if (m, n) == (2, 2):
            forms = []
            for A, B in ind:                                         # det(tA - sB) = s^2, st, t^2
                f = [(B[0] * B[3] - B[1] * B[2]) % p, (A[1] * B[2] + B[1] * A[2] - A[0] * B[3] - B[0] * A[3]) % p,
                     (A[0] * A[3] - A[1] * A[2]) % p]
                lead = next(v for v in f if v)
                forms.append(tuple(v * pow(lead, p - 2, p) % p for v in f))
            print(f"F_{p} (2, 2) det(tA - sB), coefficients of s^2, st, t^2:", sorted(forms))
            with_b, seen, sim = sum(1 for A, B in cls if rank(B, 2, 2, p) == 2), set(), 0
            inverse = {g: h for g in gl(2, p) for h in gl(2, p) if mul(g, h, 2, 2, 2, p) == (1, 0, 0, 1)}
            for X in tuples(p, 4):
                if X not in seen:
                    sim += 1
                    seen |= {mul(mul(g, X, 2, 2, 2, p), inverse[g], 2, 2, 2, p) for g in gl(2, p)}
            print(f"F_{p} (2, 2) classes with B invertible {with_b}, similarity classes of 2 by 2 "
                  f"matrices {sim}, p^2 + p = {p * p + p}")
            assert with_b == sim == p * p + p
            if p == 2: assert sorted(forms) == [(0, 0, 1), (1, 0, 0), (1, 0, 1), (1, 1, 1)]
print("dimension (1, 1): indecomposables with 2 arrows against 3 arrows")
for p in (2, 3, 5, 7):
    two = sum(1 for Ms in classify(2, 1, 1, p) if indecomposable(Ms, 1, 1, p))
    three = sum(1 for Ms in classify(3, 1, 1, p) if indecomposable(Ms, 1, 1, p))
    print(f"F_{p}: two arrows {two} (p + 1 = {p + 1}), three arrows {three} (p^2 + p + 1 = {p * p + p + 1})")
    assert two == p + 1 and three == p * p + p + 1
def det(C):                            # Bareiss elimination: exact integer determinant
    A, n, sign, prev = [row[:] for row in C], len(C), 1, 1
    for k in range(n - 1):
        piv = next((i for i in range(k, n) if A[i][k]), None)
        if piv is None: return 0
        if piv != k: A[k], A[piv], sign = A[piv], A[k], -sign
        for i in range(k + 1, n):
            for j in range(k + 1, n):
                A[i][j] = (A[i][j] * A[k][k] - A[i][k] * A[k][j]) // prev
        prev = A[k][k]
    return sign * A[n - 1][n - 1]
def cartan(nv, edges):                 # C = 2I - adjacency, so x^T C x = 2 q(x)
    C = [[2 * (i == j) for j in range(nv)] for i in range(nv)]
    for i, j in edges: C[i][j], C[j][i] = C[i][j] - 1, C[j][i] - 1
    return C
def arms(lengths):                     # a star: centre 0 and arms of the given lengths
    edges, v = [], 1
    for L in lengths:
        edges += [(0 if k == 0 else v + k - 1, v + k) for k in range(L)]
        v += L
    return v, edges
EXT = [("A~1 (Kronecker)", 2, [(0, 1), (0, 1)], [1, 1], 1, 2),
       ("A~3", 4, [(0, 1), (1, 2), (2, 3), (3, 0)], [1, 1, 1, 1], 3, 4),
       ("D~4", *arms([1, 1, 1, 1]), [2, 1, 1, 1, 1], 4, 4),
       ("E~6", *arms([2, 2, 2]), [3, 2, 1, 2, 1, 2, 1], 2, 3),
       ("E~7", *arms([3, 3, 1]), [4, 3, 2, 1, 3, 2, 1, 2], 3, 2),
       ("E~8", *arms([5, 2, 1]), [6, 5, 4, 3, 2, 1, 4, 2, 3], 5, 1)]
print("extended Dynkin diagrams: null root d, C d, det C, and the Dynkin diagram left by one vertex")
for name, nv, edges, d, cut, dynkin_det in EXT:
    C = cartan(nv, edges)
    Cd = [sum(C[i][j] * d[j] for j in range(nv)) for i in range(nv)]
    D = [[C[i][j] for j in range(nv) if j != cut] for i in range(nv) if i != cut]
    minors = [det([row[:k] for row in D[:k]]) for k in range(1, nv)]
    print(f"{name}: d = {d}, sum {sum(d)}, C d = 0: {not any(Cd)}, det C = {det(C)}, "
          f"minors after cutting a 1: {minors}")
    assert not any(Cd) and det(C) == 0 and all(v > 0 for v in minors) and minors[-1] == dynkin_det
K3 = cartan(2, [(0, 1)] * 3)
print(f"three arrows: q(1, 1) = {tits(1, 1, 3)}, det C = {det(K3)}: indefinite, wild")
assert tits(1, 1, 3) == -1 and det(K3) < 0
Kv, Mv, G1, G2 = [2, -1, -1, 1], [1, 0, 0, 0], [1, 0, 1, 1], [1, 1, 0, 1]   # vibration, joint 2 massless; G1 is g1^-1
pen = [P[0] * P[3] - P[1] * P[2] for s, t in ((1, 1), (1, 0), (0, 1)) for P in [[t * k - s * w for k, w in zip(Kv, Mv)]]]
m22 = lambda X, Y: [X[i] * Y[j] + X[i + 1] * Y[j + 2] for i in (0, 2) for j in (0, 1)]   # exact 2 by 2 product
print(f"vibration K = {Kv}, M = {Mv}, row by row: det(tK - sM) at (1 : 1), (1 : 0), (0 : 1) = {pen}\n"
      f"vibration g2 K g1^-1, g2 M g1^-1 = {[m22(m22(G2, X), G1) for X in (Kv, Mv)]}")
assert pen == [0, 0, 1] and [m22(m22(G2, X), G1) for X in (Kv, Mv)] == [[1, 0, 0, 1], [1, 0, 0, 0]]
print("ALL CHECKS PASS")

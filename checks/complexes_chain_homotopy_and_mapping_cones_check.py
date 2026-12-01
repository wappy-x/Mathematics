# Complexes, chain homotopy and mapping cones -- the check behind the card.
# Only gcd is imported.  A complex is two dicts: degree n -> the list of cyclic
# summands of C_n (0 stands for Z, m for Z/m), and n -> the integer matrix of
# d_n : C_n -> C_(n-1).  The cone of f : P -> Q is built from the formula, and
# "f is a quasi-isomorphism" is decided twice: through H(f), and through H(cone).
from math import gcd
DEG = range(-1, 6)

def zero(r, c): return [[0] * c for _ in range(r)]
def mul(A, B, r, k, c): return [[sum(A[i][t] * B[t][j] for t in range(k)) for j in range(c)] for i in range(r)]
def red(x, m): return x % m if m else x
def ob(C, n): return C[0].get(n, [])
def dm(C, n): return C[1].get(n, zero(len(ob(C, n - 1)), len(ob(C, n))))
def fm(f, P, Q, n): return f.get(n, zero(len(ob(Q, n)), len(ob(P, n))))
def name(o): return {0: "Z", 1: "0"}.get(o, f"Z/{o}")
def yn(b): return "yes" if b else "no"

def cone(P, Q, f, s=-1):                 # cone_n = P_(n-1) + Q_n, d(p, q) = (s dp, f p + dq)
    obj, d = {n: ob(P, n - 1) + ob(Q, n) for n in DEG}, {}
    for n in DEG:
        a, b, c, e = len(ob(P, n - 2)), len(ob(Q, n - 1)), len(ob(P, n - 1)), len(ob(Q, n))
        A, F, B = dm(P, n - 1), fm(f, P, Q, n - 1), dm(Q, n)
        d[n] = [[s * A[i][j] for j in range(c)] + [0] * e for i in range(a)] + [F[i] + B[i] for i in range(b)]
    return obj, d

def dd(C, n):                            # d_(n-1) d_n, reduced in the target's summands
    t = ob(C, n - 2)
    M = mul(dm(C, n - 1), dm(C, n), len(t), len(ob(C, n - 1)), len(ob(C, n)))
    return [[red(x, t[i]) for x in row] for i, row in enumerate(M)]

def H(C, n):                             # homology of a complex with one summand per degree
    if not ob(C, n): return 1, 0
    m, t, s = ob(C, n)[0], ob(C, n - 1), ob(C, n + 1)
    b, nn = (dm(C, n)[0][0], t[0]) if t else (0, 1)
    a = dm(C, n + 1)[0][0] if s else 0
    g = (1 if b == 0 else 0) if nn == 0 else nn // gcd(nn, b)
    k, i = gcd(g, m), gcd(a, m)          # kernel = <k>, image = <i>, inside Z/m
    return ((1 if k == 0 else 0) if i == 0 else i // k), k

def Hf(P, Q, f, n):                      # is H_n(f) an isomorphism?
    (oP, kP), (oQ, kQ) = H(P, n), H(Q, n)
    if oP == 1 or oQ == 1: return oP == oQ
    c = red(f[n][0][0] * kP, ob(Q, n)[0]) // kQ
    return oP == oQ and gcd(c, oQ) == 1

def rank2(M):                            # rank over F2, by an xor basis
    basis = []
    for row in M:
        v = sum((x % 2) << j for j, x in enumerate(row))
        for u in basis: v = min(v, v ^ u)
        if v: basis.append(v); basis.sort(reverse=True)
    return len(basis)

def count2(M, c):                        # brute force: sizes of kernel and image over F2
    imgs = [tuple(sum(r[j] * ((v >> j) & 1) for j in range(c)) % 2 for r in M) for v in range(2 ** c)]
    return sum(1 for w in imgs if not any(w)), len(set(imgs))

P = ({1: [0], 0: [0]}, {1: [[2]]})       # Z --times 2--> Z, degrees 1 and 0
Q = ({0: [2]}, {})                       # Z/2 in degree 0
f = {0: [[1]]}                           # reduction mod 2
C = cone(P, Q, f)
hp, hq, hc = [name(H(P, n)[0]) for n in (1, 0)], [name(H(Q, n)[0]) for n in (1, 0)], [name(H(C, n)[0]) for n in (2, 1, 0)]
quasi_by_Hf = all(Hf(P, Q, f, n) for n in DEG)
quasi_by_cone = all(H(C, n)[0] == 1 for n in DEG)
print("P: Z -> Z, times 2, degrees 1 and 0.  Q: Z/2 in degree 0.  f_0: reduction mod 2")
print(f"H(P) in degrees 1, 0: {hp};  H(Q): {hq}")
print(f"road 1, H(f) an isomorphism in every degree: {yn(quasi_by_Hf)}")
print(f"cone, degrees 2, 1, 0: {[name(ob(C, n)[0]) for n in (2, 1, 0)]}; d_2 = {C[1][2]}, d_1 = {C[1][1]}")
print(f"cone d o d = 0 in every degree: {yn(all(not any(map(any, dd(C, n))) for n in DEG))}")
print(f"road 2, H(cone) in degrees 2, 1, 0: {hc}")
W, a2, a1, m0 = range(-12, 13), C[1][2][0][0], C[1][1][0][0], ob(C, 0)[0]   # read off the cone
kerw = [x for x in W if a2 * x == 0]
hit = all(any(a2 * y == x for y in range(-6, 7)) for x in W if red(a1 * x, m0) == 0)
hits = sorted({red(a1 * x, m0) for x in W})
print(f"road 3, elements -12..12: ker(d_2) = {kerw}; every x with d_1 x = 0 is d_2 y: {yn(hit)}; d_1 hits {hits}")
up = C[1][1][0][0] * 1                   # chase: cycle 1 in P_0, lifted to (1, 0) in cone_1
print(f"chase: class of 1 in H_0(P) -> (1, 0) in cone_1 -> d gives {up} in Q_0 = f_0(1) = {f[0][0][0]}")
Ci = cone(P, P, {n: [[1]] for n in (0, 1)})
def hmat(n):                             # h(p, q) = (q, 0) : P_(n-1) + P_n -> P_n + P_(n+1)
    a, b, c = len(ob(P, n - 1)), len(ob(P, n)), len(ob(P, n + 1))
    return [[1 if j == a + i else 0 for j in range(a + b)] for i in range(b)] + zero(c, a + b)
def homotopy_ok(n):
    r = len(ob(Ci, n))
    L = mul(dm(Ci, n + 1), hmat(n), r, len(ob(Ci, n + 1)), r)
    R = mul(hmat(n - 1), dm(Ci, n), r, len(ob(Ci, n - 1)), r)
    return all(L[i][j] + R[i][j] == (i == j) for i in range(r) for j in range(r))
print(f"cone of the identity of P, dh + hd = 1 in every degree: {yn(all(homotopy_ok(n) for n in DEG))}")
back = [y for y in range(-6, 7) if 2 * y == 0]
print(f"maps Z/2 -> Z: y with 2y = 0, y in -6..6: {back}; so g = 0 is the only chain map Q -> P")
gf = sorted({red(y * f[0][0][0], H(P, 0)[0]) for y in back})   # H_0(g f) on the class of 1, every g
print(f"H_0(g o f) on the class of 1, over every g: {gf}; quasi-isomorphism with no homotopy inverse: {yn(quasi_by_Hf and 1 not in gf)}")
print(f"a section of mod 2 is the same map Z/2 -> Z: only {back}; the cone is exact, not contractible")
X, E = [[0, 0], [1, 0]], [[1, 0]]        # times x on F2[x]/(x^2), basis 1, x; and x -> 0
house = []
for k in (1, 2, 3):
    Pk = ({n: [2, 2] for n in range(k + 1)}, {n: X for n in range(1, k + 1)})
    T, hres = cone(Pk, Q, {0: E}), [2 - rank2(dm(Pk, n)) - rank2(dm(Pk, n + 1)) for n in range(k + 1)]
    ranks = [len(ob(T, n)) - rank2(dm(T, n)) - rank2(dm(T, n + 1)) for n in range(k + 2)]
    counts = []
    for n in range(k + 2):
        kz, _ = count2(dm(T, n), len(ob(T, n)))
        _, im = count2(dm(T, n + 1), len(ob(T, n + 1)))
        counts.append((kz // im).bit_length() - 1)
    house.append((k, ranks, counts, hres))
    print(f"house, cut at length {k}: resolution H dims {hres}; cone H dims, degrees 0..{k + 1}: rank {ranks}, count {counts}")
Cs = cone(P, P, {n: [[1]] for n in (0, 1)}, s=1)
print(f"mistake 1, no minus on dP: cone of the identity, d_1 d_2 = {dd(Cs, 2)}, not zero")
P0 = ({0: [0]}, {})
C0 = cone(P0, Q, f)
print(f"mistake 2, drop P_1 (f: Z -> Z/2 alone): H(cone) in degrees 1, 0: {[name(H(C0, n)[0]) for n in (1, 0)]}")
hz = [name(H(cone(P, Q, {}), n)[0]) for n in (2, 1, 0)]
print(f"mistake 3, the zero map P -> Q, same groups both sides: H(cone) in degrees 2, 1, 0: {hz}")
assert hp == ["0", "Z/2"] and hq == ["0", "Z/2"]                         # by hand: H_0(P) = Z/2Z
assert C[0][2] == [0] and C[0][1] == [0] and C[0][0] == [2] and C[1][2] == [[-2]] and C[1][1] == [[1]]
assert quasi_by_Hf and quasi_by_cone and hc == ["0", "0", "0"]           # two roads agree
assert kerw == [0] and hit and hits == [0, 1] and back == [0] and gf == [0] and up % 2 == f[0][0][0]
assert all(homotopy_ok(n) for n in DEG)
assert all(r == c == [0] * (k + 1) + [1] and h == [1] + [0] * (k - 1) + [1] for k, r, c, h in house)           # one F2 left, at the top
assert dd(Cs, 2) == [[4]] and name(H(C0, 1)[0]) == "Z" and not all(Hf(P0, Q, f, n) for n in DEG)
assert hz == ["0", "Z/2", "Z/2"] and not all(Hf(P, Q, {0: [[0]]}, n) for n in DEG)
print("ALL CHECKS PASS")

# Central simple algebras and the Brauer group -- the check behind the card.  Standard library only.
# A quaternion algebra (a, b) has basis 1, i, j, k = ij with i^2 = a, j^2 = b, ij = -ji.
# Road 1: 2 by 2 matrices obeying the relations, or a norm that never vanishes.  Road 2: the
# Hilbert symbol formula at each place.  Road 3: brute-force search for local solutions.
P = 1000003                       # a large prime: rank mod P equal to the size means full rank over Q

def qmul(x, y, a, b):             # product of x0 + x1 i + x2 j + x3 k and y0 + ... in (a, b)
    x0, x1, x2, x3 = x; y0, y1, y2, y3 = y
    return [x0*y0 + a*x1*y1 + b*x2*y2 - a*b*x3*y3, x0*y1 + x1*y0 - b*x2*y3 + b*x3*y2,
            x0*y2 + x2*y0 + a*x1*y3 - a*x3*y1, x0*y3 + x3*y0 + x1*y2 - x2*y1]

def mmul(A, B, m):
    return [[(A[r][0]*B[0][c] + A[r][1]*B[1][c]) % m for c in range(2)] for r in range(2)]

def rank(rows, p):                # rank of an integer matrix modulo the prime p, by elimination
    M = [[x % p for x in r] for r in rows]; rk = 0
    for c in range(len(M[0])):
        piv = next((r for r in range(rk, len(M)) if M[r][c]), None)
        if piv is None: continue
        M[rk], M[piv] = M[piv], M[rk]; inv = pow(M[rk][c], p - 2, p)
        M[rk] = [x * inv % p for x in M[rk]]
        for r in range(len(M)):
            if r != rk and M[r][c]:
                f = M[r][c]; M[r] = [(x - f * y) % p for x, y in zip(M[r], M[rk])]
        rk += 1
    return rk

def matrix_split(a, b, I, J, m):  # relations I^2 = a, J^2 = b, IJ = -JI mod m, and the span of 1, I, J, IJ
    IJ, JI = mmul(I, J, m), mmul(J, I, m)
    rel = (mmul(I, I, m) == [[a % m, 0], [0, a % m]], mmul(J, J, m) == [[b % m, 0], [0, b % m]],
           all((IJ[r][c] + JI[r][c]) % m == 0 for r in range(2) for c in range(2)))
    return "yes" if all(rel) else "no", rank([[1, 0, 0, 1], sum(I, []), sum(J, []), sum(IJ, [])], m)

def val(x, p):
    v = 0
    while x % p == 0: x //= p; v += 1
    return v, x

def hilbert(a, b, p):             # p = 0 is the real place
    if p == 0: return -1 if a < 0 and b < 0 else 1
    al, u = val(a, p); be, w = val(b, p)
    if p == 2:
        e = lambda t: ((t - 1) // 2) % 2; o = lambda t: ((t * t - 1) // 8) % 2
        return (-1) ** ((e(u) * e(w) + al * o(w) + be * o(u)) % 2)
    leg = lambda t: 1 if pow(t % p, (p - 1) // 2, p) == 1 else -1
    return (-1) ** ((al * be * (p - 1) // 2) % 2) * leg(u) ** be * leg(w) ** al

def local_search(a, b, p):        # a primitive solution of z^2 = a x^2 + b y^2 mod p^2 (mod 32 at 2)
    if p == 0: return 1 if a > 0 or b > 0 else -1     # over R: some term must be positive
    m = 32 if p == 2 else p * p
    roots = {}
    for z in range(m): roots.setdefault(z * z % m, []).append(z)
    for x in range(m):
        for y in range(m):
            for z in roots.get((a * x * x + b * y * y) % m, []):
                if x % p or y % p or z % p: return 1
    return -1

# ---- (1, 3) over Q: i -> [[1, 0], [0, -1]], j -> [[0, 3], [1, 0]] ----
rel, span = matrix_split(1, 3, [[1, 0], [0, -1]], [[0, 3], [1, 0]], P)
print(f"(1, 3) over Q: relations {rel}, span of 1, I, J, IJ = {span}; (1 + i)(1 - i) = {qmul([1, 1, 0, 0], [1, -1, 0, 0], 1, 3)}")
assert rel == "yes" and span == 4
assert qmul([1, 1, 0, 0], [1, -1, 0, 0], 1, 3) == [0, 0, 0, 0]
# ---- (-1, -1) over Q: the norm is a sum of four squares ----
q, qbar = [1, 1, 1, 1], [1, -1, -1, -1]
print(f"(-1, -1): (1 + i + j + k)(1 - i - j - k) = {qmul(q, qbar, -1, -1)}, so the inverse is (1 - i - j - k)/4")
assert qmul(q, qbar, -1, -1) == [sum(t * t for t in q), 0, 0, 0]
# ---- (-1, -1) over F_p: x^2 + y^2 = -1 gives i -> [[0, -1], [1, 0]], j -> [[x, y], [y, -x]] ----
for p in (3, 5, 7, 11, 13, 17):
    x, y = next((x, y) for x in range(p) for y in range(p) if (x * x + y * y + 1) % p == 0)
    rel, span = matrix_split(-1, -1, [[0, -1], [1, 0]], [[x, y], [y, -x]], p)
    print(f"(-1, -1) over F_{p}: x = {x}, y = {y}, relations {rel}, span {span}")
    assert rel == "yes" and span == 4 and hilbert(-1, -1, p) == 1
# ---- invariants at the places inf, 2, 3, 5, 7, by formula and by search ----
places, names = (0, 2, 3, 5, 7), ("inf", "2", "3", "5", "7")
for a, b in ((-1, -1), (-1, 3), (-1, -3), (2, 5)):
    hs = [hilbert(a, b, p) for p in places]; ls = [local_search(a, b, p) for p in places]
    inv = ["1/2" if h == -1 else "0" for h in hs]; halves = hs.count(-1)
    print(f"({a}, {b}) at places {' '.join(names)}")
    print(f"  Hilbert symbol formula: {' '.join(str(h) for h in hs)}")
    print(f"  local search:           {' '.join(str(h) for h in ls)}")
    print(f"  invariants:             {' '.join(inv)}; sum {halves // 2}, which is 0 mod 1")
    assert hs == ls and halves % 2 == 0 and hs == [hilbert(b, a, p) for p in places]   # symmetric
assert [hilbert(-1, -1, p) for p in places] == [-1, -1, 1, 1, 1]
# ---- Skolem-Noether: the automorphism i -> j, j -> k, k -> i of (-1, -1) is conjugation ----
I, J, K = [0, 1, 0, 0], [0, 0, 1, 0], [0, 0, 0, 1]
us = [[s, t, u, v] for s in (-1, 0, 1) for t in (-1, 0, 1) for u in (-1, 0, 1) for v in (-1, 0, 1)
      if [s, t, u, v] != [0] * 4 and qmul([s, t, u, v], I, -1, -1) == qmul(J, [s, t, u, v], -1, -1)
      and qmul([s, t, u, v], J, -1, -1) == qmul(K, [s, t, u, v], -1, -1)]
print(f"u with u i = j u and u j = k u, entries in -1, 0, 1: {us}; u k = i u: {'yes' if all(qmul(u, K, -1, -1) == qmul(I, u, -1, -1) for u in us) else 'no'}")
assert us == [[-1, -1, -1, -1], [1, 1, 1, 1]]
assert all(qmul(u, K, -1, -1) == qmul(I, u, -1, -1) for u in us)
# ---- [H] + [H] = 0: x (x) y -> (q -> x q y) from H (x) H^op to End_R(H), and the same for C ----
E4 = [[1 if r == c else 0 for c in range(4)] for r in range(4)]
rowsH = [sum(([qmul(qmul(E4[s], E4[c], -1, -1), E4[t], -1, -1)[r] for c in range(4)] for r in range(4)), [])
         for s in range(4) for t in range(4)]
rowsC = [sum(([qmul(qmul(E4[s], E4[c], -1, 0), E4[t], -1, 0)[r] for c in range(2)] for r in range(2)), [])
         for s in range(2) for t in range(2)]        # C is (-1, 0) cut down to the basis 1, i
rH, rC = rank(rowsH, P), rank(rowsC, P)
print(f"H (x) H^op -> End_R(H): rank {rH} of 16;  C (x) C^op -> End_R(C): rank {rC} of 4")
assert rH == 16 and rC == 2
# ---- Br(F_p) = 0: every (a, b) splits, and every nonzero number is a norm from F_(p^2) ----
for p in (3, 5, 7, 11):
    split = sum(1 for a in range(1, p) for b in range(1, p)
                if any((a * x * x + b * y * y) % p == 1 for x in range(p) for y in range(p)))
    n = next(t for t in range(2, p) if pow(t, (p - 1) // 2, p) == p - 1)
    norms = {(x * x - n * y * y) % p for x in range(p) for y in range(p)} - {0}
    print(f"F_{p}: quaternion algebras split {split} of {(p - 1) ** 2}; norms from F_{p * p} hit {len(norms)} of {p - 1}")
    assert split == (p - 1) ** 2 and len(norms) == p - 1
# ---- what breaks ----
J2 = mmul([[0, 1], [0, 0]], [[0, 1], [0, 0]], P)
print(f"house T: dimension 3, a square: {'yes' if any(n * n == 3 for n in range(4)) else 'no'}; J^2 = {J2}")
def cc_mul(p, q):                  # C (x)_R C as a + b x + c y + d xy with x^2 = y^2 = -1
    a, b, c, d = p; e, f, g, h = q
    return [a*e - b*f - c*g + d*h, a*f + b*e - c*h - d*g, a*g + c*e - b*h - d*f, a*h + d*e + b*g + c*f]
prod = cc_mul([1, 0, 0, 1], [1, 0, 0, -1])
print(f"C over R: dimension 2, a square: {'yes' if any(n * n == 2 for n in range(3)) else 'no'}; (1 + xy)(1 - xy) in C (x) C = {prod}")
assert J2 == [[0, 0], [0, 0]] and prod == [0, 0, 0, 0]
print(f"(-1, 3) judged at the real place alone: {hilbert(-1, 3, 0)}; ramified at {[p for p in places[1:] if hilbert(-1, 3, p) == -1]}")
assert [p for p in places if hilbert(-1, 3, p) == -1] == [2, 3]
print("ALL CHECKS PASS")

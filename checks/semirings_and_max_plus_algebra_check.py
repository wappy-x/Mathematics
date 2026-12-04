# Semirings and max-plus algebra -- the check behind the card.  Standard library only.
# A semiring is (zero, one, add, mul).  Max-plus: add = max, mul = +, zero = None (minus
# infinity), one = 0.  Entry A[i][j] is the arrow from j to i.  Roads to the eigenvalue:
# every cycle's mean, Karp's formula, the periodic regime of x(k+1) = A x(k).  Roads to the
# eigenvector and best paths: the star as I + A + ... + A^(n-1) against Floyd-Warshall,
# and the three semirings against each other through homomorphisms.
from fractions import Fraction as Q
from itertools import permutations

def mx(a, b): return b if a is None else a if b is None else max(a, b)
def pl(a, b): return None if a is None or b is None else a + b
NAT, BOOL, MAXP = (0, 1, lambda a, b: a + b, lambda a, b: a * b), (0, 1, max, min), (None, Q(0), mx, pl)
def s(x): return "-inf" if x is None else str(x)
def row(r): return "[" + ", ".join(s(x) for x in r) + "]"

def mul(S, A, B):
    z, _, add, m = S
    return [[_sum(S, [m(A[i][k], B[k][j]) for k in range(len(B))]) for j in range(len(B[0]))] for i in range(len(A))]
def _sum(S, xs):
    t = S[0]
    for x in xs: t = S[2](t, x)
    return t
def eye(S, n): return [[S[1] if i == j else S[0] for j in range(n)] for i in range(n)]
def madd(S, A, B): return [[S[2](a, b) for a, b in zip(r, t)] for r, t in zip(A, B)]
def star_sum(S, A):                    # I + A + A^2 + ... + A^(n-1)
    P = T = eye(S, len(A))
    for _ in range(len(A) - 1):
        P = mul(S, P, A); T = madd(S, T, P)
    return T
def star_fw(S, A):                     # Floyd-Warshall, then add I (no cycle may help)
    T, n = [r[:] for r in A], len(A)
    for k in range(n):
        T = [[S[2](T[i][j], S[3](T[i][k], T[k][j])) for j in range(n)] for i in range(n)]
    return madd(S, eye(S, n), T)

print("== the shuttle: A = [[1, 3], [2, 0]] over max-plus ==")
A, n = [[Q(1), Q(3)], [Q(2), Q(0)]], 2
means = []
for L in range(1, n + 1):
    for c in permutations(range(n), L):
        if c[0] == min(c):
            w = sum(A[c[(t + 1) % L]][c[t]] for t in range(L))
            means.append(w / L)
            print("cycle " + " -> ".join(str(v + 1) for v in c + (c[0],)) + f": weight {w}, mean {w / L}")
lam = max(means)
D = [[Q(0)] * n]                                   # Karp: D_k = A^k applied to (0, ..., 0)
for k in range(n):
    D.append([mx(*[pl(A[i][j], D[-1][j]) for j in range(n)]) for i in range(n)])
karp = max(min((D[n][i] - D[k][i]) / (n - k) for k in range(n)) for i in range(n))
x = [[Q(0), Q(0)]]
for k in range(8):
    x.append([mx(*[pl(A[i][j], x[-1][j]) for j in range(n)]) for i in range(n)])
for k in range(9):
    print(f"chart,{k},{float(x[k][0]):.1f},{float(x[k][1]):.1f},{float(lam * k):.1f}")
per = [(x[k + 2][0] - x[k][0]) / 2 for k in range(1, 7) if x[k + 2][0] - x[k][0] == x[k + 2][1] - x[k][1]]
print(f"eigenvalue: largest cycle mean {lam}, Karp {karp}, periodic regime {per[0]} per step")
assert lam == karp == per[0] == Q(5, 2) and len(per) == 6
B = [[a - lam for a in r] for r in A]
print("A - 5/2 = " + ", ".join(row(r) for r in B))
Bs, Bf = star_sum(MAXP, B), star_fw(MAXP, B)
print("star of A - 5/2: " + ", ".join(row(r) for r in Bs))
v = [r[0] for r in Bs]
Av = [mx(*[pl(A[i][j], v[j]) for j in range(n)]) for i in range(n)]
print(f"v = {row(v)}, A v = {row(Av)}, 5/2 + v = {row([lam + a for a in v])}")
assert Bs == Bf and Av == [lam + a for a in v] and [r[1] for r in Bs] == [Q(1, 2) + a for a in v]
P, K = [eye(MAXP, n)], None
for k in range(1, 9): P.append(mul(MAXP, P[-1], A))
for k in range(1, 7):
    if K is None and P[k + 2] == [[5 + a for a in r] for r in P[k]]: K = k
for k in (1, 2, 3, 4): print(f"A^{k} = " + ", ".join(row(r) for r in P[k]))
print(f"cyclicity: A^(k+2) = 5 + A^k from k = {K} on")
assert K == 2 and P[3] != [[5 + a for a in r] for r in P[1]]

print("== the project: Design 3, Order 2, Build 5, Test 1 days ==")
dur, arrows = [3, 2, 5, 1], [(0, 1), (0, 2), (1, 2), (2, 3), (1, 3)]
names = ("Design", "Order", "Build", "Test")
M = {S: [[S[0]] * 4 for _ in range(4)] for S in (NAT, BOOL)}
MP = [[None] * 4 for _ in range(4)]
for j, i in arrows:
    M[NAT][i][j], M[BOOL][i][j], MP[i][j] = 1, 1, Q(dur[j])
stars = {"routes (N)": (star_sum(NAT, M[NAT]), star_fw(NAT, M[NAT])),
         "reach (B)": (star_sum(BOOL, M[BOOL]), star_fw(BOOL, M[BOOL])),
         "heaviest (max-plus)": (star_sum(MAXP, MP), star_fw(MAXP, MP))}
for name, (T1, T2) in stars.items():
    assert T1 == T2
    print(f"{name}: " + ", ".join(names[i] + row(r) for i, r in enumerate(T1)))
Sn, Sb, Sm = (stars[k][0] for k in stars)
assert Sb == [[int(a > 0) for a in r] for r in Sn] == [[int(a is not None) for a in r] for r in Sm]
start = [Sm[i][0] for i in range(4)]
print(f"start days {row(start)}, finish day {start[3] + dur[3]}, routes D to T {Sn[3][0]}")
assert start == [0, 3, 5, 10] and Sn[3][0] == 3

print("== homomorphisms, congruences and differences ==")
h = lambda m: int(m > 0)
assert all(h(a + b) == max(h(a), h(b)) and h(a * b) == min(h(a), h(b)) for a in range(30) for b in range(30))
print(f"n -> [n > 0] from N to B: zero class {[m for m in range(30) if h(m) == 0]}, h(1) = h(2) = {h(1)}")
Z = [(a, b) for a in range(7) for b in range(7)]
eq = lambda p, q: p[0] + q[1] == p[1] + q[0]
pm = lambda p, q: (p[0] * q[0] + p[1] * q[1], p[0] * q[1] + p[1] * q[0])
assert all(eq((a + c, b + d), (e + c, f + d)) and eq(pm((a, b), (c, d)), pm((e, f), (c, d)))
           for (a, b) in Z for (c, d) in Z[::5] for (e, f) in Z if eq((a, b), (e, f)))
assert all(eq(p, q) == (p[0] - p[1] == q[0] - q[1]) for p in Z for q in Z)
pr = pm((0, 3), (0, 2))
print(f"N to Z: (2, 5) and (0, 3) both stand for {2 - 5}; (0, 3)(0, 2) = {pr}, standing for {pr[0] - pr[1]}")
assert eq((2, 5), (0, 3)) and pr[0] - pr[1] == (-3) * (-2)
P2 = [(a, b) for a in (0, 1) for b in (0, 1)]
beq = lambda p, q: max(p[0], q[1]) == max(p[1], q[0])
bad = [(p, q, r) for p in P2 for q in P2 for r in P2 if beq(p, q) and beq(q, r) and not beq(p, r)]
print(f"B with a + d = b + c: {bad[0][0]} ~ {bad[0][1]} ~ {bad[0][2]} but not {bad[0][0]} ~ {bad[0][2]}")
cls = {min(q for q in P2 if any(max(p[0], q[1], t) == max(p[1], q[0], t) for t in (0, 1))) for p in P2}
print(f"B with a + d + t = b + c + t: {len(cls)} class, the zero ring")
assert bad and len(cls) == 1

print("== what breaks ==")
tr, det = A[0][0] + A[1][1], A[0][0] * A[1][1] - A[0][1] * A[1][0]
root = int((tr * tr - 4 * det) ** 0.5)
ev = [(tr + root) / 2, (tr - root) / 2]
print(f"largest entry {max(max(r) for r in A)}, largest diagonal {max(A[0][0], A[1][1])}, "
      f"ordinary eigenvalues {ev[0]} and {ev[1]}, max-plus {lam}")
assert all(e * e - tr * e + det == 0 for e in ev) and lam not in ev
print("star of A itself: (A^k)[1][1] at k = 2, 4, 6, 8: " + ", ".join(str(P[k][0][0]) for k in (2, 4, 6, 8)))
R = [[Q(2), None], [Q(0), Q(1)]]
for lm, w in ((Q(2), [Q(0), Q(-2)]), (Q(1), [None, Q(0)])):
    Rw = [mx(*[pl(R[i][j], w[j]) for j in range(2)]) for i in range(2)]
    assert Rw == [pl(lm, a) for a in w]
    print(f"reducible [[2, -inf], [0, 1]]: eigenvalue {lm} with v = {row(w)}")
print("ALL CHECKS PASS")

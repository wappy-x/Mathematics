# Weight multiplicities of sl(3) -- the check behind the card.  Standard library only.
# A weight is a pair of whole numbers in fundamental-weight coordinates; ip(u, v) is
# 3 times the inner product, so it stays a whole number.  Three roads to the multiplicities of V(2,2):
# Freudenthal's recursion, Kostant's alternating sum of partition counts, and the
# Casimir matrix on the 36-dimensional module Sym2(C^3) x Sym2(C^3*).
G = ((2, 1), (1, 2))                       # 3 (w_i, w_j) for the fundamental weights
POS, RHO = ((2, -1), (-1, 2), (1, 1)), (1, 1)   # positive roots a1, a2, a1 + a2; rho
WORDS = ((), (1,), (2,), (1, 2), (2, 1), (1, 2, 1))   # the six members of the Weyl group
NAMES = ("e", "s1", "s2", "s1s2", "s2s1", "s1s2s1")
def ip(u, v): return sum(u[i] * G[i][j] * v[j] for i in range(2) for j in range(2))
def add(u, v, k=1): return (u[0] + k * v[0], u[1] + k * v[1])
def dimf(a, b): return (a + 1) * (b + 1) * (a + b + 2) // 2   # Weyl's dimension formula
def depth(lam, mu):                        # lam - mu = n1 a1 + n2 a2: (n1, n2), or None
    d1, d2 = lam[0] - mu[0], lam[1] - mu[1]
    return None if (2 * d1 + d2) % 3 else ((2 * d1 + d2) // 3, (d1 + 2 * d2) // 3)
def s(i, mu):                              # the two simple reflections
    return (-mu[0], mu[1] + mu[0]) if i == 1 else (mu[0] + mu[1], -mu[1])
def act(word, mu):                         # apply a Weyl group word, rightmost letter first
    for i in reversed(word): mu = s(i, mu)
    return mu
def dominant(mu):                          # reflect until both coordinates are >= 0
    while mu[0] < 0 or mu[1] < 0: mu = s(1, mu) if mu[0] < 0 else s(2, mu)
    return mu
def is_weight(lam, mu):
    n = depth(lam, dominant(mu))
    return n is not None and min(n) >= 0
def weights(lam):
    r = 2 * (lam[0] + lam[1]) + 2
    return [(a, b) for b in range(r, -r - 1, -1) for a in range(-r, r + 1) if is_weight(lam, (a, b))]
def freudenthal(lam, kmax=99, shift=RHO, log=None):   # road 1
    memo = {}
    def m(mu):
        if not is_weight(lam, mu): return 0
        nu = dominant(mu)                  # multiplicities are the same on a Weyl orbit
        if nu == lam: return 1
        if nu not in memo:
            terms = [(m(add(nu, a, k)), ip(add(nu, a, k), a)) for a in POS
                     for k in range(1, kmax + 1) if is_weight(lam, add(nu, a, k))]
            coef = ip(add(lam, shift), add(lam, shift)) - ip(add(nu, shift), add(nu, shift))
            memo[nu] = 2 * sum(x * y for x, y in terms) / coef
            if log is not None: log.append((nu, terms, coef, memo[nu]))
        return memo[nu]
    return m
def partitions(v):                         # ways to write v as a sum of positive roots
    n = depth(v, (0, 0))
    if n is None or min(n) < 0: return 0
    return sum(1 for k in range(max(n) + 1) if n[0] >= k and n[1] >= k)  # k copies of a1 + a2
def kterm(w, lam, mu): return (-1) ** len(w) * partitions(add(act(w, add(lam, RHO)), add(mu, RHO), -1))
def kostant(lam, mu, words=WORDS): return sum(kterm(w, lam, mu) for w in words)   # road 2
mons = [(i, j, 2 - i - j) for i in range(3) for j in range(3 - i)]
basis = [(a, b) for a in mons for b in mons]
idx = {v: c for c, v in enumerate(basis)}
def E(i, j):                               # x_i d/dx_j - y_j d/dy_i on Sym2(C^3) x Sym2(C^3*)
    M = [[0] * 36 for _ in range(36)]
    for c, (a, b) in enumerate(basis):
        if a[j]:
            a2 = list(a); a2[j] -= 1; a2[i] += 1
            M[idx[(tuple(a2), b)]][c] += a[j]
        if b[i]:
            b2 = list(b); b2[i] -= 1; b2[j] += 1
            M[idx[(a, tuple(b2))]][c] -= b[i]
    return M
def mul(A, B): return [[sum(A[i][k] * B[k][j] for k in range(len(B))) for j in range(len(B[0]))] for i in range(len(A))]
def rank(M):                               # integer elimination, exact
    M, r = [row[:] for row in M], 0
    for c in range(len(M[0])):
        p = next((i for i in range(r, len(M)) if M[i][c]), None)
        if p is None: continue
        M[r], M[p] = M[p], M[r]
        for i in range(r + 1, len(M)):
            M[i] = [M[r][c] * x - M[i][c] * y for x, y in zip(M[i], M[r])]
        r += 1
    return r
P9 = [mul(E(i, j), E(j, i)) for i in range(3) for j in range(3)]   # Casimir C = sum E_ij E_ji
C = [[sum(P[r][c] for P in P9) for c in range(36)] for r in range(36)]
wt = [(a[0] - b[0] - a[1] + b[1], a[1] - b[1] - a[2] + b[2]) for a, b in basis]
def casimir(mu, val):                      # road 3: dim of the val-eigenspace in weight space mu
    blk = [c for c in range(36) if wt[c] == mu]
    return len(blk) - rank([[C[r][c] - val * (r == c) for c in blk] for r in blk]) if blk else 0

lam = (2, 2)
cas = (ip(add(lam, RHO), add(lam, RHO)) - ip(RHO, RHO)) // 3
print(f"V(2,2) of sl(3): Weyl dimension {dimf(2, 2)}, |lam+rho|^2 = {ip((3, 3), (3, 3)) // 3}, "
      f"|rho|^2 = {ip(RHO, RHO) // 3}, Casimir {cas}")
log = []
m = freudenthal(lam, log=log)
ws = weights(lam)
F, K, Cs = [round(m(u)) for u in ws], [kostant(lam, u) for u in ws], [casimir(u, cas) for u in ws]
for nu, terms, coef, val in log:
    rhs = " + ".join(f"{round(x)}x{y // 3}" for x, y in terms)
    print(f"Freudenthal at {nu}: 2 x ({rhs}) = {round(2 * sum(x * y for x, y in terms)) // 3}; "
          f"18 - {ip(add(nu, RHO), add(nu, RHO)) // 3} = {coef // 3}; m = {round(val)}")
for nu in sorted({dominant(u) for u in ws}, key=lambda u: (-u[0] - u[1], u[0])):
    orb = [c for c, u in enumerate(ws) if dominant(u) == nu]
    print(f"orbit of {nu}, size {len(orb)}: Freudenthal {[F[c] for c in orb]}, "
          f"Kostant {[K[c] for c in orb]}, Casimir {[Cs[c] for c in orb]}")
print(f"{len(ws)} weights; multiplicity 1 on {F.count(1)}, 2 on {F.count(2)}, 3 on {F.count(3)}; total {sum(F)}")
for mu in ((-2, -2), (0, 0)):
    t = [(n, kterm(w, lam, mu), depth(add(act(w, (3, 3)), add(mu, RHO), -1), (0, 0))) for w, n in zip(WORDS, NAMES)]
    print(f"Kostant at {mu}: " + ", ".join(f"{n} {p:+d}" + (f" P{d}" if p else "") for n, p, d in t), f"-> {kostant(lam, mu)}")
ad = freudenthal((1, 1))
print(f"adjoint V(1,1): zero weight Freudenthal {round(ad((0, 0)))}, Kostant {kostant((1, 1), (0, 0))}, "
      f"Casimir-6 kernel {casimir((0, 0), 6)}; 6 roots x 1 + 2 = {sum(round(ad(u)) for u in weights((1, 1)))}")
spec = [(v, sum(casimir(u, v) for u in set(wt))) for v in (16, 6, 0)]
print("Casimir on Sym2(C^3) x Sym2(C^3*), 36 states:", ", ".join(f"{v} on {n}" for v, n in spec))
agree = True
for tot in range(1, 5):
    row = []
    for a in range(tot, -1, -1):
        mm, wl = freudenthal((a, tot - a)), weights((a, tot - a))
        fs = [round(mm(u)) for u in wl]
        agree &= [mm(u) for u in wl] == [kostant((a, tot - a), u) for u in wl] and sum(fs) == dimf(a, tot - a)
        row.append(f"V({a},{tot - a}) {sum(fs)}")
    print(f"a+b = {tot}: " + ", ".join(row) + f"; Freudenthal = Kostant = Weyl: {'yes' if agree else 'no'}")
left, pieces = {}, []
for u in weights((1, 1)):
    for v in weights((1, 1)):
        left[add(u, v)] = left.get(add(u, v), 0) + round(ad(u)) * round(ad(v))
while any(left.values()):
    top = max((u for u in left if left[u]), key=lambda u: (u[0] + u[1], u[0]))
    mt = freudenthal(top)
    for u in weights(top): left[u] -= round(mt(u))
    pieces.append((top, dimf(*top)))
print("8 x 8 = 64 peeled by multiplicities:", " + ".join(f"V{p}={d}" for p, d in pieces))
bad1, bad2 = freudenthal(lam, shift=(0, 0))((3, 0)), freudenthal(lam, kmax=1)((0, 0))
bad3, bad4 = [kostant(lam, u, WORDS[:1]) for u in ws], kostant((-1, 0), (-1, 0))
print(f"mistake 1, rho dropped: (3,0) gets {bad1:.2f}, not 1")
print(f"mistake 2, only k = 1: zero weight gets {bad2:.2f}, not 3")
print(f"mistake 3, Kostant with w = e only: (-2,-2) gets {bad3[ws.index((-2, -2))]}, total {sum(bad3)}, not 27")
print(f"mistake 4, top weight (-1,0), not dominant: Kostant at the top gives {bad4}, not 1")
print(f"mistake 5, counting weights: {len(ws)} points, not {sum(F)} states")
def px(u): return f"({210 + 30 * u[0]:.1f},{200 - 10 * (u[0] + 2 * u[1]) * 3 ** 0.5:.1f})"
for nu in ((2, 2), (1, 1)):
    print(f"figure, orbit of {nu} at 60 px per root:", " ".join(px(u) for u in ws if dominant(u) == nu))
assert [m(u) for u in ws] == K == Cs                 # three roads agree weight by weight
assert sorted(F) == [1] * 12 + [2] * 6 + [3] and sum(F) == dimf(2, 2)
assert spec == [(16, 27), (6, 8), (0, 1)] and agree
assert [d for p, d in pieces] == [27, 10, 10, 8, 8, 1]
assert bad1 != 1 and bad2 != 3 and sum(bad3) != 27 and bad4 == 0
print("ALL CHECKS PASS")

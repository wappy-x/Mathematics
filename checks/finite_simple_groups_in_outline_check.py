# Finite simple groups in outline -- the check behind the card.  Nothing is
# imported.  PSL(2, q) is built as permutations of the q + 1 points of the
# projective line over a field of q elements, written out here.  Its order is
# counted against q(q^2 - 1)/gcd(2, q - 1); Iwasawa's conditions are tested one
# by one; and, as a second road, every class is grown into the subgroup it
# generates, which for a simple group is everything.
FIELDS = {2: (2, 1, [0]), 3: (3, 1, [0]), 4: (2, 2, [1, 1]), 5: (5, 1, [0]),
          7: (7, 1, [0]), 8: (2, 3, [1, 1, 0]), 9: (3, 2, [1, 0]), 11: (11, 1, [0])}
def field(p, k, m):                  # GF(p^k): an element is the base-p digits of a polynomial
    q = p ** k
    def dig(a): return [a // p ** i % p for i in range(k)]
    def num(d): return sum(c * p ** i for i, c in enumerate(d))
    def mul(a, b):
        r = [0] * (2 * k)
        for i, x in enumerate(dig(a)):
            for j, y in enumerate(dig(b)): r[i + j] += x * y
        for t in range(2 * k - 1, k - 1, -1):        # x^k = -(m0 + m1 x + ...)
            for i in range(k): r[t - k + i] -= r[t] * m[i]
        return num([c % p for c in r[:k]])
    add = [[num([(x + y) % p for x, y in zip(dig(a), dig(b))]) for b in range(q)] for a in range(q)]
    return q, add, [[mul(a, b) for b in range(q)] for a in range(q)]
def mul(p, r): return tuple(p[i] for i in r)          # r first, then p
def inv(p):
    out = [0] * len(p)
    for i, x in enumerate(p): out[x] = i
    return tuple(out)
def conj(g, x): return mul(mul(g, x), inv(g))
def gen(gens, n):                                     # the subgroup the gens generate
    got = {tuple(range(n))}; edge = list(got)
    while edge:
        new = []
        for x in edge:
            for g in gens:
                y = mul(g, x)
                if y not in got: got.add(y); new.append(y)
        edge = new
    return got
def yn(c): return "yes" if c else "no"
def psl(qq):                                          # point q stands for infinity
    q, A, M = field(*FIELDS[qq]); INF = q
    inv_ = {a: b for a in range(1, q) for b in range(1, q) if M[a][b] == 1}
    neg = {a: b for a in range(q) for b in range(q) if A[a][b] == 0}
    def act(a, b, c, d, z):                           # z -> (az + b)/(cz + d)
        if z == INF: return INF if c == 0 else M[a][inv_[c]]
        den = A[M[c][z]][d]
        return INF if den == 0 else M[A[M[a][z]][b]][inv_[den]]
    mats = [(a, b, c, d) for a in range(q) for b in range(q) for c in range(q) for d in range(q)
            if A[M[a][d]][neg[M[b][c]]] == 1]
    def perm(m): return tuple(act(*m, z) for z in range(q + 1))
    kernel = sum(perm(m) == tuple(range(q + 1)) for m in mats)
    return q, mats, sorted({perm(m) for m in mats}), kernel, sorted({perm((1, b, 0, 1)) for b in range(q)})
def formula(q): return q * (q * q - 1) // (2 if q % 2 else 1)
union168 = None
for qq in FIELDS:
    q, mats, G, kernel, T = psl(qq); n = q + 1; INF = q
    H = [g for g in G if g[INF] == INF]; Ts = set(T)
    two = len({(g[INF], g[0]) for g in G}) == n * q
    abel = all(mul(a, b) == mul(b, a) for a in T for b in T)
    norm = all(conj(h, t) in Ts for h in H for t in T)
    byconj = len(gen({conj(g, t) for g in G for t in T}, n))
    comm = len(gen({mul(mul(x, y), mul(inv(x), inv(y))) for x in G for y in G}, n))
    seen, classes = set(), []
    for x in G:
        if x not in seen: c = {conj(g, x) for g in G}; seen |= c; classes.append(c)
    classes.sort(key=len)
    grown = [len(gen(c, n)) for c in classes]
    print(f"q={q}: {len(mats)} matrices, {len(G)} permutations of {n} points, formula {formula(q)}, kernel {kernel}")
    print(f"  2-transitive {yn(two)}; stabiliser of inf {len(H)}; translations {len(T)}, abelian {yn(abel)}, "
          f"normal {yn(norm)}; their conjugates generate {byconj}; commutators generate {comm}")
    print(f"  class sizes {[len(c) for c in classes]} generate {grown}")
    assert len(G) == formula(q) == len(mats) // kernel                # count against formula
    assert two and abel and norm and byconj == len(G)                 # Iwasawa's conditions
    assert (comm == len(G)) == (q >= 4) and all(s == len(G) for s in grown[1:]) == (q >= 4)
    if q == 7:
        sizes = [len(c) for c in classes[1:]]
        union168 = sorted({1 + sum(s for i, s in enumerate(sizes) if b >> i & 1) for b in range(32)})
print(f"PSL(2,7): class unions holding do-nothing whose size divides 168: {[u for u in union168 if 168 % u == 0]}")
assert [u for u in union168 if 168 % u == 0] == [1, 168]
print(f"mistakes: no gcd at q=7 gives {7 * 48}; always halving at q=8 gives {8 * 63 // 2}, true {formula(8)}")
names = {}
for n, o in [(5, 60), (6, 360), (7, 2520)]: names.setdefault(o, []).append(f"A{n}")
for q in [4, 5, 7, 8, 9, 11, 13, 16]: names.setdefault(formula(q), []).append(f"PSL(2,{q})")
small = sorted(o for o in names if o < 1000)
for o in small: print(f"{o:>4} {'#' * (o // 20):<33} {' = '.join(names[o])}")
gl32 = 0
for b in range(512):
    m = [[b >> (3 * i + j) & 1 for j in range(3)] for i in range(3)]
    gl32 += (m[0][0] * (m[1][1] * m[2][2] + m[1][2] * m[2][1]) + m[0][1] * (m[1][0] * m[2][2] + m[1][2] * m[2][0])
             + m[0][2] * (m[1][0] * m[2][1] + m[1][1] * m[2][0])) % 2
print(f"invertible 3x3 matrices over GF(2): {gl32}; Suzuki Sz(8) = 64 x 65 x 7 = {64 * 65 * 7}, divisible by 3: {yn(64 * 65 * 7 % 3 == 0)}")
assert gl32 == formula(7)                                             # PSL(3,2) and PSL(2,7): one order
assert small == [60, 168, 360, 504, 660]
def primes(n): return {p for p in range(2, n + 1) if n % p == 0 and all(p % d for d in range(2, p))}
burn = [n for n in range(1, 1001) if len(primes(n)) <= 2]
odd = [n for n in range(1, 1001) if n % 2 and len(primes(n)) > 2]
left = [n for n in range(1, 1001) if n % 2 == 0 and len(primes(n)) > 2]
print(f"orders 1..1000: {len(burn)} have at most two primes (Burnside), {len(odd)} more are odd (Feit-Thompson), {len(left)} left")
print(f"  the first left: {left[:8]}; simple orders among them: {[o for o in small if o in left]}")
assert all(o in left for o in small)                                  # both theorems agree with the groups
SP = ("M11 7920,M12 95040,J1 175560,M22 443520,J2 604800,M23 10200960,HS 44352000,J3 50232960,"
      "M24 244823040,McL 898128000,He 4030387200,Ru 145926144000,Suz 448345497600,O'N 460815505920,"
      "Co3 495766656000,Co2 42305421312000,Fi22 64561751654400,HN 273030912000000,Ly 51765179004000000,"
      "Th 90745943887872000,Fi23 4089470473293004800,Co1 4157776806543360000,J4 86775571046077562880,"
      "Fi24' 1255205709190661721292800,B 4154781481226426191177580544000000,"
      "M 808017424794512875886459904961710757005754368000000000").split(",")
sp = {s.split()[0]: int(s.split()[1]) for s in SP}
for i in range(0, 26, 3): print("  " + " | ".join(f"{s.split()[0]} {int(s.split()[1]):,}" for s in SP[i:i + 3]))
mat = {"M11": 11 * 10 * 9 * 8, "M12": 12 * 11 * 10 * 9 * 8, "M22": 22 * 21 * 20 * 48, "M23": 23 * 22 * 21 * 20 * 48,
       "M24": 24 * 23 * 22 * 21 * 20 * 48}
MF = [(2, 46), (3, 20), (5, 9), (7, 6), (11, 2), (13, 3), (17, 1), (19, 1), (23, 1), (29, 1), (31, 1), (41, 1), (47, 1), (59, 1), (71, 1)]
def modprod(P):                                       # the factorisation, reduced mod P
    r = 1
    for p, e in MF: r = r * pow(p, e, P) % P
    return r
mon = all(sp["M"] % P == modprod(P) for P in (10**9 + 7, 998244353))
print(f"{len(sp)} sporadic groups, rising: {yn(list(sp.values()) == sorted(sp.values()))}; Mathieu orders from transitivity: "
      f"{list(mat.values())} match: {yn(all(sp[k] == v for k, v in mat.items()))}")
print(f"Monster = {' '.join(f'{p}^{e}' if e > 1 else str(p) for p, e in MF)}, matches mod two primes: {yn(mon)}")
PAR = ["J1", "J3", "J4", "O'N", "Ru", "Ly"]                           # the six outside the Monster
print(f"pariahs {' '.join(PAR)}: {len(PAR)}; the other {len(sp) - len(PAR)} sit inside the Monster")
assert len(sp) == 26 and list(sp.values()) == sorted(sp.values())    # transcription check: the typed table
assert all(sp[k] == v for k, v in mat.items()) and mon                # two roads to the orders
print("ALL CHECKS PASS")

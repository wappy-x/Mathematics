# Torsion-free abelian groups and Baer-Specker -- the check behind the card.
# Standard library only; Fraction is a tool for exact rationals.  Roads:
# heights by brute division against the formula; isomorphism by Baer's type
# test against a brute search for a multiplier; rank by elimination against
# minors; then the product of Z/p and the sequences behind Baer-Specker.
from fractions import Fraction as F
from itertools import accumulate, combinations, product
INF, TOP = 10 ** 6, 40                      # INF: divisible by every power
PRIMES = [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47]

def v(p, n):                                # exponent of p in a nonzero integer
    k = 0
    while n % p == 0:
        n, k = n // p, k + 1
    return k

# A subgroup of Q holding 1, given by the height of 1 at each prime as
# (value at every other prime, exceptions).  Members: m/n in lowest terms
# with v_p(n) <= cap(p) at every prime p.
G = {"Z": (0, {}), "(1/2)Z": (0, {2: 1}), "Z[1/2]": (0, {2: INF}),
     "Z[1/3]": (0, {3: INF}), "Z[1/6]": (0, {2: INF, 3: INF}), "S": (1, {})}
NAMES = list(G)
def cap(g, p): return G[g][1].get(p, G[g][0])
def show(h): return "inf" if h >= TOP else str(h)

def member(g, x):                           # read the denominator prime by prime
    n, p = x.denominator, 2
    while n > 1:
        if n % p == 0:
            if v(p, n) > cap(g, p): return False
            while n % p == 0: n //= p
        p += 1
    return True

def height_brute(g, x, p):                  # road one: divide by p until it fails
    k = 0
    while k < TOP and member(g, x / p ** (k + 1)): k += 1
    return k
def height_formula(g, x, p):                # road two: cap(p) + v_p(x)
    c = cap(g, p)
    return INF if c == INF else c + v(p, x.numerator) - v(p, x.denominator)

def same_type(a, b):                        # Baer: finitely many finite changes
    if G[a][0] != G[b][0]: return False     # then they differ at infinitely many primes
    return all((cap(a, p) == INF) == (cap(b, p) == INF) for p in set(G[a][1]) | set(G[b][1]))

def gens(g, P):                             # 1 and 1/p^k, k up to min(cap, 4)
    return [F(1)] + [F(1, p ** k) for p in P for k in range(1, min(cap(g, p), 4) + 1)]
def search(a, b, P):                        # smallest r with r*a = b on the sample
    best = None
    for es in product(range(-2, 3), repeat=len(P)):
        r = F(1)
        for p, e in zip(P, es): r *= F(p) ** e
        if all(member(b, r * x) for x in gens(a, P)) and all(member(a, x / r) for x in gens(b, P)):
            if best is None or (r.numerator + r.denominator, r.numerator) < (best.numerator + best.denominator, best.numerator):
                best = r
    return best

print("height of 1 at primes 2 3 5 7 11 13 (inf: divisible by every power)")
for g in NAMES: print(f"  {g:7} " + " ".join(f"{show(min(cap(g, p), TOP)):>3}" for p in PRIMES[:6]))
samples = [("Z", F(12)), ("(1/2)Z", F(5, 2)), ("Z[1/2]", F(3, 4)), ("Z[1/3]", F(2, 9)), ("S", F(10, 7))]
agree = True
for g, x in samples:
    hb = [height_brute(g, x, p) for p in PRIMES[:4]]
    hf = [height_formula(g, x, p) for p in PRIMES[:4]]
    agree &= all(b == f or (f == INF and b == TOP) for b, f in zip(hb, hf))
    print(f"heights of {x} in {g} at 2 3 5 7: {' '.join(show(h) for h in hb)}")
print(f"brute division agrees with cap + v_p(x) on every sample: {'yes' if agree else 'no'}")
print("pairs: Baer's type test | brute multiplier search on primes 2, 3, 5, 7")
clash = []
for a, b in combinations(NAMES, 2):
    t, r = same_type(a, b), search(a, b, PRIMES[:4])
    if t != (r is not None): clash.append((a, b))
    print(f"  {a} ~ {b}: type {'same' if t else 'different'} | multiplier {r if r is not None else 'none'}")
print(f"pairs where the two roads disagree: {clash}")
prim = [1, *accumulate(PRIMES, lambda a, b: a * b)]          # products of the first m primes
fake = [search("Z", "S", PRIMES[:6]), F(1, prim[15])]        # a search to 13; the candidate to 47, tested
ok47 = all(member("S", fake[1] * x) for x in gens("Z", PRIMES)) and all(member("Z", x / fake[1]) for x in gens("S", PRIMES))
print(f"multiplier faking S ~ Z: search on primes up to 13 finds {fake[0]}; {fake[1]} passes on primes up to 47: {'yes' if ok47 else 'no'}")

def rank_elim(rows):                        # Gaussian elimination over Q
    m, r = [list(map(F, row)) for row in rows], 0
    for c in range(len(m[0])):
        piv = next((i for i in range(r, len(m)) if m[i][c] != 0), None)
        if piv is None: continue
        m[r], m[piv] = m[piv], m[r]
        for i in range(len(m)):
            if i != r and m[i][c] != 0:
                f = m[i][c] / m[r][c]
                m[i] = [a - f * b for a, b in zip(m[i], m[r])]
        r += 1
    return r
def det(m):                                 # Laplace expansion along the first row
    if len(m) == 1: return m[0][0]
    return sum((-1) ** j * m[0][j] * det([row[:j] + row[j + 1:] for row in m[1:]]) for j in range(len(m)))
def rank_minors(rows):                      # largest square block with nonzero determinant
    rows = [list(map(F, row)) for row in rows]
    for k in range(min(len(rows), len(rows[0])), 0, -1):
        for ri in combinations(range(len(rows)), k):
            for ci in combinations(range(len(rows[0])), k):
                if det([[rows[i][j] for j in ci] for i in ri]) != 0: return k
    return 0
EX = [("1, 1/2, 1/4, 1/8 in Z[1/2]", [[1], [F(1, 2)], [F(1, 4)], [F(1, 8)]]),
      ("1, sqrt2, 3+2sqrt2 in Z[sqrt2]", [[1, 0], [0, 1], [3, 2]]),
      ("(1,2,3), (4,5,6), (7,8,9) in Z^3", [[1, 2, 3], [4, 5, 6], [7, 8, 9]])]
ranks = [(rank_elim(m), rank_minors(m)) for _, m in EX]
for (name, _), (re_, rm) in zip(EX, ranks): print(f"rank of {name}: elimination {re_}, minors {rm}")

Q = PRIMES[:10]                             # first ten coordinates of the product of Z/p
y = [0 if 6 % p == 0 else next(t for t in range(p) if 6 * t % p == 1) for p in Q]
gap = [p for p, t in zip(Q, y) if (6 * t - 1) % p != 0]
print(f"y with 6y = (1,1,1,...) off a finite set, primes 2..29: {y}")
print(f"6y - (1,1,1,...) is nonzero only at primes {gap}")
print(f"order of (1,...,1) on the first m primes, m = 1..10: {prim[1:11]}")
print(f"q times every element of Z/q is 0, q up to 29: {'yes' if all(q * t % q == 0 for q in Q for t in range(q)) else 'no'}")

fac = [1]
for n in range(1, 13): fac.append(fac[-1] * n)
x = fac[1:]                                 # the sequence n!, n = 1..12
cut = next(n for n in range(12) if all(t % 2 == 0 for t in x[n:]))
s = x[:cut] + [0] * (12 - cut)
half = [(a - b) // 2 for a, b in zip(x, s)]
print(f"x = n!: {x}")
print(f"2-exponents of x: {[v(2, t) for t in x]}; finite part s = {s[:cut]}")
print(f"(x - s)/2 = {half}; its 2-exponents {[v(2, t) if t else 'inf' for t in half]}")
pats = {tuple(e << n for e, n in zip(bits, range(1, 11))) for bits in product((0, 1), repeat=10)}
inB2 = sum(all(t % 2 == 0 and (t == 0 or v(2, t // 2) >= n - 1) for t, n in zip(seq, range(1, 11))) for seq in pats)
print(f"sequences e_n 2^n, n = 1..10: {len(pats)} distinct, {inB2} of them in 2H")
odd = [n + 1 for n, (a, b) in enumerate(zip([1] * 24, [1] * 12 + [0] * 12)) if (a - b) % 2]
print(f"mistake, all of Z^N: (1,1,1,...) minus its first 12 places is odd at places {odd[0]}..{odd[-1]}")

assert agree                                                   # heights, two roads
assert clash == [("Z", "S"), ("(1/2)Z", "S")]                  # only the truncation fooled
assert same_type("Z", "(1/2)Z") and search("Z", "(1/2)Z", PRIMES[:4]) == F(1, 2)
assert fake[0] == F(1, prim[6]) and ok47                       # the search and the candidate agree
assert ranks == [(1, 1), (2, 2), (2, 2)]                       # elimination = minors
assert gap == [2, 3] and all(6 * t % p == 1 for p, t in zip(Q, y) if p > 3)
assert all((a - b) % 2 == 0 for a, b in zip(x, s)) and [v(2, t) for t in half[1:]] == sorted(v(2, t) for t in half[1:])
assert inB2 == len(pats) == 1024
print("ALL CHECKS PASS")

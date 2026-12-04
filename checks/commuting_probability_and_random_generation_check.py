# Commuting probability and random generation -- the check behind the card.  Standard
# library only; a permutation is a tuple p, sending point i to p[i].  Part 1 counts commuting
# pairs and tests Gustafson's 5/8; part 2 counts pairs generating S_n or A_n.
from fractions import Fraction as F
from itertools import permutations
from math import factorial, comb

def mul(p, q):                       # do q first, then p
    return tuple(p[i] for i in q)
def closure(gens, cap=10 ** 9):      # every product of the generators, stopping past cap
    e = tuple(range(len(gens[0])))
    seen, todo = {e}, [e]
    while todo and len(seen) <= cap:
        x = todo.pop()
        for y in [mul(g, x) for g in gens]:
            if y not in seen: seen.add(y); todo.append(y)
    return list(seen)
def cycle_lengths(p):
    seen, out = set(), []
    for s in range(len(p)):
        k, x = 0, s
        while x not in seen:
            seen.add(x); x = p[x]; k += 1
        if k: out.append(k)
    return out
def even(p): return (len(p) - len(cycle_lengths(p))) % 2 == 0
def inv(p): return tuple(sorted(range(len(p)), key=lambda i: p[i]))
def S(n): return sorted(permutations(range(n)))
def classes(G):                      # conjugacy class sizes, by conjugating
    left, out = set(G), []
    while left:
        x = left.pop()
        c = {mul(mul(g, x), inv(g)) for g in G}
        left -= c; out.append(len(c))
    return sorted(out)
def orbit0(gens):                    # how many points point 0 can reach
    seen, grow = set(), {0}
    while grow - seen: seen |= grow; grow = {g[x] for g in gens for x in seen}
    return len(seen)
def dec(num, den):                   # num/den to 4 places, by long division
    q, r = 0, num
    for _ in range(4): q, r = 10 * q + 10 * r // den, 10 * r % den
    q += 2 * r >= den
    return f"{q // 10000}.{q % 10000:04d}"

groups = [("Z/8", closure([(1, 2, 3, 4, 5, 6, 7, 0)])),
          ("D4", closure([(1, 2, 3, 0), (0, 3, 2, 1)])),
          ("Q8", closure([(1, 2, 3, 0, 5, 6, 7, 4), (4, 7, 6, 5, 2, 1, 0, 3)])),
          ("Pauli", closure([(4, 5, 6, 7, 0, 1, 2, 3), (0, 1, 2, 3, 6, 7, 4, 5), (1, 2, 3, 0, 5, 6, 7, 4)])),
          ("S3", S(3)), ("D5", closure([(1, 2, 3, 4, 0), (0, 4, 3, 2, 1)])),
          ("A4", [p for p in S(4) if even(p)]), ("S4", S(4)),
          ("A5", [p for p in S(5) if even(p)]), ("S5", S(5))]
print("group  order  classes  commuting pairs  share  centre  Gustafson (1 + |Z|/|G|)/2")
share = {}
for name, G in groups:
    n, cl = len(G), classes(G)
    brute = sum(mul(a, b) == mul(b, a) for a in G for b in G)        # road 1: every pair
    cents = [sum(mul(a, b) == mul(b, a) for b in G) for a in G]      # road 2: each |C(x)|
    z, share[name] = cl.count(1), F(brute, n * n)
    bound = "abelian" if z == n else str((1 + F(z, n)) / 2)
    print(f"{name:5}  {n:5}  {len(cl):7}  {brute:6} of {n * n:6}  {str(share[name]):5}  {z:6}  {bound}")
    assert brute == sum(cents) == len(cl) * n                         # road 3: classes x order
    assert z == n or (4 * z <= n and max(c for c in cents if c < n) * 2 <= n
                      and share[name] <= (1 + F(z, n)) / 2 <= F(5, 8))
assert share["D4"] == share["Q8"] == share["Pauli"] == F(5, 8) and share["Z/8"] == 1
D4 = groups[1][1]
print("D4 class sizes", classes(D4), "| centraliser sizes",
      sorted(sum(mul(a, b) == mul(b, a) for b in D4) for a in D4))
print(f"mistake 1, D4 unordered pairs of different moves: {(40 - 8) // 2} of {comb(8, 2)} = {F(16, 28)}")
print(f"mistake 2, D4 centre share read as the answer: 2/8 = {F(2, 8)}")
print(f"mistake 3, Z/8 is abelian: share {share['Z/8']}, above 5/8")

def gen_counts(n):                   # exact: pairs giving S_n, A_n, a transitive group
    G, reps = S(n), {}               # the members of each cycle type (each class)
    for i, p in enumerate(G):
        reps.setdefault(tuple(sorted(cycle_lengths(p))), []).append(i)
    s = a = t = 0
    for cls in reps.values():        # one representative, weighted by class size
        i = cls[0]
        for q in G:
            m = len(closure([G[i], q]))
            s += len(cls) * (m == factorial(n))
            a += len(cls) * (m == factorial(n) // 2 and even(G[i]) and even(q))
            t += len(cls) * (orbit0([G[i], q]) == n)
    return s, a, t
T = [0, 1]                           # transitive pairs, split by the orbit of point 0
for n in range(2, 21):
    T.append(factorial(n) ** 2 - sum(comb(n - 1, k - 1) * T[k] * factorial(n - k) ** 2
                                     for k in range(1, n)))
print("n   pairs       give S_n  give A_n  giant share  transitive share  1 - 1/n")
for n in range(3, 7):
    s, a, t = gen_counts(n); N = factorial(n) ** 2
    print(f"{n:<2}  {N:<10}  {s:8}  {a:8}  {dec(s + a, N):>11}  {dec(t, N):>16}  {dec(n - 1, n)}")
    assert t == T[n] and s + a <= t and (n != 5 or (s, a) == (6840, 2280))
G4 = S(4)
full = sum(len(closure([p, q])) in (24, 12 if even(p) and even(q) else 24) for p in G4 for q in G4)
print(f"S4, full closure of all 576 pairs: {full} give S4 or A4")
assert full == 216 + 96 == sum(gen_counts(4)[:2])             # all pairs = class-weighted count
fix = lambda n: sum((-1) ** (k + 1) * comb(n, k) * factorial(n - k) ** 2 for k in range(1, n + 1))
fix_b, N20 = sum(any(p[i] == i == q[i] for i in range(4)) for p in G4 for q in G4), factorial(20) ** 2
print(f"pairs sharing a fixed point: S4 {fix(4)} by inclusion-exclusion, {fix_b} by testing; S20 share "
      f"{dec(fix(20), N20)}, against an intransitive share of {dec(N20 - T[20], N20)}")
assert fix(4) == fix_b and fix(20) < N20 - T[20]

state = 20261130
def rnd(m):                          # SplitMix64, reduced to 0 .. m-1
    global state
    state = (state + 0x9E3779B97F4A7C15) % 2 ** 64
    z = (state ^ (state >> 30)) * 0xBF58476D1CE4E5B9 % 2 ** 64
    z = (z ^ (z >> 27)) * 0x94D049BB133111EB % 2 ** 64
    return (z ^ (z >> 31)) % m
def rperm(n):                        # a uniform shuffle (Fisher-Yates)
    p = list(range(n))
    for i in range(n - 1, 0, -1):
        j = rnd(i + 1); p[i], p[j] = p[j], p[i]
    return tuple(p)
def giant(a, b, n):                  # transitive + a p-cycle, n/2 < p <= n - 3: Jordan
    if orbit0([a, b]) < n: return False
    primes = {p for p in range(n // 2 + 1, n - 2) if all(p % d for d in range(2, p))}
    slots = [a, b, a, b, a]          # product replacement: random words in a and b
    for step in range(80):
        i, j = rnd(5), rnd(4)
        j += j >= i
        slots[i] = mul(slots[i], slots[j])
        if step >= 20 and primes & set(cycle_lengths(slots[i])): return True
    return False
print("n   trials  transitive  giant  giant share  exact transitive share  1 - 1/n")
for n in (8, 12, 16, 20):
    tr = gi = big = 0
    for _ in range(2000):
        a, b = rperm(n), rperm(n)
        tr += orbit0([a, b]) == n
        gi += giant(a, b, n)               # road 2 at n = 8: index below 8 forces A8 or S8
        big += n == 8 and orbit0([a, b]) == n and len(closure([a, b], 5040)) > 5040
    N = factorial(n) ** 2
    print(f"{n:<2}  2000    {tr:10}  {gi:5}  {dec(gi, 2000):>11}  {dec(T[n], N):>22}  {dec(n - 1, n)}")
    assert (tr * N - 2000 * T[n]) ** 2 < 16 * 2000 * T[n] * (N - T[n])   # within 4 SE
    assert gi <= tr and T[n] * n < N * (n - 1) and (n > 8 or gi == big)   # giant <= transitive
    if n == 8: print(f"n = 8 by closure: {big} pairs give more than 5040 members, so A8 or S8")
print("ALL CHECKS PASS")

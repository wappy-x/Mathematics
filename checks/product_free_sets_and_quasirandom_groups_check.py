# Product-free sets and quasirandom groups -- the check behind the card.  Standard
# library only.  Sum-free sets in Z mod n and among ten Fibonacci numbers are found
# by formula, by Erdos's dilation and by exhaustive search.  PSL(2, p) is built
# as 2 by 2 matrices mod p up to sign, and the operator bound behind Gowers's
# theorem is tested by power iteration.
import itertools, math

def yn(claim):
    return "yes" if claim else "no"

def sum_free(s, n=0):                    # no a + b = c inside s (a = b allowed)
    return all(((a + b) % n if n else a + b) not in s for a in s for b in s)

def best(universe, n=0):                 # exhaustive search over every subset
    u, top = list(universe), []
    for mask in range(1 << len(u)):
        s = [u[i] for i in range(len(u)) if mask >> i & 1]
        if len(s) > len(top) and sum_free(set(s), n):
            top = s
    return top

def middle(n):                           # residues x with n/3 <= x < 2n/3
    return [x for x in range(n) if n <= 3 * x < 2 * n]

def norm(m, p):                          # a matrix and its negative are one element
    return min(m, tuple(-v % p for v in m))

def mul(x, y, p):
    a, b, c, d = x; e, f, g, h = y
    return norm(((a*e + b*g) % p, (a*f + b*h) % p, (c*e + d*g) % p, (c*f + d*h) % p), p)

def psl(p):                              # every determinant-1 matrix mod p, up to sign
    return sorted({norm((a, b, c, d), p) for a in range(p) for b in range(p)
                   for c in range(p) for d in range(p) if (a*d - b*c) % p == 1})

def inv(x, p):
    a, b, c, d = x
    return norm((d, -b % p, -c % p, a), p)

def top_ratio(n, diff, ind):             # top eigenvalue of K K^T over its trace
    f = [n * ind[i] - sum(ind) for i in range(n)]          # f = n 1_A - |A|, mean 0
    k = [[f[diff[x][z]] for z in range(n)] for x in range(n)]
    v = [1.0 + (i * 37 % 101) for i in range(n)]
    for _ in range(200):                 # power iteration on v -> K (K^T v)
        w = [sum(k[x][z] * v[x] for x in range(n)) for z in range(n)]
        u = [sum(k[x][z] * w[z] for z in range(n)) for x in range(n)]
        lam = sum(a * a for a in w) / sum(a * a for a in v)
        s = math.sqrt(sum(a * a for a in u)); v = [a / s for a in u]
    return lam / (n * sum(a * a for a in f)), sum(e * e for row in k for e in row)   # trace of K^T K, entry by entry

z9 = middle(9)
print(f"Z mod 9 middle third {z9}: sums " + ", ".join(f"{a}+{b}={(a + b) % 9}"
      for a in z9 for b in z9 if a <= b) + f"; sum-free {yn(sum_free(set(z9), 9))}; 3/9 = {100 * len(z9) / 9:.1f}%")
rows = [(n, len(middle(n)), len(best(range(n), n))) for n in range(4, 13)]
print("n, middle third, exhaustive best: " + "; ".join(f"{n}: {a}, {b}" for n, a, b in rows))
B, p, k = [1, 2, 3, 5, 8, 13, 21, 34, 55, 89], 101, 33    # Erdos: p = 3k + 2 > max b
block = set(range(k + 1, 2 * k + 2))
counts = [sum(x * b % p in block for b in B) for x in range(1, p)]
xb = counts.index(max(counts)) + 1
A = [b for b in B if xb * b % p in block]
print(f"Erdos on {B} with p = {p}, block {k + 1}..{2 * k + 1}: counts for x = 1..100 total {sum(counts)}")
print(f"average {sum(counts)}/{p - 1} = {sum(counts) / (p - 1)} > 10/3; best count {max(counts)}, "
      f"first at x = {xb}, keeps {A}, sum-free {yn(sum_free(set(A)))}")
print(f"exhaustive best subset of the ten: {best(B)}, size {len(best(B))}")
perms = list(itertools.permutations(range(4)))         # S4, house example: odd half
odd = [q for q in perms if sum(q[b] > q[a] for a in range(4) for b in range(a)) % 2]
pf4 = all(tuple(x[i] for i in y) not in odd for x in odd for y in odd)
print(f"S4: {len(odd)} odd permutations of {len(perms)}, product-free {yn(pf4)}")
c97 = [sum(x * b % 97 in set(middle(97)) for b in B) for x in range(1, 97)]
for p in (5, 7):
    G = psl(p); n = len(G); idx = {g: i for i, g in enumerate(G)}
    classes = len({frozenset(mul(mul(g, x, p), inv(g, p), p) for g in G) for x in G})
    lo = max(2, (p - 1) // 2)
    sols = [list(c) for c in itertools.combinations_with_replacement(
        range(lo, math.isqrt(n - 1) + 1), classes - 1) if sum(d * d for d in c) == n - 1]
    borel = [g for g in G if g[2] == 0]
    coset = [mul((0, p - 1, 1, 0), b, p) for b in borel]
    cs = set(coset)
    pf = all(mul(x, y, p) not in cs for x in coset for y in coset)
    diff = [[idx[mul(G[x], inv(G[z], p), p)] for z in range(n)] for x in range(n)]
    ratio, tr = top_ratio(n, diff, [int(g in cs) for g in G])
    print(f"PSL(2,{p}): order {n} = p(p^2-1)/2 = {p * (p * p - 1) // 2}; {classes} classes; "
          f"degree lists {sols}")
    print(f"  coset of the upper-triangular subgroup: {len(coset)} = {n}/{p + 1}, "
          f"product-free {yn(pf)}; top/trace {ratio:.4f}, 1/m {1 / min(sols[0]):.4f}")
    assert n == p * (p * p - 1) // 2 and pf and len(coset) * (p + 1) == n
    assert tr == n * n * len(cs) * (n - len(cs))         # Step 4's trace n|A|(1 - alpha), f scaled by n
    assert ratio <= 1 / min(min(s) for s in sols) + 1e-9
    if p == 5:
        assert sols == [[3, 3, 4, 5]]                    # A5: m = 3
zdiff = [[(x - z) % 9 for z in range(9)] for x in range(9)]
zr, _ = top_ratio(9, zdiff, [int(x in z9) for x in range(9)])
four = 81 * (1 + 2 * math.cos(2 * math.pi / 9)) ** 2 / (9 * (3 * 36 + 6 * 9))
print(f"Z mod 9 middle third: top/trace {zr:.4f} by iteration, {four:.4f} by Fourier; m = 1")
p = 101
uni = all(mul(mul((a, 0, 0, pow(a, -1, p)), (1, 1, 0, 1), p), (pow(a, -1, p), 0, 0, a), p)
          == norm((1, a * a % p, 0, 1), p) for a in range(1, p))
sq = len({a * a % p for a in range(1, p)})
print(f"PSL(2,101): t u t^-1 = u^(a^2) for all a: {yn(uni)}; distinct a^2 mod 101: {sq}")
print("p, order, m >= (p-1)/2, cap n/m^(1/3), share; exact m (quoted) and cap; coset n/(p+1)")
for p in (5, 7, 101, 1009, 10007):
    n, m = p * (p * p - 1) // 2, (p - 1) // 2
    me = m + 1 if p % 4 == 1 else m
    print(f"{p}: {n:,}, {m}, {n / m ** (1 / 3):,.1f}, {100 / m ** (1 / 3):.1f}%; "
          f"{me}, {n / me ** (1 / 3):,.1f}; {n // (p + 1):,} ({100 / (p + 1):.2f}%)")
print(f"mistake 1, closed middle third [3, 4, 5, 6] in Z mod 9: sum-free {yn(sum_free({3, 4, 5, 6}, 9))}")
print(f"mistake 2, middle third of Z mod 10: {len(middle(10))}; odd residues {[1, 3, 5, 7, 9]} "
      f"sum-free {yn(sum_free({1, 3, 5, 7, 9}, 10))}")
print(f"mistake 3, Gowers on Z mod 9 with m = 1: cap 9 / 1 = {9 / 1 ** (1 / 3):.1f}, the whole group")
print(f"mistake 4, prime 97 = 3*32 + 1: average {sum(c97)}/96 = {sum(c97) / 96:.4f}, exactly a third")
assert len(best(range(9), 9)) == 3 and sum_free(set(z9), 9) and not sum_free({3, 4, 5, 6}, 9)
assert sum(counts) == len(B) * (k + 1) and sum_free(block, 101) and sum_free(set(A)) and 3 * len(A) > len(B)
assert len(best(B)) == 7 and rows[6] == (10, 3, 5)     # exhaustive search beats both
assert abs(zr - four) < 1e-9 and uni and sq == 50      # iteration meets Fourier exactly
assert pf4 and 2 * len(odd) == len(perms) == 24
print("ALL CHECKS PASS")

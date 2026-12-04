# Pontryagin duality as a dictionary -- the check behind the card.  Standard
# library only: math gives sin, cos, pi and sqrt.  Part 1 matches the subgroups
# of G = Z/4 x Z/2 with their annihilators.  Part 2 reads torsion off the 2-adic
# integers Z_2, kept to 12 binary digits.  Part 3 builds points of the solenoid,
# the dual of Z[1/2], as sequences z_n = e^(2 pi i a_n / 2^n).  Part 4: what breaks.
import math

def f(x, d=6): return f"{x:.{d}f}"
def cis(turns): return complex(math.cos(2 * math.pi * turns), math.sin(2 * math.pi * turns))
def gap(n, m): return 2 * abs(math.sin(math.pi * (n % 2**m) / 2**m))  # |e^(2 pi i n/2^m) - 1|

print("part 1: annihilators in G = Z/4 x Z/2")
G = [(x, y) for x in range(4) for y in range(2)]
def one(c, g): return (c[0] * g[0] + 2 * c[1] * g[1]) % 4 == 0  # chi_(a,b)(x,y) = i^(ax) (-1)^(by) is 1
def perp(S): return frozenset(c for c in G if all(one(c, g) for g in S))
def add(g, h): return ((g[0] + h[0]) % 4, (g[1] + h[1]) % 2)
subs = []                                     # road one: every subset closed under adding
for mask in range(256):
    S = frozenset(G[i] for i in range(8) if mask >> i & 1)
    if (0, 0) in S and all(add(g, h) in S for g in S for h in S):
        subs.append(S)
gen = set()                                   # road two: every subgroup spanned by two members
for g in G:
    for h in G:
        gen.add(frozenset(((j * g[0] + k * h[0]) % 4, (j * g[1] + k * h[1]) % 2) for j in range(4) for k in range(4)))
images = {perp(S) for S in subs}
pairs = sum(1 for S in subs for T in subs if (S <= T) == (perp(T) <= perp(S)))
print(f"subgroups of G: {len(subs)} by closure, {len(gen)} by generators; annihilators that are subgroups of the dual: {len(images & set(subs))} of {len(images)}")
assert len(subs) == len(gen) == 8 and images == set(subs)
assert all(perp(perp(S)) == S and len(S) * len(perp(S)) == 8 for S in subs) and pairs == 64
print(f"(H-perp)-perp = H and |H| x |H-perp| = 8 for {len(subs)} of {len(subs)}; inclusion reversed for {pairs} of 64 pairs")
H = frozenset([(0, 0), (2, 0)])
print(f"H = {sorted(H)}: H-perp = {sorted(perp(H))}, {len(perp(H))} characters, one for each of the {8 // len(H)} cosets of H")

print("part 2: Z_2 at 12 binary digits, compact and totally disconnected")
M, hist, agree = 4096, {}, 0
for k in range(7):
    for a in range(1, 2**k, 2) if k else [0]:  # the character a/2^k: x -> e^(2 pi i a x / 2^k)
        order = next(m for m in range(1, 200) if m * a % 2**k == 0)
        kernel = sum(1 for x in range(M) if a * x % 2**k == 0)
        agree += order == M // kernel
        hist[order] = hist.get(order, 0) + 1
print(f"64 characters a/2^k, k <= 6: order = index of its kernel for {agree} of 64; orders {list(hist)} occur {list(hist.values())} times")
assert agree == 64 and list(hist.values()) == [1, 1, 2, 4, 8, 16, 32]

print("part 3: the solenoid, the dual of Z[1/2]")
a = [(-pow(3, -1, 2**n)) % 2**n for n in range(61)]          # road one: -1/3 mod 2^n
assert all(a[n] == (4**((n + 1) // 2) - 1) // 3 for n in range(61))  # road two: 1 + 4 + 16 + ...
print(f"a_n = -1/3 mod 2^n, n = 0..12: {a[:13]}; matches 1 + 4 + 16 + ... up to n = 60")
print("turns a_n/2^n: " + ", ".join(f"{a[n]}/{2**n}" for n in range(7)))
P = {"t=1": [cis(1 / 2**n) for n in range(41)], "-1/3": [cis(a[n] / 2**n) for n in range(41)]}
for name, z in P.items():
    sq = max(abs(z[n + 1]**2 - z[n]) for n in range(40))
    print(f"point {name}: worst |z_(n+1)^2 - z_n| over n < 40 = {f(sq, 12)}")
    assert sq < 1e-12
def chi(z, k, n): return z[n]**k if k >= 0 else (z[n].conjugate())**(-k)
z, worst = P["-1/3"], 0.0                     # chi(k/2^n) = z_n^k, on every pair of dyadics in the window
D = [(k, n) for k in range(-8, 9) for n in range(4)]
for (k1, n1) in D:
    for (k2, n2) in D:
        m = max(n1, n2)
        lhs = chi(z, k1 * 2**(m - n1) + k2 * 2**(m - n2), m)
        worst = max(worst, abs(lhs - chi(z, k1, n1) * chi(z, k2, n2)))
c3, c4 = chi(z, 3, 3), chi(z, 6, 4)
print(f"chi(3/8) = z_3^3 = {f(c3.real)} - {f(-c3.imag)}i; as 6/16, z_4^6 = {f(c4.real)} - {f(-c4.imag)}i; chi(x+y) vs chi(x)chi(y), {len(D)**2} pairs: {f(worst, 12)}")
assert worst < 1e-12 and abs(c3 - c4) < 1e-12 and abs(c3 - complex(math.sqrt(0.5), -math.sqrt(0.5))) < 1e-12
for name, g in (("t=1", lambda n: gap(1, n)), ("-1/3", lambda n: gap(a[n], n))):
    print(f"|z_n - 1|, n = 0..10, point {name}: " + ", ".join(f(g(n), 3) for n in range(11)))
print(f"point -1/3: |z_40 - 1| = {f(gap(a[40], 40))}, |z_41 - 1| = {f(gap(a[41], 41))}; sqrt 3 = {f(math.sqrt(3))}")
assert abs(gap(a[40], 40) - math.sqrt(3)) < 1e-9
best = max(range(-M, M + 1), key=lambda t: next(n for n in range(61) if (t - a[n]) % 2**n))
first = next(n for n in range(61) if (best - a[n]) % 2**n)
print(f"integers |t| <= {M}: best is t = {best}, equal on z_0..z_{first - 1}, differs at z_{first}")
assert best == a[13] - 2**13 and first == 14  # -1/3 mod 2^13, shifted below 0
def dist(t, ref): return sum(gap(t - ref[n], n) / 2**n for n in range(61))
for N in (4, 8, 16, 24):
    d = dist(a[N], a)
    print(f"path point t = a_{N} = {a[N]}: distance to point -1/3 = {f(d, 9)}, bound 2^(1-{N}) = {f(2.0**(1 - N), 9)}")
    assert 0 < d <= 2.0**(1 - N)
lift = 0.0                                    # rebuild a path from z_0 alone: the square roots are forced
prev = [1 + 0j] * 9
for s in range(1, 1001):
    cur = [cis(s / 1000)]
    for n in range(1, 9):
        h = math.atan2(cur[n - 1].imag, cur[n - 1].real) / 2
        r = complex(math.cos(h), math.sin(h))  # one square root of z_(n-1); the other is -r
        cur.append(r if abs(r - prev[n]) < abs(-r - prev[n]) else -r)
        lift = max(lift, abs(cur[n] - cis(s / 1000 / 2**n)))
    prev = cur
print(f"path from z_0 = e^(2 pi i s) alone, 1000 steps, n <= 8: worst gap to e^(2 pi i s/2^n) = {f(lift, 12)}")
assert lift < 1e-9
for n in (2, 4, 8, 16):
    d = sum(gap(2**n, m) / 2**m for m in range(61))
    print(f"K_{n} = annihilator of 2^-{n} Z: holds t = 2^{n} at distance {f(d, 9)} from 1, all within {f(2.0**(1 - n), 9)}")
    assert 0 < d < 2.0**(1 - n)

print("part 4: what breaks")
near = min(range(1, 100001), key=lambda n: abs(math.sin(n / 2)))  # |e^(in) - 1| = 2|sin(n/2)|
print(f"Z, discrete but not compact: e^(in) for n <= 100000 comes nearest 1 at n = {near}, gap {f(2 * abs(math.sin(near / 2)), 9)}")
assert near == 710 and 2 * abs(math.sin(near / 2)) > 1e-6
xi = min(range(1, 1001), key=lambda x: abs(x * math.sqrt(2) - round(x * math.sqrt(2))))
print(f"Z + sqrt2 Z: integer xi <= 1000 nearest to killing sqrt2 is {xi}, misses by {f(abs(xi * math.sqrt(2) - round(xi * math.sqrt(2))))}")
assert xi == 985
print(f"solenoid read by z_0 only: point -1/3 has z_0 = 1 but |z_3 - 1| = {f(gap(a[3], 3))}")
print("ALL CHECKS PASS")

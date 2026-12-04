# Divisible abelian groups -- the check behind the card.  Standard library only;
# Fraction is a tool for exact rationals.  A member of Q/Z is a fraction in
# [0, 1), added mod 1.  Roads: Bezout's formula for the p-parts against a search
# over all triples; a division formula against a search for n-th parts; members of
# order p against p^r - 1; and the Zorn proof's one step, done on Q/Z + Z.
from fractions import Fraction as Fr
from math import cos, sin, pi

N = 360                                     # the window: a/360 for a = 0..359

def yn(claim):
    return "yes" if claim else "no"

def inverse(a, m):                          # a^-1 mod m, extended Euclid written out
    r0, r1, s0, s1 = a % m, m, 1, 0
    while r1:
        q = r0 // r1
        r0, r1, s0, s1 = r1, r0 - q * r1, s1, s0 - q * s1
    return s0 % m

def prime_powers(n):                        # n as a list of (p, p^k), trial division
    out, p = [], 2
    while n > 1:
        if n % p == 0:
            q = 1
            while n % p == 0:
                n, q = n // p, q * p
            out.append((p, q))
        p += 1
    return out

def p_parts(x):                             # road one: x_p = (m u) x, m = n / p^k, m u = 1 mod p^k
    n = x.denominator
    d = {p: (n // q) * inverse(n // q, q) * x % 1 for p, q in prime_powers(n)}
    return tuple(d.get(p, Fr(0)) for p in (2, 3, 5))

def z(x):                                   # the root of unity e^(2 pi i x)
    return complex(cos(2 * pi * x), sin(2 * pi * x))

window = [Fr(a, N) for a in range(N)]
by_sum = {}                                 # road two: every triple of 2-, 3- and 5-parts
for y2 in (Fr(a, 8) for a in range(8)):
    for y3 in (Fr(a, 9) for a in range(9)):
        for y5 in (Fr(a, 5) for a in range(5)):
            by_sum.setdefault((y2 + y3 + y5) % 1, []).append((y2, y3, y5))
once = sorted(by_sum) == window and all(len(v) == 1 for v in by_sum.values())
same = all(by_sum.get(x, [None])[0] == p_parts(x) for x in window)
print(f"window a/{N}: 8 x 9 x 5 = {len(by_sum)} triples of 2-, 3-, 5-parts hit each member once: {yn(once)}")
print(f"Bezout's formula gives the same three parts for all {N}: {yn(same)}")
for x in (Fr(1, 6), Fr(7, 12)):
    n = x.denominator
    steps = "; ".join(f"{p}-part: m = {n // q}, u = {inverse(n // q, q)}, {n // q * inverse(n // q, q)} x {x}"
                      f" = {n // q * inverse(n // q, q) * x}" for p, q in prime_powers(n))
    print(f"{x} = {' + '.join(str(y) for y in p_parts(x) if y)} mod 1 (sum {sum(p_parts(x))}); {steps}")

hits = {}                                   # road two: search n y = x over y = b/(kNn), k = 1, 2
for k in (1, 2):
    for n in range(1, 7):
        for b in range(k * n * N):
            y = Fr(b, k * n * N)
            hits.setdefault((k, n, (n * y) % 1), []).append(y)
counts = all(len(hits.get((1, n, x), [])) == n for n in range(1, 7) for x in window)
formula = all(x / n in hits.get((1, n, x), []) for n in range(1, 7) for x in window)
no_more = all(hits.get((2, n, x)) == hits.get((1, n, x)) for n in range(1, 7) for x in window)
print(f"n y = x searched over y = b/({N}n): exactly n solutions for every member, n = 1..6: {yn(counts)};"
      f" x/n among them: {yn(formula)}")
print(f"the wider search over y = b/({2 * N}n) finds no other solution: {yn(no_more)}")
doubles = len({2 * a % N for a in range(N)})
print(f"inside Z mod {N} alone, members that are doubles: {doubles} of {N}")

order_p = {p: sum(1 for a in range(1, p * p) if p * a % (p * p) == 0) for p in (2, 3, 5, 7)}
print(f"members of order p in Q/Z, p = 2, 3, 5, 7: {list(order_p.values())}, so r_p = 1 each")
pairs = sum(1 for a in range(9) for b in range(9) if (a, b) != (0, 0) and 3 * a % 9 == 0 == 3 * b % 9)
print(f"members of order 3 in Z(3^inf) + Z(3^inf): {pairs} = 3^2 - 1, so r_3 = 2")

w12 = [Fr(a, 12) for a in range(12)]
hom = all(abs(z((x + y) % 1) - z(x) * z(y)) < 1e-12 for x in w12 for y in w12)
distinct = len({(round(z(x).real, 9), round(z(x).imag, 9)) for x in w12})
print(f"12th roots of unity: {distinct} distinct, z(x + y) = z(x) z(y) for all 144 pairs: {yn(hom)}")
w = z(Fr(1, 6))
near = abs(z(Fr(1, 2)) * z(Fr(2, 3)) - w) < 1e-12
print(f"z(1/6) = {w.real:.12f} + {w.imag:.12f}i, and z(1/2) z(2/3) agrees to 1e-12: {yn(near)}")

c, b = (Fr(1, 3), 2), (Fr(0), 1)            # A = Q/Z + Z, D = Q/Z + 0, C = <(1/3, 2)>
d = (2 * b[0] - c[0]) % 1                   # 2b = (d, 0) + c with (d, 0) in D
dh = d / 2                                  # D is divisible: 2 dh = d
b2 = ((b[0] - dh) % 1, b[1])
outside = b[1] % c[1] != 0                  # D + C holds only even second entries
print(f"Zorn step: b = (0, 1) outside D + C: {yn(outside)}; 2b - c = ({2 * b[0] - c[0]}, 0) = ({d}, 0) mod 1;"
      f" halve {d} to {dh}")
print(f"corrected b' = ({b2[0]}, {b2[1]}); 2b' = ({2 * b2[0]}, {2 * b2[1]}) = ({2 * b2[0] % 1}, {2 * b2[1]}) mod 1, in C")
hit_new = {(m * c[0] + k * b2[0]) % 1 for m in range(-6, 7) for k in range(-12, 13) if 2 * m + k == 0} - {0}
hit_old = sorted({(m * c[0]) % 1 for m in range(-6, 7) for j in range(-6, 7)
                  if 2 * m + j == 0 and (m * c[0]) % 1 != 0})
print(f"<C, b'> meets D in {len(hit_new)} nonzero members; <C, b> uncorrected meets D at {' and '.join(str(h) for h in hit_old)}")
split = any(((k * b2[0]) % 1, k * b2[1]) == c for k in range(-6, 7))
other = all(((k * b2[0]) % 1, k * b2[1]) != (0, 1) for k in range(-6, 7))
print(f"C lies in <(2/3, 1)>, so A = D + <(2/3, 1)> extends C: {yn(split)}; (0, 1) outside it, a second complement: {yn(other)}")

def complements(add, h):                    # subgroups C of a 4-member group with C & H = 0, C + H = all
    subs = [s for s in (frozenset(e for e in range(4) if m >> e & 1) for m in range(16))
            if 0 in s and all(add(u, v) in s for u in s for v in s)]
    return [s for s in subs if s & h == {0} and {add(u, v) for u in s for v in h} == set(range(4))]
mod4 = complements(lambda u, v: (u + v) % 4, frozenset({0, 2}))
klein = complements(lambda u, v: u ^ v, frozenset({0, 1}))
print(f"mistake, a subgroup that is not divisible: {{0, 2}} in Z mod 4 has {len(mod4)} complements"
      f" ({{0, 1}} in Z mod 2 + Z mod 2 has {len(klein)})")
s = ((Fr(1, 2) + 0) % 1, 1 + -1)
order_s = next(k for k in range(1, 100) if (k * s[0]) % 1 == 0 and k * s[1] == 0)
print(f"mistake, infinite order as a subgroup: (1/2, 1) + (0, -1) = ({s[0]}, {s[1]}), of order {order_s}")
print(f"mistake, 2-divisible taken for divisible: 3y = 1 needs y = 1/3, not dyadic;"
      f" <1/3> meets Z[1/2] at {3 * Fr(1, 3)}")
gen, frontier = {Fr(0)}, [Fr(0)]
while frontier:
    x = frontier.pop()
    for g in (Fr(1, 8), Fr(1, 9), Fr(1, 5)):
        y = (x + g) % 1
        if y not in gen:
            gen.add(y); frontier.append(y)
print(f"mistake, Q/Z taken as finitely generated: 1/8, 1/9, 1/5 generate {len(gen)} members;"
      f" 1/7 among them: {yn(Fr(1, 7) in gen)}")
print(f"mistake, order-3 count read as copies: {pairs} members of order 3, but 2 Prufer copies")

assert once and same and p_parts(Fr(1, 6)) == (Fr(1, 2), Fr(2, 3), 0)        # two roads, one split
assert counts and formula and no_more and doubles == N // 2                    # search against formula
assert list(order_p.values()) == [p - 1 for p in (2, 3, 5, 7)] and pairs == 3 ** 2 - 1
assert hom and distinct == 12 and near and outside
assert 2 * b2[0] % 1 == c[0] and not hit_new and hit_old == [Fr(1, 3), Fr(2, 3)] and split and other
assert mod4 == [] and len(klein) == 2 and order_s == 2 and len(gen) == N and Fr(1, 7) not in gen
print("ALL CHECKS PASS")

# Arithmetic groups and congruence subgroups -- the check behind the card.
# Standard library only.  A 2 by 2 matrix [[a, b], [c, d]] is the tuple
# (a, b, c, d).  Indices come by brute-force counting, by walking the
# generators S and T, and by formula; areas by Gauss-Bonnet, by counting
# cycles, and by integrating the fundamental domain.
from math import pi, sqrt, cos, floor

S, T, I = (0, -1, 1, 0), (1, 1, 0, 1), (1, 0, 0, 1)

def mul(x, y, n):                          # matrix product, entries mod n
    a, b, c, d = x; e, f, g, h = y
    return ((a*e + b*g) % n, (a*f + b*h) % n, (c*e + d*g) % n, (c*f + d*h) % n)

def primes(n):                             # the primes dividing n
    return [p for p in range(2, n + 1) if n % p == 0 and all(p % q for q in range(2, p))]

def sl_mod(n):                             # every matrix mod n with determinant 1
    r = range(n)
    return [(a, b, c, d) for a in r for b in r for c in r for d in r if (a*d - b*c) % n == 1 % n]

def gamma_formula(n):                      # N^3 times the product of (1 - 1/p^2)
    out = n ** 3
    for p in primes(n):
        out = out // (p * p) * (p * p - 1)
    return out

def gamma0_formula(n):                     # N times the product of (1 + 1/p)
    out = n
    for p in primes(n):
        out = out // p * (p + 1)
    return out

def walk(n, sub):                          # right cosets sub*g, reached from I by S and T
    key = lambda g: min(mul(h, g, n) for h in sub)
    reps, seen = [key(I)], {key(I)}
    for g in reps:
        for x in (S, T):
            k = key(mul(g, x, n))
            if k not in seen:
                seen.add(k); reps.append(k)
    perm = lambda x: [reps.index(key(mul(g, x, n))) for g in reps]
    return reps, perm

def cycles(p):                             # cycle lengths of a permutation
    seen, out = set(), []
    for i in range(len(p)):
        k = 0
        while i not in seen:
            seen.add(i); i = p[i]; k += 1
        if k: out.append(k)
    return out

def with_minus(sub, n):                    # add -h for each h: pass from SL to PSL
    return sorted(set(sub) | {tuple((-x) % n for x in h) for h in sub})

def legendre(a, p):                        # odd prime p: 1 if a is a square mod p, -1 if not, 0 if p | a
    return 0 if a % p == 0 else 1 if pow(a % p, (p - 1) // 2, p) == 1 else -1

def by_formulas(n, kind):                  # PSL index, nu2, nu3, cusps from formulas, no cosets used
    if kind:                               # Gamma0(p): a turn needs a square root of -1 or -3 mod p;
        return gamma0_formula(n), 1 + legendre(-1, n), 1 + legendre(-3, n), 2  # cusps 0 and infinity
    mu = gamma_formula(n) // (2 if n > 2 else 1)                # Gamma(N) holds -I only for N <= 2
    return (mu, 1, 1, 1) if n == 1 else (mu, 0, 0, mu // n)    # N >= 2: no turns, cusps of width N

print("N | SL(2,Z/N) counted | N^3 prod(1-1/p^2) | reached by S,T | Gamma0(N) cosets | N prod(1+1/p)")
for n in range(2, 9):
    group = sl_mod(n)
    reached = len(walk(n, [I])[0])
    upper = [g for g in group if g[2] == 0]
    g0 = len(walk(n, upper)[0])
    print(f"{n} | {len(group)} | {gamma_formula(n)} | {reached} | {g0} | {gamma0_formula(n)}")
    assert len(group) == gamma_formula(n) == reached            # count = formula = surjective
    assert g0 == gamma0_formula(n) == len(group) // len(upper)  # three roads to Gamma0's index

cases = [("SL(2,Z)", 1, None), ("Gamma(2)", 2, None), ("Gamma(3)", 3, None),
         ("Gamma0(5)", 5, "upper"), ("Gamma0(11)", 11, "upper")]
print("group | SL index | PSL index | nu2 | nu3 | cusp widths | area/pi | genus by area | genus by cycles"
      " | by formulas: PSL index, nu2, nu3, cusps")
for name, n, kind in cases:
    sub = [g for g in sl_mod(n) if g[2] == 0] if kind else [I]
    mu_sl = len(walk(n, sub)[0])
    reps, perm = walk(n, with_minus(sub, n))
    mu = len(reps)
    ps, pst, pt = perm(S), perm(mul(S, T, n)), perm(T)
    nu2 = sum(1 for i in range(mu) if ps[i] == i)
    nu3 = sum(1 for i in range(mu) if pst[i] == i)
    widths = sorted(cycles(pt)); c = len(widths)
    fmu, f2, f3, fc = by_formulas(n, kind)
    area = fmu * pi / 3                                     # fmu copies of the domain F
    g_area = round((area / (2 * pi) + 2 - fc - f2 / 2 - 2 * f3 / 3) / 2, 9) + 0.0  # Gauss-Bonnet
    g_cyc = (2 - (len(cycles(ps)) + len(cycles(pst)) + c - mu)) // 2  # Riemann-Hurwitz on the cosets
    print(f"{name} | {mu_sl} | {mu} | {nu2} | {nu3} | {widths} | {mu / 3:.6f} | {g_area:.6f} | {g_cyc}"
          f" | {fmu}, {f2}, {f3}, {fc}")
    assert (mu, nu2, nu3, c) == (fmu, f2, f3, fc) and g_cyc == g_area >= 0   # cosets against formulas
print(f"area of F = pi/3 = {pi / 3:.6f}; Gamma(2): 6 pi/3 = {2 * pi:.6f}; Gamma(3): 12 pi/3 = {4 * pi:.6f}")

def mid(n):                                # area of F: integral of dx / sqrt(1 - x^2), midpoint rule
    h = 1 / n
    return sum(h / sqrt(1 - (-0.5 + (k + 0.5) * h) ** 2) for k in range(n))
for n in (10, 100):
    print(f"area of F by midpoint rule, {n} strips: {mid(n):.9f}, error {mid(n) - pi / 3:.9f}")
assert abs(mid(100) - pi / 3) < 1e-5 and abs(mid(10) - pi / 3) > abs(mid(100) - pi / 3)
print(f"orbifold Gauss-Bonnet for F: 2 pi (-2 + 1 + 1/2 + 2/3) = {2 * pi * (-2 + 1 + 0.5 + 2 / 3):.6f}")
print(f"Siegel set |x| <= 1/2, y >= sqrt3/2: area 1 x 2/sqrt3 = {2 / sqrt(3):.6f}, finite and at least pi/3")
assert 2 / sqrt(3) > mid(100)                     # the Siegel set contains F

x, y, m = 0.1234, 0.0005, [1, 0, 0, 1]     # Gauss reduction: walk z into F, track the matrix
flips = shifts = 0
while True:
    k = floor(x + 0.5)
    x -= k; shifts += abs(k); m = [m[0] - k * m[2], m[1] - k * m[3], m[2], m[3]]
    if x * x + y * y >= 1: break
    r = x * x + y * y; x, y = -x / r, y / r; flips += 1
    m = [-m[2], -m[3], m[0], m[1]]
a, b, c, d = m
z0x, z0y, den = 0.1234, 0.0005, (c * 0.1234 + d) ** 2 + (c * 0.0005) ** 2
mx = ((a * z0x + b) * (c * z0x + d) + a * c * z0y * z0y) / den
my = z0y / den
print(f"reduce z = 0.1234 + 0.0005i: {flips} flips, {shifts} unit shifts, lands at {x:.6f} + {y:.6f}i")
print(f"the matrix used: [[{a}, {b}], [{c}, {d}]], determinant {a * d - b * c}, sends z to {mx:.6f} + {my:.6f}i")
assert abs(x) <= 0.5 and x * x + y * y >= 1 and a * d - b * c == 1 and abs(mx - x) + abs(my - y) < 1e-9

phi, psi = 2 * cos(pi / 5), 2 * cos(3 * pi / 5)  # Hecke group G_5: shift by phi, and S
t, tc = (4 * phi) ** 2 - 2, (4 * psi) ** 2 - 2   # trace of (T_phi^4 S)^2 and its conjugate
print(f"Hecke G5: shift {phi:.6f}, area 2 pi (1/2 - 1/5) = {2 * pi * 0.3:.6f}; trace {t:.6f}, conjugate {tc:.6f}")
assert tc > 2 and abs(phi + psi - 1) < 1e-12      # conjugate trace escapes [-2, 2]: not arithmetic
for k in (5, 10, 20):                            # SL(2, Z[sqrt2]) is not discrete in SL(2, R)
    print(f"[[1, (sqrt2-1)^{k}], [0, 1]]: entry {(sqrt(2) - 1) ** k:.12f}, conjugate entry {(-sqrt(2) - 1) ** k:.1f}")
print("mistakes: Gamma(3) area with SL index 24 pi/3 =", f"{8 * pi:.6f}, genus {(8 / 2 + 2 - 4) / 2:.1f};",
      f"Gamma(2) halved: 2g - 2 + 3 = {3 / 6:.2f}; N=3 with (1 - 1/p): {27 * 2 // 3}; with N^3 alone: 27")
h = sqrt(3) / 2                                  # the figure: corners of the six tiles of Gamma(2)
print(f"figure, cusps -1, 0, 1, infinity; corners {-0.5:.1f} + {h:.6f}i and {0.5:.1f} + {h:.6f}i; i; tile feet +-0.5 + 0.5i")
print("ALL CHECKS PASS")

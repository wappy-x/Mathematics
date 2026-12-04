# Amalgamated free products and SL(2, Z) -- the check behind the card.  Standard
# library only.  A matrix [[a, b], [c, d]] is the tuple (a, b, c, d).  A word is a
# sign (+1 or -1, standing for I or -I) and a list of letters (name, power).
from math import sqrt, pi, acos
from fractions import Fraction

def mul(m, n):
    a, b, c, d = m; e, f, g, h = n
    return (a*e + b*g, a*f + b*h, c*e + d*g, c*f + d*h)
def power(m, k):
    r = (1, 0, 0, 1)
    for _ in range(k): r = mul(r, m)
    return r
def order(m):                                    # smallest k <= 12 with m^k = I; 0 if there is none
    return next((k for k in range(1, 13) if power(m, k) == (1, 0, 0, 1)), 0)
I, NEG, S, U, T = (1, 0, 0, 1), (-1, 0, 0, -1), (0, -1, 1, 0), (0, -1, 1, 1), (1, 1, 0, 1)
GEN, ORD = {'S': S, 'U': U}, {'S': 4, 'U': 6}
def value(sign, word):
    r = I if sign > 0 else NEG
    for x, e in word: r = mul(r, power(GEN[x], e))
    return r
def show(sign, word):
    return ('+ ' if sign > 0 else '- ') + (' '.join(x if e == 1 else f'{x}^{e}' for x, e in word) or 'I')
def mat(m): return f'[[{m[0]}, {m[1]}], [{m[2]}, {m[3]}]]'

# Road 1: the Euclidean algorithm writes m in S and T, T = S^3 U and T^-1 = U^5 S
# spell it in S and U, then the reduction of the normal form theorem tidies it.
def reduce_word(letters):
    sign, stack = 1, []
    for x, e in letters:
        if stack and stack[-1][0] == x: e += stack.pop()[1]   # same factor: multiply
        e %= ORD[x]; half = ORD[x] // 2                          # S^2 = U^3 = -I
        if e >= half: sign, e = -sign, e - half                  # pull the glue out
        if e: stack.append((x, e))
    return sign, stack
def euclid(m):
    a, b, c, d = m; letters = []
    while c != 0:
        q = a // c
        a, b = a - q*c, b - q*d                                  # m <- T^-q m
        letters += ([('S', 3), ('U', 1)] * q) if q > 0 else ([('U', 5), ('S', 1)] * -q)
        a, b, c, d = c, d, -a, -b                                # m <- S^-1 m
        letters.append(('S', 1))
    k = a * b                                                    # now m = a T^k, a = +-1
    letters += ([('S', 3), ('U', 1)] * k) if k > 0 else ([('U', 5), ('S', 1)] * -k)
    s, w = reduce_word(letters)
    return s * a, w

# Road 2: list every alternating word up to length 10 and multiply it out.
def normal_forms(n):
    level, out = [[]], [[]]
    for _ in range(n):
        level = [w + [(x, e)] for w in level for x, es in (('S', (1,)), ('U', (1, 2)))
                 if not w or w[-1][0] != x for e in es]
        out += level
    return out

forms = normal_forms(10)
by_len = [sum(1 for w in forms if len(w) == L) for L in range(11)]
mats = {value(s, w): (s, w) for w in forms for s in (1, -1)}
print('order of S, order of U        ', order(S), order(U))
assert order(S) == 4 and order(U) == 6, 'orders 4 and 6'
print('S^2 =', mat(power(S, 2)), ' U^3 =', mat(power(U, 3)))
print('S^3 U =', mat(mul(power(S, 3), U)), ' (this is T)')
print('words of length 0..10         ', ' '.join(map(str, by_len)))
print('signed words, distinct matrices', 2 * len(forms), len(mats))
M = (2, 1, 1, 1)
hits = [show(*mats[m]) for m in mats if m == M]
print('[[2, 1], [1, 1]] by Euclid    ', show(*euclid(M)))
print('[[2, 1], [1, 1]] by listing   ', ', '.join(hits))
print('T by Euclid                   ', show(*euclid(T)))

# Ping-pong on the hyperbolic plane (PSL(2, Z) acts; -I moves nothing).
def act(m, z):
    a, b, c, d = m
    return (a*z + b) / (c*z + d)
def pz(z): return f'{z.real:.6f}{z.imag:+.6f}i'
grid = [complex(x, y) for x in (0.1, 0.5, 1.0, 3.0) for y in (0.1, 1.0, 5.0)]
u_ok = all(act(g, z).real < 0 for z in grid for g in (U, power(U, 2)))
s_ok = all(act(S, -z.conjugate()).real > 0 for z in grid)
print('U, U^2 send right to left; S sends left to right:', 'yes' if u_ok and s_ok else 'no', len(grid), 'points each')
z, path = complex(1, 1), [pz(complex(1, 1))]
for x, e in reversed(euclid(M)[1]):
    z = act(power(GEN[x], e), z); path.append(f'{x if e == 1 else x + "^" + str(e)} -> {pz(z)}')
print('bounce of 1+i:', ' | '.join(path))
print('[[2, 1], [1, 1]] sends 1+i to ', pz(act(M, complex(1, 1))))

# The quotient's area pi/3, three ways.
n = 1000; h = 1.0 / n
f = lambda x: 1 / sqrt(1 - x*x)                                  # area under the arc, per unit x
simpson = h / 3 * sum((1 if i in (0, n) else 4 if i % 2 else 2) * f(-0.5 + i*h) for i in range(n + 1))
def angle(u, w): return acos((u.conjugate() * w).real / (abs(u) * abs(w)))   # between two directions
def corner(x):              # where Re z = x meets |z| = 1: the side going up against the arc going towards i
    v = complex(x, sqrt(1 - x*x)); t = complex(-v.imag, v.real)                # t: the circle's tangent at v
    return angle(1j, t if (t.conjugate() * (1j - v)).real > 0 else -t)
angles = [corner(0.5), corner(-0.5), angle(1j, 1j)]                          # at infinity both sides run up
defect = pi - sum(angles)
def chi(g, h, c): return Fraction(1, g) + Fraction(1, h) - Fraction(1, c)   # chi(G *_C H) from the three orders
chi_sl, chi_psl = chi(order(S), order(U), order(NEG)), chi(order(S) // 2, order(U) // 2, order(NEG) // 2)
print('corner angles of F', ' '.join(f'{a:.6f}' for a in angles))
print('area: integral, angle defect, -2 pi chi', f'{simpson:.6f} {defect:.6f} {-2*pi*chi_psl:.6f}')
print(f'chi(SL(2, Z)) = 1/4 + 1/6 - 1/2 = {chi_sl}  chi(PSL(2, Z)) = {chi_psl}')
level2 = sum(1 for a in range(2) for b in range(2) for c in range(2) for d in range(2) if (a*d - b*c) % 2 == 1)
rank = 1 - level2 * chi_psl                                      # a free group on r letters has chi = 1 - r
print('SL(2, Z/2) has', level2, 'elements; free rank of the index-6 subgroup =', rank)

# What breaks, and Try changing.
print('free product, no glue: S^2 U^3 =', mat(mul(power(S, 2), power(U, 3))))
print('letter inside C:       S U^3 S =', mat(mul(mul(S, power(U, 3)), S)))
chi_free = chi(order(S), order(U), order(I))                     # no glue: the trivial group, order 1
print(f'free-product chi 1/4 + 1/6 - 1 = {chi_free}, area {-4*pi*chi_free:.6f}')
collapsed = order(power(U, 3))                   # the pushout is <U>, order 6, with S = U^3
print('glue k -> S, k -> U^3 (not one-to-one): order of S becomes', collapsed)
tries = (('[[5, 3], [3, 2]]', mul(M, M)), ('T^3', power(T, 3)), ('[[1, 0], [1, 1]]', (1, 0, 1, 1)), ('[[1, -1], [-1, 2]]', (1, -1, -1, 2)))
for name, m in tries:
    print(f'try {name:<18}', show(*euclid(m)), ' check:', mat(value(*euclid(m))))

assert power(S, 2) == NEG == power(U, 3), 'the glue S^2 = U^3 = -I'
assert mul(power(S, 3), U) == T and mul(T, mul(power(U, 5), S)) == I, 'T = S^3 U and T^-1 = U^5 S'
assert len(mats) == 2 * len(forms), 'normal form theorem: no two signed words give one matrix'
assert hits == [show(*euclid(M))], 'listing and Euclid find the same word'
assert all(value(*euclid(m)) == m for m in (M, T) + tuple(t for _, t in tries)), 'the words multiply back'
assert u_ok and s_ok, 'ping-pong regions'
assert abs(act(M, complex(1, 1)) - z) < 1e-12, 'bounce ends where the matrix sends 1+i'
assert abs(simpson - defect) < 1e-9, 'area: integral against the angle defect'
assert abs(simpson + 2*pi*chi_psl) < 1e-9 and abs(simpson + 4*pi*chi_sl) < 1e-9, 'area: integral against chi'
assert level2 == 6 and rank == 2, 'index 6, free rank 2'
assert collapsed == 2, 'a glue map that is not one-to-one makes S of order 2'
print('ALL CHECKS PASS')

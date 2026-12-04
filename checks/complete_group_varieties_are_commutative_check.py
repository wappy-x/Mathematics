# Complete group varieties are commutative -- the check behind the card.  Nothing
# is imported.  The curve E: y^2 = x^3 - 2 is worked over F_49 = F_7[i], i^2 = -1.
# Rigidity says its commutators are all O and that a map fixing O, such as
# Frobenius, adds.  The affine group z -> az + b and two failures show the limits.
P = 7

def mul(u, v):                               # (a + b i)(c + d i), with i^2 = -1
    return ((u[0] * v[0] - u[1] * v[1]) % P, (u[0] * v[1] + u[1] * v[0]) % P)

def sub(u, v):
    return ((u[0] - v[0]) % P, (u[1] - v[1]) % P)

def inv(u):                                  # 1/(a + b i) = (a - b i)/(a^2 + b^2)
    n = (u[0] * u[0] + u[1] * u[1]) % P
    m = next(t for t in range(1, P) if n * t % P == 1)
    return (u[0] * m % P, -u[1] * m % P)

def power(u, k):                             # u multiplied in k times
    out = (1, 0)
    for _ in range(k):
        out = mul(out, u)
    return out

def on_curve(x, y):                          # y^2 = x^3 - 2
    return mul(y, y) == sub(mul(x, mul(x, x)), (2, 0))

O = None                                     # the point at infinity, the zero

def neg(q):
    return O if q is O else (q[0], sub((0, 0), q[1]))

def add(q, r):                               # chord and tangent
    if q is O:
        return r
    if r is O:
        return q
    (x1, y1), (x2, y2) = q, r
    if x1 == x2 and (y1 != y2 or y1 == (0, 0)):
        return O
    if x1 == x2:
        m = mul(mul((3, 0), mul(x1, x1)), inv(mul((2, 0), y1)))
    else:
        m = mul(sub(y2, y1), inv(sub(x2, x1)))
    x3 = sub(sub(mul(m, m), x1), x2)
    return (x3, sub(mul(m, sub(x1, x3)), y1))

def times(n, q):                             # n q by repeated addition, n >= 0
    out = O
    for _ in range(n):
        out = add(out, q)
    return out

def yn(claim):
    return "yes" if claim else "no"

def frob(q):                                 # raise both coordinates to the 7th power
    return O if q is O else (power(q[0], P), power(q[1], P))

F49 = [(a, b) for a in range(P) for b in range(P)]
E49 = [O] + [(x, y) for x in F49 for y in F49 if on_curve(x, y)]
E7 = [q for q in E49 if q is O or (q[0][1] == 0 and q[1][1] == 0)]
a7 = P + 1 - len(E7)
weil = P * P + 1 - (a7 * a7 - 2 * P)
comm = [add(add(add(q, r), neg(q)), neg(r)) for q in E49 for r in E49]
frob_adds = sum(frob(add(q, r)) == add(frob(q), frob(r)) for q in E49 for r in E49)
fixed = [q for q in E49 if frob(q) == q]
char_poly = all(add(add(frob(frob(q)), neg(times(a7, frob(q)))), times(P, q)) is O
                for q in E49)
T = ((3, 0), (5, 0))                         # the point (3, 5) mod 7
psi = lambda q: add(neg(q), T)               # a morphism E -> E with psi(O) = T
psi_adds = sum(psi(add(q, r)) == add(psi(q), psi(r)) for q in E7 for r in E7)
h_adds = sum(add(psi(add(q, r)), neg(T)) == add(add(psi(q), neg(T)), add(psi(r), neg(T)))
             for q in E7 for r in E7)
h_is_neg = all(add(psi(q), neg(T)) == neg(q) for q in E49)

def compose(f, g, p=P):                      # f after g: a1 (a2 z + b2) + b1
    return (f[0] * g[0] % p, (f[0] * g[1] + f[1]) % p)

def show(f):                                 # (a, b) written as the map a z + b
    return ("" if f[0] == 1 else str(f[0])) + "z" + (f" + {f[1]}" if f[1] else "")

def aff_inv(f, p=P):
    ai = next(t for t in range(1, p) if f[0] * t % p == 1)
    return (ai, -ai * f[1] % p)

def aff_stats(p):                            # commuting pairs, classes, commutators
    G = [(a, b) for a in range(1, p) for b in range(p)]
    commuting = sum(compose(f, g, p) == compose(g, f, p) for f in G for g in G)
    classes = len({frozenset(compose(compose(g, f, p), aff_inv(g, p), p) for g in G)
                   for f in G})
    image = {compose(compose(f, g, p), compose(aff_inv(f, p), aff_inv(g, p), p), p)
             for f in G for g in G}
    return len(G), commuting, classes, sorted(image)

n7, c7, k7, im7 = aff_stats(7)
n3, c3, k3, _ = aff_stats(3)
two_z, plus_one = (2, 0), (1, 1)
fibre0 = {x * 0 % P for x in range(P)}       # f(x, y) = x y on A^1 x A^1, y = 0
fibre1 = {x * 1 % P for x in range(P)}       # the same map at y = 1

print(f"E: y^2 = x^3 - 2.  points over F_7: {len(E7)}, so a_7 = {a7}")
print(f"points over F_49, by enumeration of 2401 pairs: {len(E49)}")
print(f"points over F_49, from a_7: 49 + 1 - (a_7^2 - 14) = {weil}")
print(f"commutator pairs over F_49: {len(comm)}, sent to O: {comm.count(O)}")
print(f"Frobenius fixes O: {yn(frob(O) is O)}; adds on {frob_adds} of {len(E49) ** 2} pairs")
print(f"points Frobenius fixes: {len(fixed)}, the points over F_7: {len(E7)}")
print(f"phi^2 - a_7 phi + 7 sends every point over F_49 to O: {yn(char_poly)}")
print(f"psi(Q) = -Q + (3, 5): psi(O) = ({psi(O)[0][0]}, {psi(O)[1][0]}); "
      f"adds on {psi_adds} of {len(E7) ** 2} pairs")
print(f"h = psi - psi(O) adds on {h_adds} of {len(E7) ** 2} pairs; h is Q -> -Q: {yn(h_is_neg)}")
print(f"affine group over F_7: {n7} maps, {n7 * n7} pairs, {c7} commute")
print(f"conjugacy classes {k7}; classes x maps = {k7 * n7}")
print(f"commutators of the affine group over F_7: {len(im7)} maps, {im7}")
print(f"z -> 2z after z -> z + 1: {compose(two_z, plus_one)}, i.e. {show(compose(two_z, plus_one))}")
print(f"z -> z + 1 after z -> 2z: {compose(plus_one, two_z)}, i.e. {show(compose(plus_one, two_z))}")
bracket = compose(compose(two_z, plus_one), compose(aff_inv(two_z), aff_inv(plus_one)))
print(f"commutator of 2z and z + 1: {bracket}, i.e. {show(bracket)}")
print(f"G_m x E over F_7: {P - 1} x {len(E7)} = {(P - 1) * len(E7)} points; "
      f"over F_49: {P * P - 1} x {len(E49)} = {(P * P - 1) * len(E49)}")
print(f"break 1, A^1 not complete: f = xy has fibre y = 0 of size {len(fibre0)}, "
      f"fibre y = 1 of size {len(fibre1)}")
print(f"break 2, not connected: the finite group z -> az + b over F_3 has {n3} points, "
      f"{c3} of {n3 * n3} pairs commute")
print(f"break 3, G_a not complete: x -> x^2 fixes 0, but (1 + 1)^2 = {(1 + 1) ** 2 % P}, "
      f"1^2 + 1^2 = {(1 ** 2 + 1 ** 2) % P}")
print(f"break 4, affine group over F_7: {n7 * n7 - c7} pairs do not commute")
assert len(E49) == weil == 63 and len(E7) == 7               # count two ways
assert comm.count(O) == len(comm)                            # rigidity: all commutators O
assert frob_adds == len(E49) ** 2 and len(fixed) == len(E7)  # Frobenius is additive
assert char_poly and psi_adds == 0 and h_adds == 49 and h_is_neg
assert c7 == k7 * n7 == 294 and c3 == k3 * n3 == 18           # Burnside count, two roads
assert im7 == [(1, b) for b in range(P)]                     # commutators: translations
assert compose(two_z, plus_one) == (2, 2) and compose(plus_one, two_z) == (2, 1) and bracket == (1, 1)  # by hand
print("ALL CHECKS PASS")

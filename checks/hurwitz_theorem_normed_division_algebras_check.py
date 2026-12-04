# Hurwitz's theorem -- the check behind the card.  Nothing is imported.  Every
# algebra is built by Cayley-Dickson doubling from the real numbers: a pair
# (a, b) times (c, d) is (ac - conj(d) b, d a + b conj(c)).  Entries are whole
# numbers, so every norm comparison below is exact.

def conj(x):                             # (a, b) -> (conj a, -b), written flat
    return [x[0]] + [-t for t in x[1:]]

def mul(x, y, sign=-1, bar=True):        # the doubling rule, applied all the way down
    if len(x) == 1:
        return [x[0] * y[0]]
    h = len(x) // 2
    a, b, c, d = x[:h], x[h:], y[:h], y[h:]
    db, cc = (conj(d), conj(c)) if bar else (d, c)
    first = [p + sign * q for p, q in zip(mul(a, c), mul(db, b))]
    return first + [p + q for p, q in zip(mul(d, a), mul(b, cc))]

def norm(x):                             # N(x): the sum of the squares
    return sum(t * t for t in x)

def dot(x, y):                           # <x, y>: the matching inner product
    return sum(p * q for p, q in zip(x, y))

def hamilton(p, q):                      # road two: i^2 = j^2 = k^2 = -1, ij = k
    return [p[0]*q[0] - p[1]*q[1] - p[2]*q[2] - p[3]*q[3],
            p[0]*q[1] + p[1]*q[0] + p[2]*q[3] - p[3]*q[2],
            p[0]*q[2] - p[1]*q[3] + p[2]*q[0] + p[3]*q[1],
            p[0]*q[3] + p[1]*q[2] - p[2]*q[1] + p[3]*q[0]]

state = 2026                             # SplitMix64, seed 2026, written out
def rand_entry():
    global state
    state = (state + 0x9E3779B97F4A7C15) % 2**64
    z = state
    z = ((z ^ (z >> 30)) * 0xBF58476D1CE4E5B9) % 2**64
    z = ((z ^ (z >> 27)) * 0x94D049BB133111EB) % 2**64
    return (z ^ (z >> 31)) % 7 - 3

def rand_vec(n):
    return [rand_entry() for _ in range(n)]

x, y = [1, 1, 1, 1], [1, 2, 3, 4]
q1, q2 = mul(x, y), hamilton(x, y)
print(f"Euler: N(x) = {norm(x)}, N(y) = {norm(y)}, N(x) N(y) = {norm(x) * norm(y)}")
print(f"(1 + i + j + k)(1 + 2i + 3j + 4k) by doubling: {q1}")
print(f"the same product by Hamilton's rules:           {q2}")
print(f"squares of the product: {' + '.join(str(t * t) for t in q1)} = {norm(q1)}")
s4 = [p + q for p, q in zip(x, y)]
print(f"<x, y> = (N(x + y) - N(x) - N(y)) / 2 = ({norm(s4)} - {norm(x)} - {norm(y)}) / 2 = {dot(x, y)}")
a, b, c, d = x[:2], x[2:], y[:2], y[2:]
print(f"halves over C: ac = {mul(a, c)}, conj(d) b = {mul(conj(d), b)}, "
      f"da = {mul(d, a)}, b conj(c) = {mul(b, conj(c))}")
X, Y = [1] * 8, list(range(1, 9))
o = mul(X, Y)
print(f"Degen: N(x) = {norm(X)}, N(y) = {norm(Y)}, N(x) N(y) = {norm(X) * norm(Y)}")
print(f"octonion product of (1,...,1) and (1,...,8): {o}")
print(f"squares of the product: {' + '.join(str(t * t) for t in o)} = {norm(o)}")
three = {a*a + b*b + c*c for a in range(13) for b in range(13) for c in range(13)}
pairs = [(m * n, m, n) for m in range(1, 41) for n in range(m, 41)
         if m in three and n in three and m * n <= 150 and m * n not in three]
p3, m3, n3 = min(pairs)
print(f"three squares: smallest product of two sums of three squares that is not one: {m3} x {n3} = {p3}, "
      f"and {p3} mod 8 = {p3 % 8}")
mism = 0
rows, holds, assoc = [], {}, {}
for n in (1, 2, 4, 8, 16):
    bad_n = bad_a = bad_c = 0
    for _ in range(200):
        u, v, w = rand_vec(n), rand_vec(n), rand_vec(n)
        bad_n += norm(mul(u, v)) != norm(u) * norm(v)
        bad_a += mul(mul(u, v), w) != mul(u, mul(v, w))
        bad_c += mul(u, v) != mul(v, u)
        if n == 4:
            mism += mul(u, v) != hamilton(u, v)
    holds[n], assoc[n] = bad_n == 0, bad_a == 0
    print(f"dimension {n:2}: of 200 random pairs, norm fails {bad_n:3}, "
          f"associativity fails {bad_a:3}, commutativity fails {bad_c:3}")
print(f"doubling and Hamilton's rules disagree on {mism} of 200 quaternion pairs")
works = [n for n in holds if holds[n]]
rule = all(holds[2 * n] == assoc[n] for n in (1, 2, 4, 8))
print(f"dimensions where the norm multiplies: {works}")
print(f"the double keeps the norm exactly when the half is associative: {'yes' if rule else 'no'}")
fails, first = 0, None
for _ in range(200):
    a, b, c, d = rand_vec(8), rand_vec(8), rand_vec(8), rand_vec(8)
    gap = norm(mul(a + b, c + d)) - norm(a + b) * norm(c + d)
    ass = [p - q for p, q in zip(mul(mul(d, a), c), mul(d, mul(a, c)))]
    fails += gap != 2 * dot(ass, b)
    first = first or (gap, 2 * dot(ass, b))
print(f"sedenion norm gap N(xy) - N(x)N(y) against 2<(da)c - d(ac), b>: first pair {first[0]} and {first[1]}, "
      f"failures in 200: {fails}")
def unit(k, s=1):
    e = [0] * 16
    e[k] = s
    return e
zd = [(a, b, c, d, s) for a in range(1, 16) for b in range(a + 1, 16) for c in range(1, 16)
      for d in range(c + 1, 16) for s in (1, -1)
      if mul([p + q for p, q in zip(unit(a), unit(b))],
             [p + q for p, q in zip(unit(c), unit(d, s))]) == [0] * 16]
a, b, c, d, s = zd[0]
print(f"sedenion zero products (u_a + u_b)(u_c +- u_d) = 0: {len(zd)} found; first "
      f"(u{a} + u{b})(u{c} {'+' if s > 0 else '-'} u{d}) = 0, though each side has N = 2")
split = mul([1, 1], [1, -1], sign=1)
nobar = mul([0, 1, 1, 0], [0, 1, 1, 0], bar=False)
print(f"mistake, l^2 = +1 in the doubling: (1 + l)(1 - l) = {split}, N = {norm(split)}, not 2 x 2 = 4")
print(f"mistake, conjugates dropped: (i + l)(i + l) = {nobar}, N = {norm(nobar)}, not 2 x 2 = 4")
assert q1 == q2 == [-8, 4, 2, 6] and norm(q1) == norm(x) * norm(y) == 120   # two roads, Euler
assert norm(o) == norm(X) * norm(Y) == 1632 and mism == 0                    # Degen; table road
assert works == [1, 2, 4, 8] and rule and (p3, m3, n3) == (15, 3, 5)          # Hurwitz's list
assert fails == 0 and first[0] != 0 and len(zd) > 0                           # the proof's identity
assert norm(split) == 0 and norm(nobar) == 8
print("ALL CHECKS PASS")

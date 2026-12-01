# Duals and traces in a monoidal category -- the check behind the card.  Nothing
# is imported.  A vector of A (x) A* is a table T[k][l], the coefficient of
# e_k (x) e^l.  The cup (coev), the swap and the cap (ev) act on these tables.

def mat(a, b):
    return [[sum(a[i][k] * b[k][j] for k in range(len(b))) for j in range(len(b[0]))]
            for i in range(len(a))]

def eye(n):
    return [[1 if i == j else 0 for j in range(n)] for i in range(n)]

def cup(basis, dual):          # coev: 1 -> A (x) A*, the sum of b_i (x) beta^i
    n = len(basis[0])
    return [[sum(b[k] * d[l] for b, d in zip(basis, dual)) for l in range(n)] for k in range(n)]

def snake(basis, dual, x, on_a=True):   # S-bend through the cup sum b_i (x) beta^i, term by term
    c = [sum(r[k] * x[k] for k in range(len(x))) for r in (dual if on_a else basis)]   # what the cap reads
    return c, [sum(c[i] * w[k] for i, w in enumerate(basis if on_a else dual)) for k in range(len(x))]

def loop(f, par=None, signed=True):   # cap . swap . (f (x) id) . cup, a number
    n = len(f)
    par = par or [0] * n
    t = mat(f, cup(eye(n), eye(n)))   # the cup, then f on the A wire
    s = [[t[k][l] * (-1 if signed and par[k] and par[l] else 1) for k in range(n)]
         for l in range(n)]           # the swap: e_k (x) e^l -> sign e^l (x) e_k
    return sum(s[l][k] for l in range(n) for k in range(n) if l == k)   # cap: e^l(e_k)

def kron(a, b):
    return [[a[i // len(b)][j // len(b)] * b[i % len(b)][j % len(b)]
             for j in range(len(a) * len(b))] for i in range(len(a) * len(b))]

def set_snake(A, a0, x0):           # sets with pairs, I = {*}: the S-bend on A
    out = []
    for a in A:
        t = (a0, x0, a)                # coev x id: the cup's pair (a0, x0) beside a
        u = (t[0], "*")                # id x ev: the cap, the only map to {*}, eats (x0, a)
        out.append(u[0])               # drop the unit point
    return out

def det2(m):
    return m[0][0] * m[1][1] - m[0][1] * m[1][0]

def dI(m):                          # det(I - m)
    return det2([[1 - m[0][0], -m[0][1]], [-m[1][0], 1 - m[1][1]]])

def road3(m):                       # m on the basis Cb, each image read by its own dual reading in E
    mb = [[sum(m[i][k] * c[k] for k in range(2)) for i in range(2)] for c in Cb]
    return mb, [[e[i] * x[i] for i in range(2)] for e, x in zip(E, mb)]

f, g = [[2, 1], [0, 3]], [[1, 1], [1, 0]]
P, Q = [[1, 0], [2, 1], [0, 1]], [[1, 1, 0], [0, 1, 2]]
B, D = [[2, 1], [1, 1]], [[1, -1], [-1, 2]]       # bundle basis and its dual basis
Cb, E = [[1, 2], [0, 1]], [[1, 0], [-2, 1]]       # a basis whose diagonal moves, and its dual basis
print("A = R^2, f =", f)
T = cup(eye(2), eye(2))
print("cup from the standard basis:", T)
print("cup from the bundle basis (2, 1), (1, 1), dual (1, -1), (-1, 2):", cup(B, D))
cv, v = snake(B, D, [4, 7])                      # (id x ev)(coev x id) on the vector (4, 7)
cp, ph = snake(B, D, [3, 5], on_a=False)         # (ev x id)(id x coev) on the reading (3, 5)
print(f"snake on A, bundle cup: (4, 7) read as {cv}, rebuilt as {v}; snake on A*: (3, 5) reads the bundles as {cp}, rebuilt as {ph}")
r1, r2 = f[0][0] + f[1][1], loop(f)
fb, t3 = road3(f)
r3 = [sum(t) for t in t3]
d0, d1 = det2(f), dI(f)
print(f"road 1, diagonal sum: {f[0][0]} + {f[1][1]} = {r1}")
print(f"road 2, closed loop cap . swap . (f x id) . cup: {r2}")
print(f"road 3, basis (1, 2), (0, 1): f c1 = ({fb[0][0]}, {fb[0][1]}), f c2 = ({fb[1][0]}, {fb[1][1]}); "
      f"terms {t3[0]} and {t3[1]}")
print(f"road 3, new diagonal gamma1(f c1), gamma2(f c2) = {r3[0]}, {r3[1]}; sum {r3[0]} + {r3[1]} = {sum(r3)}")
print(f"road 4, determinants: 1 + det f - det(I - f) = 1 + {d0} - {d1} = {1 + d0 - d1}")
dim2 = loop(eye(2))
print("dimension, the loop of id:", dim2)
print(f"cyclic: g = {g}; loop(f g) = {loop(mat(f, g))}, loop(g f) = {loop(mat(g, f))}, "
      f"tr f x tr g = {r2 * loop(g)}")
print(f"cyclic across sizes: loop(Q P) on R^2 = {loop(mat(Q, P))}, loop(P Q) on R^3 = {loop(mat(P, Q))}")
print(f"side by side: loop(f x g) = {loop(kron(f, g))} = {r2} x {loop(g)}; "
      f"dim(A x A) = {loop(eye(4))}")
assert r1 == r2 == sum(r3) == 1 + d0 - d1 == 5 and r3[0] != f[0][0]
assert loop(mat(f, g)) == loop(mat(g, f)) == 3 and loop(mat(Q, P)) == loop(mat(P, Q)) == 6
assert loop(kron(f, g)) == r2 * loop(g) and cup(B, D) == T and dim2 == 2 and v == [4, 7] and ph == [3, 5]

par = [0, 0, 1, 1, 1]                              # 2 even, 3 odd basis vectors
sdim, plain = loop(eye(5), par), loop(eye(5), par, signed=False)
fs = [[2, 1, 0, 0, 0], [0, 3, 0, 0, 0], [0, 0, 1, 0, 0], [0, 0, 0, 1, 0], [0, 0, 0, 0, 2]]
print("super (2|3): parities", par)
SB = [[2, 1, 0, 0, 0], [1, 1, 0, 0, 0], [0, 0, 1, 1, 0], [0, 0, 0, 1, 1], [0, 0, 0, 0, 1]]   # a basis keeping
SD = [[1, -1, 0, 0, 0], [-1, 2, 0, 0, 0], [0, 0, 1, 0, 0], [0, 0, -1, 1, 0], [0, 0, 1, -1, 1]]  # parity, and its dual
even = all(par[k] == par[l] for b, d in zip(SB, SD) for k in range(5) for l in range(5) if b[k] and d[l])
back = sum(snake(SB, SD, e)[1] == e and snake(SB, SD, e, on_a=False)[1] == e for e in eye(5))
print(f"super snake: each cup term pairs equal parities: {'yes' if even else 'no'}; no swap used; "
      f"{back} of 5 basis vectors and readings come back")
print(f"super loop of id, signed swap: {par.count(0)} - {par.count(1)} = {sdim}")
print("super loop of id, plain swap:", plain)
odd_tr = fs[2][2] + fs[3][3] + fs[4][4]
print(f"supertrace of f_even + f_odd: loop {loop(fs, par)}; {r1} - {odd_tr} = {r1 - odd_tr}")
par2 = [(a + b) % 2 for a in par for b in par]     # parities of the 25 basis pairs
sd2 = loop(eye(25), par2)
print(f"super (2|3) x (2|3): {len(par2)} basis pairs, {par2.count(0)} even, {par2.count(1)} odd; loop of id {sd2} = (-1) x (-1)")
assert sdim == -1 == par.count(0) - par.count(1) and plain == 5 and sd2 == sdim * sdim
assert loop(fs, par) == r1 - odd_tr == 1 and par2.count(0) == 13 and even and back == 5

vecs = [[a, b, c, d] for a in (0, 1) for b in (0, 1) for c in (0, 1) for d in (0, 1)]
sq = lambda w: [[w[0], w[1]], [w[2], w[3]]]
mod2 = lambda m: [[x % 2 for x in r] for r in m]
good = sum(1 for t in vecs for e in vecs          # t: the cup, e: the cap's pairing table
           if mod2(mat(sq(t), sq(e))) == eye(2) and mod2(mat(sq(e), sq(t))) == eye(2))
inv = sum(1 for w in vecs if det2(sq(w)) % 2 == 1)
print(f"F2: (cap, cup) pairs on F2^2 searched {len(vecs) ** 2}, both snakes hold for {good}")
print("F2: invertible 2 x 2 matrices over F2 counted directly:", inv, "of", len(vecs))
print(f"F2: loop of id on F2^2 = {dim2 % 2}; on F2^3 = {loop(eye(3)) % 2}; loop of f mod 2 = {loop(mod2(f)) % 2}")
print(f"F2: super signs vanish, loop of id on (2|3) over F2 = {sdim % 2} = {plain} mod 2")
assert good == inv == 6 and dim2 % 2 == 0 and loop(mod2(f)) % 2 == r2 % 2 and sdim % 2 == plain % 2

cups, passed, seen = 0, 0, []                      # sets, with pairs as the side by side
for m in (1, 2, 3):                                # A = {0, 1}, A* = {0, .., m-1}, I = {*}
    for a0 in (0, 1):
        for x0 in range(m):                        # the cup picks the pair (a0, x0)
            cups += 1                              # the cap is the only map to {*}
            snake = set_snake([0, 1], a0, x0)
            passed += snake == [0, 1]
            seen += [snake] if snake not in seen else []
one = sum(1 for a0 in (0,) for x0 in (0,) if set_snake([0], a0, x0) == [0])   # A = {0}
print(f"sets with pairs: A = {{0, 1}}, A* of size 1, 2, 3: {cups} cups, {passed} pass the snake")
print(f"sets with pairs: the snake sends 0, 1 to {seen[0]} or {seen[1]}, never to [0, 1]")
print(f"sets with pairs: A = {{0}}: {one} cup of 1 passes")
assert cups == 12 and passed == 0 and one == 1 and len(seen) == 2
print(f"mistake 1, plain swap in super: {plain}, not {sdim}")
print(f"mistake 2, sets with pairs: {passed} of {cups} cups give a dual")
print(f"mistake 3, the F2 loop read as a count: {dim2 % 2}, not {dim2}")
print(f"mistake 4, trace taken as multiplicative: tr f x tr g = {r2 * loop(g)}, tr(f g) = {loop(mat(f, g))}")
f2, par3, g2 = [[2, 1], [0, 4]], [0, 0, 0, 1, 1], [[0, 1], [1, 0]]
c2 = [sum(t) for t in road3(f2)[1]]
print(f"try f = {f2}: diagonal {f2[0][0]} + {f2[1][1]} = {f2[0][0] + f2[1][1]}, loop {loop(f2)}; basis (1, 2), (0, 1): "
      f"{c2[0]} + {c2[1]}; determinants 1 + {det2(f2)} - {dI(f2)} = {1 + det2(f2) - dI(f2)}")
print(f"try par = {par3}: super loop {par3.count(0)} - {par3.count(1)} = {loop(eye(5), par3)}; plain loop {loop(eye(5), par3, signed=False)}")
print(f"try g = {g2}: loop(f g) = {loop(mat(f, g2))}, loop(g f) = {loop(mat(g2, f))}, tr f x tr g = {r2 * loop(g2)}")
print("figure, schematic: snake wires x [60, 140, 220], cap top y 60, cup bottom y 220; "
      "loop wires x [440, 520], box f y 130 to 170, crossing y 80 to 120")
print("ALL CHECKS PASS")

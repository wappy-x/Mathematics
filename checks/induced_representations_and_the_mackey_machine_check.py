# Induced representations and the Mackey machine -- the check behind the card.
# Standard library only.  Part 1: the affine group x -> a x + b over F_5, order
# 20, built from pairs (a, b).  Part 2: the real ax + b group, by quadrature.
import cmath, math

P = 5
G = [(a, b) for a in range(1, P) for b in range(P)]          # x -> a x + b
N = [(1, b) for b in range(P)]                               # the translations
H = [(a, 0) for a in range(1, P)]                            # the stretches
w = lambda k: cmath.exp(2j * math.pi * (k % P) / P)          # 5th roots of 1
LOG2 = {1: 0, 2: 1, 4: 2, 3: 3}                              # 2 generates F_5^*

def mul(g, h):                         # do h first, then g
    return (g[0] * h[0] % P, (g[0] * h[1] + g[1]) % P)

def inv(g):
    a = next(c for c in range(1, P) if c * g[0] % P == 1)
    return (a, -a * g[1] % P)

def classes(group, mul, inv):          # conjugacy classes by brute force
    seen = []
    for g in group:
        c = sorted({mul(mul(x, g), inv(x)) for x in group})
        if c not in seen:
            seen.append(c)
    return sorted(seen)

def rep(g):                            # the induced 4-by-4 matrix: (pi f)(t) = w(t b) f(t a)
    a, b = g
    return [[w(t * b) if s == t * a % P else 0 for s in range(1, P)] for t in range(1, P)]

def matmul(x, y):
    return [[sum(x[i][k] * y[k][j] for k in range(4)) for j in range(4)] for i in range(4)]

def induce(K, psi, g):                 # Frobenius formula: (1/|K|) sum_x psi(x g x^-1)
    return sum(psi[mul(mul(x, g), inv(x))] for x in G if mul(mul(x, g), inv(x)) in K) / len(K)

def ip(chi1, chi2, group):             # <chi1, chi2> averaged over a group
    return sum(chi1(g) * chi2(g).conjugate() for g in group) / len(group)

def rnd(z):
    assert abs(z.imag) < 1e-9 and abs(z.real - round(z.real)) < 1e-9
    return round(z.real) + 0

cls = classes(G, mul, inv)
reps_ = [c[0] for c in cls]
print(f"affine group of F_5: order {len(G)}, {len(cls)} classes of sizes {[len(c) for c in cls]}")
print(f"class representatives (a, b): {reps_}")
homs = all(abs(matmul(rep(g), rep(h))[i][j] - rep(mul(g, h))[i][j]) < 1e-12
           for g in G for h in G for i in range(4) for j in range(4))
print(f"induced 4-by-4 matrices multiply like the group (400 products): {'yes' if homs else 'no'}")
trace = [rnd(sum(rep(g)[i][i] for i in range(4))) for g in reps_]
psi1 = {(1, b): w(b) for b in range(P)}
frob = [rnd(induce(N, psi1, g)) for g in reps_]
print(f"its character by traces:            {trace}")
print(f"its character by Frobenius formula: {frob}")
lams = [lambda g, k=k: 1j ** (k * LOG2[g[0]]) for k in range(4)]
pi_chi = lambda g: complex(sum(rep(g)[i][i] for i in range(4)))
irr = lams + [pi_chi]
gram = [[rnd(ip(x, y, G)) for y in irr] for x in irr]
print(f"inner products of the 5 characters: {gram}")
lhom = all(abs(l(mul(g, h)) - l(g) * l(h)) < 1e-12 for l in lams for g in G for h in G)
print(f"4 lifted characters multiply like the group (1600 products): {'yes' if lhom else 'no'}")
orbits = sorted({tuple(sorted({k * a % P for a in range(1, P)})) for k in range(P)})
stab = [sum(1 for a in range(1, P) if o[0] * a % P == o[0]) for o in orbits]
dims = [len(o) for o in orbits for _ in range(stab[orbits.index(o)])]
print(f"stretches acting on frequencies: orbits {[list(o) for o in orbits]}, stabilisers of sizes {stab}")
print(f"Mackey machine: dimensions {dims}; squares add to {sum(d * d for d in dims)}")
print(f"translations act in the 4-dim piece with frequencies {[t for t in range(1, P)]}")
for k in range(P):
    psik = {(1, b): w(k * b) for b in range(P)}
    lhs = [rnd(ip(lambda g: induce(N, psik, g), c, G)) for c in irr]
    rhs = [rnd(ip(lambda n: psik[n], c, N)) for c in irr]
    print(f"reciprocity from translations, frequency {k}: <Ind, chi> {lhs}  <psi, Res chi> {rhs}")
    assert lhs == rhs
triv = {h: 1 for h in H}
perm = [rnd(induce(H, triv, g)) for g in reps_]
fixed = [sum(1 for x in range(P) if (g[0] * x + g[1]) % P == x) for g in reps_]
lhs = [rnd(ip(lambda g: induce(H, triv, g), c, G)) for c in irr]
rhs = [rnd(ip(lambda h: 1, c, H)) for c in irr]
print(f"induced from the stretches, trivial: character {perm}, fixed points of x -> ax+b {fixed}")
print(f"reciprocity from the stretches: <Ind, chi> {lhs}  <1, Res chi> {rhs}")
print(f"usual mistake, dimension read as the subgroup's size: {len(N)} from the translations, not {trace[0]}; "
      f"{len(H)} from the stretches, not {perm[0]}")
psi0 = {n: 1 for n in N}
print(f"mistake 1, induce frequency 0 from translations: <chi, chi> = {rnd(ip(lambda g: induce(N, psi0, g), lambda g: induce(N, psi0, g), G))}, not 1")
print(f"mistake 2, one piece per orbit: {len(orbits)} pieces, squares 1 + 16 = {1 + 16}, not 20")
def hmul(g, h): return (g[0] + h[0]) % 3, (g[1] + h[1]) % 3, (g[2] + h[2] + g[0] * h[1]) % 3
def hinv(g): return (-g[0] % 3, -g[1] % 3, (-g[2] + g[0] * g[1]) % 3)
heis = [(x, y, z) for x in range(3) for y in range(3) for z in range(3)]
hcls = len(classes(heis, hmul, hinv))
print(f"mistake 3, Heisenberg mod 3 (centre has no complement): {hcls} classes, naive recipe gives 27")

def simpson(f, lo, hi, n):
    h = (hi - lo) / n
    return h / 3 * (f(lo) + f(hi) + sum((4 if i % 2 else 2) * f(lo + i * h) for i in range(1, n)))

f = lambda t: t * math.exp(-t)                               # a test signal on t > 0
norm = lambda a, n: simpson(lambda u: f(math.exp(u) * a) ** 2, -40.0, 5.0, n)   # dt/t, t = e^u
flat = lambda a: simpson(lambda u: f(math.exp(u) * a) ** 2 * math.exp(u), -40.0, 5.0, 4000)
print(f"real ax+b: |f|^2 in dt/t = {norm(1, 2000):.9f} (2000 steps), {norm(1, 4000):.9f} (4000 steps)")
print(f"|pi(2, 0.3) f|^2 in dt/t = {norm(2, 4000):.9f}")
print(f"mistake 4, measure dt instead: |f|^2 = {flat(1):.9f}, |pi(2, 0.3) f|^2 = {flat(2):.9f}")
a, b = 2.0, 0.1
cre = simpson(lambda u: math.cos(2 * math.pi * math.exp(u) * b) * f(math.exp(u) * a) * f(math.exp(u)), -40.0, 5.0, 4000)
cim = simpson(lambda u: math.sin(2 * math.pi * math.exp(u) * b) * f(math.exp(u) * a) * f(math.exp(u)), -40.0, 5.0, 4000)
closed = a / complex(1 + a, -2 * math.pi * b) ** 2
print(f"<pi({a:.1f}, {b:.1f}) f, f> by quadrature {cre:.9f} {cim:+.9f}i, closed form {closed.real:.9f} {closed.imag:+.9f}i")
def coeff_sq(al, be):                  # |<pi(a,b) f, f>|^2 da db / a^2, with a = tan(al), b = tan(be)
    q = (1 + math.tan(al)) ** 2 + 4 * math.pi ** 2 * math.tan(be) ** 2
    return 2 / (q * q * math.cos(al) ** 2 * math.cos(be) ** 2)
grid = lambda n: simpson(lambda al: simpson(lambda be: coeff_sq(al, be), 0.0, math.pi / 2, n), 0.0, math.pi / 2, n)
inv_sq = simpson(lambda u: f(math.exp(u)) ** 2 * math.exp(-u), -40.0, 5.0, 4000)
print(f"square-integrable coefficient: double integral {grid(200):.9f} (200 steps), {grid(400):.9f} (400 steps)")
print(f"product formula |f|^2 x int |f|^2/t^2 dt = {norm(1, 4000):.6f} x {inv_sq:.6f} = {norm(1, 4000) * inv_sq:.9f}")
z = (2j + 1) / (1j + 1)
print(f"house example: g = [[2, 1], [1, 1]] sends i to {z.real:.6f} {z.imag:+.6f}i; so does z -> {z.imag:.1f} z + {z.real:.1f}")

assert [len(c) for c in cls] == [1, 4, 5, 5, 5] and homs
assert trace == frob == [4, -1, 0, 0, 0]                              # two roads to the character
assert gram == [[int(i == j) for j in range(5)] for i in range(5)]    # orthonormal: all irreducible
assert lhom                                                          # the lifted maps are characters
assert trace[0] == len(G) // len(N) and perm[0] == len(G) // len(H)  # dimension = number of cosets
assert sorted(dims) == [1, 1, 1, 1, 4] and len(dims) == len(cls) and sum(d * d for d in dims) == len(G)
assert perm == fixed and lhs == rhs == [1, 0, 0, 0, 1] and hcls == 11
assert abs(norm(2, 4000) - 0.25) < 1e-9 and abs(flat(2) - 0.125) < 1e-9
assert abs(complex(cre, cim) - closed) < 1e-9
assert abs(grid(400) - norm(1, 4000) * inv_sq) < 1e-8 and abs(grid(400) - 0.125) < 1e-8
print("ALL CHECKS PASS")

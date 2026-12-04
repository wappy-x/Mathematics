# Bass-Serre trees -- the check behind the card.  Standard library only.
# SL(2, Z) acts on the Farey tree: one vertex for each Farey triangle (3
# neighbours) and one for each Farey edge (2 neighbours).  A fraction p/q is
# the whole-number pair (p, q) up to sign; 1/0 is infinity.  A matrix
# [[a, b], [c, d]] is the tuple (a, b, c, d) and sends p/q to (ap+bq)/(cp+dq).
from itertools import product
from math import gcd

def mul(g, h):
    a, b, c, d = g
    e, f, k, l = h
    return (a * e + b * k, a * f + b * l, c * e + d * k, c * f + d * l)

def inv(g): return (g[3], -g[1], -g[2], g[0])

def power(g, n):
    out = (1, 0, 0, 1)
    for _ in range(n):
        out = mul(out, g)
    return out

def frac(p, q):                                # lowest terms, bottom made >= 0
    k = gcd(p, q)
    p, q = p // k, q // k
    return (p, q) if q > 0 or (q == 0 and p > 0) else (-p, -q)

def vert(pts):                                 # a tree vertex: 2 or 3 fractions
    return tuple(sorted(frac(p, q) for p, q in pts))

def act(g, v):
    a, b, c, d = g
    return vert([(a * p + b * q, c * p + d * q) for p, q in v])

def nbrs(v):
    if len(v) == 3:                            # a triangle meets its 3 sides
        return [vert([v[i], v[j]]) for i, j in ((0, 1), (0, 2), (1, 2))]
    (p, q), (r, s) = v                         # a Farey edge lies in 2 triangles
    return [vert([v[0], v[1], (p + r, q + s)]), vert([v[0], v[1], (p - r, q - s)])]

def mob(g, z):                                 # g on a point z of the upper half-plane
    return (g[0] * z + g[1]) / (g[2] * z + g[3])

def name(v):
    return "{" + ", ".join("inf" if q == 0 else f"{p}" if q == 1 else f"{p}/{q}" for p, q in v) + "}"

I, S, T = (1, 0, 0, 1), (0, -1, 1, 0), (1, 1, 0, 1)
U, NEG, P = mul(S, T), (-1, 0, 0, -1), 2          # P: the prime of Gamma(P)
t0, e0, t1 = vert([(1, 0), (0, 1), (-1, 1)]), vert([(1, 0), (0, 1)]), vert([(1, 0), (0, 1), (1, 1)])
R, dist, queue = 10, {t0: 0}, [t0]             # road 1: breadth-first search
for v in queue:
    for w in nbrs(v) if dist[v] < R else []:
        if w not in dist:
            dist[w] = dist[v] + 1
            queue.append(w)
edges = {tuple(sorted((v, w))) for v in dist for w in nbrs(v) if w in dist}
layers, n = [1, 3], 3                          # road 2: count layers, no search
while len(layers) <= R:
    n = n * (1 if len(layers) % 2 == 0 else 2)
    layers.append(n)
print(f"ball of radius {R} round t0 = {name(t0)}: {len(dist)} vertices, {len(edges)} edges")
print(f"layer count 1 + 3 + 3 + 6 + 6 + ... = {sum(layers)}; edges = vertices - 1: {len(edges) == len(dist) - 1}")
box = [g for g in product(range(-3, 4), repeat=4) if g[0] * g[3] - g[1] * g[2] == 1]
stab_t = sorted(g for g in box if act(g, t0) == t0)
stab_e = sorted(g for g in box if act(g, e0) == e0)
print(f"SL(2, Z) matrices with entries -3..3: {len(box)}")
print(f"fixing t0: {len(stab_t)}; powers of U = ST = {U}: {sorted(power(U, k) for k in range(6)) == stab_t}")
print(f"fixing e0 = {name(e0)}: {len(stab_e)}; powers of S = {S}: {sorted(power(S, k) for k in range(4)) == stab_e}")
print(f"fixing both, the edge group: {sorted(set(stab_t) & set(stab_e))}")
print(f"U sends {name(e0)} -> {name(act(U, e0))} -> {name(act(power(U, 2), e0))}; U^3 = {power(U, 3)}")

def mover(v):                                  # some h in SL(2, Z) with h.base = v
    base = t0 if len(v) == 3 else e0
    for (p, q), (r, s), sg in product(v, v, (1, -1)):
        h = (p, sg * r, q, sg * s)
        if h[0] * h[3] - h[1] * h[2] == 1 and act(h, base) == v:
            return h

tv, ev = [v for v in dist if len(v) == 3], [v for v in dist if len(v) == 2]
orbits_ok = all(mover(v) for v in dist)
emover = {}
for e, t in (sorted(x, key=len) for x in edges):
    emover[(e, t)] = next(mul(mover(t), power(U, k)) for k in range(3) if act(mul(mover(t), power(U, k)), e0) == e)
print(f"T-vertices {len(tv)}, E-vertices {len(ev)}; each one h.t0 or h.e0: {orbits_ok}")
print(f"edges {len(emover)}, each h.(e0, t0): {len(emover) == len(edges)}; quotient = 2 vertices, 1 edge")
words = []                                     # normal forms U^a0 S U^a1 S ... S U^ak
for k in range(5):
    for ends in product(range(3), repeat=2 if k else 1):
        for mids in product((1, 2), repeat=max(k - 1, 0)):
            exps = (ends[0],) + mids + (ends[-1],) if k else ends
            g = power(U, exps[0])
            for a in exps[1:]:
                g = mul(mul(g, S), power(U, a))
            words.append((k, g))
mats = {g for _, g in words} | {mul(NEG, g) for _, g in words}
tree_ok = all(dist[act(g, t0)] == 2 * k for k, g in words)
print(f"normal forms with up to 4 S's: {len(words)}; with signs {2 * len(words)}, distinct matrices {len(mats)}")
print(f"tree distance d(t0, g.t0) = 2 x (number of S's) for every one: {tree_ok}")
inside = [g for g in box if g in mats]
print(f"box matrices that are +- a normal form: {len(inside)} of {len(box)}")
finite = {}
for g in box:
    order = next((n for n in range(1, 13) if power(g, n) == I), 0)
    if order:
        fixed = [v for v in dist if act(g, v) == v]
        h = mover(fixed[0])
        c = mul(mul(inv(h), g), h)
        finite.setdefault(order, []).append((g, fixed, c in stab_t + stab_e))
print(f"finite-order matrices in the box, by order: {[(o, len(finite[o])) for o in sorted(finite)]}")
fixed_ok = all(f and ok for o in finite for _, f, ok in finite[o])
print(f"each fixes a tree vertex and h^-1 g h lies in <U> or <S>: {fixed_ok}")
kinds = sorted({(o, len(f), len(f[0])) for o in (3, 4, 6) for _, f, _ in finite[o]})
print(f"(order, vertices fixed, fractions in that vertex): {kinds}")
g4 = (1, -2, 1, -1); print(f"example g = {g4}: order 4, fixes {name(act(T, e0))} = T.e0, T^-1 g T = {mul(mul(inv(T), g4), T)}")
labels = {len(b): set() for b in (t0, e0)}     # Gamma(P): matrices = I mod P
for v in dist:
    h = mover(v)
    labels[len(v)].add(frozenset(tuple(x % P for x in mul(h, m)) for m in (stab_t if len(v) == 3 else stab_e)))
glab = {frozenset(tuple(x % P for x in mul(h, m)) for m in (I, NEG)) for h in emover.values()}
red = lambda gs: {tuple(x % P for x in g) for g in gs}  # index of Gamma(P) in PSL(2, Z)
qv, qe, idx = len(labels[3]) + len(labels[2]), len(glab), len(red(box)) // len(red((I, NEG)))
torsion = [g for o in finite for g, _, _ in finite[o] if o > 2 and all(x % P == y for x, y in zip(g, I))]
print(f"Gamma({P}) quotient graph: {qv} vertices, {qe} edges, rank {qe - qv + 1}; torsion beyond -I: {len(torsion)}")
ov, ow, oe = len(stab_e) // 2, len(stab_t) // 2, len(set(stab_t) & set(stab_e)) // 2   # stabiliser orders modulo +-I
num, den = idx * (ow * oe + ov * oe - ov * ow), ov * ow * oe                  # idx x (1/ov + 1/ow - 1/oe)
print(f"Euler characteristic {idx} x (1/{ov} + 1/{ow} - 1/{oe}) = {num // den}, rank 1 - ({num // den}) = {1 - num // den}")
print(f"mistake 1, free product Z/4 * Z/6: S^2 = {power(S, 2)} and U^3 = {power(U, 3)} coincide")
flips = act(S, t0) == t1 and act(S, t1) == t0
print(f"mistake 2, triangles-only tree: S swaps t0 and t1 = {name(t1)}: {flips}; "
      f"S fixes a triangle: {any(act(S, v) == v for v in tv)}; S^4 = {power(S, 4)}")
tn = [dist[act(power(T, n), t0)] for n in range(1, 5)]
print(f"mistake 3, infinite <T>: d(t0, T^n.t0) for n = 1..4 = {tn}; fixes a vertex: {any(act(T, v) == v for v in dist)}")
om = complex(-0.5, 3 ** 0.5 / 2)               # fixed by U: the centre of t0
pts = [mob(U, om), mob(S, 1j), mob(S, om), mob(T, 1j)]           # + 0.0 clears a -0.0
print("figure, U.omega, S.i, S.omega, T.i = " + ", ".join(f"({z.real + 0.0:.6f},{z.imag:.6f})" for z in pts))
assert len(dist) == sum(layers) and len(edges) == len(dist) - 1      # a tree, two counts
assert stab_t == sorted(power(U, k) for k in range(6)) and len(stab_e) == 4 and orbits_ok
assert len(mats) == 2 * len(words) and tree_ok and len(inside) == len(box)
assert fixed_ok and sorted(finite) == [1, 2, 3, 4, 6] and kinds == [(3, 1, 3), (4, 1, 2), (6, 1, 3)] and not torsion and num % den == 0 and qe - qv + 1 == 1 - num // den
assert flips and tn == [2, 4, 6, 8] and power(S, 2) == power(U, 3) == NEG
print("ALL CHECKS PASS")

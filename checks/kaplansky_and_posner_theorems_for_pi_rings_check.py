# Kaplansky's and Posner's theorems -- the check behind the card.  Standard library only.  Exact integers, SplitMix64 inputs.
# Roads: random inputs vs a matrix-unit formula, quaternions vs complex 2 by 2 matrices, adjugate vs Cayley-Hamilton.
import itertools, math
M64, state = (1 << 64) - 1, 2026
def rnd():                                   # SplitMix64, mapped to -2..2
    global state
    state = (state + 0x9E3779B97F4A7C15) & M64
    z = ((state ^ (state >> 30)) * 0xBF58476D1CE4E5B9) & M64
    z = ((z ^ (z >> 27)) * 0x94D049BB133111EB) & M64
    return (z ^ (z >> 31)) % 5 - 2
def mm(a, b): return [[sum(a[i][k] * b[k][j] for k in range(len(b))) for j in range(len(b[0]))] for i in range(len(a))]
def ad(a, b): return [[x + y for x, y in zip(r, s)] for r, s in zip(a, b)]
def sc(c, a): return [[c * x for x in r] for r in a]
def eye(n): return [[int(i == j) for j in range(n)] for i in range(n)]
def E(n, i, j): return [[int((r, c) == (i - 1, j - 1)) for c in range(n)] for r in range(n)]
def rmat(n): return [[rnd() for _ in range(n)] for _ in range(n)]
def scal(a): return a[0][0] if a == sc(a[0][0], eye(len(a))) else None
def show(a): return "[" + ", ".join("[" + ", ".join(map(str, r)) + "]" for r in a) + "]"
def sign(p): return (-1) ** sum(p[i] > p[j] for i in range(len(p)) for j in range(i + 1, len(p)))
def s_k(xs, mul, add, neg):                  # standard polynomial: signed sum over orders
    tot = None
    for p in itertools.permutations(range(len(xs))):
        t = xs[p[0]]
        for i in p[1:]: t = mul(t, xs[i])
        t = t if sign(p) > 0 else neg(t)
        tot = t if tot is None else add(tot, t)
    return tot
def com(x, y): return ad(mm(x, y), sc(-1, mm(y, x)))
MAT = (mm, ad, lambda a: sc(-1, a))
print("1. The commutator square in M_2(Q)")
c = com(E(2, 1, 2), E(2, 2, 1))
print(f"[e12, e21] = {show(c)}, its square = {show(mm(c, c))}")
assert mm(c, c) == eye(2)
cs = [com(rmat(2), rmat(2)) for _ in range(200)]
vals = [scal(mm(q, q)) for q in cs]
assert vals == [q[1][0] * q[0][1] - q[0][0] * q[1][1] for q in cs]   # Cayley-Hamilton: -det
print(f"[x, y]^2 on 200 random pairs: {sum(v is not None for v in vals)} scalar, {sum(v != 0 for v in vals)} nonzero")
def G(n):                                    # Formanek's polynomial in t_1..t_(n+1)
    fac = [(0, i) for i in range(1, n)] + [(n, i) for i in range(1, n)]
    fac += [(i, j) for i in range(1, n) for j in range(i + 1, n)] * 2
    poly = {(0,) * (n + 1): 1}
    for a, b in fac:                         # multiply by (t_a - t_b)
        new = {}
        for e, cf in poly.items():
            for v, s in ((a, 1), (b, -1)):
                f = tuple(x + (k == v) for k, x in enumerate(e))
                new[f] = new.get(f, 0) + s * cf
        poly = {e: cf for e, cf in new.items() if cf}
    return poly
def g(X, Ys, poly):                          # sum over cyclic shifts of the Y's
    n = len(X); P, tot = [eye(n)], sc(0, eye(n))
    for _ in range(2 * n): P.append(mm(P[-1], X))
    for j in range(n):
        Y = Ys[j:] + Ys[:j]
        for e, cf in poly.items():
            m = P[e[0]]
            for y, k in zip(Y, e[1:]): m = mm(mm(m, y), P[k])
            tot = ad(tot, sc(cf, m))
    return tot
print("2. Formanek's central polynomial")
for n, trials, diag, cyc in ((2, 100, [1, 3], [(1, 2), (2, 1)]), (3, 20, [1, 2, 4], [(1, 2), (2, 3), (3, 1)])):
    poly = G(n); deg = sum(next(iter(poly))) + n
    vals = [scal(g(rmat(n), [rmat(n) for _ in range(n)], poly)) for _ in range(trials)]
    print(f"n = {n}: G has {len(poly)} terms, g has degree {deg}; {trials} random inputs: "
          f"{sum(v is not None for v in vals)} scalar, {sum(bool(v) for v in vals)} nonzero")
    X = [[diag[i] if i == j else 0 for j in range(n)] for i in range(n)]
    val = g(X, [E(n, i, j) for i, j in cyc], poly)
    disc = math.prod((diag[i] - diag[j]) ** 2 for i in range(n) for j in range(i + 1, n))
    print(f"  X = diag{tuple(diag)}, cycle of matrix units: g = {scal(val)} I, discriminant {disc}")
    assert deg == n * n and None not in vals and val == sc(disc, eye(n))
P2 = G(2)
print(f"g(e11, e12, e21) = {show(g(E(2, 1, 1), [E(2, 1, 2), E(2, 2, 1)], P2))}")
print("3. Kaplansky's bound")
def qm(a, b):                                # quaternion product, basis 1, i, j, k
    (a0, a1, a2, a3), (b0, b1, b2, b3) = a, b
    return (a0*b0 - a1*b1 - a2*b2 - a3*b3, a0*b1 + a1*b0 + a2*b3 - a3*b2,
            a0*b2 - a1*b3 + a2*b0 + a3*b1, a0*b3 + a1*b2 - a2*b1 + a3*b0)
QA = (qm, lambda a, b: tuple(x + y for x, y in zip(a, b)), lambda a: tuple(-x for x in a))
B = [tuple(int(i == j) for j in range(4)) for i in range(4)]
def cx(z): return [[z[0], -z[1]], [z[1], z[0]]]          # a + bi as a real 2 by 2 block
def phi(q):                                  # 1, i, j, k -> I, diag(i, -i), [[0,1],[-1,0]], [[0,i],[i,0]]
    z = [[(q[0], q[1]), (q[2], q[3])], [(-q[2], q[3]), (q[0], -q[1])]]
    return [[cx(z[r // 2][s // 2])[r % 2][s % 2] for s in range(4)] for r in range(4)]
hom = sum(phi(qm(x, y)) == mm(phi(x), phi(y)) for x in B for y in B)
tuples = [(a, b, c, d) for a in B for b in B for c in B for d in B]
nz_h = sum(any(s_k(t, *QA)) for t in tuples)
nz_m = sum(any(any(r) for r in s_k([phi(x) for x in t], *MAT)) for t in tuples)
print(f"complex matrices respect {hom} of {len(B) ** 2} basis products; s_4 on all 256 basis 4-tuples: {nz_h} nonzero, on the matrices: {nz_m}")
print(f"s_3(i, j, k) = {s_k(B[1:], *QA)[0]}")
def crows(us, xs): return [[qm(u, x)[t] - qm(x, u)[t] for x in xs] for u in us for t in range(4)]   # commuting with each u
rows, rc = crows((B[1], B[2]), B), crows(B[:2], B[:2])                   # rc: C = R + Ri inside H
def rank(m):                                 # fraction-free elimination on integers
    m, r = [row[:] for row in m], 0
    for col in range(len(m[0])):
        if (p := next((i for i in range(r, len(m)) if m[i][col]), None)) is None: continue
        m[r], m[p] = m[p], m[r]
        for i in range(len(m)):
            if i != r and m[i][col]: m[i] = [m[r][col] * x - m[i][col] * y for x, y in zip(m[i], m[r])]
        r += 1
    return r
print(f"centre of H: commuting with i and j has rank {rank(rows)}, so the centre has dimension {4 - rank(rows)}; "
      f"H has dimension {len(B) // (4 - rank(rows))} over it, the cap (4/2)^2 = {(4 // 2) ** 2}")
assert hom == 16 and nz_h == 0 and nz_m == 0 and s_k(B[1:], *QA) == (-6, 0, 0, 0) and rank(rows) == 3
print("4. Posner's fractions")
c6 = com(sc(6, E(2, 1, 2)), sc(6, E(2, 2, 1)))
g6 = g(sc(6, E(2, 1, 1)), [sc(6, E(2, 1, 2)), sc(6, E(2, 2, 1))], P2)
print(f"in 6M_2(Z): [6e12, 6e21]^2 = {scal(mm(c6, c6))} I, g(6e11, 6e12, 6e21) = {scal(g6)} I")
s = [[2, 1], [0, 3]]; det, tr = s[0][0] * s[1][1] - s[0][1] * s[1][0], s[0][0] + s[1][1]
adj = [[s[1][1], -s[0][1]], [-s[1][0], s[0][0]]]
print(f"s = {show(s)}: det {det}, adjugate {show(adj)}, s * adj = {scal(mm(s, adj))} I")
assert adj == ad(sc(tr, eye(2)), sc(-1, s)) and mm(s, adj) == sc(det, eye(2)) == mm(adj, s)
q, qb = (1, 1, 1, 1), (1, -1, -1, -1)
print(f"q = 1+i+j+k: q * conj(q) = {qm(q, qb)[0]}, conj(q) * q = {qm(qb, q)[0]}, as matrices {scal(mm(phi(q), phi(qb)))} I")
assert qm(q, qb) == qm(qb, q) == (4, 0, 0, 0) and mm(phi(q), phi(qb)) == sc(4, eye(4))
print("5. What breaks")
def gm(a, b):                                # Grassmann algebra on e1..e4, basis = bitmasks
    out = {}
    for (x, u), (y, v) in ((p, r) for p in a.items() for r in b.items() if not p[0] & r[0]):
        sg = (-1) ** sum(1 for i in range(4) for j in range(i) if x >> i & 1 and y >> j & 1)
        out[x | y] = out.get(x | y, 0) + sg * u * v
    return {k: v for k, v in out.items() if v}
def gs(a): return " + ".join({1: "", -1: "-"}.get(v, f"{v} ") + "e" + "e".join(str(i + 1) for i in range(4) if k >> i & 1) for k, v in sorted(a.items()))
GA = (gm, lambda a, b: {k: v for k in a.keys() | b.keys() if (v := a.get(k, 0) + b.get(k, 0))},
      lambda a: {k: -v for k, v in a.items()})
e, gc = [{1 << i: 1} for i in range(4)], lambda x, y: GA[1](gm(x, y), GA[2](gm(y, x)))
nz = sum(bool(gc(gc({a: 1}, {b: 1}), {c: 1})) for a in range(16) for b in range(16) for c in range(16))
print(f"Grassmann: [[x, y], z] nonzero on {nz} of 4096 basis triples; e1e2 = {gs(gm(e[0], e[1]))}, "
      f"e2e1 = {gs(gm(e[1], e[0]))}; s_4(e1, e2, e3, e4) = {gs(s_k(e, *GA))}")
assert nz == 0 and gm(e[1], e[0]) == {3: -1} and s_k(e, *GA) == {15: 24}
print(f"[x, y]^2 read as an identity: at (e12, e21) it gives {show(mm(c, c))}, not 0")
dC = rank(B[:2]); print(f"C over R: commuting with 1 and i has rank {rank(rc)}, so [x, y] vanishes; dimension {dC} over R "
                         f"exceeds (2/2)^2 = {(2 // 2) ** 2}; over its centre C, {dC // (dC - rank(rc))}")
e1, eI = E(3, 1, 1), ad(eye(3), sc(-1, E(3, 1, 1)))    # Z x M_2(Z) as block matrices diag(a, A): (1, 0) and (0, I)
ZB = [e1] + [E(3, i, j) for i in (2, 3) for j in (2, 3)]   # also a basis of the fractions Q x M_2(Q)
cen, pr = sum(all(mm(u, w) == mm(w, u) for u in (e1, eI)) for w in ZB), mm(e1, eI)
ideal = sum(mm(w, e1) == sc(w[0][0], e1) == mm(e1, w) for w in ZB)   # products with Q x 0 stay in Q x 0
print(f"Z x M_2(Z): (1, 0) and (0, I) commute with {cen} of {len(ZB)} basis elements; their product = ({pr[0][0]}, "
      f"{show([r[1:] for r in pr[1:]])}), not a domain; Q x 0 absorbs {ideal} of {len(ZB)}, a proper ideal of the fractions")
assert rank(rc) == 0 and dC == 2 and cen == ideal == 5 and pr == sc(0, eye(3)) and eI != sc(eI[0][0], e1)
print("ALL CHECKS PASS")

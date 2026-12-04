# Skew group rings and crossed products -- the check behind the card.  Nothing
# is imported.  C * G, for G = {1, c} acting on C by conjugation, is stored as
# four integers (x0, x1, x2, x3) = x0 + x1 i + x2 c + x3 ic.  The skew rule
# c z = conj(z) c and the twist c c = s give every product.

def gmul(p, q):                          # Gaussian integers as pairs
    return (p[0] * q[0] - p[1] * q[1], p[0] * q[1] + p[1] * q[0])

def gadd(p, q):
    return (p[0] + q[0], p[1] + q[1])

def conj(p):
    return (p[0], -p[1])

def skew(u, v, s=(1, 0)):                # road one: (a + b c)(a2 + b2 c), with c c = s
    a, b, a2, b2 = u[:2], u[2:], v[:2], v[2:]
    return gadd(gmul(a, a2), gmul(gmul(b, conj(b2)), s)) + gadd(gmul(a, b2), gmul(b, conj(a2)))

def image(u):                            # road two: the real 2 by 2 matrix of u acting on C
    x0, x1, x2, x3 = u                   # z -> (x0 + x1 i) z + (x2 + x3 i) conj(z)
    return ((x0 + x2, -x1 + x3), (x1 + x3, x0 - x2))

def mat(m, n):
    return tuple(tuple(sum(m[r][k] * n[k][c] for k in range(2)) for c in range(2)) for r in range(2))

def hamilton(p, q):                      # road two for the twist: Hamilton's table
    a0, a1, a2, a3 = p
    b0, b1, b2, b3 = q
    return (a0*b0 - a1*b1 - a2*b2 - a3*b3, a0*b1 + a1*b0 + a2*b3 - a3*b2,
            a0*b2 - a1*b3 + a2*b0 + a3*b1, a0*b3 + a1*b2 - a2*b1 + a3*b0)

def det(m):                              # exact determinant by cofactor expansion
    if len(m) == 1:
        return m[0][0]
    return sum((-1) ** j * m[0][j] * det([r[:j] + r[j + 1:] for r in m[1:]]) for j in range(len(m)))

def yn(claim):
    return "yes" if claim else "no"

ONE, I, C, IC, E2 = (1, 0, 0, 0), (0, 1, 0, 0), (0, 0, 1, 0), (0, 0, 0, 1), (1, 0, 1, 0)
basis, names, Z = [ONE, I, C, IC], ["1", "i", "c", "ic"], (0, 0, 0, 0)
R3 = (-1, 0, 1)
box = [(a, b, c, d) for a in R3 for b in R3 for c in R3 for d in R3 if (a, b, c, d) != Z]
print("C * G over R, basis 1, i, c, ic; rule c z = conj(z) c, c c = 1")
print(f"c i = {skew(C, I)}, -i c = {tuple(-x for x in skew(I, C))}, c c = {skew(C, C)}")
for u, n in zip(basis, names):
    print(f"phi({n}) = {[list(r) for r in image(u)]}")
hom = all(image(skew(u, v)) == mat(image(u), image(v)) for u in box for v in box)
d = det([[x for r in image(u) for x in r] for u in basis])
print(f"phi(u v) = phi(u) phi(v) for all {len(box) ** 2} pairs from the box: {yn(hom)}")
print(f"det of the 4 images as rows: {d}, so C * G = M_2(R)")
print(f"phi(1 + c) = {[list(r) for r in image(E2)]}; (1 + c)(1 - c) = {skew(E2, (1, 0, -1, 0))}")
zs = sum(1 for u in box for v in box if skew(u, v) == Z)
print(f"zero products among nonzero box pairs, C * G: {zs}")
S = (-1, 0)                              # the twist: c c = -1
tw = all(skew(u, v, S) == hamilton(u, v) for u in box for v in box)
zt = sum(1 for u in box for v in box if skew(u, v, S) == Z)
print(f"twisted by c c = -1: agrees with Hamilton's table on {len(box) ** 2} pairs: {yn(tw)}")
print(f"twisted: zero products among nonzero box pairs: {zt}; "
      f"(1 + i + c + ic)(1 - i - c - ic) = {skew((1, 1, 1, 1), (1, -1, -1, -1), S)}")
for s in (1, -1):
    sq = [skew((0, 0) + lam, (0, 0) + lam, (s, 0))[:2] for lam in [(1, 1), (2, 0), (1, 2)]]
    print(f"c c = {s}: rescaling c by 1 + i, 2, 1 + 2i gives squares {sq}")
B = (0, 1)                               # a cocycle that is not real: c c = i
lhs, rhs = skew(skew(C, C, B), C, B), skew(C, skew(C, C, B), B)
print(f"c c = i: (c c) c = {lhs}, c (c c) = {rhs}")
p = lambda u: (u[2], u[3], u[2], u[3])   # project a + b c onto C(1 + c) along C
p2 = lambda u: tuple(x + y for x, y in zip(p(u), skew(C, p(skew(C, u)))))   # 2 p'
print(f"2p' on the basis 1, i, c, ic: {[p2(u) for u in basis]}")
idem = all(p2(p2(u)) == tuple(2 * x for x in p2(u)) for u in box)
comm = all(p2(skew(g, u)) == skew(g, p2(u)) for g in (I, C) for u in box)
pcomm = all(p(skew(C, u)) == skew(C, p(u)) for u in box)
print(f"p' p' = p': {yn(idem)}; p' commutes with i and c: {yn(comm)}; p alone commutes with c: {yn(pcomm)}")
kern = [u for u in box if p2(u) == Z]
print(f"kernel of p' in the box: {len(kern)} elements, all a - a c: {yn(all(u[2:] == (-u[0], -u[1]) for u in kern))}")
print(f"(1 + c) z (1 + c) for z = 1, i, c, ic: {[skew(skew(E2, z), E2) for z in basis]}")

def ff(n, mod):                          # L = F_(2^n) = F_2[t]/(mod); sigma(x) = x^2
    def mul(a, b):
        r = 0
        for k in range(n):
            if b >> k & 1:
                r ^= a << k
        for k in range(2 * n - 2, n - 1, -1):
            if r >> k & 1:
                r ^= mod << (k - n)
        return r
    def frob(x, g):
        for _ in range(g):
            x = mul(x, x)
        return x
    q = 1 << n
    def act(co):                         # sum of a_g sigma^g, as its table of values on L
        out = []
        for x in range(q):
            y = 0
            for g, a in enumerate(co):
                y ^= mul(a, frob(x, g))
            out.append(y)
        return tuple(out)
    elems = [[]]
    for _ in range(n):
        elems = [e + [a] for e in elems for a in range(q)]
    tables = {act(e) for e in elems}
    lin = all(t[x ^ y] == t[x] ^ t[y] for t in tables for x in range(q) for y in range(q))
    mono = [(a, g) for g in range(n) for a in range(1, q)]     # a sigma^g
    def table(a, g):
        return act([a if k == g else 0 for k in range(n)])
    hom = all(table(mul(a, frob(b, g)), (g + h) % n) == tuple(table(a, g)[table(b, h)[x]] for x in range(q))
              for a, g in mono for b, h in mono)
    return len(elems), len(tables), 2 ** (n * n), lin, hom

fields = [ff(n, m) for n, m in [(2, 0b111), (3, 0b1011)]]
for n, (total, distinct, maps, lin, hom) in zip((2, 3), fields):
    print(f"F_{1 << n} * G, G cyclic of order {n}: {total} elements, {distinct} distinct maps, "
          f"{maps} F_2-linear maps; all linear: {yn(lin)}; product = composition: {yn(hom)}")
T2, N2 = ((0, 1), (1, 0)), (1, 1)        # t on F_2[G] in the basis 1, t; N = span(1 + t)
lines = [(a, b) for a in (0, 1) for b in (0, 1) if (a, b) != (0, 0)]   # over F_2 a line is one vector
comps = [v for v in lines if (v[0] * N2[1] - v[1] * N2[0]) % 2]        # independent of 1 + t
stable = [v for v in comps if tuple(sum(T2[r][k] * v[k] for k in range(2)) % 2 for r in range(2)) == v]
print(f"F_2[G], G of order 2 acting trivially: complements of span(1 + t): {len(comps)}, G-stable: {len(stable)}")
assert hom and d == -4 and zs > 0                                 # C * G = M_2(R), not a division ring
assert tw and zt == 0                                             # the twist is H, a division ring
assert lhs != rhs                                                 # a non-real cocycle breaks associativity
assert idem and comm and not pcomm and len(kern) == 8             # Maschke's averaging
assert all(f[1] == f[2] and f[3] and f[4] for f in fields)        # L * G = End_K(L), by counting
assert stable == [] and len(comps) == 2                           # Maschke fails when |G| = 0
print("ALL CHECKS PASS")

# Near-rings and near-fields -- the check behind the card.  Standard library only.
# Part 1: the 27 maps of the 3-hour clock Z/3, added pointwise and composed.
# Part 2: Dickson's near-field on the 9 elements a + bi of F_9, with i^2 = -1 = 2.
# Part 3: its 8 units against the quaternion group Q8, and its plane of order 9.
from itertools import permutations
P = range(3)
MAPS = [(a, b, c) for a in P for b in P for c in P]       # f = (f(0), f(1), f(2))
def add(f, g): return tuple((f[x] + g[x]) % 3 for x in P)
def comp(f, g): return tuple(f[g[x]] for x in P)           # fg: apply g, then f
def yn(claim): return "yes" if claim else "no"
ID, SQ = (0, 1, 2), (0, 1, 1)                              # x and x^2, wrapped at 3
two = add(ID, ID)
print(f"maps of Z/3: {len(MAPS)}; h = squaring, f = g = identity, at x = 1:")
print(f"  h(f + g)(1) = h({two[1]}) = {comp(SQ, two)[1]};  (hf + hg)(1) = 1 + 1 = {add(SQ, SQ)[1]}")
T = [(f, g, h) for f in MAPS for g in MAPS for h in MAPS]
right = sum(comp(add(f, g), h) == add(comp(f, h), comp(g, h)) for f, g, h in T)
left = sum(comp(h, add(f, g)) == add(comp(h, f), comp(h, g)) for f, g, h in T)
left_maps = [h for h in MAPS if all(comp(h, add(f, g)) == add(comp(h, f), comp(h, g))
                                    for f in MAPS for g in MAPS)]
additive = [h for h in MAPS if all(h[(x + y) % 3] == (h[x] + h[y]) % 3 for x in P for y in P)]
print(f"triples (f, g, h): {len(T)}; (f + g)h = fh + gh holds in {right}; h(f + g) = hf + hg in {left}")
print(f"maps h with h(f + g) = hf + hg always: {left_maps}; the additive maps: {additive}")
zero_sym = [f for f in MAPS if f[0] == 0]
consts = [f for f in MAPS if f[0] == f[1] == f[2]]
split = {add(f0, fc) for f0 in zero_sym for fc in consts}
moved = [f for f in MAPS if comp(f, (0, 0, 0)) != (0, 0, 0)]
print(f"zero-symmetric part M0: {len(zero_sym)} maps; constant part Mc: {len(consts)} maps; "
      f"distinct sums f0 + fc: {len(split)}")
print(f"maps with f.0 = 0 (the constant f(0)): {len(MAPS) - len(moved)}; with f.0 != 0: {len(moved)}")
AFF = sorted({(b, (a + b) % 3, (2 * a + b) % 3) for a in P for b in P})   # x -> sx + t
def slope(f): return (f[1] - f[0]) % 3
closed = all(add(f, g) in AFF and comp(f, g) in AFF for f in AFF for g in AFF)
hom = all(slope(add(f, g)) == (slope(f) + slope(g)) % 3 and
          slope(comp(f, g)) == slope(f) * slope(g) % 3 for f in AFF for g in AFF)
kernel = [f for f in AFF if slope(f) == 0]
lin = [f for f in AFF if f[0] == 0]
def is_ideal(I):
    return (all(add(i, j) in I for i in I for j in I) and all(comp(i, n) in I for i in I for n in AFF)
            and all(add(comp(n, add(m, i)), tuple(-v % 3 for v in comp(n, m))) in I
                    for n in AFF for m in AFF for i in I))
print(f"affine maps x -> sx + t: {len(AFF)}; closed under + and composition: {yn(closed)}")
print(f"slope s is a homomorphism onto the ring Z/3: {yn(hom)}; its kernel: {kernel}")
print(f"kernel passes the ideal tests: {yn(is_ideal(kernel))}; the maps x -> sx pass: {yn(is_ideal(lin))}")
def fmul(u, v):                                            # u = a + 3b stands for a + bi
    a, b, c, d = u % 3, u // 3, v % 3, v // 3
    return (a * c - b * d) % 3 + 3 * ((a * d + b * c) % 3)
def fadd(u, v): return (u % 3 + v % 3) % 3 + 3 * ((u // 3 + v // 3) % 3)
def name(u):
    a, b = u % 3, u // 3
    s = ["", "i", "2i"][b]
    return str(a) if b == 0 else s if a == 0 else f"{a}+{s}"
F, NZ = range(9), range(1, 9)
SQUARES = sorted({fmul(x, x) for x in NZ})
def frob(u): return fmul(u, fmul(u, u))                    # u^3, the Frobenius map
def pow5(u): return fmul(frob(u), fmul(u, u))              # u^5: multiplicative, not additive
def dick(u, v, twist=frob, on_square=False):               # Dickson's product u o v
    if v == 0: return 0
    return fmul(twist(u), v) if (v in SQUARES) == on_square else fmul(u, v)
def counts(mul):
    T9 = [(a, b, c) for a in F for b in F for c in F]
    asc = sum(mul(mul(a, b), c) == mul(a, mul(b, c)) for a, b, c in T9)
    rd = sum(mul(fadd(a, b), c) == fadd(mul(a, c), mul(b, c)) for a, b, c in T9)
    ld = sum(mul(a, fadd(b, c)) == fadd(mul(a, b), mul(a, c)) for a, b, c in T9)
    return asc, rd, ld
print(f"F_9: nonzero squares {[name(s) for s in SQUARES]}; Frobenius a^3 sends i to {name(frob(3))}")
print(f"i o (1 + i) = {name(dick(3, 4))};  i o 1 + i o i = {name(fadd(dick(3, 1), dick(3, 3)))}")
asc, rd, ld = counts(dick)
coupled = all((dick(b, c) in SQUARES) == ((b in SQUARES) == (c in SQUARES)) for b in NZ for c in NZ)
print(f"of 729 triples: associative {asc}, right distributive {rd}, left distributive {ld}")
print(f"a o b is a square exactly when a, b are both squares or both not: {yn(coupled)}")
print(f"F_9's own product: associative, right, left = {counts(fmul)}")
def order(x, mul):
    k, y = 1, x
    while y != 1 and k < 9: y, k = mul(y, x), k + 1    # 9 marks no return to 1
    return k
ords = [order(x, dick) for x in NZ]
noncomm = sum(dick(x, y) != dick(y, x) for x in NZ for y in NZ)
inv_ok = all(any(dick(x, y) == 1 == dick(y, x) for y in NZ) for x in NZ)
print(f"units {[name(x) for x in NZ]}")
print(f"  orders in the near-field {ords}; in the field F_9 {[order(x, fmul) for x in NZ]}")
print(f"every unit has a two-sided inverse: {yn(inv_ok)}; ordered pairs that do not commute: {noncomm}")
print(f"(1+i) o i = {name(dick(4, 3))}, i o (1+i) = {name(dick(3, 4))}, 2 o (1+2i) = {name(dick(2, 7))}")
Q = [(1, 0, 0, 0), (-1, 0, 0, 0), (0, 1, 0, 0), (0, -1, 0, 0),
     (0, 0, 1, 0), (0, 0, -1, 0), (0, 0, 0, 1), (0, 0, 0, -1)]
def qmul(p, q):
    a, b, c, d = p; e, f, g, h = q
    return (a*e - b*f - c*g - d*h, a*f + b*e + c*h - d*g, a*g - b*h + c*e + d*f, a*h + b*g - c*f + d*e)
def table(xs, mul): return [[xs.index(mul(x, y)) for y in xs] for x in xs]
tU, tQ, tF = table(list(NZ), dick), table(Q, qmul), table(list(NZ), fmul)
def isos(t1, t2): return sum(all(p[t1[x][y]] == t2[p[x]][p[y]] for x in range(8) for y in range(8))
                             for p in permutations(range(8)))
print(f"bijections onto Q8 = 1, -1, i, -i, j, -j, k, -k keeping products: near-field {isos(tU, tQ)}, "
      f"field F_9 {isos(tF, tQ)}")
wrong_side, fifth = counts(lambda u, v: dick(u, v, on_square=True)), counts(lambda u, v: dick(u, v, pow5))
print(f"twist on the squares instead: {wrong_side}; twist a^5 instead of a^3: {fifth}")
def plane(mul):                                            # point x + 9y; lines y = x o m + b, x = c
    lines = [frozenset(x + 9 * fadd(mul(x, m), b) for x in F) for m in F for b in F]
    lines += [frozenset(c + 9 * y for y in F) for c in F]
    cls = {L: k // 9 for k, L in enumerate(lines)}         # slope m = 0..8, or 9 for vertical
    pairs = {}
    for L in lines:
        for p in L:
            for q in L:
                if p != q: pairs[p, q] = pairs.get((p, q), 0) + 1
    line = {pq: L for L in lines for pq in [(p, q) for p in L for q in L if p != q]}
    thru = {(p, cls[L]): L for L in lines for p in L}
    def desargues(A, B, C, A2):                            # centre O = (0, 0); returns B', C', ok
        B2, = thru[A2, cls[line[A, B]]] & line[0, B]
        C2, = thru[A2, cls[line[A, C]]] & line[0, C]
        return B2, C2, cls[line[B, C]] == cls[line[B2, C2]]
    star = [L for L in lines if 0 in L]                    # the 10 lines through O
    tests = [desargues(A, B, C, A2)[2] for s in range(10) for t in range(s + 1, 10)
             for u in range(t + 1, 10) for A in star[s] - {0} for B in star[t] - {0}
             for C in star[u] - {0} for A2 in star[s] - {0, A}]
    return len(lines), len(pairs) // 2, set(pairs.values()), len(tests), tests.count(False), desargues
nL, nP, mult, nT, bad, des = plane(dick)
fL, fP, fmult, fT, fbad, fdes = plane(fmul)
def pt(p): return f"({name(p % 9)}, {name(p // 9)})"
B2, C2, ok = des(1, 9, 4 + 9, 3)                           # A = (1, 0), B = (0, 1), C = (1+i, 1), A' = (i, 0)
print(f"near-field plane: 81 points, {nL} lines, {nP} pairs of points, each on {mult} line(s)")
print(f"Desargues at O = (0, 0): {nT} configurations, {bad} fail; over the field F_9: {fbad} of {fT} fail")
print(f"A = (1, 0), B = (0, 1), C = (1+i, 1), A' = (i, 0) -> B' = {pt(B2)}, C' = {pt(C2)}; "
      f"BC parallel to B'C': {yn(ok)}; over F_9 C' = {pt(fdes(1, 9, 13, 3)[1])}")
def primes(n): return [p for p in range(2, n + 1) if n % p == 0 and all(p % d for d in range(2, p))]
dickson = sorted(q ** n for q in range(2, 11) if len(primes(q)) == 1 for n in range(2, 7)
                 if q ** n < 100 and all((q - 1) % p == 0 for p in primes(n)) and (n % 4 or (q - 1) % 4 == 0))
print(f"orders below 100 of Dickson near-fields that are not fields: {dickson}")
print("the seven exceptional near-fields (Zassenhaus 1935), orders: 5^2, 11^2, 7^2, 23^2, 11^2, 29^2, 59^2")
assert right == len(T) and left < right and left_maps == additive        # two roads to the 3 maps
assert len(split) == len(zero_sym) * len(consts) == len(MAPS) and len(moved) == 18
assert closed and hom and kernel == consts and is_ideal(kernel) and not is_ideal(lin)
assert (asc, rd) == (729, 729) and ld < 729 and coupled and counts(fmul) == (729, 729, 729)
assert inv_ok and sorted(ords) == [1, 2, 4, 4, 4, 4, 4, 4] and 8 in [order(x, fmul) for x in NZ]
assert isos(tU, tQ) == 24 and isos(tF, tQ) == 0 and noncomm == 24      # Q8, against |Aut Q8| = 24
assert wrong_side[0] < 729 and fifth[1] < 729
assert (nL, nP, mult) == (90, 3240, {1}) and fbad == 0 < bad and not ok
assert dickson == [9, 25, 49, 64, 81]
print("ALL CHECKS PASS")

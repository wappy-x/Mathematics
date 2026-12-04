# Noetherian rings and Hopkins-Levitzki -- the check behind the card.  Standard library only.
# Part 1: R = [[Z, Q], [0, Q]] in exact fractions, one side at a time.  Part 2: every one-sided
# ideal of T_2(F_2), T_2(F_3), T_3(F_2), listed, against the Hopkins-Levitzki layer count.
# Part 3: leading coefficients of a left ideal of T_2(F_2)[x], two roads.  Part 4: what breaks.
from fractions import Fraction as Fr
from math import gcd, lcm

def tmul(p, q):                                  # [[a, b], [0, c]] times [[a', b'], [0, c']]
    return (p[0] * q[0], p[0] * q[1] + p[1] * q[2], p[2] * q[2])
def in_zspan(q, g):                              # is q in the subgroup gZ of Q?
    return (q / g).denominator == 1
def show(v):
    return "(" + ", ".join(str(x) for x in v) + ")"
def yn(claim):
    return "yes" if claim else "no"

print("Part 1: R = [[Z, Q], [0, Q]], written (a, b, c), a in Z, b and c in Q")
strict = [not in_zspan(Fr(1, 2 ** (k + 1)), Fr(1, 2 ** k)) and in_zspan(Fr(1, 2 ** k), Fr(1, 2 ** (k + 1)))
          for k in range(1, 7)]
print(f"left chain I_1 < I_2 < ... < I_7, corners (1/2)Z ... (1/128)Z, every step strict: {yn(all(strict))}")
r, g3, half, third = (3, Fr(5, 7), Fr(-2, 9)), (0, Fr(1, 8), 0), (0, Fr(1, 2), 0), (0, 0, Fr(1, 3))
print(f"left multiple stays in I_3: {show(r)} * {show(g3)} = {show(tmul(r, g3))}")
side = tmul(half, third)
print(f"right multiple leaves I_1: {show(half)} * {show(third)} = {show(side)}, "
      f"in (1/2)Z: {yn(in_zspan(side[1], Fr(1, 2)))}")
reach = tmul((0, Fr(3, 7), 0), (0, 0, c := Fr(5, 11) / Fr(3, 7)))
print(f"right ideal from 3/7 reaches 5/11: (0, 3/7, 0) * (0, 0, {c}) = {show(reach)}")
fr = [Fr(1, 2), Fr(3, 4), Fr(5, 6)]
D = lcm(*(q.denominator for q in fr))
gen = Fr(gcd(*(nums := [int(q * D) for q in fr])), D)
print(f"Z-span of 1/2, 3/4, 5/6: over {D} they are {nums}, gcd {gcd(*nums)}, so the span is ({gen})Z; 5/6 - 3/4 = {fr[2] - fr[1]}")
print(f"1/{2 * D} in that span: {yn(in_zspan(Fr(1, 2 * D), gen))}")
assert all(strict) and tmul(r, g3) == (0, Fr(3, 8), 0) and not in_zspan(side[1], Fr(1, 2))
assert reach == (0, Fr(5, 11), 0) and gen == fr[2] - fr[1] == Fr(1, 12)
def ring(n, p):                                  # T_n(F_p): entries (i, j) with i <= j
    pos = [(i, j) for i in range(n) for j in range(i, n)]
    def mul(x, y):
        return tuple(sum(x[pos.index((i, k))] * y[pos.index((k, j))] for k in range(i, j + 1)) % p
                     for (i, j) in pos)
    return pos, mul, [tuple(int(q == s) for q in pos) for s in pos]
def span(vs, p, m):                              # every F_p-combination of the vectors vs
    cur = {tuple([0] * m)}
    for v in vs:
        cur = {tuple((x + c * y) % p for x, y in zip(w, v)) for w in cur for c in range(p)}
    return frozenset(cur)
def ideals(n, p, left):                          # grow ideals one element at a time
    pos, mul, basis = ring(n, p)
    def close(gens):
        return span([mul(b, s) if left else mul(s, b) for b in basis for s in gens], p, len(pos))
    elems, seen, todo = span(basis, p, len(pos)), {close([])}, [close([])]
    while todo:
        I = todo.pop()
        for e in elems - I:
            K = close(list(I) + [e])
            if K not in seen:
                seen.add(K)
                todo.append(K)
    return sorted(seen, key=len), mul, pos
def longest(ids):                                # longest strict chain 0 < ... < whole ring
    best = {}
    for I in ids:
        best[I] = max([best[K] + 1 for K in best if K < I], default=0)
    return best[ids[-1]]

print("Part 2: T_n(F_p), every one-sided ideal listed")
for n, p in [(2, 2), (2, 3), (3, 2)]:
    (L, mul, pos), Rt = ideals(n, p, True), ideals(n, p, False)[0]
    J = frozenset(x for x in L[-1] if all(x[pos.index((i, i))] == 0 for i in range(n)))
    def nilpotent(x):
        y = x
        for _ in range(n - 1):
            y = mul(y, x)
        return not any(y)
    nil = [[I for I in side if all(nilpotent(x) for x in I)] for side in (L, Rt)]
    Jk, layers = L[-1], []
    while len(Jk) > 1:                           # T, J, J^2, ... and the size of each step
        nxt = span([mul(a, b) for a in Jk for b in J], p, len(pos))
        layers.append(next(k for k in range(9) if p ** k * len(nxt) == len(Jk)))
        Jk = nxt
    chains, inside = (longest(L), longest(Rt)), nil[0] + nil[1] == [I for I in L + Rt if I <= J]
    print(f"T_{n}(F_{p}): {len(L)} left ideals, {len(Rt)} right ideals; longest chain {chains[0]} left, {chains[1]} right")
    print(f"  layers T/J, J/J^2, ...: {layers}, sum {sum(layers)}; J^{len(layers)} = 0; nil ideals "
          f"{len(nil[0])} left, {len(nil[1])} right, exactly those inside J: {yn(inside)}")
    assert chains[0] == chains[1] == sum(layers) == n * (n + 1) // 2 and inside
def pmul(a, b):                                  # polynomials over F_2 as bit masks
    out = 0
    while b:
        out, a, b = out ^ (a if b & 1 else 0), a << 1, b >> 1
    return out
def pstr(m):                                     # a mask written out, lowest power first
    terms = ["1" if d == 0 else "x" if d == 1 else f"x^{d}" for d in range(m.bit_length()) if m >> d & 1]
    return " + ".join(terms) or "0"
def tpoly(p, q):
    return (pmul(p[0], q[0]), pmul(p[0], q[1]) ^ pmul(p[1], q[2]), pmul(p[2], q[2]))

f, g, X, Dg = (1, 2, 0), (0, 0, 4), (2, 0, 2), 8  # f = E11 + E12 x, g = E22 x^2, x times the identity
print("Part 3: left ideal of T_2(F_2)[x] generated by f = E11 + E12 x and g = E22 x^2")
w = tuple(a ^ b for a, b in zip(tpoly(X, f), tpoly((0, 1, 0), g)))
print(f"x f - E12 g: entries (u, v, w) = ({pstr(w[0])}, {pstr(w[1])}, {pstr(w[2])}), so E11 x lies in the ideal")
rows = []                                        # road 1: echelon form of all r x^i f, r x^i g
for b in [(1, 0, 0), (0, 1, 0), (0, 0, 1)]:
    for h, dg in [(f, 1), (g, 2)]:
        for i in range(Dg - dg + 1):
            t = tpoly(tpoly(b, (1 << i, 0, 1 << i)), h)
            v = sum(((t[e] >> d) & 1) << (3 * d + e) for d in range(Dg + 1) for e in range(3))
            for row in rows:
                v = min(v, v ^ row)
            if v:
                rows.append(v)
span_dims = [sum(1 for row in rows if row.bit_length() <= 3 * (n + 1)) for n in range(4)]
def member(u, v, w_):                            # road 2: x^2 divides w and v - x u
    return w_ & 3 == 0 and (v ^ pmul(2, u)) & 3 == 0
enum_dims = [sum(member(t & (1 << n + 1) - 1, (t >> n + 1) & (1 << n + 1) - 1, t >> 2 * n + 2)
                 for t in range(1 << 3 * n + 3)).bit_length() - 1 for n in range(4)]
lead = [enum_dims[0]] + [enum_dims[n] - enum_dims[n - 1] for n in range(1, 4)]
print(f"dim of degree <= n part, n = 0..3: spans {span_dims}; divisibility test {enum_dims}")
print(f"dim of leading coefficients L_0, L_1, L_2, L_3: {lead}")
assert w == (2, 0, 0) and span_dims == enum_dims and lead == [0, 2, 3, 3]
print("Part 4: what breaks")
print(f"Z: 2Z > 4Z > ... > 64Z, each strict: {yn(zstep := all(2 ** k % 2 ** (k + 1) != 0 for k in range(1, 6)))}")
assert zstep                                     # 2^k is not a multiple of 2^(k+1): each step is strict
def bmul(P, Q):                                  # F_2[x_1, x_2, ...] / (x_i^2); a monomial is a bit set
    out = set()
    for s in P:
        for t in Q:
            if not s & t:
                out ^= {s | t}
    return out
fpoly, prod = {0b10, 0b100, 0b1010, 0b110100}, {0}   # f = x1 + x2 + x1x3 + x2x4x5
for i in range(1, 7):
    prod = bmul(prod, {1 << i})
print(f"f = x1 + x2 + x1x3 + x2x4x5: f^2 has {len(bmul(fpoly, fpoly))} terms; x1x2x3x4x5x6 has {len(prod)}")
def m2(A, B):                                    # 2 by 2 matrices as (a, b, c, d) = [[a, b], [c, d]]
    return (A[0] * B[0] + A[1] * B[2], A[0] * B[1] + A[1] * B[3], A[2] * B[0] + A[3] * B[2], A[2] * B[1] + A[3] * B[3])
def mat(A):
    return f"[[{A[0]}, {A[1]}], [{A[2]}, {A[3]}]]"
E12, E21, S = (0, 1, 0, 0), (0, 0, 1, 0), (0, 1, 1, 0)
print(f"M_2(Q): E12^2 = {mat(m2(E12, E12))}, (E12 + E21)^2 = {mat(m2(S, S))}, E21 E12 = {mat(m2(E21, E12))}")
assert not bmul(fpoly, fpoly) and len(prod) == 1 and m2(S, S) == (1, 0, 0, 1)
print("ALL CHECKS PASS")

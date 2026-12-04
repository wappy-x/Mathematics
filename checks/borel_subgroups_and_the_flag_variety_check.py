# Borel subgroups and the flag variety -- the check behind the card.  Standard
# library only.  Matrices over F_p are tuples of rows.  A vector is coded as one
# integer (its base-p digits), and a subspace as a bitmask of the vectors in it.
# A full flag is the tuple of its proper subspaces: (line, plane) when n = 3.
from itertools import permutations, product

def code(v, p): return sum(c * p ** i for i, c in enumerate(v))
def decode(x, n, p): return tuple(x // p ** i % p for i in range(n))
def apply(A, v, p): return tuple(sum(a * b for a, b in zip(row, v)) % p for row in A)
def mul(A, B, p):
    return tuple(tuple(sum(A[i][k] * B[k][j] for k in range(len(A))) % p
                       for j in range(len(A))) for i in range(len(A)))
def det(A, p):                                  # Laplace expansion along the top row
    if len(A) == 1: return A[0][0] % p
    return sum((-1) ** j * A[0][j] * det([r[:j] + r[j + 1:] for r in A[1:]], p)
               for j in range(len(A))) % p
def group(n, p):                                # every invertible n x n matrix over F_p
    mats = (tuple(tuple(e[i * n:(i + 1) * n]) for i in range(n)) for e in product(range(p), repeat=n * n))
    return [M for M in mats if det(M, p)]
def upper(G): return [M for M in G if all(M[i][j] == 0 for i in range(len(M)) for j in range(i))]
def inv(A, p):                                  # A has finite order, so a power of A undoes it
    X = A
    while mul(X, A, p) != tuple(tuple(int(i == j) for j in range(len(A))) for i in range(len(A))):
        X = mul(X, A, p)
    return X
def span(gens, n, p):
    s = {(0,) * n}
    for g in gens: s = {tuple((a + c * b) % p for a, b in zip(x, g)) for x in s for c in range(p)}
    return sum(1 << code(x, p) for x in s)
def members(mask, n, p): return [decode(i, n, p) for i in range(p ** n) if mask >> i & 1]
def flags(n, p):                                # road two: build every chain of subspaces
    out = set()
    def grow(gens):
        if len(gens) == n - 1:
            out.add(tuple(span(gens[:k + 1], n, p) for k in range(n - 1))); return
        S = span(gens, n, p)
        for v in product(range(p), repeat=n):
            if not S >> code(v, p) & 1: grow(gens + [v])
    grow([]); return sorted(out)
def move(A, f, n, p): return tuple(sum(1 << code(apply(A, v, p), p) for v in members(m, n, p)) for m in f)
def fixed(H, F, n, p): return [f for f in F if all(move(h, f, n, p) == f for h in H)]
def orbits(H, F, n, p): return sorted(len(o) for o in {frozenset(move(h, f, n, p) for h in H) for f in F})
def vs(m, n, p): return "(" + ", ".join(str(c) for c in m) + ")"
def ls(A): return str([list(r) for r in A])

G2, F2 = group(3, 2), flags(3, 2)                # GL_3(F_2) and its flags
B2 = upper(G2)
std = (span([(1, 0, 0)], 3, 2), span([(1, 0, 0), (0, 1, 0)], 3, 2))
pts = [v for v in product(range(2), repeat=3) if any(v)]
incident = sum(1 for x in pts for y in pts if sum(a * b for a, b in zip(x, y)) % 2 == 0)
orbit = {move(g, std, 3, 2) for g in G2}
stab = [g for g in G2 if move(g, std, 3, 2) == std]
poly = [1, 2, 2, 1]                              # (1 + q)(1 + q + q^2), coefficients by hand
print("field F_2, n = 3")
print(f"|GL_3(F_2)| by enumeration = {len(G2)}; |B(F_2)| upper triangular = {len(B2)}")
print(f"road 1, quotient: {len(G2)} / {len(B2)} = {len(G2) // len(B2)}")
print(f"road 2, flags listed one by one: {len({f[0] for f in F2})} lines x {len({f[1] for f in F2 if f[0] == std[0]})} planes each = {len(F2)}")
print(f"road 3, point count (1 + 2)(1 + 2 + 4) = {sum(c * 2 ** i for i, c in enumerate(poly))}")
print(f"road 4, incident pairs in P^2 x P^2, x0y0 + x1y1 + x2y2 = 0: {incident}")
print(f"road 5, orbit of the standard flag: {len(orbit)} flags; stabiliser = B: {'yes' if sorted(stab) == sorted(B2) else 'no'}")
print(f"dimension: {3 * 3} - {3 * 4 // 2} = {3 * 3 - 3 * 4 // 2}; count over F_q = 1 + 2q + 2q^2 + q^3, top power q^{len(poly) - 1}")
G3, F3 = group(3, 3), flags(3, 3)
B3 = upper(G3)
print(f"field F_3: |GL_3| = {len(G3)}; |B| = {len(B3)}; {len(G3)} / {len(B3)} = {len(G3) // len(B3)}; "
      f"flags listed = {len(F3)}; (1 + 3)(1 + 3 + 9) = {sum(c * 3 ** i for i, c in enumerate(poly))}")
conj = {frozenset(mul(mul(g, b, 2), inv(g, 2), 2) for b in B2) for g in G2}
norm = [g for g in G2 if {mul(mul(g, b, 2), inv(g, 2), 2) for b in B2} == set(B2)]
stabs = {frozenset(g for g in G2 if move(g, f, 3, 2) == f) for f in F2}
print(f"conjugates g B g^-1: {len(conj)} distinct; g with g B g^-1 = B: {len(norm)}")
print(f"the 21 flag stabilisers are exactly those conjugates: {'yes' if stabs == conj else 'no'}")
borb = orbits(B2, F2, 3, 2)
inversions = sorted(2 ** sum(w[i] > w[j] for i in range(3) for j in range(i + 1, 3)) for w in permutations(range(3)))
print(f"B(F_2)-orbits on the flags: sizes {borb}; fixed flags: {len(fixed(B2, F2, 3, 2))}")
print(f"2 to the inversions of the 6 orderings of 3: {inversions}")
borb3, dim = orbits(B3, F3, 3, 3), 3 * 3 - 3 * 4 // 2  # largest B-orbit: the big cell, an affine space
d2, d3 = (next(d for d in range(10) if q ** d == max(o)) for q, o in ((2, borb), (3, borb3)))
print(f"largest B-orbit, the big cell: {max(borb)} = 2^{d2} over F_2, {max(borb3)} = 3^{d3} over F_3; dimension {dim}")
print(f"flag count mod 2 = {len(F2) % 2}; mod 3 over F_3 = {len(F3) % 3}")
T3 = [M for M in B3 if all(M[i][j] == 0 for i in range(3) for j in range(3) if i != j)]
print(f"torus T(F_3) = diagonal, {len(T3)} elements: fixed flags {len(fixed(T3, F3, 3, 3))}; orderings of 3 = {len(list(permutations(range(3))))}")
Q = [g for g in G2 if move(g, std, 3, 2)[0] == std[0]]
print(f"parabolic Q = stabiliser of the line <e1>: |Q(F_2)| = {len(Q)}; {len(G2)} / {len(Q)} = {len(G2) // len(Q)}; points of P^2(F_2) = {len(pts)}")
G22, L3 = group(2, 3), flags(2, 3)
B22, s = upper(G22), ((0, 1), (1, 0))
BsB = {mul(mul(a, s, 3), b, 3) for a in B22 for b in B22}
print(f"house example GL_2(F_3): {len(G22)} / {len(B22)} = {len(L3)} lines; B-orbits {orbits(B22, L3, 2, 3)}; "
      f"|B| + |BsB| = {len(B22)} + {len(BsB)} = {len(B22) + len(BsB)}")
g = ((1, 1, 0), (0, 1, 1), (1, 1, 1))            # the disguise, hidden from the search below
H = [mul(mul(g, u, 2), inv(g, 2), 2) for u in B2]
fx = fixed(H, F2, 3, 2)
line, plane = fx[0]
v1 = members(line, 3, 2)[1]
v2 = next(v for v in members(plane, 3, 2) if not line >> code(v, 2) & 1)
v3 = next(v for v in product(range(2), repeat=3) if not plane >> code(v, 2) & 1)
Pm = tuple(tuple(c[i] for c in (v1, v2, v3)) for i in range(3))
tri = [mul(mul(inv(Pm, 2), h, 2), Pm, 2) for h in H]
print(f"Lie-Kolchin: H = g B g^-1 with g = {ls(g)}, {len(H)} elements, given as a list")
print(f"H-fixed flags: {len(fx)}; line through {vs(v1, 3, 2)}, plane spanned by {vs(v1, 3, 2)} and {vs(v2, 3, 2)}")
print(f"new basis P = {ls(Pm)}; P^-1 h P upper triangular for all {len(H)}: {'yes' if all(t in B2 for t in tri) else 'no'}")
L2 = flags(2, 2)
print(f"break 1, GL_2(F_2): {len(group(2, 2))} elements, solvable, not connected; fixed lines {len(fixed(group(2, 2), L2, 2, 2))} of {len(L2)}")
tr = ((1, 1), (0, 1))
print(f"break 2, x -> x + 1 on A^1(F_3): fixed points {sum(1 for x in range(3) if (x + 1) % 3 == x)}; "
      f"on P^1(F_3): {len(fixed([tr], L3, 2, 3))}, the point at infinity")
R = ((0, 2), (1, 0))
print(f"break 3, rotation {ls(R)} over F_3, x^2 + 1 has {sum(1 for x in range(3) if (x * x + 1) % 3 == 0)} roots: fixed lines {len(fixed([R], L3, 2, 3))} of {len(L3)}")
print(f"break 3, rotation (3/5, 4/5) over the reals: x^2 - (6/5)x + 1 has discriminant {6 * 6 - 4 * 25}/25")
print(f"mistake 4, lines times planes: {len({f[0] for f in F2})} x {len({f[1] for f in F2})} = {len({f[0] for f in F2}) * len({f[1] for f in F2})}, not 21")
T2 = [M for M in B2 if all(M[i][j] == 0 for i in range(3) for j in range(3) if i != j)]
print(f"mistake 5, dividing by the torus: {len(G2)} / {len(T2)} = {len(G2) // len(T2)}, and 9 - 3 = 6")
assert len(G2) // len(B2) == len(F2) == incident == len(orbit) == sum(c * 2 ** i for i, c in enumerate(poly)) == 21
assert sorted(stab) == sorted(B2) and stabs == conj and len(norm) == len(B2)
assert len(G3) // len(B3) == len(F3) == 52 and len(G3) % len(B3) == 0
assert borb == inversions and len(fixed(T3, F3, 3, 3)) == 6 and d2 == d3 == dim
assert len(fx) == 1 and all(t in B2 for t in tri) and len(G2) // len(Q) == len(pts)
assert len(B22) + len(BsB) == len(G22) and orbits(B22, L3, 2, 3) == [1, 3]
assert len(fixed(group(2, 2), L2, 2, 2)) == 0 and len(fixed([R], L3, 2, 3)) == 0 and len(fixed([tr], L3, 2, 3)) == 1
print("ALL CHECKS PASS")

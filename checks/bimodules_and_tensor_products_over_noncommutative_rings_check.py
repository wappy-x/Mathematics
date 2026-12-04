# Bimodules and tensor products over a noncommutative ring -- the check behind
# the card.  Nothing is imported.  The ring is M_2(Q), the 2 by 2 rational
# matrices: rows are a right module, columns a left module.  Every dimension is
# 4 or 4n minus a rank, found by exact whole-number row reduction written here.

def mul(a, b):                     # product of two 2 by 2 matrices
    return [[a[i][0] * b[0][j] + a[i][1] * b[1][j] for j in range(2)] for i in range(2)]

def row_times(w, a):               # the right action: row vector times matrix
    return [w[0] * a[0][j] + w[1] * a[1][j] for j in range(2)]

def mat_times(a, v):               # the left action: matrix times column vector
    return [a[i][0] * v[0] + a[i][1] * v[1] for i in range(2)]

def dot(w, v):
    return w[0] * v[0] + w[1] * v[1]

def gcd(a, b):
    while b:
        a, b = b, a % b
    return a

def rank(rows):                    # fraction-free elimination: exact over Q
    m, r = [list(x) for x in rows if any(x)], 0
    for c in range(len(m[0]) if m else 0):
        piv = next((i for i in range(r, len(m)) if m[i][c] != 0), None)
        if piv is None:
            continue
        m[r], m[piv] = m[piv], m[r]
        for i in range(len(m)):
            if i != r and m[i][c] != 0:
                f, p = m[i][c], m[r][c]
                m[i] = [p * x - f * y for x, y in zip(m[i], m[r])]
                g = 0
                for x in m[i]:
                    g = gcd(g, abs(x))
                m[i] = [x // g for x in m[i]] if g > 1 else m[i]
        r += 1
    return r

def E(i, j):                       # the matrix with one 1, in row i, column j
    return [[1 if (r, c) == (i, j) else 0 for c in range(2)] for r in range(2)]

def tens(w, v):                    # w (x) v in the basis e_i (x) f_j: 4 numbers
    return [w[i] * v[j] for i in range(2) for j in range(2)]

BASIS = [[1, 0], [0, 1]]
RINGS = [("M_2(Q), all 2 by 2", [E(0, 0), E(0, 1), E(1, 0), E(1, 1)]),
         ("T, upper triangular", [E(0, 0), E(0, 1), E(1, 1)]),
         ("D, diagonal", [E(0, 0), E(1, 1)]), ("Q, scalars only", [[[1, 0], [0, 1]]])]

def relations(ring):               # road one: (wA) (x) v - w (x) (Av), basis w, v, A
    return [[x - y for x, y in zip(tens(row_times(w, a), v), tens(w, mat_times(a, v)))]
            for a in ring for w in BASIS for v in BASIS]

def commutant_dim(ring):           # road two: balanced forms w B v, so AB = BA
    eqs = []                       # unknown B[k][l]; one equation per A and entry (i, j)
    for a in ring:
        for i in range(2):
            for j in range(2):
                eqs.append([mul(a, E(k, l))[i][j] - mul(E(k, l), a)[i][j]
                            for k in range(2) for l in range(2)])
    return 4 - rank(eqs)

def in_span(rels, x):
    return rank(rels + [x]) == rank(rels)

def yn(claim):
    return "yes" if claim else "no"

def hom_left(ring, n):             # balanced maps rows x columns -> Q^n
    eqs = [[row_times(w, a)[i] * v[j] - w[i] * mat_times(a, v)[j] if kk == k else 0
            for kk in range(n) for i in range(2) for j in range(2)]
           for a in ring for w in BASIS for v in BASIS for k in range(n)]
    return 4 * n - rank(eqs)

def hom_right(ring, n):            # T: columns -> Hom_Q(rows, Q^n), T(Av) = A.T(v)
    eqs = []                       # unknown T[l][k][d]: entry (k, d) of T(f_l); A.F = F A^T
    for a in ring:
        for j in range(2):
            for k in range(n):
                for c in range(2):
                    eqs.append([(a[l][j] if (kk, d) == (k, c) else 0) - (a[c][d] if (l, kk) == (j, k) else 0)
                                for l in range(2) for kk in range(n) for d in range(2)])
    return 4 * n - rank(eqs)

w, v, A, B = [1, 2], [3, 4], [[1, 1], [0, 1]], [[1, 0], [1, 1]]
mat2 = RINGS[0][1]
rels = relations(mat2)
move = [[1, 2], [0, 0]]
slid = mat_times(move, v)
diff = [x - 11 * y for x, y in zip(tens(w, v), tens([1, 0], [1, 0]))]
outer = [[v[i] * w[j] for j in range(2)] for i in range(2)]
ts, tt = [1, 0, 2], [2, 1, 0]                       # (1 2) and (1 3) on the points 0, 1, 2
st, tsx = [ts[tt[x]] + 1 for x in range(3)], [tt[ts[x]] + 1 for x in range(3)]
wab, wba = row_times(row_times(w, A), B), row_times(row_times(w, B), A)
at, bt = [[A[j][i] for j in range(2)] for i in range(2)], [[B[j][i] for j in range(2)] for i in range(2)]
print(f"row w = {w}, column v = {v}, A = {A}, B = {B}")
print(f"right action, w then A then B: {wab}; w then B then A: {wba}")
print(f"transpose to the left: B^T (A^T w^T) = {mat_times(bt, mat_times(at, w))}, the row {wab} stood up")
print(f"group algebra Q[S_3]: (1 2)(1 3) sends 1, 2, 3 to {st}; (1 3)(1 2) to {tsx}")
print(f"w = (1, 0) A' with A' = {move}: {yn(row_times([1, 0], move) == w)}")
print(f"slide A' across: A' v = {slid}, so w (x) v = (1, 0) (x) {slid} = 11 (1, 0) (x) (1, 0)")
print(f"that difference lies in the relations: {yn(in_span(rels, diff))}; dot product w.v = {dot(w, v)}")
print(f"(1, 0) (x) (0, 1) is zero over M_2(Q): {yn(in_span(rels, tens([1, 0], [0, 1])))}; "
      f"over Q: {yn(in_span(relations(RINGS[3][1]), tens([1, 0], [0, 1])))}")
print(f"columns (x)_Q rows: v (x) w -> {outer}, trace {outer[0][0] + outer[1][1]}; "
      f"span of the four basis products has dimension {rank([tens(p, q) for p in BASIS for q in BASIS])}")
print("ring R                 relations rank  dim rows (x)_R cols  commutant dim")
dims = []
for name, ring in RINGS:
    rk, cd = rank(relations(ring)), commutant_dim(ring)
    dims.append((4 - rk, cd))
    print(f"{name:<22} {rk:>15} {4 - rk:>20} {cd:>14}")
adj = [(n, hom_left(mat2, n), hom_right(mat2, n)) for n in range(1, 4)]
for n, left, right in adj:
    print(f"N = Q^{n}: Hom_Q(rows (x)_R cols, N) dim {left}; Hom_R(cols, Hom_Q(rows, N)) dim {right}")
av = mat_times(A, v)
print(f"partner of the dot product: f_v(w) = {dot(w, v)}; w A = {row_times(w, A)}, f_v(w A) = {dot(row_times(w, A), v)}, "
      f"f_(Av)(w) = {dot(w, av)} with A v = {av}")
print(f"mistake 1, right action read as left: (AB).w = {wab} but A.(B.w) = {wba}")
print(f"mistake 2, tensoring over Q: dim rows (x)_Q cols = {dims[3][0]}, not {dims[0][0]}")
print(f"mistake 3, Hom over Q not M_2(Q) on the right, N = Q^3: dim {hom_right(RINGS[3][1], 3)}, not {adj[2][2]}")
assert all(a == b for a, b in dims) and [a for a, _ in dims] == [1, 1, 2, 4]   # two roads
assert in_span(rels, diff) and dot(w, v) == 11 and slid == [11, 0]              # slide = dot
assert not in_span(relations(RINGS[3][1]), tens([1, 0], [0, 1]))
assert all(left == right == n for n, left, right in adj)                       # adjunction
assert wab != wba and dot(row_times(w, A), v) == dot(w, av) == 15
print("ALL CHECKS PASS")

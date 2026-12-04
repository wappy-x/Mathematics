# Quivers and path algebras -- the check behind the card.  Nothing is imported.  Field: the rationals Q,
# worked exactly by integer row reduction.  Paths are written right to left: "ba" means arrow a first, then b.
def rank(rows):                                     # exact rank over Q
    m, rk = [r[:] for r in rows], 0
    for c in range(len(m[0]) if m else 0):
        piv = next((i for i in range(rk, len(m)) if m[i][c]), None)
        if piv is not None:
            m[rk], m[piv] = m[piv], m[rk]
            for i in range(len(m)):
                if i != rk and m[i][c]:
                    f, g = m[i][c], m[rk][c]
                    m[i] = [g * x - f * y for x, y in zip(m[i], m[rk])]
            rk += 1
    return rk

def mul(A, B): return [[sum(A[i][k] * B[k][j] for k in range(len(B))) for j in range(len(B[0]))] for i in range(len(A))]
def end(p, arr): return arr[p[1][-1]][1] if p[1] else p[0]          # a path is (start vertex, arrows in order walked)
def times(q, p, arr): return (p[0], p[1] + q[1]) if end(p, arr) == q[0] else None   # q * p = first p, then q; None is zero
def euler(d, e, arr): return sum(x * y for x, y in zip(d, e)) - sum(d[s] * e[t] for s, t in arr)

def paths(n, arr, top):                             # road one: grow paths an arrow at a time
    level, out = [(i, ()) for i in range(n)], []
    for _ in range(top + 1):
        out += level
        level = [(s, w + (k,)) for s, w in level for k, (u, v) in enumerate(arr) if u == end((s, w), arr)]
    return out

def walks(n, arr, top):                             # road two: add up the entries of I + A + ... + A^top
    A = [[arr.count((i, j)) for j in range(n)] for i in range(n)]
    P, total = [[int(i == j) for j in range(n)] for i in range(n)], 0
    for _ in range(top + 1):
        total, P = total + sum(map(sum, P)), mul(P, A)
    return total, P, A

def rep(n, arr, B, d, maps):                        # a representation, and the action of each path on V
    off, N = [sum(d[:i]) for i in range(n)], sum(d)
    def act(p):
        X = [[int(i == j and off[p[0]] <= i < off[p[0]] + d[p[0]]) for j in range(N)] for i in range(N)]
        for k in p[1]:
            s, t = arr[k]
            Y = [[maps[k][r - off[t]][c - off[s]] if off[t] <= r < off[t] + d[t] and off[s] <= c < off[s] + d[s]
                  else 0 for c in range(N)] for r in range(N)]
            X = mul(Y, X)
        return X
    return d, maps, {p: act(p) for p in B}

def hom_module(M, N, B):                            # road one to Hom: F with F p = p F for every path p
    m, n = sum(M[0]), sum(N[0])                     # unknown F[R][K] is entry R * m + K
    eqs = [[M[2][p][K][c] * (R == r) - N[2][p][r][R] * (K == c) for R in range(n) for K in range(m)]
           for p in B for r in range(n) for c in range(m)]
    return n * m - rank(eqs)

def delta(M, N, arr):                               # road two: (phi_i) -> phi_t M_a - N_a phi_s
    d, e = M[0], N[0]
    keys = [(v, R, K) for v in range(len(d)) for R in range(e[v]) for K in range(d[v])]
    rows = [[(M[1][k][K][c] if v == t and R == r else 0) - (N[1][k][r][R] if v == s and K == c else 0)
             for v, R, K in keys] for k, (s, t) in enumerate(arr) for r in range(e[t]) for c in range(d[s])]
    rk = rank(rows) if rows and keys else 0
    return len(keys) - rk, len(rows) - rk           # dim Hom, dim Ext^1

def ext_der(M, N, B, arr):                          # road three to Ext^1: derivations D(qp) = q D(p) + D(q) p,
    n, m = sum(N[0]), sum(M[0])                     # less the inner ones p F - F p; unknown D(p)[R][K]
    eqs = [[((p, R, K) == (times(q, w, arr), r, c)) - (p == w and K == c) * N[2][q][r][R] - (p == q and R == r) * M[2][w][K][c]
            for p in B for R in range(n) for K in range(m)] for q in B for w in B for r in range(n) for c in range(m)]
    return len(B) * n * m - rank(eqs) - (n * m - hom_module(M, N, B))

Q3, K2, L1, A2 = [(0, 1), (1, 2)], [(0, 1), (0, 1)], [(0, 0)], [(0, 1)]
B3, a, b = paths(3, Q3, 5), (0, (0,)), (1, (1,))
nm = lambda p: "".join("ab"[k] for k in reversed(p[1])) or f"e{p[0] + 1}" if p else "0"
total, cube, A = walks(3, Q3, 2)
C = [[sum(1 for p in B3 if p[0] == i and end(p, Q3) == j) for j in range(3)] for i in range(3)]
IA = [[int(i == j) - A[i][j] for j in range(3)] for i in range(3)]
unit = {p: [[int((r, c) == (end(p, Q3), p[0])) for c in range(3)] for r in range(3)] for p in B3}
prods = [(q, p, times(q, p, Q3)) for q in B3 for p in B3]
hits = sum(mul(unit[q], unit[p]) == (unit[r] if r else [[0] * 3] * 3) for q, p, r in prods)
spots = sorted((end(p, Q3) + 1, p[0] + 1) for p in B3)
print(f"paths of 1->2->3 by length {[sum(len(p[1]) == L for p in B3) for L in range(3)]}, total {len(B3)}; by adjacency powers {walks(3, Q3, 5)[0]}")
print(f"b*a = {nm(times(b, a, Q3))}, a*b = {nm(times(a, b, Q3))}, a*e1 = {nm(times(a, (0, ()), Q3))}, e1*a = {nm(times((0, ()), a, Q3))}")
print(f"path i->j as matrix unit E_ji: products agree {hits} of {len(prods)}; (row, column) spots {spots}")
print(f"Kronecker 1=>2: {len(paths(2, K2, 5))} paths, {walks(2, K2, 5)[0]} by adjacency powers")
print(f"one loop: paths up to length 5: {len(paths(1, L1, 5))}, up to 10: {walks(1, L1, 10)[0]}; A^10 = {walks(1, L1, 9)[1]}")
print(f"1->2->3: A^3 = {cube}; path counts C = {C}; C(I - A) = {mul(C, IA)}")
iv = lambda i, j: [int(i <= v <= j) for v in range(3)]
six = [rep(3, Q3, B3, d, [[[1] * d[s] for _ in range(d[t])] for s, t in Q3]) for d in (iv(0, 0), iv(1, 1), iv(2, 2), iv(0, 1), iv(1, 2), iv(0, 2))]
lab = ["".join(map(str, X[0])) for X in six]
axioms = sum(mul(X[2][q], X[2][p]) == (X[2][r] if r else [[0] * sum(X[0])] * sum(X[0])) for X in six for q, p, r in prods)
print(f"module axioms (qp) m = q (p m) on the six indecomposables: {axioms} of {6 * len(prods)}")
HE = {(i, j): delta(six[i], six[j], Q3) for i in range(6) for j in range(6)}
print("dim Hom(M, N) / dim Ext^1(M, N), row M, column N:  " + "  ".join(lab))
for i in range(6):
    print(f"  {lab[i]}:  " + "  ".join(f"{HE[(i, j)][0]}/{HE[(i, j)][1]}" for j in range(6)))
agree = sum(hom_module(six[i], six[j], B3) == HE[(i, j)][0] for i in range(6) for j in range(6))
ED = {(i, j): ext_der(six[i], six[j], B3, Q3) for i in range(6) for j in range(6)}   # Ext^1 by derivations
dext, eul = sum(ED[k] == HE[k][1] for k in HE), sum(euler(six[i][0], six[j][0], Q3) == hom_module(six[i], six[j], B3) - ED[(i, j)] for i, j in HE)
P, I = ["".join(map(str, r)) for r in C], ["".join(str(C[r][c]) for r in range(3)) for c in range(3)]
print(f"P_i, paths starting at i: {' '.join(P)}; I_i, paths ending at i: {' '.join(I)}")
yoneda = sum(hom_module(six[lab.index(P[i])], X, B3) == X[0][i] and hom_module(X, six[lab.index(I[i])], B3) == X[0][i]
             for i in range(3) for X in six)
print(f"Hom by module maps = Hom by vertex maps: {agree} of 36; Hom(P_i, M) = M_i = Hom(M, I_i): {yoneda} of 18\n"
      f"Ext^1 by derivations = Ext^1 by delta: {dext} of 36; Hom - Ext^1 by derivations = Euler form: {eul} of 36")
proj, inj = all(HE[(lab.index(x), j)][1] == 0 for x in P for j in range(6)), all(HE[(j, lab.index(x))][1] == 0 for x in I for j in range(6))
print(f"Ext^1(P_i, N) = 0 for all N: {'yes' if proj else 'no'}; Ext^1(M, I_i) = 0 for all M: {'yes' if inj else 'no'}; End dims {[HE[(i, i)][0] for i in range(6)]}")
std = []
for X in six:
    d, off = X[0], [sum(X[0][:i]) for i in range(3)]
    U = [(k, p, m) for k, (s, t) in enumerate(Q3) for p in B3 if p[0] == t for m in range(d[s])]
    W = [(p, m) for p in B3 for m in range(d[p[0]])]
    g = [[0] * len(U) for _ in W]
    for col, (k, p, m) in enumerate(U):
        g[W.index((times(p, (Q3[k][0], (k,)), Q3), m))][col] += 1        # p a (x) m
        for x in range(d[Q3[k][1]]):
            g[W.index((p, x))][col] -= X[1][k][x][m]                   # minus p (x) a m
    f = [[X[2][p][r][off[p[0]] + m] for p, m in W] for r in range(sum(d))]
    std.append((len(U), len(W), sum(d), rank(g), rank(f), mul(f, g) == [[0] * len(U) for _ in f]))
print("standard resolution, dims U -> W -> M and ranks of g, f:\n  " + "; ".join(f"{l}: {u}->{w}->{m}, {rg},{rf}" for l, (u, w, m, rg, rf, z) in zip(lab, std)))
B2 = paths(2, A2, 3)
S1, S2 = rep(2, A2, B2, [1, 0], [[]]), rep(2, A2, B2, [0, 1], [[[]]])
P1, split = rep(2, A2, B2, [1, 1], [[[1]]]), rep(2, A2, B2, [1, 1], [[[0]]])
KS1, KS2 = rep(2, K2, [], [1, 0], [[], []]), rep(2, K2, [], [0, 1], [[[]], [[]]])
print(f"1->2: <(1,0),(0,1)> = {euler((1, 0), (0, 1), A2)}, Ext^1(S1, S2) = {delta(S1, S2, A2)[1]}; End of 11 with map 1: {hom_module(P1, P1, B2)}, with map 0: {hom_module(split, split, B2)}")
print(f"Kronecker: <(1,0),(0,1)> = {euler((1, 0), (0, 1), K2)}, Ext^1(S1, S2) = {delta(KS1, KS2, K2)[1]}")
cl = rep(3, Q3, B3, [3, 2, 1], [[[1, 1, 0], [0, 0, 1]], [[1, 1]]])
r12, r23, r13 = rank(cl[1][0]), rank(cl[1][1]), rank(mul(cl[1][1], cl[1][0]))
bars = [3 - r12, 2 - r23 - r12 + r13, 1 - r23, r12 - r13, r23 - r13, r13]
additive = sum(delta(cl, X, Q3)[0] == sum(bars[i] * HE[(i, j)][0] for i in range(6)) for j, X in enumerate(six))
print(f"clusters 3 -> 2 -> 1: ranks {r12}, {r23}, {r13}; bars {' '.join(f'{l}:{m}' for l, m in zip(lab, bars))}; Hom(M, X) additive {additive} of 6")
print(f"mistake, Euler arrows reversed: <S1,S2> = {euler((1, 0), (0, 1), [(1, 0)])}, <S2,S1> = {euler((0, 1), (1, 0), [(1, 0)])}; true Ext^1 {delta(S1, S2, A2)[1]} and {delta(S2, S1, A2)[1]}")
print(f"mistake, paths ending at i as projectives: {' '.join(I)}; Ext^1(100, 010) = {HE[(0, 1)][1]}")
Bb = [p for p in B3 if p[1] != (0, 1)]                # the relation ba = 0 removes the path ba
gb = [[int(times(p, a, Q3) == q) for p in Bb if p[0] == 1] for q in Bb if q[0] == 0]
print(f"mistake, relation ba = 0: dim {len(Bb)}; S1: U = {len(gb[0])}, W = {len(gb)}, rank g = {rank(gb)}, not injective")
assert total == len(B3) == 6 and walks(2, K2, 5)[0] == len(paths(2, K2, 5)) == 4   # two roads to path counts
assert hits == 36 and spots == [(r, c) for r in range(1, 4) for c in range(1, r + 1)]   # lower triangular
assert mul(C, IA) == [[int(i == j) for j in range(3)] for i in range(3)] and cube == [[0] * 3] * 3
assert axioms == 216 and agree == 36 and yoneda == 18 and dext == eul == 36   # module side = representation side
assert proj and inj and P == ["111", "011", "001"] and I == ["100", "110", "111"]
assert all(rg == u and rf == m and u + m == w and z for u, w, m, rg, rf, z in std)   # heredity
assert delta(S1, S2, A2)[1] == 1 and hom_module(P1, P1, B2) == 1 < hom_module(split, split, B2)
assert delta(KS1, KS2, K2)[1] == 2 and bars == [1, 0, 0, 1, 0, 1] and additive == 6 and rank(gb) < len(gb[0])
print("ALL CHECKS PASS")

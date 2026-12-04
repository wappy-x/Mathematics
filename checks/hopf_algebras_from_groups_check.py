# Hopf algebras from groups -- the check behind the card.  Nothing is imported.  Field Q; group-likes
# also over F_5 and F_7.  H = [names, M, u, C, eps, S]: M[i][j][l] is e_l in e_i e_j, u the unit, C[i][j][k]
# is e_j (x) e_k in Delta e_i, eps[i] the counit, S[i][l] is e_l in S(e_i).  Roads: every axiom on every
# basis element; the antipode found again as the only solution of a linear system; S^2 against
# conjugation by g; k^G built from functions, checked dual to k[G]; group-likes by search, against characters.
P = 1_000_000_007
zeros = lambda *d: [zeros(*d[1:]) for _ in range(d[0])] if len(d) > 1 else [0] * d[0]
eye = lambda n: [[int(i == j) for j in range(n)] for i in range(n)]
def group(el, op, names):                  # k[G]: Delta g = g (x) g, eps g = 1, S g = g^-1
    n, ix = len(el), {g: i for i, g in enumerate(el)}
    M, C, S = zeros(n, n, n), zeros(n, n, n), zeros(n, n)
    one = next(i for i in range(n) if all(op(el[i], h) == h for h in el))
    for i in range(n):
        C[i][i][i] = 1
        S[i][next(j for j in range(n) if op(el[i], el[j]) == el[one])] = 1
        for j in range(n):
            M[i][j][ix[op(el[i], el[j])]] = 1
    return [names, M, eye(n)[one], C, [1] * n, S]
def functions(el, op, names):              # k^G: d_x d_y = [x = y] d_x, Delta d_x = sum over yz = x of d_y (x) d_z
    n, e = len(el), next(x for x in el if all(op(x, h) == h for h in el))
    M = [[[int(x == y == z) for z in range(n)] for y in range(n)] for x in range(n)]
    C = [[[int(op(el[y], el[z]) == el[x]) for z in range(n)] for y in range(n)] for x in range(n)]
    return [names, M, [1] * n, C, [int(x == e) for x in el], [[int(op(x, y) == e) for y in el] for x in el]]
def tmul(H, T, U):                         # product in H (x) H, dense n by n
    R, M = range(len(H[0])), H[1]
    return [[sum(T[p][q] * U[s][t] * M[p][s][a] * M[q][t][b] for p in R for q in R for s in R for t in R if T[p][q] * U[s][t])
             for b in R] for a in R]
def conv(H, F, G, i):                      # sum F(h1) G(h2) for h = e_i, F and G given on the basis
    R, M, C = range(len(H[0])), H[1], H[3]
    return [sum(C[i][j][k] * F[j][p] * G[k][q] * M[p][q][l] for j in R for k in R for p in R for q in R if C[i][j][k]) for l in R]
def fails(H):                              # failed basis identities: the axioms, then S's three properties
    N, M, u, C, e, S = H
    R, I, ax, th = range(len(N)), eye(len(N)), 0, 0
    for i in R:
        ax += [sum(u[p] * M[p][i][l] for p in R) for l in R] != I[i] or [sum(u[p] * M[i][p][l] for p in R) for l in R] != I[i]
        ax += [sum(C[i][j][k] * e[k] for k in R) for j in R] != I[i] or [sum(C[i][j][k] * e[j] for j in R) for k in R] != I[i]
        ax += conv(H, S, I, i) != [e[i] * x for x in u] or conv(H, I, S, i) != [e[i] * x for x in u]
        th += sum(S[i][p] * e[p] for p in R) != e[i]
        for j in R:
            ax += [[sum(M[i][j][p] * C[p][a][b] for p in R) for b in R] for a in R] != tmul(H, C[i], C[j])
            ax += sum(M[i][j][p] * e[p] for p in R) != e[i] * e[j]
            th += [sum(M[i][j][p] * S[p][l] for p in R) for l in R] != [sum(S[j][p] * S[i][q] * M[p][q][l] for p in R for q in R) for l in R]
            for k in R:
                for l in R:
                    ax += sum(M[i][j][p] * M[p][k][l] for p in R) != sum(M[j][k][p] * M[i][p][l] for p in R)
                    ax += sum(C[i][p][l] * C[p][j][k] for p in R) != sum(C[i][j][p] * C[p][k][l] for p in R)
    ax += [[sum(u[p] * C[p][a][b] for p in R) for b in R] for a in R] != [[x * y for y in u] for x in u] or sum(u[p] * e[p] for p in R) != 1
    th += [sum(u[p] * S[p][l] for p in R) for l in R] != u
    return ax, th
def compose(A, B, mod):                    # the linear map "A, then B", entries reduced mod `mod`
    return [[sum(A[i][p] * B[p][l] for p in range(len(A))) % mod for l in range(len(A))] for i in range(len(A))]
def order(H, mod=P):
    T, k = H[5], 1
    while compose(eye(len(T)), T, mod) != eye(len(T)) and k < 99:   # 99 stands for 'no finite order found'
        T, k = compose(T, H[5], mod), k + 1
    return k
def solve_antipode(H):                     # unknowns S[j][p]; equations sum S(h1) h2 = eps(h) 1, solved mod P
    N, M, u, C, e, _ = H
    n, R = len(N), range(len(N))
    A = [[sum(C[i][j][k] * M[p][k][l] for k in R) % P for j in R for p in R] + [e[i] * u[l] % P] for i in R for l in R]
    rk = 0
    for c in range(n * n):
        piv = next((r for r in range(rk, len(A)) if A[r][c]), None)
        if piv is None: continue
        A[rk], A[piv] = [x * pow(A[piv][c], P - 2, P) % P for x in A[piv]], A[rk]
        for r in range(len(A)):
            if r != rk and A[r][c]:
                A[r] = [(x - A[r][c] * y) % P for x, y in zip(A[r], A[rk])]
        rk += 1
    sol = [A[r][-1] if A[r][-1] < P // 2 else A[r][-1] - P for r in range(n * n)]
    return rk, [sol[j * n:(j + 1) * n] for j in R]
show = lambda N, v: ' + '.join(('' if c == 1 else '-' if c == -1 else str(c) + '·') + N[i] for i, c in enumerate(v) if c).replace('+ -', '- ') or '0'
showt = lambda N, T: show([a + '⊗' + b for a in N for b in N], [x for row in T for x in row])
def report(H, name):
    ax, th = fails(H)
    rk, sol = solve_antipode(H)
    R = range(len(H[0]))
    com = all(H[1][i][j] == H[1][j][i] for i in R for j in R)
    coc = all(H[3][i][j][k] == H[3][i][k][j] for i in R for j in R for k in R)
    print(f'{name}: dim {len(R)}; axioms failing {ax}; S-properties failing {th}; commutative {com}; cocommutative {coc}; order of S {order(H)}')
    print(f'  antipode as unknowns: {len(R) ** 2} unknowns, rank {rk}, only solution = S: {sol == H[5]}')
    assert ax == 0 and th == 0 and rk == len(R) ** 2 and sol == H[5]
    return com, coc
def grouplikes(H, p):                      # every c over F_p with Delta c = c (x) c and eps c = 1
    n, C, e, found = len(H[0]), H[3], H[4], []
    for code in range(p ** n):
        c = [code // p ** i % p for i in range(n)]
        if sum(x * y for x, y in zip(c, e)) % p == 1 and all((sum(c[i] * C[i][a][b] for i in range(n)) - c[a] * c[b]) % p == 0 for a in range(n) for b in range(n)):
            found.append(c)
    return found
act = lambda H, r1, r2: [sum(C[j][k] * r1[j] * r2[k] for j in range(len(C)) for k in range(len(C))) for C in H[3]]   # on V (x) W, dim 1
add2 = lambda a, b: (a + b) % 2
Z2, F2 = group([0, 1], add2, ['1', 'g']), functions([0, 1], add2, ['d0', 'd1'])
print(f'Q[Z/2]: Delta(g) = {showt(Z2[0], Z2[3][1])}; eps(g) = {Z2[4][1]}; S(g) = {show(Z2[0], Z2[5][1])}')
report(Z2, 'Q[Z/2]')
print(f'Q^(Z/2): unit {show(F2[0], F2[2])}; Delta(d1) = {showt(F2[0], F2[3][1])}; eps(d1) = {F2[4][1]}; S(d1) = {show(F2[0], F2[5][1])}')
report(F2, 'Q^(Z/2)')
sg, od = act(Z2, [1, -1], [1, -1]), act(F2, [0, 1], [0, 1])
print(f'sign ⊗ sign over Q[Z/2]: 1 acts by {sg[0]}, g by {sg[1]}; odd ⊗ odd over Q^(Z/2): d0 acts by {od[0]}, d1 by {od[1]}, so even')
assert sg == [1, 1] and od == [1, 0]
S3 = [(0, 1, 2), (0, 2, 1), (1, 0, 2), (1, 2, 0), (2, 0, 1), (2, 1, 0)]
cmp = lambda a, b: tuple(a[b[i]] for i in range(3))
G, F = group(S3, cmp, ['s%d' % i for i in range(6)]), functions(S3, cmp, ['d%d' % i for i in range(6)])
assert report(G, 'Q[S3]') == (False, True) and report(F, 'Q^(S3)') == (True, False)
R6 = range(6)
pair = [F[1][i][j][l] == G[3][l][i][j] for i in R6 for j in R6 for l in R6] + [F[3][i][j][k] == G[1][j][k][i] for i in R6 for j in R6 for k in R6] \
    + [F[2][i] == G[4][i] and F[4][i] == G[2][i] for i in R6] + [F[5][i][l] == G[5][l][i] for i in R6 for l in R6]
print(f'duality Q[S3]* = Q^(S3): {len(pair)} pairings checked, {sum(pair)} agree')
assert all(pair)
roots = lambda p, d: sum(1 for x in range(1, p) if pow(x, d, p) == 1)
gG, gF = grouplikes(G, 7), grouplikes(F, 7)
print(f'group-likes over F_7: in F_7[S3] {len(gG)}, the 6 basis elements {gG == eye(6)}; in F_7^(S3) {len(gF)}; characters S3 -> F_7^x: {roots(7, 2)}')
assert gG == eye(6) and len(gF) == roots(7, 2)
Z3 = lambda p: len(grouplikes(functions([0, 1, 2], lambda a, b: (a + b) % 3, ['d0', 'd1', 'd2']), p))
print(f'group-likes of k^(Z/3): over F_7 {Z3(7)} (cube roots of 1: {roots(7, 3)}); over F_5 {Z3(5)} (cube roots of 1: {roots(5, 3)})')
assert Z3(7) == roots(7, 3) == 3 and Z3(5) == roots(5, 3) == 1
N4 = ['1', 'g', 'x', 'gx']           # Sweedler's H4: g^a x^b at index i = a + 2b; (g^a x^b)(g^c x^d) = (-1)^(bc) g^(a+c) x^(b+d)
h4 = lambda i, j, l: (-1) ** (i // 2 * (j % 2)) * (i // 2 + j // 2 < 2 and l == (i + j) % 2 + 2 * (i // 2 + j // 2))
M4 = [[[h4(i, j, l) for l in range(4)] for j in range(4)] for i in range(4)]
H = [N4, M4, [1, 0, 0, 0], None, [1, 1, 0, 0], [[1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 0, -1], [0, 0, 1, 0]]]
dg, dx = [[int((p, q) == (1, 1)) for q in range(4)] for p in range(4)], [[int((p, q) in ((2, 0), (1, 2))) for q in range(4)] for p in range(4)]
H[3] = [eye(4)[0:1] + zeros(3, 4), dg, dx, tmul(H, dg, dx)]
print(f'H4: xg = {show(N4, M4[2][1])}; Delta(x) = {showt(N4, dx)}; Delta(gx) = {showt(N4, H[3][3])}; S(x) = {show(N4, H[5][2])}; S(gx) = {show(N4, H[5][3])}')
assert report(H, 'H4') == (False, False) and order(H) == 4
S2 = [[x if x < P // 2 else x - P for x in r] for r in compose(H[5], H[5], P)]
gcj = [[sum(M4[1][i][p] * M4[p][1][l] for p in range(4)) for l in range(4)] for i in range(4)]
print(f'H4: S^2 on the basis = {", ".join(show(N4, r) for r in S2)}; g h g^-1 = {", ".join(show(N4, r) for r in gcj)}; equal {S2 == gcj}')
print('what breaks:')
bad = [[0, 1], [1, 0]]
print(f'  Delta(g) = g⊗1 + 1⊗g: Delta(g)Delta(g) = {showt(Z2[0], tmul(Z2, bad, bad))}, but Delta(g^2) = Delta(1) = 1⊗1')
Zb = Z2[:3] + [[Z2[3][0], bad]] + Z2[4:]
print(f'  with it, sign ⊗ sign: g acts by {act(Zb, [1, -1], [1, -1])[1]}, so g^2 by {act(Zb, [1, -1], [1, -1])[1] ** 2}, yet g^2 = 1 acts by 1; axioms failing {fails(Zb)[0]}')
Sb = H[5][:3] + [[sum(H[5][1][p] * H[5][2][q] * M4[p][q][l] for p in range(4) for q in range(4)) for l in range(4)]]
print(f'  S(gx) = S(g)S(x) = {show(N4, Sb[3])}: sum S(h1)h2 at gx = {show(N4, conv(H, Sb, eye(4), 3))}, should be eps(gx)1 = 0')
Sc = H[5][:2] + [[0, 0, -1, 0]] + H[5][3:]
print(f'  S(x) = -x: sum S(h1)h2 at x = {show(N4, conv(H, Sc, eye(4), 2))}, should be 0')
print(f'  H4 over F_2: xg - gx = {show(N4, [(p - q) % 2 for p, q in zip(M4[2][1], M4[1][2])])}, order of S {order(H, 2)}')
assert S2 == gcj and fails(Zb)[0] > 0 and act(Zb, [1, -1], [1, -1])[1] == -2
assert conv(H, Sb, eye(4), 3) == [0, 0, 0, 2] and conv(H, Sc, eye(4), 2) == [0, 0, -1, 1] and order(H, 2) == 2
print('ALL CHECKS PASS')

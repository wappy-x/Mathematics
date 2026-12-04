# Modules, comodules and integrals of Hopf algebras -- the check behind the card.
# Nothing is imported.  All arithmetic is exact, modulo a prime.  Sweedler's H_4
# (basis 1, g, x, gx with g^2 = 1, x^2 = 0, xg = -gx) is worked mod 5; the group
# algebra of S_3, the six symmetries of a triangle, mod 2, 3, 5 and 7.
P = 5
NAMES = ["1", "g", "x", "gx"]                      # basis g^a x^b sits at index a + 2b
DELTA = [[(0, 0)], [(1, 1)], [(2, 0), (1, 2)], [(3, 1), (0, 3)]]  # coproduct, as pairs of basis indices
EPS = [1, 1, 0, 0]                                 # counit of each basis element

yn = lambda claim: "yes" if claim else "no"
sg = lambda a: a % P - P if a % P > P // 2 else a % P   # signed representative mod P: -1 prints as -1
def show(u):                                       # an element of H_4 written out
    s = ""
    for c, n in zip(map(sg, u), NAMES):
        if c:
            s += (" - " if c < 0 else " + ") if s else ("-" if c < 0 else "")
            s += ("" if abs(c) == 1 else str(abs(c)) + " ") + n
    return s or "0"
def mul(u, v):                                     # g^a x^b times g^c x^d = (-1)^(bc) g^(a+c) x^(b+d)
    out = [0] * 4
    for i in range(4):
        for j in range(4):
            a, b, c, d = i % 2, i // 2, j % 2, j // 2
            if b + d < 2:
                k = (a + c) % 2 + 2 * (b + d)
                out[k] = (out[k] + (-1) ** (b * c) * u[i] * v[j]) % P
    return out
def lin(images, u):                                # the linear map with these basis images, applied to u
    return [sum(u[i] * images[i][k] for i in range(4)) % P for k in range(4)]
def mm(A, B, p=P):                                 # matrix product mod p
    return [[sum(A[i][t] * B[t][j] for t in range(len(B))) % p for j in range(len(B[0]))] for i in range(len(A))]
def kron(A, B):                                    # the matrix of A (x) B
    return [[A[i][j] * B[k][l] % P for j in range(len(A)) for l in range(len(B))] for i in range(len(A)) for k in range(len(B))]
def comb(u, R):                                    # the matrix of the element u, given matrices R of the basis
    n = len(R[0])
    return [[sum(u[i] * R[i][r][c] for i in range(4)) % P for c in range(n)] for r in range(n)]
def is_module(R):                                  # R(e_i) R(e_j) = R(e_i e_j) for all sixteen pairs
    return all(mm(R[i], R[j]) == comb(mul(E[i], E[j]), R) for i in range(4) for j in range(4))
def tensor(R1, R2):                                # h acts on v (x) w as the sum of h1 v (x) h2 w
    n = len(R1[0]) * len(R2[0])
    return [[[sum(kron(R1[a], R2[b])[r][c] for a, b in DELTA[h]) % P for c in range(n)] for r in range(n)] for h in range(4)]
def rank(rows, p):                                 # Gaussian elimination mod p
    rows, r = [list(x) for x in rows], 0
    for c in range(len(rows[0])):
        piv = next((i for i in range(r, len(rows)) if rows[i][c] % p), None)
        if piv is None:
            continue
        rows[r], rows[piv] = rows[piv], rows[r]
        rows[r] = [a * pow(rows[r][c], p - 2, p) % p for a in rows[r]]
        for i in range(len(rows)):
            if i != r and rows[i][c] % p:
                rows[i] = [(a - rows[i][c] * b) % p for a, b in zip(rows[i], rows[r])]
        r += 1
    return r
E = [[int(i == j) for j in range(4)] for i in range(4)]
ONE, G, X, GX = E
ZERO = [0] * 4
eps = lambda u: sum(c * e for c, e in zip(u, EPS)) % P
S = [ONE, G, [0, 0, 0, P - 1], X]                  # antipode: S(x) = -gx, so S(gx) = S(x) S(g) = x
lam, lam_r = [0, 0, 1, 1], [0, 0, 1, P - 1]
left = [u for u in ([(n // P ** i) % P for i in range(4)] for n in range(P ** 4)) if mul(G, u) == u and mul(X, u) == ZERO]
nil = all(mul(a, b) == ZERO for a in (X, GX) for b in (X, GX))
addv = lambda us: [sum(c) % P for c in zip(*us)]
anti = [addv([mul(S[a], E[b]) for a, b in DELTA[h]]) for h in range(4)]       # the antipode axiom
print(f"H_4 over F_{P}: left integral L = {show(lam)}")
print(f"g L = {show(mul(G, lam))}, x L = {show(mul(X, lam))}, eps(L) = {eps(lam)}, L L = {show(mul(lam, lam))}")
print(f"right integral R = {show(lam_r)}: R g = {show(mul(lam_r, G))}, R x = {show(mul(lam_r, X))}")
print(f"search of all {P ** 4} elements: {len(left)} left integrals, the multiples of {show(left[1])}; "
      f"eps nonzero on {sum(eps(u) != 0 for u in left)}")
print(f"ideal spanned by x and gx multiplies to zero: {yn(nil)}")
print(f"antipode: S(x) = {show(S[2])}, S(S(x)) = {show(lin(S, S[2]))}, S(S(S(S(x)))) = {show(lin(S, lin(S, lin(S, S[2]))))}")
print(f"sum of S(h1) h2 for h = 1, g, x, gx: {', '.join(show(a) for a in anti)}")
Rg, Rx = [[1, 0], [0, P - 1]], [[0, 0], [1, 0]]
V = [[[1, 0], [0, 1]], Rg, Rx, mm(Rg, Rx)]         # a 2-dimensional module: x sends v0 to v1
VV = tensor(V, V)
leib = [[(a + b) % P for a, b in zip(r, s)] for r, s in zip(kron(Rx, V[0]), kron(V[0], Rx))]
naive = [kron(V[0], V[0]), kron(Rg, Rg), leib, mm(kron(Rg, Rg), leib)]
tr = lambda M: [list(c) for c in zip(*M)]
Vd = [tr(comb(S[h], V)) for h in range(4)]         # the dual: (h f)(v) = f(S(h) v)
Vbad = [tr(M) for M in V]                          # transposing with no antipode
ev = [int(i == j) for i in range(2) for j in range(2)]
evok = all([sum(ev[r] * M[r][c] for r in range(4)) % P for c in range(4)] == [e * EPS[h] for e in ev]
           for h, M in enumerate(tensor(Vd, V)))   # evaluation f (x) v -> f(v) commutes with every h
print(f"V (x) V, x acting as x (x) 1 + g (x) x, is a module: {yn(is_module(VV))}")
print(f"V (x) V, x acting as x (x) 1 + 1 (x) x, is a module: {yn(is_module(naive))}; "
      f"x x then acts with entry {max(sg(a) for r in mm(leib, leib) for a in r)}")
print(f"V (x) trivial module, acting through eps, equals V: {yn(tensor(V, [[[e]] for e in EPS]) == V)}")
print(f"dual through S is a module: {yn(is_module(Vd))}; evaluation V* (x) V -> k respects the action: {yn(evok)}")
print(f"dual by transposing alone is a module: {yn(is_module(Vbad))}")
inv = [u for u in ([a, b] for a in range(P) for b in range(P)) if u != [0, 0]
       and all((u[0] * (M[1][0] * u[0] + M[1][1] * u[1]) - u[1] * (M[0][0] * u[0] + M[0][1] * u[1])) % P == 0 for M in (Rg, Rx))]
print(f"lines in V kept by g and x: {len(inv) // (P - 1)}, through {inv[0]}, so V has no splitting")
prods = [mul(k, b) for k in (ONE, G) for b in (ONE, X)]
A = [ONE, X, GX]
closed = all(rank(A + [mul(a, b)], P) == 3 for a in A for b in A)
print(f"K = span(1, g), dimension 2: K 1 and K x together have rank {rank(prods, P)}, so H_4 is free over K, 4 = 2 x 2")
print(f"A = span(1, x, gx): closed under products {yn(closed)}, dimension 3, 4 mod 3 = {4 % 3}, contains g {yn(rank(A + [G], P) == 3)}")
PERMS = [(0, 1, 2), (1, 2, 0), (2, 0, 1), (1, 0, 2), (0, 2, 1), (2, 1, 0)]
idx = {q: i for i, q in enumerate(PERMS)}
comp = lambda a, b: tuple(a[b[i]] for i in range(3))
def gmul(u, v, p):                                 # product in the group algebra of S_3, mod p
    out = [0] * 6
    for i, a in enumerate(PERMS):
        for j, b in enumerate(PERMS):
            out[idx[comp(a, b)]] = (out[idx[comp(a, b)]] + u[i] * v[j]) % p
    return out
for p in (2, 3, 5, 7):
    L, e = [1] * 6, 6 % p
    sq = gmul(L, L, p)
    moves = [[idx[comp(s, q)] for q in PERMS] for s in (PERMS[3], PERMS[1])]   # a flip and a turn
    ints = [n for n in range(p ** 6) if all((n // p ** t[i]) % p == (n // p ** i) % p for t in moves for i in range(6))]
    good = sum(sum((n // p ** i) % p for i in range(6)) % p != 0 for n in ints)
    c = pow(6, p - 2, p)
    wit = f"e = {c} L has e e = e: {yn(gmul([c] * 6, [c] * 6, p) == [c] * 6)}" if e else f"L L = 0: {yn(sq == [0] * 6)}"
    print(f"S_3 mod {p}: eps(L) = {e}; L L = {sq[0]} times L; integrals by search {len(ints)}, eps nonzero on {good}; {wit}")
    assert sq == [e] * 6 and len(ints) == p and (good > 0) == (e != 0)
def comodules(p, delta, ep):                       # brute force every rho(v) = M0 v (x) c0 + M1 v (x) c1
    ms = [[[n % p, n // p % p], [n // p ** 2 % p, n // p ** 3 % p]] for n in range(p ** 4)]
    cnt = 0
    for M in ((A, B) for A in ms for B in ms):
        co = all(mm(M[j], M[k], p) == [[sum(delta[i].get((j, k), 0) * M[i][r][c] for i in range(2)) % p for c in range(2)]
                 for r in range(2)] for j in range(2) for k in range(2))
        cnt += co and [[(ep[0] * a + ep[1] * b) % p for a, b in zip(r, s)] for r, s in zip(*M)] == [[1, 0], [0, 1]]
    return cnt, ms
for p in (2, 3):
    gr, ms = comodules(p, [{(0, 0): 1}, {(1, 1): 1}], [1, 1])                         # k[Z/2], basis 1, g
    fn, _ = comodules(p, [{(0, 0): 1, (1, 1): 1}, {(0, 1): 1, (1, 0): 1}], [1, 0])     # k^(Z/2), basis d0, d1
    idem, invo = sum(mm(M, M, p) == M for M in ms), sum(mm(M, M, p) == [[1, 0], [0, 1]] for M in ms)
    print(f"F_{p}^2: comodules over k[Z/2] {gr}, gradings (A A = A) {idem}; comodules over k^(Z/2) {fn}, actions (A A = 1) {invo}")
    assert gr == idem and fn == invo
assert mul(G, lam) == lam and mul(X, lam) == ZERO and eps(lam) == 0 and nil
assert len(left) == P and all(u == [0, 0, u[2], u[2]] for u in left)
assert is_module(VV) and not is_module(naive) and is_module(Vd) and evok and not is_module(Vbad)
assert all(a == ([1, 0, 0, 0] if EPS[h] else ZERO) for h, a in enumerate(anti)) and lin(S, S[2]) == [0, 0, P - 1, 0]
assert rank(prods, P) == 4 and len(inv) == P - 1 and closed and rank(A + [G], P) == 4
print("ALL CHECKS PASS")

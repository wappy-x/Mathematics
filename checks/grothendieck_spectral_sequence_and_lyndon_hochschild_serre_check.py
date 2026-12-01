# The Grothendieck spectral sequence -- the check behind the card.  Standard
# library only.  It finds dim H^n(S3, F3) for n = 0..8 by two roads that share
# no step: road 1 reads the Lyndon-Hochschild-Serre page E2 = H^p(Z/2, H^q(Z/3, F3));
# road 2 builds a free resolution of F3 over the group algebra F3[S3] by linear algebra.
TOP = 8

def reduce(rows, ncols, p):              # row reduction mod p: (reduced rows, pivot columns)
    rows, piv = [r[:] for r in rows], []
    for c in range(ncols):
        k = next((i for i in range(len(piv), len(rows)) if rows[i][c] % p), None)
        if k is None:
            continue
        r = len(piv)
        rows[r], rows[k] = rows[k], rows[r]
        inv = pow(rows[r][c], p - 2, p)
        rows[r] = [x * inv % p for x in rows[r]]
        for i in range(len(rows)):
            if i != r and rows[i][c] % p:
                f = rows[i][c]
                rows[i] = [(x - f * y) % p for x, y in zip(rows[i], rows[r])]
        piv.append(c)
    return rows[:len(piv)], piv

def nullspace(rows, ncols, p):           # a basis of {x : every row . x = 0} mod p
    red, piv = reduce(rows, ncols, p)
    out = []
    for f in [c for c in range(ncols) if c not in piv]:
        v = [0] * ncols
        v[f] = 1
        for row, c in zip(red, piv):
            v[c] = -row[f] % p
        out.append(v)
    return out

def act(g, v, mul):                      # group element g times a vector of the free module A^r
    m, out = len(mul), [0] * len(v)
    for b in range(0, len(v), m):
        for h in range(m):
            out[b + mul[g][h]] = v[b + h]
    return out

def resolve(mul, p):                     # road 2: dims of H^n(G, F_p) from a free resolution
    m, r = len(mul), 1
    kernel = nullspace([[1] * m], m, p)  # kernel of the augmentation A -> F_p
    ranks, drank = [1], []
    for n in range(TOP + 1):
        gens, span = [], []
        for v in kernel:                 # pick A-module generators of the kernel, greedily
            red = reduce(span + [act(g, v, mul) for g in range(m)], m * r, p)[0]
            if len(red) > len(span):
                gens, span = gens + [v], red
        cob = [[sum(g[i * m:(i + 1) * m]) % p for i in range(r)] for g in gens]
        drank.append(len(reduce(cob, r, p)[1]))  # rank of Hom(P_n, F_p) -> Hom(P_n+1, F_p)
        if n < TOP:
            cols = [act(h, g, mul) for g in gens for h in range(m)]
            kernel = nullspace([list(x) for x in zip(*cols)], len(cols), p)
        r = len(gens)
        ranks.append(r)
    dims = [ranks[n] - drank[n] - (drank[n - 1] if n else 0) for n in range(TOP + 1)]
    return dims, ranks

def cyclic(n):
    return [[(a + b) % n for b in range(n)] for a in range(n)]

PERMS = [(0, 1, 2), (0, 2, 1), (1, 0, 2), (1, 2, 0), (2, 0, 1), (2, 1, 0)]
S3 = [[PERMS.index(tuple(a[b[i]] for i in range(3))) for b in PERMS] for a in PERMS]

def lhs(n, k, p):                        # road 1: E2[q][a] = dim H^a(Z/2, H^q(Z/n, F_p))
    times = lambda x, y: [sum(x[i] * y[(j - i) % n] for i in range(n)) % p for j in range(n)]
    phi = lambda x: [sum(x[i] for i in range(n) if i * k % n == j) % p for j in range(n)]
    d = lambda q: [p - 1, 1] + [0] * (n - 2) if q % 2 else [1] * n   # t - 1, or 1 + t + ...
    every = [[c // p ** i % p for i in range(n)] for c in range(p ** n)]
    f, eps = [1] + [0] * (n - 1), [1]
    lifts = [f]
    for q in range(1, TOP + 1):          # lift the swap t -> t^k to the periodic resolution
        target = times(phi(d(q)), f)
        f = next(x for x in every if times(d(q), x) == target)
        eps.append(sum(f) % p)           # the swap acts on H^q(Z/n, F_p) by this number
        lifts.append(f)
    cob = [0 if q % 2 == 0 else n % p for q in range(TOP + 1)]   # Z/n cochain maps on F_p
    dimn = [1 - (cob[q] != 0) - (q > 0 and cob[q - 1] != 0) for q in range(TOP + 1)]
    def z2(lam, a):                      # dim H^a(Z/2, F_p) with the generator acting by lam
        c = [(lam - 1) % p if b % 2 == 0 else (lam + 1) % p for b in range(TOP + 1)]
        return 1 - (c[a] != 0) - (a > 0 and c[a - 1] != 0)
    page = [[z2(eps[q], a) if dimn[q] else 0 for a in range(TOP + 1)] for q in range(TOP + 1)]
    diag = [sum(page[q][s - q] for q in range(s + 1)) for s in range(TOP + 1)]
    return page, eps, dimn, diag, lifts

page, eps, dimn, road1, lifts = lhs(3, 2, 3)
road2, ranks = resolve(S3, 3)
fixed = [page[q][0] for q in range(TOP + 1)]
homs = sum(all((f[S3[a][b]] - f[a] - f[b]) % 3 == 0 for a in range(6) for b in range(6))
           for f in [[c // 3 ** i % 3 for i in range(6)] for c in range(3 ** 6)])
print(f"S3: 6 elements; N = Z/3, the rotations, 3 elements; Q = S3/N = Z/2, the swap; bar cochains in degree 4: 6^4 = {6 ** 4}")
print(f"H^q(Z/3, F3) dims, q = 0..{TOP}: {dimn}")
print(f"lifts c_q, q = 0..4, coefficients of 1, t, t^2, each found among {3 ** 3}: {lifts[:5]}")
print(f"swap acts on H^q(Z/3, F3) by (mod 3, 2 means -1): {eps}")
print(f"part fixed by the swap, dims: {fixed}")
print(f"guessing the sign (-1)^q instead, fixed dims: {[1 - q % 2 for q in range(TOP + 1)]}")
print("E2 page dims, rows q = 8 down to 0, columns p = 0..4:")
for q in range(TOP, -1, -1):
    print(f"  q = {q}: {page[q][:5]}")
print(f"road 1, sum of E2 along p + q = n: {road1}")
print(f"road 2, free resolution over F3[S3], free ranks n = 0..{TOP + 1}: {ranks}")
print(f"road 2, dim H^n(S3, F3): {road2}")
print(f"homomorphisms S3 -> F3 among all 729 maps: {homs}, so dim H^1 = 0")
print(f"five-term sequence dims, S3 and F3: {[page[0][1], road2[1], page[1][0], page[0][2], road2[2]]}")
naive = lhs(3, 1, 3)[3]
z6 = resolve(cyclic(6), 3)[0]
print(f"mistake 1, ignore the swap: {naive}; that is Z/6, by resolution: {z6}")
z4diag = lhs(2, 1, 2)[3]
z4page = lhs(2, 1, 2)[0]
z4 = resolve(cyclic(4), 2)[0]
print(f"mistake 2, Z/4 over N = Z/2 with F2, E2 sums read as the answer: {z4diag}")
print(f"          true dim H^n(Z/4, F2), by resolution: {z4}")
print(f"          five-term sequence dims: {[z4page[0][1], z4[1], z4page[1][0], z4page[0][2], z4[2]]}")
moved = PERMS[S3[S3[3][2]][4]]           # rotation, then the swap of 0 and 1, then back
z3 = resolve(cyclic(3), 3)[0]
print(f"mistake 3, H = {{e, swap of 0 and 1}}: a rotation conjugates the swap to {moved}, outside H")
print(f"          H^q(Z/2, F3) dims {lhs(2, 1, 3)[2]}, so the pretend E2 sums are H^n(Z/3, F3): {z3}")
def ext_z(a, k):                         # orders of Ext^0, Ext^1, Ext^2 over Z from Z/a to Z/k
    return [sum(a * x % k == 0 for x in range(k)), k // len({a * x % k for x in range(k)}), 1]
inner = ext_z(2, 4)                      # F1 = Hom(Z/2, -) on Z/4; then F2 = Hom(Z/2, -) again
bad = [ext_z(2, inner[q]) for q in range(3)]
pred = [bad[0][n] * (bad[1][n - 1] if n else 1) * (bad[2][n - 2] if n > 1 else 1) for n in range(3)]
print(f"hypothesis fails, F1 = F2 = Hom(Z/2, -) over Z on Z/4: R^1 F2(Z/2) order {bad[0][1]}")
print(f"          E2 diagonal orders {pred}; true Ext^n(Z/2, Z/4) orders {ext_z(2, 4)}")
assert road1 == road2                                       # two roads, one answer
assert road2 == [1 if n % 4 in (0, 3) else 0 for n in range(TOP + 1)]
assert homs == 3 ** road2[1]                                # degree 1 a third way
assert naive == z6 and naive != road2                       # the swap matters
assert z4 == [1] * (TOP + 1) and z4diag[2] == 3             # E2 is not the answer for Z/4
assert pred == [2, 4, 2] and ext_z(2, 4) == [2, 2, 1]      # without acyclicity, E2 misleads
print("ALL CHECKS PASS")

# Global dimension -- the check behind the card.  Standard library only.
# Road 1: resolutions written out (Z/4, the triangular ring T, Z[x], the Weyl algebra).
# Road 2: Ext and Tor computed from them, Hom spaces solved as exact linear systems over Q, Koszul complexes by rank.
# Road 3: brute force on finite cases: Baer's test on Z/4, every left ideal of T over F_3, syzygies of (2, x).
from fractions import Fraction as Fr
from itertools import product, combinations

def show(xs): return "{" + ", ".join(str(x) for x in xs) + "}"

# Z/4: resolve Z/2 by multiplication by 2 again and again; over Z/6 the same idea stops at once
for n, m in ((4, 2), (6, 3)):
    ker = [a for a in range(n) if m * a % n == 0]
    im = sorted({m * a % n for a in range(n)})
    print(f"Z/{n}: kernel of times {m} =", show(ker), f" image of times {m} =", show(im))
    assert (ker == im) == (n == 4) and ker[1] * len(ker) == n   # Z/4: exact at every step, kernel Z/2 again
# every step is the same map: Hom(times 2, Z/2) sends phi(1) = h to phi(2) = 2h; tensor with Z/2 sends a to 2a
dstar = [2 * h % 2 for h in range(2)]
ext = sum(1 for v in dstar if v == 0) // len(set(dstar))
tor = sum(1 for a in range(2) if 2 * a % 2 == 0) // len({2 * a % 2 for a in range(2)})
print("Z/4: for every n >= 1, Ext^n(Z/2, Z/2) has", ext, "elements and Tor_n(Z/2, Z/2) has", tor)
assert ext == tor == 2
sections = [t for t in range(4) if 2 * t % 4 == 0 and t % 2 == 1]
print("Z/4: maps Z/2 -> Z/4 splitting Z/4 -> Z/2:", len(sections))
assert sections == []                             # Z/2 is not projective over Z/4
phis = [u for u in range(4) if 2 * u % 4 == 0]    # maps from the ideal {0, 2}: 2 -> u
ext_ok = [u for u in phis if any(2 * r % 4 == u for r in range(4))]
print("Z/4: Baer test, maps {0, 2} -> Z/4 that extend:", len(ext_ok), "of", len(phis))
assert len(ext_ok) == len(phis) == 2              # Z/4 is injective over itself
ideals = [{0}, {0, 2}, {0, 1, 2, 3}]
primes = [I for I in ideals if len(I) < 4 and all(a in I or b in I for a in range(4) for b in range(4) if a * b % 4 in I)]
print("Z/4: prime ideals:", len(primes), " Krull dimension 0, global dimension infinite")
assert primes == [{0, 2}]
def pd4(m, seen=()):                              # over Z/4: cover Z/m by Z/4, keep the kernel (a copy of Z/(4/m)), repeat
    if m == 4: return len(seen)                   # the cover is one-to-one: the resolution stops
    return "infinite" if m in seen else pd4(sum(1 for a in range(4) if a % m == 0), seen + (m,))   # a repeat cycles forever
print("Z/4: projective dimension by repeated covers: Z/4", pd4(4), " Z/2", pd4(2), f" so testing only free modules gives gldim Z/4 = {pd4(4)}")
assert pd4(4) == 0 and pd4(2) == "infinite"

# T = upper triangular 2 by 2 matrices over Q, left modules given by the actions of e11, e12, e22
P1 = [[[1]], [[0]], [[0]]]
P2 = [[[1, 0], [0, 0]], [[0, 1], [0, 0]], [[0, 0], [0, 1]]]
S2 = [[[0]], [[0]], [[1]]]
def nullspace(rows, n):
    rows = [[Fr(v) for v in r] for r in rows]; piv = []; r = 0
    for c in range(n):
        p = next((i for i in range(r, len(rows)) if rows[i][c] != 0), None)
        if p is None: continue
        rows[r], rows[p] = rows[p], rows[r]; rows[r] = [v / rows[r][c] for v in rows[r]]
        for i in range(len(rows)):
            if i != r and rows[i][c] != 0: rows[i] = [a - rows[i][c] * b for a, b in zip(rows[i], rows[r])]
        piv.append(c); r += 1
    basis = []
    for f in [c for c in range(n) if c not in piv]:
        v = [Fr(0)] * n; v[f] = Fr(1)
        for i, c in enumerate(piv): v[c] = -rows[i][f]
        basis.append(v)
    return basis
def rank(vs): return len(vs) - len(nullspace(list(map(list, zip(*vs))), len(vs))) if vs else 0
def hom(M, N):                                    # X (dim N by dim M) with N(t) X = X M(t)
    m, k = len(M[0]), len(N[0]); eqs = []
    for t in range(3):
        for i, j in product(range(k), range(m)):
            row = [Fr(0)] * (k * m)
            for l in range(k): row[l * m + j] += N[t][i][l]
            for l in range(m): row[i * m + l] -= M[t][l][j]
            eqs.append(row)
    return [[v[i * m:(i + 1) * m] for i in range(k)] for v in nullspace(eqs, k * m)]
def mul(A, B): return [[sum(A[i][l] * B[l][j] for l in range(len(B))) for j in range(len(B[0]))] for i in range(len(A))]
mods = {"P1": P1, "P2": P2, "S2": S2}
for a in mods:
    print(f"T: dim Hom({a}, N) for N = P1, P2, S2:", " ".join(str(len(hom(mods[a], N))) for N in mods.values()))
iota, pi = hom(P1, P2)[0], hom(P2, S2)[0]
assert mul(pi, iota) == [[0]] and rank([sum(iota, [])]) + rank([sum(pi, [])]) == 2   # 0 -> P1 -> P2 -> S2 -> 0 exact
assert hom(S2, P2) == []                          # no section: S2 is not projective
ext1 = {b: len(hom(P1, N)) - rank([sum(mul(X, iota), []) for X in hom(P2, N)]) for b, N in mods.items()}
print("T: dim Ext^1(S2, N) for N = P1, P2, S2:", ext1["P1"], ext1["P2"], ext1["S2"])
assert (ext1["P1"], ext1["P2"], ext1["S2"]) == (1, 0, 0)

# T over F_p: every left ideal I, is it a summand of T, and is it projective?
left = lambda v: [(v[0], v[1], 0), (0, v[2], 0), (0, 0, v[2])]      # e11 v, e12 v, e22 v on (a, b, c) = [[a, b], [0, c]]
for p in (2, 3):
    vecs = list(product(range(p), repeat=3))
    def span(gs):                                 # all combinations of the vectors gs, mod p
        S = {(0, 0, 0)}
        for g in gs: S = {tuple((s[i] + c * g[i]) % p for i in range(3)) for s in S for c in range(p)}
        return frozenset(S)
    lideals = [I for I in {span(g) for k in range(4) for g in product(vecs, repeat=k)} if all(w in I for v in I for w in left(v))]
    summands = [I for I in lideals if any(len(I & J) == 1 and len(I) * len(J) == p ** 3 for J in lideals)]
    # M = U/W projective <=> e12 one-to-one on e22 M <=> e12 M and e22 M the same size, both computed by multiplying
    isproj = lambda U, W: len(span([left(v)[1] for v in U] + list(W))) == len(span([left(v)[2] for v in U] + list(W)))
    proj, quot = [I for I in lideals if isproj(I, [])], [I for I in lideals if isproj(vecs, I)]   # I itself, and T/I
    s2 = isproj([(0, 1, 0), (0, 0, 1)], [(0, 1, 0)])                 # S2 = P2 / (line of e12)
    print(f"T over F_{p}: left ideals", len(lideals), " summands", len(summands), " projective", len(proj), " T/I projective", len(quot), " S2 projective", "yes" if s2 else "no")
    assert len(proj) == len(lideals) == p + 5 and len(summands) == p + 3 and quot == summands and not s2    # hereditary, not semisimple

# Z[x]: syzygies of (2, x), coefficients -2..2 up to degree 2, all multiples h (-x, 2)
polys = list(product(range(-2, 3), repeat=3))
syz = [(f, g) for f in polys for g in polys if all(2 * f[i] + (g[i - 1] if i else 0) == 0 for i in range(3)) and g[2] == 0]
mults = [((0, -h0, -h1), (2 * h0, 2 * h1, 0)) for h0 in (-1, 0, 1) for h1 in (-1, 0, 1)]
assert sorted(syz) == sorted(mults)               # every relation is h (-x, 2): the Koszul complex is exact here
print("Z[x]: syzygies of (2, x) found:", len(syz), " all multiples of (-x, 2)")
# Koszul complex of n generators: basis e_S for subsets S, d(e_S) = sum over j in S of (-1)^(place of j in S) g_j e_(S - j)
def kd(n, i): return [(S[:t] + S[t + 1:], S, (-1) ** t, S[t]) for S in combinations(range(n), i) for t in range(i)]
kos = []
for label, n, vals in (("Z[x], Koszul complex of (2, x) tensored with F_2", 2, (2 % 2, 0)),
                       ("Q[x, y, z], Koszul complex of (x, y, z) tensored with k", 3, (0, 0, 0)), ("Q[x, y, z], the same at x = y = z = 1", 3, (1, 1, 1))):
    dd = {}                                       # d d on e_S, as a combination of g_j g_l e_U: every coefficient must cancel
    for i in range(2, n + 1):
        for T, S, a, j in kd(n, i):
            for U, T2, b, l in kd(n, i - 1):
                if T2 == T: dd[U, S, min(j, l), max(j, l)] = dd.get((U, S, min(j, l), max(j, l)), 0) + a * b
    sub = lambda i: list(combinations(range(n), i)) if i >= 0 else []
    mat = lambda i: [[sum(a * vals[j] for T, S2, a, j in kd(n, i) if (T, S2) == (U, S)) for U in sub(i - 1)] for S in sub(i)]
    rk = [rank(mat(i)) for i in range(n + 2)]     # each generator g_j replaced by its value in the field
    kos.append([len(sub(i)) - rk[i] - rk[i + 1] for i in range(n + 1)])
    print(f"{label}: maps compose to 0 {'yes' if not any(dd.values()) else 'no'}; map ranks {show(rk[1:n + 1])}; homology {show(kos[-1])}")
    assert not any(dd.values())
pascal = [[1]]                                    # binomials by Pascal's rule
for _ in range(3): pascal.append([a + b for a, b in zip([0] + pascal[-1], pascal[-1] + [0])])
assert kos[0] == pascal[2] and kos[1] == pascal[3] and kos[2] == [0] * 4
names = ["", "[x]", "[x, y]", "[x, y, z]"]      # gldim R[x] = gldim R + 1, from Q (a field: 0) and Z (a PID: 1): the theorem, not computed
ladder = {b + names[n]: g + n for b, g in (("Q", 0), ("Z", 1)) for n in range(4) if b == "Q" or n < 2}
print("gldim:", ", ".join(f"{r} {d}" for r, d in ladder.items()) + ", Z/4 infinite")
top = lambda h: max(i for i, r in enumerate(h) if r)   # last nonzero Tor_i(k, k): a lower bound for pd k
assert ladder["Z[x]"] == top(kos[0]) and ladder["Q[x, y, z]"] == top(kos[1])
print("forgetting the +1 gives Q[x, y, z] global dimension", ladder["Q"], "against Tor up to degree", top(kos[1]))

# Weyl algebra: A1 / A1 d is Q[x]; the words x^i d^j acting on 1
def act(i, j, p):                                 # x^i d^j on the polynomial p (coefficient list)
    for _ in range(j): p = [k * p[k] for k in range(1, len(p))] or [0]
    return [0] * i + p
dx3 = act(0, 1, act(3, 0, [1])); nf = [a + b for a, b in zip(act(3, 1, [1]) + [0] * 3, [0, 0, 3, 0])]
def poly(p): return " + ".join(f"{c}x^{k}" if k else str(c) for k, c in enumerate(p) if c) or "0"
print("Weyl: d x^3 on 1 =", poly(dx3), " (x^3 d + 3x^2) on 1 =", poly(nf))
assert poly(dx3) == poly(nf) == "3x^2"
killed = [(i, j) for i in range(4) for j in range(4) if not any(act(i, j, [1]))]
print("Weyl: words x^i d^j (i, j < 4) killing 1:", len(killed), "of 16, all with j >= 1")
assert all(j >= 1 for i, j in killed) and len(killed) == 12
print("ALL CHECKS PASS")

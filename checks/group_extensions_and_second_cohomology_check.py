# Group extensions and second cohomology -- the check behind the card.  Standard library only.
# G is a multiplication table on 0..n-1 (0 is the identity), A is the clock Z/m, g acts on A by u[g].
# Classes are counted by listing every cochain, again by rank mod p, and their groups named by products.
from itertools import product

Z2 = [[0, 1], [1, 0]]                                     # the 2-clock
V = [[g ^ h for h in range(4)] for g in range(4)]         # Z/2 x Z/2: 0, a = 1, b = 2, a+b = 3
yn = lambda c: "yes" if c else "no"

def d1(G, m, u, c):                                       # (dc)(g, h) = c(g) + g.c(h) - c(gh)
    n = len(G)
    return tuple((c[g] + u[g] * c[h] - c[G[g][h]]) % m for g in range(n) for h in range(n))

def d2(G, m, u, f):                                       # (df)(g, h, k): zero for a 2-cocycle
    n = len(G)
    return [(u[g] * f[h * n + k] - f[G[g][h] * n + k] + f[g * n + G[h][k]] - f[g * n + h]) % m
            for g in range(n) for h in range(n) for k in range(n)]

def cohomology(G, m, u):                                  # road one: list every cochain
    n = len(G)
    C1 = list(product(range(m), repeat=n))
    B2 = sorted(set(d1(G, m, u, c) for c in C1))
    Zf = [f for f in product(range(m), repeat=n * n) if not any(d2(G, m, u, f))]
    classes = sorted({min(tuple((x + y) % m for x, y in zip(f, b)) for b in B2) for f in Zf})
    Z1 = [c for c in C1 if not any(d1(G, m, u, c))]
    B1 = {tuple((u[g] * a - a) % m for g in range(n)) for a in range(m)}
    return Zf, B2, classes, Z1, B1

def rank(rows, p):                                        # Gaussian elimination mod a prime p
    rows, r = [list(x) for x in rows], 0
    for col in range(len(rows[0])):
        piv = next((i for i in range(r, len(rows)) if rows[i][col]), None)
        if piv is not None:
            rows[r], rows[piv] = rows[piv], rows[r]
            inv = pow(rows[r][col], p - 2, p)
            rows[r] = [x * inv % p for x in rows[r]]
            for i in range(len(rows)):
                t = rows[i][col]
                if i != r and t:
                    rows[i] = [(x - t * y) % p for x, y in zip(rows[i], rows[r])]
            r += 1
    return r

def dim_h2(G, p, u):                                      # road two: dim C2 - rank d2 - rank d1
    n = len(G)
    unit = lambda k, i: tuple(int(j == i) for j in range(k))
    r1 = rank([d1(G, p, u, unit(n, i)) for i in range(n)], p)
    r2 = rank([d2(G, p, u, unit(n * n, i)) for i in range(n * n)], p)
    return n * n - r2 - r1, r2, r1

def ext(G, m, u, f):                                      # E_f: the pair (a, g) stored as a*n + g
    n = len(G)
    return [[((x // n + u[x % n] * (y // n) + f[(x % n) * n + y % n]) % m) * n + G[x % n][y % n]
             for y in range(m * n)] for x in range(m * n)]

def ident(E):
    return next(x for x in range(len(E)) if all(E[x][y] == y for y in range(len(E))))

def broken(E):                                            # triples where (xy)z differs from x(yz)
    R = range(len(E))
    return sum(E[E[x][y]][z] != E[x][E[y][z]] for x in R for y in R for z in R)

NAMES = {(4, 1, 1): "Z/4", (4, 1, 3): "Z/2 x Z/2", (6, 0, 3): "S3", (8, 1, 7): "(Z/2)^3",
         (8, 1, 3): "Z/4 x Z/2", (8, 1, 1): "Z/8", (8, 0, 5): "D4", (8, 0, 1): "Q8"}

def name(E):                                              # by size, commuting, involution count
    R, e = range(len(E)), ident(E)
    ab = all(E[x][y] == E[y][x] for x in R for y in R)
    return NAMES[(len(E), int(ab), sum(x != e and E[x][x] == e for x in R))]

def complements(E, n):                                    # subgroups of size n meeting A in e only
    N, e = len(E), ident(E)
    inv = [next(y for y in range(N) if E[x][y] == e) for x in range(N)]
    subs = [[x for x in range(N) if mk >> x & 1] for mk in range(1 << N)]
    found = [S for S in subs if len(S) == n and e in S and sum(x % n == 0 for x in S) == 1
             and all(E[x][y] in S for x in S for y in S)]
    orbits = {min(tuple(sorted(E[E[t][x]][inv[t]] for x in S)) for t in range(0, N, n)) for S in found}
    return len(found), len(orbits)

def equivalences(E1, E2, n, m):                           # maps (a, g) -> (a + c(g), g) that respect products
    phi = lambda c, x: ((x // n + c[x % n]) % m) * n + x % n
    return sum(all(phi(c, E1[x][y]) == E2[phi(c, x)][phi(c, y)] for x in range(m * n) for y in range(m * n))
               for c in product(range(m), repeat=n))

Zf, B2, cl, _, _ = cohomology(Z2, 2, [1, 1])              # 1. the 2-clock under the 4-clock
dim, r2, r1 = dim_h2(Z2, 2, [1, 1])
print(f"Z/2 by Z/2: cochains 16, cocycles {len(Zf)}, coboundaries {len(B2)}, classes {len(cl)}")
print(f"by rank over F2: 4 - rank d2 {r2} - rank d1 {r1} = dimension {dim}, so {2 ** dim} classes")
for f in cl:
    E = ext(Z2, 2, [1, 1], f)
    print(f"class f(1,1) = {f[3]}: group {name(E)}, complements {complements(E, 2)[0]}")
E4 = ext(Z2, 2, [1, 1], cl[1]); carry = all(E4[x][y] == (x + y) % 4 for x in range(4) for y in range(4))
print(f"the f(1,1) = 1 group is the 4-clock, (a, g) read as 2a + g: {yn(carry)}; lifts of odd: 1 + 1 = {E4[1][1]}, 3 + 3 = {E4[3][3]}")
Zv, Bv, cv, _, _ = cohomology(V, 2, [1] * 4)              # 2. central extensions of V by Z/2
dv = dim_h2(V, 2, [1] * 4)
print(f"V by Z/2: cochains 65536, cocycles {len(Zv)}, coboundaries {len(Bv)}, classes {len(cv)}")
print(f"by rank over F2: 16 - rank d2 {dv[1]} - rank d1 {dv[2]} = dimension {dv[0]}, so {2 ** dv[0]} classes")
rows, Ev = [], [ext(V, 2, [1] * 4, f) for f in cv]
for E in Ev:
    q = tuple((E[g][g] // 4 - ident(E) // 4) % 2 for g in (1, 2, 3))
    guess = ("(Z/2)^3" if sum(q) == 0 else "Z/4 x Z/2" if q[2] == (q[0] + q[1]) % 2
             else "D4" if sum(q) == 1 else "Q8")
    rows.append((q, name(E), guess, broken(E), sum(E[x][x] == ident(E) for x in range(8)) - 1))
for q, nm, guess, br, iv in sorted(rows):
    print(f"squares of lifts of a, b, a+b = {q}: {nm}, {iv} of order 2; read from the squares {guess}; broken triples {br}")
tally = {k: sum(r[1] == k for r in rows) for k in ("(Z/2)^3", "Z/4 x Z/2", "D4", "Q8")}
print("by type: " + ", ".join(f"{k} {v}" for k, v in tally.items()))
eqv = [[equivalences(E1, E2, 4, 2) for E2 in Ev] for E1 in Ev]
off = sum(eqv[i][j] for i in range(8) for j in range(8) if i != j)
print(f"equivalences within a class: {sorted({eqv[i][i] for i in range(8)})}, between classes: {off}")
sumF = lambda f, n: tuple(sum(f[x * n + k] for k in range(n)) for x in range(n))
killed = all(tuple(4 * x % 2 for x in f) == d1(V, 2, [1] * 4, sumF(f, 4)) for f in Zv)
print(f"V: dF = |G| f = 0 mod 2, so F(g) = sum of f(g, k) over k is a 1-cocycle, for all {len(Zv)} cocycles: {yn(killed)}")
split = {}                                                # 3. complements and H^1, split extensions
for label, m, u in (("tile D4, Z/4 by Z/2, flip negates", 4, [1, 3]), ("S3, Z/3 by Z/2, flip negates", 3, [1, 2]),
                    ("Z/2 x Z/2, no action", 2, [1, 1])):
    _, _, _, Z1, B1 = cohomology(Z2, m, u)
    split[m] = (len(Z1), len(B1), len(Z1) // len(B1), *complements(ext(Z2, m, u, [0] * 4), 2))
    print(f"{label}: Z1 {split[m][0]}, B1 {split[m][1]}, H1 {split[m][2]}; complements {split[m][3]}, "
          f"classes under A {split[m][4]}")
Zs, Bs, cs, _, _ = cohomology(Z2, 3, [1, 2])              # 4. Schur-Zassenhaus: orders 2 and 3
two = all(tuple(2 * x % 3 for x in f) == d1(Z2, 3, [1, 2], sumF(f, 2)) for f in Zs)
print(f"Z/3 by Z/2, flip negates: cocycles {len(Zs)}, coboundaries {len(Bs)}, classes {len(cs)}, "
      f"rank dimension {dim_h2(Z2, 3, [1, 2])[0]}; 2f = dF for all: {yn(two)}")
act = {u[1]: [name(ext(Z2, 4, u, f)) for f in cohomology(Z2, 4, u)[2]] for u in ([1, 1], [1, 3])}
print(f"Z/4 by Z/2, no action: {' and '.join(act[1])}; flip negates: {' and '.join(act[3])}")
sq = lambda t, p: (p[0] + 1 + 2 * t[0], -p[1] + 2 * t[1])  # 5. pg, half-units: glide (x + 1/2, -y) moved by t
pg = sorted({sq(t, sq(t, (0, 0))) for t in product(range(-3, 4), repeat=2)})
print(f"pg: every lift of the glide, moved by a lattice shift, squares to a shift (x, 0) with x in {[x // 2 for x, _ in pg]}")
bad = [0] * 6 + [1] + [0] * 9                             # 6. what breaks: f = 1 at (a, b) only
print(f"mistake, f = 1 only at (a, b), not a cocycle: broken triples {broken(ext(V, 2, [1] * 4, bad))} of 512")
print(f"mistake, counting cocycles {len(Zv)} or groups {len(tally)} instead of classes {len(cv)}")
print(f"mistake, Schur-Zassenhaus with orders 2 and 2: the 4-clock has {complements(ext(Z2, 2, [1, 1], cl[1]), 2)[0]} complements")
assert len(cl) == 2 ** dim == 2 and len(cv) == 2 ** dv[0] == 8      # brute force against rank
assert carry and [name(ext(Z2, 2, [1, 1], f)) for f in cl] == ["Z/2 x Z/2", "Z/4"]
assert all(nm == guess and br == 0 for _, nm, guess, br, _ in rows)    # squares against involutions
assert list(tally.values()) == [1, 3, 3, 1] and off == 0 and killed and two
assert [split[m][2] == split[m][4] for m in (4, 3, 2)] == [True] * 3 and len(cs) == 1
assert act == {1: ["Z/4 x Z/2", "Z/8"], 3: ["D4", "Q8"]}
print("ALL CHECKS PASS")

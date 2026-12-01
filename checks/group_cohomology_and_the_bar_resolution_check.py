# Group cohomology and the bar resolution -- the check behind the card.  Nothing is imported.
# H^n(G, M) = Ext^n over Z[G] from Z to M, by three roads that share no step: the 2-periodic
# resolution of a cyclic group (maps t - 1 and N), the bar resolution with every cochain
# matrix reduced to Smith form over the integers, and a brute-force count of cocycles and
# coboundaries with finite coefficients.  Then the fence and footprint friezes, and what breaks.

def gcd(a, b):
    while b:
        a, b = b, a % b
    return abs(a)

def name(free, tors):                     # an abelian group Z^free + Z/d1 + Z/d2 + ...
    parts = ["Z"] * free + ["Z/%d" % d for d in tors]
    return " + ".join(parts) if parts else "0"

def zq(kill, hit):                        # ker(times kill) / im(times hit), inside M = Z
    return "0" if kill else name(int(hit == 0), [abs(hit)] if abs(hit) > 1 else [])

def periodic(m, e, k, n):                 # Z/m, generator t acting by e on M = Z (k = 0) or Z/k
    a, b = e - 1, sum(e ** i for i in range(m))          # the maps t - 1 and N = 1 + t + ... + t^(m-1)
    kill, hit = (a, b if n else 0) if n % 2 == 0 else (b, a)   # nothing arrives in degree 0
    if k == 0:
        return zq(kill, hit)
    ker = [v for v in range(k) if kill * v % k == 0]
    size = len(ker) // len({hit * v % k for v in range(k)})
    return name(0, [size] if size > 1 else [])

def smith(A):                             # diagonal of the Smith form, as invariant factors
    A, out = [r[:] for r in A], []
    while A and A[0] and any(any(r) for r in A):
        _, i, j = min((abs(x), i, j) for i, r in enumerate(A) for j, x in enumerate(r) if x)
        A[0], A[i] = A[i], A[0]
        for r in A:
            r[0], r[j] = r[j], r[0]
        p = A[0][0]
        for i in range(1, len(A)):                       # clear column 0 with row moves
            q = A[i][0] // p
            A[i] = [x - q * y for x, y in zip(A[i], A[0])]
        for j in range(1, len(A[0])):                    # clear row 0 with column moves
            q = A[0][j] // p
            for r in A:
                r[j] -= q * r[0]
        if any(r[0] for r in A[1:]) or any(A[0][1:]):
            continue                                     # a remainder smaller than p is left: pivot on it
        out.append(abs(p))
        A = [r[1:] for r in A[1:]]
    for i in range(len(out)):
        for j in range(i + 1, len(out)):
            g = gcd(out[i], out[j])
            out[i], out[j] = g, out[i] * out[j] // g
    return out

def tuples(q, n):
    return [tuple(x // q ** i % q for i in range(n)) for x in range(q ** n)]

def bar_delta(mul, act, q, n):            # coboundary C^n -> C^(n+1); cochains are functions G^n -> M
    col = {t: c for c, t in enumerate(tuples(q, n))}
    rows = []
    for g in tuples(q, n + 1):
        r = [0] * len(col)
        r[col[g[1:]]] += act(g[0])                       # g1 . f(g2, ..., g_{n+1})
        for i in range(n):                               # (-1)^(i+1) f(..., g_i g_{i+1}, ...)
            r[col[g[:i] + (mul(g[i], g[i + 1]),) + g[i + 2:]]] += (-1) ** (i + 1)
        r[col[g[:n]]] += (-1) ** (n + 1)                 # (-1)^(n+1) f(g1, ..., gn)
        rows.append(r)
    return rows

def bar(mul, act, q, top):                # H^0 .. H^top over M = Z from the bar complex
    d = [smith(bar_delta(mul, act, q, n)) for n in range(top + 1)]
    before = lambda n: d[n - 1] if n else []
    return [name(q ** n - len(d[n]) - len(before(n)), [x for x in before(n) if x > 1]) for n in range(top + 1)]

def brute(m, e, k, n):                    # |H^n(Z/m, Z/k)|, n = 1 or 2, by listing every cochain
    def delta(f, p):                                     # f: dict on G^p -> Z/k
        return {g: (e ** g[0] * f[g[1:]] + sum((-1) ** (i + 1) * f[g[:i] + ((g[i] + g[i + 1]) % m,) + g[i + 2:]]
                for i in range(p)) + (-1) ** (p + 1) * f[g[:p]]) % k for g in tuples(m, p + 1)}
    def all_f(p):
        T = tuples(m, p)
        return [dict(zip(T, tuple(x // k ** i % k for i in range(len(T))))) for x in range(k ** len(T))]
    cocycles = sum(1 for f in all_f(n) if not any(delta(f, n).values()))
    bounds = {tuple(sorted(delta(f, n - 1).items())) for f in all_f(n - 1)}
    return cocycles // len(bounds)

cyc = lambda m: (lambda a, b: (a + b) % m)
print("1. Periodic road: H^0 .. H^6 of Z/m acting on M (t = generator, N = 1 + t + ... + t^(m-1))")
per = {}
for m, e, k, label in [(2, 1, 0, "Z/2 on Z, trivial"), (2, -1, 0, "Z/2 on Z, by -1"),
                       (3, 1, 0, "Z/3 on Z, trivial"), (2, 1, 2, "Z/2 on F2, trivial")]:
    per[label] = [periodic(m, e, k, n) for n in range(7)]
    print("%-18s t - 1 = %2d, N = %d: %s" % (label, e - 1, sum(e ** i for i in range(m)), ", ".join(per[label])))
even = [(periodic(m, 1, 0, 2), periodic(m, 1, 0, 4)) for m in range(2, 7)]
print("H^2 and H^4 of Z/m on Z, m = 2..6:", even)
assert even == [("Z/%d" % m, "Z/%d" % m) for m in range(2, 7)]
print("2. Bar road: Smith form of every coboundary matrix, cochains on G^n with values in Z")
bars = {"Z/2 on Z, trivial": bar(cyc(2), lambda g: 1, 2, 4), "Z/2 on Z, by -1": bar(cyc(2), lambda g: (-1) ** g, 2, 4),
        "Z/3 on Z, trivial": bar(cyc(3), lambda g: 1, 3, 3)}
for label, hs in bars.items():
    print("%-18s %s" % (label, ", ".join(hs)))
    assert hs == per[label][:len(hs)], label                       # road 2 against road 1
z4 = bar(cyc(4), lambda g: 1, 4, 2)
sizes = [(len(D), len(D[0])) for D in (bar_delta(cyc(4), lambda g: 1, 4, n) for n in (1, 2))]   # rows x columns
print("Z/4 on Z, trivial  " + ", ".join(z4) + "   matrix sizes: delta^1 %d x %d, delta^2 %d x %d" % (*sizes[0], *sizes[1]))
assert z4 == [periodic(4, 1, 0, n) for n in range(3)]
print("3. Brute force: every cochain with values in Z/k, |cocycles| / |coboundaries|")
for m, e, k in [(2, 1, 2), (2, -1, 4), (3, 1, 3), (2, 1, 3), (3, 1, 2), (2, 3, 8)]:
    b = [brute(m, e, k, n) for n in (1, 2)]
    p = [periodic(m, e, k, n) for n in (1, 2)]
    print("Z/%d on Z/%d, t acts by %2d: |H^1| = %d, |H^2| = %d; periodic road: %s, %s" % (m, k, e, b[0], b[1], p[0], p[1]))
    assert [name(0, [x] if x > 1 else []) for x in b] == p          # road 3 against road 1
print("F2[Z/2]: (t - 1)^2 = t^2 - 2t + 1 = %d - 2t, which is 0 mod 2" % (1 + 1))
print("4. Degree 1 and 2 read in the friezes")
crossed = [a for a in range(-4, 5) if all([0, a][(g + h) % 2] == [0, a][g] + (-1) ** g * [0, a][h] for g in (0, 1) for h in (0, 1))]
principal = sorted({(-1) * c - c for c in range(-4, 5)} & set(range(-4, 5)))
print("fence: crossed homs f(s) = a, a in -4..4:", len(crossed), "; principal f(s) = s.c - c = -2c:", principal)
comp = lambda f, g: (f[0] * g[0], f[0] * g[1] + f[1])          # affine maps x -> sign * x + shift
orbit = lambda a: frozenset(comp(comp((1, k), (-1, a)), (1, -k))[1] for k in range(-9, 10))
classes = {orbit(a) & set(range(-4, 5)) for a in range(-4, 5)}
print("fence: reflections x -> a - x, a in -4..4, conjugated by translations: %d classes" % len(classes))
assert len(classes) == 2 == len({a % 2 for a in crossed}) and per["Z/2 on Z, by -1"][1] == "Z/2"
D1 = bar_delta(cyc(2), lambda g: 1, 2, 1)                       # rows (1,1), (s,1), (1,s), (s,s)
hits = [c for c in tuples(11, 2) if [sum(x * (y - 5) for x, y in zip(r, c)) for r in D1] == [0, 0, 0, 1]]
print("footprints: f = 1 at (s, s), 0 elsewhere; coboundaries of c with -5 <= c <= 5 equal to f:", len(hits))
print("footprints: delta c at (s, s) for c(1) = 0, c(s) = 0..3:", [sum(x * y for x, y in zip(D1[3], (0, cs))) for cs in range(4)])
assert not hits and per["Z/2 on Z, trivial"][2] == "Z/2"
print("5. What breaks")
print("ignore the -1 twist on the fence: H^1 =", per["Z/2 on Z, trivial"][1], "(truth", per["Z/2 on Z, by -1"][1] + ")")
overZ = bar(cyc(1), lambda g: 1, 1, 2)                          # the trivial group: Z[G] = Z, so Ext over Z itself
print("Ext over Z, not Z[G]: Ext^0..2_Z(Z, Z) =", ", ".join(overZ), "; truth H^2 =", per["Z/2 on Z, trivial"][2])
print("Ext^1_Z(Z/2, Z) = Z/%d sits in degree 1; H^1(Z/2, Z) = %s" % (smith([[2]])[0], per["Z/2 on Z, trivial"][1]))
print("stop after t - 1 (drop N): H^1 =", zq(0, 0), "(nothing kills, t - 1 = 0 hits), truth", per["Z/2 on Z, trivial"][1])
v4 = bar(lambda a, b: a ^ b, lambda g: 1, 4, 3)
print("Klein four group Z/2 x Z/2 on Z, bar road:", ", ".join(v4))
assert v4[2] == "Z/2 + Z/2" and v4[3] == "Z/2" and overZ == [periodic(1, 1, 0, n) for n in range(3)] != per["Z/2 on Z, trivial"][:3]
print("try: H^2(Z/12, Z) = %s; Z/5 bar road %s, delta^2 with %d rows;" % (periodic(12, 1, 0, 2), ", ".join(bar(cyc(5), lambda g: 1, 5, 2)),
      len(bar_delta(cyc(5), lambda g: 1, 5, 2))), "Z/4 on F2, brute |H^1|, |H^2| = %d, %d" % (brute(4, 1, 2, 1), brute(4, 1, 2, 2)))
print("ALL CHECKS PASS")

# Auslander-Reiten theory -- the check behind the card.  Nothing is imported.  Field Q.
# Quivers have vertices 0..n-1 (printed 1..n) and arrows a -> b with a < b.  Roads:
# (1) knit the AR quiver from the projectives by the mesh rule; (2) tau = D Tr on dimension
# vectors, from a projective presentation and the Nakayama functor; (3) positive roots by
# brute force; (4) Hom and Ext^1 of real A_3 representations by exact rank (Ringel's sequence),
# against Hom read off the picture (hammocks) and the AR formula Ext^1(M, N) = D Hom(N, tau M).
def paths(n, arrows):                      # row i = dimension vector of the projective P_i
    N = [[int(i == j) for j in range(n)] for i in range(n)]
    for i in reversed(range(n)):
        for a, b in arrows:
            if a == i:
                N[i] = [x + y for x, y in zip(N[i], N[b])]
    return N
def show(v): return "".join(map(str, v)) if min(v) >= 0 and max(v) < 10 else str(tuple(v))
def yn(c): return "yes" if c else "no"
def combo(p, L):                           # [0, 1, -1] with "P" -> "P2 - P3"
    s = "".join(f" {'-' if c < 0 else '+'} {abs(c) if abs(c) > 1 else ''}{L}{i + 1}" for i, c in enumerate(p) if c)
    return s[3:] if s.startswith(" +") else "-" + s[3:]
def knit(n, arrows, cap=40, log=False, drop=None):
    mods = [tuple(r) for r in paths(n, arrows)]
    arr = [(b, a) for a, b in arrows]      # an arrow a -> b gives the irreducible map P_b -> P_a
    tinv, inj, moved = {}, [], True
    while moved and len(mods) < cap:
        moved = False
        for x in range(len(mods)):
            preds = [s for s, t in arr if t == x]
            if x in tinv or x in inj or any(p not in tinv and p not in inj for p in preds):
                continue
            succ = [t for s, t in arr if s == x and mods[t] != drop]
            v = [sum(mods[t][k] for t in succ) - mods[x][k] for k in range(n)]
            if log:
                print(f"mesh: tau^-1({show(mods[x])}) = {' + '.join(show(mods[t]) for t in succ) or '0'}"
                      f" - {show(mods[x])} = {show(v)}" + ("" if min(v) >= 0 else ", not a module: injective"))
            moved = True
            if min(v) < 0 or max(v) == 0:
                inj.append(x)
            else:
                tinv[x] = len(mods)
                mods.append(tuple(v))
                arr += [(t, len(mods) - 1) for t in succ]
    return mods, arr, tinv, inj
def dtr(n, arrows, d):                     # d = P_0 - P_1 as p; tau d = nu P_1 - nu P_0 = -sum p_i I_i
    N, p = paths(n, arrows), []
    for j in range(n):
        p.append(d[j] - sum(p[i] * N[i][j] for i in range(j)))
    return tuple(-sum(p[i] * N[j][i] for i in range(n)) for j in range(n)), p
def roots(n, arrows, top):                 # vectors with Tits form q(x) = 1, entries 0..top
    out, x = [], [0] * n
    while True:
        k = 0
        while k < n and x[k] == top:
            x[k] = 0; k += 1
        if k == n:
            return out
        x[k] += 1
        if sum(t * t for t in x) - sum(x[a] * x[b] for a, b in arrows) == 1:
            out.append(tuple(x))
def rank(rows):                            # exact integer elimination
    rows, r = [row[:] for row in rows], 0
    for c in range(len(rows[0]) if rows else 0):
        piv = next((i for i in range(r, len(rows)) if rows[i][c]), None)
        if piv is None:
            continue
        rows[r], rows[piv] = rows[piv], rows[r]
        for i in range(r + 1, len(rows)):
            rows[i] = [rows[r][c] * x - rows[i][c] * y for x, y in zip(rows[i], rows[r])]
        r += 1
    return r
def hom_ext(M, N, arrows):                 # interval modules: a 1 on each arrow inside the support
    var = [i for i in range(len(M)) if M[i] and N[i]]
    rows = [[(i == b) * M[a] * N[b] * M[b] - (i == a) * N[a] * M[a] * N[b] for i in var]
            for a, b in arrows if M[a] and N[b]]
    r = rank(rows)
    return len(var) - r, len(rows) - r

A3, D4, K2 = [(0, 1), (1, 2)], [(0, 3), (1, 3), (2, 3)], [(0, 1), (0, 1)]
n4 = 1 + max(b for a, b in D4)        # 4 vertices
print("A_3 = 1 -> 2 -> 3 over Q; projectives P1, P2, P3 =", ", ".join(show(r) for r in paths(3, A3)),
      "; dim A =", sum(map(sum, paths(3, A3))))
mods, arr, tinv, inj = knit(3, A3, log=True)
tau = {y: x for x, y in tinv.items()}
orbits = [[i] for i in range(3)]
for o in orbits:
    while o[-1] in tinv:
        o.append(tinv[o[-1]])
print("tau-orbits:", "  ".join("{" + ", ".join(show(mods[i]) for i in o) + "}" for o in orbits[::-1]))
cols = sorted(tuple(r[j] for r in paths(3, A3)) for j in range(3))
print("injectives by knitting:", ", ".join(sorted(show(mods[i]) for i in inj)),
      "= columns of the path matrix:", ", ".join(map(show, cols)))
t010, p010 = dtr(3, A3, (0, 1, 0))
print(f"D Tr by hand: 010 = {combo(p010, 'P')}, so tau 010 = {combo([-c for c in p010], 'I')} = {show(t010)}")
for y, x in sorted(tau.items()):
    print(f"almost split: 0 -> {show(mods[x])} -> {' + '.join(show(mods[t]) for s, t in arr if s == x)}"
          f" -> {show(mods[y])} -> 0;  D Tr {show(mods[y])} = {show(dtr(3, A3, mods[y])[0])};"
          f"  dim Ext^1 = {hom_ext(mods[y], mods[x], A3)[1]}")
order, left = [], list(range(len(mods)))
while left:
    x = next(x for x in left if all(s in order for s, t in arr if t == x))
    order.append(x); left.remove(x)
H = {}
for X in order:
    for Y in order:
        H[X, Y] = sum(H[X, s] for s, t in arr if t == Y) - (H[X, tau[Y]] if Y in tau else 0) + (X == Y)
print("dim Hom(X, Y) read off the picture; row X, column Y:")
print("      " + " ".join(show(mods[y]) for y in order))
for X in order:
    print(show(mods[X]) + "   " + "   ".join(str(H[X, Y]) for Y in order))
R = {(X, Y): hom_ext(mods[X], mods[Y], A3) for X in order for Y in order}
ar = [R[M, N][1] == (H[N, tau[M]] if M in tau else 0) for M in order for N in order]
wrong = sum(R[M, N][1] != (H[tau[M], N] if M in tau else 0) for M in order for N in order)
print(f"Hom by hammocks = Hom by Ringel rank: {sum(H[k] == R[k][0] for k in H)} of 36 pairs")
print("nonzero Ext^1(M, N):", ", ".join(f"({show(mods[M])}, {show(mods[N])})"
      for M in order for N in order if R[M, N][1]))
print(f"AR formula Ext^1(M, N) = D Hom(N, tau M): {sum(ar)} of 36 pairs agree")
print(f"mistake, Hom(tau M, N) in its place: {wrong} of 36 pairs wrong")
print(f"positive roots of A_3: {len(roots(3, A3, 3))}; knitted modules: {len(mods)}")
bad = knit(3, A3, drop=(0, 1, 0))
print(f"mistake, drop 010 from the middle at 011: tau^-1(011) = 111 - 011 = {show(bad[0][4])};"
      f" {len(bad[0])} modules, 010 taken as injective: {yn(bad[0].index((0, 1, 0)) in bad[3])}")
print("D_4 = 1, 2, 3 -> 4 over Q; projectives =", ", ".join(show(r) for r in paths(n4, D4)))
dm, darr, dtinv, dinj = knit(n4, D4)
for i in range(n4):
    o = [i]
    while o[-1] in dtinv:
        o.append(dtinv[o[-1]])
    print(f"D_4 tau-orbit of P{i + 1}:", ", ".join(show(dm[j]) for j in o))
dtr_ok = all(dtr(n4, D4, dm[y])[0] == dm[x] for x, y in dtinv.items())
droots = roots(n4, D4, 3)
print(f"D_4: {len(dm)} modules, {len(droots)} positive roots, same set: {yn(sorted(droots) == sorted(dm))};"
      f" D Tr agrees on all {len(dtinv)} meshes: {yn(dtr_ok)}")
km = knit(2, K2, cap=8)
print("Kronecker 1 => 2: knitting gives", ", ".join(show(v) for v in km[0]), "... injectives found:",
      len(km[3]), "; roots in box 0..9:", len(roots(2, K2, 9)))
assert [mods[i] for i in order] == [(0, 0, 1), (0, 1, 1), (1, 1, 1), (0, 1, 0), (1, 1, 0), (1, 0, 0)]
assert sorted(mods[i] for i in inj) == cols and sorted(roots(3, A3, 3)) == sorted(mods)
assert all(dtr(3, A3, mods[y])[0] == mods[x] for x, y in tinv.items())
assert all(H[k] == R[k][0] for k in H) and all(ar) and wrong > 0
assert len(dm) == 12 and sorted(droots) == sorted(dm) and dtr_ok and len(dinj) == 4
assert km[3] == [] and all(b - a == 1 for a, b in km[0]) and bad[0][4] == (1, 0, 0)
print("ALL CHECKS PASS")

# Homotopy pushouts -- the check behind the card.  Nothing is imported.
# A space is a finite list of simplices: a tuple of vertices plus a tag, so two
# triangles may share one rim.  Homology is computed over the integers by Smith
# normal form, written out.  Other roads: the Euler characteristic with the pieces
# counted, Mayer-Vietoris, and an explicit cycle; the nerve of 0 < 1 < 2, counted
# with its degenerate simplices, checks the cells.
E = ""

def face(K, s, i):                          # face i: drop vertex i, keep the tag if that face has it
    sub = s[0][:i] + s[0][i + 1:]
    return (sub, s[1]) if (sub, s[1]) in K else (sub, E)

def cells(K, d, sub=()):                    # the d-dimensional simplices not in sub
    return sorted(s for s in K if len(s[0]) == d + 1 and s not in sub)

def bd(K, d, sub=()):                       # boundary matrix C_d -> C_(d-1), relative to sub
    rows, cols = cells(K, d - 1, sub), cells(K, d, sub)
    idx = {s: r for r, s in enumerate(rows)}
    M = [[0] * len(cols) for _ in rows]
    for c, s in enumerate(cols):
        for i in range(d + 1):
            f = face(K, s, i)
            if f in idx:
                M[idx[f]][c] += (-1) ** i
    return M

def divisors(M):                            # Smith normal form: the nonzero diagonal, made positive
    A, out = [r[:] for r in M if any(r)], []
    while A and A[0]:
        p = [(abs(x), r, c) for r, row in enumerate(A) for c, x in enumerate(row) if x]
        if not p:
            break
        _, r, c = min(p)
        A[0], A[r] = A[r], A[0]
        for row in A:
            row[0], row[c] = row[c], row[0]
        for r in range(1, len(A)):
            q = A[r][0] // A[0][0]
            A[r] = [x - q * y for x, y in zip(A[r], A[0])]
        for c in range(1, len(A[0])):
            q = A[0][c] // A[0][0]
            for row in A:
                row[c] -= q * row[0]
        if any(row[0] for row in A[1:]) or any(A[0][1:]):
            continue
        bad = [r for r in range(1, len(A)) if any(x % A[0][0] for x in A[r][1:])]
        if bad:
            A[0] = [x + y for x, y in zip(A[0], A[bad[0]])]
            continue
        out.append(abs(A[0][0]))
        A = [row[1:] for row in A[1:]]
    return out

def homology(K, sub=()):                    # list of (rank, torsion) for d = 0 .. top
    top = max(len(s[0]) for s in K) - 1
    dv = [divisors(bd(K, d, sub)) if d > 0 else [] for d in range(top + 2)]
    return [(len(cells(K, d, sub)) - len(dv[d]) - len(dv[d + 1]), [t for t in dv[d + 1] if t > 1])
            for d in range(top + 1)]

def show(H):
    return ", ".join(" + ".join(["Z"] * b + [f"Z/{t}" for t in tor]) or "0" for b, tor in H)

def counts(K):
    return [len(cells(K, d)) for d in range(max(len(s[0]) for s in K))]

def euler(c):
    return sum((-1) ** d * x for d, x in enumerate(c))

def pieces(K):                              # connected pieces: each corner takes the least label along edges
    lab = {s[0][0]: s[0][0] for s in K if len(s[0]) == 1}
    for _ in lab:
        for (a, b), t in [s for s in K if len(s[0]) == 2]:
            lab[a] = lab[b] = min(lab[a], lab[b])
    return sum(1 for v in lab if lab[v] == v)

def all_faces(v, tag=E):                    # a simplex with all its faces; only the top one tagged
    return {(tuple(x for k, x in enumerate(v) if m >> k & 1), tag if m == 2 ** len(v) - 1 else E)
            for m in range(1, 2 ** len(v))}

def sphere(n):                              # boundary of the simplex on n + 2 vertices
    return set().union(*(all_faces(tuple(x for x in range(n + 2) if x != k)) for k in range(n + 2)))

def cone(K, a):                             # join every simplex to a new last vertex a
    return K | {((a,), E)} | {(s[0] + (a,), E) for s in K}

S1 = sphere(1)
DN, DS = S1 | {((0, 1, 2), "N")}, S1 | {((0, 1, 2), "S")}
S2 = DN | DS                                # the pushout of D <- S1 -> D: union along the shared rim
PT = {((0,), E)}
print(f"circle S1, the rim of the nerve's triangle: cells {counts(S1)}; H = {show(homology(S1))}")
print(f"disc D: cells {counts(DN)}; H = {show(homology(DN))}; point: H = {show(homology(PT))}")
print(f"ordinary pushout point <- S1 -> point: cells {counts(PT)}; H = {show(homology(PT))}; Euler {euler(counts(PT))}")
print(f"homotopy pushout D <- S1 -> D: cells {counts(S2)}; H = {show(homology(S2))}")
c, H = counts(S2), homology(S2)
r2 = euler(c) - pieces(S2) + pieces(S1) - 1  # rank H_2 = chi - rank H_0 + rank H_1; H_1 by Mayer-Vietoris
print(f"  Euler road: from cells {euler(c)}, pieces {pieces(S2)}, rank H_1 by Mayer-Vietoris {pieces(S1) - 1}, so rank H_2 = {r2}")
def bvec(s):                                # the boundary of one triangle, as signed edges
    return {face(S2, s, i)[0]: (-1) ** i for i in range(3)}
bN, bS = bvec(((0, 1, 2), "N")), bvec(((0, 1, 2), "S"))
z = [bN.get(e[0], 0) - bS.get(e[0], 0) for e in cells(S2, 1)]
print(f"  boundary of each triangle: (1, 2) - (0, 2) + (0, 1); boundary of N - S: {z}")
HR = homology(DN, S1)
print(f"one leg replaced, H(D, S1), the disc with its rim crushed: {show(HR)}")
CY = [(0, 1, 3), (1, 3, 4), (1, 2, 4), (2, 4, 5), (0, 2, 5), (0, 3, 5)]
TU = set().union(*(all_faces(t) for t in CY))
TU2 = TU | set().union(*(all_faces(tuple(sorted(x + 3 if x > 2 else x for x in t))) for t in CY))
HC = homology(TU2)
print(f"wrong replacement, S1 -> cylinder, glued twice: cells {counts(TU2)}; H = {show(HC)}; "
      f"Euler {euler(counts(TU2))}")
susp = []
for n in range(3):
    X = cone(sphere(n), 100) | cone(sphere(n), 101)
    hS, hX = homology(sphere(n)), homology(X)
    rS = [b - (d == 0) for d, (b, _) in enumerate(hS)]
    rX = [b - (d == 0) for d, (b, _) in enumerate(hX)]
    susp.append(rX == [0] + rS)
    print(f"point <- S{n} -> point, homotopy pushout: cells {counts(X)}; H = {show(hX)}; "
          f"reduced H(X) is reduced H(S{n}) one step up: {'yes' if susp[-1] else 'no'}")
def mono(k):                                # order-preserving maps [k] -> [2], as tuples
    return [(a,) for a in range(3)] if k == 0 else [t + (b,) for t in mono(k - 1) for b in range(t[-1], 3)]
tot = [len(mono(k)) for k in range(3)]
rim = [sum(1 for t in mono(k) if len(set(t)) < 3) for k in range(3)]
push = [2 * a - b for a, b in zip(tot, rim)]                # |A| + |B| - |S|, level by level
nd = [2 * sum(1 for t in mono(k) if len(set(t)) == k + 1)
      - sum(1 for t in mono(k) if len(set(t)) == k + 1 < 3) for k in range(3)]
print(f"nerve of 0<1<2, all simplices {tot}; its rim {rim}; levelwise pushout {push}")
print(f"nondegenerate simplices of the pushout {nd}; Euler {euler(nd)}; "
      f"with degenerate ones counted {euler(push)}")
assert homology(DN) == homology(PT) + [(0, [])] * 2          # D -> point: same homology
assert H == [(1, []), (0, []), (1, [])] and r2 == H[2][0] and pieces(S2) == H[0][0]  # SNF against Euler
assert homology(PT)[0] == (1, []) and len(homology(PT)) == 1 and H[2][0] == 1     # 0 against Z
assert z == [0, 0, 0] and len(cells(S2, 3)) == 0 and H[2][0] >= 1                  # an explicit cycle
assert [b for b, _ in HR] == [0, 0, 1] == [b - (d == 0) for d, (b, _) in enumerate(H)]
assert [b for b, _ in HC] == [1, 1, 0] and all(susp)                               # Mayer-Vietoris
assert nd == counts(S2) and push == [3, 6, 11] and euler(push) == 8 != euler(nd)
print("ALL CHECKS PASS")

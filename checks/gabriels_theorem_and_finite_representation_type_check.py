# Gabriel's theorem -- the check behind the card.  Nothing is imported.
# A quiver is (vertex count, list of arrows (tail, head)).  Three roads to the
# indecomposables: search the box for d >= 0 with q(d) = 1; close the simple
# roots under reflections; count representations over F_p by Burnside's lemma.
def q(Q, d):                                     # the Tits form
    return sum(x * x for x in d) - sum(d[a] * d[b] for a, b in Q[1])
def chain(n): return (n, [(i, i + 1) for i in range(n - 1)])
def dn(n): return (n, [(i, i + 1) for i in range(n - 2)] + [(n - 1, n - 3)])
def en(n): return (n, [(i, i + 1) for i in range(n - 2)] + [(2, n - 1)])
def s(d): return "-" + s([-x for x in d]) if min(d) < 0 else "".join(map(str, d))
def height(d): return (sum(d), [-x for x in d])
def yn(claim): return "yes" if claim else "no"

def box(n, top):                                 # every d with entries 0..top
    out = [()]
    for _ in range(n):
        out = [d + (v,) for d in out for v in range(top + 1)]
    return out
def roots_search(Q, top):                        # road 1: d >= 0 with q(d) = 1
    return sorted((d for d in box(Q[0], top) if q(Q, d) == 1), key=height)
def reflect(Q, d, i):                            # s_i: d_i -> neighbours - d_i
    nb = sum(d[b] for a, b in Q[1] if a == i) + sum(d[a] for a, b in Q[1] if b == i)
    return d[:i] + (nb - d[i],) + d[i + 1:]

def roots_reflect(Q):                            # road 2: reflect the simple roots
    found = {tuple(int(j == i) for j in range(Q[0])) for i in range(Q[0])}
    todo = list(found)
    while todo:
        d = todo.pop()
        for i in range(Q[0]):
            e = reflect(Q, d, i)
            if min(e) >= 0 and e not in found:
                found.add(e)
                todo.append(e)
    return sorted(found, key=height)

def minors(Q):                                   # leading minors of 2I - A - A^T
    n = Q[0]
    M = [[2 * (i == j) for j in range(n)] for i in range(n)]
    for a, b in Q[1] + [(b, a) for a, b in Q[1]]:
        M[a][b] -= 1
    prev, out = 1, []
    for k in range(n):                           # Bareiss: exact integer steps
        out.append(M[k][k])
        for i in range(k + 1, n):
            for j in range(k + 1, n):
                M[i][j] = (M[i][j] * M[k][k] - M[i][k] * M[k][j]) // prev
        prev = M[k][k]
    return out

def mul(A, B, r, k, c, p):                       # (r x k)(k x c) over F_p
    return tuple(sum(A[i * k + l] * B[l * c + j] for l in range(k)) % p for i in range(r) for j in range(c))

def invertible(A, m, p):                         # Gaussian elimination over F_p
    M = [list(A[i * m:(i + 1) * m]) for i in range(m)]
    for c in range(m):
        piv = next((r for r in range(c, m) if M[r][c]), None)
        if piv is None:
            return False
        M[c], M[piv] = M[piv], M[c]
        for r in range(c + 1, m):
            f = M[r][c] * pow(M[c][c], p - 2, p) % p
            M[r] = [(x - f * y) % p for x, y in zip(M[r], M[c])]
    return True

def classes(Q, d, p):                            # road 3: orbits of GL(d) on Rep(Q, d)
    mats = {(a, b): box(d[a] * d[b], p - 1) for a, b in Q[1]}
    tuples, total = [()], 0
    for x in d:
        tuples = [t + (g,) for t in tuples for g in box(x * x, p - 1) if invertible(g, x, p)]
    for g in tuples:                             # Burnside: average the fixed points
        fix = 1
        for a, b in Q[1]:
            fix *= sum(1 for M in mats[(a, b)] if mul(g[b], M, d[b], d[b], d[a], p)
                       == mul(M, g[a], d[b], d[a], d[a], p))
        total += fix
    return total // len(tuples)

def splittings(d, roots, i=0):                   # multisets of roots adding to d
    if not any(d) or i == len(roots):
        return int(not any(d))
    rest = tuple(x - y for x, y in zip(d, roots[i]))
    return splittings(d, roots, i + 1) + (splittings(rest, roots, i) if min(rest) >= 0 else 0)

A3, A3b, D4 = chain(3), (3, [(0, 1), (2, 1)]), (4, [(0, 1), (2, 1), (3, 1)])
KRON, D4X = (2, [(0, 1), (0, 1)]), (5, [(0, 1), (2, 1), (3, 1), (4, 1)])
r3, r4 = roots_search(A3, 2), roots_search(D4, 3)
print(f"house quiver 1 -> 2 -> 3: paths e1 e2 e3 a b ba = {3 + 2 + 1}, the triangular 3 x 3 matrices")
print(f"A_3 roots by search: {' '.join(map(s, r3))} -> {len(r3)}")
print(f"A_3 q at 111, 101, 121: {q(A3, (1, 1, 1))}, {q(A3, (1, 0, 1))}, {q(A3, (1, 2, 1))}")
print("s_3 at the sink 3: " + ", ".join(f"{s(d)}->{s(reflect(A3, d, 2))}" for d in r3))
for ends, mid in [([(0, 0, 1), (0, 1, 0)], [(0, 1, 1)]), ([(0, 1, 1), (1, 1, 0)], [(1, 1, 1), (0, 1, 0)]),
                  ([(0, 1, 0), (1, 0, 0)], [(1, 1, 0)])]:
    add = [tuple(sum(c) for c in zip(*ds)) for ds in (ends, mid)]
    print(f"almost split sequence: ends {' + '.join(map(s, ends))}, middle {' + '.join(map(s, mid))}: "
          f"equal sums {yn(add[0] == add[1])}")
print(f"D_4 roots (centre second): {' '.join(map(s, r4))} -> {len(r4)}, q({s(r4[-1])}) = {q(D4, r4[-1])}")
counts = []
for name, Q, top in [("A_1", chain(1), 2), ("A_2", chain(2), 2), ("A_3", A3, 2), ("A_4", chain(4), 2),
                     ("A_5", chain(5), 2), ("A_6", chain(6), 2), ("D_4", dn(4), 2), ("D_5", dn(5), 2),
                     ("D_6", dn(6), 2), ("D_7", dn(7), 2), ("E_6", en(6), 6), ("E_7", en(7), 6),
                     ("E_8", en(8), 6)]:
    a, b, m, n = roots_search(Q, top), roots_reflect(Q), minors(Q), Q[0]
    formula = n * (n + 1) // 2 if name[0] == "A" else n * (n - 1) if name[0] == "D" else "-"
    print(f"{name}: search {len(a)}, reflection {len(b)}, formula {formula}, top {s(b[-1])}, minors {m}")
    intervals = {tuple(int(i <= j < k) for j in range(n)) for i in range(n) for k in range(i + 1, n + 1)}
    assert a == b and min(m) > 0 and formula in (len(a), "-") and (name[0] != "A" or set(a) == intervals)
    counts.append(len(a))
for name, Q, dl in [("Kronecker", KRON, (1, 1)), ("four lines", D4X, (1, 2, 1, 1, 1)),
                    ("E~_6", (7, [(0, 1), (1, 2), (2, 3), (3, 4), (2, 5), (5, 6)]), (1, 2, 3, 2, 1, 2, 1)),
                    ("E~_7", (8, [(i, i + 1) for i in range(6)] + [(3, 7)]), (1, 2, 3, 4, 3, 2, 1, 2)),
                    ("E~_8", (9, [(i, i + 1) for i in range(7)] + [(2, 8)]), (2, 4, 6, 5, 4, 3, 2, 1, 3))]:
    m = minors(Q)
    print(f"{name}: q({s(dl)}) = {q(Q, dl)}, minors {m}")
    assert q(Q, dl) == 0 and m[-1] == 0 and min(m[:-1]) > 0
print("Tits count dim Rep, dim GL, q:")
for name, Q, d in [("A_3 111", A3, (1, 1, 1)), ("D_4 1211", D4, (1, 2, 1, 1)),
                   ("Kronecker 11", KRON, (1, 1)), ("four lines 12111", D4X, (1, 2, 1, 1, 1))]:
    rep, gl = sum(d[a] * d[b] for a, b in Q[1]), sum(x * x for x in d)
    print(f"  {name}: {rep}, {gl}, {gl - rep}")
print("iso classes over F_p by Burnside against splittings into roots:")
for name, Q, d, p in [("A_3", A3, (1, 1, 1), 2), ("A_3", A3, (1, 2, 1), 2), ("A_3", A3, (2, 2, 2), 2),
                      ("1->2<-3", A3b, (1, 1, 1), 2), ("1->2<-3", A3b, (1, 2, 1), 3),
                      ("D_4", D4, (1, 2, 1, 1), 2), ("D_4", D4, (1, 2, 1, 1), 3), ("D_4", D4, (1, 2, 2, 1), 2)]:
    c, sp = classes(Q, d, p), splittings(d, roots_search(Q, max(d)))
    print(f"  {name} {s(d)} over F_{p}: {c} classes, {sp} splittings")
    assert c == sp                               # Gabriel plus Krull-Schmidt, by brute force
k2, k3, k5 = (classes(KRON, (1, 1), p) for p in (2, 3, 5))
f2, f3 = classes(D4X, (1, 2, 1, 1, 1), 2), classes(D4X, (1, 2, 1, 1, 1), 3)
neg = [d for d in box(3, 2) if q(A3, tuple(x - 1 for x in d)) == 1]
print(f"mistake 1, negative vectors allowed: {len(neg)} solutions of q = 1 for A_3, not 6")
print(f"mistake 2, Kronecker 11 over F_2, F_3, F_5: {k2}, {k3}, {k5} classes, "
      f"splittings {splittings((1, 1), [(1, 0), (0, 1)])}")
print(f"mistake 3, four lines 12111 over F_2 and F_3: {f2} and {f3} classes, "
      f"splittings {splittings((1, 2, 1, 1, 1), roots_search(D4X, 2))}")
assert r3 == [(1, 0, 0), (0, 1, 0), (0, 0, 1), (1, 1, 0), (0, 1, 1), (1, 1, 1)]
assert counts[-3:] == [36, 63, 120] and len(r4) == 12 and r4[-1] == (1, 2, 1, 1)
assert len(neg) == 12 and (k2, k3, k5) == (4, 5, 7) and f3 > f2
print("ALL CHECKS PASS")

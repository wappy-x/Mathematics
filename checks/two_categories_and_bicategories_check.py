# 2-categories and bicategories -- the check behind the card.  Nothing is imported.
# Part 1, spans of finite sets.  A span from X to Y is its list of apex points,
# each a tuple (left foot, right foot, label).  Composing two spans is their
# pullback: the pairs whose middle feet match.  The span here is the machine
# "has a b appeared?": state 1 = no b yet, state 2 = a b seen; letters a, b.
# Part 2, the 2-category of categories, on one-object categories (groups):
# functors are homomorphisms, natural transformations are conjugating members.
STEP = [(1, 1, "a"), (1, 2, "b"), (2, 2, "a"), (2, 2, "b")]
X = (1, 2)

def comp(S, T):                      # pullback: s then t, where s's right foot is t's left foot
    return [(s[0], t[1], (s[2], t[2])) for s in S for t in T if s[1] == t[0]]

def counts(S):                       # the count matrix: apex points over each pair of feet
    return [[sum(1 for p in S if p[:2] == (x, y)) for y in X] for x in X]

def mul(A, B):
    return [[sum(A[i][k] * B[k][j] for k in range(2)) for j in range(2)] for i in range(2)]

def runs(n):                         # third road: run the machine on every word of length n
    M = [[0, 0], [0, 0]]
    for x in X:
        for w in range(2 ** n):      # bit i of w set means letter i is b
            q = x
            for i in range(n):
                if (w >> i) & 1: q = 2
            M[x - 1][q - 1] += 1
    return M

M = counts(STEP)
S2 = comp(STEP, STEP)
print(f"span STEP: apex {len(STEP)}, count matrix {M}")
print(f"STEP;STEP by pullback: apex {len(S2)}, count matrix {counts(S2)}")
print(f"matrix square {mul(M, M)}; runs on 2-letter words {runs(2)}")
print(f"plain product, no matching: apex {len(STEP) ** 2}; "
      f"entrywise square: apex {sum(M[i][j] ** 2 for i in range(2) for j in range(2))}")
L, R = comp(S2, STEP), comp(STEP, S2)
print(f"(STEP;STEP);STEP apex {len(L)}, {counts(L)}; STEP;(STEP;STEP) apex {len(R)}, {counts(R)}")
print(f"matrix cube {mul(mul(M, M), M)}; runs on 3-letter words {runs(3)}")
print(f"one run on abb from state 1: left {L[3]}, right {R[3]}")
print(f"the two bracketings are equal sets: {'yes' if set(L) == set(R) else 'no'}; "
      f"points in common: {len(set(L) & set(R))}")

def assoc(p):                        # the associator: ((x, y), z) -> (x, (y, z)), feet kept
    (x, y), z = p[2]
    return (p[0], p[1], (x, (y, z)))
img = [assoc(p) for p in L]
ok_assoc = sorted(img, key=str) == sorted(R, key=str) and len(set(img)) == len(L)
print(f"associator matches the {len(L)} points one for one, feet kept: {'yes' if ok_assoc else 'no'}")
ID = [(x, x, "id") for x in X]
IS = comp(ID, STEP)
unitor = [(p[0], p[1], p[2][1]) for p in IS]
print(f"identity span apex {len(ID)}, {counts(ID)}; ID;STEP apex {len(IS)}, equal to STEP: "
      f"{'yes' if set(IS) == set(STEP) else 'no'}; after the unitor: {'yes' if sorted(unitor) == sorted(STEP) else 'no'}")

def on_left(f): return lambda p: (p[0], p[1], (f((0, 0, p[2][0]))[2], p[2][1]))
def on_right(f): return lambda p: (p[0], p[1], (p[2][0], f((0, 0, p[2][1]))[2]))
def brackets(n): return 1 if n == 1 else sum(brackets(i) * brackets(n - i) for i in range(1, n))
F4 = comp(L, STEP)                   # (((s t) u) v)
short = [assoc(assoc(p)) for p in F4]
long = [on_right(assoc)(assoc(on_left(assoc)(p))) for p in F4]
print(f"pentagon: {brackets(4)} bracketings of 4 spans; on {len(F4)} points the 2-step route equals the 3-step route: {'yes' if short == long else 'no'}")

def mu(p, rule): return (p[0], p[1], rule(p[2]))     # a candidate STEP;STEP => STEP
seen = lambda d: "b" if "b" in d else "a"
parity = lambda d: "b" if d.count("b") == 1 else "a"
for name, rule in [("seen a b", seen), ("odd number of b", parity)]:
    off = [p for p in S2 if mu(p, rule) not in STEP]
    print(f"mu = {name}: pairs landing off STEP {len(off)} of {len(S2)}" + (f", {off[0]}" if off else ""))
mu_ok = all(mu(p, seen) in STEP for p in S2)
first = [mu((p[0], p[1], (seen(p[2][0]), p[2][1])), seen) for p in L]
then = [mu((p[0], p[1], (p[2][0], seen(p[2][1]))), seen) for p in map(assoc, L)]
assoc_ok = sum(x == y for x, y in zip(first, then))
units = sum(mu((p[0], p[1], ("a", p[2])), seen) == p and mu((p[0], p[1], (p[2], "a")), seen) == p for p in STEP)
print(f"monad laws: associativity on {len(L)} triples {assoc_ok}; unit laws on {len(STEP)} points {units}")

# Part 2.  Six rearrangements of 3 slots; c(p, q) is p after q.
G = [(0, 1, 2), (1, 0, 2), (0, 2, 1), (2, 1, 0), (1, 2, 0), (2, 0, 1)]
NAME = dict(zip(G, ["e", "s", "t", "u", "r", "r2"]))
def c(p, q): return tuple(p[q[i]] for i in range(3))
V = [(1, 0), (0, 1), (1, 1)]          # the nonzero vectors of F2 x F2
gl = set()
for k in range(16):                  # every 2-by-2 matrix over F2, entries k's four bits
    m = [(k >> i) & 1 for i in range(4)]
    im = [((m[0] * v[0] + m[1] * v[1]) % 2, (m[2] * v[0] + m[3] * v[1]) % 2) for v in V]
    if len(set(im)) == 3 and (0, 0) not in im: gl.add(tuple(V.index(w) for w in im))
print(f"invertible 2-by-2 matrices over F2: {len(gl)}, each a rearrangement of the 3 nonzero vectors; "
      f"all 6 rearrangements appear: {'yes' if gl == set(G) else 'no'}")
homs = []
for k in range(6 ** 6):              # every function G -> G, kept if it respects composing
    h = {G[i]: G[(k // 6 ** i) % 6] for i in range(6)}
    if all(h[c(p, q)] == c(h[p], h[q]) for p in G for q in G): homs.append(h)
cells = [(f, g, k) for f in range(len(homs)) for g in range(len(homs)) for k in G
         if all(c(homs[g][x], k) == c(k, homs[f][x]) for x in G)]
print(f"functors G -> G (homomorphisms): {len(homs)}; natural transformations: {len(cells)}")
two = sum(1 for a in cells for b in cells if c(b[2], homs[b[0]][a[2]]) == c(homs[b[1]][a[2]], b[2]))
bad_h = sum(1 for a in cells for b in cells if not all(c(homs[b[1]][homs[a[1]][x]], c(b[2], a[2]))
            == c(c(b[2], a[2]), homs[b[0]][homs[a[0]][x]]) for x in G))
print(f"horizontal composite, two formulas agree: {two} of {len(cells) ** 2}; "
      f"beta alpha without pushing alpha along h, not natural: {bad_h}")
quads = good = good_bad = 0
for a in cells:
    for a2 in [z for z in cells if z[0] == a[1]]:
        for b in cells:
            for b2 in [z for z in cells if z[0] == b[1]]:
                h, h1 = homs[b[0]], homs[b[1]]
                lhs = c(c(b2[2], b[2]), h[c(a2[2], a[2])])
                rhs = c(c(b2[2], h1[a2[2]]), c(b[2], h[a[2]]))
                quads += 1; good += lhs == rhs
                good_bad += c(c(b2[2], b[2]), c(a2[2], a[2])) == c(c(b2[2], a2[2]), c(b[2], a[2]))
print(f"interchange: {good} of {quads} quadruples agree; with beta alpha instead: {good_bad} agree")
sign = {p: (G[1] if NAME[p] in "stu" else G[0]) for p in G}          # odd moves to s, even to e
h1 = {p: c(c(G[2], sign[p]), G[2]) for p in G}                       # sign, conjugated by t
s, t, r = G[1], G[2], G[4]
lhs, hta = c(c(r, t), sign[c(t, s)]), c(t, s)
rhs = c(c(r, h1[t]), c(t, sign[s]))
print(f"worked quadruple: alpha = s, alpha' = t, beta = t, beta' = r, h = sign: alpha'alpha = {NAME[hta]}, h(alpha'alpha) = "
      f"{NAME[sign[hta]]}, beta'beta = {NAME[c(r, t)]}, left = {NAME[lhs]}; h'(alpha') = {NAME[h1[t]]}, "
      f"beta'h'(alpha') = {NAME[c(r, h1[t])]}, beta h(alpha) = {NAME[c(t, sign[s])]}, right = {NAME[rhs]}")

assert counts(S2) == mul(M, M) == runs(2) and len(S2) == 8             # pullback, matrix, machine
assert counts(L) == counts(R) == mul(mul(M, M), M) == runs(3) and len(L) == 16
assert set(L) != set(R) and ok_assoc and short == long                  # iso, not equal; pentagon
assert mu_ok and assoc_ok == 16 and units == 4                          # STEP is a monad: a category
assert len(homs) == 10 and len(cells) == len(homs) * 6 and sign in homs and h1 in homs and gl == set(G)
assert " ".join(NAME[v] for v in (hta, sign[hta], c(r, t), lhs, h1[t], c(r, h1[t]), c(t, sign[s]), rhs)) == "r2 e s s u t r2 s"
assert two == len(cells) ** 2 and good == quads == (10 * 6 * 6) ** 2 and lhs == rhs
print("ALL CHECKS PASS")

# Braided monoidal categories and the Yang-Baxter equation -- the check behind
# the card.  Only exact fractions are imported.  V has basis e1, e2, and a basis
# vector of V (x) V (x) V is written as a word such as "121".  The braid-form
# R-matrix acts on two neighbouring letters: it swaps them, multiplies a pair
# of equal letters by q, and leaves (q - 1/q) copies of a rising pair "12" behind.
from fractions import Fraction as Fr

def rmat(q): return [[q, 0, 0, 0], [0, q - 1 / q, 1, 0], [0, 1, 0, 0], [0, 0, 0, q]]
def eye(n): return [[Fr(int(i == j)) for j in range(n)] for i in range(n)]
def mul(a, b): return [[sum(a[i][k] * b[k][j] for k in range(len(b))) for j in range(len(b[0]))] for i in range(len(a))]
def kron(a, b):
    m = len(b)
    return [[a[i // m][j // m] * b[i % m][j % m] for j in range(len(a) * m)] for i in range(len(a) * m)]
def chain(ms):
    out = ms[0]
    for m in ms[1:]: out = mul(out, m)
    return out
def agree(a, b): return sum(x == y for ra, rb in zip(a, b) for x, y in zip(ra, rb))
def braid(r):                                    # entries where R12 R23 R12 = R23 R12 R23
    r12, r23 = kron(r, eye(2)), kron(eye(2), r)
    return agree(chain([r12, r23, r12]), chain([r23, r12, r23]))
def yn(c): return "yes" if c else "no"
def apply(m, v): return [sum(m[i][j] * v[j] for j in range(len(v))) for i in range(len(m))]
def step(vec, pos, q):                           # R on letters pos, pos + 1 of every word
    out = {}
    for w, c in vec.items():
        a, b = w[pos], w[pos + 1]
        terms = [(w[:pos] + b + a + w[pos + 2:], q if a == b else 1)]
        if a < b: terms.append((w, q - 1 / q))
        for t, k in terms: out[t] = out.get(t, 0) + c * k
    return {w: c for w, c in out.items() if c != 0}
def det(m):                                      # determinant by elimination
    m, d = [row[:] for row in m], Fr(1)
    for c in range(len(m)):
        p = next(r for r in range(c, len(m)) if m[r][c] != 0)
        if p != c: m[c], m[p], d = m[p], m[c], -d
        d *= m[c][c]
        for r in range(c + 1, len(m)):
            f = m[r][c] / m[c][c]
            m[r] = [x - f * y for x, y in zip(m[r], m[c])]
    return d

q = Fr(2)
R = rmat(q)
print(f"q = {q}; q - 1/q = {q - 1 / q}")
def rows(m): return " ".join("[" + ", ".join(str(x) for x in row) + "]" for row in m)
print("R at q = 2, rows: " + rows(R))
words2 = ["11", "12", "21", "22"]
def fmtv(v): return " + ".join(f"{c}*{w}" for w, c in sorted(v.items()))
print("R on words: " + "; ".join(w + " -> " + fmtv(step({w: Fr(1)}, 0, q)) for w in words2))
n1 = braid(R)
print(f"road 1, 8 x 8 matrices: R12 R23 R12 and R23 R12 R23 agree on {n1} of 64 entries")
pts = [Fr(2), Fr(3), Fr(1, 2), Fr(-1), Fr(1), Fr(4), Fr(-2)]   # q^3 times an entry: degree <= 6
n7 = sum(braid(rmat(x)) == 64 for x in pts)
print(f"braid relation at q = {', '.join(str(x) for x in pts)}: all 64 entries at {n7} of 7")
words3 = [a + b + c for a in "12" for b in "12" for c in "12"]
left = chain([kron(R, eye(2)), kron(eye(2), R), kron(R, eye(2))])
same = match = 0
for j, w in enumerate(words3):
    lhs = step(step(step({w: Fr(1)}, 0, q), 1, q), 0, q)
    rhs = step(step(step({w: Fr(1)}, 1, q), 0, q), 1, q)
    same += lhs == rhs
    match += lhs == {words3[i]: left[i][j] for i in range(8) if left[i][j] != 0}
print(f"road 2, words: both sides agree on {same} of 8 basis words; {match} of 8 match road 1")
for name, order in (("R12 R23 R12", (0, 1, 0)), ("R23 R12 R23", (1, 0, 1))):
    v, trail = {"112": Fr(1)}, []
    for pos in order:
        v = step(v, pos, q)
        trail.append(fmtv(v))
    print(f"word 112 through {name}: " + " | ".join(trail))
P = [[1, 0, 0, 0], [0, 0, 1, 0], [0, 1, 0, 0], [0, 0, 0, 1]]
Rf = mul(P, R)                                   # the unflipped R-matrix
f12, f23, p23 = kron(Rf, eye(2)), kron(eye(2), Rf), kron(eye(2), P)
f13 = chain([p23, f12, p23])
n3 = agree(chain([f12, f13, f23]), chain([f23, f13, f12]))
print(f"road 3, unflipped R' = P R: R'12 R'13 R'23 = R'23 R'13 R'12 on {n3} of 64 entries")
vecs = [([1, 0, 0, 0], "11"), ([0, 0, 0, 1], "22"), ([0, q, 1, 0], "2*12 + 21"), ([0, -1, q, 0], "-12 + 2*21")]
lams = []
for v, name in vecs:
    Rv = apply(R, v)
    k = next(i for i in range(4) if v[i] != 0)
    lam = Rv[k] / v[k]
    assert Rv == [lam * x for x in v], "not an eigenvector"
    lams.append(lam)
print("eigenvectors of R: " + ", ".join(f"{n} -> {l}" for (v, n), l in zip(vecs, lams)))
R2 = mul(R, R)
sq = [l * l for l in lams]
print(f"R^2 eigenvalues: {sq[0]} (three times), {sq[3]}")
tr2, ev_tr = sum(R2[i][i] for i in range(4)), sum(sq)
d2, ev_d = det(R2), sq[0] * sq[1] * sq[2] * sq[3]
print(f"trace of R^2: matrix {tr2}, eigenvalues {ev_tr}; determinant: elimination {d2}, eigenvalues {ev_d}")
print(f"R^2 equals the identity: {yn(R2 == eye(4))} (entries differing: {16 - agree(R2, eye(4))})")
Rinv = [[R[i][j] - (q - 1 / q) * (i == j) for j in range(4)] for i in range(4)]
print(f"under-crossing R^-1 = R - ({q - 1 / q}) id; R R^-1 = id: {yn(mul(R, Rinv) == eye(4))}")
print(f"over and under on 11: R gives {R[0][0]}*11, R^-1 gives {Rinv[0][0]}*11")
R1 = rmat(Fr(1))
print(f"q = 1: R equals the plain swap P: {yn(R1 == P)}; R^2 = id: {yn(mul(R1, R1) == eye(4))}")
S = [[1, 0, 0, 0], [0, 0, 1, 0], [0, 1, 0, 0], [0, 0, 0, -1]]  # e1 even, e2 odd
print(f"super swap S: braid relation {braid(S)} of 64; S^2 = id: {yn(mul(S, S) == eye(4))}; "
      f"S = P: {yn(S == P)}; S = P mod 2: {yn(all((x - y) % 2 == 0 for rs, rp in zip(S, P) for x, y in zip(rs, rp)))}")
s1, s2, s3 = kron(kron(R, eye(2)), eye(2)), kron(kron(eye(2), R), eye(2)), kron(eye(4), R)
print(f"B_4 on 16 dimensions: s1 s3 = s3 s1 on {agree(mul(s1, s3), mul(s3, s1))} of 256 entries; "
      f"s1 s2 s1 = s2 s1 s2 on {agree(chain([s1, s2, s1]), chain([s2, s1, s2]))} of 256")
mu = kron([[1 / q, 0], [0, q]], [[1 / q, 0], [0, q]])  # weights 1/q, q: the quantum trace
def closure(m, w): return sum(mul(mu, m)[i][i] for i in range(4)) / (q * q) ** w / (q + 1 / q)
t = 1 / (q * q)
tref, mirror = closure(chain([R, R, R]), 3), closure(chain([Rinv, Rinv, Rinv]), -3)
print(f"closing: weights {1 / q} and {q}, divide by {q * q} per crossing and by the loop {q + 1 / q}")
print(f"trefoil, closure of s1^3: {tref}; t + t^3 - t^4 at t = 1/4: {t + t ** 3 - t ** 4}")
print(f"mirror trefoil, from R^-1: {mirror}; at t = 4: {1 / t + 1 / t ** 3 - 1 / t ** 4}; unknot, closure of s1: {closure(R, 1)}")
def part(m, w): return [[sum(w[b] * m[2 * a + b][2 * c + b] for b in range(2)) for c in range(2)] for a in range(2)]   # close strand 2
wq, wi, wu = part(R, [1 / q, q]), part(Rinv, [1 / q, q]), part(R, [1, 1])
st = mul(kron(mu, [[1 / q, 0], [0, q]]), chain([kron(R, eye(2))] * 3 + [kron(eye(2), R)]))   # weighted s1^3 s2, 3 strands
stab = sum(st[i][i] for i in range(8)) / (q * q) ** 4 / (q + 1 / q)
print(f"closing strand 2: with weights R gives {rows(wq)}, R^-1 gives {rows(wi)}; without, R gives {rows(wu)}")
print(f"unweighted unknot {sum(R[i][i] for i in range(4)) / (q * q) / 2}, not 1; weights commute with R: {yn(mul(mu, R) == mul(R, mu))}; s1^3 s2 on 3 strands closes to {stab}")
nf, nt = braid(Rf), braid([[q, 0, 0, 0], [0, q - 1, 1, 0], [0, 1, 0, 0], [0, 0, 0, q]])
block = [[Fr(int(i == (j % 4) * 2 + j // 4)) for j in range(8)] for i in range(8)]   # abc -> bca
hexa = mul(kron(eye(2), R), kron(R, eye(2)))      # move a past b, then past c
print(f"mistake, unflipped R' in the braid relation: agree on {nf} of 64")
print(f"mistake, q - 1 in place of q - 1/q: agree on {nt} of 64")
print(f"mistake, plain block swap for V past V (x) V: hexagon agrees on {agree(block, hexa)} of 64")
print(f"mistake, over = under: R^2 sends 11 to {R2[0][0]}*11, not 1*11")
for qq in (Fr(3), Fr(1, 2), Fr(-1)):
    r = rmat(qq)
    print(f"try q = {qq}: q - 1/q = {qq - 1 / qq}; braid {braid(r)} of 64; R^2 eigenvalues {qq * qq} and {1 / (qq * qq)}; "
          f"R^2 = id: {yn(mul(r, r) == eye(4))}")
cross = lambda i, row: (40 + 40 * (i - 1) + 20, 40 + 40 * row + 20)
print("figure, crossings left " + " ".join(str(cross(i, r)) for r, i in enumerate((1, 2, 1)))
      + "; right " + " ".join(str((x + 200, y)) for x, y in (cross(i, r) for r, i in enumerate((2, 1, 2))))
      + "; twist " + " ".join(str((x + 380, y + 20)) for x, y in (cross(1, r) for r in (0, 1))))

assert n1 == 64 and same == 8 and match == 8 and n7 == 7, "braid relation, two roads, and for every q"
assert n3 == 64, "unflipped R satisfies the quantum Yang-Baxter equation"
assert tr2 == ev_tr == Fr(49, 4) and d2 == ev_d == 16, "eigenvalues of R^2 against trace and determinant"
assert R2 != eye(4) and mul(R1, R1) == eye(4), "braided at q = 2, symmetric at q = 1"
assert tref == t + t ** 3 - t ** 4 == stab and mirror == -188, "trefoil against the Jones polynomial, on 2 strands and on 3"
assert wq == [[q * q, 0], [0, q * q]] and wi == [[t, 0], [0, t]] and wu != wq, "weights close a strand of R to q^2 id"
assert nf < 64 and nt < 64 and agree(block, hexa) < 64, "each mistake must break something"
print("ALL CHECKS PASS")

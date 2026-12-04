# The quantum plane and q-binomial coefficients -- the check behind the card.  Standard library only.
# A polynomial in q is a list of integer coefficients from q^0 up.  Roads: q-Pascal against word
# inversions against the product formula; normal ordering in the plane by the rule yx -> q xy; subspaces
# of F_2^4 and F_3^4 by search, against ordered bases and row-reduced forms; quantum matrices by rewriting.
from fractions import Fraction as Fr
from itertools import product, combinations
from math import prod
def trim(a): return trim(a[:-1]) if len(a) > 1 and a[-1] == 0 else a
def padd(a, b): return trim([(a[i] if i < len(a) else 0) + (b[i] if i < len(b) else 0) for i in range(max(len(a), len(b)))])
def pmul(a, b): return trim([sum(a[i] * b[k - i] for i in range(len(a)) if 0 <= k - i < len(b)) for k in range(len(a) + len(b) - 1)])
def pdiv(a, b):                              # exact division by a polynomial with leading coefficient 1
    a, out = a[:], [0] * (len(a) - len(b) + 1)
    for i in range(len(out) - 1, -1, -1):
        out[i] = a[i + len(b) - 1]
        for j, y in enumerate(b): a[i + j] -= out[i] * y
    assert not any(a), "division left a remainder"
    return trim(out)
def qfact(n): return pmul(qfact(n - 1), [1] * n) if n else [1]  # [n]_q! = [1]_q [2]_q ... [n]_q
def ev(a, x, m=0): s = sum(c * x ** i for i, c in enumerate(a)); return s % m if m else s
def fp(a): return " + ".join(("" if c == 1 and i else str(c)) + ("" if i == 0 else "q" if i == 1 else f"q^{i}") for i, c in enumerate(a) if c)
# Road 1: the q-Pascal rule.  Road 2: words in x, y, one q per y standing before an x.  Road 3: product formula.
G = [[[1]]]
for n in range(1, 15):
    G.append([padd(G[n - 1][k] if k < n else [0], ([0] * (n - k) + G[n - 1][k - 1]) if k else [0]) for k in range(n + 1)])
for n in range(8):
    W = [[0] * (n * n + 1) for _ in range(n + 1)]
    for w in product("xy", repeat=n):
        W[w.count("x")][sum(1 for i in range(n) for j in range(i + 1, n) if w[i] == "y" and w[j] == "x")] += 1
    for k in range(n + 1):
        assert G[n][k] == trim(W[k]) == pdiv(qfact(n), pmul(qfact(k), qfact(n - k))), (n, k)
print("== Gaussian coefficients [n k]_q ==")
for k in range(5): print(f"[4 {k}] = {fp(G[4][k])}")
print("q-Pascal, word inversions and [n]!/([k]![n-k]!) agree for every n <= 7")
print("words with two x and two y, q to the number of y before x:", " ".join(w + ":" + str(sum(1 for i in range(4) for j in range(i + 1, 4) if w[i] == "y" and w[j] == "x")) for w in sorted({"".join(t) for t in product("xy", repeat=4) if t.count("x") == 2})))
print(f"q = 2: [1], [2], [3], [4] = {', '.join(str(ev([1] * j, 2)) for j in range(1, 5))}; [4]!/([2]! [2]!) = {ev(qfact(4), 2)}/({ev(qfact(2), 2)} x {ev(qfact(2), 2)}) = {ev(qfact(4), 2) // ev(qfact(2), 2) ** 2}")
print(f"at q = 1: [4 2] = {ev(G[4][2], 1)}; at q = 2: {' + '.join(str(c * 2 ** i) for i, c in enumerate(G[4][2]))} = {ev(G[4][2], 2)}")
def nf(el, R):                               # normal form: rewrite a pair that has a rule, until none is left
    out, todo = {}, list(el.items())
    while todo:
        w, c = todo.pop()
        i = next((i for i in range(len(w) - 1) if w[i:i + 2] in R), None)
        if i is None: out[w] = out.get(w, 0) + c; continue
        todo += [(w[:i] + v + w[i + 2:], c * c2) for c2, v in R[w[i:i + 2]]]
    return {w: c for w, c in sorted(out.items()) if c}
def mul(e, f, R): return nf({u + v: c * d for u, c in e.items() for v, d in f.items()}, R)
def comb(e, f, R, s=1): return nf({w: e.get(w, 0) + s * f.get(w, 0) for w in set(e) | set(f)}, R)
def lin(*t): return {w: Fr(c) for c, w in t}
def fe(e):                                   # print an element, x x x as x^3
    s = ""
    for w, c in e.items():
        r = "".join(ch + (f"^{n}" if n > 1 else "") for ch, n in
                    [(w[i], len(w[i:]) - len(w[i:].lstrip(w[i]))) for i in range(len(w)) if i == 0 or w[i] != w[i - 1]])
        t = ("" if abs(c) == 1 and w else str(abs(c))) + r
        s += (" - " if c < 0 else " + ") + t if s else ("-" if c < 0 else "") + t
    return s or "0"
def power(n, q): return mul(power(n - 1, q), lin((1, "x"), (1, "y")), {"yx": [(Fr(q), "xy")]}) if n else {"": Fr(1)}
print("== the quantum plane, yx = q xy ==")
e = power(4, 2); print("q = 2: (x + y)^4 =", fe(e))
assert all(e["x" * k + "y" * (4 - k)] == ev(G[4][k], 2) for k in range(5))
for n in (2, 4, 3): print(f"q = -1: (x + y)^{n} =", fe(power(n, -1)))
assert power(2, -1) == lin((1, "xx"), (1, "yy")) and power(4, -1)["xxyy"] == 2
assert mul(lin((1, "y")), lin((1, "xx")), {"yx": [(-1, "xy")]}) == lin((1, "xxy"))
print("q = -1: y x^2 = x^2 y, so x^2 commutes with both letters")
gi = lambda a: "%d + %di" % (sum(c * [1, 0, -1, 0][i % 4] for i, c in enumerate(a)), sum(c * [0, 1, 0, -1][i % 4] for i, c in enumerate(a)))
print("q = -1 (order 2): [4 1], [4 2], [4 3] =", ", ".join(str(ev(G[4][k], -1)) for k in (1, 2, 3)))
print("q = i (order 4): [4 1], [4 2], [4 3] =", ", ".join(gi(G[4][k]) for k in (1, 2, 3)))
assert all(gi(G[4][k]) == "0 + 0i" for k in (1, 2, 3)) and ev(G[4][2], -1) == 2
for q, n in [(2, 3), (3, 6), (1, 7), (-1, 14)]:
    r = [ev(G[n][k], q, 7) for k in range(1, n)]; assert r == [0] * (n - 1)
    print(f"q = {q} in F_7 (order {next(d for d in range(1, 7) if q ** d % 7 == 1)}): [{n} k] for 0 < k < {n} =", ", ".join(map(str, r)))
print("== subspaces of F_p^4 ==")
def subspaces(p, n):                         # dimension k + 1: span of a k-dimensional one and one more vector
    vecs, lev = list(product(range(p), repeat=n)), [{(tuple([0] * n),)}]
    for _ in range(n):
        lev.append({tuple(sorted({tuple((s[i] + t * v[i]) % p for i in range(n)) for s in S for t in range(p)}))
                    for S in lev[-1] for v in vecs if v not in S})
    return [len(L) for L in lev]
def bases(p, n, k):                          # ordered lists of k independent vectors, in F_p^n and in F_p^k
    return prod(p ** n - p ** i for i in range(k)), prod(p ** k - p ** i for i in range(k))
for p in (2, 3):
    cnt = subspaces(p, 4)
    assert cnt == [ev(G[4][k], p) for k in range(5)] == [bases(p, 4, k)[0] // bases(p, 4, k)[1] for k in range(5)]
    print(f"F_{p}^4: subspaces of dimension 0..4 = {', '.join(map(str, cnt))}; all {sum(cnt)}")
print("ordered bases: 15 x 14 = {} pairs, each plane has 3 x 2 = {}, so {} planes".format(*bases(2, 4, 2), bases(2, 4, 2)[0] // bases(2, 4, 2)[1]))
free = lambda n, piv: sum(n - 1 - c - sum(1 for d in piv if d > c) for c in piv)
for n in range(1, 7):
    for k in range(n + 1):
        f = [0] * (k * (n - k) + 1)
        for piv in combinations(range(n), k): f[free(n, piv)] += 1
        assert trim(f) == G[n][k]
print("row-reduced 2 x 4, free entries by pivot columns:", " ".join(f"{a + 1}{b + 1}:{free(4, (a, b))}" for a, b in combinations(range(4), 2)))
print(f"q = 6: [4 2]_6 = {ev(G[4][2], 6)}, but no field has 6 elements")
def qm(q, qp):                               # O_q(M_2) in a..d and a copy A..D; the plane x, y with its own qp
    R = {"yx": [(qp, "xy")]}
    for a, b, c, d in ("abcd", "ABCD"):
        R.update({b + a: [(q, a + b)], c + a: [(q, a + c)], c + b: [(1, b + c)], d + b: [(q, b + d)],
                  d + c: [(q, c + d)], d + a: [(1, a + d), (q - 1 / q, b + c)]})
    R.update({u + l: [(1, l + u)] for u in "ABCDxy" for l in "abcd"})   # the two tensor factors commute
    return R
def sub(rel, im, R, rev=False):              # put images in for letters; rev = an anti-map such as S
    out = {}
    for w, c in rel.items():
        t = {"": c}
        for ch in (reversed(w) if rev else w): t = mul(t, im[ch], R)
        out = comb(out, t, R)
    return out
q = Fr(2); R = qm(q, q); g = {ch: lin((1, ch)) for ch in "abcd"}
rels = [lin((1, "ba"), (-q, "ab")), lin((1, "ca"), (-q, "ac")), lin((1, "cb"), (-1, "bc")),
        lin((1, "db"), (-q, "bd")), lin((1, "dc"), (-q, "cd")), lin((1, "da"), (-1, "ad"), (1 / q - q, "bc"))]
print(f"== quantum matrices O_q(M_2), q = {q} ==")
rw = lambda w, i: {w[:i] + v + w[i + 2:]: c for c, v in R[w[i:i + 2]]}
assert all(nf(rw(t, 0), R) == nf(rw(t, 1), R) for t in ["dcb", "dca", "dba", "cba"])
print("overlaps dcb, dca, dba, cba each rewrite to one normal form: basis a^i b^j c^k d^l")
qmove = lambda X, Y, R: comb(mul(Y, X, R), mul(X, Y, R), R, -q)
X, Y, X2, Y2 = lin((1, "ax"), (1, "by")), lin((1, "cx"), (1, "dy")), lin((1, "ax"), (1, "cy")), lin((1, "bx"), (1, "dy"))
assert qmove(X, Y, R) == {} == qmove(X2, Y2, R)
print("columns and rows both keep yx = q xy: y'x' - q x'y' = 0")
D = {"a": lin((1, "aA"), (1, "bC")), "b": lin((1, "aB"), (1, "bD")), "c": lin((1, "cA"), (1, "dC")), "d": lin((1, "cB"), (1, "dD"))}
assert all(sub(r, D, R) == {} for r in rels); print("Delta respects all six relations")
det = lin((1, "ad"), (-1 / q, "bc")); assert nf(lin((1, "da"), (-q, "bc")), R) == det
assert all(comb(mul(det, g[z], R), mul(g[z], det, R), R, -1) == {} for z in "abcd")
print(f"det_q = {fe(det)} = da - {q}bc; it commutes with a, b, c, d")
assert sub(det, D, R) == mul(det, lin((1, "AD"), (-1 / q, "BC")), R)
assert sub(det, {"a": {"": 1}, "b": {}, "c": {}, "d": {"": 1}}, R) == {"": 1}
print("Delta(det_q) = det_q (x) det_q and eps(det_q) = 1")
def anti(sb):                                # S on the generators; the matrices S(T) T and T S(T)
    S, T = {"a": g["d"], "b": lin((sb, "b")), "c": lin((-1 / q, "c")), "d": g["a"]}, ["ab", "cd"]
    st = lambda i, j: comb(mul(S[T[i][0]], g[T[0][j]], R), mul(S[T[i][1]], g[T[1][j]], R), R)
    ts = lambda i, j: comb(mul(g[T[i][0]], S[T[0][j]], R), mul(g[T[i][1]], S[T[1][j]], R), R)
    return S, [[st(i, j) for j in (0, 1)] for i in (0, 1)], [[ts(i, j) for j in (0, 1)] for i in (0, 1)]
S, L, Rt = anti(-q)
assert L == Rt == [[det, {}], [{}, det]] and all(sub(r, S, R, rev=True) == {} for r in rels)
print("S(a) = d, S(b) = -qb, S(c) = -c/q, S(d) = a: S(T) T = T S(T) = det_q I; S reverses the relations")
print("q = 1: da =", fe(nf(lin((1, "da")), qm(Fr(1), 1))), "; det_q = ad - bc; S(T) = adjugate")
print("== what breaks ==")
print("commuting entries on the q = 2 plane: y'x' - 2x'y' =", fe(qmove(X, Y, qm(Fr(1), q))))
wd = lin((1, "ad"), (-1, "bc"))
print("ad - bc in place of det_q: (ad - bc)a - a(ad - bc) =", fe(comb(mul(wd, g["a"], R), mul(g["a"], wd, R), R, -1)))
print("S(b) = -b: entry 1,2 of S(T) T =", fe(anti(-1)[1][0][1]))
print("ALL CHECKS PASS")

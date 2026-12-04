# Universal enveloping algebra of sl_2 -- the check behind the card.  Standard
# library only.  An element of U(sl_2) is a dict {word: integer coefficient}, a
# word being a string over the letters e < h < f.  Three rules rewrite fe, he
# and fh.  Rewriting, operators, tensors and ranks are all written out here.
ORD, BIG = "ehf", 1000003                        # letter order; a large prime
RULES = {"fe": {"ef": 1, "h": -1}, "he": {"eh": 1, "e": 2}, "fh": {"hf": 1, "f": 2}}
BAD = {"fe": {"ef": 1, "h": -1}, "he": {"eh": 1, "e": 2}, "fh": {"hf": 1, "f": -2}}
def key(w): return (-len(w), [ORD.index(c) for c in w])
def add(p, w, c):
    p[w] = p.get(w, 0) + c
    if p[w] == 0: del p[w]
def lin(*terms):                                 # sum of (number, element) pairs
    out = {}
    for a, p in terms:
        for w, c in p.items(): add(out, w, a * c)
    return out
def mul(p, q): return lin(*((a * b, {u + v: 1}) for u, a in p.items() for v, b in q.items()))
def rewrite(p, w, i, rules):                     # fire one rule on w[i:i+2]
    p = dict(p); c = p.pop(w)
    for v, a in rules[w[i:i + 2]].items(): add(p, w[:i] + v + w[i + 2:], c * a)
    return p
def spots(w, rules): return [i for i in range(len(w) - 1) if w[i:i + 2] in rules]
def nf(p, rules=RULES, right=False):             # largest word first, leftmost or rightmost spot
    while True:
        red = sorted((w for w in p if spots(w, rules)), key=key)
        if not red: return p
        s = spots(red[0], rules); p = rewrite(p, red[0], s[-1] if right else s[0], rules)
def show(p):
    out = ""
    for w in sorted(p, key=key):
        c, s, i = p[w], "", 0
        while i < len(w):
            j = i
            while j < len(w) and w[j] == w[i]: j += 1
            s += w[i] + (f"^{j - i}" if j > i + 1 else ""); i = j
        out += (" - " if c < 0 else " + ") + ("" if abs(c) == 1 and s else str(abs(c))) + s
    return (out[3:] if out[1] == "+" else "-" + out[3:]) if out else "0"
def words(n): return [""] if n == 0 else [w + c for w in words(n - 1) for c in ORD]
def mons(d): return [("e" * a + "h" * b + "f" * (k - a - b)) for k in range(d + 1) for a in range(k + 1) for b in range(k + 1 - a)]
def rho(n, x):                                   # x acting on V_n, basis x^(n-k) y^k
    m = [[0] * (n + 1) for _ in range(n + 1)]
    for k in range(n + 1):
        if x == "h": m[k][k] = n - 2 * k
        if x == "e" and k: m[k - 1][k] = k
        if x == "f" and k < n: m[k + 1][k] = n - k
    return m
def mm(a, b): return [[sum(a[i][t] * b[t][j] for t in range(len(b))) for j in range(len(b))] for i in range(len(a))]
def eye(n): return [[int(i == j) for j in range(n)] for i in range(n)]
def kron(a, b): return [[a[i // len(b)][j // len(b)] * b[i % len(b)][j % len(b)] for j in range(len(a) * len(b))] for i in range(len(a) * len(b))]
def act(p, gen, n):                              # an element of U as an n x n matrix
    out = [[0] * n for _ in range(n)]
    for w, c in p.items():
        m = eye(n)
        for ch in w: m = mm(m, gen[ch])
        out = [[out[i][j] + c * m[i][j] for j in range(n)] for i in range(n)]
    return out
def delta(p):                                    # algebra map with x -> x(x)1 + 1(x)x
    out = {}
    for w, c in p.items():
        t = {("", ""): c}
        for ch in w:
            t2 = {}
            for (a, b), v in t.items():
                add(t2, (a + ch, b), v); add(t2, (a, b + ch), v)
            t = t2
        for k, v in t.items(): add(out, k, v)
    return out
def nf2(t):                                      # rewrite inside each tensor factor
    out = {}
    for (a, b), c in t.items():
        for u, x in nf({a: 1}).items():
            for v, y in nf({b: 1}).items(): add(out, (u, v), c * x * y)
    return out
def anti(p): return lin(*((c * (-1) ** len(w), {w[::-1]: 1}) for w, c in p.items()))
def rank(rows, q):                               # Gaussian elimination modulo a prime q
    keys = sorted({k for r in rows for k in r}); m = [[r.get(k, 0) % q for k in keys] for r in rows]; rk = 0
    for col in range(len(keys)):
        piv = next((i for i in range(rk, len(m)) if m[i][col]), None)
        if piv is None: continue
        m[rk], m[piv] = m[piv], m[rk]; inv = pow(m[rk][col], q - 2, q)
        for i in range(len(m)):
            if i != rk and m[i][col]:
                f = m[i][col] * inv % q; m[i] = [(x - f * y) % q for x, y in zip(m[i], m[rk])]
        rk += 1
    return rk
def yn(b): return "yes" if b else "no"
def frac(v): return str(v // 2) if v % 2 == 0 else f"{v}/2"
r1 = nf(rewrite({"fhe": 1}, "fhe", 0, RULES)); r2 = nf(rewrite({"fhe": 1}, "fhe", 1, RULES))
print("rules: " + ", ".join(f"{l} -> {show(r)}" for l, r in RULES.items()))
print("overlaps: " + ", ".join(a + b[1] for a in RULES for b in RULES if a[1] == b[0]))
print(f"(fh)e ends at {show(r1)}\nf(he) ends at {show(r2)}; resolves: {yn(r1 == r2)}")
cnt = [sum(1 for w in words(n) if not spots(w, RULES)) for n in range(5)]
tri = [(n + 1) * (n + 2) // 2 for n in range(5)]
print(f"irreducible words of length 0..4: {cnt}; commuting monomials (n+1)(n+2)/2: {tri}")
ordered = all(w == "".join(sorted(w, key=ORD.index)) for n in range(5) for w in words(n) if not spots(w, RULES))
agree = all(nf({w: 1}) == nf({w: 1}, right=True) for n in range(5) for w in words(n))
print(f"every irreducible word is e^a h^b f^c: {yn(ordered)}; leftmost and rightmost agree on {sum(3 ** n for n in range(5))} words: {yn(agree)}")
P = mons(3); gens = {n: {x: rho(n, x) for x in ORD} for n in range(5)}
rows = [{f"{n},{i},{j}": v for n in range(4) for i, r in enumerate(act({m: 1}, gens[n], n + 1)) for j, v in enumerate(r)} for m in P]
r20, r4 = rank(rows, BIG), rank([{f"{i},{j}": v for i, r in enumerate(act({m: 1}, gens[1], 2)) for j, v in enumerate(r)} for m in P], BIG)
print(f"the {len(P)} monomials e^a h^b f^c of degree <= 3 as operators on V_0..V_3: rank {r20}")
c2 = {"ef": 2, "fe": 2, "hh": 1}; cas = nf(c2)
com = [nf(lin((1, mul(c2, {x: 1})), (-1, mul({x: 1}, c2)))) for x in ORD]
print(f"2C = 2ef + 2fe + h^2 rewrites to {show(cas)}; [2C, e], [2C, h], [2C, f]: {', '.join(show(c) for c in com)}")
vals = [act(c2, gens[n], n + 1)[0][0] for n in range(1, 5)]
scal = all(act(c2, gens[n], n + 1) == [[vals[n - 1] * x for x in r] for r in eye(n + 1)] for n in range(1, 5))
print(f"C on V_1..V_4: {', '.join(frac(v) for v in vals)}; a multiple of the identity each time: {yn(scal)}")
print(f"into 2 x 2 matrices: e^2 -> {act({'ee': 1}, gens[1], 2)}, ef -> {act({'ef': 1}, gens[1], 2)}; the 20 monomials span rank {r4}")
dl = [nf2(delta(lin((1, {l: 1}), (-1, r)))) for l, r in RULES.items()]
sl = [nf(anti(lin((1, {l: 1}), (-1, r)))) for l, r in RULES.items()]
ax = [nf(lin(*((c, mul(anti({a: 1}), {b: 1})) for (a, b), c in delta({m: 1}).items()))) for m in P]
print(f"Delta of the three relations rewrites to {', '.join(map(show, dl))}; S of them to {', '.join(map(show, sl))}")
print(f"S(ef) = fe = {show(nf(anti({'ef': 1})))}; m(S x id)Delta = epsilon on all {len(P)} monomials: {yn(ax == [{'': 1}] + [{}] * 19)}")
two = {x: [[a + b for a, b in zip(r, s)] for r, s in zip(kron(gens[1][x], eye(2)), kron(eye(2), gens[1][x]))] for x in ORD}
M = act(c2, two, 4); tr = sum(M[i][i] for i in range(4))
ok2 = mm(M, [[M[i][j] - 8 * (i == j) for j in range(4)] for i in range(4)]) == [[0] * 4 for _ in range(4)]
print(f"two electrons: trace of 2 Delta(C) = {tr}, 2 Delta(C) (2 Delta(C) - 8) = 0: {yn(ok2)}; C = 4 on {tr // 8} states, 0 on {4 - tr // 8}")
print(f"adding the two Casimirs instead: C = {frac(vals[0] * 2)} on all 4 states")
print(f"e^2 on one electron: {act({'ee': 1}, gens[1], 2)}; Delta(e^2) sends down-down to {act({'ee': 1}, two, 4)[0][3]} up-up")
bino = {p: [delta({"e" * p: 1})[("e" * i, "e" * (p - i))] for i in range(1, p)] for p in (2, 3, 5)}
print("middle coefficients of Delta(e^p): " + "; ".join(f"p = {p}: {b}" for p, b in bino.items())
      + f"; all zero mod p: {yn(all(c % p == 0 for p, b in bino.items() for c in b))}")
def prim(d): return [lin((1, nf2(delta({m: 1}))), (-1, {(m, ""): 1}), (-1, {("", m): 1})) for m in mons(d)]
kq, k2, k3 = 20 - rank(prim(3), BIG), 10 - rank(prim(2), 2), 20 - rank(prim(3), 3)
print(f"primitive elements of degree <= 3 over Q: dimension {kq}; over F_2, degree <= 2: {k2}; over F_3, degree <= 3: {k3}")
b1 = nf(rewrite({"fhe": 1}, "fhe", 0, BAD), BAD); b2 = nf(rewrite({"fhe": 1}, "fhe", 1, BAD), BAD)
print(f"mistake, [h, f] = 2f breaks Jacobi: the two ends of fhe differ by {show(lin((1, b1), (-1, b2)))}")
assert r1 == r2 and cnt == tri and ordered and agree      # diamond lemma: overlap and two strategies
assert r20 == 20 and r4 == 4                               # PBW independence, seen from outside
assert com == [{}] * 3 and scal and vals == [n * (n + 2) for n in range(1, 5)]
assert dl == [{}] * 3 and sl == [{}] * 3 and ax == [{"": 1}] + [{}] * 19
assert tr == 24 and ok2 and kq == 3 and k2 == 6 and k3 == 6 and b1 != b2
assert all(prim(1)[i] == {} for i in (1, 2, 3)) and all(c % p == 0 for p, b in bino.items() for c in b)
print("ALL CHECKS PASS")

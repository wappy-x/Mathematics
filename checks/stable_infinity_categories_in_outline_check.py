# Stable infinity-categories in outline -- the check behind the card.  Standard library only.
# Chain complexes over the field F_p (p = 7) model the stable infinity-category D(k).
# f : F_7^2 -> F_7^3 sends (x, y) to (x+y, 2(x+y), 3(x+y)), so it has rank 1.
# Road 1: homology dimensions from ranks (row reduction).  Road 2: the cofibre built as a
# pushout and the fibre built as a pullback, every vector listed and counted.  Road 3: Euler.
from itertools import product

def vecs(n, p):
    return list(product(range(p), repeat=n))

def apply(m, v, p):
    return tuple(sum(a * b for a, b in zip(row, v)) % p for row in m)

def add(u, v, p):
    return tuple((a + b) % p for a, b in zip(u, v))

def rank(m, p):
    m, r = [list(row) for row in m], 0
    for c in range(len(m[0])):
        piv = next((i for i in range(r, len(m)) if m[i][c] % p), None)
        if piv is None:
            continue
        m[r], m[piv] = m[piv], m[r]
        inv = next(a for a in range(1, p) if a * m[r][c] % p == 1)
        m[r] = [a * inv % p for a in m[r]]
        for i in range(len(m)):
            t = m[i][c]
            if i != r and t % p:
                m[i] = [(a - t * b) % p for a, b in zip(m[i], m[r])]
        r += 1
    return r

def logp(n, p):  # n = p^k exactly; return k
    k = 0
    while n > 1:
        assert n % p == 0
        n, k = n // p, k + 1
    return k

def study(F, p):
    X, Y, z = vecs(2, p), vecs(3, p), (0, 0, 0)
    fx = {x: apply(F, x, p) for x in X}
    r = rank(F, p)
    # road 1. cofibre (cone): F_p^2 in degree 1 -> F_p^3 in degree 0 by f.
    # fibre (cocone): F_p^2 in degree 0 -> F_p^3 in degree -1 by -f.  H_n = dim - rank out - rank in.
    cof = (2 - r, 3 - r)
    fib = (2 - rank([[-a % p for a in row] for row in F], p), 3 - r)
    # road 2a. pushout of 0 <- X -> Y, with X -> 0 swapped for X -> CX (X in degrees 1 and 0).
    # Degree 0 is (X + Y) / {(x, -f x)}: the class of (x, y) is y + f x.  d(x) = class of (x, 0).
    P0 = {add(y, fx[x], p) for x in X for y in Y}
    Z1 = [x for x in X if fx[x] == z]
    B0 = {fx[x] for x in X}
    po = (len(Z1), len(P0) // len(B0))
    # road 2b. pullback of X -> Y <- 0, with 0 -> Y swapped for PY -> Y (Y in degrees 0 and -1).
    # Degree 0 is {(x, a) : f x + a = 0}, degree -1 is Y, and d(x, a) = a.
    K0 = [(x, a) for x in X for a in Y if add(fx[x], a, p) == z]
    pb = (len([k for k in K0 if k[1] == z]), len(Y) // len({a for _, a in K0}))
    # fill-ins c : cone(f) -> X[1] for the map of triangles (f, g, c) into the rotated triangle.
    # c is a 2 x 2 matrix phi in degree 1.  (Sigma f) c is null-homotopic iff every row of F phi
    # lies in the row space of F; c itself is null-homotopic iff every row of phi does.
    rows = {tuple(sum(v[i] * F[i][j] for i in range(3)) % p for j in range(2)) for v in Y}
    mats = list(product(X, repeat=2))
    Fphi = lambda ph: [tuple(sum(F[i][k] * ph[k][j] for k in range(2)) % p for j in range(2)) for i in range(3)]
    valid = [ph for ph in mats if all(w in rows for w in Fphi(ph))]
    null = [ph for ph in mats if all(w in rows for w in ph)]
    assert all(ph in set(valid) for ph in null) and len(valid) % len(null) == 0
    return dict(all=len(mats), r=r, cof=cof, fib=fib, po=po, pb=pb, valid=len(valid), null=len(null),
                fills=len(valid) // len(null), X=X, Y=Y, fx=fx,
                delta_null=((1, 0), (0, 1)) in null)

def show(label, *vals):
    print(f"{label:<48}" + " ".join(str(v) for v in vals))

P = 7
F = [[1, 1], [2, 2], [3, 3]]
s = study(F, P)
X, Y, fx = s["X"], s["Y"], s["fx"]
show("rank of f over F_7", s["r"])
show("vectors in X = F_7^2, in Y = F_7^3", len(X), len(Y))
show("road 1 cofibre dims H_1 H_0 (ranks)", *s["cof"])
show("road 2 cofibre sizes H_1 H_0 (pushout)", *s["po"])
show("road 1 fibre dims H_0 H_-1 (ranks)", *s["fib"])
show("road 2 fibre sizes H_0 H_-1 (pullback)", *s["pb"])
assert tuple(logp(n, P) for n in s["po"]) == s["cof"] == (1, 2)
assert tuple(logp(n, P) for n in s["pb"]) == s["fib"] == s["cof"]  # same groups, one degree lower
# road 3: Euler of the chain groups against Euler of the homology counted in road 2
chain, hom = logp(len(Y), P) - logp(len(X), P), logp(s["po"][1], P) - logp(s["po"][0], P)
fchain, fhom = logp(len(X), P) - logp(len(Y), P), logp(s["pb"][0], P) - logp(s["pb"][1], P)
show("Euler cofibre: chain 3-2, homology 2-1", chain, hom)
show("Euler fibre: chain 2-3, homology 1-2", fchain, fhom)
assert chain == hom == 1 and fchain == fhom == -hom
# the pushout square X -> Y, 0 -> C is also a pullback: fib(g : Y -> C) recovers X.
# fib(g) has (y, x) in degree 0 (dimension 5), C_0 = F_7^3 in degree -1, and d(y, x) = y - f x.
neg = lambda v: tuple(-a % P for a in v)
cyc = [(y, x) for y in Y for x in X if add(y, neg(fx[x]), P) == (0, 0, 0)]
img = {add(y, neg(fx[x]), P) for y in Y for x in X}
G = [[int(i == j) for j in range(3)] + [-a % P for a in F[i]] for i in range(3)]
show("fib(Y -> C) dims H_0 H_-1 (ranks)", 5 - rank(G, P), 3 - rank(G, P))
show("fib(Y -> C) sizes H_0 H_-1 (counted)", len(cyc), len(Y) // len(img))
assert len(cyc) == len(X) and {(fx[x], x) for x in X} == set(cyc)
# what breaks
strict = len({fx[x] for x in X})          # plain vector spaces: pullback of Y -> coker <- 0 is im f
show("strict pullback |im f| against |X|", strict, len(X))
ker = [x for x in X if fx[x] == (0, 0, 0)]  # keep degrees >= 0: the fibre shrinks to ker f
quot = len(X) // len(ker)                  # and its cofibre in X is X / ker f
show("degrees >= 0: |fibre|, |X/ker f| against |Y|", len(ker), quot, len(Y))
assert strict != len(X) and quot != len(Y)
show("fill-in maps phi: all, allowed, null, classes", s["all"], s["valid"], s["null"], s["fills"])
show("fill-in classes, formula 7^(dim ker f)^2", P ** (s["cof"][0] ** 2))
assert s["fills"] == P ** (s["cof"][0] ** 2) == 7 and not s["delta_null"]
# try changing
for name, F2, p2 in [("rank 0, f = 0", [[0, 0]] * 3, 7), ("rank 2", [[1, 0], [0, 1], [1, 1]], 7),
                     ("p = 2", F, 2)]:
    t = study(F2, p2)
    eu = logp(t["po"][1], p2) - logp(t["po"][0], p2)   # Euler of the counted homology; chain 3 - 2 = 1
    show(f"try {name}: cofibre dims, Euler", *t["cof"], eu)
    show(f"try {name}: sizes H_1 H_0, fill-ins", *t["po"], t["fills"])
    assert t["fills"] == p2 ** (t["cof"][0] ** 2) and eu == 1
    assert tuple(logp(n, p2) for n in t["pb"]) == t["fib"] == t["cof"]
print("ALL CHECKS PASS")

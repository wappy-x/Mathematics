# Graded and filtered rings -- the check behind the card.  Standard library only.
# Key (e, i, j) = t^e x^i d^j in the Rees ring of A_1, d x = x d + t^2: t = 1 gives A_1, t = 0
# gives gr A_1 = Q[x, y].  Roads: products against operators on polynomials; V^n word by word
# against 1/(1-t)^3; top parts against commuting products; quantum-plane rewriting vs 1/(1-t)^2.
from itertools import product
from math import comb, factorial
P = 1_000_003

def mul(a, b):                     # d^j x^c = sum_k k! C(j,k) C(c,k) t^2k x^(c-k) d^(j-k)
    out = {}
    for (e1, i1, j1), c1 in a.items():
        for (e2, i2, j2), c2 in b.items():
            for k in range(min(j1, i2) + 1):
                key = (e1 + e2 + 2 * k, i1 + i2 - k, j1 + j2 - k)
                out[key] = out.get(key, 0) + c1 * c2 * factorial(k) * comb(j1, k) * comb(i2, k)
    return {k: c for k, c in out.items() if c}

at1 = lambda a: {k: c for k in {(0, i, j) for _, i, j in a}                # t = 1: A_1 itself
                 if (c := sum(v for (_, i, j), v in a.items() if (0, i, j) == k))}
at0 = lambda a: {k: c for k, c in a.items() if k[0] == 0}        # t = 0: commuting product
amul = lambda a, b: at1(mul(a, b))
sub = lambda a, b: {k: c for k in a | b if (c := a.get(k, 0) - b.get(k, 0))}
deg = lambda a: max(i + j for _, i, j in a)
top = lambda a: {k: c for k, c in a.items() if k[1] + k[2] == deg(a)}
mono = lambda i, j: {(0, i, j): 1}
unit = lambda m: [0] * m + [1]
cum = lambda s: [sum(s[:n + 1]) for n in range(len(s))]          # times 1/(1 - t)
X, D, ONE, TH = mono(1, 0), mono(0, 1), mono(0, 0), mono(1, 1)   # TH = theta = x d
F10 = [(i, n - i) for n in range(11) for i in range(n + 1)]       # x^i d^j, i + j <= 10
low = F10[:21]                                                   # i + j <= 5

def fmt(a):
    ks = sorted(a, key=lambda k: (-(k[1] + k[2]), -k[1]))
    return " + ".join(" ".join(([str(a[k])] if a[k] != 1 else []) +
                               [f"{v}^{n}" if n > 1 else v for v, n in zip("txd", k) if n]) or "1" for k in ks)

def insert(basis, vec):            # echelon basis mod P; True if vec is new
    vec = {k: c % P for k, c in vec.items() if c % P}
    while vec:
        k = min(vec)
        if k not in basis:
            inv = pow(vec[k], P - 2, P)
            basis[k] = {kk: c * inv % P for kk, c in vec.items()}
            return True
        c = vec[k]
        for kk, b in basis[k].items():
            vec[kk] = (vec.get(kk, 0) - c * b) % P
        vec = {kk: v for kk, v in vec.items() if v}
    return False

def op(a, p):                      # x^i d^j acting on a polynomial in s: d = d/ds, x = times s
    out = [0] * 40
    for (_, i, j), c in a.items():
        for m, pm in enumerate(p):
            if pm and m >= j:
                out[m - j + i] += c * pm * factorial(m) // factorial(m - j)
    return out

# Road 1: the normal-form product agrees with composing operators on Q[s].
for a, b, m in product(low[:15], low[:15], range(9)):
    assert op(amul(mono(*a), mono(*b)), unit(m)) == op(mono(*a), op(mono(*b), unit(m)))
ind = {}
for a in F10:
    insert(ind, {(m, r): v for m in range(21) for r, v in enumerate(op(mono(*a), unit(m)))})
print(f"225 products checked as operators; x^i d^j with i + j <= 10 as operators: rank {len(ind)}")
assert len(ind) == 66
# Road 2: F_n = V^n, V = span(1, x, d), built word by word; against the series 1/(1-t)^3.
h3, basis, dims = cum(h2 := cum([1] * 11)), {(0, 0, 0): ONE}, []
print("n, dim F_n, dim gr_n, words of length <= n, coefficient of t^n in 1/(1-t)^3")
for n in range(11):
    if n:
        new = dict(basis)
        for v, g in product(list(basis.values()), (X, D)):
            insert(new, amul(v, g))
        basis = new
    assert all(i + j <= n for _, i, j in basis) and len(basis) == (n + 1) * (n + 2) // 2 == h3[n]
    dims.append(len(basis))
    assert dims[n] - (dims[n - 1] if n else 0) == h2[n]
    print(f"{n},{dims[n]},{dims[n] - (dims[n - 1] if n else 0)},{2 ** (n + 1) - 1},{h3[n]}")
# Road 3: the top part of a product is the commuting product, so gr A_1 = Q[x, y].
drop = 0
for a, b in product(low, low):
    ab, ba = amul(mono(*a), mono(*b)), amul(mono(*b), mono(*a))
    assert top(ab) == mono(a[0] + b[0], a[1] + b[1]) == top(ba)
    br = sub(ab, ba)
    assert not br or deg(br) <= sum(a) + sum(b) - 2
    assert all(i - j == a[0] - a[1] + b[0] - b[1] for _, i, j in ab)        # x: +1, d: -1
    drop += bool(br)
    assert sub(amul(TH, mono(*a)), amul(mono(*a), TH)) == ({(0, *a): a[0] - a[1]} if a[0] != a[1] else {})
print(f"pairs of x^i d^j with i + j <= 5: {len(low) ** 2}; top of product = commuting product "
      f"in all; noncommuting pairs {drop}, each commutator at least 2 degrees lower")
print("Euler grading: every product homogeneous for deg x = 1, deg d = -1; xd m - m xd = (i - j) m")
S = 2026
def rnd():                         # SplitMix64
    global S
    S = (S + 0x9E3779B97F4A7C15) % 2 ** 64
    z = (S ^ (S >> 30)) * 0xBF58476D1CE4E5B9 % 2 ** 64
    z = (z ^ (z >> 27)) * 0x94D049BB133111EB % 2 ** 64
    return z ^ (z >> 31)
pairs = [[{(0, *low[rnd() % 15]): rnd() % 11 - 5 or 1 for _ in range(4)} for _ in range(2)] for _ in range(200)]
ok = sum(deg(amul(a, b)) == deg(a) + deg(b) and top(amul(a, b)) == at0(mul(top(a), top(b))) for a, b in pairs)
print(f"200 random pairs a, b of degree <= 4: deg ab = deg a + deg b and top(ab) = top(a) top(b) in {ok}")
assert ok == 200
# The Rees ring: graded by e + i + j; t = 1 gives A_1 and t = 0 gives Q[x, y].
r = mul(D, mono(3, 0))
assert r == {(0, 3, 1): 1, (2, 2, 0): 3} and at1(r) == amul(D, mono(3, 0))
print(f"Rees: d x^3 = {fmt(r)}; at t = 1: {fmt(at1(r))}; at t = 0: {fmt(at0(r))}")
assert (rees10 := sum(1 for e in range(11) for i in range(11 - e))) == dims[10]
print(f"Rees ring, degree 10: {rees10} monomials t^e x^i d^j with e + i + j = 10, = dim F_10")
# A left ideal is not read off its generators: L = A_1 x + A_1 d contains d x - x d = 1.
L = {}
for a, g in product(F10[:55], (X, D)):                              # a of degree <= 9
    insert(L, amul(mono(*a), g))
sym = sum(1 for i, j in F10 if i + j >= 1)                          # (x, y): no constant
print(f"L = A_1 x + A_1 d inside F_10: dim {len(L)}; ideal (x, y) of the symbols: dim {sym}")
assert len(L) == 66 and sub(amul(D, X), amul(X, D)) == ONE
# The converse fails: R = Q[x, y]/(y - x^2) is a domain, but in gr, x times x is 0.
dg = lambda m: min(i + j for i in range(m + 1) for j in range(m + 1) if i + 2 * j == m)
F = [sum(1 for m in range(23) if dg(m) <= n) for n in (9, 10)]
print(f"Q[x,y]/(y - x^2): deg x = {dg(1)}, deg x*x = {dg(2)}; dim F_10 = {F[1]}, dim gr_10 = {F[1] - F[0]}")
assert [dg(m) for m in range(9)] == [(m + 1) // 2 for m in range(9)] and F == [19, 21]
# Quantum plane, y x = q x y with q = 2: rewrite every word one swap at a time.
hq = []
for n in range(11):
    seen = set()
    for w in map("".join, product("xy", repeat=n)):
        nf, c = w, 1
        while "yx" in nf:
            nf, c = nf.replace("yx", "xy", 1), c * 2
        inv = sum(1 for a in range(n) for b in range(a + 1, n) if w[a] + w[b] == "yx")
        assert c == 2 ** inv and nf == "x" * w.count("x") + "y" * w.count("y")
        seen.add(nf)
    hq.append(len(seen))
print("quantum plane, dim of degree n: " + ",".join(map(str, hq)) + "; 1/(1-t)^2: " + ",".join(map(str, h2)))
assert hq == h2
print(f"mistake, total degree as a grading of A_1: d x = {fmt(amul(D, X))}, a degree-0 part")
print(f"mistake, symbols of the generators of L: {sym} instead of {len(L)}")
print(f"mistake, expect the converse: deg x*x = {dg(2)} in Q[x,y]/(y - x^2), not 2")
print(f"mistake, quantum plane counted as free: {2 ** 10} words of degree 10 instead of {hq[10]}")
print("ALL CHECKS PASS")

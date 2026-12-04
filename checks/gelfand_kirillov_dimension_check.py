# Gelfand-Kirillov dimension -- the check behind the card.  Standard library only.
# An algebra is given by monomial keys and a rule that multiplies two keys.  V^n is built
# as V^(n-1) times V, and dim V^n is a rank by exact elimination over the field k = F_P.
# Roads: the built span against closed-form counts, a second generating space W, and a
# count of every monomial algebra on two letters with relations of length 2 or 3.
import math
from itertools import product
P = 1_000_003

def insert(basis, vec):                      # echelon basis: pivot key -> vector; True if new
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
            if vec[kk] == 0:
                del vec[kk]
    return False

def mul(a, b, rule):
    out = {}
    for ka, ca in a.items():
        for kb, cb in b.items():
            k = rule(ka, kb)
            if k is not None:
                out[k] = (out.get(k, 0) + ca * cb) % P
    return out

def spans(one, gens, rule, N, keep_one=True):    # bases of V^0, V^1, ..., V^N
    basis = {}
    insert(basis, one)
    out = [dict(basis)]
    for n in range(1, N + 1):
        new = dict(basis) if keep_one else {}
        for v in list(basis.values()):
            for g in gens:
                insert(new, mul(v, g, rule))
        basis = new
        out.append(dict(basis))
    return out

comm = lambda a, b: (a[0] + b[0], a[1] + b[1])                 # k[x, y]: add exponents
free = lambda a, b: (a[0] + b[0], (a[1] << b[0]) | b[1])        # k<x, y>: (length, bits)
def mat(a, b):                                                  # M_2(k[x]): (2i + j, degree)
    i, j = divmod(a[0], 2)
    k, l = divmod(b[0], 2)
    return (2 * i + l, a[1] + b[1]) if j == k else None

N = 10
I1, X, Y = {(0, 0): 1}, {(1, 0): 1}, {(0, 1): 1}
E = [{(m, 0): 1} for m in range(4)]
ONE, XI = {(0, 0): 1, (3, 0): 1}, {(0, 1): 1, (3, 1): 1}
runs = [("k[x,y]", spans(I1, [X, Y], comm, 2 * N)),
        ("W", spans(I1, [X, Y, {(1, 1): 1}], comm, N)),
        ("M2(k[x])", spans(ONE, E + [XI], mat, N)),
        ("T[x]", spans(ONE, [E[0], E[1], E[3], XI], mat, N)),
        ("M2(k)", spans(ONE, E, mat, N)),
        ("k<x,y>", spans(I1, [{(1, 0): 1}, {(1, 1): 1}], free, N)),
        ("cubic cone", spans(I1, [{(3, 0): 1}, {(2, 1): 1}, {(1, 2): 1}, {(0, 3): 1}], comm, N))]
closed = [lambda n: (n + 1) * (n + 2) // 2, lambda n: (n + 1) ** 2,
          lambda n: 4 * n + 1, lambda n: 3 * n + 1, lambda n: 4 if n else 1,
          lambda n: 2 ** (n + 1) - 1, lambda n: (n + 1) * (3 * n + 2) // 2]
print("dim V^n, the span of words of length at most n")
print("n," + ",".join(name for name, _ in runs))
for n in range(N + 1):
    row = [len(r[n]) for _, r in runs]
    print(f"{n}," + ",".join(map(str, row)))
    for d, f in zip(row, closed):
        assert d == f(n), (n, d)
V, W = runs[0][1], runs[1][1]
assert not any(insert(dict(V[2 * N]), w) for w in W[N].values())      # W^10 inside V^20
assert not any(insert(dict(W[N]), v) for v in V[N].values())          # V^10 inside W^10
print(f"sandwich: V^10 in W^10 in V^20, {len(V[N])} <= {len(W[N])} <= {len(V[2 * N])}")

lg = lambda d, n: math.log(d) / math.log(n)
c = closed
print(f"log d / log n at n = 10: k[x,y] {lg(66, 10):.4f}, M2(k[x]) {lg(41, 10):.4f}, "
      f"k<x,y> {lg(2047, 10):.4f}")
print("k[x,y] log d / log n: " + ", ".join(f"n={n} {lg(c[0](n), n):.4f}" for n in (10, 1000, 10 ** 6)))
print("k<x,y> log d / log n: " + ", ".join(f"n={n} {lg(c[5](n), n):.4f}" for n in (10, 20, 40)))
print("chart: n, k[x,y] log d/log n, k[x,y] doubling slope, M2(k[x]) log d/log n")
for e in range(1, 11):
    n = 2 ** e
    slope = math.log(c[0](2 * n) / c[0](n)) / math.log(2)
    print(f"chart,{n},{lg(c[0](n), n):.4f},{slope:.4f},{lg(c[2](n), n):.4f}")
assert abs(math.log(c[0](2048) / c[0](1024)) / math.log(2) - 2) < 0.003
assert lg(c[5](40), 40) > lg(c[5](20), 20) > lg(c[5](10), 10) > 3

# Bergman's gap, seen in monomial algebras: forbid any set of words of length 2 or 3.
L = 14
words = ["".join(p) for m in (2, 3) for p in product("xy", repeat=m)]
def count(forb, m):                       # nonzero words of length exactly m
    cur = [""]
    for _ in range(m):
        cur = [w + a for w in cur for a in "xy" if not any((w + a).endswith(f) for f in forb)]
    return len(cur)
tally = [0, 0, 0]
for mask in range(1 << len(words)):
    k = count([w for i, w in enumerate(words) if mask >> i & 1], L)
    tally[0 if k <= 6 else 2 if k >= L + 1 else 1] += 1
print(f"monomial algebras: {sum(tally)}; words of length {L}: at most 6 in {tally[0]}, "
      f"7 to {L} in {tally[1]}, at least {L + 1} in {tally[2]}")
print(f"examples at length {L}: no relation {count([], L)}, yx = 0 {count(['yx'], L)}, "
      f"xy = yx = 0 {count(['xy', 'yx'], L)}")
assert tally[1] == 0 and count([], L) == 2 ** L and count(["yx"], L) == L + 1

exact = spans(I1, [X, Y], comm, N, keep_one=False)[N]
words10 = sum(2 ** i for i in range(N + 1))
print(f"mistake, count words not their span: {words10} instead of {len(V[N])}")
print(f"mistake, one n for the limit: {lg(66, 10):.4f} instead of 2")
print(f"mistake, words of length exactly 10: {len(exact)}, log/log {lg(len(exact), 10):.4f}")
assert words10 == len(runs[5][1][N]) and len(exact) == N + 1
print("ALL CHECKS PASS")

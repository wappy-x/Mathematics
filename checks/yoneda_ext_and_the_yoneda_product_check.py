# Yoneda Ext -- the check behind the card.  Standard library only, nothing imported.
# Part 1: the ring R = F2[x]/(x^m) and the module k = F2, on which x acts as 0.
# A member of the cyclic module A_j = F2[x]/(x^j) is a bitmask (bit r = coefficient
# of x^r), and a map between cyclic modules is fixed by the image u of 1.
# Three roads: Ext^n from the free resolution; the class of a spliced n-step
# sequence, by lifting the resolution into it; and the product of two cocycles,
# by lifting one along the resolution and composing.  All must agree.
# Part 2: over the integers, Ext^1(Z/3, Z/3) and the Baer sum, built member by member.

def mul(a, b, l):                        # product of two F2 polynomials, cut off at x^l
    r = 0
    for i in range(l):
        if a >> i & 1:
            r ^= b << i
    return r & ((1 << l) - 1)

def deg(m, i):                           # resolution of k over F2[x]/(x^m): d_i is x, x^(m-1), x, ...
    return 1 if i % 2 else m - 1

def ext_size(m, n):                      # road 1: |Ext^n(k, k)| = |ker d*_(n+1)| / |im d*_n|, Hom(R, k) = k
    ker = [g for g in (0, 1) if mul(1 << deg(m, n + 1), g, 1) == 0]
    img = {mul(1 << deg(m, n), g, 1) for g in (0, 1)} if n else {0}
    return len(ker) // len(img)

def exact(js, us):                       # A_js[0] -> A_js[1] -> ..., map k sends 1 to us[k]
    for k in range(len(js)):
        ker = {e for e in range(1 << js[k]) if k == len(us) or mul(e, us[k], js[k + 1]) == 0}
        img = {mul(e, us[k - 1], js[k]) for e in range(1 << js[k - 1])} if k else {0}
        if ker != img:
            return False
    return True

def splice(s1, s2):                      # glue N -> ... -> M to M -> ... -> L at M
    (j1, u1), (j2, u2) = s1, s2
    return j1[:-1] + j2[1:], u1[:-1] + [mul(u1[-1], u2[0], j2[1])] + u2[1:]

def seq_class(m, s):                     # road 2: every lift of the resolution into the sequence
    js, us = s
    n = len(us) - 1
    lifts = [[e] for e in range(1 << js[n]) if mul(e, us[n], js[n + 1]) == 1]
    for i in range(1, n + 1):
        t, new = n - i, []
        for f in lifts:
            want = mul(1 << deg(m, i), f[-1], js[t + 1])          # f_(i-1)(d_i(1))
            new += [f + [e] for e in range(1 << js[t]) if mul(e, us[t], js[t + 1]) == want]
        lifts = new
    return len(lifts), sorted({f[-1] for f in lifts})

def cocycle_product(m, a, b):            # road 3: lift the cocycle of t^b, then apply that of t^a
    lifts = [[g] for g in range(1 << m) if g & 1]
    for i in range(1, a + 1):
        new = []
        for g in lifts:
            want = mul(1 << deg(m, b + i), g[-1], m)
            new += [g + [h] for h in range(1 << m) if mul(1 << deg(m, i), h, m) == want]
        lifts = new
    return sorted({g[-1] & 1 for g in lifts})

t = ([1, 2, 1], [2, 1])                  # 0 -> k -> A -> k -> 0: 1 -> x, then a + bx -> a
print("A = F2[x]/(x^2) has 4 members 0, 1, x, 1+x; t is 0 -> k -> A -> k -> 0, exact:", exact(*t))
for m, name in ((2, "F2[x]/(x^2)"), (3, "F2[x]/(x^3)"), (1, "the field F2")):
    print(f"{name}: sizes of Ext^0..Ext^4(k, k) from the resolution:", [ext_size(m, n) for n in range(5)])
assert [ext_size(2, n) for n in range(5)] == [2] * 5 and ext_size(1, 1) == 1
pw = {1: t}
for n in range(1, 5):
    nl, cl = seq_class(2, pw[n])
    print(f"t^{n}: modules {pw[n][0]}, exact {exact(*pw[n])}, lifts tried {nl}, classes seen {cl}")
    assert exact(*pw[n]) and cl == [1] and nl == 2 ** n
    pw[n + 1] = splice(pw[n], t)
print("products t^a.t^b (a, b): spliced sequence class / cocycle product")
for a, b in ((1, 1), (1, 2), (2, 1), (1, 3), (2, 2), (3, 1)):
    sp, cp = seq_class(2, splice(pw[a], pw[b]))[1], cocycle_product(2, a, b)
    print(f"  ({a}, {b}) -> degree {a + b}: {sp} / {cp}")
    assert sp == cp == [1]
t2 = splice(t, t)
print("t^2 is 0 -> k -> A -> A -> k -> 0, middle map", t2[1][1], "= times x; over F2[x]/(x^2) class",
      seq_class(2, t2)[1])
c3 = seq_class(3, t2)[1]
print("same sequence over F2[x]/(x^3): t class", seq_class(3, t)[1], "but t.t class", c3,
      "and cocycle product", cocycle_product(3, 1, 1))
assert c3 == cocycle_product(3, 1, 1) == [0] and ext_size(3, 2) == 2

# ---- Part 2: over the integers, extensions 0 -> Z/3 -> E -> Z/3 -> 0 ----
def z9(a):                               # Z/9, N in by 1 -> 3, end map 1 -> a (mod 3)
    return dict(E=list(range(9)), add=lambda u, v: (u + v) % 9, i={n: 3 * n for n in range(3)},
                p={e: a * e % 3 for e in range(9)}, act=lambda e: 3 * e % 9)

def carry(X):                            # lift 1 of M to s; d_1 = (times 3) sends s to i(c); c is the class
    return sorted({c for s in X['E'] if X['p'][s] == 1 for c, v in X['i'].items() if v == X['act'](s)})

def baer(X, Y, anti=True):               # pull back over M, then divide by {(i n, -i n)}
    zero = Y['i'][0]
    neg = (lambda e: next(f for f in Y['E'] if Y['add'](e, f) == zero)) if anti else (lambda e: e)
    rel = [(X['i'][n], neg(Y['i'][n])) for n in X['i']]
    rep = lambda u, v: min((X['add'](u, r), Y['add'](v, q)) for r, q in rel)
    P = [(u, v) for u in X['E'] for v in Y['E'] if X['p'][u] == Y['p'][v]]
    E = sorted({rep(u, v) for u, v in P})
    return dict(E=E, add=lambda s, w: rep(X['add'](s[0], w[0]), Y['add'](s[1], w[1])), pull=len(P),
                i={n: rep(X['i'][n], zero) for n in X['i']}, p={e: X['p'][e[0]] for e in E},
                act=lambda s: rep(X['act'](s[0]), Y['act'](s[1])))

def times(X, k, e):
    r = X['i'][0]
    for _ in range(k): r = X['add'](r, e)
    return r

def equivalences(Y, X):                  # maps Y -> X, fixing N and M, sending a generator of Y anywhere
    g = next(e for e in Y['E'] if len({times(Y, k, e) for k in range(9)}) == 9)
    good = 0
    for h in X['E']:
        phi = {times(Y, k, g): times(X, k, h) for k in range(9)}
        good += len(set(phi.values())) == 9 and all(phi[Y['i'][n]] == X['i'][n] for n in range(3)) \
            and all(X['p'][phi[y]] == Y['p'][y] for y in Y['E'])
    return good

E1, E2 = z9(1), z9(2)
ext1 = len(E1['i']) // len({3 * u % len(E1['i']) for u in E1['i']})   # Hom(Z, N) = N, modulo (times 3)^*
print("Ext^1_Z(Z/3, Z/3) = N/3N has", ext1, "members")
print(f"class of Z/9, end map 1 -> 1: {carry(E1)}; end map 1 -> 2: {carry(E2)}")
S = baer(E1, E1)
print(f"Baer sum of Z/9 (1 -> 1) with itself: pullback {S['pull']} members, sum {len(S['E'])} members,"
      f" class {carry(S)}")
print(f"equivalences from it to Z/9 with end map 1 -> 2: {equivalences(S, E2)}; to 1 -> 1: {equivalences(S, E1)}")
assert carry(E1) == [1] and carry(E2) == [2] and carry(S) == [2] and equivalences(S, E2) == 3 and equivalences(S, E1) == 0
T = baer(S, E1)
print(f"Baer sum three times: {len(T['E'])} members, class {carry(T)}, every member times 3 is 0:",
      all(times(T, 3, e) == T['i'][0] for e in T['E']))
F = baer(E2, E2)
print("Baer sum of Z/9 (1 -> 2) with itself: class", carry(F))
A = dict(E=[0, 1, 2, 3], add=lambda u, v: u ^ v, i={0: 0, 1: 2}, p={e: e & 1 for e in range(4)},
         act=lambda e: e << 1 & 3)
B = baer(A, A)
print(f"over F2[x]/(x^2), t + t: {len(B['E'])} members, class {carry(B)}, x kills every member:",
      all(B['act'](e) == B['i'][0] for e in B['E']))
assert carry(T) == [0] and carry(F) == [1] and carry(B) == [0] and ext1 == len({*carry(E1), *carry(E2), *carry(T)}) == 3
D = baer(E1, E1, anti=False)
print(f"mistakes: Z/9 + Z/9 has {len(E1['E']) * len(E2['E'])} members; pullback alone {S['pull']};"
      f" dividing by the diagonal gives class {carry(D)} and {len(D['E'])} members")
assert carry(D) == [0] and len(S['E']) == 9
print("ALL CHECKS PASS")

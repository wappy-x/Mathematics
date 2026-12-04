# Weyl algebra A_1 -- the check behind the card.  Standard library only.
# An element is a dict {(i, j): c}: the sum of c x^i d^j over normal words (x left of d).
# Roads: the product formula against rewriting dx -> xd + 1 letter by letter; products
# against composing actions on polynomials; the trace obstruction against an exhaustive
# search over F_2 and F_3; dim V^n built by multiplying against (n + 1)(n + 2)/2.
from math import comb, factorial, log
from itertools import product

def clean(a, p):
    return {k: c % p if p else c for k, c in a.items() if (c % p if p else c)}

def mul(a, b, p=0):    # (x^i d^j)(x^k d^l) = sum_t t! C(j,t) C(k,t) x^(i+k-t) d^(j+l-t)
    out = {}
    for (i, j), u in a.items():
        for (k, l), v in b.items():
            for t in range(min(j, k) + 1):
                key = (i + k - t, j + l - t)
                out[key] = out.get(key, 0) + u * v * factorial(t) * comb(j, t) * comb(k, t)
    return clean(out, p)

def br(a, b, p=0):     # the commutator ab - ba
    out = dict(mul(a, b, p))
    for k, c in mul(b, a, p).items(): out[k] = out.get(k, 0) - c
    return clean(out, p)

def rewrite(word):     # normal form of a word in the letters x, d, using only dx -> xd + 1
    todo, out = {word: 1}, {}
    while todo:
        w, c = todo.popitem()
        s = w.find('dx')
        if s < 0:
            out[(w.count('x'), w.count('d'))] = out.get((w.count('x'), w.count('d')), 0) + c
        else:
            for nw in (w[:s] + 'xd' + w[s + 2:], w[:s] + w[s + 2:]):
                todo[nw] = todo.get(nw, 0) + c
    return clean(out, 0)

def act(a, f, p=0):    # apply an operator to a polynomial f = [f_0, f_1, ...]
    out = [0] * (len(f) + max(i for i, j in a))
    for (i, j), c in a.items():
        g = f[:]
        for _ in range(j): g = [m * g[m] for m in range(1, len(g))]
        for m, gm in enumerate(g):
            out[m + i] += c * gm
    out = [v % p for v in out] if p else out
    while out and not out[-1]: out.pop()
    return out

def mono(i, j, c):
    s = ('x' if i else '') + (f'^{i}' if i > 1 else '') + (' ' if i and j else '')
    s += ('d' if j else '') + (f'^{j}' if j > 1 else '')
    return (str(c) if c != 1 or not s else '') + (' ' if s and c != 1 else '') + s

def fmt(a):            # leading total degree first, then higher power of x first
    ks = sorted(a, key=lambda k: (-k[0] - k[1], -k[0]))
    return ' + '.join(mono(i, j, a[(i, j)]) for i, j in ks).replace('+ -', '- ') or '0'

poly = lambda f: fmt({(m, 0): c for m, c in enumerate(f) if c})

X, D, ONE = {(1, 0): 1}, {(0, 1): 1}, {(0, 0): 1}
print('d x^3 =', fmt(mul(D, {(3, 0): 1})), '| d^2 x^3 =', fmt(mul({(0, 2): 1}, {(3, 0): 1})))
words = [''.join(w) for n in range(9) for w in product('xd', repeat=n)]
for w in words:
    prod = ONE
    for ch in w:
        prod = mul(prod, X if ch == 'x' else D)
    assert rewrite(w) == prod, w
print('rewriting ddxxx gives', fmt(rewrite('ddxxx')), '| formula = rewriting on', len(words), 'words')
f = [2, 1]
lhs, rhs = act(D, act({(3, 0): 1}, f)), act({(3, 1): 1, (2, 0): 3}, f)
assert lhs == rhs == [0, 0, 6, 4]
print('f = 2 + x: x^3 f =', poly(act({(3, 0): 1}, f)), '| d(x^3 f) =', poly(lhs), '| 3x^2 f =', poly(act({(2, 0): 3}, f)), '| (x^3 d + 3x^2) f =', poly(rhs))
test, nw = [3, -1, 0, 2, 5, 0, 0, 1], [(i, j) for i in range(4) for j in range(4)]
for a, b in product(nw, repeat=2):
    A, B = {a: 1}, {b: 1}
    assert act(mul(A, B), test) == act(A, act(B, test)), (a, b)
assert act(br(D, X), test) == test
print('product = composition of actions on', len(nw) ** 2, 'pairs of words; dx - xd acts as the identity')
a = {(2, 1): 1, (1, 0): 1}
steps = [a, br(D, a), br(D, br(D, a)), br(br(D, br(D, a)), X)]
print('ideal descent from x^2 d + x:', ' -> '.join(fmt(s) for s in steps))
assert steps[-1] == {(0, 0): 2}
small = [dict(zip([(0, 0), (1, 0), (0, 1), (1, 1)], c)) for c in product((-1, 0, 1), repeat=4)]
small = [clean(s, 0) for s in small if any(s.values())]
zero = sum(1 for s, t in product(small, repeat=2) if not mul(s, t))
assert zero == 0
print('zero products among', len(small) ** 2, 'pairs of nonzero elements:', zero)

def mm(A, B, p):
    return [[sum(A[r][t] * B[t][c] for t in range(len(B))) % p for c in range(len(B[0]))] for r in range(len(A))]

def solutions(n, p):   # pairs of n by n matrices over F_p with DX - XD = I
    mats = [[list(v[r * n:(r + 1) * n]) for r in range(n)] for v in product(range(p), repeat=n * n)]
    eye = [[int(r == c) for c in range(n)] for r in range(n)]
    return sum(1 for Dm, Xm in product(mats, repeat=2)
               if [[(u - v) % p for u, v in zip(r1, r2)] for r1, r2 in zip(mm(Dm, Xm, p), mm(Xm, Dm, p))] == eye)
counts = [(n, p, solutions(n, p)) for n, p in ((1, 2), (2, 2), (1, 3), (2, 3))]
print('pairs with DX - XD = I:', ', '.join(f'n={n} over F_{p}: {c}' for n, p, c in counts))
assert [c for n, p, c in counts if n % p] == [0, 0, 0] and counts[1][2] > 0
Xm = [[0, 0, 0], [1, 0, 0], [0, 1, 0]]          # columns: images of 1, x, x^2 in F_3[x]/(x^3)
Dm = [[0, 1, 0], [0, 0, 2], [0, 0, 0]]
pw = lambda M, e: mm(M, pw(M, e - 1), 3) if e else [[int(r == c) for c in range(3)] for r in range(3)]
comm = [[(u - v) % 3 for u, v in zip(r1, r2)] for r1, r2 in zip(mm(Dm, Xm, 3), mm(Xm, Dm, 3))]
assert comm == pw(Xm, 0) and pw(Xm, 3) == pw(Dm, 3) == [[0] * 3] * 3
print('F_3 example on 1, x, x^2: DX - XD = I, X^3 = 0, D^3 = 0, trace of I =', sum(pw(Xm, 0)[r][r] for r in range(3)) % 3)

def rank(rows, p):    # row reduction over F_p; returns the nonzero reduced rows
    rows, r = [row[:] for row in rows], 0
    for c in range(len(rows[0]) if rows else 0):
        piv = next((k for k in range(r, len(rows)) if rows[k][c] % p), -1)
        if piv < 0: continue
        rows[r], rows[piv] = rows[piv], rows[r]
        inv = pow(rows[r][c], p - 2, p)
        rows[r] = [v * inv % p for v in rows[r]]
        for k in range(len(rows)):
            if k != r and rows[k][c] % p:
                rows[k] = [(u - rows[k][c] * v) % p for u, v in zip(rows[k], rows[r])]
        r += 1
    return rows[:r]

flat = [sum(mm(pw(Xm, i), pw(Dm, j), 3), []) for i in range(3) for j in range(3)]
assert len(rank(flat, 3)) == 9
print('the 9 matrices X^i D^j (i, j < 3) span a space of dimension', len(rank(flat, 3)), 'in M_3(F_3)')
c3 = [fmt(br(D, {(3, 0): 1})), fmt(br({(0, 3): 1}, X)), fmt(br(D, {(3, 0): 1}, 3)), fmt(br({(0, 3): 1}, X, 3))]
assert c3[:2] == ['3 x^2', '3 d^2'] and c3[2:] == ['0', '0']
print('[d, x^3], [d^3, x] over Q:', c3[0], ',', c3[1], '| over F_3:', c3[2], ',', c3[3])
print('d^3 on 1 + x + ... + x^9 over F_3:', poly(act({(0, 3): 1}, [1] * 10, 3)), '| over Q:', poly(act({(0, 3): 1}, [1] * 10)))
P, basis, dims = 1_000_003, [ONE], [1]
keys = [(i, j) for i in range(11) for j in range(11) if i + j <= 10]
for n in range(1, 11):
    prods = [mul(b, g, P) for b in basis for g in (ONE, X, D)]
    assert all(i + j <= n for q in prods for i, j in q)
    basis = [dict((k, v) for k, v in zip(keys, row) if v) for row in rank([[q.get(k, 0) for k in keys] for q in prods], P)]
    dims.append(len(basis))
assert dims == [(n + 1) * (n + 2) // 2 for n in range(11)]
print('dim V^n, n = 0..10:', dims, '| log 66 / log 10 =', f'{log(66) / log(10):.4f}')
wrong = [act({(3, 1): 1}, f), act({(3, 1): 1, (2, 0): -3}, f)]
print('what breaks, f = 2 + x: x^3 d alone gives', poly(wrong[0]), '| sign flipped:', poly(wrong[1]))
assert wrong[0] == [0, 0, 0, 1] and wrong[1] == [0, 0, -6, -2]
print('ALL CHECKS PASS')

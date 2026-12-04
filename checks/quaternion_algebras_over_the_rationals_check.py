# Quaternion algebras over Q -- the check behind the card.  Standard library only.
# Integer quaternions in (a, b)_Q; reduced trace and norm three ways; Hilbert symbols
# by formula against a search mod p^N; ramification sets, evenness and the classification.
from math import isqrt

def mul(x, y, a, b):                      # i^2 = a, j^2 = b, k = ij = -ji
    x0, x1, x2, x3 = x; y0, y1, y2, y3 = y
    return (x0*y0 + a*x1*y1 + b*x2*y2 - a*b*x3*y3, x0*y1 + x1*y0 - b*x2*y3 + b*x3*y2,
            x0*y2 + x2*y0 + a*x1*y3 - a*x3*y1, x0*y3 + x3*y0 + x1*y2 - x2*y1)
def conj(x): return (x[0], -x[1], -x[2], -x[3])
def nrd(x, a, b): return x[0]**2 - a*x[1]**2 - b*x[2]**2 + a*b*x[3]**2
def det(m):                               # cofactor expansion along the top row
    if len(m) == 1: return m[0][0]
    return sum((-1)**c * m[0][c] * det([r[:c] + r[c+1:] for r in m[1:]]) for c in range(len(m)))
E = [(1, 0, 0, 0), (0, 1, 0, 0), (0, 0, 1, 0), (0, 0, 0, 1)]
def left(x, a, b):                        # 4 by 4 matrix of q -> x q
    cols = [mul(x, e, a, b) for e in E]
    return [[cols[c][r] for c in range(4)] for r in range(4)]

def strip(n, p):
    e = 0
    while n % p == 0: n //= p; e += 1
    return e, n
def leg(u, p): return 1 if pow(u % p, (p - 1) // 2, p) == 1 else -1     # Euler's criterion
def hilbert(a, b, v, odd_rule_at_2=False):                            # v = 0 means the real place
    if v == 0: return -1 if a < 0 and b < 0 else 1
    al, u = strip(a, v); be, w = strip(b, v)
    if v == 2 and not odd_rule_at_2:
        e = ((u - 1)//2) * ((w - 1)//2) + al * ((w*w - 1)//8) + be * ((u*u - 1)//8)
        return -1 if e % 2 else 1
    s = -1 if (al * be * ((v - 1)//2)) % 2 else 1
    return s * (leg(u, v) if be % 2 else 1) * (leg(w, v) if al % 2 else 1)
def search(a, b, p):                      # primitive z^2 = a x^2 + b y^2 mod p^N (a, b squarefree)
    M = p**(5 if p == 2 else 3)
    anyz = {z*z % M for z in range(M)}; unitz = {z*z % M for z in range(M) if z % p}
    return 1 if any((a*x*x + b*y*y) % M in (anyz if (x % p or y % p) else unitz)
                    for x in range(M) for y in range(M)) else -1
def primes(n): return [p for p in range(2, abs(n) + 1) if n % p == 0 and all(p % q for q in range(2, p))]
def places(a, b): return [0] + primes(2 * a * b)
def ram(a, b, **kw): return [v for v in places(a, b) if hilbert(a, b, v, **kw) == -1]
def name(S): return '{' + ', '.join('inf' if v == 0 else str(v) for v in S) + '}'
def disc(S):
    d = 1
    for v in S: d *= v if v else 1
    return d

print('norm and trace of x = 1 + 2i + 3j + 4k')
x, y = (1, 2, 3, 4), (2, -1, 1, 0)
for a, b in [(-1, -1), (-1, -3)]:
    n, xc, L = nrd(x, a, b), mul(x, conj(x), a, b), left(x, a, b)
    q = mul(x, x, a, b); quad = tuple(q[i] - 2*x[i] + (n if i == 0 else 0) for i in range(4))
    print(f'  ({a}, {b}): trd {x[0] + conj(x)[0]}, nrd {n}, x x* {xc}, trace L {sum(L[i][i] for i in range(4))}, det L {det(L)}')
    xy, yx = mul(x, y, a, b), mul(y, x, a, b)
    print(f'    x^2 - trd x + nrd = {quad}, nrd(y) {nrd(y, a, b)}, nrd(xy) {nrd(xy, a, b)}, trd(xy - yx) {2*(xy[0] - yx[0])}')
    assert xc == (n, 0, 0, 0) and det(L) == n * n and quad == (0, 0, 0, 0)
    assert nrd(xy, a, b) == n * nrd(y, a, b) and xy[0] == yx[0] and xy != yx
assert all(mul(mul(E[r], E[s], -2, -5), E[t], -2, -5) == mul(E[r], mul(E[s], E[t], -2, -5), -2, -5)
           for r in range(4) for s in range(4) for t in range(4)), 'associative on the basis'

print('Hilbert symbols, formula / search, at each place that can ramify')
for a, b in [(-1, -1), (-1, -3), (-1, 3), (-2, -5), (-1, -2), (1, 7)]:
    row = []
    for v in places(a, b):
        f = hilbert(a, b, v); s = (-1 if a < 0 and b < 0 else 1) if v == 0 else search(a, b, v)
        assert f == s, (a, b, v); row.append(f"{'inf' if v == 0 else v}: {f:+d}/{s:+d}")
    S = ram(a, b); kind = 'definite' if 0 in S else 'indefinite'
    print(f'  ({a}, {b})  ' + '  '.join(row) + f'  -> ram {name(S)}, disc {disc(S)}, {kind}')
J = (0, 0, 1, 1)                          # j + k inside (-1, -1)
print('(-1, -2) inside (-1, -1): (j + k)^2 =', mul(J, J, -1, -1), ' i(j+k) + (j+k)i =',
      tuple(p + q for p, q in zip(mul(E[1], J, -1, -1), mul(J, E[1], -1, -1))))
assert mul(J, J, -1, -1) == (-2, 0, 0, 0) and ram(-1, -2) == ram(-1, -1) == [0, 2] and ram(-1, -3) == [0, 3]
print('(1, 3): (1 + i)(1 - i) =', mul((1, 1, 0, 0), (1, -1, 0, 0), 1, 3))

SF = sorted((n for n in range(-30, 31) if n and all(n % (p*p) for p in range(2, 6))), key=lambda n: (abs(n), n))
count, sets, first, split_ok, odd = {}, set(), {}, 0, 0
for a in SF:
    for b in SF:
        S = tuple(ram(a, b)); count[len(S)] = count.get(len(S), 0) + 1; sets.add(S)
        first.setdefault(S, (a, b)); odd += len(S) % 2
        sol = any(isqrt(a*u*u + b*w*w)**2 == a*u*u + b*w*w for u in range(31) for w in range(31)
                  if (u or w) and a*u*u + b*w*w >= 0)
        split_ok += (sol == (len(S) == 0))
print(f'pairs a, b squarefree in [-30, 30]: {len(SF)**2}; ramified places 0/2/4: '
      f'{count.get(0, 0)}/{count.get(2, 0)}/{count.get(4, 0)}; odd: {odd}')
print(f'  empty set <-> rational zero of z^2 = a u^2 + b w^2 found: {split_ok} of {len(SF)**2}')
print(f'  distinct ramification sets: {len(sets)}')
assert odd == 0 and split_ok == len(SF)**2 and sum(count.values()) == len(SF)**2
print('first algebra found for each set')
for S in [(0, 2), (0, 3), (0, 5), (0, 7), (2, 3), (2, 5), (3, 5), (0, 2, 3, 5)]:
    a, b = first[S]; print(f'  {name(S):18} ({a}, {b})  disc {disc(S)}')

print('what breaks')
print('  odd-prime rule at 2 for (-1, -1): ram', name(ram(-1, -1, odd_rule_at_2=True)))
print('  only primes dividing ab for (-1, -1): ram', name([v for v in primes(-1 * -1) if hilbert(-1, -1, v) == -1]))
print('  disc as |ab| for (-2, -5):', abs(-2 * -5), ' true disc', disc(ram(-2, -5)))
print('  det of left multiplication as the norm of x:', det(left(x, -1, -1)), ' nrd', nrd(x, -1, -1))
assert len(ram(-1, -1, odd_rule_at_2=True)) == 1
print('try')
for a, b in [(-1, -7), (2, 5), (-3, -3)]: print(f'  ({a}, {b}): ram {name(ram(a, b))}, disc {disc(ram(a, b))}')
print('  nrd(1 + i + j + k) in (-1, -1):', nrd((1, 1, 1, 1), -1, -1), ' in (-1, 3):', nrd((1, 1, 1, 1), -1, 3))
print('ALL CHECKS PASS')

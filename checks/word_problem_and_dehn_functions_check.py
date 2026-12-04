# The word problem: free reduction, Dehn's algorithm, van Kampen area.  Standard library only.
import itertools, math

def reduce(w):  # cancel neighbouring x, -x pairs; letter -x is the inverse of letter x
    out = []
    for x in w:
        if out and out[-1] == -x: out.pop()
        else: out.append(x)
    return out
def inv(w): return [-x for x in reversed(w)]
def show(w, names):
    s = [names[x - 1] if x > 0 else names[-x - 1].upper() for x in w]
    return (' ' if len(names[0]) > 1 else '').join(s) or '(empty)'
def dehn(w, rel, keep=None):  # replace more than half of a relator by the inverse of the rest
    keep = keep or len(rel) // 2 + 1
    conj = [R[k:] + R[:k] for R in (rel, inv(rel)) for k in range(len(rel))]
    w, trace = reduce(w), []
    while len(trace) < 50:
        hit = next(((i, k, R) for i in range(len(w)) for R in conj
                    for k in [next((j for j in range(len(R)) if i + j >= len(w) or w[i + j] != R[j]), len(R))]
                    if k >= keep), None)
        if hit is None: break
        i, k, R = hit
        trace.append((i, k))
        w = reduce(w[:i] + inv(R[k:]) + w[i + k:])
    return w, trace
def mul(A, B): return [[sum(A[i][k] * B[k][j] for k in range(2)) for j in range(2)] for i in range(2)]
def prod(w, M):
    P = [[1, 0], [0, 1]]
    for x in w: P = mul(P, M[x])
    return P
AB, G2 = ['a', 'b'], ['a1', 'b1', 'a2', 'b2']

# 1. Free group F2: free reduction against the integer matrices a = [[1,2],[0,1]], b = [[1,0],[2,1]]
M = {1: [[1, 2], [0, 1]], 2: [[1, 0], [2, 1]], -1: [[1, -2], [0, 1]], -2: [[1, 0], [-2, 1]]}
for w in ([1, 2, -2, 1, -1, -1], [1, 2, -1, -2]):
    print(f"F2: {show(w, AB)} reduces to {show(reduce(w), AB)}; matrix {prod(w, M)}")
agree, triv = 0, {}
for n in range(1, 9):
    for w in itertools.product([1, 2, -1, -2], repeat=n):
        t = reduce(w) == []
        agree += t == (prod(w, M) == [[1, 0], [0, 1]])
        triv[n] = triv.get(n, 0) + t
assert agree == sum(4 ** n for n in range(1, 9))
assert [triv[n] for n in (2, 4, 6, 8)] == [4, 28, 232, 2092]  # closed walks on the 4-regular tree
print(f"F2, all {agree} words of 1 to 8 letters: reduction and matrices agree on every one")
print(f"F2 trivial words of length 2, 4, 6, 8: {triv[2]}, {triv[4]}, {triv[6]}, {triv[8]}")

# 2. Z^2 = <a, b | abAB>: area of a^n b^n A^n B^n, upper road by swaps, lower road by signed area
def swaps(w):  # rewrite with ab = ba (one relator each) until all a-letters stand before all b-letters
    w, n = reduce(w), 0
    while True:
        i = next((i for i in range(len(w) - 1) if abs(w[i]) == 2 and abs(w[i + 1]) == 1), None)
        if i is None: return n, reduce(w)
        w[i], w[i + 1], n = w[i + 1], w[i], n + 1
        w = reduce(w)
def area_up(w): return min(swaps(w)[0], swaps([c // abs(c) * (3 - abs(c)) for c in w])[0])  # sort a-first or b-first
def signed_area(w):  # sum of x * dy along the walk; a relator changes it by exactly 1
    x = s = 0
    for c in w:
        if abs(c) == 1: x += c
        else: s += x * (c // 2)
    return s
print("Z2: n, word length N = 4n, swaps used, signed area, N^2/16, N^2/4")
for n in range(1, 7):
    w = [1] * n + [2] * n + [-1] * n + [-2] * n
    k, rest = swaps(w)
    assert rest == [] and k == signed_area(w) == n * n
    print(f"  n {n}: N {4 * n}, swaps {k}, signed area {signed_area(w)}, {(4 * n) ** 2 // 16}, {(4 * n) ** 2 // 4}")
for N in (4, 6, 8):
    trivial = [list(w) for w in itertools.product([1, 2, -1, -2], repeat=N)
               if sum(c for c in w if abs(c) == 1) == 0 and sum(c for c in w if abs(c) == 2) == 0]
    lo, hi = max(abs(signed_area(w)) for w in trivial), max(area_up(w) for w in trivial)
    assert all(swaps(w)[1] == [] for w in trivial) and lo == hi == N * N // 16
    print(f"Z2 Dehn function, all {len(trivial)} trivial words of length {N}: lower {lo}, upper {hi}")

# 3. Genus 2: <a1, b1, a2, b2 | a1 b1 A1 B1 a2 b2 A2 B2>, Dehn's algorithm against the octagon's matrices
r = [1, 2, -1, -2, 3, 4, -3, -4]
w = [1, 2, -1, -2, 3, 4, 4, -3, -4, 1, 2, -1, -2, -4]
cur = reduce(w)
for i, k in dehn(w, r)[1]:
    R = next(R for R in [r[j:] + r[:j] for j in range(8)] + [inv(r)[j:] + inv(r)[:j] for j in range(8)] if cur[i:i + k] == R[:k])
    print(f"Dehn step: {show(cur, G2)} ({len(cur)}): {k} letters {show(R[:k], G2)} -> {show(inv(R[k:]), G2)}")
    cur = reduce(cur[:i] + inv(R[k:]) + cur[i + k:])
print(f"Dehn result: {show(cur, G2)}, area at most {len(dehn(w, r)[1])}")
c, s = 1 + math.sqrt(2), math.sqrt(2 + 2 * math.sqrt(2))  # cosh and sinh of the octagon's inradius
def side(phi, psi): return [[c * complex(math.cos(phi), math.sin(phi)), s * complex(math.cos(psi), math.sin(psi))],
                            [s * complex(math.cos(psi), -math.sin(psi)), c * complex(math.cos(phi), -math.sin(phi))]]
H = {1: side(math.pi / 4, -math.pi / 4), 2: side(3 * math.pi / 4, 0), 3: side(math.pi / 4, 3 * math.pi / 4), 4: side(3 * math.pi / 4, math.pi)}
for g in range(1, 5): H[-g] = [[H[g][1][1], -H[g][0][1]], [-H[g][1][0], H[g][0][0]]]
def moved(w): P = prod(w, H); return abs(P[0][1] / P[1][1])  # where the octagon's centre lands, in the disc
P = prod(r, H)
assert max(abs(P[i][j] - (i == j)) for i in range(2) for j in range(2)) < 1e-9
print(f"octagon: c = {c:.6f}, s = {s:.6f}; each generator moves the centre to radius {moved([1]):.6f}; relator matrix = I")
conj = [R[k:] + R[:k] for R in (r, inv(r)) for k in range(8)]
short = [list(g) for n in range(3) for g in itertools.product([1, 2, 3, 4, -1, -2, -3, -4], repeat=n) if reduce(list(g)) == list(g)]
setA = [reduce(g + R + inv(g)) for g in short for R in conj]
setB = [x[:i] + [y] + x[i + 1:] for x in setA for i in range(len(x)) for y in (1, 2, 3, 4, -1, -2, -3, -4) if y != x[i]]
setC = [reduce(g + R + inv(g) + h + Q + inv(h)) for g in short[:9] for R in conj for h in short[:9] for Q in conj]
for name, ws in (("one conjugate u R U, |u| <= 2", setA), ("set A with one letter changed", setB), ("two conjugates, |u|, |v| <= 1", setC)):
    res, mv = [dehn(x, r) for x in ws], [moved(x) for x in ws]
    d, m = [e[0] == [] for e in res], [v < 0.5 for v in mv]
    assert d == m and all(v < 1e-6 or v > 0.9 for v in mv)  # the identity, or a whole tile away
    assert all(2 * len(e[1]) <= len(reduce(x)) for e, x in zip(res, ws))  # steps <= N/2: a linear Dehn function
    print(f"genus 2, {name}: {len(ws)} words, {sum(d)} trivial by Dehn, {sum(m)} by matrices, all agree")

# 4. What breaks
t = [1, 1, 2, 2, -1, -1, -2, -2]
print(f"torus: Dehn on {show(t, AB)} (signed area {signed_area(t)}) stops at {show(dehn(t, [1, 2, -1, -2])[0], AB)}")
print(f"genus 2, free reduction only: {show(r, G2)} stays at {len(reduce(r))} letters")
x1 = inv(r[4:])
cyc = dehn([1, 2, -1, -2], r, keep=4)
assert len(cyc[1]) == 50 and len(cyc[0]) == 4 and dehn([1, 2, -1, -2], r)[0] == [1, 2, -1, -2]
print(f"exactly half allowed: {show(r[:4], G2)} -> {show(x1, G2)} -> {show(r[:4], G2)}, still 4 letters after 50 steps")
print(f"length bound N/2 used on Z2 at n = 6: N 24, bound {24 // 2}, true area {signed_area([1] * 6 + [2] * 6 + [-1] * 6 + [-2] * 6)}")

# 5. SL(2, Z), the shelf's house example: a matrix group answers by multiplying
S, T = [[0, -1], [1, 0]], [[1, 1], [0, 1]]
ST3 = prod([1, 2] * 3, {1: S, 2: T})
assert ST3 == mul(S, S) == [[-1, 0], [0, -1]]
print(f"SL(2,Z): (ST)^3 = {ST3} = S^2, so the word STSTSTSS is trivial")
f = [1] * 3 + [2] * 3 + [-1] * 3 + [-2] * 3
print(f"figure, grid 3 x 3 cells of side 80, corner (60, 300); boundary {show(f, AB)}; signed area {signed_area(f)}, swaps {swaps(f)[0]}")
print("ALL CHECKS PASS")

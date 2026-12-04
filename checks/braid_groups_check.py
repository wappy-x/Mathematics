# Braid groups -- the check behind the card.  Standard library only.
# A Laurent polynomial in t is a dict {power: whole-number coefficient}; a matrix is
# a list of rows; a braid word is a list of letters, i standing for sigma_i.
from math import cos, sin, pi

def padd(p, q):
    r = dict(p)
    for e, c in q.items(): r[e] = r.get(e, 0) + c
    return {e: c for e, c in r.items() if c}
def pmul(p, q):
    r = {}
    for e, c in p.items():
        for f, d in q.items(): r[e + f] = r.get(e + f, 0) + c * d
    return {e: c for e, c in r.items() if c}
def mmul(m, n):
    out = []
    for row in m:
        cells = []
        for j in range(len(n[0])):
            s = {}
            for k in range(len(n)): s = padd(s, pmul(row[k], n[k][j]))
            cells.append(s)
        out.append(cells)
    return out
def show(p):
    if not p: return "0"
    terms = []
    for e in sorted(p):
        c, x = p[e], "" if e == 0 else ("t" if e == 1 else f"t^{e}")
        mag = str(abs(c)) if (abs(c) != 1 or not x) else ""
        terms.append(("- " if c < 0 else "+ ") + mag + x)
    s = " ".join(terms)
    return s[2:] if s[0] == "+" else "-" + s[2:]
def mshow(m): return "[" + ", ".join("[" + ", ".join(show(p) for p in r) + "]" for r in m) + "]"
def at(m, t): return [[sum(c * t ** e for e, c in p.items()) for p in r] for r in m]
def ident(n): return [[{0: 1} if i == j else {} for j in range(n)] for i in range(n)]
def yn(claim): return "yes" if claim else "no"

ONE, T, NT = {0: 1}, {1: 1}, {1: -1}
RED = {1: [[NT, ONE], [{}, ONE]], 2: [[ONE, {}], [T, NT]]}      # reduced Burau of B_3
def burau(i, n):                                                 # unreduced Burau of B_n
    m = ident(n)
    m[i - 1][i - 1], m[i - 1][i], m[i][i - 1], m[i][i] = {0: 1, 1: -1}, T, ONE, {}
    return m
def rho(word, gens, n):
    m = ident(n)
    for i in word: m = mmul(m, gens(i))
    return m
def red(word): return rho(word, RED.get, 2)
def perm(word, n):                                # where each strand ends: the map to S_n
    p = list(range(1, n + 1))
    for i in word: p[i - 1], p[i] = p[i], p[i - 1]
    return p

def fred(w):                                      # free reduction of a word in a_1, a_2, ...
    out = []
    for x in w:
        if out and out[-1] == -x: out.pop()
        else: out.append(x)
    return out
def artin(word, n):                               # Artin's action on the free group F_n
    img = {g: [g] for g in range(1, n + 1)}
    for i in word:
        a = {g: [g] for g in range(1, n + 1)}
        a[i], a[i + 1] = [i, i + 1, -i], [i]
        sub = lambda x: img[x] if x > 0 else [-y for y in reversed(img[-x])]
        img = {g: fred([y for x in a[g] for y in sub(x)]) for g in img}
    return img

def motion(th):                                   # three points in the plane at angle th
    return [(-cos(th), -sin(th)), (0.3 * sin(th), 0.0), (cos(th), sin(th))]
def read_braid(turn, steps=3600):                 # a loop of points -> a braid word
    word, order = [], sorted(range(3), key=lambda k: motion(0)[k][0])
    for s in range(1, steps + 1):
        pts = motion(turn * s / steps)
        new = sorted(range(3), key=lambda k: pts[k][0])
        diff = [i for i in range(3) if new[i] != order[i]]
        assert len(diff) in (0, 2)
        if diff:
            i = diff[0]; right, left = order[i], order[i + 1]   # right: the point moving right
            word.append((i + 1) * (1 if pts[right][1] < pts[left][1] else -1))
        order = new
    return word, [order[k] + 1 for k in range(3)]

def alexander(m, n):                              # det(I - M) (1 - t) / (1 - t^n)
    a = [[padd(ident(len(m))[i][j], {e: -c for e, c in m[i][j].items()}) for j in range(len(m))]
         for i in range(len(m))]
    d = a[0][0] if len(m) == 1 else padd(pmul(a[0][0], a[1][1]), pmul(a[0][1], {e: -c for e, c in a[1][0].items()}))
    p, q = pmul(d, {0: 1, 1: -1}), {}
    for k in range(max(p) - n + 1): q[k] = p.get(k, 0) + q.get(k - n, 0)
    q = {e - min(k for k in q if q[k]): c for e, c in q.items() if c}
    return q if q[0] > 0 else {e: -c for e, c in q.items()}

A, B = at(red([1]), -1), at(red([2]), -1)
print(f"Burau at t = -1: sigma_1 -> {A}, sigma_2 -> {B}")
print(f"s1 s2 s1 -> {at(red([1, 2, 1]), -1)}, s2 s1 s2 -> {at(red([2, 1, 2]), -1)}")
print(f"s1 s2 -> {at(red([1, 2]), -1)}, s2 s1 -> {at(red([2, 1]), -1)}")
print(f"full twist (s1 s2)^3 -> {at(red([1, 2] * 3), -1)}")
order = lambda w: next(k for k in range(1, 13) if at(red(w * k), -1) == [[1, 0], [0, 1]])
print(f"orders in SL(2, Z): x = s1 s2 s1 has {order([1, 2, 1])}, y = s1 s2 has {order([1, 2])}")
print(f"reduced Burau: sigma_1 -> {mshow(red([1]))}, sigma_2 -> {mshow(red([2]))}")
print(f"s1 s2 s1 -> {mshow(red([1, 2, 1]))}")
print(f"s2 s1 s2 -> {mshow(red([2, 1, 2]))}")
print(f"x^2 -> {mshow(red([1, 2, 1] * 2))}, y^3 -> {mshow(red([1, 2] * 3))}")
print(f"at t = 1: sigma_1 -> {at(red([1]), 1)}, squared -> {at(red([1, 1]), 1)}")
b4 = lambda w: rho(w, lambda i: burau(i, 4), 4)
rel = [b4([1, 2, 1]) == b4([2, 1, 2]), b4([2, 3, 2]) == b4([3, 2, 3]), b4([1, 3]) == b4([3, 1])]
print(f"B_4 unreduced Burau, as polynomials in t: s1s2s1 = s2s1s2 {yn(rel[0])}, s2s3s2 = s3s2s3 {yn(rel[1])},"
      f" s1s3 = s3s1 {yn(rel[2])}, s1s2 = s2s1 {yn(b4([1, 2]) == b4([2, 1]))}")
print(f"B_4 Burau at t = 1 is a permutation matrix: s1 s2 s3 -> {at(b4([1, 2, 3]), 1)}")
fr = [artin([1, 2, 1], 3) == artin([2, 1, 2], 3), artin([1, 3], 4) == artin([3, 1], 4)]
print(f"Artin's action on the free group: s1s2s1 = s2s1s2 {yn(fr[0])}, s1s3 = s3s1 {yn(fr[1])}")
print(f"  s1 sends a1 to {artin([1], 3)[1]}; s1^2 sends a1 to {artin([1, 1], 3)[1]}")
print(f"  full twist sends a1 to {artin([1, 2] * 3, 3)[1]}")
(half, end_half), (full, end_full) = read_braid(pi), read_braid(2 * pi)
print(f"half turn of the points: word {half}, points end in order {end_half}")
print(f"full turn of the points: word {full}, points end in order {end_full}")
print(f"half turn at t = -1 -> {at(red(half), -1)}; full turn -> {at(red(full), -1)}")
print(f"full turn in Burau -> {mshow(red(full))}")
seen, todo = {(1, 2, 3)}, [(1, 2, 3)]
while todo:
    p = todo.pop()
    for i in (1, 2):
        q = list(p); q[i - 1], q[i] = q[i], q[i - 1]
        if tuple(q) not in seen: seen.add(tuple(q)); todo.append(tuple(q))
print(f"permutations reached from s1, s2: {len(seen)}; s1^2 ends strands at {perm([1, 1], 3)}")
print(f"pure braid s1^2 at t = 2 -> {at(red([1, 1]), 2)}, at t = -1 -> {at(red([1, 1]), -1)}")
print(f"(s1 s2)^6 at t = -1 -> {at(red([1, 2] * 6), -1)}, at t = 2 -> {at(red([1, 2] * 6), 2)}")
tre2, tre3 = alexander([[{3: -1}]], 2), alexander(red([1, 1, 1, 2]), 3)
print(f"trefoil from s1^3 in B_2: {show(tre2)}; from s1^3 s2 in B_3: {show(tre3)}")
cross = lambda w: " ".join(f"({i + 0.5}, {k + 0.5})" for k, i in enumerate(w))
print(f"figure, crossings of s1 s2 s1 at {cross([1, 2, 1])}; of s2 s1 s2 at {cross([2, 1, 2])}")
assert A == [[1, 1], [0, 1]] and B == [[1, 0], [-1, 1]]                 # the spec's matrices
assert red([1, 2, 1]) == red([2, 1, 2]) and red([1, 2]) != red([2, 1])  # braid relation, all t
assert all(rel) and b4([1, 2]) != b4([2, 1]) and all(fr)                # two more roads
assert at(red([1, 2] * 3), -1) == [[-1, 0], [0, -1]] == at(red(full), -1)  # algebra = motion
assert red(full) == [[{3: 1}, {}], [{}, {3: 1}]] and perm(half, 3) == end_half == [3, 2, 1]
assert len(seen) == 6 and perm([1, 1], 3) == [1, 2, 3] and at(red([1, 1]), 2) != [[1, 0], [0, 1]]
assert tre2 == tre3 == {0: 1, 1: -1, 2: 1}                              # Markov: same knot
print("ALL CHECKS PASS")

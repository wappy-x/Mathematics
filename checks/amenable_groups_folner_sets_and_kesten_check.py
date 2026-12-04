# Amenable groups -- the check behind the card.  Nothing is imported but itertools.
# Z2 = the grid of whole-number points; F2 = the free group on a, b, whose picture is
# the 4-regular tree.  Letters 0, 1, 2, 3 stand for a, A, b, B, where A is the undo
# of a and B of b, so a letter's undo is the letter XOR 1.
from itertools import product
STEPS = [(1, 0), (-1, 0), (0, 1), (0, -1)]

def box_boundary(n):                     # road one: count the edges leaving the box
    box = {(x, y) for x in range(-n, n + 1) for y in range(-n, n + 1)}
    out = sum((x + dx, y + dy) not in box for (x, y) in box for dx, dy in STEPS)
    moved = sum((x + 1, y) not in box for (x, y) in box)   # shift the box by a
    return len(box), out, moved

def left(s, w):                          # the letter s written in front of word w
    return w[1:] if w and w[0] == s ^ 1 else (s,) + w

def ball(r):                             # every reduced word of length <= r, in order
    words, layer = [()], [()]
    for _ in range(r):
        layer = [(s,) + w for w in layer for s in range(4) if not (w and w[0] == s ^ 1)]
        words += layer
    return words

def boundary(F):                         # edges of the tree leaving the set F
    S = set(F)
    return sum(left(s, w) not in S for w in F for s in range(4))

def reduce(word):                        # cancel neighbouring letter-undo pairs
    st = []
    for s in word:
        if st and st[-1] == s ^ 1: st.pop()
        else: st.append(s)
    return st

def tree_walks(L, first, down, up):      # road two: the walk's distance from the start
    c, out = [1] + [0] * L, []           # weights: counts (4, 1, 3) or chances (1, 1/4, 3/4)
    for _ in range(L):
        n = [0] * (L + 1)
        n[1] = first * c[0]
        for k in range(1, L + 1):
            n[k - 1] += down * c[k]
            if k < L: n[k + 1] += up * c[k]
        c = n; out.append(c[0])
    return out

def top_eigen(R):                        # road three: radial walk on the radius-R ball
    b = [0.5] + [3 ** 0.5 / 4] * (R - 1)
    def below(x):                        # Sturm count of eigenvalues below x
        q, cnt = -x, 0
        for i in range(R + 1):
            if i: q = -x - b[i - 1] ** 2 / (q if q != 0 else 1e-300)
            cnt += q < 0
        return cnt
    lo, hi = 0.0, 1.0
    for _ in range(60):
        mid = (lo + hi) / 2
        lo, hi = (lo, mid) if below(mid) == R + 1 else (mid, hi)
    return (lo + hi) / 2

print("Z2 boxes [-n, n]^2   n  points  edges out  4(2n+1)  edges/points  moved by a")
for n in [1, 2, 5, 10, 50]:
    pts, out, moved = box_boundary(n)
    assert out == 4 * (2 * n + 1) and moved == 2 * n + 1
    print(f"{n:>23}{pts:>8}{out:>11}{4 * (2 * n + 1):>9}{out / pts:>14.6f}{moved / pts:>12.6f}")
print("F2 balls, the tree   r   words  edges out    4*3^r  edges/points  2|F|+2")
for r in [1, 2, 3, 6]:
    B = ball(r); out = boundary(B)
    assert len(B) == 2 * 3 ** r - 1 and out == 4 * 3 ** r and out >= 2 * len(B) + 2
    print(f"{r:>23}{len(B):>8}{out:>11}{4 * 3 ** r:>9}{out / len(B):>14.6f}{2 * len(B) + 2:>8}")
seg = [(0,) * k for k in range(10)]
print(f"segment e, a, ..., a^9: {len(seg)} words, {boundary(seg)} edges out, bound {2 * len(seg) + 2}")
x, B3, least = 2026, ball(3), 10 ** 9
for _ in range(1000):                    # SplitMix64, seed 2026: random subsets of B3
    F = []
    for w in B3:
        x = (x + 0x9E3779B97F4A7C15) % 2 ** 64
        z = (x ^ (x >> 30)) * 0xBF58476D1CE4E5B9 % 2 ** 64
        z = (z ^ (z >> 27)) * 0x94D049BB133111EB % 2 ** 64
        if (z ^ (z >> 31)) >> 63: F.append(w)
    if F: least = min(least, boundary(F) - 2 * len(F))
assert least >= 2
print(f"1000 random subsets of the radius-3 ball: least (edges out - 2|F|) = {least}")
B6 = ball(6)
pieces = [sum(1 for w in B6 if w and w[0] == s) for s in range(4)]
B5, inA = ball(5), set(w for w in B6 if w and w[0] == 1)
split = all((w and w[0] == 0) or left(1, w) in inA for w in B5)
assert pieces == [364] * 4 and sum(pieces) + 1 == len(B6) == 1457 and split
print(f"radius-6 ball: W(a), W(A), W(b), W(B) hold {pieces[0]} each, plus e: {len(B6)}")
print(f"each of the {len(B5)} words of length <= 5 lies in W(a) or in a.W(A): {'yes' if split else 'no'}")
tw, tp = tree_walks(10, 4, 1, 3), tree_walks(2000, 1.0, 0.25, 0.75)
zb = {}                                  # Z2 walks home, counted by brute force
for L in [2, 4, 6, 8]:
    z_brute = sum(sum(STEPS[i][0] for i in w) == 0 == sum(STEPS[i][1] for i in w)
                  for w in product(range(4), repeat=L))
    f_brute = sum(not reduce(w) for w in product(range(4), repeat=L))
    zf = 1
    for k in range(L // 2): zf = zf * (L - k) // (k + 1)
    assert z_brute == zf * zf and f_brute == tw[L - 1]
    zb[L] = z_brute
    print(f"closed walks of length {L}: Z2 {z_brute} (formula {zf * zf}), F2 {f_brute} (distance walk {tw[L - 1]}), of {4 ** L}")
q, zq, bq = 1.0, {}, {}
for n in range(1, 1001):                 # Z2: (C(2n,n)/4^n)^2; biased Z: C(2n,n)(3/16)^n
    q *= (2 * n - 1) / (2 * n); zq[2 * n] = q * q; bq[2 * n] = q * 0.75 ** n
assert all(abs(zq[L] - zb[L] / 4 ** L) < 1e-12 for L in zb)   # formula against the count
print("  2n  F2 root  F2 ratio root  Z2 root  biased-Z ratio root")
for L in [2, 4, 10, 20, 50, 100, 200, 1000, 2000]:
    rt = tp[L - 1] ** (1 / L)
    rr = (tp[L - 1] / tp[L - 3]) ** 0.5 if L > 2 else tp[1] ** 0.5
    br = (bq[L] / bq[L - 2]) ** 0.5 if L > 2 else bq[2] ** 0.5
    print(f"{L:>4}{rt:>9.6f}{rr:>15.6f}{zq[L] ** (1 / L):>9.6f}{br:>21.6f}")
eig = [top_eigen(R) for R in [10, 100, 1000]]
kesten = 3 ** 0.5 / 2
assert abs(rr - kesten) < 1e-3 and abs(eig[2] - kesten) < 1e-4 and eig[0] < eig[1] < eig[2] < kesten
print("top eigenvalue on the radius-R ball, R = 10, 100, 1000: " + ", ".join(f"{e:.6f}" for e in eig))
assert zq[2000] ** (1 / 2000) > 0.99 and abs(br - kesten) < 1e-3   # Z2 tends to 1; biased Z does not
print(f"Kesten's value sqrt(3)/2 = {kesten:.6f}; walk counts' root tends to 4 times it: {4 * kesten:.6f}")
for n in [10, 50]:
    pts, out, _ = box_boundary(n)            # <P 1_F, 1_F>/|F|: P averages 1_F over the 4 neighbours
    ray = sum(abs(x + dx) <= n and abs(y + dy) <= n for x in range(-n, n + 1)
              for y in range(-n, n + 1) for dx, dy in STEPS) / (4 * pts)
    assert abs(ray - (1 - out / (4 * pts))) < 1e-12 and all(zq[L] >= ray ** L / pts for L in [2, 20, 200, 2000])
    print(f"Z2 box n = {n}: Rayleigh quotient <P 1_F, 1_F>/|F| = {ray:.6f} = 1 - {out}/(4*{pts}), so rho >= it")
print(f"averaging element (a + A + b + B)/4: trivial rep 1.000000, regular rep of F2 {kesten:.6f}")
print(f"mistake: Z2's return probability at 2n = 200 is {zq[200]:.6f}, near 0, yet Z2 is amenable")
print(f"mistake: root of the raw F2 count at 2n = 10: {tw[9] ** 0.1:.6f}, not a probability")
print(f"mistake: F2 root at 2n = 20 read as rho: {tp[19] ** (1 / 20):.6f}")
print(f"mistake: F2 balls as Folner sets, r = 6: edges/points {boundary(B6) / len(B6):.6f}")
print("ALL CHECKS PASS")

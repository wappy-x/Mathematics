# Growth of groups -- the check behind the card.  Standard library only.
# Every ball is counted by breadth-first search on the Cayley graph: start at the
# identity, multiply on one generator at a time, keep each element the first time
# it appears.  The counts are then met by formulas, boxes and recurrences.
import math

def balls(gens, mul, e, N):              # sizes of the balls of radius 0..N, and word lengths
    length, front, sizes = {e: 0}, [e], [1]
    for n in range(1, N + 1):
        new = []
        for g in front:
            for s in gens:
                h = mul(g, s)
                if h not in length:
                    length[h] = n
                    new.append(h)
        front = new
        sizes.append(sizes[-1] + len(new))
    return sizes, length

def add(p, q): return (p[0] + q[0], p[1] + q[1])
def mat(p, q):                           # 2-by-2 integer matrices, stored row by row
    return (p[0] * q[0] + p[1] * q[2], p[0] * q[1] + p[1] * q[3],
            p[2] * q[0] + p[3] * q[2], p[2] * q[1] + p[3] * q[3])
def heis(p, q):                          # [[1,a,c],[0,1,b],[0,0,1]] stored as (a, b, c)
    return (p[0] + q[0], p[1] + q[1], p[2] + q[2] + p[0] * q[1])
def hinv(p): return (-p[0], -p[1], -p[2] + p[0] * p[1])
def comm(g, h, mul, inv): return mul(mul(g, h), mul(inv(g), inv(h)))
def dih(p, q): return (p[0] * q[0], p[0] * q[1] + p[1])   # x -> sign*x + shift
def dinv(p): return (p[0], -p[0] * p[1])
def show(v): return ", ".join(str(x) for x in v)
def yn(c): return "yes" if c else "no"
def rank(vs):                            # rank of integer vectors (a, b, c), by exact elimination
    rows, r = [list(v) for v in vs if any(v)], 0
    for j in range(3):
        piv = next((i for i in range(r, len(rows)) if rows[i][j]), None)
        if piv is None: continue
        rows[r], rows[piv] = rows[piv], rows[r]
        rows = rows[:r + 1] + [[x * rows[r][j] - y * row[j] for x, y in zip(row, rows[r])] for row in rows[r + 1:]]
        r += 1
    return r

I2 = (1, 0, 0, 1)
z2, _ = balls([(1, 0), (-1, 0), (0, 1), (0, -1)], add, (0, 0), 12)
hexa, _ = balls([(1, 0), (-1, 0), (0, 1), (0, -1), (1, 1), (-1, -1)], add, (0, 0), 12)
diamond = [sum(1 for x in range(-n, n + 1) for y in range(-n, n + 1) if abs(x) + abs(y) <= n)
           for n in range(13)]
f2, _ = balls([(1, 2, 0, 1), (1, -2, 0, 1), (1, 0, 2, 1), (1, 0, -2, 1)], mat, I2, 12)
ab = mat((1, 2, 0, 1), (1, 0, 2, 1))
f2x, _ = balls([(1, 2, 0, 1), (1, -2, 0, 1), (1, 0, 2, 1), (1, 0, -2, 1), ab, (ab[3], -ab[1], -ab[2], ab[0])],
               mat, I2, 8)
hz, hlen = balls([(1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0)], heis, (0, 0, 0), 12)
sl, _ = balls([(0, -1, 1, 0), (0, 1, -1, 0), (1, 1, 0, 1), (1, -1, 0, 1)], mat, I2, 14)
dinf, _ = balls([(-1, 0), (-1, 1)], dih, (1, 0), 12)

print("Z2, steps (+-1,0),(0,+-1), balls n = 0..12: " + show(z2))
print(f"  formula 2n^2+2n+1: {yn(z2 == [2*n*n + 2*n + 1 for n in range(13)])}; "
      f"points with |x|+|y| <= n: {yn(z2 == diamond)}")
print("Z2, add the steps +-(1,1), balls n = 0..12: " + show(hexa))
sand = all(z2[n] <= hexa[n] and (n > 6 or hexa[n] <= z2[2 * n]) for n in range(13))
print(f"  formula 3n^2+3n+1: {yn(hexa == [3*n*n + 3*n + 1 for n in range(13)])}; "
      f"old(n) <= new(n) <= old(2n): {yn(sand)}, at n = 6: {z2[6]} <= {hexa[6]} <= {z2[12]}")
print("F2 as the matrices [[1,2],[0,1]], [[1,0],[2,1]], balls n = 0..12: " + show(f2))
print(f"  formula 2*3^n-1: {yn(f2 == [2 * 3**n - 1 for n in range(13)])}; "
      f"recurrence b(n) = 4b(n-1) - 3b(n-2), roots 3 and 1: "
      f"{yn(all(f2[n] == 4 * f2[n-1] - 3 * f2[n-2] for n in range(2, 13)))}")
print("F2, add the letter ab, balls n = 0..8: " + show(f2x))
print(f"  ratio b(8)/b(7) {f2x[8] / f2x[7]:.6f} (rate 4, was 3); formula 2^(2n+1)-1: "
      f"{yn(f2x == [2 ** (2*n + 1) - 1 for n in range(9)])}")
print("Heisenberg group, generators x, y, balls n = 0..12: " + show(hz))
inbox = lambda p, m, cmax: abs(p[0]) <= m and abs(p[1]) <= m and abs(p[2]) <= cmax
upper = all(inbox(p, l, l * l // 4) for p, l in hlen.items())
lower = all(hlen.get((a, b, c), 99) <= n for n in range(13) for m in [n // 4]
            for a in range(-m, m + 1) for b in range(-m, m + 1) for c in range(-m * m, m * m + 1))
box = lambda m: (2 * m + 1) ** 2 * (2 * m * m + 1)
print(f"  ball n inside the box |a|,|b| <= n, |c| <= n^2/4: {yn(upper)}; "
      f"box m = floor(n/4), |c| <= m^2, inside ball n: {yn(lower)}")
print(f"  n = 12: box(3) {box(3)} <= ball {hz[12]} <= box(12) {box(12)}; "
      f"largest |c| in the ball {max(abs(p[2]) for p in hlen)}")
print("  word length of z^1, z^4, z^9 (z = [x, y]): " + show(hlen[(0, 0, k)] for k in [1, 4, 9]))
x, y = (1, 0, 0), (0, 1, 0)
z = comm(x, y, heis, hinv)
ball2 = [p for p, l in hlen.items() if l <= 2]                    # the layers, from commutators in the ball
lay2 = {comm(g, h, heis, hinv) for g in ball2 for h in ball2}       # generators of G_2 = [G, G]
lay3 = {comm(g, h, heis, hinv) for g in ball2 for h in lay2}        # generators of G_3 = [G, G_2]
r2, r3 = rank(lay2), rank(lay3)
r1 = rank(list(lay2) + ball2) - r2                                  # rank of G / G_2
deg = 1 * r1 + 2 * r2
print(f"  [x, y] = {z}; [x, z] = {comm(x, z, heis, hinv)}; [y, z] = {comm(y, z, heis, hinv)}")
print(f"  layer ranks from commutators in the ball of radius 2: r1 = {r1}, r2 = {r2}, r3 = {r3}")
print(f"  Bass-Guivarc'h: 1 x {r1} + 2 x {r2} = {deg}")
print("doubling exponent log2(b(n)/b(n/2)):   n = 4     n = 8    n = 12")
for name, b in [("Z2", z2), ("Heisenberg", hz), ("F2", f2)]:
    print(f"  {name:<12}" + "".join(f"{math.log2(b[n] / b[n // 2]):10.6f}" for n in [4, 8, 12]))
sph = [sl[n] - sl[n - 1] for n in range(1, 15)]
print("SL(2,Z), generators S, T and inverses, balls n = 0..14: " + show(sl))
print("  spheres n = 1..14: " + show(sph))
fib = all(sph[k] == sph[k - 1] + sph[k - 2] for k in range(4, 14))
print(f"  each sphere from n = 5 is the sum of the two before: {yn(fib)}; "
      f"s(14)/s(13) = {sph[13] / sph[12]:.6f}, golden ratio {(1 + 5 ** 0.5) / 2:.6f}")
print("sphere over ball at the last radius, a Folner test: "
      f"Z2 {(z2[12] - z2[11]) / z2[12]:.6f}, Heisenberg {(hz[12] - hz[11]) / hz[12]:.6f}, "
      f"F2 {(f2[12] - f2[11]) / f2[12]:.6f}")
print("chart, log10 of ball size n = 0..12")
for name, b in [("Z2", z2), ("Heisenberg", hz), ("F2", f2)]:
    print(f"  {name:<12}" + ", ".join(f"{math.log10(v):.2f}" for v in b))
s, t = (-1, 0), (-1, 1)                  # two reflections of the line: x -> -x, x -> 1 - x
chain, g = [], t
for _ in range(4):
    g = comm(s, g, dih, dinv)
    chain.append(g[1])
print("infinite dihedral group, balls n = 0..12: " + show(dinf))
print(f"  formula 2n+1: {yn(dinf == [2*n + 1 for n in range(13)])}; [s,t], [s,[s,t]], ... "
      f"shift by {show(chain)}: never the identity")
print(f"mistake: words of length <= 10 in Z2 {(4 ** 11 - 1) // 3}, elements {z2[10]}")
print(f"mistake: generators of the Heisenberg group {r1}, its degree {deg}")
lo, hi = 2.0, 3.0                        # X0: the root of X^3 - X^2 - 2X - 4 between 2 and 3, by bisection
for _ in range(60):
    mid = (lo + hi) / 2
    lo, hi = (mid, hi) if mid * mid * mid - mid * mid - 2 * mid - 4 < 0 else (lo, mid)
alpha = math.log(2) / math.log(lo)
print(f"Grigorchuk's upper exponent log 31 / log 32 = {math.log(31) / math.log(32):.6f}; "
      f"exponent proved in 2020, log 2 / log X0 with X0^3 - X0^2 - 2 X0 - 4 = 0: {alpha:.6f}")
assert z2 == diamond and z2 == [2*n*n + 2*n + 1 for n in range(13)]  # search = lattice count
assert sand and hexa == [3*n*n + 3*n + 1 for n in range(13)]          # change of generators
assert f2 == [2 * 3**n - 1 for n in range(13)]                       # matrices = reduced words
assert upper and lower and hz[12] > box(3) and hz[12] < box(12)       # the box sandwich
assert z == (0, 0, 1) and comm(x, z, heis, hinv) == comm(y, z, heis, hinv) == (0, 0, 0)
assert (r1, r2, r3) == (2, 1, 0)                                     # two layers, ranks 2 and 1
assert abs(math.log2(hz[12] / hz[6]) - deg) < 0.15                   # degree 4, two ways
assert fib and abs(sph[13] / sph[12] - (1 + 5 ** 0.5) / 2) < 1e-5    # SL(2,Z) grows like phi^n
assert dinf == [2*n + 1 for n in range(13)] and all(c != 0 for c in chain)
assert abs(alpha - 0.7674) < 1e-4                                    # the value stated in the 2020 paper
print("ALL CHECKS PASS")

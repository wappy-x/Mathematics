# Octonions: doubling the quaternions gives an 8-dimensional real algebra with division that is
# alternative but not associative -- the check behind the card.  Standard library only, integers only.
# An element of the n-th doubling is a list of 2^n integers, on the doubling's own units u0..u(2^n - 1).
# Doubling rule: (a, b)(c, d) = (ac - d'b, da + bc'), where ' is the conjugate.  The octonion units e1..e7
# follow the Fano rule e_i e_(i+1) = e_(i+3), indices mod 7.  Roads: the doubling against the Fano table;
# the inverse from the conjugate against Gauss-Jordan elimination; associating unit triples counted one
# by one against a count from the seven Fano lines.
import math
def add(x, y): return [p + q for p, q in zip(x, y)]
def sub(x, y): return [p - q for p, q in zip(x, y)]
def conj(x): return [x[0]] + [-v for v in x[1:]]
def norm(x): return sum(v * v for v in x)
def mul(x, y, naive=False):                 # the Cayley-Dickson doubling, applied recursively
    if len(x) == 1: return [x[0] * y[0]]
    h = len(x) // 2
    a, b, c, d = x[:h], x[h:], y[:h], y[h:]
    if naive: return sub(mul(a, c, True), mul(d, b, True)) + add(mul(d, a, True), mul(b, c, True))
    return sub(mul(a, c), mul(conj(d), b)) + add(mul(d, a), mul(b, conj(c)))
def unit(k, n=8): return [int(i == k) for i in range(n)]
LINES = [(i, i % 7 + 1, (i + 2) % 7 + 1) for i in range(1, 8)]   # (1,2,4), (2,3,5), ..., (7,1,3)
T = {}
for i in range(8):
    T[(0, i)] = T[(i, 0)] = (1, i)
    if i: T[(i, i)] = (-1, 0)
for a, b, c in LINES:
    for p, q, r in ((a, b, c), (b, c, a), (c, a, b)):
        T[(p, q)], T[(q, p)] = (1, r), (-1, r)
def fmul(x, y):                             # product straight from the Fano table
    z = [0] * 8
    for i in range(8):
        for j in range(8):
            s, k = T[(i, j)]
            z[k] += s * x[i] * y[j]
    return z
def fmt(v, e="e"):
    out = ""
    for k, c in enumerate(v):
        if c == 0: continue
        mag = str(abs(c)) if abs(c) != 1 or k == 0 else ""
        out += (" - " if c < 0 else " + ") if out else ("-" if c < 0 else "")
        out += mag + ("" if k == 0 else e + str(k))
    return out or "0"
def assoc(x, y, z, m=mul): return sub(m(m(x, y), z), m(x, m(y, z)))
seed = 20261130
def rnd():                                  # SplitMix64, mapped to an integer from -3 to 3
    global seed
    seed = (seed + 0x9E3779B97F4A7C15) % 2**64
    z = seed
    z = ((z ^ (z >> 30)) * 0xBF58476D1CE4E5B9) % 2**64
    z = ((z ^ (z >> 27)) * 0x94D049BB133111EB) % 2**64
    return (z ^ (z >> 31)) % 7 - 3
print("1. The doubling, level by level: failures in 100 random triples")
print("algebra,dim,commutative,associative,alternative,norm,moufang,artin")
fails = {}
for name, n in (("C", 2), ("H", 4), ("O", 8), ("S", 16)):
    f = [0, 0, 0, 0, 0, 0]
    for t in range(100):
        x, y, z = [rnd() for _ in range(n)], [rnd() for _ in range(n)], [rnd() for _ in range(n)]
        f[0] += mul(x, y) != mul(y, x)
        f[1] += any(assoc(x, y, z))
        f[2] += any(assoc(x, x, y)) or any(assoc(y, x, x))
        f[3] += norm(mul(x, y)) != norm(x) * norm(y)
        f[4] += (mul(z, mul(x, mul(z, y))) != mul(mul(mul(z, x), z), y) or mul(x, mul(z, mul(y, z))) !=
                 mul(mul(mul(x, z), y), z) or mul(mul(z, x), mul(y, z)) != mul(mul(z, mul(x, y)), z))
        f[5] += any(assoc(mul(x, y), mul(y, x), x))   # Artin: words in x and y alone associate
    fails[name] = f
    print("%s,%d,%d,%d,%d,%d,%d,%d" % (name, n, *f))
assert fails["H"][1] == 0 and fails["H"][0] > 0, "quaternions must be associative, not commutative"
assert fails["O"][1] > 0 and fails["O"][2:] == [0, 0, 0, 0], "octonions: not associative, but alternative"
assert fails["S"][2] > 0 and fails["S"][3] > 0 and fails["S"][5] > 0, "one more doubling loses the alternative law"
print("2. The Fano table against the doubling")
f = [unit(0), unit(1), unit(2), unit(4)]    # e1, e2, e3 sent to the doubling's u1, u2, u4
f.append(mul(f[1], f[2])); f.append(mul(f[2], f[3])); f.append(mul(f[3], f[4])); f.append(mul(f[4], f[5]))
def phi(v): return [sum(v[k] * f[k][i] for k in range(8)) for i in range(8)]
def back(w): return [sum(w[i] * f[k][i] for i in range(8)) for k in range(8)]   # f is a signed permutation
agree = sum(phi(fmul(unit(i), unit(j))) == mul(f[i], f[j]) for i in range(8) for j in range(8))
print("Fano units on the doubling's units:", ", ".join("e%d=%s" % (k, fmt(f[k], "u")) for k in range(1, 8)))
print("unit products agreeing: %d of 64" % agree)
assert agree == 64, "the Fano table is the doubled quaternions, relabelled"
print("doubling's own labels: u1 u2 =", fmt(mul(unit(1), unit(2)), "u"))
e = [unit(k) for k in range(8)]
L, R = fmul(fmul(e[1], e[2]), e[3]), fmul(e[1], fmul(e[2], e[3]))
print("(e1 e2) e3 =", fmt(L), "; e1 (e2 e3) =", fmt(R))
assert L == [0, 0, 0, 0, 0, 0, -1, 0] and R == [-v for v in L]
same = sum(not any(assoc(e[i], e[j], e[k], fmul)) for i in range(1, 8) for j in range(1, 8) for k in range(1, 8))
print("unit triples that associate: %d of 343; regroup with a sign flip: %d" % (same, 343 - same))
print("by the Fano lines: %d with a repeated unit + %d on one line = %d" % (343 - 210, 6 * len(LINES), 133 + 6 * len(LINES)))
assert same == 343 - 7 * 6 * 5 + 6 * len(LINES), "repeats, plus distinct triples on one Fano line"
print("3. The example x = 1 + e1 + 2e2, y = e3")
x, y = [1, 1, 2, 0, 0, 0, 0, 0], e[3]
xy, xx = fmul(x, y), fmul(x, x)
print("x y =", fmt(xy), "; x x =", fmt(xx))
print("x (x y) =", fmt(fmul(x, xy)), "; (x x) y =", fmt(fmul(xx, y)))
print("(y x) x =", fmt(fmul(fmul(y, x), x)), "; y (x x) =", fmt(fmul(y, xx)))
assert fmul(x, xy) == fmul(xx, y) and fmul(fmul(y, x), x) == fmul(y, xx)
print("x (x y) through the doubling =", fmt(back(mul(phi(x), mul(phi(x), phi(y))))))
assert back(mul(phi(x), mul(phi(x), phi(y)))) == fmul(x, xy)
print("|x|^2 = %d ; x xbar = %s" % (norm(x), fmt(fmul(x, conj(x)))))
z6 = fmul(conj(x), y)                        # z = x^-1 y = xbar y / |x|^2, held as 6 z
print("6 z = xbar y =", fmt(z6), "; x (6 z) =", fmt(fmul(x, z6)))
assert fmul(x, z6) == [norm(x) * v for v in y]
M = [[fmul(x, e[j])[i] for j in range(8)] + [y[i]] for i in range(8)]   # solve x z = y by elimination
for c in range(8):
    p = next(r for r in range(c, 8) if M[r][c]); M[c], M[p] = M[p], M[c]
    for r in range(8):
        if r != c and M[r][c]:
            M[r] = [M[c][c] * a - M[r][c] * b for a, b in zip(M[r], M[c])]
            g = 0
            for a in M[r]: g = math.gcd(g, abs(a))
            M[r] = [a // g for a in M[r]]
assert all(6 * M[i][8] % M[i][i] == 0 for i in range(8))
ge = [6 * M[i][8] // M[i][i] for i in range(8)]
print("6 z by Gauss-Jordan =", fmt(ge))
assert ge == z6, "elimination agrees with the conjugate formula"
print("4. What breaks")
w6 = fmul(y, conj(x))
print("wrong side, 6 z = y xbar:", fmt(w6), "; x (6 z) =", fmt(fmul(x, w6)))
t = fmul(conj(x), fmul(fmul(x, y), e[4]))
print("cancel x past a third unit: xbar((x e3) e4) = %s ; 6 e3 e4 = %s" % (fmt(t), fmt([6 * v for v in fmul(y, e[4])])))
assert t != [6 * v for v in fmul(y, e[4])]
w = mul(unit(1, 4), unit(2, 4), True)
p, q = add(unit(0, 4), w), sub(unit(0, 4), w)
print("no conjugates: w = u1 u2 =", fmt(w, "u"), "; w w =", fmt(mul(w, w, True), "u"),
      "; (1 + w)(1 - w) =", fmt(mul(p, q, True), "u"), "; norms", norm(p) * norm(q), "vs", norm(mul(p, q, True)))
hit = next((a, b, c) for a in range(1, 16) for b in range(a + 1, 16) for c in range(1, 16)
           if any(assoc(add(unit(a, 16), unit(b, 16)), add(unit(a, 16), unit(b, 16)), unit(c, 16))))
xs = add(unit(hit[0], 16), unit(hit[1], 16))
print("sedenions: x = u%d + u%d, y = u%d: x(xy) - (xx)y =" % hit, fmt([-v for v in assoc(xs, xs, unit(hit[2], 16))], "u"))
s3 = math.sqrt(3)
print("figure,top,210.00,50.00,left,60.00,%.2f,right,360.00,%.2f,centre,210.00,%.2f,radius,%.2f"
      % (50 + 150 * s3, 50 + 150 * s3, 50 + 100 * s3, 50 * s3))
print("ALL CHECKS PASS")

# Division rings -- the check behind the card.  Nothing is imported.
# A quaternion a + bi + cj + dk is the tuple (a, b, c, d) of whole numbers.
# Part 1 computes in H.  Part 2 tests Wedderburn's class equation for a would-be
# finite division ring: centre of q elements, q^n elements, n > 1.  Part 3
# counts finite rings that break a hypothesis.

def mul(p, q, s=-1):             # i*i = -1, j*j = s (s = -1 is H), k = ij
    a, b, c, d = p
    e, f, g, h = q
    return (a*e - b*f + s*c*g + s*d*h, a*f + b*e - s*c*h + s*d*g,
            a*g + c*e - b*h + d*f, a*h + d*e + b*g - c*f)

def yn(b): return "yes" if b else "no"
def add(*qs): return tuple(sum(t) for t in zip(*qs))
def sc(t, q): return tuple(t * x for x in q)
def norm(q): return sum(x * x for x in q)
def conj(q): return (q[0], -q[1], -q[2], -q[3])

def det(m):                      # determinant by expansion along the top row
    if len(m) == 1: return m[0][0]
    return sum((-1) ** c * m[0][c] * det([r[:c] + r[c + 1:] for r in m[1:]])
               for c in range(len(m)))

def cramer(m, rhs):              # numerators of m x = rhs; x = numerator / det
    return [det([r[:c] + [rhs[i]] + r[c + 1:] for i, r in enumerate(m)])
            for c in range(len(m))]

one, i, j, k = (1, 0, 0, 0), (0, 1, 0, 0), (0, 0, 1, 0), (0, 0, 0, 1)
print("Part 1: the quaternions H, (a, b, c, d) = a + bi + cj + dk")
print("i*j =", mul(i, j), " j*i =", mul(j, i))
print("i*i, j*j, k*k, i*j*k:", mul(i, i), mul(j, j), mul(k, k), mul(mul(i, j), k))
p, r = (1, 2, 3, 4), (1, -1, 1, 1)
pr, rp = mul(p, r), mul(r, p)
print("p =", p, " r =", r, " p*r =", pr, " r*p =", rp)
print("N(p), N(r), N(pr):", norm(p), norm(r), norm(pr))
print("p * conj(p) =", mul(p, conj(p)), " so p^-1 = conj(p)/30 =", conj(p), "/ 30")
print("120 (pr)^-1 = conj(pr) =", conj(pr), " conj(r)*conj(p) =", mul(conj(r), conj(p)),
      " conj(p)*conj(r) =", mul(conj(p), conj(r)))
cols = [mul(p, e) for e in (one, i, j, k)]           # left-multiplication matrix
L = [[cols[c][r] for c in range(4)] for r in range(4)]
D, num = det(L), cramer(L, [1, 0, 0, 0])
print("Cramer on the 4 x 4 matrix of p: det =", D, " numerators =", num)
print("p^2 - 2p + 30 =", add(mul(p, p), sc(-2, p), (30, 0, 0, 0)),
      " (p - 1)^2 =", mul(add(p, (-1, 0, 0, 0)), add(p, (-1, 0, 0, 0))))
w, pw, twos = (1, 1, 1, 1), (1, 0, 0, 0), []        # u = w/2 = (1 + i + j + k)/2
for m in range(1, 7):
    pw = mul(pw, w)                                   # w^m = 2^m u^m
    assert all(x % 2 ** (m - 1) == 0 for x in pw)
    twos.append(tuple(x // 2 ** (m - 1) for x in pw))
order = next(m for m in range(1, 13) if twos[m - 1] == (2, 0, 0, 0))
print("2u^m for m = 1..6:", *twos)
print("N(2u) =", norm(w), "so N(u) = 1;  order of u =", order)
print("4(u^2 - u + 1) = w^2 - 2w + 4 =", add(mul(w, w), sc(-2, w), (4, 0, 0, 0)))
roots = [(i, 1), (j, 1), (k, 1), ((0, 2, 2, 1), 3), ((0, 3, 0, 4), 5)]
print("x^2 = -1 for x = i, j, k, (2i + 2j + k)/3, (3i + 4k)/5:",
      yn(all(mul(v, v) == (-t * t, 0, 0, 0) for v, t in roots)))
split = mul((1, 0, 1, 0), (1, 0, -1, 0), s=1)
print("split rule j*j = +1: (1 + j)(1 - j) =", split)

print("Part 2: Wedderburn, n > 1")
phi = {1: [-1, 1]}                                    # coefficients, constant first
def divide(num, den):                                 # exact division by a monic den
    num, out = num[:], [0] * (len(num) - len(den) + 1)
    for t in range(len(out) - 1, -1, -1):
        out[t] = num[t + len(den) - 1]
        for s, c in enumerate(den): num[t + s] -= out[t] * c
    assert not any(num)
    return out
for n in range(2, 7):
    f = [-1] + [0] * (n - 1) + [1]                    # x^n - 1
    for d in range(1, n):
        if n % d == 0: f = divide(f, phi[d])
    phi[n] = f
for n in range(2, 7): print(f"Phi_{n} coefficients, constant first:", phi[n])
def ev(f, x): return sum(c * x ** t for t, c in enumerate(f))
def mobius(m):
    r, p_ = 1, 2
    while p_ * p_ <= m:
        if m % p_ == 0:
            m //= p_
            if m % p_ == 0: return 0
            r = -r
        p_ += 1
    return -r if m > 1 else r
def phi_mobius(n, x):                                 # road 2: product over d | n
    top = bot = 1
    for d in range(1, n + 1):
        if n % d == 0:
            mu = mobius(n // d)
            if mu == 1: top *= x ** d - 1
            if mu == -1: bot *= x ** d - 1
    assert top % bot == 0
    return top // bot
def solvable(q, n):                                   # road 3: brute-force the class equation
    sizes = [(q**n - 1) // (q**d - 1) for d in range(1, n) if n % d == 0]
    goal, reach = q**n - q, bytearray(q**n - q + 1)
    reach[0] = 1
    for s in sizes:
        for t in range(s, goal + 1):
            if reach[t - s]: reach[t] = 1
    return bool(reach[goal])
for q in (2, 3, 4, 5, 7, 8, 9):
    vals = [ev(phi[n], q) for n in range(2, 7)]
    assert vals == [phi_mobius(n, q) for n in range(2, 7)]
    divs = [n for n, v in zip(range(2, 7), vals) if (q - 1) % v == 0]
    found = [n for n in range(2, 7) if solvable(q, n)]
    assert all(v > q - 1 for v in vals) and divs == found == []
    print(f"q = {q}: Phi_2..Phi_6 at q = {vals}; q - 1 = {q - 1}; "
          f"Phi_n(q) divides q - 1 for n = {divs}; class equation solvable for n = {found}")
print(f"q = 2, n = 2: {2**2 - 1} = {2 - 1} + {(2**2 - 1) // (2 - 1)}m leaves "
      f"{2**2 - 2} for classes of {(2**2 - 1) // (2 - 1)}; solvable: {yn(solvable(2, 2))}")

print("Part 3: finite rings that are not division rings")
F3 = [(a, b, c, d) for a in range(3) for b in range(3) for c in range(3) for d in range(3)]
z = [x for x in F3 if any(x) and norm(x) % 3 == 0]
units = [x for x in F3 if any(tuple(t % 3 for t in mul(x, y)) == one for y in F3)]
print("H mod 3:", len(F3), "elements; nonzero elements of norm 0:", len(z), " units by search:", len(units),
      " (1 + i + j)(1 - i - j) mod 3 =", tuple(t % 3 for t in mul((1, 1, 1, 0), (1, 2, 2, 0))))
M = [(a, b, c, d) for a in range(2) for b in range(2) for c in range(2) for d in range(2)]
def mm(x, y): return ((x[0]*y[0] + x[1]*y[2]) % 2, (x[0]*y[1] + x[1]*y[3]) % 2,
                      (x[2]*y[0] + x[3]*y[2]) % 2, (x[2]*y[1] + x[3]*y[3]) % 2)
inv = [x for x in M if any(mm(x, y) == (1, 0, 0, 1) for y in M)]
odd = [x for x in M if (x[0] * x[3] - x[1] * x[2]) % 2 == 1]
clash = sum(1 for x in M for y in M if mm(x, y) != mm(y, x))
print("2 x 2 matrices mod 2: 16 elements, units by search:", len(inv),
      " det 1:", len(odd), " ordered pairs that do not commute:", clash)

assert mul(i, j) == k and mul(j, i) == sc(-1, k) and pr != rp
assert mul(conj(r), conj(p)) == conj(pr) != mul(conj(p), conj(r))
assert norm(pr) == norm(p) * norm(r) and mul(p, conj(p)) == (norm(p), 0, 0, 0)
assert D == norm(p) ** 2 and num == [30 * x for x in conj(p)]   # Cramer = conj/N
assert order == 6 and add(mul(w, w), sc(-2, w), (4, 0, 0, 0)) == (0, 0, 0, 0)
assert all(mul(v, v) == (-t * t, 0, 0, 0) for v, t in roots)
assert split == (0, 0, 0, 0) and len(units) == 81 - 1 - len(z) == 48
assert len(inv) == len(odd) == 6 and clash > 0
print("ALL CHECKS PASS")

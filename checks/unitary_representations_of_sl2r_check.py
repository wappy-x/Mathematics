# Unitary representations of SL(2, R) -- the check behind the card.  Standard
# library only.  Three roads reach the ladder rule r_n = lam + n(n + 2)/4:
# (1) 2 by 2 matrices fix the brackets; (2) the series is built on the circle
# and its raising and lowering operators are measured by Fourier sums; (3)
# finite-difference Laplacians on the upper half-plane read off lam directly.
import cmath, math

def mul(a, b): return [[sum(a[i][k] * b[k][j] for k in range(2)) for j in range(2)] for i in range(2)]
def lin(x, a, y, b): return [[x * a[i][j] + y * b[i][j] for j in range(2)] for i in range(2)]
def br(a, b): return lin(1, mul(a, b), -1, mul(b, a))
def same(a, b): return all(abs(a[i][j] - b[i][j]) < 1e-12 for i in range(2) for j in range(2))
def yn(claim): return "yes" if claim else "no"

H0, V, W = [[1, 0], [0, -1]], [[0, 1], [1, 0]], [[0, 1], [-1, 0]]   # W turns: SO(2)
HP = lin(-1j, W, 0, W)                      # H' = -iW reads the weight
EP, EM = lin(0.5, H0, 0.5j, V), lin(0.5, H0, -0.5j, V)              # E+ and E-
cas2 = lin(1, mul(HP, HP), 2, lin(1, mul(EP, EM), 1, mul(EM, EP)))  # H'^2 + 2E+E- + 2E-E+
print("brackets [H',E+] = 2E+, [H',E-] = -2E-, [E+,E-] = H':", yn(same(br(HP, EP), lin(2, EP, 0, EP))),
      yn(same(br(HP, EM), lin(-2, EM, 0, EM))), yn(same(br(EP, EM), HP)))
lam2 = -cas2[0][0].real / 4
print(f"2-dim rep: Casimir C = {cas2[0][0].real:.4f}, lam = -C/4 = {lam2:.4f}; "
      f"r_-1 = {lam2 + (-1) * 1 / 4:.4f}, r_1 = {lam2 + 1 * 3 / 4:.4f}")

N = 32                                       # Fourier sample points on the circle
def coeff(X, s, n, m):                       # coefficient of e_m in drho(X) e_n
    tot = 0
    for j in range(N):
        th = 2 * math.pi * j / N
        c, d = math.cos(th), math.sin(th)
        w0, w1 = -(X[0][0] * c + X[0][1] * d), -(X[1][0] * c + X[1][1] * d)
        val = -2 * s * (w0 * c + w1 * d) + 1j * n * (-w0 * d + w1 * c)
        tot += val * cmath.exp(1j * (n - m) * th)
    return tot / N

def lam_of(s): return (s * (1 - s)).real
def r_rule(lam, n): return lam + n * (n + 2) / 4
def r_model(s, n): return (-coeff(EP, s, n, n + 2) * coeff(EM, s, n + 2, n)).real

T = 9.53369526135                            # first Maass cusp form on SL(2, Z)
PHI = (1 + math.sqrt(5)) / 2
print(f"principal: t^2 = {T * T:.4f}, lam = 1/4 + t^2 = {0.25 + T * T:.4f}")
cases = [("principal, t = 9.5337", 0.5 + 1j * T), ("complementary, s = 39/64", 39 / 64),
         ("even, s = golden ratio", PHI), ("even, s = 2", 2.0)]
worst = 0.0
for name, s in cases:
    lam = lam_of(s)
    rs = [r_rule(lam, n) for n in range(-6, 7, 2)]
    for n in range(-6, 7, 2):
        worst = max(worst, abs(r_model(s, n) - r_rule(lam, n)))
    print(f"{name}: lam = {lam:.4f}; r_n at n=-6..6: " + ", ".join(f"{r:.4f}" for r in rs))
print(f"circle model against the rule, 28 rungs, every gap below 1e-9: {yn(worst < 1e-9)}")

s = 0.5 + 1j * T
cas = [n * n + 2 * (-r_model(s, n - 2)) + 2 * (-r_model(s, n)) for n in (-4, 0, 4)]
a0, b0 = coeff(EP, s, 0, 2), coeff(EM, s, 2, 0)
print("principal Casimir on weights -4, 0, 4: " + ", ".join(f"{c:.4f}" for c in cas)
      + f"; -4 lam = {-4 * lam_of(s):.4f}")
print(f"principal, L2 on the circle: |E+ e_0|^2 = {abs(a0) ** 2:.4f}, E+ = -(E-)*: {yn(abs(a0 + b0.conjugate()) < 1e-9)}")

def norms(lam):                              # |v_n|^2 with |v_0|^2 = 1, n even
    out, up, down = {0: 1.0}, 1.0, 1.0
    for n in range(0, 6, 2):
        up *= r_rule(lam, n); out[n + 2] = up
        down /= r_rule(lam, -n - 2); out[-n - 2] = down
    return [out[n] for n in range(-6, 7, 2)]
print("lam = -1, norms |v_n|^2 at n=-6..6: " + ", ".join(f"{x:+.2f}" for x in norms(-1.0)))
print(f"complementary on odd weights: r_-1 = {r_rule(lam_of(39 / 64), -1):.4f}")
print(f"D_4+ (lam = -2), norm ratios r_4, r_6, r_8: {r_rule(-2, 4):.0f}, {r_rule(-2, 6):.0f}, {r_rule(-2, 8):.0f}")

agree, count = True, {0: 0, 1: 0}            # lam = k/1000 exactly, two-sided ladders
for par in (0, 1):
    for k in range(-3000, 3001):
        brute = all(4 * k + 1000 * n * (n + 2) > 0 for n in range(-400 + par, 401, 2))
        rule = k > 0 if par == 0 else 4 * k > 1000
        agree &= brute == rule; count[par] += brute
print(f"lam = k/1000 in [-3, 3]: unitary even ladders {count[0]}, odd {count[1]}; scan = Bargmann rule: {yn(agree)}")

def mob(g, z): return (g[0][0] * z + g[0][1]) / (g[1][0] * z + g[1][1])
def lap(f, z, h, k=0):                       # -y^2 (f_xx + f_yy) + i k y f_x
    fxx = (f(z + h) - 2 * f(z) + f(z - h)) / h ** 2
    fyy = (f(z + 1j * h) - 2 * f(z) + f(z - 1j * h)) / h ** 2
    return -z.imag ** 2 * (fxx + fyy) + 1j * k * z.imag * (f(z + h) - f(z - h)) / (2 * h)
def e4(z):
    q = cmath.exp(2j * math.pi * z)
    tot, qn = 1, 1
    for n in range(1, 30):
        qn *= q
        tot += 240 * sum(d ** 3 for d in range(1, n + 1) if n % d == 0) * qn
    return tot
Z0, G = 0.3 + 1.1j, [[2, 1], [1, 1]]
ell = 2 * math.acosh(1.5)
print(f"house g: trace 3, translation length 2 arccosh(3/2) = {ell:.4f}, fixed points {(1 - math.sqrt(5)) / 2:.4f}, {PHI:.4f}")
ys = lambda z: cmath.exp(s * cmath.log(z.imag))
gys = lambda z: cmath.exp(s * cmath.log(mob(G, z).imag))
F4 = lambda z: z.imag ** 2 * e4(z)
for h, hs in ((1e-3, "0.001"), (5e-4, "0.0005")):
    l1, l2 = lap(ys, Z0, h) / ys(Z0), lap(gys, Z0, h) / gys(Z0)
    l3, l4 = lap(F4, Z0, h, 4) / F4(Z0), lap(F4, Z0, h) / F4(Z0)
    print(f"h = {hs}: Lap y^s / y^s = {l1.real:.4f}, Lap of y^s moved by g = {l2.real:.4f}, "
          f"weight-4 Lap of y^2 E4 = {l3.real:.4f}, plain Lap = {l4.real:.2f}{l4.imag:+.2f}i")
lhs, rhs = e4(-1 / Z0), Z0 * Z0 * Z0 * Z0 * e4(Z0)
print(f"E4(-1/z) = {lhs.real:.6f}{lhs.imag:+.6f}i, z^4 E4(z) = {rhs.real:.6f}{rhs.imag:+.6f}i at z = 0.3+1.1i")

assert same(br(HP, EP), lin(2, EP, 0, EP)) and same(br(EP, EM), HP)    # the sl(2) triple
assert abs(cas2[0][0] - 3) < 1e-12 and abs(cas2[0][1]) < 1e-12           # C = n(n+2), n = 1
assert worst < 1e-9                                                       # circle model = rule
assert all(abs(c + 4 * lam_of(s)) < 1e-8 for c in cas)                    # one Casimir per ladder
assert abs(abs(a0) ** 2 - r_rule(lam_of(s), 0)) < 1e-8                    # L2 norm = r_0
assert agree and count[0] == 3000 and count[1] == 2750                    # Bargmann by scan
assert abs(l1 - lam_of(s)) < 1e-2 and abs(l2 - lam_of(s)) < 1e-2          # Laplacian = Casimir
assert abs(l3 + 2) < 1e-4 and abs(l4 + 2) > 1                            # weight 4: lam = -2
assert abs(lhs - rhs) < 1e-9                                              # E4 is modular
assert [x > 0 for x in norms(-1.0)].count(True) == 1                     # lam = -1: indefinite
print("ALL CHECKS PASS")

# Howe-Moore for SL(2, R) -- the check behind the card.  Standard library only.
# Matrices are tuples (a, b, c, d) for [[a, b], [c, d]].  Every number on the
# card is printed here.  Roads: closed forms against grid sums, Monte Carlo
# against exact measures, and the Mautner limits against matrix products.
import math

def mul(p, q):
    return (p[0]*q[0] + p[1]*q[2], p[0]*q[1] + p[1]*q[3], p[2]*q[0] + p[3]*q[2], p[2]*q[1] + p[3]*q[3])
def a(t): return (math.exp(t), 0.0, 0.0, math.exp(-t))
def n(s): return (1.0, s, 0.0, 1.0)
def nlow(s): return (1.0, 0.0, s, 1.0)
def k(th): return (math.cos(th), -math.sin(th), math.sin(th), math.cos(th))
def dist(p, q): return math.sqrt(sum((x - y)**2 for x, y in zip(p, q)))
def f6(x): return f"{x:.6f}"

print("1. Mautner: a_t n_1 a_-t = n_(e^(2t)), shrinking to the identity as t -> -infinity")
for t in [1.0, 0.0, -1.0, -3.0, -6.0]:
    m = mul(mul(a(t), n(1.0)), a(-t))
    assert abs(m[1] - math.exp(2*t)) < 1e-9 * math.exp(2*t) and m[2] == 0.0
    print(f"conj,t={t:+.0f},top_right={m[1]:.6f},distance_to_identity={dist(m, (1, 0, 0, 1)):.6f}")
print("2. Mautner, unipotent to diagonal: n_x nlow_eps n_y = [[e^t, 0], [eps, e^-t]] -> a_t")
for eps in [0.1, 0.01, 0.001]:
    t = 1.0
    x, y = (math.exp(t) - 1) / eps, (math.exp(-t) - 1) / eps
    m = mul(mul(n(x), nlow(eps)), n(y))
    assert dist(m, (math.exp(t), 0.0, eps, math.exp(-t))) < 1e-9
    print(f"squeeze,eps={eps},x={x:.6f},y={y:.6f},distance_to_a_1={dist(m, a(t)):.6f}")

print("3. Gaussian f = exp(-pi |v|^2) in L2(R^2): c(g) = <f(g^-1 v), f> / |f|^2")
def coef_formula(g): return 2.0 / math.sqrt(2.0 + sum(x*x for x in g))
def coef_grid(g, L=4.0, m=400):
    gi, h, tot = (g[3], -g[1], -g[2], g[0]), 2*L/m, 0.0
    for i in range(m):
        u = -L + (i + 0.5)*h
        for j in range(m):
            v = -L + (j + 0.5)*h
            p, q = gi[0]*u + gi[1]*v, gi[2]*u + gi[3]*v
            tot += math.exp(-math.pi*(p*p + q*q + u*u + v*v))
    return tot*h*h / 0.5
g = (2.0, 1.0, 1.0, 1.0)
for name, m in [("identity", (1.0, 0.0, 0.0, 1.0)), ("g", g), ("a_1", a(1.0)), ("a_3", a(3.0)),
                ("n_5", n(5.0)), ("k_0.7", k(0.7))]:
    cf, cg = coef_formula(m), coef_grid(m)
    assert abs(cf - cg) < 1e-9
    print(f"coef,{name},formula={cf:.6f},grid={cg:.6f}")
assert abs(coef_formula(a(1.0)) - 1/math.cosh(1.0)) < 1e-12
p = g
for j in range(1, 5):
    tr = p[0] + p[3]
    assert abs(coef_formula(p) - 2/tr) < 1e-12
    print(f"power,g^{j},trace={tr:.0f},coef={coef_formula(p):.6f},2/trace={2/tr:.6f}")
    p = mul(p, g)
tg = math.acosh(1.5)
print(f"house,g_conjugate_to_a_t_with_t={tg:.6f},stretch_2t={2*tg:.6f},1/cosh_t={1/math.cosh(tg):.6f}")

print("4. Modular surface: area of |x| <= 1/2, |z| >= 1 under dx dy / y^2")
S = 200; h = 1.0 / S
simpson = sum((1 if i in (0, S) else 4 if i % 2 else 2) / math.sqrt(1 - (-0.5 + i*h)**2) for i in range(S + 1)) * h / 3
area = 2 * math.asin(0.5)                       # closed form: the integral of dx / sqrt(1 - x^2)
def angle(u, w): return math.atan2(abs(u[0]*w[1] - u[1]*w[0]), u[0]*w[0] + u[1]*w[1])
x0 = 0.5; y0 = math.sqrt(1 - x0*x0); up = (0.0, 1.0)   # corner where x = 1/2 meets |z| = 1; sides head up
corners = [angle(up, (-y0, x0)), angle(up, (y0, x0)), angle(up, up)]  # arc tangents at +-x0 + i y0; the cusp
gb = math.pi - sum(corners)                     # Gauss-Bonnet with curvature -1
assert abs(simpson - area) < 1e-9
assert abs(gb - simpson) < 1e-9
print(f"area,closed_form={area:.6f},simpson={simpson:.6f},gauss_bonnet={gb:.6f}")
print(f"corner_angles,at_e^(i pi/3)={corners[0]:.6f},at_e^(2i pi/3)={corners[1]:.6f},at_cusp={corners[2]:.6f}")
state = 20261130
def rnd():
    global state
    state = (state + 0x9E3779B97F4A7C15) & 0xFFFFFFFFFFFFFFFF
    z = state
    z = ((z ^ (z >> 30)) * 0xBF58476D1CE4E5B9) & 0xFFFFFFFFFFFFFFFF
    z = ((z ^ (z >> 27)) * 0x94D049BB133111EB) & 0xFFFFFFFFFFFFFFFF
    return ((z ^ (z >> 31)) >> 11) / 9007199254740992.0
def frame(x, y, th): return mul((math.sqrt(y), x/math.sqrt(y), 0.0, 1/math.sqrt(y)), k(th))
def height(g, invert):
    for _ in range(500):
        p, q, r, s = g
        den = r*r + s*s
        x, y = (p*r + q*s) / den, 1.0 / den
        m = math.floor(x + 0.5)
        if m != 0: g = (p - m*r, q - m*s, r, s)
        elif invert and x*x + y*y < 1.0: g = (-r, -s, p, q)
        else: return y
    raise RuntimeError("no reduction")
N, umax, tries = 20000, 2/math.sqrt(3), 0
starts = []
while len(starts) < N:
    x, u, th = rnd() - 0.5, rnd()*umax, rnd()*math.pi
    tries += 1
    if u == 0.0 or x*x + 1/(u*u) < 1.0: continue
    starts.append((frame(x, 1/u, th), 1/u))
inC = sum(y0 > 2.0 for _, y0 in starts)
muC = 0.5 / area
se = math.sqrt(muC*(1 - muC)/N)
print(f"cusp,mu_C_exact={muC:.6f},mu_C_monte_carlo={inC/N:.6f},area_monte_carlo={N/tries*umax:.6f}")
assert abs(inC/N - muC) < 4*se
assert abs(N/tries*umax - area) < 0.01
ncusp = inC
print(f"5. Mixing: of {ncusp} starts in C = {{y > 2}}, the share in C after the flow; mu(C) = {muC:.6f}")
def share(flow, invert=True, level=2.0):
    inside = [s0 for s0, y0 in starts if y0 > level]
    return sum(height(mul(s0, flow), invert) > level for s0 in inside) / len(inside)
se_c = math.sqrt(muC*(1 - muC)/ncusp)
for t in [0.0, 0.5, 1.0, 1.5, 2.0, 3.0, 4.0, 5.0, 6.0]:
    sh = share(a(t))
    print(f"geodesic,t={t:.1f},distance={2*t:.1f},share={sh:.6f}")
assert abs(sh - muC) < 4*se_c
for s in [1.0, 3.0, 10.0, 30.0, 100.0]:
    sh = share(n(s))
    print(f"horocycle,s={s:.0f},share={sh:.6f}")
assert abs(sh - muC) < 4*se_c
print("6. What breaks")
shk = [share(k(th)) for th in [0.5, 1.5, 3.0]]
assert min(shk) == 1.0
print(f"rotation_SO2,theta=0.5/1.5/3.0,share={shk[0]:.6f}/{shk[1]:.6f}/{shk[2]:.6f}")
for t in [3.0, 6.0]:
    print(f"no_lattice_strip,t={t:.1f},share={share(a(t), invert=False):.6f}")
print(f"wrong_direction,t=+6,top_right_of_a_t_n_1_a_-t={mul(mul(a(6.0), n(1.0)), a(-6.0))[1]:.6f}")
print(f"try,C=y>1.5,mu={(2/3)/area:.6f},share_t6={share(a(6.0), level=1.5):.6f}")
h2 = (3.0, 2.0, 1.0, 1.0)
print(f"try,[[3,2],[1,1]],coef={coef_formula(h2):.6f},grid={coef_grid(h2):.6f},2/trace={2/4:.6f}")
print(f"try,n_20,coef={coef_formula(n(20.0)):.6f}")
print("ALL CHECKS PASS")

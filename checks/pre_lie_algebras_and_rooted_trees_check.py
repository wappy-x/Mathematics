# Pre-Lie algebras and rooted trees -- the check behind the card.  Standard library only.
# Vector fields on the line are coefficient lists: [0, 0, 1] is x^2 d/dx.  A rooted tree is a
# canonical string: "[]" is one vertex, and a vertex with children is "[" + sorted children + "]".
from math import sqrt, sin, cos, pi
def deriv(p): return [i * c for i, c in enumerate(p)][1:] or [0]
def mul(p, q): return [sum(p[i] * q[k - i] for i in range(len(p)) if 0 <= k - i < len(q)) for k in range(len(p) + len(q) - 1)]
def add(p, q, s=1):
    n = max(len(p), len(q)); p, q = p + [0] * (n - len(p)), q + [0] * (n - len(q))
    r = [a + s * b for a, b in zip(p, q)]
    while len(r) > 1 and r[-1] == 0: r.pop()
    return r
def fmt(terms):                                     # signed sum of (coefficient, label) pairs
    out = ""
    for c, lab in terms:
        mag = str(abs(c)) if abs(c) != 1 or not lab else ""
        out += ("-" if c < 0 else "") + mag + lab if not out else (" - " if c < 0 else " + ") + mag + lab
    return out or "0"
def mono2(a, b): return "x" * (a > 0) + f"^{a}" * (a > 1) + "y" * (b > 0) + f"^{b}" * (b > 1)
def show(p): return fmt([(c, mono2(i, 0)) for i, c in enumerate(p) if c])
def pre(f, g): return mul(f, deriv(g))              # (f d/dx) acting on (g d/dx) = f g' d/dx
def com(f, g, prod=pre): return add(prod(f, g), prod(g, f), -1)
def ass(x, y, z, prod=pre): return add(prod(prod(x, y), z), prod(x, prod(y, z)), -1)
def jac(x, y, z, prod=pre):
    c = lambda a, b: com(a, b, prod)
    return add(add(c(c(x, y), z), c(c(y, z), x)), c(c(z, x), y))
f, g = [0, 0, 1], [0, 0, 0, 1]                      # x^2 d/dx and x^3 d/dx
fg, gf, br = pre(f, g), pre(g, f), com(f, g)
print(f"line: f > g = {show(fg)}, g > f = {show(gf)}, f > g - g > f = {show(br)}")
# road 2 for the bracket: swap the exact flows of the two fields, starting at x = 1
fa = lambda x, t: x / (1 - t * x)                   # flow of x^2 d/dx
fb = lambda x, t: x / sqrt(1 - 2 * t * x * x)       # flow of x^3 d/dx
gaps = [(fb(fa(1.0, t), t) - fa(fb(1.0, t), t)) / t ** 2 for t in (0.002, 0.001)]
print(f"flows: swap gap / eps^2 at x = 1, eps = 0.002 and 0.001: {gaps[0]:.4f}, {gaps[1]:.4f}; limit {2 * gaps[1] - gaps[0]:.4f}")
# road 3: a second chart u = x^2 on x > 0; the product changes, the bracket does not
def in_u(p, q, x, h=1e-5):                          # product in the u chart, read back in d/dx at x
    comp = lambda r, u: 2 * sqrt(u) * sum(c * sqrt(u) ** i for i, c in enumerate(r))
    u = x * x; dq = (comp(q, u + h) - comp(q, u - h)) / (2 * h)
    return comp(p, u) * dq / (2 * x)
val = lambda p, x: sum(c * x ** i for i, c in enumerate(p))
ufg, ugf = in_u(f, g, 1.0), in_u(g, f, 1.0)
print(f"chart u = x^2 at x = 1: f > g = {ufg:.4f}, g > f = {ugf:.4f}, difference {ufg - ugf:.4f}; chart x: {val(fg, 1)}, {val(gf, 1)}, {val(br, 1)}")
# the left pre-Lie identity and Jacobi, on the line and on three fields of the plane
h = [1, 0, 0, 0, 1]
print(f"line: (f,g,h) = {show(ass(f, g, h))}, (g,f,h) = {show(ass(g, f, h))}, Jacobi sum {show(jac(f, g, h))}")
def d2(P, k): return {(a - (k == 0), b - (k == 1)): c * (a if k == 0 else b) for (a, b), c in P.items() if (a if k == 0 else b)}
def lin(A, B, s=1): return {k: v for k in sorted(set(A) | set(B)) if (v := A.get(k, 0) + s * B.get(k, 0))}
def pmul(P, Q):
    R = {}
    for (a, b), c in P.items():
        for (e, k), d in Q.items(): R[(a + e, b + k)] = R.get((a + e, b + k), 0) + c * d
    return {m: c for m, c in R.items() if c}
def vpre(X, Y): return [lin(pmul(X[0], d2(Y[i], 0)), pmul(X[1], d2(Y[i], 1))) for i in range(2)]
def vadd(X, Y, s=1): return [lin(X[i], Y[i], s) for i in range(2)]
vass, vcom = lambda X, Y, Z: vadd(vpre(vpre(X, Y), Z), vpre(X, vpre(Y, Z)), -1), lambda X, Y: vadd(vpre(X, Y), vpre(Y, X), -1)
def pshow(P): return fmt([(c, mono2(*m)) for m, c in sorted(P.items())])
X, Y, Z = [{(0, 1): 1}, {(2, 0): 1}], [{(1, 1): 1}, {(0, 0): 1}], [{(3, 0): 1}, {(1, 2): 1}]
vJ = vadd(vadd(vcom(vcom(X, Y), Z), vcom(vcom(Y, Z), X)), vcom(vcom(Z, X), Y))
vA = vass(X, Y, Z); vD = vadd(vA, vass(Y, X, Z), -1)
print(f"plane: (X,Y,Z) = ({pshow(vA[0])}, {pshow(vA[1])}); (X,Y,Z) - (Y,X,Z) = ({pshow(vD[0])}, {pshow(vD[1])}); Jacobi sum ({pshow(vJ[0])}, {pshow(vJ[1])})")
# what breaks: the product f g'' is not pre-Lie, and its commutator fails Jacobi
two = lambda p, q: mul(p, deriv(deriv(q)))
one, sig = [1], lambda a, b, c: add(ass(a, b, c, two), ass(b, a, c, two), -1)
signed = add(add(sig(one, f, g), sig(f, g, one)), sig(g, one, f))
print(f"product f g'': Jacobi sum for 1, x^2, x^3 = {show(jac(one, f, g, two))}; signed associators = {show(signed)}")
# what breaks: a curved connection, the globe's Levi-Civita connection, on fields that depend on the polar angle p alone
Gam = lambda p: [[[0.0, 0.0], [0.0, -sin(p) * cos(p)]], [[0.0, cos(p) / sin(p)], [cos(p) / sin(p), 0.0]]]   # Gam[k][i][j]; 0 = p, 1 = longitude
nab = lambda A, B, p, e=1e-4: [A(p)[0] * (B(p + e)[k] - B(p - e)[k]) / (2 * e) + sum(Gam(p)[k][i][j] * A(p)[i] * B(p)[j] for i in (0, 1) for j in (0, 1)) for k in (0, 1)]
sass = lambda A, B, C, p: [u - v for u, v in zip(nab(lambda q: nab(A, B, q), C, p), nab(A, lambda q: nab(B, C, q), p))]
Dp, Dt, lon = lambda p: (1.0, 0.0), lambda p: (0.0, 1.0), (90 - 51.5074) * pi / 180   # d/dphi, d/dtheta; London
sd = [u - v for u, v in zip(sass(Dp, Dt, Dt, lon), sass(Dt, Dp, Dt, lon))]
print(f"globe at London, phi = {lon:.6f}: X = d/dphi, Y = Z = d/dtheta, (X,Y,Z) - (Y,X,Z) = ({sd[0]:.6f}, {sd[1]:.6f}); -Rm(X,Y)Z = (-sin^2 phi, 0) = ({-sin(lon) ** 2:.6f}, 0.000000)")
# rooted trees and grafting
def kids(t):
    out, depth, start = [], 0, 1
    for i, ch in enumerate(t[1:-1], 1):
        depth += 1 if ch == "[" else -1
        if depth == 0: out.append(t[start:i + 1]); start = i + 1
    return out
def node(cs): return "[" + "".join(sorted(cs)) + "]"
def graft(s, t):                                     # graft s onto each vertex of t, in turn
    cs = kids(t); res = [node(cs + [s])]
    for i, c in enumerate(cs): res += [node(cs[:i] + [r] + cs[i + 1:]) for r in graft(s, c)]
    return res
def gr(A, B, rule=graft):                            # bilinear: A > B on combinations of trees
    R = {}
    for s, a in A.items():
        for t, b in B.items():
            for r in rule(s, t): R[r] = R.get(r, 0) + a * b
    return {k: v for k, v in R.items() if v}
def tass(x, y, z, rule=graft): return lin(gr(gr(x, y, rule), z, rule), gr(x, gr(y, z, rule), rule), -1)
nm, tshow = lambda t: t.replace("[]", "o"), lambda A: fmt([(v, nm(k)) for k, v in sorted(A.items())])
dot, ch2 = {"[]": 1}, {"[[]]": 1}
print(f"trees: o > o = {tshow(gr(dot, dot))}; o > [o] = {tshow(gr(dot, ch2))}; [o] > o = {tshow(gr(ch2, dot))}")
print(f"trees: associator (o,o,o) = {tshow(tass(dot, dot, dot))}; [o, [o]] = {tshow(lin(gr(dot, ch2), gr(ch2, dot), -1))}")
trees = {1: ["[]"]}
for n in range(2, 7): trees[n] = sorted({r for t in trees[n - 1] for r in graft("[]", t)})
small = [{t: 1} for n in (1, 2, 3) for t in trees[n]]
bad = sum(1 for x in small for y in small for z in small if tass(x, y, z) != tass(y, x, z))
rgraft = lambda s, t: graft(t, s)                    # the other convention: graft the right tree onto the left
rbad = sum(1 for x in small for y in small for z in small if tass(x, y, z, rgraft) != tass(y, x, z, rgraft))
print(f"left pre-Lie identity on {len(small) ** 3} triples of trees up to 3 vertices: {bad} failures; grafting the other way: {rbad} failures")
# elementary differentials of y' = f(y), f = x^2: each tree becomes a field on the line
def F(t, fx):
    r, dk = [1], fx
    for c in kids(t): r, dk = mul(r, F(c, fx)), deriv(dk)
    return mul(r, dk)
print("F(tree), f = x^2: " + "; ".join(f"{nm(t)} -> {show(F(t, f))}" for n in (1, 2, 3) for t in trees[n]))
Fsum = lambda rs, fx: add(F(rs[0], fx), Fsum(rs[1:], fx)) if rs else [0]
mor = sum(1 for fx in (f, [1, 1, 0, 1]) for a in range(1, 4) for b in range(1, 4) for s in trees[a] for t in trees[b]
          if add(pre(F(s, fx), F(t, fx)), [0]) != Fsum(graft(s, t), fx))
print(f"F(o) > F([o]) = {show(pre(F('[]', f), F('[[]]', f)))}, F([o]) > F(o) = {show(pre(F('[[]]', f), F('[]', f)))}; F(s > t) = F(s) > F(t) for f = x^2 and f = 1 + x + x^3, all trees up to 3 vertices: {mor} failures")
# counting: by enumeration, by Cayley's recurrence, and by the rank of all products of o (mod a prime)
a = [0, 1]
for n in range(1, 6): a.append(sum(sum(d * a[d] for d in range(1, k + 1) if k % d == 0) * a[n - k + 1] for k in range(1, n + 1)) // n)
P = 1_000_000_007
def rank(rows, cols):
    M = [[r.get(c, 0) % P for c in cols] for r in rows]; rk = 0
    for j in range(len(cols)):
        piv = next((i for i in range(rk, len(M)) if M[i][j]), None)
        if piv is None: continue
        M[rk], M[piv] = M[piv], M[rk]; inv = pow(M[rk][j], P - 2, P)
        for i in range(len(M)):
            if i != rk and M[i][j]:
                m = M[i][j] * inv % P; M[i] = [(u - m * v) % P for u, v in zip(M[i], M[rk])]
        rk += 1
    return rk
mono, ranks = {1: [dot]}, [1]
for n in range(2, 7): mono[n] = [gr(x, y) for k in range(1, n) for x in mono[k] for y in mono[n - k]]; ranks.append(rank(mono[n], trees[n]))
cnt = [len(trees[n]) for n in range(1, 7)]
print(f"trees with 1..6 vertices: enumerated {cnt}; Cayley recurrence {a[1:]}; rank of products of o {ranks}")
print(f"products of o, one bracketing each: {[len(mono[n]) for n in range(1, 7)]}; Runge-Kutta conditions to order 1..6: {[sum(cnt[:k]) for k in range(1, 7)]}")
assert fg == [0, 0, 0, 0, 3] and gf == [0, 0, 0, 0, 2] and abs(gaps[1] - val(br, 1)) < 0.05    # flows agree
assert abs((2 * gaps[1] - gaps[0]) - val(br, 1)) < 1e-3 and abs((ufg - ugf) - val(br, 1)) < 1e-6
assert abs(ufg - 4) < 1e-6 and ass(f, g, h) == ass(g, f, h) and jac(f, g, h) == [0]
assert all(not c for c in vJ + vD) and vA[0] == {(2, 2): -6} and signed == jac(one, f, g, two) != [0]
assert abs(sd[0] + sin(lon) ** 2) < 1e-6 and abs(sd[1]) < 1e-9                 # curved: the swap is -Rm, not 0
assert bad == 0 and rbad > 0 and mor == 0 and cnt == a[1:] == ranks == [1, 1, 2, 4, 9, 20]
print("ALL CHECKS PASS")

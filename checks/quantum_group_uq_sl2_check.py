# The quantum group U_q(sl_2) -- the check behind the card.  Standard library only.
# Jantzen's convention: K E K^-1 = q^2 E, K F K^-1 = q^-2 F, EF - FE = (K - K^-1)/(q - q^-1).
# Roads: the relations on explicit matrices at q = 2; the diamond lemma on words with q kept
# symbolic; the rank of the PBW words acting on modules; the Casimir against its formula.
from fractions import Fraction as Q
from math import sin, pi
P, q = 2147483647, Q(2)

def qint(n): return sum((q ** (n - 1 - 2 * j) for j in range(n)), Q(0))   # the q-integer [n]
def mm(A, B): return [[sum((A[i][k] * B[k][j] for k in range(len(B))), Q(0)) for j in range(len(B[0]))] for i in range(len(A))]
def lin(a, A, b, B): return [[a * x + b * y for x, y in zip(r, s)] for r, s in zip(A, B)]
def eye(d): return [[Q(int(i == j)) for j in range(d)] for i in range(d)]
def kron(A, B): m = len(B); return [[A[i // m][j // m] * B[i % m][j % m] for j in range(len(A) * m)] for i in range(len(A) * m)]
def dinv(K): return [[1 / K[i][i] if i == j else Q(0) for j in range(len(K))] for i in range(len(K))]
def diag(A): return "diag(" + ", ".join(str(A[i][i]) for i in range(len(A))) + ")"
def mpow(A, k): return eye(len(A)) if k == 0 else mm(A, mpow(A, k - 1))
def module(n, s, quantum=True):   # V(n, s): K v_i = s q^(n-2i) v_i, E v_i = s[n-i+1] v_(i-1), F v_i = [i+1] v_(i+1)
    E, F, K = ([[Q(0)] * (n + 1) for _ in range(n + 1)] for _ in range(3))
    for i in range(n + 1):
        K[i][i] = s * q ** (n - 2 * i)
        if i > 0: E[i - 1][i] = s * (qint(n - i + 1) if quantum else n - i + 1)
        if i < n: F[i + 1][i] = qint(i + 1) if quantum else Q(i + 1)
    return E, F, K
def bracket(E, F): return lin(1, mm(E, F), -1, mm(F, E))
def cartan(K): return lin(1 / (q - 1 / q), K, -1 / (q - 1 / q), dinv(K))
def holds(E, F, K): return mm(mm(K, E), dinv(K)) == lin(q * q, E, 0, E) and mm(mm(K, F), dinv(K)) == lin(1 / q ** 2, F, 0, F) and bracket(E, F) == cartan(K)
def delta(V, W, classical=False):   # the coproduct, acting on V tensor W
    (E1, F1, K1), (E2, F2, K2), I1, I2 = V, W, eye(len(V[2])), eye(len(W[2]))
    if classical: return lin(1, kron(E1, I2), 1, kron(I1, E2)), lin(1, kron(F1, I2), 1, kron(I1, F2)), kron(K1, K2)
    return lin(1, kron(E1, K2), 1, kron(I1, E2)), lin(1, kron(F1, I2), 1, kron(dinv(K1), F2)), kron(K1, K2)
def casimir(E, F, K): return lin(1, mm(E, F), 1 / (q - 1 / q) ** 2, lin(1 / q, K, q, dinv(K)))
def cas_val(n, s): return s * (q ** (n + 1) + q ** (-n - 1)) / (q - 1 / q) ** 2
def rank(rows):   # rank modulo the prime P; equal to the row count, it proves independence over Q
    M, rk = [[Q(x).numerator * pow(Q(x).denominator, P - 2, P) % P for x in r] for r in rows], 0
    for c in range(len(M[0])):
        piv = next((i for i in range(rk, len(M)) if M[i][c]), None)
        if piv is None: continue
        M[rk], M[piv] = M[piv], M[rk]
        for i in range(len(M)):
            if i != rk and M[i][c]:
                f = M[i][c] * pow(M[rk][c], P - 2, P) % P
                M[i] = [(a - f * b) % P for a, b in zip(M[i], M[rk])]
        rk += 1
    return rk
def commutant_dim(gens):   # unknown X; one row per entry of XA - AX
    d = len(gens[0])
    return d * d - rank([[(A[l][j] if k == i else 0) - (A[i][k] if l == j else 0) for k in range(d) for l in range(d)]
                         for A in gens for i in range(d) for j in range(d)])

print("q = 2: [1], [2], [3], [4] =", ", ".join(str(qint(n)) for n in range(1, 5)), "; 1 + q + ... + q^(n-1) =", ", ".join(str(2 ** n - 1) for n in range(1, 5)))
assert qint(2) == 2 + Q(1, 2) and qint(3) == 4 + 1 + Q(1, 4) and all(qint(n) == q ** (1 - n) * sum(q ** (2 * j) for j in range(n)) for n in range(1, 5))
for n in (1, 2):
    E, F, K = module(n, 1)
    print(f"V({n}): K = {diag(K)}, EF = {diag(mm(E, F))}, FE = {diag(mm(F, E))}")
    print(f"V({n}): EF - FE = {diag(bracket(E, F))}, (K - K^-1)/(q - q^-1) = {diag(cartan(K))}")
mods = [(n, s, module(n, s)) for s in (1, -1) for n in range(5)]
assert all(holds(*V) for _, _, V in mods)
print("relations hold on V(n, +-), n = 0..4:", len(mods), "of 10 modules")
assert (dims := [commutant_dim(V) for _, _, V in mods]) == [1] * 10
print("only scalars commute with E, F, K: commutant dimensions", ", ".join(map(str, dims)))
Cs = [casimir(*V) for _, _, V in mods]
assert all(C == lin(cas_val(n, s), eye(n + 1), 0, C) for C, (n, s, _) in zip(Cs, mods))
cas = [C[0][0] for C in Cs]
assert len(set(cas)) == 10
print("Casimir on V(n, +), n = 0..4:", ", ".join(map(str, cas[:5])), "(formula agrees)")
print("Casimir on V(n, -), n = 0..4:", ", ".join(map(str, cas[5:])), "(all 10 distinct)")
pairs = [(module(1, 1), module(1, 1)), (module(1, 1), module(2, -1)), (module(2, 1), module(1, 1))]
assert all(holds(*delta(V, W)) for V, W in pairs)
print("Delta respects the relations on V(1)xV(1), V(1)xV(2,-), V(2)xV(1): yes")
C = casimir(*delta(module(1, 1), module(1, 1)))
A2, A0 = lin(1, C, -cas_val(2, 1), eye(4)), lin(1, C, -cas_val(0, 1), eye(4))
assert mm(A2, A0) == lin(0, C, 0, C) and rank(A0) == 3 and rank(A2) == 1
print(f"V(1)xV(1): Casimir {cas_val(2, 1)} on 3 dimensions, {cas_val(0, 1)} on 1: V(2) + V(0)")

ALPH = "FKLE"   # F < K < K^-1 (written L) < E; words ordered by length, then letter by letter
def key(w): return (len(w), [ALPH.index(a) for a in w])
def one(qe=0, te=0, n=1): return {(qe, te): n}   # a coefficient is a sum of n q^qe t^te, with t = 1/(q - q^-1)
RULES = [("KL", {"": one()}), ("LK", {"": one()}), ("KF", {"FK": one(-2)}), ("LF", {"FL": one(2)}),
         ("EK", {"KE": one(-2)}), ("EL", {"LE": one(2)}), ("EF", {"FE": one(), "K": one(0, 1), "L": one(0, 1, -1)})]
R = dict(RULES)
def rewrite(p, w, i):   # replace the leading word at position i of the word w in p
    out = {u: dict(c) for u, c in p.items() if u != w}
    for v, a in R[w[i:i + 2]].items():
        u = w[:i] + v + w[i + 2:]
        c = out.setdefault(u, {})
        for (x, y), n in a.items():
            for (s, t), m in p[w].items(): c[(x + s, y + t)] = c.get((x + s, y + t), 0) + n * m
    return {u: z for u, c in out.items() if (z := {k: n for k, n in c.items() if n})}
def nf(p):   # rewrite the largest reducible word at its leftmost clash, until none is left
    while True:
        for w in sorted(p, key=key, reverse=True):
            hits = [i for i in range(len(w) - 1) if w[i:i + 2] in R]
            if hits: p = rewrite(p, w, hits[0]); break
        else: return p
def show(p):
    out = ""
    for w in sorted(p, key=key, reverse=True):
        for (a, b), n in sorted(p[w].items(), reverse=True):
            f = " ".join(x for x in ("" if abs(n) == 1 else str(abs(n)), f"q^{a}" if a else "", "t" * b, w) if x) or "1"
            out += (" - " if n < 0 else " + ") + f
    return (out[3:] if out[1] == "+" else "-" + out[3:]) if out else "0"
amb = [l1 + l2[1] for l1, _ in RULES for l2, _ in RULES if l1[1] == l2[0]]
print(f"diamond lemma: {len(RULES)} rules, {len(amb)} ambiguities, coefficients in Z[q, q^-1, t]")
for w in amb:
    a, b = nf(rewrite({w: one()}, w, 0)), nf(rewrite({w: one()}, w, 1))
    assert a == b
    print(f"  {w}: both routes end at {show(a)}")
def words(L): return [""] if L == 0 else [w + a for w in words(L - 1) for a in ALPH]
def pbw_shape(w): s = w.lstrip("F").rstrip("E"); return s in ("K" * len(s), "L" * len(s))
irr = [[w for w in words(L) if not any(w[i:i + 2] in R for i in range(L - 1))] for L in range(4)]
assert all(pbw_shape(w) == (w in irr[L]) for L in range(4) for w in words(L))
assert [len(x) for x in irr] == [(L + 1) ** 2 for L in range(4)]
print("irreducible words of length 0..3:", ", ".join(str(len(x)) for x in irr), "-- all F^a K^b E^c")
mons = [(a, b, c) for a in range(3) for b in (-1, 0, 1) for c in range(3)]
def act(a, b, c, V): E, F, K = V; return mm(mpow(F, a), mm(mpow(K if b > 0 else dinv(K), abs(b)), mpow(E, c)))
rows = [[x for n in range(5) for r in act(a, b, c, module(n, 1)) for x in r] for a, b, c in mons]
assert rank(rows) == len(mons)
print(f"PBW words F^a K^b E^c, a, c in 0..2, b in -1..1: {len(mons)} operators on V(0)+...+V(4), rank {rank(rows)}")
def fq(n, x): return sum(x ** (n - 1 - 2 * j) for j in range(n))
assert fq(3, 2.0) == float(qint(3)) and all(abs(fq(n, 1.001) - n) < 1e-4 for n in range(1, 5))
for n in (2, 3): print(f"chart [{n}] at q = 1, 1.25, 1.5, 1.75, 2:", ", ".join(f"{fq(n, 1 + i / 4):.4f}" for i in range(5)))
x = 1.001
shift = [(x ** (n + 1) + x ** (-n - 1) - 2) / (x - 1 / x) ** 2 for n in range(4)]
assert all(abs(shift[n] - (n + 1) ** 2 / 4) < 1e-4 for n in range(4))
print("q = 1.001: Casimir - 2/(q - q^-1)^2 on V(0..3):", ", ".join(f"{v:.4f}" for v in shift), "vs (n+1)^2/4")

E, F, K = module(2, 1, quantum=False)
assert bracket(E, F) != cartan(K)
print(f"mistake: integer entries on V(2): EF - FE = {diag(bracket(E, F))}, needs {diag(cartan(K))}")
E, F, K = delta(module(1, 1), module(1, 1), classical=True)
assert bracket(E, F) != cartan(K)
print(f"mistake: Delta(E) = E x 1 + 1 x E on V(1)xV(1): EF - FE = {diag(bracket(E, F))}, needs {diag(cartan(K))}")
# q = e^(i pi/3): [n] = sin(n pi/3)/sin(pi/3); exactly, [3] = q^2 + 1 + q^-2 = 0 since q^2 is a cube root of 1
root = [sin(n * pi / 3) / sin(pi / 3) for n in range(1, 7)]
assert all(abs(r - round(r)) < 1e-12 for r in root) and abs(root[2]) < 1e-12
print("mistake: q = e^(i pi/3): [1..6] =", ", ".join(str(round(r)) for r in root), "-- in V(3), E v1 = F v2 = 0: span(v1, v2) is a submodule")
E, F, K = module(1, -1)
assert casimir(E, F, K)[0][0] not in cas[:5]
print(f"mistake: only V(n, +): V(1, -) has K = {diag(K)}, Casimir {casimir(E, F, K)[0][0]}, matching no V(n, +)")
print("ALL CHECKS PASS")

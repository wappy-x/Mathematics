# Transfer and Burnside's normal complement theorem -- the check behind the card.
# Standard library only.  Groups are permutations of 0..n-1, stored as tuples;
# a*b means "b first, then a".  The transfer is computed two ways (straight
# from the definition, and by the cycle formula), with two transversals, and
# the order-2m result is cross-checked by a third road: the sign of a permutation.
def mul(a, b): return tuple(a[i] for i in b)
def inv(a):
    out = [0] * len(a)
    for i, x in enumerate(a): out[x] = i
    return tuple(out)
def power(a, k):
    out = tuple(range(len(a)))
    for _ in range(k): out = mul(a, out)
    return out
def closure(gens):                               # every product of the generators
    e = tuple(range(len(gens[0]))); seen = {e}; todo = [e]
    while todo:
        x = todo.pop()
        for g in gens:
            y = mul(g, x)
            if y not in seen: seen.add(y); todo.append(y)
    return sorted(seen)
def perm(n, f): return tuple(f(i) % n for i in range(n))
def glue(*parts):                                # permutations of disjoint blocks, side by side
    out, off = [], 0
    for p in parts: out += [x + off for x in p]; off += len(p)
    return tuple(out)
def cosets(G, H, pick):                          # one representative per left coset gH
    blocks = sorted({tuple(sorted(mul(g, h) for h in H)) for g in G})
    return [pick(b) for b in blocks]
def where(T, H, x):                              # the j with x in T[j]H, and the H-part
    for j, t in enumerate(T):
        h = mul(inv(t), x)
        if h in H: return j, h
def transfer_def(T, H, g):                       # road 1: g t_i = t_j h_i, multiply the h_i
    out = tuple(range(len(g)))
    for t in T: out = mul(out, where(T, H, mul(g, t))[1])
    return out
def cycles(T, H, g):                             # how g shuffles the cosets
    seen, out = set(), []
    for i in range(len(T)):
        if i in seen: continue
        c, j = [], i
        while j not in seen: seen.add(j); c.append(j); j = where(T, H, mul(g, T[j]))[0]
        out.append(c)
    return out
def transfer_cyc(T, H, g):                       # road 2: one t^-1 g^k t per cycle
    out = tuple(range(len(g)))
    for c in cycles(T, H, g):
        t = T[c[0]]; out = mul(out, mul(inv(t), mul(power(g, len(c)), t)))
    return out
def sign(G, g):                                  # road 3: g acting on G by left multiplication
    seen, cyc = set(), 0
    for x in G:
        if x in seen: continue
        cyc += 1
        while x not in seen: seen.add(x); x = mul(g, x)
    return len(G) - cyc                          # number of swaps; even means sign +1
def derived(G):
    return closure([mul(mul(inv(a), inv(b)), mul(a, b)) for a in G for b in G])
def yn(c): return "yes" if c else "no"
def nsize(G, H): return sum(sorted(mul(mul(g, h), inv(g)) for h in H) == sorted(H) for g in G)

r5, f5 = perm(5, lambda i: i + 1), perm(5, lambda i: -i)
D5, e5 = closure([r5, f5]), power(r5, 0)
P = [e5, f5]
name = {mul(power(r5, k), power(f5, s)): (["", "r"] + [f"r^{j}" for j in range(2, 5)])[k] + "f" * s or "1"
        for k in range(5) for s in range(2)}
def names(xs): return ", ".join(name[x] for x in xs)
T1 = [power(r5, k) for k in range(5)]
T2 = cosets(D5, P, max)
conj = len({tuple(sorted(mul(mul(g, h), inv(g)) for h in P)) for g in D5})
print(f"D5: order {len(D5)}; P = {{1, f}}; cosets {len(T1)}; conjugates of P: {conj}")
for g, lab in [(f5, "f"), (r5, "r")]:
    parts = names(where(T1, P, mul(g, t))[1] for t in T1)
    print(f"{lab}: P-parts with transversal 1, r, ..., r^4: {parts}; product {name[transfer_def(T1, P, g)]}")
    cyc = cycles(T1, P, g)
    pieces = names(mul(inv(T1[c[0]]), mul(power(g, len(c)), T1[c[0]])) for c in cyc)
    print(f"{lab}: coset cycles {cyc}; cycle formula pieces {pieces} -> {name[transfer_cyc(T1, P, g)]}")
V = {g: transfer_def(T1, P, g) for g in D5}
same = all(V[g] == transfer_cyc(T1, P, g) == transfer_def(T2, P, g) == transfer_cyc(T2, P, g) for g in D5)
hom = all(V[mul(a, b)] == mul(V[a], V[b]) for a in D5 for b in D5)
K = [g for g in D5 if V[g] == e5]
print(f"two roads x two transversals agree on all 10: {yn(same)}; V(ab) = V(a)V(b) for all 100 pairs: {yn(hom)}")
print(f"kernel: {names(K)}; size {len(K)}; meets P only in 1: {yn([g for g in K if g in P] == [e5])}")
print(f"odd swap count under left multiplication: {names(g for g in D5 if sign(D5, g) % 2)}; f makes {sign(D5, f5)} swaps")
assert same and hom and len(K) == 5 and V[f5] == f5 and V[r5] == e5 and conj == 5
assert sorted(K) == sorted(g for g in D5 if sign(D5, g) % 2 == 0)

def test(label, G, P):                           # Burnside's hypothesis, the transfer and the checks
    T, x = cosets(G, P, min), P[1]
    N = [g for g in G if sorted(mul(mul(g, h), inv(g)) for h in P) == sorted(P)]
    central = all(mul(g, y) == mul(y, g) for g in N for y in P)
    Vx = {g: transfer_cyc(T, P, g) for g in G}
    K = [g for g in G if Vx[g] == P[0]]
    agree = all(Vx[g] == transfer_def(T, P, g) == transfer_def(cosets(G, P, max), P, g) for g in G)
    D, steps = G, 0
    while len(D) > 1 and steps < 6: D, steps = derived(D), steps + 1
    solv = len(D) == 1
    print(f"{label}: |G| {len(G)}, |P| {len(P)}, |N(P)| {len(N)}, P central in it: {yn(central)}; kernel size {len(K)}; "
          f"V(x) = x^{len(T)}: {yn(Vx[x] == power(x, len(T)))}; roads agree: {yn(agree)}; solvable: {yn(solv)}, derived length {steps}")
    return central, len(K), agree, solv, K
r15, f15 = perm(15, lambda i: i + 1), perm(15, lambda i: -i)
s3r, s3f, c5, c3 = perm(3, lambda i: i + 1), perm(3, lambda i: -i), perm(5, lambda i: i + 1), perm(3, lambda i: i + 1)
i5, i3 = power(c5, 0), power(c3, 0)
thirty = [("D15", [r15, f15], f15),
          ("S3 x Z mod 5", [glue(s3r, i5), glue(s3f, i5), glue(i3, c5)], glue(s3f, i5)),
          ("D5 x Z mod 3", [glue(r5, i3), glue(f5, i3), glue(e5, c3)], glue(f5, i3)),
          ("Z mod 30", [glue((1, 0), c3, c5)], glue((1, 0), i3, i5))]
for lab, gens, inv2 in thirty:
    G = closure(gens)
    c, k, a, s, K = test(lab, G, [power(inv2, 0), inv2])
    sk = sorted(g for g in G if sign(G, g) % 2 == 0)
    print(f"   members with an even swap count: {len(sk)}, the same set as the kernel: {yn(sk == sorted(K))}")
    assert c and k == 15 and a and s and sk == sorted(K)
a7, b7 = perm(7, lambda i: i + 1), perm(7, lambda i: 2 * i)
c, k, a, s, _ = test("order 21", closure([a7, b7]), [power(b7, 0), b7, power(b7, 2)])
assert c and k == 7 and a and s

S3 = closure([s3r, s3f]); A3 = [power(s3r, k) for k in range(3)]
VS = transfer_cyc(cosets(S3, A3, min), A3, s3r)
print(f"break 1, S3 with p = 3: |N(P)| {nsize(S3, A3)}; V(r) is the identity: {yn(VS == A3[0])}, not r^2; kernel size {sum(transfer_cyc(cosets(S3, A3, min), A3, g) == A3[0] for g in S3)}")
A4 = closure([(1, 2, 0, 3), (1, 0, 3, 2)]); V4 = sorted(closure([(1, 0, 3, 2), (2, 3, 0, 1)]))
TA = cosets(A4, V4, min)
print(f"break 2, A4 with p = 2: |P| {len(V4)}, |N(P)| {nsize(A4, V4)}; kernel size {sum(transfer_cyc(TA, V4, g) == V4[0] for g in A4)} of 12; V((01)(23)) = 1: {yn(transfer_cyc(TA, V4, (1, 0, 3, 2)) == V4[0])}")
A5 = closure([(1, 2, 3, 4, 0), (1, 2, 0, 3, 4)]); t = (1, 0, 3, 2, 4)
print(f"break 3, A5 = 2 x 30: (01)(23) makes {sign(A5, t)} swaps; members with an odd count: {sum(sign(A5, g) % 2 for g in A5)}")
S4 = closure([(1, 2, 3, 0), (1, 0, 2, 3)]); D4 = closure([(1, 2, 3, 0), (0, 3, 2, 1)])
Ta, Tb, Z = cosets(S4, D4, min), cosets(S4, D4, max), [(0, 1, 2, 3), (2, 3, 0, 1)]
diff = sum(transfer_def(Ta, D4, g) != transfer_def(Tb, D4, g) for g in S4)
modz = sum(sorted(mul(transfer_def(Ta, D4, g), z) for z in Z) == sorted(mul(transfer_def(Tb, D4, g), z) for z in Z) for g in S4)
print(f"break 4, S4 into D4 unabelianised: transversals disagree on {diff} of 24; agree modulo D4's commutators on {modz}")
D5c = derived(D5); triv = all(transfer_cyc(cosets(D5, D5c, min), D5c, g) == e5 for g in D5)
print(f"D4's commutator subgroup has size {len(derived(D4))}; D5's has size {len(D5c)}, transfer into it trivial: {yn(triv)}")
assert triv and len(D5c) == 5                    # Furtwangler on D5: the transfer into D5' is trivial
assert VS == A3[0] and transfer_cyc(TA, V4, (1, 0, 3, 2)) == V4[0] and sign(A5, t) == 30 and modz == 24 and diff > 0
print("ALL CHECKS PASS")

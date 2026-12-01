# Injective envelopes -- the check behind the card.  Nothing is imported.
# A fraction x/N in Q/Z (fractions with whole numbers ignored) is stored as the
# integer x mod N.  Roads: a brute-force search for the essential part against
# the Prufer rule; socles counted member by member against invariant factors;
# Ext through an injective resolution against Ext through a projective one.
def gcd(a, b):
    while b:
        a, b = b, a % b
    return a

def fr(x, n):                                    # x/n in lowest terms, as text
    x %= n
    if x == 0:
        return "0"
    g = gcd(x, n)
    return f"{x // g}/{n // g}"

def show(items):                                 # a list as text, no quotes
    return "[" + ", ".join(items) + "]"

def yn(claim):
    return "yes" if claim else "no"

def two_three(k):                                # True when k = 2^a 3^b
    for p in (2, 3):
        while k % p == 0:
            k //= p
    return k == 1

N = 1440                                         # 2^5 * 3^2 * 5
def essential_part(M):                           # x whose every nonzero multiple
    meets = [any(k * y % N in M and k * y % N for k in range(1, N + 1))
             for y in range(N)]                  # ...spans a subgroup meeting M
    return [x for x in range(N) if all(meets[k * x % N] for k in range(1, N) if k * x % N)]

order = [N // gcd(x, N) for x in range(N)]
M4, M6 = {0, 360, 720, 1080}, set(range(0, N, 240))
E4, E6 = essential_part(M4), essential_part(M6)
two4 = [x for x in range(N) if order[x] & (order[x] - 1) == 0]
six = [x for x in range(N) if two_three(order[x])]
third = sorted({k * 480 % N for k in range(3)})
print(f"level N = {N}: Q/Z cut to fractions with denominator dividing {N}")
print(f"M = Z/4 = {show(fr(x, N) for x in sorted(M4))}")
print(f"essential search: {len(E4)} fractions keep every nonzero subgroup meeting Z/4")
print(f"fractions of 2-power order: {len(two4)}; the same set: {yn(E4 == two4)}; "
      f"smallest step {fr(min(x for x in E4 if x), N)}")
print(f"<1/3> = {show(fr(x, N) for x in third)} meets Z/4 in {show(fr(x, N) for x in third if x in M4)}")
print(f"Z/6: essential search {len(E6)}; order 2^a 3^b: {len(six)}; the same set: {yn(E6 == six)}")
L = 1024                                         # Z(2^inf) cut at denominator 1024
hits = [x for x in range(1, L) if any(k * x % L == 512 for k in range(L))]
solved = sum(any(n * y % 512 == 8 * x for y in range(512)) for x in range(64) for n in range(1, 13))
print(f"Prufer cut at 1/{L}: nonzero members {L - 1}, those whose subgroup holds 1/2: {len(hits)}")
print(f"divisible: {solved} of {64 * 12} equations n*y = c solved (c with denominator dividing 64, n = 1..12)")
print(f"inside Z/4 alone, 2y = 1/4 has solutions {show(fr(y, 4) for y in range(4) if 2 * y % 4 == 1)}")
for t in (8, 16):
    print(f"in Q/Z, 2y = {fr(2 * N // t, N)} -> {show(fr(y, N) for y in range(N) if 2 * y % N == 2 * N // t)}")
five = [5 * x % L for x in range(L)]
print(f"times 5 on Z(2^inf): one-to-one {yn(len(set(five)) == L)}; fixes Z/4 "
      f"{yn(all(five[x] == x for x in range(0, L, 256)))}; 1/8 -> {fr(five[128], L)}")

def members(factors):                            # every tuple of Z/n1 x Z/n2 x ...
    out = [()]
    for n in factors:
        out = [t + (i,) for t in out for i in range(n)]
    return out

ranks = {}
for g in ([4], [6], [2, 4], [8], [12, 18]):
    parts, socs, name = [], [], " x ".join(f"Z/{n}" for n in g)
    for p in (2, 3):
        soc = sum(all(p * t % n == 0 for t, n in zip(tup, g)) for tup in members(g))
        r = sum(n % p == 0 for n in g)           # road two: factors divisible by p
        assert soc == p ** r
        socs.append(soc)
        if r:
            parts.append(f"Z({p}^inf)" + (f"^{r}" if r > 1 else ""))
            ranks[(name, p)] = r
    print(f"{name}: killed by 2: {socs[0]}, by 3: {socs[1]}; envelope {' + '.join(parts)}")
soc1 = sum(2 * x % L == 0 for x in range(L))
print(f"one Prufer group has {soc1} members with 2y = 0; Z/2 x Z/4 has "
      f"{2 ** ranks[('Z/2 x Z/4', 2)]}: no room")
qs = {(a // gcd(a, b), b // gcd(a, b)) for a in range(-20, 21) for b in range(1, 21)}
homq = sum(4 * a == 0 for a, b in qs)
homqz = sum(4 * x % N == 0 for x in range(N))
coker = N // len({4 * x % N for x in range(N)})
print(f"Hom(Z/4, Q): {homq} map (searched {len(qs)} fractions); Hom(Z/4, Q/Z): {homqz} maps")
print(f"Ext^1(Z/4, Z): injective road {homqz // homq}; projective road (cokernel of times 4) {coker}")
mul = lambda r, s: ((r & 1) * (s & 1)) | ((((r >> 1) & (s & 1)) ^ ((r & 1) & (s >> 1))) << 1)
A, NAME = range(4), ["0", "1", "x", "1+x"]       # a + b*x stored as a + 2b, x^2 = 0
subs = [S for S in ([a for a in A if m >> a & 1] for m in range(16))
        if 0 in S and all(s ^ t in S and mul(r, s) in S for s in S for t in S for r in A)]
print(f"submodules of F2[x]/(x^2): {show(show(NAME[a] for a in S) for S in subs)}; "
      f"nonzero ones holding x: {sum(2 in S for S in subs if len(S) > 1)} of {len(subs) - 1}")
total = extend = 0
for J in subs:                                   # Baer: every map J -> A extends?
    for imgs in members([4] * len(J)):
        f = dict(zip(J, imgs))
        if all(f[s ^ t] == f[s] ^ f[t] and f[mul(r, s)] == mul(r, f[s]) for s in J for t in J for r in A):
            total += 1
            extend += any(all(f[j] == mul(j, w) for j in J) for w in A)
print(f"Baer: {extend} of {total} maps from ideals extend, so F2[x]/(x^2) is injective over itself")
homs = [z for z in A if mul(2, z) == 0]          # Hom(F2, A): images z with x*z = 0
ker = [z for z in homs if mul(2, z) == 0]
img = {mul(2, z) for z in homs}
inj_road = [(len(ker) // (len(img) if n else 1)).bit_length() - 1 for n in range(5)]
dual = [g for g in members([2] * 4) if all(g[a ^ b] == g[a] ^ g[b] and g[mul(r, a)] == (r & 1) * g[a]
        for a in A for b in A for r in A)]       # Hom(A, F2); then compose with times x
dker = [g for g in dual if all(g[mul(2, a)] == 0 for a in A)]
dimg = {tuple(g[mul(2, a)] for a in A) for g in dual}
proj_road = [(len(dker) // (len(dimg) if n else 1)).bit_length() - 1 for n in range(5)]
print(f"Ext^n(F2, F2), n = 0..4: injective road {inj_road}; projective road {proj_road}")
def embed(V, s, points):                         # section s on V -> its germ at each chosen point, 0 off V
    holds = "ab" if V == "X" else "a"
    return tuple(0 if P not in holds else 256 * s % L if P == "b" else 512 * (s % 2) for P in points)

sec_X = [embed("X", s, "ba") for s in range(4)]  # Z/4 -> Z(2^inf) x Z(2^inf)
sec_a = [embed("a", t, "a")[0] for t in range(2)]
print(f"sheaf: F(X) = Z/4 -> {show(f"({fr(u, L)}, {fr(v, L)})" for u, v in sec_X)}; F(a) = Z/2 -> {show(fr(u, L) for u in sec_a)}")
print(f"one-to-one on X {yn(len(set(sec_X)) == 4)}, on a {yn(len(set(sec_a)) == 2)}; restriction commutes "
      f"{yn(all(sec_X[s][1] == sec_a[s % 2] for s in range(4)))}")
print(f"stalk at b alone: kernel on a has {sum(embed('a', t, 'b') == (0,) for t in range(2))} members; stalk at a alone: "
      f"kernel on X has {sum(embed('X', s, 'a') == (0,) for s in range(4))} members")
print(f"finite groups: retractions Z/4 -> Z/2 of 1 -> 2: {sum(2 * r % 2 == 1 for r in range(2))}")
assert E4 == two4 and len(E4) == 32 and E6 == six and len(E6) == 288    # search = Prufer rule
assert len(hits) == L - 1 and solved == 768 and len(set(five)) == L
assert homqz // homq == coker == 4                                       # Ext, two roads
assert inj_road == proj_road == [1] * 5 and extend == total == 7
print("ALL CHECKS PASS")

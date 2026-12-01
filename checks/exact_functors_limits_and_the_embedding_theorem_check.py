# Exact functors, limits and the embedding theorem -- the check behind the card.
# Standard library only.  Part 1: the tower of exact rows 0 -> 3^n Z -> Z -> Z/3^n -> 0
# and its inverse limit, where Z -> Z_3 misses the 3-adic number 1/2.  Part 2: the
# direct limit 0 -> Z -> 3^-n Z -> 3^-n Z / Z -> 0, which stays exact.  Part 3: a left
# adjoint keeps a cokernel (tensoring with Z/6), a right adjoint need not (Hom(Z/6, -)).
LEVELS, WINDOW = 8, 4000

def search_half(m):                      # road 1: hunt the x in 0..m-1 with 2x = 1 mod m
    return [x for x in range(m) if (2 * x) % m == 1]

def from_digits(digits):                 # road 2: add up base-3 digits, lowest first
    return sum(d * 3 ** i for i, d in enumerate(digits))

def first_fail(n_int, xs):               # first level where N's residue differs from 1/2's
    for n, x in enumerate(xs, start=1):
        if n_int % 3 ** n != x:
            return n
    return None

def val3_plus_one(v):                    # road 2 to first_fail: 1 + (number of 3s in 2N - 1)
    k = 0
    while v % 3 == 0:
        v //= 3
        k += 1
    return k + 1

def yn(claim):
    return "yes" if claim else "no"

# Part 1: the inverse limit
xs = []
for n in range(1, LEVELS + 1):
    found = search_half(3 ** n)
    assert len(found) == 1               # 2 is a unit mod 3^n: exactly one answer
    xs.append(found[0])
by_digits = [from_digits([2] + [1] * (n - 1)) for n in range(1, LEVELS + 1)]
by_formula = [(3 ** n + 1) // 2 for n in range(1, LEVELS + 1)]
compatible = all(xs[n] % 3 ** n == xs[n - 1] for n in range(1, LEVELS))
print(f"rows 0 -> 3^n Z -> Z -> Z/3^n -> 0 for n = 1..{LEVELS}; limits 0, Z, Z_3")
print(f"residues of 1/2 mod 3^n, by search: {xs}")
print(f"by the digits 2, 1, 1, 1, ...: {by_digits}; by (3^n + 1)/2: {by_formula}")
print(f"each residue reduces to the one before: {yn(compatible)}")
assert xs == by_digits == by_formula and compatible

def digits3(v, k):                       # lowest k base-3 digits of an integer (negatives too)
    out = []
    for _ in range(k):
        out.append(v % 3)
        v = (v - v % 3) // 3
    return out

for v in (41, 3281, -1):
    print(f"base-3 digits of {v}, lowest first: {digits3(v, LEVELS)}")
fails = {N: first_fail(N, xs) for N in range(-WINDOW, WINDOW + 1)}
match_all = [N for N, f in fails.items() if f is None]
print(f"integers in [-{WINDOW}, {WINDOW}] matching all {LEVELS} residues: {match_all}")
both_roads = all(f == val3_plus_one(2 * N - 1) for N, f in fails.items() if f is not None)
print(f"first failing level equals 1 + (3s in 2N - 1), for every other N: {yn(both_roads)}")
for N in (0, -1, 2, 5, 14, 41, 122, 3281, -3280):
    f = val3_plus_one(2 * N - 1)
    print(f"N = {N}: 2N - 1 = {2 * N - 1}, first fails mod 3^{f} = {3 ** f}: "
          f"{N % 3 ** f} against {(3 ** f + 1) // 2}")
assert match_all == [-3280, 3281] and both_roads and fails[41] == 5
assert val3_plus_one(2 * 3281 - 1) == 9 and first_fail(3281, by_formula + [(3 ** 9 + 1) // 2]) == 9
gaps = [xs[n] - xs[n - 1] for n in range(1, LEVELS)]
print(f"lim^1 witness, the gaps between lifts x(n+1) - x(n): {gaps}")
print(f"each gap is 3^n, so it lies in 3^n Z: {yn(gaps == [3 ** n for n in range(1, LEVELS)])}")
in_all = [N for N in range(-WINDOW, WINDOW + 1) if all(N % 3 ** n == 0 for n in range(1, LEVELS + 1))]
print(f"integers in [-{WINDOW}, {WINDOW}] inside every 3^n Z, n <= {LEVELS}: {in_all}")
assert in_all == [0] and gaps == [3 ** n for n in range(1, LEVELS)]

# Part 2: the direct limit; at stage n the integer k stands for k/3^n, and one stage up sends k to 3k
TOP = 6
def up(n, k, m):                         # carry k from stage n to stage m >= n
    return k * 3 ** (m - n)

def lowest(n, k):                        # road 2: lowest terms, dividing out 3s
    while n > 0 and k % 3 == 0:
        n, k = n - 1, k // 3
    return n, k

window = [(n, k) for n in range(TOP + 1) for k in range(2 * 3 ** n + 1)]   # fractions in [0, 2]
glued = {up(n, k, TOP) for n, k in window}                # road 1: glue every stage at the top one
reduced = {lowest(n, k) for n, k in window}
killed = sorted(v // 3 ** TOP for v in glued if v % 3 ** TOP == 0)        # sent to 0 in Z[1/3]/Z
classes = {v % 3 ** TOP for v in glued}
print(f"direct limit, k/3^n in [0, 2] with n <= {TOP}: {len(glued)} after gluing, {len(reduced)} in lowest terms")
print(f"  sent to 0 in Z[1/3]/Z: {killed}, the image of Z; classes of Z[1/3]/Z reached: {len(classes)} of {3 ** TOP}")
assert len(glued) == len(reduced) == 2 * 3 ** TOP + 1, "two roads against the count of j/3^TOP in [0, 2]"
assert killed == list(range(3)), "the kernel against the integers 0, 1, 2 in the window"
assert classes == set(range(3 ** TOP)), "every class has a preimage"
fresh = [next(k for k in range(3 ** n) if (9 * k - 3 ** n) % (9 * 3 ** n) == 0) for n in range(2, 6)]
misfit = [up(n, fresh[n - 2], n + 1) - fresh[n - 1] for n in range(2, 5)]
print(f"class 1/9 + Z, lifted at stages 2..5 as k/3^n with k = {fresh}; misfits 3 k(n) - k(n+1): {misfit}")
assert misfit == [0, 0, 0], "lifts chosen at each stage, against the stage map"

# Part 3: adjoints and cokernels.  f = times 4 on Z, so coker f = Z/4; M = Z/6.
image_f_m = sorted({(4 * u) % 6 for u in range(6)})          # f tensor M is times 4 on Z/6
coker_size = 6 // len(image_f_m)
road_a, road_b = [], []
for c in range(1, 13):                   # count maps into Z/c two ways, for c = 1..12
    road_a.append(sum(1 for t in range(c) if (6 * t) % c == 0 and (4 * t) % c == 0))
    road_b.append(sum(1 for t in range(c) if (6 * t) % c == 0
                      and all((u * t) % c == 0 for u in image_f_m)))

def gcd(a, b):
    while b:
        a, b = b, a % b
    return a

print(f"image of f tensor Z/6 in Z/6: {image_f_m}; coker(f tensor Z/6) has {coker_size} elements")
print(f"Z/4 tensor Z/6 = Z/gcd(4, 6) = Z/{gcd(4, 6)}")
print(f"maps Z -> Hom(Z/6, Z/c) killing 4, c = 1..12: {road_a}")
print(f"maps coker(f tensor Z/6) -> Z/c, c = 1..12:     {road_b}")
assert road_a == road_b and coker_size == gcd(4, 6) == 2
hom_coker = sum(1 for t in range(4) if (6 * t) % 4 == 0)     # Hom(Z/6, Z/4)
hom_into_z = sum(1 for t in range(-50, 51) if 6 * t == 0)   # Hom(Z/6, Z): only t = 0
print(f"right adjoint Hom(Z/6, -): Hom(Z/6, coker f) has {hom_coker} elements; "
      f"coker of times 4 on Hom(Z/6, Z) = 0 has {hom_into_z}")
assert hom_coker == 2 and hom_into_z == 1
print("ALL CHECKS PASS")

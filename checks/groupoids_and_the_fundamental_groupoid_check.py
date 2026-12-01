# Groupoids and the fundamental groupoid -- the check behind the card.  Only math
# is imported, for GL's size and the figure.  Part 1 builds a finite groupoid by brute force:
# the subspaces of F2^3 with their linear isomorphisms.  Part 2 runs van Kampen
# for groupoids on a 400 m circular track watched by two overlapping cameras.
import math

# ---- part 1: a point of F2^3 is 3 bits, adding is XOR; a matrix is 3 columns ----
SUBS = [s for s in (frozenset(x for x in range(8) if m >> x & 1) for m in range(256))
        if 0 in s and all(x ^ y in s for x in s for y in s)]
SUBS.sort(key=lambda s: (len(s), sorted(s)))
MATS = [(i & 7, i >> 3 & 7, i >> 6) for i in range(512)]
def apply(m, x): return (m[0] if x & 1 else 0) ^ (m[1] if x & 2 else 0) ^ (m[2] if x & 4 else 0)
def comp(g, f): d = dict(g); return tuple((x, d[y]) for x, y in f)        # f first, then g
def yn(c): return 'yes' if c else 'no'
def inv(f): return tuple(sorted((y, x) for x, y in f))
n = len(SUBS)
hom = {}                                  # an arrow S -> T: a matrix restricted to S, onto T
for i in range(n):
    for j in range(n):
        maps = (tuple((x, apply(m, x)) for x in sorted(SUBS[i])) for m in MATS)
        hom[i, j] = sorted({f for f in maps if sorted(y for _, y in f) == sorted(SUBS[j])})
total = sum(len(h) for h in hom.values())
undo = all(inv(f) in hom[j, i] for (i, j), h in hom.items() for f in h)
comps, seen = [], set()                   # connected pieces, by following arrows
for i in range(n):
    if i not in seen:
        piece = [j for j in range(n) if hom[i, j]]
        seen |= set(piece); comps.append(piece)
def gl(d): return math.prod(2 ** d - 2 ** k for k in range(d))          # road two
sizes = [len(c) for c in comps]
vgroups = [len(hom[c[0], c[0]]) for c in comps]
formula = sum(len(c) ** 2 * gl(len(SUBS[c[0]]).bit_length() - 1) for c in comps)
print(f"subspaces of F2^3: {n}; arrows found by search: {total}; every arrow undone: {yn(undo)}")
print(f"connected pieces: {len(comps)}, sizes {sizes}, vertex groups of order {vgroups}")
print(f"k^2 x |GL| per piece: {[len(c) ** 2 * g for c, g in zip(comps, vgroups)]}, total {formula}")
planes = comps[2]; p0 = planes[0]
t = {x: hom[p0, x][0] for x in planes}    # one chosen arrow from the base plane to each plane
def E(f, x, y): return comp(inv(t[y]), comp(f, t[x]))                    # lands in Aut(p0)
laws = all(E(comp(g, f), x, z) == comp(E(g, y, z), E(f, x, y))
           for x in planes for y in planes for z in planes for f in hom[x, y] for g in hom[y, z])
onto = all(sorted(E(f, x, y) for f in hom[x, y]) == hom[p0, p0] for x in planes for y in planes)
f01 = hom[p0, planes[1]][0]
cj = lambda g: comp(f01, comp(g, inv(f01)))           # conjugate a symmetry of P0 along f01
conj = (sorted(map(cj, hom[p0, p0])) == hom[planes[1], planes[1]]
        and all(cj(comp(g, h)) == comp(cj(g), cj(h)) for g in hom[p0, p0] for h in hom[p0, p0]))
print(f"planes: {len(planes)} objects, {sum(len(hom[x, y]) for x in planes for y in planes)} arrows; "
      f"squash to Aut(P0) keeps chains: {yn(laws)}; one for one on every hom-set: {yn(onto)}")
print(f"conjugating by one arrow keeps chains and carries Aut(P0) onto Aut(P1): {yn(conj)}")

# ---- part 2: the track, positions s in metres anticlockwise from a; b at 200 ----
L, M = 400, 40                            # U covers (-40, 240), V covers (160, 440)
def zone(s):
    s %= L
    return 'A' if s < M or s > L - M else 'B' if L / 2 - M < s < L / 2 + M else 'N' if s < L / 2 else 'S'
pieces = lambda keep: sum(1 for s in range(L) if keep(s) and not keep((s - 1) % L))
inU = lambda s: zone(s) != 'S'; inV = lambda s: zone(s) != 'N'
cap = lambda s: zone(s) in 'AB'
print(f"track {L} m; U ({-M}, {L // 2 + M}); V ({L // 2 - M}, {L + M}); a at 0 m, b at {L // 2} m")
def joined(keep, p, q):                   # some arc from p to q stays inside the set
    return any(all(keep(s) for s in range(p, p + (q - p) % L + 1)) for p, q in ((p, q), (q, p)))
def arrows(keep, base): return sum(joined(keep, p, q) for p in base for q in base)
print(f"pieces: U {pieces(inU)}, V {pieces(inV)}, overlap {pieces(cap)}; arrows on {{a, b}}: "
      f"U {arrows(inU, [0, 200])}, V {arrows(inV, [0, 200])}, overlap {arrows(cap, [0, 200])}")
LETTER = {('A', 'B', 'N'): 'u', ('B', 'A', 'N'): 'U', ('A', 'B', 'S'): 'v', ('B', 'A', 'S'): 'V'}
route = [0, 1000, 880, 1200, 400]
def read(bases):                          # a letter each time the robot reaches a new base piece
    word, last, arc, x = [], 'A', None, route[0]
    for target in route[1:]:
        while x != target:
            x += 1 if target > x else -1
            z = zone(x)
            if z in 'NS': arc = z
            elif z != last and z in bases: word.append(LETTER[last, z, arc]); last = z
            # a return to the same overlap piece stays inside one arc: no letter
    return word, x
def cancel(word):                         # cancel each letter next to its own inverse
    red = []
    for c in word:
        if red and red[-1] == c.swapcase(): red.pop()
        else: red.append(c)
    return red
def laps(red): return len(red) // 2 * (1 if red[:1] == ['u'] else -1)
word, x = read('AB')                      # base points a and b, one per overlap piece
red = cancel(word); laps_groupoid = laps(red)
half = sum({'u': 1, 'V': 1, 'v': -1, 'U': -1}[c] for c in word)
print(f"route {route}: letters {''.join(word)} ({len(word)}), reduced {''.join(red)}")
print(f"laps: unwrapped {x} m / {L} = {x // L}; reduced word (uV)^n gives {laps_groupoid}; "
      f"half-laps {half} / 2 = {half // 2}")
loops = [''.join(w) for w in ([], ['u', 'V'], ['v', 'U'], ['u', 'V'] * 2, ['v', 'U'] * 2, ['u', 'V'] * 3, ['v', 'U'] * 3)]
words, todo = [], ['']
while todo:                               # every reduced word from a, up to 6 letters
    w = todo.pop(); end = 'a' if len(w) % 2 == 0 else 'b'
    if end == 'a': words.append(w)
    if len(w) < 6:
        todo += [w + c for c in ('uv' if end == 'a' else 'UV') if not w or w[-1] != c.swapcase()]
print(f"reduced words a to a, up to 6 letters: {len(words)}, all of form (uV)^n or (vU)^n: "
      f"{yn(sorted(words) == sorted(loops))}")
word_a = cancel(read('A')[0])             # base point a only: the piece around b is no base
print(f"mistake 1, base point a only: arrows at a: U {arrows(inU, [0])}, V {arrows(inV, [0])}, "
      f"so the group is trivial; the route read from a alone: {len(word_a)} letters, laps {laps(word_a)}, true {x // L}")
print(f"mistake 2, letters never cancelled: {len(word)} / 2 = {len(word) // 2} laps, true {laps_groupoid}")
print(f"mistake 3, plane piece counted as objects x group: {len(planes)} x {vgroups[2]} = {len(planes) * vgroups[2]}, true "
      f"{len(planes) ** 2 * vgroups[2]}")
pt = lambda r, deg: f"({210 + r * math.cos(math.radians(deg)):.1f}, {170 - r * math.sin(math.radians(deg)):.1f})"
print(f"figure, centre (210, 170), track r 120 a {pt(120, 0)} b {pt(120, 180)}; U r 138 {pt(138, -36)} to {pt(138, 216)}; "
      f"V r 102 {pt(102, 144)} to {pt(102, 396)}; overlap r 120 {pt(120, -36)} to {pt(120, 36)} and {pt(120, 144)} to {pt(120, 216)}")
assert total == formula == 512 and undo                      # search against k^2 |GL|
assert sizes == [1, 7, 7, 1] and vgroups == [1, 1, 6, 168] and laws and onto and conj
assert pieces(cap) == 2 and arrows(cap, [0, 200]) == 2 and arrows(inU, [0, 200]) == 4
assert red in (['u', 'V'] * len(red[::2]), ['v', 'U'] * len(red[::2])) and red == ['u', 'V']
assert x // L == laps_groupoid == half // 2 == 1             # three roads to the laps
assert sorted(words) == sorted(loops) and word_a == [] and laps(word_a) != laps_groupoid
print("ALL CHECKS PASS")

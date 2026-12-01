# Operads -- the check behind the card.  Only math is imported, for the
# figure's sines and cosines.  An operation of arity n takes n inputs; the
# associative operad's operations are the n! orders of the inputs, the
# commutative operad has one, and bracketings are binary trees, counted by
# Catalan numbers.  Road one enumerates trees and orders and evaluates them in
# an algebra (strings, bags, bracketed words); road two is the closed form;
# road three checks the operad laws on every small case.
import math
def perms(n):                                   # every order of 0..n-1, in dictionary order
    if n == 0: return [[]]
    return [[i] + [j + (j >= i) for j in p] for i in range(n) for p in perms(n - 1)]
def yn(c): return "yes" if c else "no"
def fact(n): return 1 if n == 0 else n * fact(n - 1)
def cat(m): return fact(2 * m) // (fact(m) * fact(m + 1))      # Cat(m) = C(2m, m) / (m + 1)
def trees(lo, hi):                              # planar binary trees on leaves lo..hi-1
    if hi - lo == 1: return [lo]
    return [(l, r) for k in range(hi - 1, lo, -1) for l in trees(lo, k) for r in trees(k, hi)]
def ev(t, x, op): return x[t] if type(t) is int else op(ev(t[0], x, op), ev(t[1], x, op))
def show(t): return "abcde"[t] if type(t) is int else "(" + show(t[0]) + show(t[1]) + ")"
def name(t): return show(t)[1:-1]
def rotations(t):                               # every tree one re-bracketing away
    if type(t) is int: return []
    l, r = t
    out = [(x, r) for x in rotations(l)] + [(l, y) for y in rotations(r)]
    if type(l) is not int: out.append((l[0], (l[1], r)))         # ((L M) R) -> (L (M R))
    if type(r) is not int: out.append(((l, r[0]), r[1]))         # (L (M R)) -> ((L M) R)
    return out
def edges(ts): return sum(len(rotations(t)) for t in ts) // 2
def spans(t):                                   # (first leaf, last leaf + 1) under each node, the node's own last
    if type(t) is int: return [(t, t + 1)]
    l, r = spans(t[0]), spans(t[1])
    return l + r + [(l[-1][0], r[-1][1])]

words = ["un", "lock", "ed"]
orders = ["".join(words[i] for i in p) for p in perms(3)]
print(f"associative operad, arity 3, inputs un lock ed: {len(set(orders))} orders: {' '.join(orders)}")
cc = lambda a, b: a + b
print(f"brackets: (un lock) ed = {cc(cc('un', 'lock'), 'ed')}; un (lock ed) = {cc('un', cc('lock', 'ed'))}")
tot = sorted({ev(t, [[2, 3, 5][i] for i in p], cc) for t in trees(0, 3) for p in perms(3)})
print(f"commutative operad, arity 3: 2 + 3 + 5 over 6 orders and 2 bracketings, distinct totals: {tot}")
rows = []
for n in range(1, 6):
    ts, ps = trees(0, n), perms(n)
    a = {ev(t, ["abcde"[i] for i in p], cc) for t in ts for p in ps}               # strings
    c = {tuple(sorted(ev(t, [[i] for i in p], cc))) for t in ts for p in ps}       # bags
    m = {ev(t, ["abcde"[i] for i in p], lambda u, v: "(" + u + v + ")") for t in ts for p in ps}
    rows.append((len(ts), len(a), len(c), len(m)))
    print(f"arity {n}: trees {len(ts)} (Cat({n - 1}) = {cat(n - 1)}); Assoc {len(a)} (n! = {fact(n)}); "
          f"Comm {len(c)}; Mag {len(m)} (n! x Cat({n - 1}) = {fact(n) * cat(n - 1)})")
t4, t5 = trees(0, 4), trees(0, 5)
print(f"4 leaves, the {len(t4)} bracketings: {' '.join(name(t) for t in t4)}")
cyc = [t4[i] for i in (0, 1, 3, 4, 2)]
ok = all(cyc[(i + 1) % 5] in rotations(cyc[i]) for i in range(5))
print(f"pentagon K4: {len(t4)} corners, {edges(t4)} edges; round the cycle {' -> '.join(name(t) for t in cyc)}, each step one move: {yn(ok)}")
faces = [sum((s, s + j) in spans(t) for t in t5) for j in (2, 3, 4) for s in range(6 - j)]   # corners keeping a bracket
cf = [cat(5 - j) * cat(j - 1) for j in (2, 3, 4) for s in range(6 - j)]                 # round leaves s..s+j-1
pent, sq = faces.count(5), faces.count(4)
print(f"K5 faces, one per bracket round 2, 3 or 4 neighbouring leaves: corners {faces}; Cat(5 - j) x Cat(j - 1) = {cf}")
print(f"K5: {len(t5)} corners, {edges(t5)} edges by one re-bracketing; faces by bracket count {pent + sq} = "
      f"{pent} pentagons + {sq} squares; edges from faces ({pent} x 5 + {sq} x 4) / 2 = {(pent * 5 + sq * 4) // 2}; "
      f"Euler {len(t5)} - {edges(t5)} + {pent + sq} = {len(t5) - edges(t5) + pent + sq}")

def gamma(w, vs):                               # plug operation vs[j] into input j of w
    off = [sum(len(v) for v in vs[:j]) for j in range(len(vs))]
    return [off[j] + i for j in w for i in vs[j]]
def run(w, xs): return "".join(xs[i] for i in w)
def blocks(xs, vs):
    out, s = [], 0
    for v in vs: out, s = out + [xs[s:s + len(v)]], s + len(v)
    return out
def choices(ks): return [[]] if not ks else [[v] + r for v in perms(ks[0]) for r in choices(ks[1:])]
def arities(k): return [[]] if k == 0 else [[a] + r for a in (1, 2, 3) for r in arities(k - 1)]
law = asc = unit = sym = 0; nlaw = nasc = nunit = nsym = 0
for k in (1, 2, 3):
    for w in perms(k):
        nunit += 1; unit += gamma([0], [w]) != w or gamma(w, [[0]] * k) != w
        for ks in arities(k):
            for vs in choices(ks):
                xs = "abcdefghi"[:sum(ks)]
                nlaw += 1; law += run(gamma(w, vs), xs) != run(w, [run(v, b) for v, b in zip(vs, blocks(xs, vs))])
                for s in perms(k):                      # rename inputs, then plug = plug, then rename blocks
                    bl = blocks(xs, vs)
                    nsym += 1; sym += run(gamma([s[i] for i in w], vs), xs) != run(gamma(w, [vs[i] for i in s]), "".join(bl[i] for i in s))
                if k == 2 and max(ks) <= 2:
                    for us in choices([2] * sum(ks)):
                        inner = [gamma(v, ub) for v, ub in zip(vs, blocks(us, vs))]
                        nasc += 1; asc += gamma(gamma(w, vs), us) != gamma(w, inner)
print(f"operad laws in Assoc: plugging then running = running the pieces: {nlaw} cases, {law} failures")
print(f"  composition associative {nasc} cases, {asc} failures; unit {nunit} cases, {unit} failures; "
      f"rename then plug = plug then rename blocks {nsym} cases, {sym} failures")

ops = [(a, b, c, d) for a in (0, 1) for b in (0, 1) for c in (0, 1) for d in (0, 1)]
f = lambda t, x, y: t[2 * x + y]
A = [t for t in ops if all(f(t, f(t, x, y), z) == f(t, x, f(t, y, z)) for x in (0, 1) for y in (0, 1) for z in (0, 1))]
C = [t for t in A if t[1] == t[2]]
print(f"algebras on X = {{0, 1}}: {len(ops)} binary operations; Assoc-algebras {len(A)}; Comm-algebras {len(C)}; xor among them: {yn((0, 1, 1, 0) in C)}")
pairs = [(w, x) for w in perms(3) for x in [[a, b, c] for a in "ab" for b in "ab" for c in "ab"]]
inv = lambda s: [s.index(i) for i in range(3)]
orb = {min((str([inv(s)[i] for i in w]), str([x[s[i]] for i in range(3)])) for s in perms(3)) for w, x in pairs}
bags = {min(str([x[s[i]] for i in range(3)]) for s in perms(3)) for _, x in pairs}
print(f"operad to monad, X = {{a, b}}, arity 3: Assoc pairs {len(pairs)}, orbits {len(orb)} = 2^3 lists; Comm pairs {len(pairs) // 6}, orbits {len(bags)} bags")
def lin(c): return "+".join(f"x{i + 1}" for i, a in enumerate(c) if a) or "0"     # c1 x1 + c2 x2 + ...
lin2 = [(a, b) for a in (0, 1) for b in (0, 1)]
once2 = [lin(c) for c in lin2 if c == (1, 1)]
lin3 = [(a, b, c) for a in (0, 1) for b in (0, 1) for c in (0, 1)]
print(f"F2 house example: arity 2 Lawvere operations {len(lin2)}: {', '.join(lin(c) for c in lin2)}; "
      f"each input used once: {len(once2)} ({once2[0]}); arity 3: {len(lin3)} against {sum(c == (1, 1, 1) for c in lin3)}")
print(f"copying an input: x1 + x1 = {(1 + 1) % 2} for x1 = 1; an operad has no way to copy")
iv = {}
for t in t4:
    def lens(t, w): return [w] if type(t) is int else lens(t[0], w // 2) + lens(t[1], w // 2)
    L = lens(t, 8)
    iv[name(t)] = [sum(L[:i + 1]) for i in range(3)]
print("little intervals for 4 loops, breakpoints in eighths: " + "; ".join(f"{k} {' '.join(map(str, v))}" for k, v in iv.items()))
fl = [ev(t, [0.1, 0.2, 0.3, 0.4], cc) for t in t4]
print("parallel float sum of 0.1, 0.2, 0.3, 0.4 by tree: " + "; ".join(f"{name(t)} {repr(s)}" for t, s in zip(t4, fl)))
ws = ["ab", "ab", "c"]
sub = sorted({ev(t, [[2, 3, 5][i] for i in p], lambda u, v: u - v) for t in trees(0, 3) for p in perms(3)})
print(f"try words ab, ab, c: {len(perms(3))} orders, {len({run(p, ws) for p in perms(3)})} distinct strings; "
      f"subtraction on 2, 3, 5: {len(sub)} results {sub}")
hf = [ev(t, [1e16, 1.0, 1.0, -1e16], cc) for t in t4]
print("try 1e16, 1.0, 1.0, -1e16 by tree: " + "; ".join(f"{name(t)} {repr(x)}" for t, x in zip(t4, hf)))
print(f"mistake, Catalan index: Cat(4) = {cat(4)} counts 5 leaves; 4 leaves give Cat(3) = {cat(3)}")
pts = [(260 + round(130 * math.cos(math.radians(72 * k - 90))), 190 + round(130 * math.sin(math.radians(72 * k - 90))))
       for k in range(5)]                       # corner k of the drawn pentagon, clockwise from the top
print(f"figure, schematic pentagon corners (x, y): {' '.join(f'({x}, {y})' for x, y in pts)}")
assert rows == [(cat(n - 1), fact(n), 1, fact(n) * cat(n - 1)) for n in range(1, 6)]   # enumeration against formulas
assert len(set(orders)) == 6 and tot == [10] and ok and edges(t4) == 5
assert edges(t5) == (pent * 5 + sq * 4) // 2 and len(t5) - edges(t5) + pent + sq == 2    # rotations against faces
assert faces == cf and pent + sq == len(faces) == 9                                     # enumeration against Catalan
assert law == asc == unit == sym == 0 and nasc > 0
assert len(orb) == 2 ** 3 and len(bags) == 3 + 1 and (len(A), len(C)) == (8, 6)
assert fl[0] != fl[-1] and len({tuple(v) for v in iv.values()}) == 5
print("ALL CHECKS PASS")

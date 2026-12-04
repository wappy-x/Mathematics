# Noncommutative Groebner bases and the diamond lemma -- the check behind the
# card.  Standard library only.  A word is a string of letters; a polynomial is
# a dict {word: integer coefficient}.  A rule replaces a leading word by a
# combination of smaller words.  Nothing imported knows any rewriting.
from itertools import groupby
def key(w, alph): return (len(w), [alph.index(c) for c in w])   # degree, then dictionary
def show(p, alph):
    out = ""
    for w in sorted(p, key=lambda w: key(w, alph), reverse=True):
        c, runs = p[w], "".join(ch + (f"^{n}" if (n := len(list(g))) > 1 else "") for ch, g in groupby(w))
        mag = "" if abs(c) == 1 and runs else str(abs(c))
        out += (" - " if c < 0 else " + ") + mag + (runs or "")
    return (out[3:] if out[1] == "+" else "-" + out[3:]) if out else "0"
def apply(p, w, i, rule):                    # rewrite one copy of rule's word at i
    q, c = dict(p), p[w]; del q[w]
    for v, a in rule[1].items():
        u = w[:i] + v + w[i + len(rule[0]):]; q[u] = q.get(u, 0) + c * a
    return {u: a for u, a in q.items() if a}
def step(p, rules, alph, right=False):       # one rewrite, or None if irreducible
    for w in sorted(p, key=lambda w: key(w, alph), reverse=not right):
        hits = [(i, r) for i in range(len(w)) for r in range(len(rules)) if w.startswith(rules[r][0], i)]
        if hits:
            i, r = max(hits) if right else min(hits)
            return apply(p, w, i, rules[r])
    return None
def nf(p, rules, alph, right=False, trace=None):
    while (q := step(p, rules, alph, right)) is not None:
        p = q
        if trace is not None: trace.append(show(p, alph))
    return p
def ambiguities(rules):                      # overlaps on either end, and inclusions
    out = []
    for a, (l1, _) in enumerate(rules):
        for b, (l2, _) in enumerate(rules):
            out += [(l1 + l2[k:], 0, a, len(l1) - k, b) for k in range(1, min(len(l1), len(l2))) if l1[-k:] == l2[:k]]
            if a != b and l2 in l1: out.append((l1, 0, a, l1.index(l2), b))
    return out
def resolve(rules, alph, amb):               # rewrite both ways, then to the end
    ends, w = [], amb[0]
    for pos, r in (amb[1:3], amb[3:5]):
        t = [w, show(q := apply({w: 1}, w, pos, rules[r]), alph)]
        ends.append((nf(q, rules, alph, trace=t), " -> ".join(t)))
    return ends
def yn(b): return "yes" if b else "no"
def poly(f, v): return show({v * k: a for k, a in f.items()}, v)
def words(alph, n): return [""] if n == 0 else [w + c for w in words(alph, n - 1) for c in alph]
def irreducible(rules, alph, n): return [w for w in words(alph, n) if not any(l in w for l, _ in rules)]
def clashes(rules, alph):                    # independent: every word in which two leading-word copies share a letter and cover it
    occ = lambda w: [(i, i + len(l)) for l, _ in rules for i in range(len(w)) if w.startswith(l, i)]
    return [w for d in range(2 * max(len(l) for l, _ in rules)) for w in words(alph, d)
            if any(o != s and max(o[0], s[0]) < min(o[1], s[1]) and (min(o[0], s[0]), max(o[1], s[1])) == (0, len(w)) for o in occ(w) for s in occ(w))]
def act(ops, p, f):                          # an algebra element acting on a polynomial
    out = {}
    for w, c in p.items():
        g = {k: c * a for k, a in f.items()}
        for ch in reversed(w):
            h = {}
            for k, a in g.items():
                for k2, b in ops[ch](k): h[k2] = h.get(k2, 0) + a * b
            g = h
        for k, a in g.items(): out[k] = out.get(k, 0) + a
    return {k: a for k, a in out.items() if a}
def rank(rows):                              # exact integer elimination
    rows, r = [x for x in rows if x], 0
    while rows:
        piv = rows.pop(); k = min(piv); r += 1
        rows = [{m: a for m in set(row) | set(piv) if (a := row.get(m, 0) * piv[k] - piv.get(m, 0) * row[k])}
                if k in row else row for row in rows]
        rows = [row for row in rows if row]
    return r
def system(name, alph, rules, n):
    amb = ambiguities(rules)
    ok = all(e[0][0] == e[1][0] for e in (resolve(rules, alph, x) for x in amb))
    counts = [len(irreducible(rules, alph, d)) for d in range(n + 1)]
    print(f"{name}: rules " + ", ".join(f"{l} -> {show(f, alph)}" for l, f in rules)
          + f"; ambiguities {', '.join(x[0] for x in amb) or 'none'}; all resolve: {yn(ok)}")
    print(f"  irreducible words by degree 0..{n}: {', '.join(map(str, counts))}")
    assert sorted(x[0] for x in amb) == sorted(clashes(rules, alph))   # the ambiguity search against brute force
    return amb, ok, counts
H = [("yx", {"xy": 1, "z": 1}), ("zx", {"xz": 1}), ("zy", {"yz": 1})]
amb, ok, cH = system("Heisenberg, x < y < z", "xyz", H, 3)
(l, tl), (r, tr) = resolve(H, "xyz", amb[0])
print(f"  (zy)x: {tl}\n  z(yx): {tr}")
normal = [w for d in range(4) for w in irreducible(H, "xyz", d)]
print(f"  every irreducible word has the form x^i y^j z^l: {yn(all(w == ''.join(sorted(w)) for w in normal))}")
agree = all(nf({w: 1}, H, "xyz") == nf({w: 1}, H, "xyz", right=True) for d in range(5) for w in words("xyz", d))
print(f"  leftmost and rightmost rewriting agree on all {sum(3 ** d for d in range(5))} words of length <= 4: {yn(agree)}")
opsH = {"x": lambda k: [((k[0] + 1, k[1]), 1)], "z": lambda k: [((k[0], k[1] + 1), 1)],
        "y": lambda k: [((k[0] - 1, k[1] + 1), k[0])] if k[0] else []}
s1, s2 = act(opsH, {"zyx": 1}, {(3, 1): 1}), act(opsH, l, {(3, 1): 1})
sh = lambda f: show({"s" * k[0] + "t" * k[1]: a for k, a in f.items()}, "ts")
print(f"  as operators on Q[s, t] (x = times s, y = t d/ds, z = times t), on s^3t: zyx gives {sh(s1)}, {show(l, 'xyz')} gives {sh(s2)}")
rH = rank([{(m,) + k: a for m in range(4) for k, a in act(opsH, {w: 1}, {(m, 0): 1}).items()} for w in normal])
print(f"  rank of the {len(normal)} irreducible words as operators: {rH}")
W = [("dx", {"xd": 1, "": 1})]
system("Weyl, x < d", "xd", W, 3)
t = ["dxxx"]; dx3 = nf({"dxxx": 1}, W, "xd", trace=t)
opsW = {"x": lambda k: [(k + 1, 1)], "d": lambda k: [(k - 1, k)] if k else []}
p = {0: 1, 1: 2, 2: 5}
w1, w2 = act(opsW, {"dxxx": 1}, p), act(opsW, dx3, p)
print(f"  {' -> '.join(t)}; on p = 1 + 2t + 5t^2 both sides give {poly(w1, 't')} and {poly(w2, 't')}")
nW = [w for d in range(4) for w in irreducible(W, "xd", d)]
rW = rank([{(m, k): a for m in range(4) for k, a in act(opsW, {w: 1}, {m: 1}).items()} for w in nW])
print(f"  rank of the {len(nW)} irreducible words x^i d^j as operators on Q[t]: {rW}")
Q = [("yx", {"xy": 2})]
system("quantum plane, q = 2", "xy", Q, 3)
q = nf({"yyxxx": 1}, Q, "xy")
opsQ = {"x": lambda k: [(k + 1, 1)], "y": lambda k: [(k, 2 ** k)]}     # y: p(t) -> p(2t)
q1, q2 = act(opsQ, {"yyxxx": 1}, {0: 1, 1: 1}), act(opsQ, q, {0: 1, 1: 1})
print(f"  y^2x^3 -> {show(q, 'xy')}; on 1 + t both give {poly(q1, 't')} and {poly(q2, 't')}")
_, _, cE = system("x^2 = y^2 = 0", "xy", [("xx", {}), ("yy", {})], 4)
S = [("aa", {"": 1}), ("bb", {"": 1}), ("bab", {"aba": 1})]
ambS, okS, cS = system("S_3, a < b", "ab", S, 4)
perm = {"a": (1, 0, 2), "b": (0, 2, 1)}
def mul(w, g=(0, 1, 2)): return mul(w[1:], tuple(perm[w[0]][i] for i in g)) if w else g
group = {(0, 1, 2)}                          # closure: multiply until nothing new
while len(new := group | {tuple(h[i] for i in g) for g in group for h in perm.values()}) > len(group): group = new
nS = [w for d in range(5) for w in irreducible(S, "ab", d)]
print(f"  irreducible words {', '.join(show({w: 1}, 'ab') for w in nS)}; distinct permutations {len({mul(w) for w in nS})}; group generated by (12), (23): {len(group)}")
C = [("yx", {"xy": 1}), ("yxx", {"xxy": 1})]  # a second, redundant rule whose leading word contains yx
ambC, okC, cC = system("inclusion, x < y", "xy", C, 3)
print("  " + "; ".join(e[1] for e in resolve(C, "xy", ambC[0])))
B = [("yx", {"xy": 1, "z": 1}), ("zy", {"yz": 1})]
_, okB, _ = system("mistake 1, zx -> xz dropped", "xyz", B, 3)
(bl, _), (br, _) = resolve(B, "xyz", ambiguities(B)[0])
bad = sum(nf({w: 1}, B, "xyz") != nf({w: 1}, B, "xyz", right=True) for d in range(4) for w in words("xyz", d))
print(f"  zyx ends at {show(bl, 'xyz')} one way and {show(br, 'xyz')} the other; words of length <= 3 where the strategies disagree: {bad}")
L, w = [("x", {"yx": 1})], {"x": 1}         # x > yx if words compare letter by letter
for _ in range(10): w = step(w, L, "yx")
print(f"mistake 2, dictionary order alone (x > yx), rule x -> yx: after 10 steps {show(w, 'yx')}, still reducible: {yn(step(w, L, 'yx') is not None)}")
nC = [w for d in range(5) for w in irreducible([("xx", {}), ("yy", {}), ("yx", {"xy": 1})], "xy", d)]   # commuting: yx -> xy
print(f"mistake 3, x^2 = y^2 = 0 with x, y commuting: basis {', '.join(show({w: 1}, 'xy') for w in nC)} = {len(nC)} elements; as words up to degree 4: {sum(cE)}")
assert l == r == {"xyz": 1, "zz": 1} and s1 == s2 and q1 == q2                # rewriting against operators
assert rH == len(normal) == sum((d + 1) * (d + 2) // 2 for d in range(4)) and agree
assert dx3 == {"xxxd": 1, "xx": 3} and w1 == w2 and rW == len(nW) == 10
assert len(nS) == len({mul(w) for w in nS}) == len(group) == 6 and okS and [x[0] for x in ambS] == ["aaa", "bbb", "bbab", "babb", "babab"]
assert okC and ambC == [("yxx", 0, 1, 0, 0)] and cC == [1, 2, 3, 4]            # one inclusion, and it resolves
assert bl != br and not okB and bad > 0 and w == {"y" * 10 + "x": 1} and len(nC) == 4 < sum(cE) == 9
print("ALL CHECKS PASS")

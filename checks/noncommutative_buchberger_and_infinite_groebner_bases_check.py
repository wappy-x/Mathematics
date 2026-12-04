# Completing a noncommutative Groebner basis -- the check behind the card.
# Standard library only.  A word is a string; a rule (l, r) rewrites l to r.
# Words are compared by length, then in dictionary order with the letter
# order given (a < b, or a < b < c).  Nothing imported knows a basis.
from itertools import product

def key(w, abc): return (len(w), [abc.index(ch) for ch in w])

def yn(claim): return "yes" if claim else "no"

def reduce(w, rules):                    # rewrite the leftmost match until none is left
    hit = True
    while hit:
        hit = False
        for l, r in rules:
            i = w.find(l)
            if i >= 0:
                w, hit = w[:i] + r + w[i + len(l):], True
                break
    return w

def overlaps(rules, cap):                # every ambiguity: a word that two rules both start on
    for (l1, r1), (l2, r2) in product(rules, repeat=2):
        for k in range(1, min(len(l1), len(l2))):
            if l1[-k:] == l2[:k] and len(l1) + len(l2) - k <= cap:
                yield l1 + l2[k:], r1 + l2[k:], l1[:-k] + r2
        if l1 != l2 and l2 in l1:
            i = l1.find(l2)
            yield l1, r1, l1[:i] + r2 + l1[i + len(l2):]

def complete(eqs, abc, cap):             # Buchberger-Mora completion, rules up to length cap
    rules, todo = [], list(eqs)
    while todo:
        for u, v in todo:
            u, v = reduce(u, rules), reduce(v, rules)
            if u == v: continue
            l, r = (u, v) if key(u, abc) > key(v, abc) else (v, u)
            if len(l) > cap: continue
            todo += [p for p in rules if l in p[0]]          # a swallowed rule goes back in
            rules = [p for p in rules if l not in p[0]] + [(l, r)]
            rules = [(a, reduce(b, [p for p in rules if p[0] != a])) for a, b in rules]
        todo = [(x, y) for w, x, y in overlaps(rules, cap) if reduce(x, rules) != reduce(y, rules)]
    return sorted(rules, key=lambda p: key(p[0], abc))

def avoiding(lhs, letters, n, weight=None):   # words of weight n containing no left side
    weight = weight or {ch: 1 for ch in letters}
    out, grow = 0, [""]
    while grow:
        w = grow.pop()
        s = sum(weight[ch] for ch in w)
        if s == n: out += 1
        elif s < n:
            grow += [w + ch for ch in letters if not any((w + ch).endswith(l) for l in lhs)]
    return out

def classes(n):                          # road two: brute force, swapping aba <-> bab anywhere
    words = ["".join(t) for t in product("ab", repeat=n)]
    parent = {w: w for w in words}
    def find(w):
        while parent[w] != w: w = parent[w]
        return w
    for w in words:
        for i in range(n - 2):
            if w[i:i + 3] in ("aba", "bab"):
                x, y = find(w), find(w[:i] + ("bab" if w[i] == "a" else "aba") + w[i + 3:])
                parent[max(x, y)] = min(x, y)
    return {w: find(w) for w in words}  # each class is labelled by its least word

L = 12
R = complete([("bab", "aba")], "ab", L)
least, normal = {}, {"": True}
for n in range(1, L + 1):
    c = classes(n); least.update(c); normal.update({w: c[w] == w for w in c})
obstruct = sorted(((w, least[w]) for w in least if not normal[w] and normal[w[1:]] and normal[w[:-1]]),
                  key=lambda p: key(p[0], "ab"))
family = [("bab", "aba")] + [("b" + "a" * n + "ba", "abaa" + "b" * (n - 1)) for n in range(2, L - 2)]
w0, x0, y0 = next(overlaps([("bab", "aba")], 5))         # the one self-overlap of bab
print(f"self-overlap {w0}: (bab)ab -> {x0}, ba(bab) -> {y0}")
print(f"they differ, so add the rule {R[1][0]} -> {R[1][1]}")
w1, x1, y1 = next(o for o in overlaps(R[:2], 6) if o[0] != w0)      # the next overlap: baaba and bab share ba
print(f"next overlap {w1}: (baaba)b -> {x1}, baa(bab) -> {y1}; both normal, so add the rule {R[2][0]} -> {R[2][1]}")
assert {x1, y1} == set(R[2]) and reduce(x1, R[:2]) == x1 and reduce(y1, R[:2]) == y1
print(f"completion up to length {L}: {len(R)} rules")
for l, r in R: print(f"  {l} -> {r}")
print(f"rules = least words above normal words, found by brute force: {yn(R == obstruct)}")
print(f"rules = b a^n b a -> a b a a b^(n-1) for n = 2..{L - 3}: {yn(R == family)}")
for n in range(2, L - 2):
    w = "b" + "a" * n + "ba"
    assert least[w] == least["bb" + "a" + "b" * n] and len({least["a" * (n - k) + "ba" + "b" * k] for k in range(n + 1)}) == 1
counts = [1] + [len(set(classes(n).values())) for n in range(1, L + 1)]
normal_counts = [avoiding([l for l, _ in R], "ab", n) for n in range(L + 1)]
rec = [1, 2, 4]
while len(rec) <= L: rec.append(2 * rec[-1] - rec[-3])
print("normal words by length 0..12:", " ".join(map(str, normal_counts)))
print(f"classes by brute force equal them: {yn(counts == normal_counts)}; d(l) = 2d(l-1) - d(l-3): {yn(rec == normal_counts)}")
print(f"growth ratio d(12)/d(11) = {normal_counts[12] / normal_counts[11]:.4f}; golden ratio {(1 + 5 ** 0.5) / 2:.4f}")
comm = sum(1 for i in range(L + 1) if not (i >= 1 and L - i >= 2))   # a^i b^j not divisible by a b^2, the leading term
print(f"length 12: free words {2 ** L}, braid normal words {normal_counts[L]}, commuting a, b: {comm}")
C = complete([("bab", "aba"), ("ab", "c")], "abc", 14)
print(f"add c = ab, order a < b < c: {len(C)} rules, complete:", ", ".join(f"{l} -> {r}" for l, r in C))
wC = [avoiding([l for l, _ in C], "abc", n, {"a": 1, "b": 1, "c": 2}) for n in range(L + 1)]
print(f"normal words in a, b, c with c counted twice, lengths 0..12 equal the above: {yn(wC == normal_counts)}")
verts = [x + y for x, y in product("abc", repeat=2) if not any(l in x + y for l, _ in C)]
edge = {v: [v[1] + z for z in "abc" if v[1] + z in verts and not any(l in v + z for l, _ in C)] for v in verts}
def reach(s):
    seen, st = {s}, [s]
    while st: st += [u for u in edge[st.pop()] if u not in seen and not seen.add(u)]
    return seen
loops = [v for v in verts if v in edge[v]]
print(f"Ufnarovski graph of the finite system: {len(verts)} vertices, loops at {' '.join(loops)};"
      f" aa and bb reach each other: {yn('bb' in reach('aa') and 'aa' in reach('bb'))}")
print(f"Weyl algebra rule dx -> xd + 1: overlaps of dx with itself {len(list(overlaps([('dx', 'xd')], 9)))}")
print(f"membership: baaba - abaab reduces to {'0' if reduce('baaba', R) == reduce('abaab', R) else 'nonzero'}; "
      f"ab - ba reduces to {reduce('ab', R)} - {reduce('ba', R)}, not 0")
print(f"mistake 1, stop after bab -> aba: {avoiding(['bab'], 'ab', L)} normal words at length 12, not {normal_counts[L]}")
R8 = complete([("bab", "aba")], "ab", 8)
print(f"mistake 2, stop at length 8 ({len(R8)} rules): {avoiding([l for l, _ in R8], 'ab', L)} at length 12")
print(f"mistake 3, let a, b commute: a^2 b - a b^2 is its own basis, {comm} monomials at length 12")
Cb = complete([("bab", "aba"), ("ab", "c")], "acb", 14)
print(f"mistake 4, add c = ab but order a < c < b: {len(Cb)} rules up to length 14, last {Cb[-1][0]} -> {Cb[-1][1]}")
assert R == obstruct and R == family and len(R) == 9                     # three roads to the basis
assert counts == normal_counts == rec == wC                               # four roads to the counts
assert len(C) == 4 and not any(reduce(x, C) != reduce(y, C) for _, x, y in overlaps(C, 99))
assert reduce("ab", R) != reduce("ba", R) and len(Cb) > len(C)
print("ALL CHECKS PASS")

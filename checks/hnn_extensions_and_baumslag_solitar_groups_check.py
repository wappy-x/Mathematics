# HNN extensions and Baumslag-Solitar groups -- the check behind the card.  Standard library only.
# A word is a string: a, t are the letters and A, T their undos (a^-1, t^-1).
# Road 1: Britton's pinch rule, pure symbol pushing.  Road 2: BS(1, 2) as maps x -> 2^k x + b.
from fractions import Fraction
from itertools import permutations

INV = {"a": "A", "A": "a", "t": "T", "T": "t"}

def britton(word, m, n, test=True):  # BS(m, n) = <a, t | t a^m t^-1 = a^n>; a-powers, t-signs
    ks, es = [0], []            # the word is a^ks[0] t^es[0] a^ks[1] ... t^es[-1] a^ks[-1]
    for c in word:
        if c in "aA":
            ks[-1] += 1 if c == "a" else -1
            continue
        e, k = (1 if c == "t" else -1), ks[-1]
        if es and es[-1] == -e:             # t a^k T or T a^k t: a pinch if k sits in the subgroup
            d, r = (m, n) if es[-1] == 1 else (n, m)
            if k % d == 0 or not test:      # test=False: the careless version
                es.pop(); ks.pop()
                ks[-1] += k // d * r
                continue
        es.append(e); ks.append(0)
    return ks, es

def trivial_b(word, m=1, n=2, test=True):
    return britton(word, m, n, test) == ([0], [])

LET = {"a": (0, Fraction(1)), "A": (0, Fraction(-1)), "t": (1, Fraction(0)), "T": (-1, Fraction(0))}

def affine(word):               # (k, b) means x -> 2^k x + b; letters compose like functions
    k, b = 0, Fraction(0)
    for c in word:
        k2, b2 = LET[c]
        k, b = k + k2, Fraction(2) ** k * b2 + b
    return k, b

def show(f):
    k, b = f
    q = str(b.numerator) if b.denominator == 1 else f"{b.numerator}/{b.denominator}"
    return f"2^{k} x + {q}"

def nf_map(p, m, q):            # the normal form t^-p a^m t^q as a map, by formula
    return q - p, Fraction(m, 2 ** p)

print("BS(1,2): a(x) = x + 1, t(x) = 2x")
print("t a t^-1      ->", show(affine("taT")))
print("a a           ->", show(affine("aa")))
print("t^-1 a t      ->", show(affine("Tat")))
assert affine("taT") == affine("aa") and affine("Tat") == (0, Fraction(1, 2))
x = Fraction(5)
for c in reversed("taT"):
    x = 2 * x if c == "t" else x / 2 if c == "T" else x + 1
    print(f"  x = 5 after {c}: {x}")
w1 = "TataTAtA"                 # the commutator of t^-1 a t with a
print("w1 = T a t a T A t A, britton ->", britton(w1, 1, 2), " map ->", show(affine(w1)))
assert trivial_b(w1) and affine(w1) == (0, 0)
nf = "TTT" + "aaa" + "ttttt"
print("t^-3 a^3 t^5  ->", show(affine(nf)), " formula ->", show(nf_map(3, 3, 5)), " letters", len(nf))
assert affine(nf) == nf_map(3, 3, 5) == (2, Fraction(3, 8))
w10 = "t" * 10 + "a" + "T" * 10
print("t^10 a t^-10  ->", show(affine(w10)), " britton ->", britton(w10, 1, 2), " letters", len(w10))
assert britton(w10, 1, 2) == ([1024], []) and affine(w10) == (0, 1024)

print("reduced words: length, count, trivial by Britton, by maps; called trivial by exponent sums, careless pinch")
words, tot, count = [""], [0, 0, 0, 0], 0
for L in range(1, 11):
    words = [w + c for w in words for c in "aAtT" if not (w and w[-1] == INV[c])]
    nb = sum(trivial_b(w) for w in words)
    na = sum(affine(w) == (0, 0) for w in words)
    ns = sum(w.count("a") == w.count("A") and w.count("t") == w.count("T") for w in words)
    nc = sum(trivial_b(w, test=False) for w in words)
    assert nb == na                         # road 1 against road 2, length by length
    assert len(words) == 4 * 3 ** (L - 1)   # 4 first letters, then 3 that do not cancel
    tot, count = [tot[0] + nb, tot[1] + na, tot[2] + ns, tot[3] + nc], count + len(words)
    print(f"  {L:2d} {len(words):6d} {nb:4d} {na:4d} {ns:5d} {nc:4d}")
print("totals, lengths 1 to 10:", tot, "among", count, "reduced words")
assert tot[0] == tot[1] > 0 and tot[2] > tot[0] and tot[3] > tot[0]

print("BS(2,3) = <a, t | t a^2 t^-1 = a^3>; psi: a -> a^2, t -> t")
psi = lambda w: w.replace("a", "aa").replace("A", "AA")
w2 = "taTatATA"                  # the commutator of t a t^-1 with a
print("w2 = t a T a t A T A, britton ->", britton(w2, 2, 3))
print("psi(w2), britton ->", britton(psi(w2), 2, 3))
print("psi(t a T A), britton ->", britton(psi("taTA"), 2, 3))
assert britton(w2, 2, 3)[1] == [1, -1, 1, -1]        # four t-letters left, no pinch: w2 is not 1
assert britton(psi(w2), 2, 3) == ([0], [])           # but psi kills it
assert britton(psi("taTA"), 2, 3) == ([1], [])      # a is hit, so psi is onto
assert britton("taaT", 2, 3) == britton("aaa", 2, 3) == ([3], [])  # the relation itself

def ev(word, a, t):             # evaluate in S5: permutations as tuples, composed like functions
    out = tuple(range(5))
    for c in word:
        p = {"a": a, "t": t}[c.lower()]
        if c.isupper():
            p = tuple(sorted(range(5), key=lambda i: p[i]))
        out = tuple(out[p[i]] for i in range(5))
    return out

S5, e = list(permutations(range(5))), tuple(range(5))
pairs = [(a, t) for a in S5 for t in S5 if ev("taaT", a, t) == ev("aaa", a, t)]
seen = sum(ev(w2, a, t) != e for a, t in pairs)
five = sum(1 for a in S5 if a != e and ev("aaaaa", a, e) == e)
print(f"S5: {len(S5) ** 2} pairs (a, t) searched; obeying the relation {len(pairs)}, five-cycles {five}, pairs where w2 is not 1: {seen}")
assert len(pairs) == 120 + five * 5 and five == 24 and seen == 0
print("ALL CHECKS PASS")

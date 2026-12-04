# Completing a noncommutative Groebner basis: the Buchberger-Mora procedure, which can run forever, so that aba = bab in two letters needs infinitely many rules under the degree-lexicographic order

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Ring Constructions](../README.md#s13) → Completing a noncommutative Groebner basis

---

## General Overview

Take three strings hanging side by side. Let a mean "cross string 1 over string 2" and b mean "cross string 2 over string 3". Any braid made only of such crossings is a word in a and b, read left to right. Two different words can give the same braid: crossing a, b, a ends in the same place as b, a, b. That one rule, aba = bab, is Artin's braid relation.

To decide whether two words are the same braid, turn the rule into a one-way rewrite, bab → aba, and push every word down as far as it goes. The trouble is a word such as babab. It contains bab twice, overlapping in the middle letter. Rewrite the left copy and get abaab. Rewrite the right copy and get baaba. Neither contains bab, so the rulebook gives two different "final" answers for one braid.

The repair is the Buchberger-Mora procedure, also called noncommutative Knuth-Bendix completion. It adds the disagreement as a new rule, baaba → abaab, and looks for new overlaps. For aba = bab it never stops. It produces one rule for every n ≥ 2, $`b\,a^n\,b\,a \to a\,b\,a\,a\,b^{n-1}`$. Run to words of length 12, the rulebook has 9 rules and is still growing. Add a third letter c for ab, and four rules finish the job.

**Completion adds the unresolved overlaps of a set of rewriting rules as new rules; done fairly, it reaches a Groebner basis in the limit, but in a free algebra the limit can be infinite, as it is for aba = bab, and no algorithm decides membership in every two-sided ideal.**

**What kind of fact this is:** a method with theorems. That completion keeps the ideal and reaches a Groebner basis in the limit, and that aba = bab needs infinitely many rules under this order, are proved on this card in Why it works. That no order gives a finite system on a and b alone (Kapur and Narendran), the claim that the family below is the whole basis (checked to length 12), the growth and resolution theorems (Ufnarovski, Anick), and the undecidability of membership (Post's theorem, found independently by Markov) are stated with their sources.

### The picture: the completion loop on babab

```mermaid
flowchart TB
    R["rules so far<br/>bab → aba"] --> O["find an overlap<br/>bab and bab share the middle b: babab"]
    O --> T["rewrite it both ways<br/>(bab)ab → abaab, ba(bab) → baaba"]
    T --> Q{"same normal form?"}
    Q -->|"yes"| R
    Q -->|"no: orient, larger to smaller"| N["new rule<br/>baaba → abaab"]
    N --> R
```

Each new rule brings new overlaps. Here the loop never runs out of them.

---

## The formula

Notation from earlier cards, in one line each. The field is $`k = \mathbb{Q}`$, the fractions. The **free algebra** $`k\langle a, b\rangle`$ is all finite sums of words in a and b with coefficients in k, multiplied by joining words end to end, so $`ab \ne ba`$ ([Gelfand-Kirillov dimension](../12-Noncommutative%20Rings/13-gelfand-kirillov-dimension.md)). The **two-sided ideal** $`I = (bab - aba)`$ is every sum of terms $`p\,(bab - aba)\,q`$, with p and q in the free algebra. A **rule** $`l \to r`$ says "replace the subword l by r". A word containing no left side is **normal**.

The **order** is degree-lexicographic (deglex) with $`a < b`$: a shorter word is smaller, and words of equal length compare letter by letter, as in a dictionary. So $`aba < bab`$, and the relation becomes the rule $`bab \to aba`$. Every rule runs from larger to smaller, so rewriting always stops.

An **overlap** (also called an ambiguity) is a word that two rules can both start on. Split the left sides so the end of one matches the start of the other:

```math
l_1 = u\,v, \quad l_2 = v\,w, \quad v \ne \text{empty} \;\Longrightarrow\; u\,v\,w \to r_1\,w \;\text{ and }\; u\,v\,w \to u\,r_2
```

**Read it aloud:** when the tail of one left side is the head of another, the joined word can be rewritten two ways, and completion compares the two results.

The completion step reduces $`r_1 w`$ and $`u\, r_2`$ to normal form. If they differ, the larger becomes the left side of a new rule. For aba = bab, with u = ba, v = b, w = ab, the overlap is babab. The two sides are abaab and baaba, and the new rule is baaba → abaab.

Continued forever, the procedure gives the infinite family below. Step 4 proves that every rule in it is needed; that no other rule appears is checked by brute force up to length 12, not proved here.

```math
G_\infty = \{\, bab \to aba \,\} \cup \{\, b\,a^n\,b\,a \to a\,b\,a\,a\,b^{n-1} : n \ge 2 \,\}
```

**Read it aloud:** the full rulebook is bab goes to aba, plus, for every n from 2 up, b, then n a's, then b, a, goes to a, b, a, a, then n − 1 b's.

Counting normal words of each length gives the **Hilbert series** (the generating function of those counts):

```math
H(t) = \sum_{\ell \ge 0} d(\ell)\, t^\ell = \frac{1}{1 - 2t + t^3} = 1 + 2t + 4t^2 + 7t^3 + 12t^4 + \dots
```

**Read it aloud:** the number of distinct braids of length $`\ell`$ is the coefficient of t to the $`\ell`$ in one over one minus 2t plus t cubed.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`k\langle a, b\rangle`$ | free algebra: sums of words, letters do not commute | words in the crossings a, b | more letters, faster growth |
| $`a, b, c`$ | generators; c is an added name for ab | crossings 1-2, 2-3; c = ab | — |
| $`I`$ | two-sided ideal of the relation | $`(bab - aba)`$ | more relations, fewer normal words |
| $`l \to r`$ | a rule: left side larger than right side | $`bab \to aba`$ | — |
| $`<`$ | deglex: length first, then dictionary order | $`aba < bab`$, $`a < b`$ | another order, another basis |
| $`u, v, w`$ | pieces of an overlap; v is shared | ba, b, ab in babab | — |
| $`r_1 w`$, $`u\, r_2`$ | the two rewrites of the overlap | abaab and baaba | — |
| $`G_L`$, $`G_\infty`$ | rules with left side of length at most L; all rules | 9 rules for L = 12; infinitely many | L up by 1, one rule more |
| $`n`$ | number of a's in the middle of a family rule | 2 to 9 when L = 12 | a longer rule |
| $`d(\ell)`$; $`\ell`$ | normal words of length $`\ell`$: distinct braids; a word length | d(12) = 609 | about 1.618 times more per letter |
| $`H(t)`$ | Hilbert series: the counts as one function | $`1/(1 - 2t + t^3)`$ | — |
| $`t`$ | the counting variable of the series | a formal symbol | — |

### When it holds

- **An order that is a well-order and respects joining words.** Deglex qualifies: no endless descending chain, and $`u < v`$ gives $`puq < pvq`$. Without it, rewriting can loop and "normal form" means nothing.
- **Fairness: every overlap is processed eventually.** Skip the babab overlap and the rulebook stays $`bab \to aba`$ alone. It then counts 1081 "different" braids of length 12 instead of 609.
- **No promise of stopping.** Commutative Buchberger stops by Dickson's lemma. Words have no such lemma: $`b a^n b a`$ for $`n \ge 2`$ is an infinite list in which no word sits inside another.
- **A finite stopping length is exact only for length-preserving relations.** Both sides of aba = bab have length 3, so the rules up to length L settle every word up to length L. The relation ab = c shortens words, and there only the full limit is guaranteed.
- **The field.** All coefficients here are ±1, so the work is string rewriting. With general coefficients the steps divide by leading coefficients, which needs a field.

---

## Why it works

### Step 0: overlaps are the only place two rewrites can disagree

Two rewrites inside one word either touch disjoint subwords or overlap. Disjoint rewrites can be done in either order with the same result. So a word can have two normal forms only through an overlap (or one left side inside another). This is Bergman's diamond lemma, proved on [Noncommutative Groebner bases and Bergman's diamond lemma](06-noncommutative-groebner-bases-and-the-diamond-lemma.md): if every overlap rewrites to one common word, every word has one normal form, and the rules are a **Groebner basis** of the ideal.

[The Weyl algebra](02-weyl-algebras-and-differential-operators.md), the shelf's house example, has the one rule $`dx \to xd + 1`$. The tail x of dx is not its head d, so dx has no overlap with itself, the code counts 0 overlaps, and one rule is already a basis. The braid rule bab does overlap itself, in the letter b.

### Step 1: each new rule lies in the ideal

Both rewrites of an overlap equal the overlap word modulo I. So their difference, $`baaba - abaab`$, lies in I. Adding it as a rule never changes the ideal. Only the list of rules grows, as in [Grobner bases](../01-Polynomial%20Systems/03-grobner-bases-and-buchberger.md), where each new polynomial is a remainder of an S-polynomial.

### Step 2: in the limit, a Groebner basis

Both sides of bab = aba have three letters, so every rewrite keeps a word's length. An overlap of length at most L involves only rules of length at most L. There are finitely many such words. So after finitely many rounds, all overlaps of length at most L are resolved, and the rules $`G_L`$ never change again below length L. The union $`G_\infty`$ of all the $`G_L`$ resolves every overlap, and Step 0 makes it a Groebner basis.

Without length-preserving relations the argument uses fairness instead. Every overlap of two rules in the limit involves two rules present at some finite stage. A fair procedure processes it at a later stage, and that resolution persists. This is Mora's theorem: a fair completion converges to a Groebner basis, finite or not.

### Step 3: the babab overlap and the first new rule

The rule $`bab \to aba`$ overlaps itself in babab. Rewriting the left copy gives abaab. Rewriting the right copy gives baaba. Neither contains bab, so both are normal under the old rules. They differ, and baaba is the larger (it starts with b), so the new rule is $`baaba \to abaab`$.

### Step 4: the family never ends

One identity drives the whole family. From $`aba = bab`$, induction on n gives

```math
a^n\,b\,a = b\,a\,b^n \quad (n \ge 1)
```

**Read it aloud:** n a's, then b, then a, is the same braid as b, a, then n b's.

So $`b a^n b a = b\,b\,a\,b^n`$, and also $`a b a a b^{n-1} = (bab)\,a\,b^{n-1} = b\,(bab)\,b^{n-1} = b\,b\,a\,b^n`$. The two words of each family rule are one braid.

Each $`b a^n b a`$ must appear as a left side, for every $`n \ge 2`$. The word itself is not normal, since the smaller word $`abaab^{n-1}`$ is the same braid. But both of its pieces one letter shorter are normal, so no shorter rule can reach it. A Groebner basis must reach every non-normal word, so it needs a rule with exactly this left side. That gives infinitely many rules.

<details>
<summary>Detailed proof: the pieces of b a^n b a are normal</summary>

A rewrite in either direction swaps aba and bab, so the words equal to a given word are those reached by such swaps. For a length-preserving relation, a word is normal exactly when it is the smallest word in that set.

The piece $`b a^n b`$, with $`n \ge 2`$, contains neither aba nor bab, so no swap applies. It is alone in its set and so normal.

The piece $`a^n b a`$ has one swap, at its end: $`a^{n-1}(aba) \to a^{n-1}(bab) = a^{n-1} b a b`$. In general the words $`a^{n-k}\, b\, a\, b^k`$, for k from 0 to n, contain aba only at the a before the b and bab only at the single a between two b's. Each swap moves k by one. So these n + 1 words are the whole set. The smallest starts with the most a's: $`a^n b a`$ itself, which is therefore normal.

Finally, $`b a^n b a`$ is not normal, since $`abaab^{n-1}`$ is the same braid and smaller. A word that is not normal, all of whose shorter pieces are normal, must be a left side in every Groebner basis for this order. The code confirms these sets by brute force up to length 12.

</details>

### Step 5: why commutative Buchberger stops and this does not

In $`k[a, b]`$, where letters commute, the relation reads $`a^2 b - a b^2`$. One polynomial is its own Groebner basis, and Buchberger stops at once. In general it stops because of Dickson's lemma: a strictly growing chain of monomial ideals ends ([Grobner bases](../01-Polynomial%20Systems/03-grobner-bases-and-buchberger.md)).

For words, the analogue fails. The left sides $`b a^n b a`$ form an infinite list of new leading words, none a subword of another. So completion can add rules forever, and here it does. Kapur and Narendran proved more. The monoid with aba = bab (words in a and b with that relation imposed) has no finite complete rewriting system on a and b under any order: no finite rulebook gives every word one normal form.

### Step 6: one extra letter makes it finite

Add c with the relation ab = c and order $`a < b < c`$, again length first. Completion stops with four rules:

```math
ab \to c, \qquad ca \to bc, \qquad bcb \to cc, \qquad ccb \to acc
```

**Read it aloud:** ab becomes c, ca becomes bc, bcb becomes cc, and ccb becomes acc.

Each is a true equation of braids: for example $`ca = aba = bab = bc`$. The code checks every overlap of the four rules and finds that all of them resolve. Count c as two letters, its length as a braid, and the normal words of each weight are again 1, 2, 4, 7, …, 609. The order still matters: with $`a < c < b`$, completion runs away again, to 16 rules by length 14.

### Step 7: counting normal words gives the growth

A normal word is one that avoids bab and every $`b a^n b a`$; brute force confirms that these are all the left sides up to length 12. A small machine with five states reads such words letter by letter. It remembers only what the last b began.

```mermaid
flowchart LR
    E["E: no b yet"] -->|"a"| E
    E -->|"b"| B0["B0: ends in b"]
    B0 -->|"b"| B0
    B0 -->|"a"| B1["B1: ends in ba"]
    B1 -->|"a"| B2["B2: ends in b a^m, m ≥ 2"]
    B2 -->|"a"| B2
    B2 -->|"b"| L["L: ends in b a^m b, m ≥ 2"]
    L -->|"b"| B0
```

Missing arrows are forbidden: b after ba makes bab, and a after $`b a^m b`$ starts $`b a^m b a`$. Counting paths of length $`\ell`$ gives $`d(\ell)`$. The series is $`1/(1 - 2t + t^3)`$, so $`d(\ell) = 2d(\ell-1) - d(\ell-3)`$.

<details>
<summary>Detailed derivation: the series from the machine</summary>

Let E, X, Y, Z, W be the series counting words that end in states E, B0, B1, B2 and L. Reading the arrows backwards:

$`\displaystyle E = \frac{1}{1 - t}, \qquad X = t\,(E + X + W), \qquad Y = t\,X, \qquad Z = t\,(Y + Z), \qquad W = t\,Z.`$

So $`Z = t^2 X/(1 - t)`$ and $`W = t^3 X/(1 - t)`$. Substituting,

$`\displaystyle X = \frac{t}{(1 - t)^2 - t^4} = \frac{t}{(1 - t - t^2)(1 - t + t^2)}.`$

The total is $`E + X\,(1 + t^3)/(1 - t)`$, and $`1 + t^3 = (1 + t)(1 - t + t^2)`$ cancels the second factor:

$`\displaystyle H(t) = \frac{1}{1 - t} + \frac{t\,(1 + t)}{(1 - t)(1 - t - t^2)} = \frac{1}{(1 - t)(1 - t - t^2)} = \frac{1}{1 - 2t + t^3}.`$

</details>

The root of $`1 - t - t^2`$ nearest 0 is $`1/\varphi`$, where $`\varphi = 1.6180`$ is the golden ratio. So $`d(\ell)`$ grows like $`\varphi^\ell`$: the code finds $`d(12)/d(11) = 1.6197`$. Exponential growth means the [Gelfand-Kirillov dimension](../12-Noncommutative%20Rings/13-gelfand-kirillov-dimension.md) is infinite, against 2 for the Weyl algebra.

Two theorems, stated here without proof, read structure off the leading words.

- **Ufnarovski's graph.** For a finite set of leading words of length at most m, make a vertex for each normal word of length m − 1, and an arrow $`xs \to sy`$ when $`xsy`$ is normal. Normal words are paths. Growth is polynomial when no two different cycles share a vertex, and exponential otherwise. For the four-rule system the graph has 7 vertices with loops at aa, bb and cc, and aa and bb reach each other: exponential, as counted.
- **Anick's resolution.** The overlaps of leading words, and overlaps of overlaps, called chains, index a free resolution of k (a chain of free modules recording relations, relations among them, and so on). A finite basis gives finitely many chains of each length. The infinite basis on a and b gives infinitely many already at the second step.

### Step 8: membership is undecidable in general

For a binomial ideal such as $`(bab - aba)`$, a difference $`u - v`$ of words lies in I exactly when u and v are the same element of the monoid (the set of words with the relations imposed). In 1947 Markov and Post each built a finitely presented monoid whose word problem (deciding whether two words are equal) no algorithm solves. Its binomials generate a two-sided ideal of a free algebra whose membership no algorithm decides. So no completion procedure stops on every input. The proof runs through the halting problem, on the later card Universal machines.

The braid example is not of that kind. Its infinite basis has a pattern a program can test, so membership is decidable here: $`baaba - abaab`$ reduces to 0 and lies in I, while $`ab - ba`$ is already normal and does not.

---

## Worked numbers, by hand

Order deglex, $`a < b`$, over $`\mathbb{Q}`$.

| Step | Arithmetic | Value |
| --- | --- | --- |
| orient | $`aba < bab`$ in dictionary order | rule $`bab \to aba`$ |
| overlap | bab ends in b, bab starts with b | babab |
| rewrite left copy | (bab)ab → aba·ab | abaab |
| rewrite right copy | ba(bab) → ba·aba | baaba |
| compare | both normal, baaba starts with b | new rule $`baaba \to abaab`$ |
| next overlap | baabab: (baaba)b → abaabb, baa(bab) → baaaba, both normal | $`baaaba \to abaabb`$ |
| complete to length 12 | rules bab and n = 2 to 9 | **9 rules** |
| count normal words | $`d(\ell) = 2d(\ell-1) - d(\ell-3)`$ from 1, 2, 4 | 7, 12, 20, 33, 54, 88, 143, 232, 376, **609** |
| add c = ab, $`a < b < c`$ | all overlaps resolve | **4 rules** |

There are 609 different positive braids of 12 crossings on three strings, and the infinite rulebook names each one by its smallest word.

Compared at length 12, the three ways of treating the letters give very different counts:

```
free words, nothing equal     ######################################## 4096
braid normal words             ######                                    609
letters commute                #                                           3
```

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Stop after $`bab \to aba`$, skipping the babab overlap | 1081 normal words at length 12, not 609 | not fair: baaba and abaab both counted |
| Stop the completion at length 8 | 5 rules; 634 words at length 12 | rules of length 9 to 12 missing |
| Let a and b commute | $`a^2 b - a b^2`$ is its own basis; 3 monomials at length 12 | a different ring: $`k[a, b]`$, not braids |
| Add c = ab but order $`a < c < b`$ | 16 rules by length 14, ending $`b a^{11} c c \to c a c b^{11}`$ | the finite system depends on the order |

The code prints all four rows.

---

## Code, from first principles, and it actually runs

The code writes out rewriting, the overlap search and the completion loop, and runs the loop on aba = bab up to length 12. It reaches the rules by three roads: the completion itself; brute force, which sorts every word of length 1 to 12 into braids by swapping aba and bab and lists the smallest non-normal words; and the closed formula for the family. It reaches the counts 1, 2, …, 609 by four roads: words avoiding the rules, the brute-force classes, the recurrence, and the finite system in a, b, c with c weighted 2. It then prints the growth, the graph check, membership and every row of the breakage table.

### Python

```python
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
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
self-overlap babab: (bab)ab -> abaab, ba(bab) -> baaba
they differ, so add the rule baaba -> abaab
next overlap baabab: (baaba)b -> abaabb, baa(bab) -> baaaba; both normal, so add the rule baaaba -> abaabb
completion up to length 12: 9 rules
  bab -> aba
  baaba -> abaab
  baaaba -> abaabb
  baaaaba -> abaabbb
  baaaaaba -> abaabbbb
  baaaaaaba -> abaabbbbb
  baaaaaaaba -> abaabbbbbb
  baaaaaaaaba -> abaabbbbbbb
  baaaaaaaaaba -> abaabbbbbbbb
rules = least words above normal words, found by brute force: yes
rules = b a^n b a -> a b a a b^(n-1) for n = 2..9: yes
normal words by length 0..12: 1 2 4 7 12 20 33 54 88 143 232 376 609
classes by brute force equal them: yes; d(l) = 2d(l-1) - d(l-3): yes
growth ratio d(12)/d(11) = 1.6197; golden ratio 1.6180
length 12: free words 4096, braid normal words 609, commuting a, b: 3
add c = ab, order a < b < c: 4 rules, complete: ab -> c, ca -> bc, bcb -> cc, ccb -> acc
normal words in a, b, c with c counted twice, lengths 0..12 equal the above: yes
Ufnarovski graph of the finite system: 7 vertices, loops at aa bb cc; aa and bb reach each other: yes
Weyl algebra rule dx -> xd + 1: overlaps of dx with itself 0
membership: baaba - abaab reduces to 0; ab - ba reduces to ab - ba, not 0
mistake 1, stop after bab -> aba: 1081 normal words at length 12, not 609
mistake 2, stop at length 8 (5 rules): 634 at length 12
mistake 3, let a, b commute: a^2 b - a b^2 is its own basis, 3 monomials at length 12
mistake 4, add c = ab but order a < c < b: 16 rules up to length 14, last baaaaaaaaaaacc -> cacbbbbbbbbbbb
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Completing a noncommutative Groebner basis -- the same check as the Python,
// in Rust.  No crates.  A word is a String; a rule (l, r) rewrites l to r.
// Words are compared by length, then in dictionary order with the letter
// order given (a < b, or a < b < c).  Nothing imported knows a basis.
use std::collections::{BTreeSet, HashMap};
type Rule = (String, String);

fn key(w: &str, abc: &str) -> (usize, Vec<usize>) { (w.len(), w.chars().map(|ch| abc.find(ch).unwrap()).collect()) }
fn yn(claim: bool) -> &'static str { if claim { "yes" } else { "no" } }

fn reduce(w: &str, rules: &[Rule]) -> String {      // rewrite the leftmost match until none is left
    let mut w = w.to_string();
    'outer: loop {
        for (l, r) in rules {
            if let Some(i) = w.find(l.as_str()) { w = format!("{}{}{}", &w[..i], r, &w[i + l.len()..]); continue 'outer }
        }
        return w;
    }
}

fn overlaps(rules: &[Rule], cap: usize) -> Vec<(String, String, String)> {  // every ambiguity
    let mut out = Vec::new();
    for (l1, r1) in rules {
        for (l2, r2) in rules {
            for k in 1..l1.len().min(l2.len()) {
                if l1[l1.len() - k..] == l2[..k] && l1.len() + l2.len() - k <= cap {
                    out.push((format!("{}{}", l1, &l2[k..]), format!("{}{}", r1, &l2[k..]),
                              format!("{}{}", &l1[..l1.len() - k], r2)));
                }
            }
            if let (true, Some(i)) = (l1 != l2, l1.find(l2.as_str())) {
                out.push((l1.clone(), r1.clone(), format!("{}{}{}", &l1[..i], r2, &l1[i + l2.len()..])));
            }
        }
    }
    out
}

fn complete(eqs: &[(&str, &str)], abc: &str, cap: usize) -> Vec<Rule> {  // Buchberger-Mora completion
    let mut rules: Vec<Rule> = Vec::new();
    let mut todo: Vec<Rule> = eqs.iter().map(|(u, v)| (u.to_string(), v.to_string())).collect();
    while !todo.is_empty() {
        let mut i = 0;
        while i < todo.len() {
            let (u, v) = (reduce(&todo[i].0, &rules), reduce(&todo[i].1, &rules));
            i += 1;
            if u == v { continue }
            let (l, r) = if key(&u, abc) > key(&v, abc) { (u, v) } else { (v, u) };
            if l.len() > cap { continue }
            todo.extend(rules.iter().filter(|p| p.0.contains(l.as_str())).cloned());  // a swallowed rule goes back in
            rules.retain(|p| !p.0.contains(l.as_str()));
            rules.push((l, r));
            let snap = rules.clone();
            rules = snap.iter().map(|(a, b)| {
                let others: Vec<Rule> = snap.iter().filter(|p| &p.0 != a).cloned().collect();
                (a.clone(), reduce(b, &others))
            }).collect();
        }
        todo = overlaps(&rules, cap).into_iter().filter(|(_, x, y)| reduce(x, &rules) != reduce(y, &rules))
            .map(|(_, x, y)| (x, y)).collect();
    }
    rules.sort_by_key(|p| key(&p.0, abc));
    rules
}

fn avoiding(lhs: &[String], letters: &str, n: usize, weight: &dyn Fn(char) -> usize) -> usize {
    let (mut out, mut grow) = (0, vec![String::new()]);
    while let Some(w) = grow.pop() {
        let s: usize = w.chars().map(|ch| weight(ch)).sum();
        if s == n { out += 1 } else if s < n {
            for ch in letters.chars() {
                let x = format!("{}{}", w, ch);
                if !lhs.iter().any(|l| x.ends_with(l.as_str())) { grow.push(x) }
            }
        }
    }
    out
}

fn classes(n: usize) -> HashMap<String, String> {   // road two: brute force, swapping aba <-> bab
    let words: Vec<String> = (0..1usize << n).map(|m| (0..n).map(|i| if m >> (n - 1 - i) & 1 == 1 { 'b' } else { 'a' }).collect()).collect();
    let mut parent: HashMap<String, String> = words.iter().map(|w| (w.clone(), w.clone())).collect();
    fn find(p: &HashMap<String, String>, w: &str) -> String { let mut w = w.to_string(); while p[&w] != w { w = p[&w].clone() } w }
    for w in &words {
        for i in 0..n.saturating_sub(2) {
            let t = &w[i..i + 3];
            if t == "aba" || t == "bab" {
                let sw = if t == "aba" { "bab" } else { "aba" };
                let (x, y) = (find(&parent, w), find(&parent, &format!("{}{}{}", &w[..i], sw, &w[i + 3..])));
                let (lo, hi) = if x < y { (x, y) } else { (y, x) };
                parent.insert(hi, lo);
            }
        }
    }
    words.iter().map(|w| (w.clone(), find(&parent, w))).collect()
}

fn show(rules: &[Rule]) -> String { rules.iter().map(|(l, r)| format!("{} -> {}", l, r)).collect::<Vec<_>>().join(", ") }
fn lhs(rules: &[Rule]) -> Vec<String> { rules.iter().map(|p| p.0.clone()).collect() }

fn main() {
    const L: usize = 12;
    let one = |_: char| 1usize;
    let r_all = complete(&[("bab", "aba")], "ab", L);
    let (mut least, mut normal): (HashMap<String, String>, HashMap<String, bool>) = (HashMap::new(), HashMap::new());
    normal.insert(String::new(), true);
    for n in 1..=L {
        for (w, c) in classes(n) { normal.insert(w.clone(), c == w); least.insert(w, c); }
    }
    let mut obstruct: Vec<Rule> = least.iter().filter(|(w, _)| !normal[*w] && normal[&w[1..]] && normal[&w[..w.len() - 1]])
        .map(|(w, c)| (w.clone(), c.clone())).collect();
    obstruct.sort_by_key(|p| key(&p.0, "ab"));
    let mut family: Vec<Rule> = vec![("bab".into(), "aba".into())];
    for n in 2..L - 2 { family.push((format!("b{}ba", "a".repeat(n)), format!("abaa{}", "b".repeat(n - 1)))) }
    let (w0, x0, y0) = overlaps(&[("bab".into(), "aba".into())], 5).remove(0);   // the one self-overlap of bab
    println!("self-overlap {}: (bab)ab -> {}, ba(bab) -> {}", w0, x0, y0);
    println!("they differ, so add the rule {} -> {}", r_all[1].0, r_all[1].1);
    let (w1, x1, y1) = overlaps(&r_all[..2], 6).into_iter().find(|o| o.0 != w0).unwrap();   // the next overlap: baaba and bab share ba
    println!("next overlap {}: (baaba)b -> {}, baa(bab) -> {}; both normal, so add the rule {} -> {}", w1, x1, y1, r_all[2].0, r_all[2].1);
    println!("completion up to length {}: {} rules", L, r_all.len());
    for (l, r) in &r_all { println!("  {} -> {}", l, r) }
    println!("rules = least words above normal words, found by brute force: {}", yn(r_all == obstruct));
    println!("rules = b a^n b a -> a b a a b^(n-1) for n = 2..{}: {}", L - 3, yn(r_all == family));
    for n in 2..L - 2 {
        let w = format!("b{}ba", "a".repeat(n));
        let cls: BTreeSet<String> = (0..=n).map(|k| least[&format!("{}ba{}", "a".repeat(n - k), "b".repeat(k))].clone()).collect();
        assert!(least[&w] == least[&format!("bba{}", "b".repeat(n))] && cls.len() == 1);
    }
    let counts: Vec<usize> = (0..=L).map(|n| if n == 0 { 1 } else { classes(n).values().collect::<BTreeSet<_>>().len() }).collect();
    let normal_counts: Vec<usize> = (0..=L).map(|n| avoiding(&lhs(&r_all), "ab", n, &one)).collect();
    let mut rec: Vec<i64> = vec![1, 2, 4];
    while rec.len() <= L { let m = rec.len(); rec.push(2 * rec[m - 1] - rec[m - 3]) }
    let rec_ok = rec.iter().zip(&normal_counts).all(|(a, b)| *a == *b as i64);
    println!("normal words by length 0..12: {}", normal_counts.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(" "));
    println!("classes by brute force equal them: {}; d(l) = 2d(l-1) - d(l-3): {}", yn(counts == normal_counts), yn(rec_ok));
    println!("growth ratio d(12)/d(11) = {:.4}; golden ratio {:.4}", normal_counts[12] as f64 / normal_counts[11] as f64, (1.0 + 5f64.sqrt()) / 2.0);
    let comm = (0..=L).filter(|&i| !(i >= 1 && L - i >= 2)).count();   // a^i b^j not divisible by a b^2, the leading term
    println!("length 12: free words {}, braid normal words {}, commuting a, b: {}", 1usize << L, normal_counts[L], comm);
    let c = complete(&[("bab", "aba"), ("ab", "c")], "abc", 14);
    println!("add c = ab, order a < b < c: {} rules, complete: {}", c.len(), show(&c));
    let w2 = |ch: char| if ch == 'c' { 2usize } else { 1 };
    let wc: Vec<usize> = (0..=L).map(|n| avoiding(&lhs(&c), "abc", n, &w2)).collect();
    println!("normal words in a, b, c with c counted twice, lengths 0..12 equal the above: {}", yn(wc == normal_counts));
    let bad = |w: &str| c.iter().any(|(l, _)| w.contains(l.as_str()));
    let verts: Vec<String> = ["a", "b", "c"].iter().flat_map(|x| ["a", "b", "c"].iter().map(move |y| format!("{}{}", x, y))).filter(|w| !bad(w)).collect();
    let edge = |v: &str| -> Vec<String> { "abc".chars().map(|z| format!("{}{}", &v[1..], z))
        .filter(|u| verts.contains(u) && !bad(&format!("{}{}", v, &u[1..]))).collect() };
    let reach = |s: &str| -> BTreeSet<String> {
        let (mut seen, mut st) = (BTreeSet::from([s.to_string()]), vec![s.to_string()]);
        while let Some(x) = st.pop() { for u in edge(&x) { if seen.insert(u.clone()) { st.push(u) } } }
        seen
    };
    let loops: Vec<String> = verts.iter().filter(|v| edge(v).contains(v)).cloned().collect();
    println!("Ufnarovski graph of the finite system: {} vertices, loops at {}; aa and bb reach each other: {}",
             verts.len(), loops.join(" "), yn(reach("aa").contains("bb") && reach("bb").contains("aa")));
    println!("Weyl algebra rule dx -> xd + 1: overlaps of dx with itself {}", overlaps(&[("dx".into(), "xd".into())], 9).len());
    println!("membership: baaba - abaab reduces to {}; ab - ba reduces to {} - {}, not 0",
             if reduce("baaba", &r_all) == reduce("abaab", &r_all) { "0" } else { "nonzero" }, reduce("ab", &r_all), reduce("ba", &r_all));
    println!("mistake 1, stop after bab -> aba: {} normal words at length 12, not {}", avoiding(&["bab".to_string()], "ab", L, &one), normal_counts[L]);
    let r8 = complete(&[("bab", "aba")], "ab", 8);
    println!("mistake 2, stop at length 8 ({} rules): {} at length 12", r8.len(), avoiding(&lhs(&r8), "ab", L, &one));
    println!("mistake 3, let a, b commute: a^2 b - a b^2 is its own basis, {} monomials at length 12", comm);
    let cb = complete(&[("bab", "aba"), ("ab", "c")], "acb", 14);
    println!("mistake 4, add c = ab but order a < c < b: {} rules up to length 14, last {} -> {}", cb.len(), cb[cb.len() - 1].0, cb[cb.len() - 1].1);
    assert!(r_all == obstruct && r_all == family && r_all.len() == 9);   // three roads to the basis
    assert!(counts == normal_counts && rec_ok && wc == normal_counts);   // four roads to the counts
    assert!(c.len() == 4 && overlaps(&c, 99).iter().all(|(_, x, y)| reduce(x, &c) == reduce(y, &c)));
    assert!(reduce("ab", &r_all) != reduce("ba", &r_all) && cb.len() > c.len() && r_all[2] == (y1.clone(), x1.clone()) && reduce(&x1, &r_all[..2]) == x1 && reduce(&y1, &r_all[..2]) == y1);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
self-overlap babab: (bab)ab -> abaab, ba(bab) -> baaba
they differ, so add the rule baaba -> abaab
next overlap baabab: (baaba)b -> abaabb, baa(bab) -> baaaba; both normal, so add the rule baaaba -> abaabb
completion up to length 12: 9 rules
  bab -> aba
  baaba -> abaab
  baaaba -> abaabb
  baaaaba -> abaabbb
  baaaaaba -> abaabbbb
  baaaaaaba -> abaabbbbb
  baaaaaaaba -> abaabbbbbb
  baaaaaaaaba -> abaabbbbbbb
  baaaaaaaaaba -> abaabbbbbbbb
rules = least words above normal words, found by brute force: yes
rules = b a^n b a -> a b a a b^(n-1) for n = 2..9: yes
normal words by length 0..12: 1 2 4 7 12 20 33 54 88 143 232 376 609
classes by brute force equal them: yes; d(l) = 2d(l-1) - d(l-3): yes
growth ratio d(12)/d(11) = 1.6197; golden ratio 1.6180
length 12: free words 4096, braid normal words 609, commuting a, b: 3
add c = ab, order a < b < c: 4 rules, complete: ab -> c, ca -> bc, bcb -> cc, ccb -> acc
normal words in a, b, c with c counted twice, lengths 0..12 equal the above: yes
Ufnarovski graph of the finite system: 7 vertices, loops at aa bb cc; aa and bb reach each other: yes
Weyl algebra rule dx -> xd + 1: overlaps of dx with itself 0
membership: baaba - abaab reduces to 0; ab - ba reduces to ab - ba, not 0
mistake 1, stop after bab -> aba: 1081 normal words at length 12, not 609
mistake 2, stop at length 8 (5 rules): 634 at length 12
mistake 3, let a, b commute: a^2 b - a b^2 is its own basis, 3 monomials at length 12
mistake 4, add c = ab but order a < c < b: 16 rules up to length 14, last baaaaaaaaaaacc -> cacbbbbbbbbbbb
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves, for deglex with $`a < b`$, that every Groebner basis of $`I = (bab - aba)`$ is infinite. It also checks the worked numbers.

- Take deglex with $`a < b`$. Then every Groebner basis of $`I`$ has infinitely many rules.
- Take $`n \ge 2`$. Then $`b a^n b a`$ and $`a b a a b^{n-1}`$ are the same braid. The second word is smaller in deglex.
- Take $`n \ge 2`$. Then $`b a^n b a`$ is not normal, but both of its pieces one letter shorter are normal.
- Since $`aba < bab`$, the relation becomes the rule $`bab \to aba`$.
- The overlap babab gives the rule $`baaba \to abaab`$. The overlap baabab gives $`baaaba \to abaabb`$.
- Take $`d(\ell) = 2d(\ell-1) - d(\ell-3)`$, starting from 1, 2, 4. Then $`d(12) = 609`$.
- Of the 4096 words of length 12, exactly 609 avoid bab and every $`b a^n b a`$.
- Stopping after $`bab \to aba`$ leaves 1081 words of length 12. Stopping at length 8 leaves 634.

Completion itself, the full rule list, the system with $`c = ab`$ and the growth rate are left to the Python and Rust checks.

```lean
-- Completing a noncommutative Groebner basis: under the degree-lexicographic order with a < b, every Groebner basis (complete rewriting system) of the braid relation aba = bab is infinite, because each word b a^n b a with n ≥ 2 must be a left side.
import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.Data.List.Shortlex
import Mathlib.Data.List.Infix
import Mathlib.Data.Fintype.Pi
import Mathlib.Order.Interval.Set.Infinite

open List

namespace NCBuchberger

/-- The letter a, the crossing of strings 1 and 2; it is the smaller letter. -/
abbrev a : Fin 2 := 0

/-- The letter b, the crossing of strings 2 and 3. -/
abbrev b : Fin 2 := 1

/-- Artin's braid relation aba = bab, as one relation between words in a and b. -/
def braidRel (u v : FreeMonoid (Fin 2)) : Prop :=
  u = FreeMonoid.ofList [a, b, a] ∧ v = FreeMonoid.ofList [b, a, b]

/-- The positive braid monoid on three strands: words in a and b modulo aba = bab. -/
abbrev Braid3 := PresentedMonoid braidRel

/-- The braid a word stands for. -/
def braid (w : List (Fin 2)) : Braid3 := PresentedMonoid.mk braidRel (FreeMonoid.ofList w)

/-- The degree-lexicographic order with a < b: shorter words first, then dictionary order. -/
def DeglexLt (u v : List (Fin 2)) : Prop := List.Shortlex (· < ·) u v

/-- A word is normal when no smaller word (in deglex) is the same braid. -/
def IsNormal (w : List (Fin 2)) : Prop := ∀ v, braid v = braid w → ¬ DeglexLt v w

/-- A Groebner basis of the ideal (bab - aba), written as rewriting rules l → r: each rule joins
two words that are the same braid, its right side is deglex-smaller than its left side, and every
word that is not normal contains some left side as a subword. -/
def IsGroebnerBasis (G : Set (List (Fin 2) × List (Fin 2))) : Prop :=
  (∀ p ∈ G, braid p.1 = braid p.2 ∧ DeglexLt p.2 p.1) ∧
  ∀ w, ¬ IsNormal w → ∃ p ∈ G, p.1 <:+: w

/-- The word b a^n b a. -/
def familyLeft (n : ℕ) : List (Fin 2) := b :: replicate n a ++ [b, a]

/-- The word a b a a b^(n-1). -/
def familyRight (n : ℕ) : List (Fin 2) := [a, b, a, a] ++ replicate (n - 1) b

/-- One rewriting step aba ↔ bab inside a word. -/
def Step (x y : List (Fin 2)) : Prop :=
  ∃ u v, (x = u ++ [a, b, a] ++ v ∧ y = u ++ [b, a, b] ++ v) ∨
    (x = u ++ [b, a, b] ++ v ∧ y = u ++ [a, b, a] ++ v)

theorem step_symm {x y : List (Fin 2)} (h : Step x y) : Step y x := by
  obtain ⟨u, v, h | h⟩ := h
  · exact ⟨u, v, Or.inr ⟨h.2, h.1⟩⟩
  · exact ⟨u, v, Or.inl ⟨h.2, h.1⟩⟩

theorem eqvGen_step_ctx {x y : List (Fin 2)} (h : Relation.EqvGen Step x y) (s t : List (Fin 2)) :
    Relation.EqvGen Step (s ++ x ++ t) (s ++ y ++ t) := by
  induction h with
  | rel x y h =>
    apply Relation.EqvGen.rel
    obtain ⟨u, v, h | h⟩ := h
    · exact ⟨s ++ u, v ++ t, Or.inl ⟨by simp [h.1], by simp [h.2]⟩⟩
    · exact ⟨s ++ u, v ++ t, Or.inr ⟨by simp [h.1], by simp [h.2]⟩⟩
  | refl => exact Relation.EqvGen.refl _
  | symm _ _ _ ih => exact Relation.EqvGen.symm _ _ ih
  | trans _ _ _ _ _ ih1 ih2 => exact Relation.EqvGen.trans _ _ _ ih1 ih2

/-- The congruence generated by the rewriting steps. -/
def stepCon : Con (FreeMonoid (Fin 2)) where
  r x y := Relation.EqvGen Step (FreeMonoid.toList x) (FreeMonoid.toList y)
  iseqv := ⟨fun _ => Relation.EqvGen.refl _, fun h => Relation.EqvGen.symm _ _ h,
    fun h1 h2 => Relation.EqvGen.trans _ _ _ h1 h2⟩
  mul' := by
    intro x1 y1 x2 y2 h1 h2
    simp only [FreeMonoid.toList_mul]
    have e1 := eqvGen_step_ctx h1 [] (FreeMonoid.toList x2)
    have e2 := eqvGen_step_ctx h2 (FreeMonoid.toList y1) []
    simp only [List.nil_append, List.append_nil] at e1 e2
    exact Relation.EqvGen.trans _ _ _ e1 e2

theorem eqvGen_of_braid {x y : List (Fin 2)} (h : braid x = braid y) :
    Relation.EqvGen Step x y := by
  have h1 := PresentedMonoid.mk_eq_mk_iff.1 h
  have hle : conGen braidRel ≤ stepCon := by
    rw [Con.conGen_le]
    rintro u v ⟨rfl, rfl⟩
    apply Relation.EqvGen.rel
    exact ⟨[], [], Or.inl ⟨by simp, by simp⟩⟩
  have := hle h1
  simpa [stepCon] using this

theorem length_of_eqvGen {x y : List (Fin 2)} (h : Relation.EqvGen Step x y) :
    x.length = y.length := by
  induction h with
  | rel x y h =>
    obtain ⟨u, v, h | h⟩ := h <;> simp [h.1, h.2]
  | refl => rfl
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ ih1 ih2 => exact ih1.trans ih2

theorem length_of_braid {x y : List (Fin 2)} (h : braid x = braid y) : x.length = y.length :=
  length_of_eqvGen (eqvGen_of_braid h)

theorem eq_of_eqvGen_of_noStep {x0 : List (Fin 2)} (h0 : ∀ y, ¬ Step x0 y) {x y : List (Fin 2)}
    (h : Relation.EqvGen Step x y) : (x = x0 ↔ y = x0) := by
  induction h with
  | rel x y h =>
    constructor
    · rintro rfl; exact absurd h (h0 _)
    · rintro rfl; exact absurd (step_symm h) (h0 _)
  | refl => exact Iff.rfl
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ ih1 ih2 => exact ih1.trans ih2

theorem noStep_of {x : List (Fin 2)} (h1 : ¬ [a, b, a] <:+: x) (h2 : ¬ [b, a, b] <:+: x) :
    ∀ y, ¬ Step x y := by
  rintro y ⟨u, v, h | h⟩
  · exact h1 ⟨u, v, h.1.symm⟩
  · exact h2 ⟨u, v, h.1.symm⟩

theorem noStep_of_ba {x : List (Fin 2)} (h : ¬ [b, a] <:+: x) : ∀ y, ¬ Step x y := by
  apply noStep_of
  · intro h1; exact h (List.IsInfix.trans (by decide) h1)
  · intro h1; exact h (List.IsInfix.trans (by decide) h1)

theorem eq_of_braid_of_noStep {x y : List (Fin 2)} (h0 : ∀ z, ¬ Step x z)
    (h : braid y = braid x) : y = x :=
  (eq_of_eqvGen_of_noStep h0 (eqvGen_of_braid h)).2 rfl

theorem not_ba_infix_rep (m : ℕ) (c : Fin 2) : ¬ [b, a] <:+: replicate m a ++ [c] := by
  induction m with
  | zero =>
    intro h
    have := h.length_le
    simp at this
  | succ m ih =>
    intro h
    rw [replicate_succ, List.cons_append, List.infix_cons_iff] at h
    rcases h with h | h
    · rw [List.cons_prefix_cons] at h
      exact absurd h.1 (by decide)
    · exact ih h

theorem lex_rep_ba (n : ℕ) : ∀ v : List (Fin 2), List.Lex (· < ·) v (replicate n a ++ [b, a]) →
    v.length = n + 2 → ∃ c, v = replicate (n + 1) a ++ [c] := by
  induction n with
  | zero =>
    intro v hl hlen
    match v, hl, hlen with
    | [x, y], hl, _ =>
      revert hl
      revert x y
      decide
  | succ n ih =>
    intro v hl hlen
    match v, hl, hlen with
    | x :: v', hl, hlen =>
      rw [replicate_succ, List.cons_append, List.cons_lex_cons_iff] at hl
      rcases hl with hl | ⟨rfl, hl⟩
      · exact absurd hl (by clear hlen; revert x; decide)
      · obtain ⟨c, hc⟩ := ih v' hl (by simpa using hlen)
        exact ⟨c, by rw [hc, replicate_succ]; rfl⟩

theorem lex_append_of_length {v u : List (Fin 2)} (h : List.Lex (· < ·) v u)
    (hl : v.length = u.length) (t : List (Fin 2)) : List.Lex (· < ·) (v ++ t) (u ++ t) := by
  induction h with
  | nil => simp at hl
  | cons h ih => exact List.Lex.cons (ih (by simpa using hl))
  | rel h => exact List.Lex.rel h

theorem not_normal_of_infix {u w : List (Fin 2)} (hu : u <:+: w) (h : ¬ IsNormal u) :
    ¬ IsNormal w := by
  obtain ⟨s, t, rfl⟩ := hu
  intro hw
  apply h
  intro v hv hlt
  have hlen := length_of_braid hv
  apply hw (s ++ v ++ t)
  · simp only [braid, FreeMonoid.ofList_append, map_mul] at hv ⊢
    rw [hv]
  · rw [DeglexLt, List.shortlex_iff_lex hlen] at hlt
    rw [DeglexLt, List.shortlex_iff_lex (by simp [hlen])]
    simp only [List.append_assoc]
    exact List.Lex.append_left _ (lex_append_of_length hlt hlen t) s

theorem infix_cases {x l : List (Fin 2)} (h : x <:+: l) :
    x = l ∨ x <:+: l.tail ∨ x <:+: l.dropLast := by
  obtain ⟨s, t, rfl⟩ := h
  cases s with
  | nil =>
    cases t with
    | nil => left; simp
    | cons c t =>
      right; right
      rw [List.dropLast_append_of_ne_nil (by simp)]
      exact ⟨[], (c :: t).dropLast, by simp⟩
  | cons c s =>
    right; left
    exact ⟨s, t, by simp⟩

theorem braid_append (x y : List (Fin 2)) : braid (x ++ y) = braid x * braid y := by
  simp [braid, FreeMonoid.ofList_append]

theorem braid_aba : braid [a, b, a] = braid [b, a, b] :=
  PresentedMonoid.mk_eq_mk_of_rel ⟨rfl, rfl⟩

theorem braid_rep (m : ℕ) : braid (replicate m a ++ [b, a]) = braid ([b, a] ++ replicate m b) := by
  induction m with
  | zero => simp
  | succ m ih =>
    calc braid (replicate (m + 1) a ++ [b, a])
        = braid (replicate m a) * braid [a, b, a] := by
          rw [replicate_succ', ← braid_append]; simp
      _ = braid (replicate m a) * braid [b, a, b] := by rw [braid_aba]
      _ = braid (replicate m a ++ [b, a]) * braid [b] := by
          rw [← braid_append, ← braid_append]; simp
      _ = braid ([b, a] ++ replicate (m + 1) b) := by
          rw [ih, ← braid_append, replicate_succ']; simp

theorem braid_ctx (X Y : List (Fin 2)) : braid (X ++ [b, a, b] ++ Y) = braid (X ++ [a, b, a] ++ Y) := by
  rw [braid_append, braid_append, braid_append, braid_append, braid_aba]

theorem family_rule_valid_aux (n : ℕ) (hn : 2 ≤ n) :
    braid (familyLeft n) = braid (familyRight n) ∧ DeglexLt (familyRight n) (familyLeft n) := by
  obtain ⟨k, rfl⟩ : ∃ k, n = k + 2 := ⟨n - 2, by omega⟩
  constructor
  · calc braid (familyLeft (k + 2))
        = braid [b] * braid (replicate (k + 2) a ++ [b, a]) := by
          rw [← braid_append]; simp [familyLeft]
      _ = braid [b] * braid ([b, a] ++ replicate (k + 2) b) := by rw [braid_rep]
      _ = braid ([b] ++ [b, a, b] ++ replicate (k + 1) b) := by
          rw [← braid_append]; simp [replicate_succ]
      _ = braid ([b] ++ [a, b, a] ++ replicate (k + 1) b) := braid_ctx _ _
      _ = braid ([] ++ [b, a, b] ++ (a :: replicate (k + 1) b)) := by simp
      _ = braid ([] ++ [a, b, a] ++ (a :: replicate (k + 1) b)) := braid_ctx _ _
      _ = braid (familyRight (k + 2)) := by simp [familyRight]
  · rw [DeglexLt]
    apply List.Shortlex.of_lex
    · simp [familyLeft, familyRight]
    · exact List.Lex.rel (by decide)

theorem family_left_minimal_aux (n : ℕ) (hn : 2 ≤ n) :
    ¬ IsNormal (familyLeft n) ∧ IsNormal (familyLeft n).tail ∧ IsNormal (familyLeft n).dropLast := by
  obtain ⟨k, rfl⟩ : ∃ k, n = k + 2 := ⟨n - 2, by omega⟩
  refine ⟨?_, ?_, ?_⟩
  · intro h
    obtain ⟨h1, h2⟩ := family_rule_valid_aux (k + 2) (by omega)
    exact h _ h1.symm h2
  · have e : (familyLeft (k + 2)).tail = replicate (k + 2) a ++ [b, a] := by
      simp [familyLeft]
    rw [e]
    intro v hv hlt
    have hlen := length_of_braid hv
    rw [DeglexLt, List.shortlex_iff_lex hlen] at hlt
    obtain ⟨c, rfl⟩ := lex_rep_ba _ v hlt (by simpa using hlen)
    have := eq_of_braid_of_noStep (noStep_of_ba (not_ba_infix_rep _ c)) hv.symm
    apply not_ba_infix_rep (k + 2 + 1) c
    rw [← this]
    exact ⟨replicate (k + 2) a, [], by simp⟩
  · have e0 : familyLeft (k + 2) = (b :: (replicate (k + 2) a ++ [b])) ++ [a] := by
      simp [familyLeft]
    rw [e0, List.dropLast_concat]
    have h0 : ∀ z, ¬ Step (b :: (replicate (k + 2) a ++ [b])) z := by
      apply noStep_of
      · intro h
        rw [List.infix_cons_iff] at h
        rcases h with h | h
        · rw [List.cons_prefix_cons] at h
          exact absurd h.1 (by decide)
        · exact not_ba_infix_rep (k + 2) b (List.IsInfix.trans (by decide) h)
      · intro h
        rw [List.infix_cons_iff] at h
        rcases h with h | h
        · simp [replicate_succ] at h
        · exact not_ba_infix_rep (k + 2) b (List.IsInfix.trans (by decide) h)
    intro v hv hlt
    have := eq_of_braid_of_noStep h0 hv
    subst this
    rw [DeglexLt, List.shortlex_iff_lex rfl] at hlt
    exact List.lex_irrefl (fun x h => lt_irrefl x h) _ hlt

#print axioms Step
#print axioms step_symm
#print axioms eqvGen_step_ctx
#print axioms stepCon
#print axioms eqvGen_of_braid
#print axioms length_of_eqvGen
#print axioms length_of_braid
#print axioms eq_of_eqvGen_of_noStep
#print axioms noStep_of
#print axioms noStep_of_ba
#print axioms eq_of_braid_of_noStep
#print axioms not_ba_infix_rep
#print axioms lex_rep_ba
#print axioms lex_append_of_length
#print axioms not_normal_of_infix
#print axioms infix_cases
#print axioms braid_append
#print axioms braid_aba
#print axioms braid_rep
#print axioms braid_ctx
#print axioms family_rule_valid_aux
#print axioms family_left_minimal_aux

/-- Main claim: for aba = bab with deglex and a < b, completion can never stop, because every
Groebner basis of the ideal, that is every complete set of rewriting rules, is infinite. -/
theorem braid_relation_groebner_basis_infinite (G : Set (List (Fin 2) × List (Fin 2)))
    (hG : IsGroebnerBasis G) : G.Infinite := by
  obtain ⟨hv, hc⟩ := hG
  have key : ∀ n, 2 ≤ n → familyLeft n ∈ Prod.fst '' G := by
    intro n hn
    obtain ⟨hnn, ht, hd⟩ := family_left_minimal_aux n hn
    obtain ⟨p, hp, hpi⟩ := hc _ hnn
    have hpn : ¬ IsNormal p.1 := fun h => h p.2 (hv p hp).1.symm (hv p hp).2
    rcases infix_cases hpi with h | h | h
    · exact ⟨p, hp, h⟩
    · exact absurd ht (not_normal_of_infix h hpn)
    · exact absurd hd (not_normal_of_infix h hpn)
  have hinj : Set.InjOn familyLeft (Set.Ici 2) := by
    intro x _ y _ h
    have := congrArg List.length h
    simpa [familyLeft] using this
  have hinf : (familyLeft '' Set.Ici 2).Infinite := Set.Infinite.image hinj (Set.Ici_infinite 2)
  have : (Prod.fst '' G).Infinite := hinf.mono (by rintro _ ⟨n, hn, rfl⟩; exact key n hn)
  exact this.of_image _

/-- The family rules hold: for every n ≥ 2, b a^n b a and a b a a b^(n-1) are the same braid,
and the second is deglex-smaller, so b a^n b a → a b a a b^(n-1) is a valid rule. -/
theorem family_rule_valid (n : ℕ) (hn : 2 ≤ n) :
    braid (familyLeft n) = braid (familyRight n) ∧ DeglexLt (familyRight n) (familyLeft n) := by
  exact family_rule_valid_aux n hn

/-- Every family rule is needed: for n ≥ 2 the word b a^n b a is not normal, while both of its
pieces one letter shorter, b a^n b and a^n b a, are normal. -/
theorem family_left_minimal_non_normal (n : ℕ) (hn : 2 ≤ n) :
    ¬ IsNormal (familyLeft n) ∧ IsNormal (familyLeft n).tail ∧ IsNormal (familyLeft n).dropLast := by
  exact family_left_minimal_aux n hn

/-! Worked numbers from the card. -/

-- Orienting the relation: aba < bab, so the rule is bab → aba.
example : DeglexLt [a, b, a] [b, a, b] := by
  rw [DeglexLt, List.shortlex_def]; decide

-- The overlap babab: rewriting the left copy gives abaab, the right copy baaba, and abaab < baaba,
-- so the new rule is baaba → abaab (the family rule at n = 2).
example : [a, b, a] ++ [a, b] = familyRight 2 ∧ [b, a] ++ [a, b, a] = familyLeft 2 ∧
    DeglexLt (familyRight 2) (familyLeft 2) := by
  refine ⟨rfl, rfl, ?_⟩
  rw [DeglexLt, List.shortlex_def]; decide

-- The next overlap baabab gives baaaba → abaabb (the family rule at n = 3).
example : familyLeft 3 = [b, a, a, a, b, a] ∧ familyRight 3 = [a, b, a, a, b, b] := by decide

/-- The recurrence d(l) = 2 d(l-1) - d(l-3) from 1, 2, 4. -/
def d : ℕ → ℤ
  | 0 => 1
  | 1 => 2
  | 2 => 4
  | (n + 3) => 2 * d (n + 2) - d n

-- Normal words of lengths 0 to 12: 1, 2, 4, 7, 12, 20, 33, 54, 88, 143, 232, 376, 609.
example : (List.range 13).map d = [1, 2, 4, 7, 12, 20, 33, 54, 88, 143, 232, 376, 609] := by decide

/-- All words of length n in a and b. -/
def words : ℕ → List (List (Fin 2))
  | 0 => [[]]
  | (n + 1) => (words n).flatMap fun w => [a :: w, b :: w]

/-- A word avoids the rules b a^m b a with 2 ≤ m ≤ top, and also bab. -/
def avoidsUpTo (top : ℕ) (w : List (Fin 2)) : Bool :=
  !(decide ([b, a, b] <:+: w)) &&
    (List.range (top + 1)).all fun m => m < 2 || !(decide (familyLeft m <:+: w))

-- Length 12: 4096 free words.
example : (words 12).length = 4096 := by decide +kernel

-- Words of length 12 avoiding bab and every b a^n b a (n ≤ 12 is all that fits): 609.
set_option maxRecDepth 100000 in
example : ((words 12).filter (avoidsUpTo 12)).length = 609 := by decide +kernel

-- Mistake 1, stopping after bab → aba: 1081 words of length 12 avoid bab alone.
set_option maxRecDepth 100000 in
example : ((words 12).filter fun w => !(decide ([b, a, b] <:+: w))).length = 1081 := by
  decide +kernel

-- Mistake 2, stopping at length 8 (rules bab and n = 2 to 5): 634 words of length 12.
set_option maxRecDepth 100000 in
example : ((words 12).filter (avoidsUpTo 5)).length = 634 := by decide +kernel

#print axioms braid_relation_groebner_basis_infinite
#print axioms family_rule_valid
#print axioms family_left_minimal_non_normal

end NCBuchberger
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'NCBuchberger.Step' depends on axioms: [propext]
'NCBuchberger.step_symm' depends on axioms: [propext]
'NCBuchberger.eqvGen_step_ctx' depends on axioms: [propext]
'NCBuchberger.stepCon' depends on axioms: [propext, Quot.sound]
'NCBuchberger.eqvGen_of_braid' depends on axioms: [propext, Quot.sound]
'NCBuchberger.length_of_eqvGen' depends on axioms: [propext]
'NCBuchberger.length_of_braid' depends on axioms: [propext, Quot.sound]
'NCBuchberger.eq_of_eqvGen_of_noStep' depends on axioms: [propext]
'NCBuchberger.noStep_of' depends on axioms: [propext]
'NCBuchberger.noStep_of_ba' depends on axioms: [propext, Quot.sound]
'NCBuchberger.eq_of_braid_of_noStep' depends on axioms: [propext, Quot.sound]
'NCBuchberger.not_ba_infix_rep' depends on axioms: [propext, Classical.choice, Quot.sound]
'NCBuchberger.lex_rep_ba' depends on axioms: [propext, Quot.sound]
'NCBuchberger.lex_append_of_length' depends on axioms: [propext, Classical.choice, Quot.sound]
'NCBuchberger.not_normal_of_infix' depends on axioms: [propext, Classical.choice, Quot.sound]
'NCBuchberger.infix_cases' depends on axioms: [propext]
'NCBuchberger.braid_append' depends on axioms: [propext, Quot.sound]
'NCBuchberger.braid_aba' depends on axioms: [propext, Quot.sound]
'NCBuchberger.braid_rep' depends on axioms: [propext, Quot.sound]
'NCBuchberger.braid_ctx' depends on axioms: [propext, Quot.sound]
'NCBuchberger.family_rule_valid_aux' depends on axioms: [propext, Quot.sound]
'NCBuchberger.family_left_minimal_aux' depends on axioms: [propext, Classical.choice, Quot.sound]
'NCBuchberger.braid_relation_groebner_basis_infinite' depends on axioms: [propext, Classical.choice, Quot.sound]
'NCBuchberger.family_rule_valid' depends on axioms: [propext, Quot.sound]
'NCBuchberger.family_left_minimal_non_normal' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: how many rules by length 16? Set `L = 16` in the Python. The answer is 13 rules, ending $`b a^{13} b a`$; the brute force still agrees, and the first assert then stops the run, since it pins the rule count at 9.
> - Guess first: does the mirror order $`b < a`$ finish? Change `"ab"` to `"ba"` in the first `complete` call. The relation is symmetric in a and b, so the family reappears with the letters swapped: $`a b^n a b \to b a b b a^{n-1}`$. The first assert, written for $`a < b`$, then stops the run.
> - Guess first: does skipping inclusions matter here? Delete the `if l1 != l2 and l2 in l1` branch. Nothing changes for aba = bab, since no left side sits inside another; the four-rule system in a, b, c still completes.

---

## The usual mistake

> [!warning]
> **Treating completion as an algorithm that always stops.** Commutative Buchberger always ends, by Dickson's lemma. Noncommutative completion is a procedure: for aba = bab it adds $`b a^n b a \to a b a a b^{n-1}`$ for every n, 9 rules by length 12 and more after. In general no algorithm decides membership in a two-sided ideal, so no stopping rule can exist.
>
> - **Skipping an overlap.** Leave out babab and baaba stays normal: 1081 "braids" of length 12 instead of 609.
> - **Reading a truncated basis past its length.** The 5 rules up to length 8 count 634 words of length 12, not 609.
> - **Letting letters commute.** In $`k[a, b]`$ the relation is one Groebner basis element and leaves 3 monomials of degree 12; the braids have 609.
> - **Assuming a finite system is order-free.** The c = ab trick finishes with $`a < b < c`$ but not with $`a < c < b`$: 16 rules by length 14 and growing.

---

## Where you meet it in real life

- **Braid computations.** Positive braids on three strings are the monoid in this card. Normal forms decide when two crossing sequences give the same braid; the later card Braid groups adds inverses.
- **Group theory software.** Knuth-Bendix completion is a standard way to get normal forms for finitely presented groups and monoids. Runs that never end are common.
- **Automated equational reasoning.** Theorem provers complete sets of equations into rewriting systems, with the same overlap step on terms instead of words.
- **Differential operators.** Computer algebra for operator algebras such as the Weyl algebra uses noncommutative Groebner bases to reduce operators to the normal form $`x^i d^j`$.

> **Say it back**
> Completion turns relations into one-way rules and checks every overlap, where two rewrites of one word might disagree. Each disagreement becomes a new rule from the same ideal, and a fair run reaches a Groebner basis in the limit. For aba = bab with deglex and a < b, the overlap babab starts the family $`b a^n b a \to a b a a b^{n-1}`$, which never ends; adding c = ab gives four rules. Normal words count the braids, 609 of length 12, growing like the golden ratio. In general membership in a two-sided ideal is undecidable, unlike the commutative case.

---

## What this builds on

- [Noncommutative Groebner bases and Bergman's diamond lemma](06-noncommutative-groebner-bases-and-the-diamond-lemma.md): resolved overlaps give unique normal forms; this card adds the loop that resolves them.
- [Gelfand-Kirillov dimension](../12-Noncommutative%20Rings/13-gelfand-kirillov-dimension.md): growth of word counts as a dimension; here the growth is exponential.
- [Grobner bases](../01-Polynomial%20Systems/03-grobner-bases-and-buchberger.md): Buchberger's loop and why it stops in the commutative case.
- [Presentations](../../03-Algebra/08-Groups/15-group-presentations.md): generators and relations, and rewriting words to short forms.

## Where this goes next

- [Global dimension](08-global-dimension-of-rings.md): the next card on this shelf measures resolutions, which Anick's chains build from a Groebner basis.
- [Hochschild cohomology](09-hochschild-cohomology.md): resolutions of an algebra over itself, often computed from the same overlaps.
- [Braid groups](../../23-Differential%20geometry%20and%20Lie%20groups/11-Geometric%20Group%20Theory/12-braid-groups.md): the full braid group with inverses, of which the words here are the positive part.
- [The word problem](../../23-Differential%20geometry%20and%20Lie%20groups/11-Geometric%20Group%20Theory/05-word-problem-and-dehn-functions.md): deciding equality of words in groups, solved for some classes and impossible in general.
- [Universal machines](../../24-Computability%20and%20complexity/01-Models%20of%20Computation/09-universal-machines-and-the-halting-problem.md): the halting problem behind the undecidability of membership.

The card leaves open which finitely presented monoids with decidable word problem have some finite complete rewriting system, and how to find the right generators and order when one exists.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Mora, Teo. "An introduction to commutative and noncommutative Gröbner bases." *Theoretical Computer Science* 134 (1994) 131–173. [doi:10.1016/0304-3975(94)90283-6](https://doi.org/10.1016/0304-3975(94)90283-6). The completion procedure in the free algebra and its convergence in the limit.
- Kapur, Deepak, and Paliath Narendran. "A finite Thue system with decidable word problem and without equivalent finite canonical system." *Theoretical Computer Science* 35 (1985) 337–344. [doi:10.1016/0304-3975(85)90023-4](https://doi.org/10.1016/0304-3975(85)90023-4). The aba = bab example: no finite complete system on two letters, a finite one after adding a letter.
- Post, Emil L. "Recursive unsolvability of a problem of Thue." *Journal of Symbolic Logic* 12 (1947) 1–11. [doi:10.2307/2267170](https://doi.org/10.2307/2267170). A finitely presented semigroup with unsolvable word problem.
- Ufnarovskii, V. A. "A growth criterion for graphs and algebras defined by words." *Mathematical Notes* 31 (1982) 238–241. [doi:10.1007/BF01145476](https://doi.org/10.1007/BF01145476). The graph test for polynomial or exponential growth.
- Anick, David J. "On the homology of associative algebras." *Transactions of the American Mathematical Society* 296 (1986) 641–659. [doi:10.1090/S0002-9947-1986-0846601-5](https://doi.org/10.1090/S0002-9947-1986-0846601-5). The free resolution built from chains of leading words.

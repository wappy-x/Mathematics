# Noncommutative Groebner bases and Bergman's diamond lemma: rewrite words by rules, and if every overlap of two rules resolves, the irreducible words form a basis of the algebra

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Ring Constructions](../README.md#s13) → Noncommutative Groebner bases and Bergman's diamond lemma

---

## General Overview

Take two machines that act on polynomials in t. Machine x multiplies by t. Machine d differentiates. Run them in two orders on the same input p. "First x, then d" gives $`(tp)' = p + tp'`$. "First d, then x" gives $`tp'`$. The two orders differ by exactly p itself.

Written as a product, with the machine applied last on the left, this is one rule: $`dx = xd + 1`$. These two machines generate the first Weyl algebra $`A_1`$ ([The Weyl algebra](02-weyl-algebras-and-differential-operators.md)). The rule lets any product be tidied by pushing every d to the right of every x. For example, $`dx^3`$ becomes $`x^3 d + 3x^2`$. On $`p = 1 + 2t + 5t^2`$ both sides give the same polynomial, $`25t^4 + 8t^3 + 3t^2`$.

Tidying by rules is easy. The hard question is whether the tidy form is unique. A word here is a product of letters in a fixed order, such as $`dxxx`$. With several rules, one word can often be rewritten in two places at once, and the two routes might end at different answers. If they can, the tidy words are not independent.

Bergman's diamond lemma gives a finite test. Look only at the short words where two rules compete for overlapping letters. If each such clash rewrites to one common answer, then every word does, and the tidy words form a basis: every element of the algebra is a combination of them in exactly one way.

The test in action, on three letters with $`z`$ commuting with both others and $`yx = xy + z`$ (the Heisenberg algebra). The only clash is the word $`zyx`$. Rewriting $`zy`$ first and rewriting $`yx`$ first both end at $`xyz + z^2`$. So every element has exactly one tidy form, a combination of words $`x^i y^j z^l`$ (the exponents i, j, l are whole numbers from 0 up), and those words are a basis.

**Order the words, turn each relation into a rule that rewrites its largest word into smaller ones, and check every place where two rules overlap: if each overlap rewrites to one answer, every element has a unique irreducible form, and the irreducible words are a basis of the algebra.**

**What kind of fact this is:** a theorem (Bergman's diamond lemma, 1978), proved on this card in Why it works, together with Newman's lemma on rewriting that always stops (1942), also proved here.

### The picture: the one clash in the Heisenberg rules

```mermaid
flowchart TB
    W["zyx<br/>two rules apply"]
    W -->|"rewrite zy first"| L1["yzx"]
    W -->|"rewrite yx first"| R1["zxy + z^2"]
    L1 -->|"zx to xz"| L2["yxz"]
    R1 -->|"zx to xz"| R2["xzy + z^2"]
    L2 -->|"yx to xy + z"| E["xyz + z^2<br/>irreducible"]
    R2 -->|"zy to yz"| E
```

The two routes split at the top and meet at the bottom: the "diamond" of the lemma's name.

---

## The formula

Notation already in use, in one line each. The field k is where coefficients live; here it is ℚ, the fractions, so every step is exact. A **monomial order** ranks the terms so that every set has a smallest member and multiplying two terms by the same thing keeps their ranking ([Monomial orders](../01-Polynomial%20Systems/02-monomial-orders-and-division.md)). A **two-sided ideal** I is a set closed under addition and under multiplying by anything on either side ([Two-sided ideals and simple rings](../12-Noncommutative%20Rings/02-two-sided-ideals-simple-rings-and-primitive-ideals.md)).

This card introduces five things.

- **Words and the free algebra.** A word is a finite string of letters from an alphabet X, such as $`zyx`$; the empty word is 1. The free algebra $`k\langle X\rangle`$ is all finite combinations of words with coefficients in k. Words multiply by joining them end to end, so $`yx \ne xy`$.
- **The order on words.** Degree, then dictionary: a longer word is larger, and words of equal length compare letter by letter from the left. With $`x < y < z`$: $`xyz < yxz < zyx`$.
- **A rule** $`W_\sigma \to f_\sigma`$ replaces its **leading word** $`W_\sigma`$ by a combination $`f_\sigma`$ of smaller words. A relation $`yx - xy - z = 0`$ becomes the rule $`yx \to xy + z`$, since $`yx`$ is its largest word. The index σ names the rule. A rule may fire anywhere inside a word: $`uW_\sigma v \to u f_\sigma v`$.
- **Irreducible words and the normal form.** A word containing no leading word is irreducible. Rewriting until nothing fires gives a normal form $`\mathrm{NF}(f)`$, a combination of irreducible words.
- **Ambiguities.** An **overlap** is a word $`uvw`$ where $`uv = W_\sigma`$ and $`vw = W_\tau`$, with u, v, w nonempty. An **inclusion** is $`W_\sigma = uW_\tau w`$ with σ ≠ τ. An ambiguity **resolves** when its two one-step rewrites reduce further to one common element.

The algebra is $`A = k\langle X\rangle / I`$, where I is the two-sided ideal generated by every $`W_\sigma - f_\sigma`$. The lemma, for a monomial order on words:

```math
\text{every ambiguity resolves} \iff \text{every } f \in k\langle X\rangle \text{ has one normal form } \mathrm{NF}(f) \iff \text{the irreducible words are a basis of } A = k\langle X\rangle / I
```

**Read it aloud:** the rewriting gives one answer for every element exactly when it gives one answer on each clash between two rules, and that happens exactly when the irreducible words are a basis of the algebra.

For the Heisenberg rules, the one clash, worked both ways:

```math
(zy)x \to yzx \to yxz \to xyz + z^2, \qquad z(yx) \to zxy + z^2 \to xzy + z^2 \to xyz + z^2
```

**Read it aloud:** starting from $`zyx`$, rewriting the left pair first and the right pair first end at the same element, $`xyz + z^2`$.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`k`$ | the field of coefficients | ℚ | — |
| $`X`$; $`x, y, z, d`$; $`a, b`$ | the alphabet; its letters, with a and b the letters for $`S_3`$ | $`\{x, y, z\}`$ with $`x < y < z`$ | more letters, more words in each degree |
| $`u, v, w`$; $`\ell, m, r`$ | words: strings of letters; words placed around a rewrite | $`zyx`$ | longer words rank higher |
| $`k\langle X\rangle`$ | the free algebra: combinations of words, multiplied by joining | $`xyz + z^2`$ | — |
| $`<`$ | the order: degree first, then letter by letter | $`xyz < zyx`$ | — |
| $`W_\sigma \to f_\sigma`$; σ, τ | rule σ: leading word, and what replaces it; σ and τ name rules | $`yx \to xy + z`$ | more rules, fewer irreducible words, more clashes to check |
| $`I`$ | two-sided ideal generated by every $`W_\sigma - f_\sigma`$ | contains $`zyx - xyz - z^2`$ | bigger ideal, smaller algebra |
| $`A`$, $`A_1`$ | the algebra $`k\langle X\rangle / I`$; the Weyl algebra | Heisenberg algebra; $`dx = xd + 1`$ | — |
| $`\mathrm{NF}(f)`$; $`f, g, h, e`$; $`N`$ | the normal form: f rewritten until nothing fires; elements; an irreducible element | $`\mathrm{NF}(zyx) = xyz + z^2`$ | — |
| $`i, j, l`$ | exponents of a basis word | $`x^i y^j z^l`$; $`x^i d^j`$ | higher total degree, more basis words |
| $`q`$ | the quantum plane's scalar in $`yx = qxy`$ | 2 | $`y^2x^3 = q^6 x^3y^2`$ |
| $`t`$, $`s`$; $`p`$ | variables of the polynomials the operators act on; a test polynomial | $`p = 1 + 2t + 5t^2`$ | — |

### When it holds

- **A well-order that respects multiplication.** The order must have no endless descending chain, and $`v < v'`$ must give $`uvw < uv'w`$. Dictionary order alone fails: with $`x > y`$ it ranks $`x > yx > yyx > \dots`$, so the rule $`x \to yx`$ "decreases" forever. After 10 steps the word is $`y^{10}x`$ and still reducible.
- **Every ambiguity, on both ends, and inclusions too.** One unresolved clash breaks uniqueness. Drop $`zx \to xz`$ from the Heisenberg rules and $`zyx`$ ends at $`yzx`$ one way and $`zxy + z^2`$ the other, two different irreducible answers for one element.
- **Rules that generate the ideal you mean.** The basis is for $`k\langle X\rangle / I`$ with I generated by the rules. Each relation needs a leading coefficient you can divide by, which a field supplies.
- **Finitely many rules, for a finite test.** Finitely many rules have finitely many ambiguities. When a clash fails, adding its difference as a new rule can trigger new clashes without end; that is the next card, Completing a noncommutative Groebner basis.

---

## Why it works

### Step 0: clashes are local, so only overlaps need checking

Two rewrites of the same word either touch separate letters or share letters. Separate rewrites never interfere: do one, then the other, in either order, and the results agree. Shared letters happen only in an overlap or an inclusion, and there are finitely many of those. Newman's lemma then lifts "agree after one step" to "agree after any number of steps", provided rewriting always stops.

### Step 1: rewriting always stops

Each rewrite replaces one word by a combination of smaller words, inside the same left and right context. The order respects multiplication, so $`uf_\sigma v`$ is made of words smaller than $`uW_\sigma v`$. Induction along the well-order shows every word, and so every element, reaches an irreducible form in finitely many steps: assume every word below w can be fully rewritten; one step on w leaves only words below w.

No sequence of rewrites on an element runs forever, either, whichever words it picks. Each rewrite removes one word and brings in only smaller ones, so the set of words present goes down when such sets are compared largest word first (the multiset order). That comparison has no endless descending chain when the word order has none, which is what Newman's lemma needs.

This is the hypothesis the dictionary order breaks: $`x \to yx`$ is "smaller" at every step, yet the chain never ends.

### Step 2: Newman's lemma

Call a system **locally confluent** when any two one-step rewrites of the same element can be rewritten further to a common element. Newman's lemma: a system that always stops and is locally confluent gives every element one normal form.

The proof is induction along the well-order. Take an element and two routes from it to irreducible forms. Their first steps lead to two elements; local confluence joins those at some third element. Each first-step element is smaller, so by induction it has one normal form. The routes through it agree with the route through the third element, so both original routes end at one answer.

<details>
<summary>Detailed proof: Newman's lemma by well-founded induction</summary>

Let → be a rewriting relation on a set, with no infinite chain $`e \to e' \to e'' \to \cdots`$. Write $`\to^*`$ for "rewrites in zero or more steps". Assume local confluence: if $`e \to e_1`$ and $`e \to e_2`$, there is an $`e_3`$ with $`e_1 \to^* e_3`$ and $`e_2 \to^* e_3`$.

Claim: for every e, any two irreducible elements reachable from e are equal. Because no infinite chain exists, induction is allowed: assume the claim for every element reachable from e in one or more steps.

If e is irreducible there is nothing to prove. Otherwise take two routes, $`e \to e_1 \to^* N_1`$ and $`e \to e_2 \to^* N_2`$, with $`N_1, N_2`$ irreducible. Local confluence gives $`e_3`$ with $`e_1 \to^* e_3`$ and $`e_2 \to^* e_3`$. Rewrite $`e_3`$ to some irreducible N; Step 1 says this is possible.

Now $`e_1`$ is reachable from e, and both $`N_1`$ and N are irreducible elements reachable from $`e_1`$. By the induction hypothesis $`N_1 = N`$. The same argument at $`e_2`$ gives $`N_2 = N`$. So $`N_1 = N_2`$.

</details>

### Step 3: local confluence comes down to the ambiguities

Fix a word and two rules that fire inside it. There are three cases.

- **Separate places.** The word is $`\ell W_\sigma m W_\tau r`$. Rewriting both, in either order, gives $`\ell f_\sigma m f_\tau r`$.
- **Overlap.** The word contains $`uvw`$ with $`uv = W_\sigma`$, $`vw = W_\tau`$. This is an overlap ambiguity inside a context $`\ell \cdot uvw \cdot r`$.
- **Inclusion.** One leading word sits inside the other: an inclusion ambiguity in a context.

If an ambiguity resolves, it still resolves after multiplying by ℓ on the left and r on the right: apply the same rewrites inside the context. The order respects multiplication, so every word stays below $`\ell\,uvw\,r`$. So checking the finitely many bare ambiguities checks every case.

A self-overlap counts. The rule $`aa \to 1`$ clashes with itself on $`aaa`$, because $`(aa)a`$ and $`a(aa)`$ are two different rewrites.

<details>
<summary>Detailed proof: why linear combinations need care, and how Bergman handles them</summary>

Elements of $`k\langle X\rangle`$ are combinations, and a rewrite acts on one word of one term. Two terms can cancel, so local confluence on single words does not by itself give it on combinations. Bergman's fix is to prove uniqueness word by word, in increasing order.

Call an element **reduction-unique** if every route to an irreducible form ends at the same element, written $`\mathrm{NF}(f)`$. Each single rewrite, applied to a whole element, is a linear map that fixes every irreducible element. Let f and g be reduction-unique, and let a route take $`f + g`$ to an irreducible h. Extend the route until the image of f is irreducible, then until the image of g is. The extension fixes h, and the longer route takes f and g to irreducible elements, which must be $`\mathrm{NF}(f)`$ and $`\mathrm{NF}(g)`$. By linearity, $`h = \mathrm{NF}(f) + \mathrm{NF}(g)`$. Multiples by numbers in k work the same way. So reduction-unique elements form a vector subspace, and NF is linear on it (Bergman, Lemma 1.1).

Now show that every word w is reduction-unique, by induction along the order. Assume every word below w is. A first step on w gives a combination of smaller words, so it lands in the subspace where NF is defined and linear. Two different first steps give g and h, and Step 3 says g and h rewrite further to a common element, with every word in sight below w. Since NF is linear on that subspace and unchanged by rewriting, $`\mathrm{NF}(g) = \mathrm{NF}(h)`$. So every route from w ends at one answer.

Every word is then reduction-unique, so by linearity every element is.

</details>

### Step 4: one normal form means the irreducible words are a basis

NF is linear, fixes each irreducible word, and sends every $`u(W_\sigma - f_\sigma)v`$ to 0. So NF sends all of I to 0.

- **Spanning.** Every element differs from its normal form by a member of I, so the irreducible words span A.
- **Independence.** Suppose a combination g of irreducible words lies in I. Then $`g = \mathrm{NF}(g) = 0`$.

The converse runs backwards. If the irreducible words are a basis, take an ambiguity and rewrite it two ways to irreducible forms. Both forms are equal in A, since rewriting changes an element only by a member of I. Two equal combinations of basis words are the same combination, so the ambiguity resolves.

### Step 5: the examples

**The Weyl algebra.** One rule, $`dx \to xd + 1`$, with $`x < d`$. The leading word $`dx`$ ends in x and starts with d, so it cannot overlap itself. There are no ambiguities, and the words $`x^i d^j`$ are a basis at once. There are $`1, 2, 3, 4`$ of them in degrees 0 to 3. The rule gives $`dx^3 = x^3d + 3x^2`$, in three steps.

The basis is infinite, and it has to be, by a fact from [The Weyl algebra](02-weyl-algebras-and-differential-operators.md): no pair of square rational matrices obeys the rule, since a difference of the two products in either order always has trace (diagonal sum) 0, while the identity matrix does not.

**The quantum plane.** One rule, $`yx \to qxy`$, again with no ambiguity. The words $`x^iy^j`$ are a basis, and moving each y past each x costs one factor q: $`y^jx^i = q^{ij}x^iy^j`$. With $`q = 2`$, $`y^2x^3 = 2^6x^3y^2 = 64x^3y^2`$.

**The Heisenberg algebra.** Three rules, $`yx \to xy + z`$, $`zx \to xz`$, $`zy \to yz`$, with $`x < y < z`$. The leading words are $`yx, zx, zy`$. The only overlap is $`zy`$ followed by $`yx`$, sharing y: the word $`zyx`$. It resolves (the formula above). The irreducible words are those with no larger letter before a smaller one: $`x^iy^jz^l`$, with $`1, 3, 6, 10`$ in degrees 0 to 3.

**Two letters that square to zero.** Rules $`xx \to 0`$ and $`yy \to 0`$. Each overlaps itself, on $`xxx`$ and $`yyy`$, and both routes give 0. The irreducible words alternate: $`x, y, xy, yx, xyx, yxy, \dots`$, two in each degree from 1 up.

**An inclusion.** Add to the commuting rule $`yx \to xy`$ the redundant rule $`yxx \to xxy`$, with $`x < y`$. The leading word $`yx`$ sits inside $`yxx`$, and that inclusion is the only ambiguity. Rewriting the whole word gives $`x^2y`$ at once; rewriting the $`yx`$ inside gives $`xyx`$, then $`x^2y`$. It resolves, and the irreducible words are $`x^iy^j`$: 1, 2, 3, 4 in degrees 0 to 3.

**The symmetric group on three letters.** The presentation $`a^2 = b^2 = 1`$, $`aba = bab`$ gives rules $`aa \to 1`$, $`bb \to 1`$, $`bab \to aba`$, with $`a < b`$. There are five ambiguities: $`aaa`$, $`bbb`$, $`bbab`$, $`babb`$ and $`babab`$. All resolve, and the irreducible words are $`1, a, b, ab, ba, aba`$: six, the order of $`S_3`$. So the group algebra $`\mathbb{Q}S_3`$ has dimension 6.

### Step 6: how this relates to the commutative case

In $`k[x, y]`$ two leading terms clash at their least common multiple, and the S-polynomial measures the clash ([Grobner bases](../01-Polynomial%20Systems/03-grobner-bases-and-buchberger.md)). Here the clash word plays that part, and the difference of its two rewrites is the noncommutative S-polynomial.

Three things change. Two words can overlap at either end, or in several ways. A word can overlap itself. And a finite set of relations can need infinitely many rules. A rule set whose ambiguities all resolve is a **noncommutative Groebner basis** of I, and the normal form is the remainder on division, as in [Normal forms](../01-Polynomial%20Systems/04-reduced-grobner-bases-and-ideal-membership.md).

---

## Worked numbers, by hand

Order: degree first, then letter by letter, $`x < y < z`$, over ℚ.

| Step | Arithmetic | Value |
| --- | --- | --- |
| leading words | largest word of each relation | $`yx`$, $`zx`$, $`zy`$ |
| find clashes | a suffix of one equals a prefix of another: only y, from $`zy`$ then $`yx`$ | one overlap, $`zyx`$ |
| route 1 | $`zy \to yz`$, then $`zx \to xz`$, then $`yx \to xy + z`$ | $`yzx \to yxz \to xyz + z^2`$ |
| route 2 | $`yx \to xy + z`$, then $`zx \to xz`$, then $`zy \to yz`$ | $`zxy + z^2 \to xzy + z^2 \to xyz + z^2`$ |
| compare | the same element | **resolves** |
| basis | words with letters in order | $`x^iy^jz^l`$: 1, 3, 6, 10 in degrees 0 to 3 |
| operator test | x times s, y as $`t\,\frac{d}{ds}`$, z times t, on $`s^3t`$ | both sides give $`4s^3t^3`$ |
| Weyl | $`dxxx \to xdx^2 + x^2 \to x^2dx + 2x^2`$ | **$`x^3d + 3x^2`$** |
| Weyl on $`p = 1 + 2t + 5t^2`$ | differentiate $`t^3p`$; and $`t^3p' + 3t^2p`$ | $`25t^4 + 8t^3 + 3t^2`$ twice |
| $`S_3`$ | five ambiguities resolve; count irreducible words | **6** |

Up to degree 3 there are 20 basis words $`x^iy^jz^l`$, and the lemma says no nonzero combination of them is 0 in the algebra. The operator test confirms this from outside: acting on $`\mathbb{Q}[s, t]`$, the 20 words are 20 independent operators (rank 20).

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Drop the rule $`zx \to xz`$ | $`zyx`$ ends at $`yzx`$ one way and $`zxy + z^2`$ the other; the two rewriting strategies disagree on 1 word up to length 3 | an unresolved ambiguity: the irreducible words are not independent |
| Order by dictionary alone, rule $`x \to yx`$ | after 10 steps $`y^{10}x`$, still reducible | dictionary order on words has endless descending chains |
| Treat x and y as commuting in $`x^2 = y^2 = 0`$ | basis $`1, x, y, xy`$: 4 elements, against 9 words up to degree 4 | $`xy \ne yx`$ in the free algebra; alternating words never vanish |

The code prints all three.

---

## Code, from first principles, and it actually runs

The code stores a polynomial as a map from words to integer coefficients, then writes out the order, rewriting, the search for overlap and inclusion ambiguities, and the test that each one resolves. Every list of ambiguities is checked against a brute-force search of all short words for two copies of leading words that share a letter and together cover the word. It reaches each basis by independent roads. The first is the diamond lemma itself. The second is a pair of rewriting strategies, leftmost-largest and rightmost-smallest, which must agree on all 121 words up to length 4. The third is outside the algebra: the generators act as operators on polynomials, the rewritten identities are checked on test inputs, and an exact rank count shows the irreducible words are independent. For $`S_3`$, the count of irreducible words is matched against the group generated by two transpositions.

### Python

```python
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
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
Heisenberg, x < y < z: rules yx -> xy + z, zx -> xz, zy -> yz; ambiguities zyx; all resolve: yes
  irreducible words by degree 0..3: 1, 3, 6, 10
  (zy)x: zyx -> yzx -> yxz -> xyz + z^2
  z(yx): zyx -> zxy + z^2 -> xzy + z^2 -> xyz + z^2
  every irreducible word has the form x^i y^j z^l: yes
  leftmost and rightmost rewriting agree on all 121 words of length <= 4: yes
  as operators on Q[s, t] (x = times s, y = t d/ds, z = times t), on s^3t: zyx gives 4s^3t^3, xyz + z^2 gives 4s^3t^3
  rank of the 20 irreducible words as operators: 20
Weyl, x < d: rules dx -> xd + 1; ambiguities none; all resolve: yes
  irreducible words by degree 0..3: 1, 2, 3, 4
  dxxx -> xdx^2 + x^2 -> x^2dx + 2x^2 -> x^3d + 3x^2; on p = 1 + 2t + 5t^2 both sides give 25t^4 + 8t^3 + 3t^2 and 25t^4 + 8t^3 + 3t^2
  rank of the 10 irreducible words x^i d^j as operators on Q[t]: 10
quantum plane, q = 2: rules yx -> 2xy; ambiguities none; all resolve: yes
  irreducible words by degree 0..3: 1, 2, 3, 4
  y^2x^3 -> 64x^3y^2; on 1 + t both give 256t^4 + 64t^3 and 256t^4 + 64t^3
x^2 = y^2 = 0: rules xx -> 0, yy -> 0; ambiguities xxx, yyy; all resolve: yes
  irreducible words by degree 0..4: 1, 2, 2, 2, 2
S_3, a < b: rules aa -> 1, bb -> 1, bab -> aba; ambiguities aaa, bbb, bbab, babb, babab; all resolve: yes
  irreducible words by degree 0..4: 1, 2, 2, 1, 0
  irreducible words 1, a, b, ab, ba, aba; distinct permutations 6; group generated by (12), (23): 6
inclusion, x < y: rules yx -> xy, yxx -> x^2y; ambiguities yxx; all resolve: yes
  irreducible words by degree 0..3: 1, 2, 3, 4
  yxx -> x^2y; yxx -> xyx -> x^2y
mistake 1, zx -> xz dropped: rules yx -> xy + z, zy -> yz; ambiguities zyx; all resolve: no
  irreducible words by degree 0..3: 1, 3, 7, 16
  zyx ends at yzx one way and zxy + z^2 the other; words of length <= 3 where the strategies disagree: 1
mistake 2, dictionary order alone (x > yx), rule x -> yx: after 10 steps y^10x, still reducible: yes
mistake 3, x^2 = y^2 = 0 with x, y commuting: basis 1, x, y, xy = 4 elements; as words up to degree 4: 9
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Noncommutative Groebner bases and the diamond lemma -- the same check as the
// Python, in Rust.  No crates.  A word is a string of letters; a polynomial is
// a map {word: integer coefficient}.  A rule replaces a leading word by a
// combination of smaller words.  Nothing used knows any rewriting.
use std::collections::{BTreeMap, BTreeSet};
type P = BTreeMap<String, i64>; type Rule = (String, P);
type V = BTreeMap<Vec<i64>, i64>; type Amb = (String, usize, usize, usize, usize);

fn key(w: &str, alph: &str) -> (usize, Vec<usize>) { (w.len(), w.chars().map(|c| alph.find(c).unwrap()).collect()) }
fn pl(t: &[(&str, i64)]) -> P { t.iter().map(|(w, c)| (w.to_string(), *c)).collect() }
fn rl(l: &str, t: &[(&str, i64)]) -> Rule { (l.to_string(), pl(t)) }
fn yn(b: bool) -> &'static str { if b { "yes" } else { "no" } }
fn sorted(p: &P, alph: &str, desc: bool) -> Vec<String> {
    let mut ws: Vec<String> = p.keys().cloned().collect(); ws.sort_by_key(|w| key(w, alph)); if desc { ws.reverse(); } ws }
fn show(p: &P, alph: &str) -> String {
    let mut out = String::new();
    for w in sorted(p, alph, true) {
        let (c, b, mut runs, mut i) = (p[&w], w.as_bytes(), String::new(), 0);
        while i < b.len() { let j = (i..b.len()).find(|&j| b[j] != b[i]).unwrap_or(b.len());
            runs += &format!("{}{}", b[i] as char, if j - i > 1 { format!("^{}", j - i) } else { String::new() }); i = j; }
        let mag = if c.abs() == 1 && !runs.is_empty() { String::new() } else { c.abs().to_string() };
        out += &format!("{}{}{}", if c < 0 { " - " } else { " + " }, mag, runs);
    }
    if out.is_empty() { "0".into() } else if &out[1..2] == "+" { out[3..].to_string() } else { format!("-{}", &out[3..]) }
}
fn apply(p: &P, w: &str, i: usize, rule: &Rule) -> P {      // rewrite one copy of rule's word at i
    let (mut q, c) = (p.clone(), p[w]); q.remove(w);
    for (v, a) in &rule.1 { *q.entry(format!("{}{}{}", &w[..i], v, &w[i + rule.0.len()..])).or_insert(0) += c * a; }
    q.retain(|_, a| *a != 0); q
}
fn step(p: &P, rules: &[Rule], alph: &str, right: bool) -> Option<P> {  // one rewrite, or None
    for w in sorted(p, alph, !right) {
        let hits: Vec<(usize, usize)> = (0..w.len()).flat_map(|i| (0..rules.len()).map(move |r| (i, r)))
            .filter(|&(i, r)| w[i..].starts_with(&rules[r].0)).collect();
        if let Some(&(i, r)) = if right { hits.iter().max() } else { hits.iter().min() } { return Some(apply(p, &w, i, &rules[r])); }
    } None }
fn nf(mut p: P, rules: &[Rule], alph: &str, right: bool, mut trace: Option<&mut Vec<String>>) -> P {
    while let Some(q) = step(&p, rules, alph, right) { p = q; if let Some(t) = trace.as_mut() { t.push(show(&p, alph)); } } p }
fn ambiguities(rules: &[Rule]) -> Vec<Amb> {                // overlaps on either end, and inclusions
    let mut out = vec![];
    for (a, (l1, _)) in rules.iter().enumerate() { for (b, (l2, _)) in rules.iter().enumerate() {
        for k in (1..l1.len().min(l2.len())).filter(|&k| l1[l1.len() - k..] == l2[..k]) { out.push((format!("{}{}", l1, &l2[k..]), 0, a, l1.len() - k, b)); }
        if a != b && l1.contains(l2.as_str()) { out.push((l1.clone(), 0, a, l1.find(l2.as_str()).unwrap(), b)); }
    } }
    out
}
fn resolve(rules: &[Rule], alph: &str, amb: &Amb) -> Vec<(P, String)> {
    let w = &amb.0;
    [(amb.1, amb.2), (amb.3, amb.4)].iter().map(|&(pos, r)| {
        let q = apply(&pl(&[(w, 1)]), w, pos, &rules[r]);
        let mut t = vec![w.clone(), show(&q, alph)];
        (nf(q, rules, alph, false, Some(&mut t)), t.join(" -> "))
    }).collect()
}
fn words(alph: &str, n: usize) -> Vec<String> {
    if n == 0 { vec![String::new()] } else { words(alph, n - 1).iter().flat_map(|w| alph.chars().map(move |c| format!("{}{}", w, c))).collect() } }
fn irreducible(rules: &[Rule], alph: &str, n: usize) -> Vec<String> {
    words(alph, n).into_iter().filter(|w| !rules.iter().any(|(l, _)| w.contains(l.as_str()))).collect() }
fn clashes(rules: &[Rule], alph: &str) -> Vec<String> {     // independent: every word in which two leading-word copies share a letter and cover it
    let occ = |w: &str| -> Vec<(usize, usize)> { rules.iter().flat_map(|(l, _)| (0..w.len()).filter(move |&i| w[i..].starts_with(l.as_str())).map(move |i| (i, i + l.len()))).collect() };
    (0..2 * rules.iter().map(|(l, _)| l.len()).max().unwrap()).flat_map(|d| words(alph, d)).filter(|w| { let o = occ(w);
        o.iter().any(|a| o.iter().any(|s| a != s && a.0.max(s.0) < a.1.min(s.1) && (a.0.min(s.0), a.1.max(s.1)) == (0, w.len()))) }).collect()
}
fn act(ops: &dyn Fn(char, &[i64]) -> Vec<(Vec<i64>, i64)>, p: &P, f: &V) -> V {
    let mut out = V::new();
    for (w, c) in p {
        let mut g: V = f.iter().map(|(k, a)| (k.clone(), c * a)).collect();
        for ch in w.chars().rev() {
            let mut h = V::new(); for (k, a) in &g { for (k2, b) in ops(ch, k) { *h.entry(k2).or_insert(0) += a * b; } } g = h;
        }
        for (k, a) in g { *out.entry(k).or_insert(0) += a; }
    }
    out.retain(|_, a| *a != 0); out
}
fn poly(f: &V, v: &str) -> String { show(&f.iter().map(|(k, a)| (v.repeat(k[0] as usize), *a)).collect(), v) }
fn rank(mut rows: Vec<V>) -> usize {                         // exact integer elimination
    rows.retain(|x| !x.is_empty()); let mut r = 0;
    while let Some(piv) = rows.pop() {
        let k = piv.keys().next().unwrap().clone(); r += 1;
        rows = rows.into_iter().map(|row| if let Some(&rk) = row.get(&k) {
            let ms: BTreeSet<Vec<i64>> = row.keys().chain(piv.keys()).cloned().collect();
            ms.into_iter().map(|m| { let a = row.get(&m).unwrap_or(&0) * piv[&k] - piv.get(&m).unwrap_or(&0) * rk; (m, a) })
                .filter(|(_, a)| *a != 0).collect()
        } else { row }).filter(|row: &V| !row.is_empty()).collect();
    }
    r
}
fn system(name: &str, alph: &str, rules: &[Rule], n: usize) -> (Vec<Amb>, bool, Vec<usize>) {
    let amb = ambiguities(rules);
    let ok = amb.iter().all(|x| { let e = resolve(rules, alph, x); e[0].0 == e[1].0 });
    let counts: Vec<usize> = (0..=n).map(|d| irreducible(rules, alph, d).len()).collect();
    let rs: Vec<String> = rules.iter().map(|(l, f)| format!("{} -> {}", l, show(f, alph))).collect();
    let an: Vec<String> = amb.iter().map(|x| x.0.clone()).collect();
    println!("{}: rules {}; ambiguities {}; all resolve: {}", name, rs.join(", "), if an.is_empty() { "none".into() } else { an.join(", ") }, yn(ok));
    println!("  irreducible words by degree 0..{}: {}", n, counts.iter().map(|c| c.to_string()).collect::<Vec<_>>().join(", "));
    let (mut s1, mut s2) = (an, clashes(rules, alph)); s1.sort(); s2.sort(); assert!(s1 == s2); // the ambiguity search against brute force
    (amb, ok, counts)
}
fn main() {
    let h = vec![rl("yx", &[("xy", 1), ("z", 1)]), rl("zx", &[("xz", 1)]), rl("zy", &[("yz", 1)])];
    let (amb, _, _) = system("Heisenberg, x < y < z", "xyz", &h, 3);
    let e = resolve(&h, "xyz", &amb[0]); let (l, r) = (e[0].0.clone(), e[1].0.clone());
    println!("  (zy)x: {}\n  z(yx): {}", e[0].1, e[1].1);
    let normal: Vec<String> = (0..4).flat_map(|d| irreducible(&h, "xyz", d)).collect();
    let srt = |w: &String| { let mut c: Vec<char> = w.chars().collect(); c.sort(); c.into_iter().collect::<String>() == *w };
    println!("  every irreducible word has the form x^i y^j z^l: {}", yn(normal.iter().all(srt)));
    let agree = (0..5).flat_map(|d| words("xyz", d)).all(|w| nf(pl(&[(&w, 1)]), &h, "xyz", false, None) == nf(pl(&[(&w, 1)]), &h, "xyz", true, None));
    println!("  leftmost and rightmost rewriting agree on all {} words of length <= 4: {}", (0..5).map(|d| 3i64.pow(d)).sum::<i64>(), yn(agree));
    let ops_h = |ch: char, k: &[i64]| -> Vec<(Vec<i64>, i64)> { match ch {
        'x' => vec![(vec![k[0] + 1, k[1]], 1)], 'z' => vec![(vec![k[0], k[1] + 1], 1)],
        _ => if k[0] != 0 { vec![(vec![k[0] - 1, k[1] + 1], k[0])] } else { vec![] } } };
    let f31: V = [(vec![3, 1], 1)].into_iter().collect();
    let (s1, s2) = (act(&ops_h, &pl(&[("zyx", 1)]), &f31), act(&ops_h, &l, &f31));
    let sh = |f: &V| show(&f.iter().map(|(k, a)| ("s".repeat(k[0] as usize) + &"t".repeat(k[1] as usize), *a)).collect(), "ts");
    println!("  as operators on Q[s, t] (x = times s, y = t d/ds, z = times t), on s^3t: zyx gives {}, {} gives {}", sh(&s1), show(&l, "xyz"), sh(&s2));
    let rows_h: Vec<V> = normal.iter().map(|w| { let mut row = V::new(); for m in 0..4 {
        for (k, a) in act(&ops_h, &pl(&[(w, 1)]), &[(vec![m, 0], 1)].into_iter().collect()) { row.insert(vec![m, k[0], k[1]], a); } } row }).collect();
    let rh = rank(rows_h); println!("  rank of the {} irreducible words as operators: {}", normal.len(), rh);
    let wr = vec![rl("dx", &[("xd", 1), ("", 1)])];
    system("Weyl, x < d", "xd", &wr, 3);
    let mut t = vec!["dxxx".to_string()]; let dx3 = nf(pl(&[("dxxx", 1)]), &wr, "xd", false, Some(&mut t));
    let ops_w = |ch: char, k: &[i64]| -> Vec<(Vec<i64>, i64)> { if ch == 'x' { vec![(vec![k[0] + 1], 1)] } else if k[0] != 0 { vec![(vec![k[0] - 1], k[0])] } else { vec![] } };
    let p: V = [(vec![0], 1), (vec![1], 2), (vec![2], 5)].into_iter().collect();
    let (w1, w2) = (act(&ops_w, &pl(&[("dxxx", 1)]), &p), act(&ops_w, &dx3, &p));
    println!("  {}; on p = 1 + 2t + 5t^2 both sides give {} and {}", t.join(" -> "), poly(&w1, "t"), poly(&w2, "t"));
    let nw: Vec<String> = (0..4).flat_map(|d| irreducible(&wr, "xd", d)).collect();
    let rw = rank(nw.iter().map(|w| { let mut row = V::new(); for m in 0..4 {
        for (k, a) in act(&ops_w, &pl(&[(w, 1)]), &[(vec![m], 1)].into_iter().collect()) { row.insert(vec![m, k[0]], a); } } row }).collect());
    println!("  rank of the {} irreducible words x^i d^j as operators on Q[t]: {}", nw.len(), rw);
    let qr = vec![rl("yx", &[("xy", 2)])];
    system("quantum plane, q = 2", "xy", &qr, 3);
    let q = nf(pl(&[("yyxxx", 1)]), &qr, "xy", false, None);
    let ops_q = |ch: char, k: &[i64]| -> Vec<(Vec<i64>, i64)> { if ch == 'x' { vec![(vec![k[0] + 1], 1)] } else { vec![(vec![k[0]], 1 << k[0])] } };
    let one_t: V = [(vec![0], 1), (vec![1], 1)].into_iter().collect();
    let (q1, q2) = (act(&ops_q, &pl(&[("yyxxx", 1)]), &one_t), act(&ops_q, &q, &one_t));
    println!("  y^2x^3 -> {}; on 1 + t both give {} and {}", show(&q, "xy"), poly(&q1, "t"), poly(&q2, "t"));
    let (_, _, ce) = system("x^2 = y^2 = 0", "xy", &[rl("xx", &[]), rl("yy", &[])], 4);
    let s = vec![rl("aa", &[("", 1)]), rl("bb", &[("", 1)]), rl("bab", &[("aba", 1)])];
    let (ambs, oks, _) = system("S_3, a < b", "ab", &s, 4); let perm = |c: char| if c == 'a' { [1usize, 0, 2] } else { [0, 2, 1] };
    let mul = |w: &String| { let mut g = [0usize, 1, 2]; for c in w.chars() { let pc = perm(c); g = [pc[g[0]], pc[g[1]], pc[g[2]]]; } g };
    let mut group: BTreeSet<[usize; 3]> = [[0, 1, 2]].into_iter().collect();
    loop { // closure: multiply until nothing new
        let new: BTreeSet<[usize; 3]> = group.iter().flat_map(|g| ['a', 'b'].map(|c| { let h = perm(c); [h[g[0]], h[g[1]], h[g[2]]] })).chain(group.iter().cloned()).collect();
        if new.len() == group.len() { break; } group = new; }
    let ns: Vec<String> = (0..5).flat_map(|d| irreducible(&s, "ab", d)).collect();
    let perms: BTreeSet<[usize; 3]> = ns.iter().map(mul).collect();
    let nshow: Vec<String> = ns.iter().map(|w| show(&pl(&[(w, 1)]), "ab")).collect();
    println!("  irreducible words {}; distinct permutations {}; group generated by (12), (23): {}", nshow.join(", "), perms.len(), group.len());
    let c = vec![rl("yx", &[("xy", 1)]), rl("yxx", &[("xxy", 1)])];  // a second, redundant rule whose leading word contains yx
    let (ambc, okc, cc) = system("inclusion, x < y", "xy", &c, 3);
    println!("  {}", resolve(&c, "xy", &ambc[0]).iter().map(|e| e.1.clone()).collect::<Vec<_>>().join("; "));
    let b = vec![rl("yx", &[("xy", 1), ("z", 1)]), rl("zy", &[("yz", 1)])];
    let (_, okb, _) = system("mistake 1, zx -> xz dropped", "xyz", &b, 3);
    let eb = resolve(&b, "xyz", &ambiguities(&b)[0]);
    let bad = (0..4).flat_map(|d| words("xyz", d)).filter(|w| nf(pl(&[(w, 1)]), &b, "xyz", false, None) != nf(pl(&[(w, 1)]), &b, "xyz", true, None)).count();
    println!("  zyx ends at {} one way and {} the other; words of length <= 3 where the strategies disagree: {}", show(&eb[0].0, "xyz"), show(&eb[1].0, "xyz"), bad);
    let (lr, mut w) = (vec![rl("x", &[("yx", 1)])], pl(&[("x", 1)]));  // x > yx if words compare letter by letter
    for _ in 0..10 { w = step(&w, &lr, "yx", false).unwrap(); }
    println!("mistake 2, dictionary order alone (x > yx), rule x -> yx: after 10 steps {}, still reducible: {}", show(&w, "yx"), yn(step(&w, &lr, "yx", false).is_some()));
    let nc: Vec<String> = (0..5).flat_map(|d| irreducible(&[rl("xx", &[]), rl("yy", &[]), rl("yx", &[("xy", 1)])], "xy", d)).collect();  // commuting
    println!("mistake 3, x^2 = y^2 = 0 with x, y commuting: basis {} = {} elements; as words up to degree 4: {}", nc.iter().map(|w| show(&pl(&[(w, 1)]), "xy")).collect::<Vec<_>>().join(", "), nc.len(), ce.iter().sum::<usize>());
    assert!(l == pl(&[("xyz", 1), ("zz", 1)]) && r == l && s1 == s2 && q1 == q2);   // rewriting against operators
    assert!(rh == normal.len() && rh == (0..4).map(|d| (d + 1) * (d + 2) / 2).sum::<usize>() && agree);
    assert!(dx3 == pl(&[("xxxd", 1), ("xx", 3)]) && w1 == w2 && rw == nw.len() && rw == 10);
    assert!(ns.len() == perms.len() && perms.len() == group.len() && group.len() == 6 && oks && ambs.iter().map(|x| x.0.as_str()).collect::<Vec<_>>() == ["aaa", "bbb", "bbab", "babb", "babab"]);
    assert!(okc && ambc == vec![("yxx".to_string(), 0, 1, 0, 0)] && cc == vec![1, 2, 3, 4]); // one inclusion, and it resolves
    assert!(eb[0].0 != eb[1].0 && !okb && bad > 0 && w == pl(&[("yyyyyyyyyyx", 1)]) && nc.len() == 4 && ce.iter().sum::<usize>() == 9);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
Heisenberg, x < y < z: rules yx -> xy + z, zx -> xz, zy -> yz; ambiguities zyx; all resolve: yes
  irreducible words by degree 0..3: 1, 3, 6, 10
  (zy)x: zyx -> yzx -> yxz -> xyz + z^2
  z(yx): zyx -> zxy + z^2 -> xzy + z^2 -> xyz + z^2
  every irreducible word has the form x^i y^j z^l: yes
  leftmost and rightmost rewriting agree on all 121 words of length <= 4: yes
  as operators on Q[s, t] (x = times s, y = t d/ds, z = times t), on s^3t: zyx gives 4s^3t^3, xyz + z^2 gives 4s^3t^3
  rank of the 20 irreducible words as operators: 20
Weyl, x < d: rules dx -> xd + 1; ambiguities none; all resolve: yes
  irreducible words by degree 0..3: 1, 2, 3, 4
  dxxx -> xdx^2 + x^2 -> x^2dx + 2x^2 -> x^3d + 3x^2; on p = 1 + 2t + 5t^2 both sides give 25t^4 + 8t^3 + 3t^2 and 25t^4 + 8t^3 + 3t^2
  rank of the 10 irreducible words x^i d^j as operators on Q[t]: 10
quantum plane, q = 2: rules yx -> 2xy; ambiguities none; all resolve: yes
  irreducible words by degree 0..3: 1, 2, 3, 4
  y^2x^3 -> 64x^3y^2; on 1 + t both give 256t^4 + 64t^3 and 256t^4 + 64t^3
x^2 = y^2 = 0: rules xx -> 0, yy -> 0; ambiguities xxx, yyy; all resolve: yes
  irreducible words by degree 0..4: 1, 2, 2, 2, 2
S_3, a < b: rules aa -> 1, bb -> 1, bab -> aba; ambiguities aaa, bbb, bbab, babb, babab; all resolve: yes
  irreducible words by degree 0..4: 1, 2, 2, 1, 0
  irreducible words 1, a, b, ab, ba, aba; distinct permutations 6; group generated by (12), (23): 6
inclusion, x < y: rules yx -> xy, yxx -> x^2y; ambiguities yxx; all resolve: yes
  irreducible words by degree 0..3: 1, 2, 3, 4
  yxx -> x^2y; yxx -> xyx -> x^2y
mistake 1, zx -> xz dropped: rules yx -> xy + z, zy -> yz; ambiguities zyx; all resolve: no
  irreducible words by degree 0..3: 1, 3, 7, 16
  zyx ends at yzx one way and zxy + z^2 the other; words of length <= 3 where the strategies disagree: 1
mistake 2, dictionary order alone (x > yx), rule x -> yx: after 10 steps y^10x, still reducible: yes
mistake 3, x^2 = y^2 = 0 with x, y commuting: basis 1, x, y, xy = 4 elements; as words up to degree 4: 9
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves Newman's lemma for any rewriting, the Weyl basis over ℚ, the trace fact for every size, and the card's worked numbers.

- Suppose rewriting always stops and is locally confluent. Then any two irreducible forms reached from one element are equal.
- Take the Weyl algebra $`A_1`$ over ℚ, with the one rule $`dx \to xd + 1`$. Then the words $`x^i d^j`$ are a basis of $`A_1`$.
- Take $`n \ge 1`$ and two $`n`$ by $`n`$ rational matrices $`D`$ and $`X`$. Then $`DX - XD`$ is never the identity matrix.
- In $`A_1`$, $`dx^3 = x^3d + 3x^2`$.
- Take $`p = 1 + 2t + 5t^2`$. Then $`(t^3p)'`$ and $`t^3p' + 3t^2p`$ both equal $`25t^4 + 8t^3 + 3t^2`$.
- In the Heisenberg algebra, the clash word $`zyx`$ equals $`xyz + z^2`$.
- In the quantum plane with $`q = 2`$, $`y^2x^3 = 64x^3y^2`$.
- Counting exponents, there are 1, 3, 6, 10 words $`x^iy^jz^l`$ in degrees 0 to 3, so 20 in all.
- Counting exponents, there are 10 words $`x^id^j`$ up to degree 3.
- Take $`a = (12)`$ and $`b = (23)`$ in $`S_3`$. Then $`a^2 = b^2 = 1`$ and $`aba = bab`$, and $`S_3`$ has 6 elements.

The diamond lemma in general, the Heisenberg and $`S_3`$ bases, and the ambiguity search are left to the Python and Rust checks.

```lean
-- Noncommutative Groebner bases and Bergman's diamond lemma: rewriting that always stops and is locally confluent gives one normal form (Newman's lemma), the single rule dx -> xd + 1 makes the words x^i d^j a basis of the Weyl algebra, no square rational matrices satisfy DX - XD = I, and the card's rewrites hold in the presented algebras.
import Mathlib.Algebra.FreeAlgebra
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.LinearAlgebra.LinearIndependent.Defs
import Mathlib.LinearAlgebra.Span.Defs
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.Data.Fintype.Perm
import Mathlib.Algebra.MvPolynomial.PDeriv
import Mathlib.RingTheory.MvPolynomial.Basic

open Polynomial

/-! ### The presented algebras of the card, over ℚ, one rule per relation -/

/-- The Weyl rule on ℚ⟨x, d⟩ (x = letter 0, d = letter 1): dx → xd + 1. -/
inductive WeylRule : FreeAlgebra ℚ (Fin 2) → FreeAlgebra ℚ (Fin 2) → Prop
  | dx : WeylRule (FreeAlgebra.ι ℚ 1 * FreeAlgebra.ι ℚ 0) (FreeAlgebra.ι ℚ 0 * FreeAlgebra.ι ℚ 1 + 1)

/-- The first Weyl algebra A_1 = ℚ⟨x, d⟩ / (dx - xd - 1). -/
abbrev WeylAlg := RingQuot WeylRule

/-- The letter x in A_1. -/
noncomputable def wx : WeylAlg := RingQuot.mkAlgHom ℚ WeylRule (FreeAlgebra.ι ℚ 0)

/-- The letter d in A_1. -/
noncomputable def wd : WeylAlg := RingQuot.mkAlgHom ℚ WeylRule (FreeAlgebra.ι ℚ 1)

/-- The Heisenberg rules on ℚ⟨x, y, z⟩ (letters 0, 1, 2): yx → xy + z, zx → xz, zy → yz. -/
inductive HeisRule : FreeAlgebra ℚ (Fin 3) → FreeAlgebra ℚ (Fin 3) → Prop
  | yx : HeisRule (FreeAlgebra.ι ℚ 1 * FreeAlgebra.ι ℚ 0)
      (FreeAlgebra.ι ℚ 0 * FreeAlgebra.ι ℚ 1 + FreeAlgebra.ι ℚ 2)
  | zx : HeisRule (FreeAlgebra.ι ℚ 2 * FreeAlgebra.ι ℚ 0) (FreeAlgebra.ι ℚ 0 * FreeAlgebra.ι ℚ 2)
  | zy : HeisRule (FreeAlgebra.ι ℚ 2 * FreeAlgebra.ι ℚ 1) (FreeAlgebra.ι ℚ 1 * FreeAlgebra.ι ℚ 2)

/-- The quantum plane rule with q = 2 on ℚ⟨x, y⟩ (letters 0, 1): yx → 2xy. -/
inductive QPlaneRule : FreeAlgebra ℚ (Fin 2) → FreeAlgebra ℚ (Fin 2) → Prop
  | yx : QPlaneRule (FreeAlgebra.ι ℚ 1 * FreeAlgebra.ι ℚ 0)
      ((2 : ℚ) • (FreeAlgebra.ι ℚ 0 * FreeAlgebra.ι ℚ 1))

/-! ### Helper lemmas -/

theorem wd_wx : wd * wx = wx * wd + 1 := by
  have := RingQuot.mkAlgHom_rel ℚ WeylRule.dx
  simp only [map_mul, map_add, map_one] at this
  exact this

theorem wd_wx_pow (k : ℕ) : wd * wx ^ (k + 1) = wx ^ (k + 1) * wd + ((k : ℚ) + 1) • wx ^ k := by
  induction k with
  | zero => simpa using wd_wx
  | succ k ih =>
    rw [pow_succ wx (k+1), ← mul_assoc, ih, add_mul, mul_assoc, wd_wx, smul_mul_assoc, ← pow_succ,
      mul_add, mul_one, ← mul_assoc, ← pow_succ]
    simp only [Nat.cast_succ, add_smul, one_smul]
    abel

noncomputable def Lx : Module.End ℚ (MvPolynomial (Fin 2) ℚ) := LinearMap.mulLeft ℚ (MvPolynomial.X 0)
noncomputable def Ld : Module.End ℚ (MvPolynomial (Fin 2) ℚ) :=
  LinearMap.mulLeft ℚ (MvPolynomial.X 1) + (MvPolynomial.pderiv 0 : Derivation ℚ (MvPolynomial (Fin 2) ℚ) _).toLinearMap

noncomputable def weylRep : WeylAlg →ₐ[ℚ] Module.End ℚ (MvPolynomial (Fin 2) ℚ) :=
  RingQuot.liftAlgHom ℚ ⟨FreeAlgebra.lift ℚ ![Lx, Ld], by
    intro a b h
    cases h
    simp only [map_mul, map_add, map_one, FreeAlgebra.lift_ι_apply]
    refine LinearMap.ext fun f => ?_
    simp [Lx, Ld, Derivation.leibniz]
    ring⟩

theorem weylRep_wx : weylRep wx = Lx := by
  simp [weylRep, wx]
theorem weylRep_wd : weylRep wd = Ld := by
  simp [weylRep, wd]

theorem Ld_pow_one (j : ℕ) : (Ld ^ j) 1 = (MvPolynomial.X 1 : MvPolynomial (Fin 2) ℚ) ^ j := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [pow_succ', Module.End.mul_apply, ih]
    simp [Ld, Derivation.leibniz_pow, pow_succ']

theorem Lx_pow_apply (i : ℕ) (g : MvPolynomial (Fin 2) ℚ) : (Lx ^ i) g = MvPolynomial.X 0 ^ i * g := by
  induction i with
  | zero => simp
  | succ i ih =>
    rw [pow_succ', Module.End.mul_apply, ih]
    simp [Lx, pow_succ', mul_assoc]

theorem weyl_lin_indep : LinearIndependent ℚ (fun p : ℕ × ℕ => wx ^ p.1 * wd ^ p.2) := by
  let ev : WeylAlg →ₗ[ℚ] MvPolynomial (Fin 2) ℚ :=
    (LinearMap.applyₗ (1 : MvPolynomial (Fin 2) ℚ)).comp weylRep.toLinearMap
  apply LinearIndependent.of_comp ev
  let g : ℕ × ℕ → (Fin 2 →₀ ℕ) := fun p => Finsupp.single 0 p.1 + Finsupp.single 1 p.2
  have hg : Function.Injective g := by
    intro p q h
    have h0 := DFunLike.congr_fun h 0
    have h1 := DFunLike.congr_fun h 1
    simp [g] at h0 h1
    exact Prod.ext h0 h1
  have key := (MvPolynomial.basisMonomials (Fin 2) ℚ).linearIndependent.comp g hg
  convert key using 1
  funext p
  simp only [Function.comp_apply, ev, LinearMap.comp_apply, AlgHom.toLinearMap_apply,
    LinearMap.applyₗ_apply_apply, map_mul, map_pow, weylRep_wx, weylRep_wd, Module.End.mul_apply,
    Ld_pow_one, Lx_pow_apply, MvPolynomial.coe_basisMonomials, g, MvPolynomial.X_pow_eq_monomial, MvPolynomial.monomial_mul_monomial,
    mul_one]

theorem weyl_span :
    Submodule.span ℚ (Set.range (fun p : ℕ × ℕ => wx ^ p.1 * wd ^ p.2)) = ⊤ := by
  set S := Submodule.span ℚ (Set.range (fun p : ℕ × ℕ => wx ^ p.1 * wd ^ p.2)) with hS
  have mem : ∀ i j, wx ^ i * wd ^ j ∈ S := fun i j => Submodule.subset_span ⟨(i, j), rfl⟩
  have closed : ∀ w : WeylAlg, (∀ i j, w * (wx ^ i * wd ^ j) ∈ S) → ∀ s ∈ S, w * s ∈ S := by
    intro w hw s hs
    induction hs using Submodule.span_induction with
    | mem t ht =>
      obtain ⟨⟨i, j⟩, rfl⟩ := ht
      exact hw i j
    | zero => simp
    | add a b _ _ ha hb => rw [mul_add]; exact S.add_mem ha hb
    | smul c a _ ha => rw [mul_smul_comm]; exact S.smul_mem c ha
  have hx : ∀ s ∈ S, wx * s ∈ S := closed wx (fun i j => by
    rw [← mul_assoc, ← pow_succ']; exact mem _ _)
  have hd : ∀ s ∈ S, wd * s ∈ S := closed wd (fun i j => by
    cases i with
    | zero => rw [pow_zero, one_mul, ← pow_succ']; simpa using mem 0 (j + 1)
    | succ k =>
      rw [← mul_assoc, wd_wx_pow, add_mul, mul_assoc, ← pow_succ', smul_mul_assoc]
      exact S.add_mem (mem _ _) (S.smul_mem _ (mem _ _)))
  have hall : ∀ w : WeylAlg, ∀ s ∈ S, w * s ∈ S := by
    intro w
    obtain ⟨f, rfl⟩ := RingQuot.mkAlgHom_surjective ℚ WeylRule w
    induction f using FreeAlgebra.induction with
    | grade0 r =>
      intro s hs
      rw [AlgHom.commutes, ← Algebra.smul_def]
      exact S.smul_mem r hs
    | grade1 i =>
      fin_cases i
      · exact hx
      · exact hd
    | mul a b ha hb =>
      intro s hs
      rw [map_mul, mul_assoc]
      exact ha _ (hb s hs)
    | add a b ha hb =>
      intro s hs
      rw [map_add, add_mul]
      exact S.add_mem (ha s hs) (hb s hs)
  rw [eq_top_iff]
  intro w _
  have := hall w 1 (by simpa using mem 0 0)
  simpa using this

#print axioms wd_wx
#print axioms wd_wx_pow
#print axioms Lx
#print axioms Ld
#print axioms weylRep
#print axioms weylRep_wx
#print axioms weylRep_wd
#print axioms Ld_pow_one
#print axioms Lx_pow_apply
#print axioms weyl_lin_indep
#print axioms weyl_span

/-! ### Theorems -/

/-- Newman's lemma, as proved on the card: if rewriting never runs forever and any two one-step
rewrites of the same element can be rewritten further to a common element, then any two
irreducible forms reached from one element are equal. -/
theorem newman_lemma {α : Type*} (r : α → α → Prop)
    (hstop : WellFounded (fun a b => r b a))
    (hlocal : ∀ e e₁ e₂, r e e₁ → r e e₂ →
      ∃ e₃, Relation.ReflTransGen r e₁ e₃ ∧ Relation.ReflTransGen r e₂ e₃)
    (e N₁ N₂ : α) (h₁ : Relation.ReflTransGen r e N₁) (h₂ : Relation.ReflTransGen r e N₂)
    (hN₁ : ∀ y, ¬ r N₁ y) (hN₂ : ∀ y, ¬ r N₂ y) : N₁ = N₂ := by
  have hex : ∀ a, ∃ N, Relation.ReflTransGen r a N ∧ ∀ y, ¬ r N y := by
    intro a
    induction a using hstop.induction with
    | _ a ih =>
      by_cases h : ∃ y, r a y
      · obtain ⟨y, hy⟩ := h
        obtain ⟨N, hN, hNn⟩ := ih y hy
        exact ⟨N, Relation.ReflTransGen.head hy hN, hNn⟩
      · push Not at h
        exact ⟨a, Relation.ReflTransGen.refl, h⟩
  induction e using hstop.induction generalizing N₁ N₂ with
  | _ e ih =>
    rcases h₁.cases_head with rfl | ⟨e₁, he₁, h₁'⟩
    · rcases h₂.cases_head with rfl | ⟨e₂, he₂, _⟩
      · rfl
      · exact absurd he₂ (hN₁ e₂)
    rcases h₂.cases_head with rfl | ⟨e₂, he₂, h₂'⟩
    · exact absurd he₁ (hN₂ e₁)
    obtain ⟨e₃, h13, h23⟩ := hlocal e e₁ e₂ he₁ he₂
    obtain ⟨N₃, h3, hN₃⟩ := hex e₃
    have a1 := ih e₁ he₁ N₁ N₃ h₁' (h13.trans h3) hN₁ hN₃
    have a2 := ih e₂ he₂ N₂ N₃ h₂' (h23.trans h3) hN₂ hN₃
    rw [a1, a2]

/-- The diamond lemma on the Weyl algebra: the single rule dx → xd + 1 has no ambiguity, so the
irreducible words x^i d^j are a basis of A_1 = ℚ⟨x, d⟩ / (dx - xd - 1): they are linearly
independent over ℚ and span A_1. -/
theorem weyl_words_x_pow_d_pow_basis :
    LinearIndependent ℚ (fun p : ℕ × ℕ => wx ^ p.1 * wd ^ p.2) ∧
      Submodule.span ℚ (Set.range (fun p : ℕ × ℕ => wx ^ p.1 * wd ^ p.2)) = ⊤ := by
  exact ⟨weyl_lin_indep, weyl_span⟩

/-- No pair of n by n rational matrices, n ≥ 1, satisfies DX - XD = I: the left side has
trace 0 and the identity has trace n. -/
theorem no_rational_matrices_dx_sub_xd_eq_one (n : ℕ) (hn : 0 < n)
    (X D : Matrix (Fin n) (Fin n) ℚ) : D * X - X * D ≠ 1 := by
  intro h
  have := congrArg Matrix.trace h
  rw [Matrix.trace_sub, Matrix.trace_mul_comm, sub_self, Matrix.trace_one, Fintype.card_fin] at this
  have : (n : ℚ) ≠ 0 := by exact_mod_cast hn.ne'
  simp_all

/-! ### The card's worked examples -/

/-- Weyl algebra: d x^3 = x^3 d + 3x^2. -/
example : wd * wx ^ 3 = wx ^ 3 * wd + 3 * wx ^ 2 := by
  have := wd_wx_pow 2
  rw [this]
  norm_num [Algebra.smul_def]
  exact congrArg (· * wx ^ 2) (map_ofNat (algebraMap ℚ WeylAlg) 3)

/-- Weyl operators on p = 1 + 2t + 5t^2: d(t^3 p) = 25t^4 + 8t^3 + 3t^2. -/
example : derivative ((X : ℚ[X]) ^ 3 * (1 + 2 * X + 5 * X ^ 2)) =
    25 * X ^ 4 + 8 * X ^ 3 + 3 * X ^ 2 := by
  simp only [derivative_mul, derivative_X_pow, derivative_add, derivative_one, derivative_X,
    derivative_ofNat, zero_mul, zero_add, mul_one, Nat.cast_ofNat, map_ofNat]
  ring

/-- Weyl operators on p = 1 + 2t + 5t^2: t^3 p' + 3t^2 p = 25t^4 + 8t^3 + 3t^2. -/
example : (X : ℚ[X]) ^ 3 * derivative (1 + 2 * X + 5 * X ^ 2) + 3 * X ^ 2 * (1 + 2 * X + 5 * X ^ 2) =
    25 * X ^ 4 + 8 * X ^ 3 + 3 * X ^ 2 := by
  simp only [derivative_mul, derivative_X_pow, derivative_add, derivative_one, derivative_X,
    derivative_ofNat, zero_mul, zero_add, mul_one, Nat.cast_ofNat, map_ofNat]
  ring

/-- Heisenberg algebra: the overlap zyx resolves to xyz + z^2. -/
example :
    let x := RingQuot.mkAlgHom ℚ HeisRule (FreeAlgebra.ι ℚ 0)
    let y := RingQuot.mkAlgHom ℚ HeisRule (FreeAlgebra.ι ℚ 1)
    let z := RingQuot.mkAlgHom ℚ HeisRule (FreeAlgebra.ι ℚ 2)
    z * y * x = x * y * z + z ^ 2 := by
  intro x y z
  have hyx : y * x = x * y + z := by
    have := RingQuot.mkAlgHom_rel ℚ HeisRule.yx
    simp only [map_mul, map_add] at this
    exact this
  have hzx : z * x = x * z := by
    have := RingQuot.mkAlgHom_rel ℚ HeisRule.zx
    simp only [map_mul] at this
    exact this
  have hzy : z * y = y * z := by
    have := RingQuot.mkAlgHom_rel ℚ HeisRule.zy
    simp only [map_mul] at this
    exact this
  rw [mul_assoc, hyx, mul_add, ← mul_assoc, hzx, mul_assoc, hzy, ← mul_assoc, sq]

/-- Quantum plane with q = 2: y^2 x^3 = 2^6 x^3 y^2 = 64 x^3 y^2. -/
example :
    let x := RingQuot.mkAlgHom ℚ QPlaneRule (FreeAlgebra.ι ℚ 0)
    let y := RingQuot.mkAlgHom ℚ QPlaneRule (FreeAlgebra.ι ℚ 1)
    y ^ 2 * x ^ 3 = (64 : ℚ) • (x ^ 3 * y ^ 2) := by
  intro x y
  have hyx : y * x = (2 : ℚ) • (x * y) := by
    have := RingQuot.mkAlgHom_rel ℚ QPlaneRule.yx
    simp only [map_mul, map_smul] at this
    exact this
  have hk : ∀ k : ℕ, y * x ^ k = ((2 : ℚ) ^ k) • (x ^ k * y) := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      rw [pow_succ, ← mul_assoc, ih, smul_mul_assoc, mul_assoc, hyx, mul_smul_comm, smul_smul,
        ← mul_assoc, ← pow_succ, pow_succ (2 : ℚ)]
  rw [sq, mul_assoc, hk, mul_smul_comm, ← mul_assoc, hk, smul_mul_assoc, smul_smul, mul_assoc, ← sq]
  norm_num

/-- q^(ij) with q = 2, i = 3, j = 2 is 64. -/
example : (2 : ℕ) ^ (3 * 2) = 64 := by norm_num

/-- Heisenberg basis words x^i y^j z^l: 1, 3, 6, 10 in degrees 0 to 3, 20 in all. -/
example : ((List.range 4).map (fun n =>
    ((Finset.range 4 ×ˢ Finset.range 4 ×ˢ Finset.range 4).filter
      (fun p : ℕ × ℕ × ℕ => p.1 + p.2.1 + p.2.2 = n)).card)) = [1, 3, 6, 10] := by
  decide

example : ((Finset.range 4 ×ˢ Finset.range 4 ×ˢ Finset.range 4).filter
    (fun p : ℕ × ℕ × ℕ => p.1 + p.2.1 + p.2.2 ≤ 3)).card = 20 := by
  decide

/-- Weyl basis words x^i d^j: 1, 2, 3, 4 in degrees 0 to 3, 10 in all. -/
example : ((Finset.range 4 ×ˢ Finset.range 4).filter (fun p : ℕ × ℕ => p.1 + p.2 ≤ 3)).card = 10 := by
  decide

/-- S_3: the transpositions a = (0 1), b = (1 2) satisfy a^2 = b^2 = 1 and aba = bab,
and the group has 6 elements, matching the 6 irreducible words 1, a, b, ab, ba, aba. -/
example :
    let a : Equiv.Perm (Fin 3) := Equiv.swap 0 1
    let b : Equiv.Perm (Fin 3) := Equiv.swap 1 2
    a * a = 1 ∧ b * b = 1 ∧ a * b * a = b * a * b := by
  decide

example : Fintype.card (Equiv.Perm (Fin 3)) = 6 := by decide

#print axioms newman_lemma
#print axioms weyl_words_x_pow_d_pow_basis
#print axioms no_rational_matrices_dx_sub_xd_eq_one
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'wd_wx' depends on axioms: [propext, Classical.choice, Quot.sound]
'wd_wx_pow' depends on axioms: [propext, Classical.choice, Quot.sound]
'Lx' depends on axioms: [propext, Classical.choice, Quot.sound]
'Ld' depends on axioms: [propext, Classical.choice, Quot.sound]
'weylRep' depends on axioms: [propext, Classical.choice, Quot.sound]
'weylRep_wx' depends on axioms: [propext, Classical.choice, Quot.sound]
'weylRep_wd' depends on axioms: [propext, Classical.choice, Quot.sound]
'Ld_pow_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'Lx_pow_apply' depends on axioms: [propext, Classical.choice, Quot.sound]
'weyl_lin_indep' depends on axioms: [propext, Classical.choice, Quot.sound]
'weyl_span' depends on axioms: [propext, Classical.choice, Quot.sound]
'newman_lemma' depends on axioms: [propext, Classical.choice, Quot.sound]
'weyl_words_x_pow_d_pow_basis' depends on axioms: [propext, Classical.choice, Quot.sound]
'no_rational_matrices_dx_sub_xd_eq_one' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> Guess first, then run it. The asserts are pinned to the printed examples, so expect three of these four to stop the program.
> - **Make x and y commute.** In `H`, change `{"xy": 1, "z": 1}` to `{"xy": 1}`. Guess first: does $`zyx`$ still resolve? It does, at $`xyz`$, and the counts stay 1, 3, 6, 10: this is the polynomial ring $`\mathbb{Q}[x, y, z]`$. The first closing assert stops the run, since $`z^2`$ is gone.
> - **Lose the braid relation.** In `S`, delete the rule `("bab", {"aba": 1})`. Guess first: how many irreducible words? Only alternating words remain, 1, 2, 2, 2, 2 by degree, without end: the infinite dihedral group. The fourth closing assert stops the run.
> - **A different quantum scalar.** Set `Q` to `[("yx", {"xy": 3})]` and the operator `2 ** k` to `3 ** k`. Guess first: $`y^2x^3 \to 729x^3y^2`$, since $`3^6 = 729`$; the operator check still agrees.
> - **Forget the 1 in the Weyl rule.** In `W`, change `{"xd": 1, "": 1}` to `{"xd": 1}`. Guess first: $`dx^3 \to x^3d`$, and on p the operators give $`25t^4 + 8t^3 + 3t^2`$ against $`10t^4 + 2t^3`$. The third closing assert stops the run.

---

## The usual mistake

> [!warning]
> **Checking one clash per pair of rules, as in the commutative case.** Words can overlap at either end, in more than one way, and with themselves. The three $`S_3`$ rules $`aa \to 1`$, $`bb \to 1`$, $`bab \to aba`$ give five ambiguities, not three: $`aaa`$, $`bbb`$, $`bbab`$, $`babb`$ and $`babab`$. Three of them are a rule clashing with itself.
>
> - **Trusting the irreducible words without the test.** Drop $`zx \to xz`$ from the Heisenberg rules and $`zyx`$ has two irreducible answers, $`yzx`$ and $`zxy + z^2`$, whose difference is 0 in the algebra.
> - **Ordering words by dictionary alone.** It ranks $`x > yx > yyx`$, so the rule $`x \to yx`$ runs forever: $`y^{10}x`$ after 10 steps.
> - **Letting letters commute.** In $`x^2 = y^2 = 0`$ the commutative count is 4 elements; the true algebra has 9 basis words up to degree 4 and infinitely many in all.

---

## Where you meet it in real life

- **Quantum mechanics.** Position and momentum obey a rule like $`dx = xd + 1`$ (with the 1 replaced by $`-i\hbar`$, where ħ is the reduced Planck constant). Writing every product with positions left of momenta is the normal form of the Weyl algebra, and the diamond lemma guarantees it is unique.
- **Presentations of groups.** Rewriting words in a group's generators by rules is the Knuth-Bendix method for the word problem: deciding whether a word equals 1. The $`S_3`$ rules here are a complete system of that kind.
- **Quantum groups.** Variables that commute up to a scalar, $`yx = qxy`$, are the simplest quantum spaces. The basis $`x^iy^j`$ comes straight from the lemma.
- **Lie theory.** Bergman's short proof of the Poincaré-Birkhoff-Witt theorem, which gives a basis of a Lie algebra's enveloping algebra, checks one overlap per triple of generators by this lemma.

> **Say it back**
> Order the words of a free algebra by degree, then letter by letter. Turn each relation into a rule that rewrites its largest word into smaller words. Rewriting then always stops, and Newman's lemma says the answer is unique if every one-step clash rejoins. Clashes happen only where two leading words overlap or one contains the other, so a finite check settles it. When every one resolves, the irreducible words form a basis: $`x^id^j`$ for the Weyl algebra, $`x^iy^jz^l`$ for the Heisenberg algebra, six words for $`S_3`$.

---

## What this builds on

- [The Weyl algebra](02-weyl-algebras-and-differential-operators.md): the house example $`dx = xd + 1`$ and its action on polynomials, which this card turns into a basis proof.
- [Ore extensions](01-ore-extensions-and-skew-polynomial-rings.md): rings built one variable at a time with a twisted commutation rule; the quantum plane and the Weyl algebra are both of this kind.
- [Monomial orders](../01-Polynomial%20Systems/02-monomial-orders-and-division.md): what an order on terms must satisfy, here carried over to words.
- [Grobner bases](../01-Polynomial%20Systems/03-grobner-bases-and-buchberger.md): S-polynomials and Buchberger's criterion, the commutative version of resolving ambiguities.
- [Normal forms](../01-Polynomial%20Systems/04-reduced-grobner-bases-and-ideal-membership.md): the remainder that is the same whichever way the division runs.
- [Two-sided ideals and simple rings](../12-Noncommutative%20Rings/02-two-sided-ideals-simple-rings-and-primitive-ideals.md): the ideal I the rules generate.

## Where this goes next

- [Completing a noncommutative Groebner basis](07-noncommutative-buchberger-and-infinite-groebner-bases.md): the next card, which adds the difference of each failed clash as a new rule and shows when the process never ends.
- [Global dimension](08-global-dimension-of-rings.md): homological size of rings such as the Weyl algebra, whose bases come from this card.
- [Hochschild cohomology](09-hochschild-cohomology.md): deformations of an algebra, where a commuting rule $`yx = xy`$ is bent to $`yx = qxy`$ and the diamond lemma keeps the basis.
- [Quaternion algebras over Q](10-quaternion-algebras-over-the-rationals.md): the rules $`i^2 = a`$, $`j^2 = b`$, $`ji = -ij`$ give the basis $`1, i, j, ij`$ by the same test.
- [Universal enveloping algebras](../14-Representations%20of%20Algebras%20and%20Hopf%20Algebras/08-universal-enveloping-algebras-and-primitive-elements.md): the Poincaré-Birkhoff-Witt basis, proved by one overlap per triple of generators.

The lemma checks a given rule set. It leaves open how to find a rule set that passes, and whether a finite one exists: some finitely presented algebras have none for any order, because no algorithm decides equality of their elements.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Bergman, George M. "The diamond lemma for ring theory." *Advances in Mathematics* 29 (1978): 178–218. [doi:10.1016/0001-8708(78)90010-5](https://doi.org/10.1016/0001-8708(78)90010-5). The lemma as stated here, its proof by reduction-unique elements, and many worked algebras.
- Newman, M. H. A. "On theories with a combinatorial definition of 'equivalence'." *Annals of Mathematics* 43 (1942): 223–243. [doi:10.2307/1968867](https://doi.org/10.2307/1968867). The lemma that local agreement plus termination gives a unique answer.
- Mora, Ferdinando. "Groebner bases for non-commutative polynomial rings." In *Algebraic Algorithms and Error-Correcting Codes (AAECC-3)*, Lecture Notes in Computer Science 229. Springer, 1986, 353–362. [doi:10.1007/3-540-16776-5_740](https://doi.org/10.1007/3-540-16776-5_740). Noncommutative Groebner bases and their completion procedure.
- Ufnarovskij, V. A. "Combinatorial and asymptotic methods in algebra." In *Algebra VI*, Encyclopaedia of Mathematical Sciences 57. Springer, 1995, 1–196. [doi:10.1007/978-3-662-06292-0_1](https://doi.org/10.1007/978-3-662-06292-0_1). A survey of words, normal forms, overlaps and growth.

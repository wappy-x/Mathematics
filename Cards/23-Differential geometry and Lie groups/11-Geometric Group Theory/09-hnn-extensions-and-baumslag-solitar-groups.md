# HNN extensions: make two isomorphic subgroups conjugate by adding one new letter, Britton's lemma for when a word is trivial, and the Baumslag-Solitar group <a, t | t a t^-1 = a^2>

[Syllabus](../../../SYLLABUS.md) → [Differential geometry and Lie groups](../README.md) → [Geometric Group Theory](../README.md#s11) → HNN extensions

---

## General Overview

Take two moves on the number line. Move a shifts every point right by 1. Move t doubles every point: it sends x to 2x.

Follow the point 5 through three moves: halve it, shift it, double it. Halving gives 5/2, shifting gives 7/2, doubling gives 7. The point moved right by 2, which is two shifts. This holds for every starting point, so in symbols $`t\,a\,t^{-1} = a^2`$. Here $`t^{-1}`$ is the undo of t (halving), and a product of moves is read right to left, like functions.

The moves a and t with that one rule make the **Baumslag-Solitar group** $`BS(1, 2)`$. Its members are exactly the maps $`x \mapsto 2^k x + b`$, with k a whole number and b a fraction whose bottom is a power of 2, such as 3/8.

This is one case of the **HNN extension**, named for Higman, Neumann and Neumann (1949). Take a group G with two subgroups (smaller groups inside it) A and B that match one for one. Add a new letter t and the rule that t carries each member of A onto its match. Here G is the shifts $`a^k`$, A is all of them, and B is the even shifts. [Amalgamated free products](08-amalgamated-free-products-and-sl2z.md) glue two groups together, as in the modular group $`SL(2, \mathbb{Z})`$ of 2-by-2 whole-number matrices with determinant 1; an HNN extension glues one group to itself.

The risk is collapse: the new rule could force members of G to equal 1. **Britton's lemma** rules it out. A word that equals 1 must contain a **pinch**: t, a member of A, then $`t^{-1}`$, or the mirror case with B. That test decides every word in $`BS(1, 2)`$.

**An HNN extension adds one letter t that carries a subgroup A onto a matching subgroup B, and Britton's lemma says a word with t in it equals 1 only if it contains a pinch, so the old group survives intact inside the new one.**

**What kind of fact this is:** a construction (a definition), carrying theorems. Britton's lemma and the embedding of every countable group in a group made by two elements are proved in folds in Why it works. Higman's embedding theorem is stated with its source, not proved.

### The picture: one word, two pinches

```mermaid
flowchart LR
    W["t⁻¹ a t a t⁻¹ a⁻¹ t a⁻¹"] -->|"pinch t a t⁻¹ becomes a²"| X["t⁻¹ a² t a⁻¹"]
    X -->|"pinch t⁻¹ a² t becomes a"| Y["a a⁻¹"]
    Y -->|"cancel"| Z["1, the do-nothing map"]
```

The word $`w_1 = t^{-1} a\, t\, a\, t^{-1} a^{-1} t\, a^{-1}`$ looks tangled. Two pinches and one cancellation show it is the do-nothing map.

---

## The formula

A **presentation** $`\langle \text{letters} \mid \text{rules} \rangle`$ names a group by its letters and the words forced to equal each other ([Van Kampen's theorem](../../17-Topology/04-Homotopy/06-van-kampens-theorem.md) builds these). An **isomorphism** $`\varphi: A \to B`$ is a one-to-one, onto relabelling that keeps the group operation.

The HNN extension of G along $`\varphi`$:

```math
G*_{\varphi} = \langle\, G,\; t \;\mid\; t\,h\,t^{-1} = \varphi(h) \text{ for every } h \text{ in } A \,\rangle
```

**Read it aloud:** take all of G, add one new letter t, and add the rule that t, then a member of A, then t undone, equals that member's match in B.

The rule says t **conjugates** A onto B: seen through t, each member of A looks like its match. Our $`BS(1, 2)`$ is $`G = \mathbb{Z}`$ (the powers $`a^j`$, j steps of a), $`A = G`$, $`B`$ the even powers, $`\varphi(a^j) = a^{2j}`$.

Britton's lemma, for a word that uses t at least once ($`r \ge 1`$):

```math
g_0\, t^{e_1} g_1\, t^{e_2} \cdots t^{e_r} g_r = 1 \;\Longrightarrow\; \text{some } t^{e_i} g_i\, t^{e_{i+1}} \text{ is } t\,(A)\,t^{-1} \text{ or } t^{-1}(B)\,t
```

**Read it aloud:** if a word with at least one t equals 1, then somewhere a t, a member of A and a $`t^{-1}`$ sit side by side, or a $`t^{-1}`$, a member of B and a t.

That side-by-side triple is a **pinch**. A pinch can be replaced by a member of G, removing two t-letters: $`t\,h\,t^{-1}`$ becomes $`\varphi(h)`$. In $`BS(1, 2)`$ every $`t\,a^j t^{-1}`$ is a pinch, but $`t^{-1} a^j t`$ is a pinch only when j is even.

The Baumslag-Solitar groups, for whole numbers m and n:

```math
BS(m, n) = \langle\, a,\; t \;\mid\; t\,a^m t^{-1} = a^n \,\rangle
```

**Read it aloud:** the letter t turns m steps of a into n steps of a.

The model of $`BS(1, 2)`$ on the line, with its **normal form**, a standard spelling. It is the only one for its member once c is odd or p = 0 or q = 0; without that, $`t^{-1} a^2 t`$ and $`a`$ spell one member:

```math
t^{-p}\, a^{c}\, t^{q} \;\longmapsto\; \left( x \mapsto 2^{\,q-p}\, x + \frac{c}{2^{p}} \right)
```

**Read it aloud:** double q times, shift by c, then undo p doublings; the result scales by $`2^{q-p}`$ and shifts by c over $`2^p`$.

With p = 3, c = 3, q = 5 this is $`x \mapsto 4x + 3/8`$, an 11-letter word.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`G`$ | the group being extended | the shifts $`a^j`$, a copy of $`\mathbb{Z}`$ | — |
| $`A`$, $`B`$; $`h`$ | two subgroups of G, matched by $`\varphi`$; a member of A | all shifts; even shifts | smaller A or B: fewer pinches, more distinct words |
| $`\varphi`$ | the isomorphism $`A \to B`$ | $`a^j \mapsto a^{2j}`$ | — |
| $`t`$, $`t^{-1}`$ | the new letter (the stable letter) and its undo; code writes T, A for $`t^{-1}`$, $`a^{-1}`$ | double; halve | — |
| $`G*_{\varphi}`$ | the HNN extension | $`BS(1, 2)`$ | — |
| $`g_i`$, $`e_i`$ | a word's pieces: members of G, and signs $`\pm 1`$ on t | in $`w_1`$: $`g_1 = a`$, $`e_1 = -1`$ | — |
| $`r`$ | how many t-letters a word holds | 4 in $`w_1`$ | each pinch lowers it by 2 |
| $`BS(m, n)`$ | t turns $`a^m`$ into $`a^n`$ | $`BS(1, 2)`$, $`BS(2, 3)`$ | — |
| $`p`$, $`c`$, $`q`$ | halvings, shifts, doublings in the normal form | 3, 3, 5 | q − p sets the scale |
| $`k`$, $`b`$; $`j`$ | the map $`x \mapsto 2^k x + b`$; a power of a, as in $`a^j`$ | 2 and 3/8 | — |
| $`w_1`$, $`w_2`$ | test words: $`w_1`$ in $`BS(1,2)`$, $`w_2 = t a t^{-1} a\, t a^{-1} t^{-1} a^{-1}`$ in $`BS(2,3)`$ | $`w_1 = 1`$, $`w_2 \ne 1`$ | — |
| $`\psi`$ | the map of $`BS(2,3)`$ to itself with $`a \mapsto a^2`$, $`t \mapsto t`$ | sends $`w_2`$ to 1 | — |

### When it holds

- **$`\varphi`$ is an isomorphism.** A rule $`t\,h\,t^{-1} = 1`$ from a map that is not one-to-one forces $`h = 1`$, so G collapses inside the new group.
- **The word uses t at least once.** A word with no t is a member of G and is decided inside G: $`a^{1024}`$ is not 1, though it contains no pinch.
- **The pinch test needs the subgroup check.** $`t^{-1} a\, t`$ looks like a pinch but is not one, since a is not in B. It equals $`x \mapsto x + 1/2`$, not a power of a.
- **Britton decides words only when G does.** The lemma becomes an algorithm when one can tell whether a member of G lies in A or in B. In $`BS(m, n)`$ that is divisibility by m or n.

---

## Why it works

### Step 0: push the old letters through the new one

The rule $`t\,h = \varphi(h)\,t`$ lets members of A pass through t from left to right, coming out as their matches. Members outside A leave a remainder behind.

So every word can be pushed into a standard shape. The proof then builds a concrete action of the new group on these shapes. If the action keeps the shapes apart, no hidden collapse can happen. This is the same trick [Amalgamated free products](08-amalgamated-free-products-and-sl2z.md) uses for the modular group.

### Step 1: the line gives a model of BS(1, 2)

Send a to the shift $`x \mapsto x + 1`$ and t to the doubling $`x \mapsto 2x`$. The overview showed $`t\,a\,t^{-1}`$ acts as $`x \mapsto x + 2`$, which is $`a^2`$.

A presentation's letters can go to any group members that obey its rules, and each word then has one value. So the shift and the doubling define a map from $`BS(1, 2)`$ onto the maps $`x \mapsto 2^k x + b`$.

It is onto. The shift by $`c/2^p`$ is $`t^{-p} a^c t^{p}`$, and $`t^q`$ supplies any scale.

### Step 2: the model is faithful, by pushing letters

Four moves follow from the rule $`t\,a\,t^{-1} = a^2`$:

- $`t\,a = a^2\, t`$ and $`t\,a^{-1} = a^{-2}\, t`$: each t moves right past a shift, doubling it.
- $`a\,t^{-1} = t^{-1} a^2`$ and $`a^{-1} t^{-1} = t^{-1} a^{-2}`$: each $`t^{-1}`$ moves left, doubling the shift.

Push every t right and every $`t^{-1}`$ left, cancelling $`t\,t^{-1}`$ and $`t^{-1} t`$ on contact. Every word ends as $`t^{-p} a^c t^q`$. Its map is $`x \mapsto 2^{q-p} x + c/2^p`$.

If that map does nothing, then $`q = p`$ and $`c = 0`$. The word is $`t^{-p} t^{p}`$, which is 1. So the only word sent to the do-nothing map is 1, and $`BS(1, 2)`$ *is* the group of maps $`x \mapsto 2^k x + c/2^p`$.

In the language of [Semidirect products](../../03-Algebra/08-Groups/12-semidirect-products.md): the fractions with power-of-2 bottoms, under addition, with $`\mathbb{Z}`$ acting by doubling.

### Step 3: Britton's lemma in general

Pushing in Step 2 never stalls, because $`A`$ is all of G. In general a member $`g`$ of G meets t and only its A-part passes. Choose one representative from each **coset** $`Ag`$ (a slid copy of A, as in [Cosets and Lagrange's theorem](../../03-Algebra/08-Groups/04-cosets-and-lagranges-theorem.md)) and write $`g = h s`$, with $`s`$ the representative. Then $`t\,g = \varphi(h)\, t\, s`$.

A **normal form** is a word $`g_0\, t^{e_1} s_1 \cdots t^{e_r} s_r`$ where each $`s_i`$ is a chosen representative (of A after t, of B after $`t^{-1}`$) and no $`t^{e} 1\, t^{-e}`$ appears.

<details>
<summary>Detailed proof: every member has exactly one normal form, and Britton's lemma follows</summary>

**Existence.** Push representatives from the right end leftwards as above. When $`t^{e} 1\, t^{-e}`$ appears, delete it and keep pushing. The number of t-letters drops, so this stops.

**Uniqueness.** Let $`\Omega`$ be the set of all normal forms. Make G act on $`\Omega`$ by multiplying the front piece $`g_0`$. Make t act on a form $`g_0\, t^{e_1} s_1 \cdots`$ by writing $`g_0 = h s`$:

$`\displaystyle t \cdot (h s\, t^{e_1} s_1 \cdots) = \begin{cases} \varphi(h)\, s_1\, t^{e_2} \cdots & \text{if } s = 1 \text{ and } e_1 = -1, \\ \varphi(h)\, t\, s\, t^{e_1} s_1 \cdots & \text{otherwise.} \end{cases}`$

Define the action of $`t^{-1}`$ the same way with B, $`\varphi^{-1}`$ and the B-representatives. A case check shows the two actions undo each other, so t acts as a bijection. Another shows $`t\,h\,t^{-1}`$ and $`\varphi(h)`$ act the same way on every form. So the letters' actions obey the rules, and the whole group $`G*_{\varphi}`$ acts on $`\Omega`$.

Apply a normal form $`\omega`$, read as a word, to the empty form 1. Working right to left, each letter extends the form by one piece, so the result is $`\omega`$ itself. Two different normal forms therefore act differently on 1, so they are different members.

**Britton's lemma.** Take a word with $`r \ge 1`$ t-letters and no pinch. Pushing it into normal form never removes a t, because removal needs $`t^{e} 1\, t^{-e}`$, which arises only from a pinch. So its normal form has $`r \ge 1`$ t-letters, while 1 has none. The word is not 1.

**G survives.** A member g of G is its own normal form with no t, so it equals 1 only if $`g = 1`$ in G. G sits inside $`G*_{\varphi}`$ unchanged, and A, B become conjugate there. Lyndon and Schupp, chapter IV, section 2, give the full case check.

</details>

### Step 4: deciding words in BS(m, n)

In $`BS(m, n)`$ the subgroup A is the multiples of m and B the multiples of n. A pinch is $`t\,a^j t^{-1}`$ with m dividing j, which becomes $`a^{jn/m}`$, or $`t^{-1} a^j t`$ with n dividing j, which becomes $`a^{jm/n}`$.

Remove pinches until none is left. If a t remains, the word is not 1, by Britton. If no t remains, the word is $`a^j`$, and it is 1 exactly when j = 0. The code runs this as one left-to-right pass with a stack, like cancelling brackets.

### Step 5: BS(2, 3) maps onto itself and loses something

A group is **Hopfian** when every onto map from the group to itself is also one-to-one. Finite groups are Hopfian, as are the integers.

In $`BS(2, 3)`$ define $`\psi`$ by $`a \mapsto a^2`$ and $`t \mapsto t`$. It obeys the rule: $`\psi(t a^2 t^{-1}) = t a^4 t^{-1} = (t a^2 t^{-1})^2 = a^6 = \psi(a^3)`$. So $`\psi`$ is a map of the group to itself.

It is onto. Its image holds $`a^2`$ and t, so it holds $`t a^2 t^{-1} = a^3`$, and so $`a = a^3 a^{-2}`$.

It kills $`w_2 = t a t^{-1} a\, t a^{-1} t^{-1} a^{-1}`$. Indeed $`\psi(w_2)`$ is the **commutator** $`x y x^{-1} y^{-1}`$ (1 exactly when x and y commute) of $`t a^2 t^{-1} = a^3`$ with $`a^2`$, and two powers of a commute.

Yet $`w_2 \ne 1`$. Its three inner triples are $`t\,a\,t^{-1}`$, $`t^{-1} a\, t`$ and $`t\,a^{-1} t^{-1}`$. None is a pinch, since 1 is not a multiple of 2 or of 3. Britton's lemma says $`w_2 \ne 1`$. So $`BS(2, 3)`$ is not Hopfian (Baumslag and Solitar, 1962).

<details>
<summary>Why no finite group can see that w2 is not 1</summary>

Map $`BS(2, 3)`$ into a finite group, and let N be the order of the image of a. The rule makes $`a^2`$ and $`a^3`$ conjugate, so they have the same order. That order is $`N/\gcd(2, N)`$ for one and $`N/\gcd(3, N)`$ for the other.

Equal orders force $`\gcd(2, N) = \gcd(3, N)`$, so both are 1. N is odd, so a is a power of $`a^2`$, and $`t a t^{-1}`$ is a power of $`t a^2 t^{-1} = a^3`$. That commutes with a, so $`w_2`$ maps to 1.

The code checks this in $`S_5`$, the 120 shuffles of five objects. The rule holds for 240 pairs: a = 1 with any of 120 choices of t, and each of 24 five-cycles a with 5 choices of t. In all 240, $`w_2`$ maps to 1. So $`BS(2, 3)`$ is not **residually finite** (some element dies in every finite image), matching Malcev's theorem: finitely generated residually finite groups are Hopfian.

</details>

### Step 6: every countable group sits in a group made by two letters

Higman, Neumann and Neumann invented the extension for this theorem. A group is **countable** when its members can be listed $`d_0 = 1, d_1, d_2, \ldots`$.

<details>
<summary>Detailed proof: a countable group C embeds in a group generated by two elements</summary>

Let $`H = C * F`$, the free product of C with the free group F on two new letters a and b. The free group allows only the cancelling of a letter against its undo; the free product strings members of C and F together with no rules between them ([Van Kampen's theorem](../../17-Topology/04-Homotopy/06-van-kampens-theorem.md) defines both).

In F, the words $`b^{-i} a\, b^{i}`$ for $`i = 0, 1, 2, \ldots`$ generate a free subgroup A with those words as free letters. In H, the words $`d_i\, a^{-i} b\, a^{i}`$ generate a free subgroup B with those words as free letters. A free subgroup has no rules among its free letters. Both claims follow from cancellation in free products (Lyndon and Schupp, chapter IV, proof of Theorem 3.1).

So the rule $`\varphi(b^{-i} a\, b^{i}) = d_i\, a^{-i} b\, a^{i}`$ is an isomorphism $`A \to B`$. Form the HNN extension K of H along it. The case i = 0 reads $`t\,a\,t^{-1} = b`$, so b lies in the subgroup generated by a and t. Then each $`d_i`$ does too:

$`\displaystyle d_i = t\, b^{-i} a\, b^{i}\, t^{-1}\, a^{-i} b^{-1} a^{i}.`$

So a and t generate all of K. By Step 3, H, and with it C, sits inside K unchanged.

</details>

Higman's embedding theorem (1961), stated without proof: a finitely generated group sits inside some group with finitely many letters and finitely many rules exactly when a computer program can list its rules. Its proof builds many HNN extensions. With it, a group whose word problem no program solves ([The word problem](05-word-problem-and-dehn-functions.md)) can be written down with finitely many rules.

### Step 7: the same group from gluing spaces

Take a space X with loop group G (the [Van Kampen's theorem](../../17-Topology/04-Homotopy/06-van-kampens-theorem.md) card's fundamental group). Take a space Y with loop group A, and two maps of Y into X that read A as A and as B. Glue a tube $`Y \times [0, 1]`$ to X, its two ends along the two maps.

Van Kampen's theorem gives the new space the loop group $`G*_{\varphi}`$. A loop that runs once along the tube is t, and sliding a loop of Y from one end to the other is the rule $`t\,h\,t^{-1} = \varphi(h)`$.

With X and Y both circles, one end wrapped once and the other twice, the loop group is $`BS(1, 2)`$. With both ends wrapped once, the space is the torus and the group is $`\mathbb{Z}^2`$.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| $`t\,a\,t^{-1}`$ on 5 | 5 halved, 5/2 shifted, 7/2 doubled | 7, so $`x \mapsto x + 2`$ |
| $`t^{-1} a\, t`$ | double, shift by 1, halve | $`x \mapsto x + 1/2`$ |
| $`w_1`$, first pinch | $`t\,a\,t^{-1}`$ becomes $`a^2`$ | $`t^{-1} a^2 t\, a^{-1}`$ |
| $`w_1`$, second pinch | $`t^{-1} a^2 t`$ becomes a | $`a\,a^{-1} = 1`$ |
| $`w_1`$ on the line | product of its 8 maps | $`x \mapsto x + 0`$ |
| $`t^{-3} a^3 t^5`$ | $`2^{5-3} x + 3/2^3`$ | $`x \mapsto 4x + 3/8`$ |
| $`t^{10} a\, t^{-10}`$, 21 letters | ten pinches, each doubling | $`a^{1024}`$ |
| $`w_2`$ in $`BS(2, 3)`$ | no inner triple is a pinch | not 1 |
| $`\psi(w_2) = t a^2 t^{-1} a^2 t a^{-2} t^{-1} a^{-2}`$ | pinches give $`a^3 a^2 a^{-3} a^{-2}`$ | 1 |
| **conclusion** | $`\psi`$ is onto and kills $`w_2 \ne 1`$ | **$`BS(2, 3)`$ is not Hopfian** |

So the shift and the doubling are a faithful model of $`BS(1, 2)`$. Among the 118,096 reduced words (no $`a\,a^{-1}`$ or $`t\,t^{-1}`$ side by side) of lengths 1 to 10, the pinch test and the line model each find exactly 528 equal to 1.

The 21-letter word for $`a^{1024}`$ is a geometric fact. In the Cayley graph of $`BS(1, 2)`$ ([Cayley graphs and quasi-isometry](04-cayley-graphs-and-quasi-isometry.md)), the path of 1,024 a-steps has a shortcut of 21 steps. Distances along the subgroup of shifts shrink to about their logarithm.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Call a word 1 when its a's and t's each cancel in count | 2,600 words of lengths 1 to 10; the truth is 528 | $`t\,a\,t^{-1} a^{-1}`$ passes but equals a; the relator $`t\,a\,t^{-1} a^{-2}`$ fails but equals 1 |
| Pinch every t, $`a^j`$, $`t^{-1}`$ triple and its mirror, skipping the subgroup check: $`t^{-1} a^j t`$ becomes a to the power j/2 rounded down | 1,517 words; the truth is 528 | $`t^{-1} a\, t`$ is not a power of a, so it cannot be replaced by one |
| Read the rule as $`t^{-1} a\, t = a^2`$ | $`t^{-1} a\, t`$ as $`x \mapsto x + 2`$; the truth is $`x + 1/2`$ | the side of the conjugation decides which subgroup is A |
| Test $`w_2`$ in finite groups | $`w_2 = 1`$ in all 240 pairs in $`S_5`$; the truth is $`w_2 \ne 1`$ | no finite image sees $`w_2`$ (Step 5) |

---

## Code, from first principles, and it actually runs

The scripts take two independent roads to which words equal 1. Road 1 is Britton's pinch test, pure symbol pushing with no numbers. Road 2 evaluates each word as a map $`x \mapsto 2^k x + b`$ with exact fractions, and never looks at pinches. They must agree on all 118,096 reduced words up to length 10. The scripts also check the normal form against its formula, show $`\psi`$ is onto and kills $`w_2`$, and search all 14,400 pairs in $`S_5`$.

### Python

```python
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
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
BS(1,2): a(x) = x + 1, t(x) = 2x
t a t^-1      -> 2^0 x + 2
a a           -> 2^0 x + 2
t^-1 a t      -> 2^0 x + 1/2
  x = 5 after T: 5/2
  x = 5 after a: 7/2
  x = 5 after t: 7
w1 = T a t a T A t A, britton -> ([0], [])  map -> 2^0 x + 0
t^-3 a^3 t^5  -> 2^2 x + 3/8  formula -> 2^2 x + 3/8  letters 11
t^10 a t^-10  -> 2^0 x + 1024  britton -> ([1024], [])  letters 21
reduced words: length, count, trivial by Britton, by maps; called trivial by exponent sums, careless pinch
   1      4    0    0     0    0
   2     12    0    0     0    0
   3     36    0    0     0    1
   4    108    0    0     8    2
   5    324   10   10     0   13
   6    972    0    0    40   11
   7   2916   20   20     0   50
   8   8748   64   64   312  149
   9  26244   96   96     0  322
  10  78732  338  338  2240  969
totals, lengths 1 to 10: [528, 528, 2600, 1517] among 118096 reduced words
BS(2,3) = <a, t | t a^2 t^-1 = a^3>; psi: a -> a^2, t -> t
w2 = t a T a t A T A, britton -> ([0, 1, 1, -1, -1], [1, -1, 1, -1])
psi(w2), britton -> ([0], [])
psi(t a T A), britton -> ([1], [])
S5: 14400 pairs (a, t) searched; obeying the relation 240, five-cycles 24, pairs where w2 is not 1: 0
ALL CHECKS PASS
```

### Rust

```rust
// HNN extensions and Baumslag-Solitar groups -- the check behind the card.  std only, no crates.
// A word is a string: a, t are the letters and A, T their undos (a^-1, t^-1).
// Road 1: Britton's pinch rule, pure symbol pushing.  Road 2: BS(1, 2) as maps x -> 2^k x + b.

// A number num / 2^e, kept in lowest terms: every b in BS(1, 2) has this shape.
#[derive(Clone, Copy, PartialEq, Debug)]
struct Dy { num: i128, e: u32 }

fn dy(num: i128, e: u32) -> Dy {
    let (mut num, mut e) = (num, e);
    while e > 0 && num % 2 == 0 { num /= 2; e -= 1; }
    Dy { num, e }
}
fn add(x: Dy, y: Dy) -> Dy {
    let e = x.e.max(y.e);
    dy((x.num << (e - x.e)) + (y.num << (e - y.e)), e)
}
fn times2k(x: Dy, k: i64) -> Dy {
    if k >= 0 { dy(x.num << k, x.e) } else { dy(x.num, x.e + (-k) as u32) }
}
fn qstr(b: Dy) -> String {
    if b.e == 0 { format!("{}", b.num) } else { format!("{}/{}", b.num, 1i128 << b.e) }
}

// BS(m, n) = <a, t | t a^m t^-1 = a^n>; returns a-powers and t-signs, all pinches done
fn britton(word: &str, m: i64, n: i64, test: bool) -> (Vec<i64>, Vec<i64>) {
    let (mut ks, mut es): (Vec<i64>, Vec<i64>) = (vec![0], vec![]);
    for c in word.chars() {
        if c == 'a' || c == 'A' {
            *ks.last_mut().unwrap() += if c == 'a' { 1 } else { -1 };
            continue;
        }
        let e = if c == 't' { 1 } else { -1 };
        let k = *ks.last().unwrap();
        if !es.is_empty() && *es.last().unwrap() == -e {
            let (d, r) = if *es.last().unwrap() == 1 { (m, n) } else { (n, m) };
            if k % d == 0 || !test { // test = false: the careless version
                es.pop(); ks.pop();
                *ks.last_mut().unwrap() += k.div_euclid(d) * r;
                continue;
            }
        }
        es.push(e); ks.push(0);
    }
    (ks, es)
}
fn trivial_b(w: &str, test: bool) -> bool { britton(w, 1, 2, test) == (vec![0], vec![]) }

// (k, b) means x -> 2^k x + b; letters compose like functions
fn affine(word: &str) -> (i64, Dy) {
    let (mut k, mut b) = (0i64, dy(0, 0));
    for c in word.chars() {
        let (k2, b2) = match c { 'a' => (0, dy(1, 0)), 'A' => (0, dy(-1, 0)), 't' => (1, dy(0, 0)), _ => (-1, dy(0, 0)) };
        b = add(times2k(b2, k), b);
        k += k2;
    }
    (k, b)
}
fn show(f: (i64, Dy)) -> String { format!("2^{} x + {}", f.0, qstr(f.1)) }
fn nf_map(p: u32, m: i128, q: i64) -> (i64, Dy) { (q - p as i64, dy(m, p)) } // t^-p a^m t^q, by formula
fn inv(c: char) -> char { match c { 'a' => 'A', 'A' => 'a', 't' => 'T', _ => 't' } }

type P = [usize; 5];
fn ev(word: &str, a: &P, t: &P) -> P { // evaluate in S5, composed like functions
    let mut out: P = [0, 1, 2, 3, 4];
    for c in word.chars() {
        let mut p = if c == 'a' || c == 'A' { *a } else { *t };
        if c.is_uppercase() { let mut q = [0; 5]; for i in 0..5 { q[p[i]] = i; } p = q; }
        let mut o = [0; 5];
        for i in 0..5 { o[i] = out[p[i]]; }
        out = o;
    }
    out
}
fn perms(k: usize, cur: &mut Vec<usize>, all: &mut Vec<P>) { // all of S5, in dictionary order
    if k == 5 { all.push([cur[0], cur[1], cur[2], cur[3], cur[4]]); return; }
    for v in 0..5 {
        if !cur.contains(&v) { cur.push(v); perms(k + 1, cur, all); cur.pop(); }
    }
}

fn main() {
    let zero = (0i64, dy(0, 0));
    println!("BS(1,2): a(x) = x + 1, t(x) = 2x");
    println!("t a t^-1      -> {}", show(affine("taT")));
    println!("a a           -> {}", show(affine("aa")));
    println!("t^-1 a t      -> {}", show(affine("Tat")));
    assert!(affine("taT") == affine("aa") && affine("Tat") == (0, dy(1, 1)));
    let mut x = dy(5, 0);
    for c in "taT".chars().rev() {
        x = match c { 't' => times2k(x, 1), 'T' => times2k(x, -1), _ => add(x, dy(1, 0)) };
        println!("  x = 5 after {}: {}", c, qstr(x));
    }
    let w1 = "TataTAtA"; // the commutator of t^-1 a t with a
    println!("w1 = T a t a T A t A, britton -> {:?}  map -> {}", britton(w1, 1, 2, true), show(affine(w1)));
    assert!(trivial_b(w1, true) && affine(w1) == zero);
    let nf = "TTTaaattttt";
    println!("t^-3 a^3 t^5  -> {}  formula -> {}  letters {}", show(affine(nf)), show(nf_map(3, 3, 5)), nf.len());
    assert!(affine(nf) == nf_map(3, 3, 5) && affine(nf) == (2, dy(3, 3)));
    let w10 = format!("{}a{}", "t".repeat(10), "T".repeat(10));
    println!("t^10 a t^-10  -> {}  britton -> {:?}  letters {}", show(affine(&w10)), britton(&w10, 1, 2, true), w10.len());
    assert!(britton(&w10, 1, 2, true) == (vec![1024], vec![]) && affine(&w10) == (0, dy(1024, 0)));

    println!("reduced words: length, count, trivial by Britton, by maps; called trivial by exponent sums, careless pinch");
    let mut words: Vec<String> = vec![String::new()];
    let (mut tot, mut count) = ([0usize; 4], 0usize);
    for l in 1..=10 {
        let mut nw = Vec::new();
        for w in &words {
            for c in "aAtT".chars() {
                if w.chars().last() == Some(inv(c)) { continue; }
                nw.push(format!("{}{}", w, c));
            }
        }
        words = nw;
        let nb = words.iter().filter(|w| trivial_b(w, true)).count();
        let na = words.iter().filter(|w| affine(w) == zero).count();
        let cnt = |w: &String, c: char| w.chars().filter(|&d| d == c).count();
        let ns = words.iter().filter(|w| cnt(w, 'a') == cnt(w, 'A') && cnt(w, 't') == cnt(w, 'T')).count();
        let nc = words.iter().filter(|w| trivial_b(w, false)).count();
        assert!(nb == na); // road 1 against road 2, length by length
        assert!(words.len() == 4 * 3usize.pow(l - 1)); // 4 first letters, then 3 that do not cancel
        tot = [tot[0] + nb, tot[1] + na, tot[2] + ns, tot[3] + nc];
        count += words.len();
        println!("  {:2} {:6} {:4} {:4} {:5} {:4}", l, words.len(), nb, na, ns, nc);
    }
    println!("totals, lengths 1 to 10: {:?} among {} reduced words", tot, count);
    assert!(tot[0] == tot[1] && tot[0] > 0 && tot[2] > tot[0] && tot[3] > tot[0]);

    println!("BS(2,3) = <a, t | t a^2 t^-1 = a^3>; psi: a -> a^2, t -> t");
    let psi = |w: &str| w.replace("a", "aa").replace("A", "AA");
    let w2 = "taTatATA"; // the commutator of t a t^-1 with a
    println!("w2 = t a T a t A T A, britton -> {:?}", britton(w2, 2, 3, true));
    println!("psi(w2), britton -> {:?}", britton(&psi(w2), 2, 3, true));
    println!("psi(t a T A), britton -> {:?}", britton(&psi("taTA"), 2, 3, true));
    assert!(britton(w2, 2, 3, true).1 == vec![1, -1, 1, -1]); // four t-letters left, no pinch: w2 is not 1
    assert!(britton(&psi(w2), 2, 3, true) == (vec![0], vec![])); // but psi kills it
    assert!(britton(&psi("taTA"), 2, 3, true) == (vec![1], vec![])); // a is hit, so psi is onto
    assert!(britton("taaT", 2, 3, true) == britton("aaa", 2, 3, true) && britton("aaa", 2, 3, true) == (vec![3], vec![]));

    let mut s5 = Vec::new();
    perms(0, &mut Vec::new(), &mut s5);
    let e: P = [0, 1, 2, 3, 4];
    let (mut pairs, mut seen) = (0usize, 0usize);
    for a in &s5 {
        for t in &s5 {
            if ev("taaT", a, t) == ev("aaa", a, t) {
                pairs += 1;
                if ev(w2, a, t) != e { seen += 1; }
            }
        }
    }
    let five = s5.iter().filter(|a| **a != e && ev("aaaaa", a, &e) == e).count();
    println!("S5: {} pairs (a, t) searched; obeying the relation {}, five-cycles {}, pairs where w2 is not 1: {}", s5.len() * s5.len(), pairs, five, seen);
    assert!(pairs == 120 + five * 5 && five == 24 && seen == 0);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
BS(1,2): a(x) = x + 1, t(x) = 2x
t a t^-1      -> 2^0 x + 2
a a           -> 2^0 x + 2
t^-1 a t      -> 2^0 x + 1/2
  x = 5 after T: 5/2
  x = 5 after a: 7/2
  x = 5 after t: 7
w1 = T a t a T A t A, britton -> ([0], [])  map -> 2^0 x + 0
t^-3 a^3 t^5  -> 2^2 x + 3/8  formula -> 2^2 x + 3/8  letters 11
t^10 a t^-10  -> 2^0 x + 1024  britton -> ([1024], [])  letters 21
reduced words: length, count, trivial by Britton, by maps; called trivial by exponent sums, careless pinch
   1      4    0    0     0    0
   2     12    0    0     0    0
   3     36    0    0     0    1
   4    108    0    0     8    2
   5    324   10   10     0   13
   6    972    0    0    40   11
   7   2916   20   20     0   50
   8   8748   64   64   312  149
   9  26244   96   96     0  322
  10  78732  338  338  2240  969
totals, lengths 1 to 10: [528, 528, 2600, 1517] among 118096 reduced words
BS(2,3) = <a, t | t a^2 t^-1 = a^3>; psi: a -> a^2, t -> t
w2 = t a T a t A T A, britton -> ([0, 1, 1, -1, -1], [1, -1, 1, -1])
psi(w2), britton -> ([0], [])
psi(t a T A), britton -> ([1], [])
S5: 14400 pairs (a, t) searched; obeying the relation 240, five-cycles 24, pairs where w2 is not 1: 0
ALL CHECKS PASS
```

### Lean

Lean proves Britton's lemma for every group, the line model of $`BS(1, 2)`$, and that $`BS(2, 3)`$ is not Hopfian.

- Take any group G, two subgroups A and B, and an isomorphism $`\varphi: A \to B`$. Then G sits inside $`G*_{\varphi}`$ unchanged.
- Take a word in $`G*_{\varphi}`$ that uses t at least once and equals 1. Then it contains a pinch.
- Send a to the shift $`x \mapsto x + 1`$ and t to the doubling $`x \mapsto 2x`$ of the fractions. Then this map of $`BS(1, 2)`$ is one-to-one.
- Take whole numbers k and c, and $`p \ge 0`$. Then the members of $`BS(1, 2)`$ give exactly the maps $`x \mapsto 2^k x + c/2^p`$.
- Take $`\psi`$ with $`a \mapsto a^2`$ and $`t \mapsto t`$. Then $`\psi`$ maps $`BS(2, 3)`$ onto itself and sends $`w_2`$ to 1.
- Take the word $`w_2`$ in $`BS(2, 3)`$. Then $`w_2 \ne 1`$, so $`BS(2, 3)`$ is not Hopfian.
- The hand arithmetic holds, such as 5 halved, shifted and doubled giving 7, and the count of 118,096 reduced words.

Which words up to length 10 equal 1, the careless shortcuts and the $`S_5`$ search are left to the Python and Rust checks.

```lean
-- HNN extensions: Britton's lemma and the embedding of the old group in an HNN extension, the faithful model of BS(1, 2) as maps x ↦ 2^k x + c/2^p of the rationals, and the non-Hopfian group BS(2, 3).
import Mathlib.GroupTheory.HNNExtension
import Mathlib.GroupTheory.PresentedGroup
import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Tactic.NormNum
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Group
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Group.Subgroup.Pointwise

open HNNExtension

/-- **Britton's lemma, and the old group survives.** Let `φ : A ≃* B` be an isomorphism between
two subgroups of a group `G`, and form the HNN extension `G*_φ` with stable letter `t`, where
`t h t⁻¹ = φ h` for `h` in `A`. Then `G` sits inside `G*_φ` unchanged (the map `of` is
one-to-one), and a word `g₀ t^{e₁} g₁ t^{e₂} ⋯ t^{e_r} g_r` that uses `t` at least once
(`r ≥ 1`) and equals `1` contains a pinch: two neighbouring letters `t^{e_i} g_i t^{e_{i+1}}`
that are `t (A) t⁻¹` or `t⁻¹ (B) t`. The word is stored as `g₀` and the list of pairs
`(e_i, g_i)`, each pair standing for `t^{e_i} g_i`. -/
theorem britton_lemma {G : Type*} [Group G] {A B : Subgroup G} (φ : A ≃* B) :
    Function.Injective (of : G → HNNExtension G A B φ) ∧
    ∀ (g₀ : G) (l : List (ℤˣ × G)), l ≠ [] →
      (of g₀ * (l.map fun x => (t : HNNExtension G A B φ) ^ (x.1 : ℤ) * of x.2).prod = 1) →
      ∃ (i : ℕ) (hi : i + 1 < l.length),
        (l[i].1 = 1 ∧ l[i].2 ∈ A ∧ l[i + 1].1 = -1) ∨
        (l[i].1 = -1 ∧ l[i].2 ∈ B ∧ l[i + 1].1 = 1) := by
  refine ⟨of_injective φ, ?_⟩
  intro g₀ l hl hprod
  by_contra hno
  have hchain : l.IsChain (fun a b => a.2 ∈ toSubgroup A B a.1 → a.1 = b.1) := by
    by_contra hc
    obtain ⟨n, hn, hr⟩ := List.exists_not_getElem_of_not_isChain hc
    apply hno
    refine ⟨n, hn, ?_⟩
    simp only [not_imp] at hr
    obtain ⟨hmem, hne⟩ := hr
    rcases Int.units_eq_one_or l[n].1 with h1 | h1 <;>
      rcases Int.units_eq_one_or l[n+1].1 with h2 | h2
    · exact absurd (h1.trans h2.symm) hne
    · left; rw [h1] at hmem; exact ⟨h1, by simpa using hmem, h2⟩
    · right; rw [h1] at hmem; exact ⟨h1, by simpa using hmem, h2⟩
    · exact absurd (h1.trans h2.symm) hne
  let w : NormalWord.ReducedWord G A B := ⟨g₀, l, hchain⟩
  have := ReducedWord.toList_eq_nil_of_mem_of_range (φ := φ) w
    ⟨1, by simpa [NormalWord.ReducedWord.prod, w] using hprod.symm⟩
  exact hl this

/-- The Baumslag-Solitar group `BS(m, n) = ⟨a, t | t a^m t⁻¹ = a^n⟩`, as a presented group on
two letters: `a` is letter `0` and `t` is letter `1`. -/
abbrev BS (m n : ℤ) : Type :=
  PresentedGroup ({FreeGroup.of 1 * FreeGroup.of 0 ^ m * (FreeGroup.of 1)⁻¹ * (FreeGroup.of 0 ^ n)⁻¹}
    : Set (FreeGroup (Fin 2)))

/-- The letter `a` of `BS(m, n)`. -/
abbrev BS.a (m n : ℤ) : BS m n := PresentedGroup.of 0

/-- The letter `t` of `BS(m, n)`. -/
abbrev BS.t (m n : ℤ) : BS m n := PresentedGroup.of 1

theorem BS.rel (m n : ℤ) : BS.t m n * BS.a m n ^ m * (BS.t m n)⁻¹ = BS.a m n ^ n := by
  have h := PresentedGroup.one_of_mem (rels := ({FreeGroup.of 1 * FreeGroup.of 0 ^ m *
    (FreeGroup.of 1)⁻¹ * (FreeGroup.of 0 ^ n)⁻¹} : Set (FreeGroup (Fin 2)))) (Set.mem_singleton _)
  simp only [map_mul, map_inv, map_zpow] at h
  exact mul_inv_eq_one.mp h

/-- A homomorphism out of `BS(m, n)` from images `x` of `a` and `y` of `t` obeying the relation. -/
def BS.lift {H : Type*} [Group H] (m n : ℤ) (x y : H) (h : y * x ^ m * y⁻¹ = x ^ n) :
    BS m n →* H :=
  PresentedGroup.toGroup (f := fun i : Fin 2 => if i = 0 then x else y) (by
    intro r hr
    rw [Set.mem_singleton_iff] at hr
    subst hr
    simp only [map_mul, map_inv, map_zpow, FreeGroup.lift_apply_of]
    simpa [mul_inv_eq_one] using h)

theorem BS.lift_a {H : Type*} [Group H] (m n : ℤ) (x y : H) (h : y * x ^ m * y⁻¹ = x ^ n) :
    BS.lift m n x y h (BS.a m n) = x := by simp [BS.lift]

theorem BS.lift_t {H : Type*} [Group H] (m n : ℤ) (x y : H) (h : y * x ^ m * y⁻¹ = x ^ n) :
    BS.lift m n x y h (BS.t m n) = y := by simp [BS.lift]

#print axioms BS.rel
#print axioms BS.lift
#print axioms BS.lift_a
#print axioms BS.lift_t

/-- The shift `x ↦ x + 1` of the rationals. -/
def bsShift : Equiv.Perm ℚ := ⟨fun x => x + 1, fun x => x - 1, fun x => by simp, fun x => by simp⟩

/-- The doubling `x ↦ 2 x` of the rationals. -/
def bsDouble : Equiv.Perm ℚ :=
  ⟨fun x => 2 * x, fun x => x / 2, fun x => by simp, fun x => by simp; ring⟩

theorem bsShift_zpow (c : ℤ) (x : ℚ) : (bsShift ^ c) x = x + c := by
  induction c using Int.induction_on generalizing x with
  | zero => simp
  | succ n ih =>
    rw [zpow_add_one, Equiv.Perm.mul_apply, ih]
    simp [bsShift]; ring
  | pred n ih =>
    rw [zpow_sub_one, Equiv.Perm.mul_apply, ih]
    simp [bsShift, Equiv.Perm.inv_def]; ring

theorem bsDouble_zpow (n : ℤ) (x : ℚ) : (bsDouble ^ n) x = 2 ^ n * x := by
  induction n using Int.induction_on generalizing x with
  | zero => simp
  | succ n ih =>
    rw [zpow_add_one, Equiv.Perm.mul_apply, ih]
    simp [bsDouble, zpow_add_one₀]; ring
  | pred n ih =>
    rw [zpow_sub_one, Equiv.Perm.mul_apply, ih]
    simp [bsDouble, Equiv.Perm.inv_def, zpow_sub_one₀]; ring

theorem bsDouble_rel : bsDouble * bsShift ^ (1 : ℤ) * bsDouble⁻¹ = bsShift ^ (2 : ℤ) := by
  ext x
  rw [Equiv.Perm.mul_apply, Equiv.Perm.mul_apply, bsShift_zpow, bsShift_zpow]
  simp [bsDouble, Equiv.Perm.inv_def]; ring

/-- The line model of `BS(1, 2)`. -/
def bs12Model : BS 1 2 →* Equiv.Perm ℚ := BS.lift 1 2 bsShift bsDouble bsDouble_rel

theorem bs12Model_word (m c n : ℤ) (x : ℚ) :
    bs12Model (BS.t 1 2 ^ m * BS.a 1 2 ^ c * BS.t 1 2 ^ n) x = 2 ^ m * (2 ^ n * x + c) := by
  simp only [map_mul, map_zpow, bs12Model, BS.lift_a, BS.lift_t, Equiv.Perm.mul_apply,
    bsShift_zpow, bsDouble_zpow]

theorem bs12_conj (p : ℕ) (c : ℤ) :
    BS.t 1 2 ^ (p : ℤ) * BS.a 1 2 ^ c * BS.t 1 2 ^ (-(p : ℤ)) = BS.a 1 2 ^ (2 ^ p * c) := by
  induction p generalizing c with
  | zero => simp
  | succ p ih =>
    have hrel : BS.t 1 2 * BS.a 1 2 * (BS.t 1 2)⁻¹ = BS.a 1 2 ^ (2 : ℤ) := by
      simpa using BS.rel 1 2
    have e : BS.t 1 2 ^ ((p + 1 : ℕ) : ℤ) * BS.a 1 2 ^ c * BS.t 1 2 ^ (-((p + 1 : ℕ) : ℤ)) =
        BS.t 1 2 * (BS.t 1 2 ^ (p : ℤ) * BS.a 1 2 ^ c * BS.t 1 2 ^ (-(p : ℤ))) * (BS.t 1 2)⁻¹ := by
      push_cast; group
    rw [e, ih, ← conj_zpow, hrel, ← zpow_mul]
    congr 1; ring

/-- Every element of `BS(1, 2)` is `t^{-p} a^c t^q` with `p, q ≥ 0`. -/
theorem bs12_normal_form (g : BS 1 2) :
    ∃ (p q : ℕ) (c : ℤ), g = BS.t 1 2 ^ (-(p : ℤ)) * BS.a 1 2 ^ c * BS.t 1 2 ^ (q : ℤ) := by
  have hg : g ∈ Subgroup.closure (Set.range (PresentedGroup.of : Fin 2 → BS 1 2)) := by
    rw [PresentedGroup.closure_range_of]; trivial
  -- moving `a^e` past `t^{-p}`
  have ha : ∀ (e : ℤ) (p : ℕ) (c : ℤ) (q : ℕ), BS.a 1 2 ^ e *
      (BS.t 1 2 ^ (-(p : ℤ)) * BS.a 1 2 ^ c * BS.t 1 2 ^ (q : ℤ)) =
      BS.t 1 2 ^ (-(p : ℤ)) * BS.a 1 2 ^ (2 ^ p * e + c) * BS.t 1 2 ^ (q : ℤ) := by
    intro e p c q
    rw [zpow_add, ← bs12_conj]
    group
  have ht : ∀ (p : ℕ) (c : ℤ) (q : ℕ), ∃ (p' q' : ℕ) (c' : ℤ), BS.t 1 2 *
      (BS.t 1 2 ^ (-(p : ℤ)) * BS.a 1 2 ^ c * BS.t 1 2 ^ (q : ℤ)) =
      BS.t 1 2 ^ (-(p' : ℤ)) * BS.a 1 2 ^ c' * BS.t 1 2 ^ (q' : ℤ) := by
    intro p c q
    rcases p with _ | p
    · refine ⟨0, q + 1, 2 * c, ?_⟩
      have := bs12_conj 1 c
      simp only [Nat.cast_one, pow_one, zpow_one] at this
      rw [← this]
      push_cast
      group
    · refine ⟨p, q, c, ?_⟩
      group
  have hti : ∀ (p : ℕ) (c : ℤ) (q : ℕ), (BS.t 1 2)⁻¹ *
      (BS.t 1 2 ^ (-(p : ℤ)) * BS.a 1 2 ^ c * BS.t 1 2 ^ (q : ℤ)) =
      BS.t 1 2 ^ (-((p + 1 : ℕ) : ℤ)) * BS.a 1 2 ^ c * BS.t 1 2 ^ (q : ℤ) := by
    intro p c q
    push_cast
    group
  induction hg using Subgroup.closure_induction_left with
  | one => exact ⟨0, 0, 0, by simp⟩
  | mul_left x hx y _ ih =>
    obtain ⟨j, rfl⟩ := hx
    obtain ⟨p, q, c, rfl⟩ := ih
    rcases j with ⟨_ | _ | _, hj⟩
    · exact ⟨p, q, 2 ^ p * 1 + c, by rw [← ha]; rfl⟩
    · exact ht p c q
    · omega
  | inv_mul_cancel x hx y _ ih =>
    obtain ⟨j, rfl⟩ := hx
    obtain ⟨p, q, c, rfl⟩ := ih
    rcases j with ⟨_ | _ | _, hj⟩
    · exact ⟨p, q, 2 ^ p * (-1) + c, by rw [← ha]; simp⟩
    · exact ⟨p + 1, q, c, hti p c q⟩
    · omega

#print axioms bsShift
#print axioms bsDouble
#print axioms bsShift_zpow
#print axioms bsDouble_zpow
#print axioms bsDouble_rel
#print axioms bs12Model
#print axioms bs12Model_word
#print axioms bs12_conj
#print axioms bs12_normal_form

/-- **The line model of `BS(1, 2)` is faithful.** Sending `a` to the shift `x ↦ x + 1` and `t` to
the doubling `x ↦ 2x` of the rationals (products composed right to left, like functions) defines
a map of `BS(1, 2)` that is one-to-one, and its image is exactly the maps
`x ↦ 2^k x + c/2^p` with `k`, `c` whole numbers and `p ≥ 0`. -/
theorem bs12_affine_model_faithful :
    ∃ f : BS 1 2 →* Equiv.Perm ℚ,
      (∀ x, f (BS.a 1 2) x = x + 1) ∧ (∀ x, f (BS.t 1 2) x = 2 * x) ∧
      Function.Injective f ∧
      Set.range f = {σ | ∃ (k c : ℤ) (p : ℕ), ∀ x, σ x = (2 : ℚ) ^ k * x + c / 2 ^ p} := by
  refine ⟨bs12Model, fun x => ?_, fun x => ?_, ?_, ?_⟩
  · simp [bs12Model, BS.lift_a, bsShift]
  · simp [bs12Model, BS.lift_t, bsDouble]
  · rw [injective_iff_map_eq_one]
    intro g hg
    obtain ⟨p, q, c, rfl⟩ := bs12_normal_form g
    have h0 := bs12Model_word (-(p : ℤ)) c q 0
    have h1 := bs12Model_word (-(p : ℤ)) c q 1
    rw [hg] at h0 h1
    simp only [Equiv.Perm.one_apply, mul_zero, zero_add] at h0 h1
    have hc : (c : ℚ) = 0 := by
      have h2 : (2 : ℚ) ^ (-(p : ℤ)) ≠ 0 := zpow_ne_zero _ (by norm_num)
      exact (mul_eq_zero.mp h0.symm).resolve_left h2
    have hc' : c = 0 := by exact_mod_cast hc
    subst hc'
    simp only [Int.cast_zero, add_zero, mul_one] at h1
    rw [← zpow_add₀ (by norm_num)] at h1
    have hpq : -(p : ℤ) + q = 0 := by
      have := (zpow_eq_one_iff_right₀ (by norm_num : (0:ℚ) ≤ 2) (by norm_num)).mp h1.symm
      exact this
    have : (q : ℤ) = p := by omega
    rw [this]
    group
  · ext σ
    constructor
    · rintro ⟨g, rfl⟩
      obtain ⟨p, q, c, rfl⟩ := bs12_normal_form g
      refine ⟨q - p, c, p, fun x => ?_⟩
      rw [bs12Model_word, zpow_sub₀ (by norm_num), zpow_neg, zpow_natCast, zpow_natCast]
      ring
    · rintro ⟨k, c, p, hσ⟩
      refine ⟨BS.t 1 2 ^ (-(p : ℤ)) * BS.a 1 2 ^ c * BS.t 1 2 ^ ((p : ℤ) + k), ?_⟩
      ext x
      rw [bs12Model_word, hσ, zpow_add₀ (by norm_num), zpow_neg, zpow_natCast]
      field_simp

/-- The base group `ℤ` (written multiplicatively) with the doubling and tripling maps. -/
abbrev bsSq : Multiplicative ℤ →* Multiplicative ℤ := zpowGroupHom 2
abbrev bsCu : Multiplicative ℤ →* Multiplicative ℤ := zpowGroupHom 3

theorem bsSq_inj : Function.Injective bsSq := by
  intro x y h
  have : 2 * x.toAdd = 2 * y.toAdd := by
    have := congrArg Multiplicative.toAdd h
    simpa using this
  exact Multiplicative.toAdd.injective (by omega)

theorem bsCu_inj : Function.Injective bsCu := by
  intro x y h
  have : 3 * x.toAdd = 3 * y.toAdd := by
    have := congrArg Multiplicative.toAdd h
    simpa using this
  exact Multiplicative.toAdd.injective (by omega)

noncomputable abbrev bsPhi : bsSq.range ≃* bsCu.range :=
  (MonoidHom.ofInjective bsSq_inj).symm.trans (MonoidHom.ofInjective bsCu_inj)

theorem bsPhi_apply (x : Multiplicative ℤ) :
    ((bsPhi ⟨bsSq x, x, rfl⟩ : bsCu.range) : Multiplicative ℤ) = bsCu x := by
  have e : (⟨bsSq x, x, rfl⟩ : bsSq.range) = MonoidHom.ofInjective bsSq_inj x :=
    Subtype.ext (by rw [MonoidHom.ofInjective_apply])
  rw [e, MulEquiv.trans_apply, MulEquiv.symm_apply_apply, MonoidHom.ofInjective_apply]

theorem bs_ofAdd_one_not_mem_sq (k : ℤ) (hk : k % 2 = 1) :
    Multiplicative.ofAdd k ∉ bsSq.range := by
  rintro ⟨y, hy⟩
  have := congrArg Multiplicative.toAdd hy
  simp at this
  omega

theorem bs_ofAdd_one_not_mem_cu (k : ℤ) (hk : k % 3 = 1) :
    Multiplicative.ofAdd k ∉ bsCu.range := by
  rintro ⟨y, hy⟩
  have := congrArg Multiplicative.toAdd hy
  simp at this
  omega

/-- `BS(2, 3)` maps to the HNN extension of `ℤ` along `2ℤ ≅ 3ℤ`. -/
noncomputable def bs23ToHNN : BS 2 3 →* HNNExtension (Multiplicative ℤ) bsSq.range bsCu.range bsPhi :=
  BS.lift 2 3 (of (Multiplicative.ofAdd 1)) t (by
    rw [← map_zpow of, ← map_zpow of]
    have h1 : (Multiplicative.ofAdd (1:ℤ)) ^ (2:ℤ) =
        ((⟨bsSq (Multiplicative.ofAdd 1), _, rfl⟩ : bsSq.range) : Multiplicative ℤ) := rfl
    rw [h1, t_mul_of, bsPhi_apply, mul_inv_cancel_right]
    rfl)

/-- The homomorphism `ψ` of `BS(2, 3)` with `a ↦ a²`, `t ↦ t`. -/
def bs23Psi : BS 2 3 →* BS 2 3 :=
  BS.lift 2 3 (BS.a 2 3 ^ 2) (BS.t 2 3) (by
    rw [← zpow_natCast, ← zpow_mul, ← zpow_mul, mul_comm, zpow_mul, ← conj_zpow, BS.rel,
      ← zpow_mul]
    rfl)

#print axioms bsSq
#print axioms bsCu
#print axioms bsSq_inj
#print axioms bsCu_inj
#print axioms bsPhi
#print axioms bsPhi_apply
#print axioms bs_ofAdd_one_not_mem_sq
#print axioms bs_ofAdd_one_not_mem_cu
#print axioms bs23ToHNN
#print axioms bs23Psi

/-- **`BS(2, 3)` is not Hopfian.** The map `ψ` of `BS(2, 3)` to itself with `a ↦ a²` and `t ↦ t`
is onto, yet it kills the word `w₂ = t a t⁻¹ a t a⁻¹ t⁻¹ a⁻¹`, which is not `1`. -/
theorem bs23_not_hopfian :
    ∃ ψ : BS 2 3 →* BS 2 3,
      ψ (BS.a 2 3) = BS.a 2 3 ^ 2 ∧ ψ (BS.t 2 3) = BS.t 2 3 ∧
      Function.Surjective ψ ∧
      (let a := BS.a 2 3; let t := BS.t 2 3
       ψ (t * a * t⁻¹ * a * t * a⁻¹ * t⁻¹ * a⁻¹) = 1 ∧ t * a * t⁻¹ * a * t * a⁻¹ * t⁻¹ * a⁻¹ ≠ 1) := by
  have hpa : bs23Psi (BS.a 2 3) = BS.a 2 3 ^ 2 := BS.lift_a _ _ _ _ _
  have hpt : bs23Psi (BS.t 2 3) = BS.t 2 3 := BS.lift_t _ _ _ _ _
  have hrel := BS.rel 2 3
  have hconj : bs23Psi (BS.t 2 3 * BS.a 2 3 * (BS.t 2 3)⁻¹) = BS.a 2 3 ^ 3 := by
    rw [map_mul, map_mul, map_inv, hpa, hpt]
    simpa using hrel
  refine ⟨bs23Psi, hpa, hpt, ?_, ?_⟩
  · rw [← MonoidHom.range_eq_top, eq_top_iff]
    intro x _
    refine PresentedGroup.generated_by _ _ (fun j => ?_) x
    rcases j with ⟨_ | _ | _, hj⟩
    · have : BS.a 2 3 = bs23Psi (BS.t 2 3 * BS.a 2 3 * (BS.t 2 3)⁻¹ * (BS.a 2 3)⁻¹) := by
        rw [map_mul, hconj, map_inv, hpa]; group
      exact ⟨_, this.symm⟩
    · exact ⟨_, hpt⟩
    · omega
  · intro a t
    refine ⟨?_, ?_⟩
    · have hconj' : bs23Psi (t * a⁻¹ * t⁻¹) = (BS.a 2 3 ^ 3)⁻¹ := by
        rw [← hconj]; simp only [map_mul, map_inv, a, t]; group
      have : t * a * t⁻¹ * a * t * a⁻¹ * t⁻¹ * a⁻¹ =
          (t * a * t⁻¹) * a * (t * a⁻¹ * t⁻¹) * a⁻¹ := by group
      rw [this, map_mul, map_mul, map_mul, hconj, hconj', map_inv, hpa]
      group
    · intro h
      have h2 := congrArg bs23ToHNN h
      simp only [map_mul, map_inv, map_one, bs23ToHNN, BS.lift_a, BS.lift_t, a, t] at h2
      have key := (britton_lemma bsPhi).2 1
        [(1, Multiplicative.ofAdd 1), (-1, Multiplicative.ofAdd 1),
         (1, (Multiplicative.ofAdd 1)⁻¹), (-1, (Multiplicative.ofAdd 1)⁻¹)] (by simp)
        (by simpa [mul_assoc] using h2)
      obtain ⟨i, hi, hc⟩ := key
      simp at hi
      have h1 := bs_ofAdd_one_not_mem_sq 1 (by decide)
      have h2 := bs_ofAdd_one_not_mem_cu 1 (by decide)
      have h3 : (Multiplicative.ofAdd (1:ℤ))⁻¹ ∉ bsSq.range :=
        bs_ofAdd_one_not_mem_sq (-1) (by decide)
      rcases i with _ | _ | _ | i
      · simp_all
      · simp_all
      · simp_all
      · omega

-- t a t⁻¹ on the point 5: halve, shift, double gives 7.
example : (2 : ℚ) * ((5 : ℚ) / 2 + 1) = 7 := by norm_num
-- t⁻¹ a t is the half-shift: double, shift by 1, halve.
example : ((2 : ℚ) * 5 + 1) / 2 = 5 + 1 / 2 := by norm_num
-- The normal form t⁻³ a³ t⁵ is x ↦ 2^(5-3) x + 3/2^3 = 4x + 3/8, an 11-letter word.
example : (2 : ℚ) ^ (5 - 3) = 4 ∧ (3 : ℚ) / 2 ^ 3 = 3 / 8 ∧ 3 + 3 + 5 = 11 := by norm_num
-- t^10 a t^-10: ten pinches, each doubling, give a^1024 from 21 letters.
example : 2 ^ 10 = 1024 ∧ 10 + 1 + 10 = 21 := by norm_num
-- ψ(w₂): the pinches give a^3 a^2 a^-3 a^-2, total power 0, so ψ(w₂) = 1.
example : (3 : ℤ) + 2 - 3 - 2 = 0 := by norm_num
-- Reduced words of lengths 1 to 10: 4 first letters, then 3 each, 118,096 in all.
example : ∑ L ∈ Finset.range 10, 4 * 3 ^ L = 118096 := by decide
-- S5: 120² = 14,400 pairs; 120 with a = 1 and 24 five-cycles times 5 choices of t give 240.
example : 120 ^ 2 = 14400 ∧ 120 + 24 * 5 = 240 := by norm_num

#print axioms britton_lemma
#print axioms bs12_affine_model_faithful
#print axioms bs23_not_hopfian
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'BS.rel' depends on axioms: [propext, Classical.choice, Quot.sound]
'BS.lift' depends on axioms: [propext, Classical.choice, Quot.sound]
'BS.lift_a' depends on axioms: [propext, Classical.choice, Quot.sound]
'BS.lift_t' depends on axioms: [propext, Classical.choice, Quot.sound]
'bsShift' depends on axioms: [propext, Classical.choice, Quot.sound]
'bsDouble' depends on axioms: [propext, Classical.choice, Quot.sound]
'bsShift_zpow' depends on axioms: [propext, Classical.choice, Quot.sound]
'bsDouble_zpow' depends on axioms: [propext, Classical.choice, Quot.sound]
'bsDouble_rel' depends on axioms: [propext, Classical.choice, Quot.sound]
'bs12Model' depends on axioms: [propext, Classical.choice, Quot.sound]
'bs12Model_word' depends on axioms: [propext, Classical.choice, Quot.sound]
'bs12_conj' depends on axioms: [propext, Classical.choice, Quot.sound]
'bs12_normal_form' depends on axioms: [propext, Classical.choice, Quot.sound]
'bsSq' depends on axioms: [propext, Quot.sound]
'bsCu' depends on axioms: [propext, Quot.sound]
'bsSq_inj' depends on axioms: [propext, Classical.choice, Quot.sound]
'bsCu_inj' depends on axioms: [propext, Classical.choice, Quot.sound]
'bsPhi' depends on axioms: [propext, Classical.choice, Quot.sound]
'bsPhi_apply' depends on axioms: [propext, Classical.choice, Quot.sound]
'bs_ofAdd_one_not_mem_sq' depends on axioms: [propext, Classical.choice, Quot.sound]
'bs_ofAdd_one_not_mem_cu' depends on axioms: [propext, Classical.choice, Quot.sound]
'bs23ToHNN' depends on axioms: [propext, Classical.choice, Quot.sound]
'bs23Psi' depends on axioms: [propext, Classical.choice, Quot.sound]
'britton_lemma' depends on axioms: [propext, Classical.choice, Quot.sound]
'bs12_affine_model_faithful' depends on axioms: [propext, Classical.choice, Quot.sound]
'bs23_not_hopfian' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: what does $`t^{20} a\, t^{-20}`$ equal? Change 10 to 20 in `w10`. It prints $`x \mapsto x + 1048576`$, from 41 letters, and the assert stops on the old 1024.
> - Guess first: do the two roads still agree on longer words? Change `range(1, 11)` to `range(1, 13)`. Length 11 has 236,196 words with 736 equal to 1, length 12 has 708,588 with 2,052, and both roads agree.
> - Guess first: in $`BS(1, 1)`$, with rule $`t\,a\,t^{-1} = a`$, which column does the pinch count match? Set `n=1` in `trivial_b`, compare `nb` with `ns` in place of `na`, and drop the totals assert. The pinch count matches the exponent-sum count, 2,600: $`BS(1, 1)`$ is $`\mathbb{Z}^2`$, the torus group, where counts are the whole story.

---

## The usual mistake

> [!warning]
> **Treating $`t^{-1} a\, t`$ as a pinch because it has the shape t, something, t undone.** A triple is a pinch only when its middle lies in the right subgroup: A after t, B after $`t^{-1}`$. In $`BS(1, 2)`$, $`t^{-1} a\, t`$ is the half-shift $`x \mapsto x + 1/2`$, not a power of a. Skipping the check, and replacing $`t^{-1} a^j t`$ by a to the power j/2 rounded down, calls 1,517 short words trivial instead of 528.
>
> - **Counting letters.** Balanced counts of each letter and its undo prove nothing: 2,600 words pass, 528 are 1.
> - **Testing in finite groups.** All 240 pairs in $`S_5`$ that obey the $`BS(2, 3)`$ rule send $`w_2`$ to 1, yet $`w_2 \ne 1`$.
> - **Assuming onto means one-to-one.** $`\psi`$ maps $`BS(2, 3)`$ onto itself and kills the 8-letter word $`w_2`$.
> - **A map that is not one-to-one.** The rule $`t\,h\,t^{-1} = 1`$ kills h; Britton needs $`\varphi`$ to be an isomorphism.

---

## Where you meet it in real life

- **Wavelets.** The wavelets in JPEG 2000 image compression shift a basic shape by whole steps and squeeze it by factors of 2: the maps $`x \mapsto 2^k x + b`$ of $`BS(1, 2)`$.
- **Knot complements.** The space around a figure-eight knot is a punctured torus swept round a circle and glued back with a twist. Its loop group is an HNN extension of a free group, as in Step 7.
- **Limits of computation.** HNN extensions build finitely presented groups whose word problem no program solves, so software for groups can search but cannot always decide.
- **Finite testing.** $`BS(2, 3)`$ is the standard warning that a group can hide an element from every finite image.

> **Say it back**
> An HNN extension adds one letter t to a group and the rule that t conjugates a subgroup A onto a matching subgroup B. Britton's lemma says a word with t in it equals 1 only if it contains a pinch: t, a member of A, then t undone, or the mirror with B. So the old group survives inside the new one, and any countable group fits inside a group made by two letters. On the line, shifting by 1 and doubling give $`BS(1, 2)`$, the maps $`x \mapsto 2^k x + c/2^p`$. In $`BS(2, 3)`$ the map $`a \mapsto a^2`$ is onto yet kills the word $`w_2`$, which no finite group can detect.

---

## What this builds on

- [Amalgamated free products](08-amalgamated-free-products-and-sl2z.md): gluing two groups along a subgroup, and the normal-form action that proves nothing collapses; the HNN extension is the same trick with one group glued to itself.
- [Semidirect products](../../03-Algebra/08-Groups/12-semidirect-products.md): a group acting on another by relabelling; $`BS(1, 2)`$ is the power-of-2 fractions with $`\mathbb{Z}`$ acting by doubling.
- [Van Kampen's theorem](../../17-Topology/04-Homotopy/06-van-kampens-theorem.md): presentations, free groups and free products, and the gluing of spaces that makes Step 7's tube.
- [Cayley graphs and quasi-isometry](04-cayley-graphs-and-quasi-isometry.md): word length as distance in the Cayley graph, where the 21-letter shortcut for 1,024 a-steps lives.
- [The word problem](05-word-problem-and-dehn-functions.md): deciding whether a word is 1. Britton's test decides it in $`BS(m, n)`$, $`BS(1, 2)`$ has an exponential Dehn function, and Higman's theorem places unsolvable word problems in finitely presented groups.
- [Growth of groups](07-growth-of-groups.md): Milnor–Wolf, with $`BS(1, 2)`$ named there as solvable (built from abelian layers) yet exponentially growing; this card builds that group.

## Where this goes next

- [Bass-Serre theory](10-bass-serre-trees.md): amalgams and HNN extensions as groups acting on trees; $`BS(1, 2)`$ acts on a tree where each vertex has three neighbours.

This card leaves open how the pinch test looks as a picture: which tree $`BS(1, 2)`$ acts on, and why its vertices have three neighbours.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Higman, G., Neumann, B. H. and Neumann, H. (1949). [Embedding theorems for groups](https://doi.org/10.1112/jlms/s1-24.4.247). *Journal of the London Mathematical Society* 24, 247-254. The construction, and every countable group inside a two-generator group.
- Britton, J. L. (1963). [The word problem](https://doi.org/10.2307/1970200). *Annals of Mathematics* 77, 16-32. The pinch lemma.
- Baumslag, G. and Solitar, D. (1962). [Some two-generator one-relator non-Hopfian groups](https://doi.org/10.1090/S0002-9904-1962-10745-9). *Bulletin of the American Mathematical Society* 68, 199-201. The groups $`BS(m, n)`$ and the non-Hopfian $`BS(2, 3)`$.
- Higman, G. (1961). [Subgroups of finitely presented groups](https://doi.org/10.1098/rspa.1961.0132). *Proceedings of the Royal Society of London A* 262, 455-475. The embedding theorem stated in Step 6.
- Lyndon, R. C. and Schupp, P. E. (1977, reprinted 2001). [Combinatorial Group Theory](https://link.springer.com/book/10.1007/978-3-642-61896-3). Springer. Chapter IV, sections 2 and 3: normal forms, Britton's lemma and the embedding proof.

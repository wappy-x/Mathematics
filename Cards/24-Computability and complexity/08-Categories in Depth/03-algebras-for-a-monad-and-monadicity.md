# Algebras for a monad: a monoid is exactly a way to flatten lists, and a test for which structures arise this way

[Syllabus](../../../SYLLABUS.md) → [Computability and complexity](../README.md) → [Categories in Depth](../README.md#s08) → Algebras for a monad

---

## General Overview

A serial line sends the letter Y as the 7 bits 1011001. A parity bit goes with it: 1 if the message holds an odd number of 1s, else 0. Y holds four 1s, so its parity bit is 0.

A router that sees the message in two pieces works it out in chunks. The piece 10 has parity 1. The piece 11001 has parity 1. Then it takes the parity of those two answers: 1 and 1 give 0. Same answer as the whole message, however the message is cut.

A majority vote does not survive this. Three sensors send 110, 110 and 00000. The chunk votes are 1, 1 and 0, and the vote of those is 1. The whole 11 readings hold only four 1s, so the true majority is 0.

Which rules for collapsing a list of bits to one bit survive every cut? Of all 32,768 rules on lists up to 3 bits long, 6 do. Two of them ignore the bits: one always answers 0, the other always 1. Ask also that a one-bit list collapses to its own bit, and exactly 4 remain:

- **parity** (the 2-hour clock: add and wrap at 2);
- **parity with the labels 0 and 1 swapped**;
- **all clear**: 1 only if every bit is 1 (AND);
- **any alarm**: 1 if some bit is 1 (OR).

These are exactly the 4 monoids on the set {0, 1}, and not by accident. A collapse rule that respects cutting and regrouping, and leaves a single item as it is, is an **algebra for the list monad**, and such algebras are exactly monoids. The definition works for any monad. Beck's theorem then tests when a kind of structure (groups, vector spaces) is nothing more than the algebras of its own monad, and when it is not (spaces).

**An algebra for a monad is a rule that collapses one layer of the monad's packaging, sends a one-item package to its own item, and agrees with flattening; for lists these rules are exactly monoids, and a structure is called monadic when it is nothing but the algebras of the monad its free objects make.**

**What kind of fact this is:** algebra, algebra map, Kleisli category, comparison functor and monadic are definitions. Three theorems are proved on this card in Why it works: list-monad algebras are monoids, Maybe-monad algebras are sets with a chosen point, and free-algebra maps match Kleisli arrows. That spaces are not monadic over sets is also proved here. Beck's monadicity theorem is stated with its key steps, from Riehl (Chapter 5) and Mac Lane (Chapter VI); that groups are monadic is read off from it.

### The picture: two roads from a list of chunks

```mermaid
flowchart LR
    LL["chunks<br/>[10], [11001]"] -->|"flatten: join the chunks"| L["[1011001]"]
    LL -->|"collapse each chunk"| R["[1, 1]"]
    L -->|"collapse"| A["0"]
    R -->|"collapse"| A
```

Schematic. The top road joins the chunks first and then collapses once. The bottom road collapses each chunk and then collapses the answers. An algebra is a collapse rule for which both roads always meet.

---

## The formula

A one-line reminder from [Monoids and monads](../07-Category%20Theory%20in%20Outline/07-monoids-and-monads-for-programmers.md): a **monad** $`T`$ on sets wraps each set $`X`$ into a set $`T X`$ of packages, with a unit $`\eta`$ (eta) that wraps one member and a flatten $`\mu`$ (mu) that turns a package of packages into one package. For the **list monad**, $`T X`$ is the finite lists of members of $`X`$, $`\eta(x) = [x]`$, and $`\mu`$ joins a list of lists end to end.

An **algebra** for $`T`$ (an Eilenberg–Moore algebra, after its two inventors) is a set $`A`$, the **carrier**, with one arrow $`a : T A \to A`$ that collapses a package to a member, such that:

```math
a \circ \eta_A = \mathrm{id}_A, \qquad a \circ \mu_A = a \circ T a
```

**Read it aloud:** a one-item package collapses to its own item; and joining the inner packages, then collapsing once, equals collapsing each inner package, then collapsing the answers.

Here $`T a`$ applies $`a`$ inside every slot of the outer package: $`[[1, 0], [1, 1, 0, 0, 1]]`$ becomes $`[1, 1]`$ under parity. On the Y message both sides give 0.

An **algebra map** from $`(A, a)`$ to $`(B, b)`$ is a function $`h : A \to B`$ with $`h \circ a = b \circ T h`$: collapse then move equals move each item then collapse. The algebras and their maps form a category, written $`\mathbf{Set}^T`$.

The theorem for lists:

```math
\text{list-monad algebras on } A \;\longleftrightarrow\; \text{monoids on } A, \qquad x \cdot y = a([x, y]), \quad e = a([\,])
```

**Read it aloud:** an algebra gives a monoid by collapsing two-item lists for the operation and the empty list for the identity; a monoid gives an algebra by multiplying a list out.

Three more definitions finish the toolkit.

- The **free algebra** on $`X`$ is $`(T X, \mu_X)`$: packages collapse by flattening. For lists it is the free monoid of [Monoids and monads](../07-Category%20Theory%20in%20Outline/07-monoids-and-monads-for-programmers.md).
- The **Kleisli category** $`\mathbf{Set}_T`$ has sets as objects, and an arrow from $`X`$ to $`Y`$ is a function $`f : X \to T Y`$. Arrows compose by "then", the $`\mathbin{>\!=\!>}`$ of the monads card, with $`\eta`$ as identity.
- Given an adjunction $`F \dashv U`$ ([Adjunctions](../07-Category%20Theory%20in%20Outline/06-adjunctions.md)) with $`U : \mathcal{D} \to \mathbf{Set}`$ and counit $`\varepsilon`$, the monad is $`T = U F`$. The **comparison functor** $`K : \mathcal{D} \to \mathbf{Set}^T`$ sends an object $`D`$ to the algebra $`(U D,\ U\varepsilon_D)`$: its set of members, with the counit as the collapse rule (for a group, multiply a word of its members out). $`U`$ is **monadic** when $`K`$ is an equivalence ([Equivalence of categories](../07-Category%20Theory%20in%20Outline/10-equivalence-of-categories.md)).

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`T`$, $`\eta`$, $`\mu`$ | a monad: packaging, wrap one member, flatten two layers to one | lists; $`[x]`$; join the chunks | — |
| $`T X`$, $`T T X`$ | packages of members of $`X`$; packages of packages | bit lists; lists of bit lists | — |
| $`A`$, $`a : T A \to A`$ | an algebra: its carrier and its collapse rule | {0, 1}; parity | more carrier members, many more rules to test |
| $`T a`$, $`T h`$ | the rule or function applied inside every slot | 10, 11001 become 1, 1 | — |
| $`h`$; $`(B, b)`$ | an algebra map; a second algebra | the swap, parity to swapped parity | — |
| $`x`$, $`y`$, $`e`$, $`\cdot`$ | monoid members, identity, operation | bits; 0; add and wrap at 2 | — |
| $`\mathbf{Set}^T`$, $`\mathbf{Set}_T`$, $`\mathbin{>\!=\!>}`$ | the category of algebras; the Kleisli category; its "then", which chains Kleisli arrows | monoids; sets with list-valued functions; apply the second arrow in every slot, then flatten | — |
| $`f : X \to T Y`$ | a Kleisli arrow | 9 from bits to Maybe bits | — |
| nothing; just $`x`$ | the extra member the Maybe monad adds; $`x`$ wrapped as a Maybe value | a missing reading; a reading $`x`$ that arrived | — |
| $`F \dashv U`$, $`\varepsilon`$, $`\mathcal{D}`$, $`\mathcal{C}`$ | free against forget, its counit, the category of structures, the base category | groups; spaces | — |
| $`K`$; $`q`$, $`s`$, $`t`$ | the comparison functor from structures to algebras; a $`U`$-split pair's gluing map and its two ways back | a group to its multiply-out rule; for an algebra, $`q = a`$, $`s = \eta_A`$, $`t = \eta_{T A}`$ | — |
| $`\mathrm{Id}`$ | the identity monad: no packaging at all | from discrete spaces | — |

### When it holds

- **Both laws, not one.** Keep only the unit law and 8,192 tables pass on lists up to 3 bits. Keep only the flatten law and 6 pass; the extra 2 send every list to 0, or every list to 1, so a one-bit list does not collapse to its own bit: $`[1]`$ goes to 0, or $`[0]`$ goes to 1.
- **Laws, not just a signature.** An F-algebra ([F-algebras](../07-Category%20Theory%20in%20Outline/08-f-algebras-and-folds.md)) for $`F X = 1 + X \times X`$ is any constant with any binary operation: 32 on two points. The monad's laws cut them to 4.
- **Short lists suffice for the test.** The code checks lists up to length 3, enough because associativity and the identity law both show up there (Step 1).
- **A left adjoint is not enough for monadic.** Spaces have one, the discrete space, yet the monad it makes cannot see topology (Step 6).

---

## Why it works

### Step 0: lists are free, so a collapse is fixed by short lists

Every list is built from one-item lists by joining. An algebra must respect joining: collapse the pieces, then collapse the answers. So once the rule is known on the empty list and on pairs, it is known everywhere. Those two values are a monoid's identity and operation, and the flatten and unit laws become the monoid laws.

### Step 1: an algebra gives a monoid

Set $`x \cdot y = a([x, y])`$ and $`e = a([\,])`$. Two lists of chunks prove the laws.

- $`[[x, y], [z]]`$ and $`[[x], [y, z]]`$ both flatten to $`[x, y, z]`$. The flatten law collapses them to $`(x \cdot y) \cdot z`$ and $`x \cdot (y \cdot z)`$, so these are equal.
- $`[[\,], [x]]`$ flattens to $`[x]`$, so $`e \cdot x = a([x]) = x`$ by the unit law. $`[[x], [\,]]`$ gives $`x \cdot e = x`$.

<details>
<summary>Detailed proof: the algebra is the monoid's multiply-out, on every list</summary>

Show $`a([x_1, \ldots, x_n]) = e \cdot x_1 \cdot x_2 \cdots x_n`$ by induction on $`n`$. For $`n = 0`$ it is the definition of $`e`$. For $`n = 1`$ it is the unit law with $`e \cdot x_1 = x_1`$.

For $`n \ge 2`$, the list of chunks $`[[x_1, \ldots, x_{n-1}], [x_n]]`$ flattens to the whole list. The flatten law gives

$`\displaystyle a([x_1, \ldots, x_n]) = a([\,a([x_1, \ldots, x_{n-1}]),\ a([x_n])\,]) = a([x_1, \ldots, x_{n-1}]) \cdot x_n,`$

and the induction finishes it. So the algebra is completely fixed by its monoid.

</details>

### Step 2: a monoid gives an algebra

Given a monoid, define $`a`$ as its fold: start at $`e`$ and multiply in each item. The unit law is $`e \cdot x = x`$. The flatten law is the "two tills" fact of [Monoids and monads](../07-Category%20Theory%20in%20Outline/07-monoids-and-monads-for-programmers.md): folding chunks and then folding the answers equals folding the whole list, because brackets can move.

The two passages undo each other, by the fold in Step 1. Maps match too. A function $`h`$ is an algebra map exactly when $`h(x \cdot y) = h(x) \cdot h(y)`$ and $`h(e) = e`$: a monoid map. Over all 16 pairs of the 4 structures on bits, the code counts 24 algebra maps and 24 monoid maps, pair by pair equal. So $`\mathbf{Set}^T`$ for lists is the category of monoids.

### Step 3: the brute force on bits

The code builds every table from the 15 bit lists of length 0 to 3 to a bit: $`2^{15} = 32{,}768`$ tables. It checks the unit law and the flatten law on 176 lists of chunks.

| Road | Count |
| --- | --- |
| tables keeping both laws | 4 |
| binary operations on {0, 1} | 16 |
| of those, associative | 8 |
| with an identity: monoids | 4 |

The 4 monoids, multiplied out, are the 4 tables, one for one. Parity and its swapped twin are the 2-hour clock under its two labellings; AND and OR are $`(\{0, 1\}, \times)`$ under its two.

### Step 4: Maybe algebras are sets with a chosen point

For the Maybe monad, $`T X`$ is $`X`$ plus one extra member, "nothing"; a member $`x`$, wrapped, is written "just $`x`$". The unit law forces $`a(\text{just } x) = x`$. So the only free choice is $`a(\text{nothing})`$: a chosen point of $`A`$. The flatten law then holds for every choice.

On bits, 8 functions run from {0, 1, nothing} to {0, 1}; exactly 2 are algebras, choosing 0 or 1. The monads card warned against reading a missing lookup as 0. Read here, that choice is a Maybe algebra: legitimate when stated, a hidden error when silent.

### Step 5: Kleisli arrows are maps between free algebras

A Kleisli arrow $`f : X \to T Y`$ extends to the algebra map $`\mu_Y \circ T f`$ from $`(T X, \mu_X)`$ to $`(T Y, \mu_Y)`$: apply $`f`$ in every slot, then flatten. Going back, an algebra map $`h`$ gives $`h \circ \eta_X`$. These undo each other, because a free algebra map is fixed by where it sends the wrapped members.

For Maybe on bits: 27 functions run from {0, 1, nothing} to itself. Exactly 9 are maps of free algebras, and they are the 9 Kleisli arrows, each sending nothing to nothing. So $`\mathbf{Set}_T`$ is, up to equivalence, the free algebras alone, while $`\mathbf{Set}^T`$ has all of them.

Every adjunction that makes $`T`$ sits between these two. The Kleisli category is the smallest such, the algebras the largest, and the comparison functor $`K`$ is the arrow into the largest (Mac Lane, Chapter VI).

### Step 6: monadic or not

$`U`$ is monadic when $`K`$ is an equivalence: the structures in $`\mathcal{D}`$ are, up to isomorphism, exactly the algebras of $`U F`$. Beck's theorem gives a test that never mentions $`T`$.

**Beck's monadicity theorem** (stated, Riehl Chapter 5). A functor $`U : \mathcal{D} \to \mathcal{C}`$ is monadic exactly when:

1. $`U`$ has a left adjoint;
2. $`U`$ **reflects isomorphisms**: an arrow whose image under $`U`$ can be undone could already be undone in $`\mathcal{D}`$;
3. $`\mathcal{D}`$ has coequalisers of $`U`$-split pairs, and $`U`$ keeps them. A **coequaliser** glues the two images of each point of a pair of parallel arrows ([Universal properties](../07-Category%20Theory%20in%20Outline/04-universal-properties-limits-and-colimits.md)). A pair $`f, g : X \to Y`$ is $`U`$-split when its image in $`\mathcal{C}`$ has a gluing map $`q : U Y \to Q`$ with two ways back, $`s : Q \to U Y`$ and $`t : U Y \to U X`$, such that $`q s = \mathrm{id}`$, $`U f\, t = \mathrm{id}`$ and $`U g\, t = s q`$. A quotient with one way back is not enough.

<details>
<summary>Key steps of the proof, as Riehl and Mac Lane give them</summary>

Every algebra $`(A, a)`$ is a coequaliser of free algebras. The two arrows from $`T T A`$ to $`T A`$ are $`\mu_A`$ (flatten) and $`T a`$ (collapse inside), and $`a`$ glues them. In sets this pair is split: $`\eta_A`$ and $`\eta_{T A}`$ give the way back.

To build an inverse to $`K`$, take an algebra, form the matching pair of free objects in $`\mathcal{D}`$ using the left adjoint, and take its coequaliser there, which condition 3 supplies. Condition 3 also says $`U`$ keeps that coequaliser, so the result sits over $`A`$ with collapse $`a`$. Condition 2 then shows the round trips are isomorphisms, since $`U`$ sees them as bijections.

</details>

**Groups are monadic.** The left adjoint is the free group ([Adjunctions](../07-Category%20Theory%20in%20Outline/06-adjunctions.md)); its monad wraps a set in reduced words, and flattening multiplies out a word of words. A bijective homomorphism has a homomorphism as inverse, so condition 2 holds; quotient groups supply condition 3. The same check on the 4 monoids on bits: 8 bijective algebra maps, each with an algebra-map inverse.

**Spaces are not.** The forgetful functor from spaces to sets has a left adjoint: give a set the **discrete topology**, every subset open. Forgetting it gives the set back, so $`U F X = X`$ and the monad is the identity $`\mathrm{Id}`$. Its algebras need $`a \circ \mathrm{id} = \mathrm{id}`$, so $`a`$ is the identity: 1 algebra on each set.

But two points carry 4 topologies (three points carry 29). $`K`$ sends all 4 to one algebra. An equivalence is full and reflects isomorphisms, and $`K`$ does neither:

- **Not full** (full: every algebra map comes from a map of structures). From the indiscrete space (only the empty set and the whole set open) to the discrete one, all 4 functions are algebra maps, but only 2 are continuous.
- **Fails to reflect isomorphisms.** Among the 4 spaces on two points, 18 continuous bijections exist, and only 8 have a continuous inverse. The identity from discrete to indiscrete is a bijection that cannot be undone continuously, so condition 2 fails.

### Step 7: the house example, vector spaces over F2

Vector spaces over the two-member field F2 are monadic over sets. The free one on $`X`$ is the finite subsets of $`X`$, each read as a sum with coefficients 0 and 1. Flattening keeps the members that appear an odd number of times.

On bits the code finds 2 algebras, one for each choice of zero. Two points are too few to see the odd-count rule: flattening by plain union, whose algebras behave like OR, also finds 2. On the 4 points of F2^2 (pairs of bits, added place by place without carry) the two rules part. Adding a subset's members out keeps the odd-count flattening and breaks union; OR-ing them out does the reverse. The free one on 2 letters $`x`$, $`y`$ has 4 members: 0, $`x`$, $`y`$ and $`x + y`$. Those are the 4 binary operations of the theory, which [Lawvere theories](04-lawvere-theories.md) takes as its starting point.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| parity of chunk 10 | one 1 | 1 |
| parity of chunk 11001 | three 1s | 1 |
| parity of the two answers | 1 + 1, wrapped at 2 | 0 |
| parity of the whole 1011001 | four 1s | 0 |
| majority of the chunk votes 1, 1, 0 | two of three | 1 |
| majority of all 11 readings | four of eleven | 0 |
| rules on lists up to 3 bits | $`2^{15}`$ tables, both laws checked | **4 algebras, the 4 monoids** |

The parity bit for Y is 0, whatever the cut. Of all collapse rules on bits that leave a single bit as it is, only the 4 monoids give one answer for every cut.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Majority vote as a collapse rule | 1 from the chunks, 0 from the whole | not a monoid, so the flatten law fails |
| Unit law only | 8,192 tables, not 4 | regrouping is never tested |
| Flatten law only | 6 tables, 2 of them constant | a one-bit list must collapse to its own bit |
| Spaces read through their monad | 1 algebra against 4 spaces; 18 continuous bijections, 8 homeomorphisms | the forgetful functor is not monadic |

The code prints all four.

---

## Code, from first principles, and it actually runs

Python imports nothing and Rust uses no crates; neither uses a built-in fold. Two roads reach the 4 algebras on bits: brute force over all 32,768 tables against a search over the 16 binary operations for monoids, matched table for table and map for map. Two roads reach the Kleisli arrows: counting them against brute force over the 27 functions that might be free-algebra maps. The topology enumerator is checked against the known count of 29 topologies on three points. The F2 search is set against plain union on the 4 points of F2^2, where only odd-count flattening fits adding out.

### Python

```python
# Algebras for a monad -- the check behind the card.  Nothing is imported.
# Part 1 finds the list-monad algebras on the bits {0, 1} by brute force over
# every table on lists up to length 3, and the monoids on {0, 1} from binary
# operations, and matches them.  Part 2 does the Maybe monad and its Kleisli
# arrows.  Part 3 does vector spaces over F2.  Part 4 counts spaces on small
# sets, where the discrete-space adjunction gives the identity monad.
B = (0, 1)
NAMES = {6: "parity (2-hour clock)", 9: "parity, labels swapped", 8: "all clear (AND)", 14: "any alarm (OR)"}

def lists(n):                           # every bit list of length 0 to n, shortest first
    out, layer = [()], [()]
    for _ in range(n):
        layer = [l + (b,) for l in layer for b in B]
        out += layer
    return out

L3 = lists(3)
POS = {l: i for i, l in enumerate(L3)}

def nests(k, room):                     # every list of k chunks, joined length at most room
    if k == 0:
        return [()]
    return [(c,) + r for c in L3 if len(c) <= room for r in nests(k - 1, room - len(c))]

NESTS = [n for k in range(4) for n in nests(k, 3)]

def join(n):                            # mu, flatten: join a list of lists end to end
    out = ()
    for c in n:
        out += c
    return out

def ev(t, l): return (t >> POS[l]) & 1  # a table t gives each short list one bit
def unit_law(t): return all(ev(t, (b,)) == b for b in B)
def flat_law(t): return all(ev(t, join(n)) == ev(t, tuple(ev(t, c) for c in n)) for n in NESTS)
def op(c, x, y): return (c >> (2 * x + y)) & 1   # binary operation number c, 0 to 15
def fold(c, e, xs):                     # multiply a list out, from the identity
    acc = e
    for x in xs:
        acc = op(c, acc, x)
    return acc
def table(c, e): return sum(fold(c, e, l) << POS[l] for l in L3)
def yn(claim): return "yes" if claim else "no"

tables = range(2 ** len(L3))
algebras = [t for t in tables if unit_law(t) and flat_law(t)]
only_unit = sum(1 for t in tables if unit_law(t))
flat_only = [t for t in tables if flat_law(t) and t not in algebras]
only_flat = len(flat_only) + len(algebras)
assoc = [c for c in range(16) if all(op(c, op(c, x, y), z) == op(c, x, op(c, y, z))
                                     for x in B for y in B for z in B)]
monoids = [(c, e) for c in assoc for e in B if all(op(c, e, x) == x == op(c, x, e) for x in B)]
back = sorted((sum(ev(t, (x, y)) << (2 * x + y) for x in B for y in B), ev(t, ())) for t in algebras)
print(f"bit lists up to length 3: {len(L3)}; tables on them: {len(tables)}")
print(f"flatten law checked on {len(NESTS)} lists of chunks")
print(f"tables keeping the unit law: {only_unit}; the flatten law: {only_flat}; both: {len(algebras)}")
print(f"the {len(flat_only)} tables keeping only the flatten law are constant: {yn(flat_only == [0, 2 ** 15 - 1])}")
print(f"binary operations: 16; associative: {len(assoc)}; with an identity, monoids: {len(monoids)}")
print(f"labelled structures with a constant and an operation, no laws: {16 * 2}")
for c, e in monoids:
    print(f"monoid {NAMES[c]}: 00->{op(c,0,0)} 01->{op(c,0,1)} 10->{op(c,1,0)} 11->{op(c,1,1)}, "
          f"identity {e}; its fold is an algebra: {yn(table(c, e) in algebras)}")
print(f"every algebra read back as (operation, identity) is a monoid: {yn(back == sorted(monoids))}")
FUNS = [(0, 0), (0, 1), (1, 0), (1, 1)]   # every function from bits to bits
maps = [(i, j, h) for i, s in enumerate(algebras) for j, t in enumerate(algebras) for h in FUNS
        if all(h[ev(s, l)] == ev(t, tuple(h[x] for x in l)) for l in L3)]
hom_a = [sum(1 for m in maps if m[:2] == (i, j)) for i in range(4) for j in range(4)]
order = sorted(monoids, key=lambda m: table(*m))
hom_m = [sum(1 for h in FUNS if h[e] == f and all(h[op(c, x, y)] == op(d, h[x], h[y]) for x in B for y in B))
         for c, e in order for d, f in order]
print(f"algebra maps over the 16 pairs: {sum(hom_a)}; monoid maps: {sum(hom_m)}; pair by pair equal: {yn(hom_a == hom_m)}")
msg, cut = [1, 0, 1, 1, 0, 0, 1], 2         # the 7-bit code of the letter Y
parts = [fold(6, 0, msg[:cut]), fold(6, 0, msg[cut:])]
print(f"parity of {msg}: whole {fold(6, 0, msg)}; chunks {msg[:cut]} {msg[cut:]} give {parts}, then {fold(6, 0, parts)}")
def major(xs): return 1 if 2 * sum(xs) > len(xs) else 0
chunks = [(1, 1, 0), (1, 1, 0), (0, 0, 0, 0, 0)]
votes = [major(c) for c in chunks]
print(f"majority: whole list {major(join(chunks))}; chunk votes {votes}, then {major(votes)}")
print(f"majority table up to length 3 keeps the flatten law: "
      f"{yn(flat_law(sum(major(l) << POS[l] for l in L3)))}")

N, TB = 2, (0, 1, 2)                    # Maybe: 0, 1 are just 0, just 1; 2 is nothing
def mu(m): return m if m < 3 else N     # Maybe of Maybe: 0..2 = just m, 3 = nothing
maybe_alg = [a for a in [(p, q, r) for p in B for q in B for r in B]
             if a[0] == 0 and a[1] == 1 and all(a[mu(m)] == a[a[m] if m < 3 else N] for m in range(4))]
print(f"Maybe: maps from 0, 1, nothing to bits: 8; algebras: {len(maybe_alg)}; "
      f"chosen points {[a[N] for a in maybe_alg]}")
free_maps = [h for h in [(p, q, r) for p in TB for q in TB for r in TB]
             if all(h[mu(m)] == mu(h[m] if m < 3 else 3) for m in range(4))]
kleisli = [(p, q) for p in TB for q in TB]
print(f"Kleisli arrows from bits to Maybe bits: {len(kleisli)}; maps of free algebras: {len(free_maps)} of 27; "
      f"each is its Kleisli arrow plus nothing to nothing: {yn(sorted(h[:2] for h in free_maps) == kleisli)}")

def f2_law(a, n, plus):                 # n points; subsets as masks; flatten a set of subsets by plus
    if any(a[1 << x] != x for x in range(n)): return False        # the unit law
    for s in range(2 ** 2 ** n):
        mu_s, ta = 0, 0
        for sub in range(2 ** n):
            if s >> sub & 1: mu_s, ta = plus(mu_s, sub), plus(ta, 1 << a[sub])
        if a[mu_s] != a[ta]: return False
    return True
XOR, OR = (lambda p, q: p ^ q), (lambda p, q: p | q)  # F2: keep odd counts; OR: plain union
f2, f2u = ([a for a in [(p, q, r, w) for p in B for q in B for r in B for w in B] if f2_law(a, 2, op)] for op in (XOR, OR))
print(f"F2 vector-space structures on bits: {len(f2)}; zero is {[a[0] for a in f2]}; "
      f"with union flattening instead: {len(f2u)}; free one on 2 letters has {2 ** 2} members")
adds, ors = [0] * 16, [0] * 16          # F2^2 as the 4 points 0..3: add a subset out, or OR it out
for S, x in [(S, x) for S in range(16) for x in range(4) if S >> x & 1]:
    adds[S] ^= x; ors[S] |= x
k4 = [f2_law(t, 4, p) for t in (adds, ors) for p in (XOR, OR)]
print(f"on the 4 points of F2^2: adding out keeps odd-count flattening: {yn(k4[0])}, union: {yn(k4[1])}; "
      f"OR-ing out keeps odd-count: {yn(k4[2])}, union: {yn(k4[3])}")

def topologies(n):                      # families of subsets of n points closed under union, meet
    full, subs = 2 ** n - 1, range(2 ** n)
    fams = [[s for s in subs if f >> s & 1] for f in range(2 ** 2 ** n)]
    return [f for f in fams if 0 in f and full in f and all(a | b in f and a & b in f for a in f for b in f)]
T2 = topologies(2)
def cont(f, s, t): return all(sum(1 << x for x in B if v >> f[x] & 1) in s for v in t)
pairs = [(f, s, t) for s in T2 for t in T2 for f in [(0, 1), (1, 0)] if cont(f, s, t)]
homeo = [p for p in pairs if cont(p[0], p[2], p[1])]
disc, indisc = [0, 1, 2, 3], [0, 3]
id_alg = [a for a in FUNS if all(a[x] == x for x in B) and all(a[a[x]] == a[x] for x in B)]
print(f"topologies on 2 points: {len(T2)}; on 3 points: {len(topologies(3))}; "
      f"identity-monad algebras on 2 points: {len(id_alg)}")
print(f"continuous bijections between them: {len(pairs)}; homeomorphisms: {len(homeo)}")
print(f"functions from indiscrete to discrete bits: 4; continuous: "
      f"{sum(1 for f in [(0, 0), (0, 1), (1, 0), (1, 1)] if cont(f, indisc, disc))}")
bij = [m for m in maps if m[2][0] != m[2][1]]
print(f"bijective algebra maps among the 4 algebras: {len(bij)}; inverse also an algebra map: "
      f"{yn(all((j, i, h) in maps for i, j, h in bij))}")
assert len(algebras) == 4 and len(monoids) == 4               # brute force against monoid search
assert sorted(table(c, e) for c, e in monoids) == algebras and back == sorted(monoids)
assert hom_a == hom_m and len(assoc) == 8                     # the maps match pair by pair
assert fold(6, 0, msg) == fold(6, 0, parts) and major(join(chunks)) != major(votes)
assert [a[N] for a in maybe_alg] == [0, 1] and sorted(h[:2] for h in free_maps) == kleisli
assert len(f2) == 2 and len(T2) == 4 and len(topologies(3)) == 29   # 29: the known count
assert k4 == [True, False, False, True]                       # odd counts are F2's own flattening
assert len(homeo) < len(pairs) and id_alg == [(0, 1)] and all((j, i, h) in maps for i, j, h in bij)
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
bit lists up to length 3: 15; tables on them: 32768
flatten law checked on 176 lists of chunks
tables keeping the unit law: 8192; the flatten law: 6; both: 4
the 2 tables keeping only the flatten law are constant: yes
binary operations: 16; associative: 8; with an identity, monoids: 4
labelled structures with a constant and an operation, no laws: 32
monoid parity (2-hour clock): 00->0 01->1 10->1 11->0, identity 0; its fold is an algebra: yes
monoid all clear (AND): 00->0 01->0 10->0 11->1, identity 1; its fold is an algebra: yes
monoid parity, labels swapped: 00->1 01->0 10->0 11->1, identity 1; its fold is an algebra: yes
monoid any alarm (OR): 00->0 01->1 10->1 11->1, identity 0; its fold is an algebra: yes
every algebra read back as (operation, identity) is a monoid: yes
algebra maps over the 16 pairs: 24; monoid maps: 24; pair by pair equal: yes
parity of [1, 0, 1, 1, 0, 0, 1]: whole 0; chunks [1, 0] [1, 1, 0, 0, 1] give [1, 1], then 0
majority: whole list 0; chunk votes [1, 1, 0], then 1
majority table up to length 3 keeps the flatten law: no
Maybe: maps from 0, 1, nothing to bits: 8; algebras: 2; chosen points [0, 1]
Kleisli arrows from bits to Maybe bits: 9; maps of free algebras: 9 of 27; each is its Kleisli arrow plus nothing to nothing: yes
F2 vector-space structures on bits: 2; zero is [0, 1]; with union flattening instead: 2; free one on 2 letters has 4 members
on the 4 points of F2^2: adding out keeps odd-count flattening: yes, union: no; OR-ing out keeps odd-count: no, union: yes
topologies on 2 points: 4; on 3 points: 29; identity-monad algebras on 2 points: 1
continuous bijections between them: 18; homeomorphisms: 8
functions from indiscrete to discrete bits: 4; continuous: 2
bijective algebra maps among the 4 algebras: 8; inverse also an algebra map: yes
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Algebras for a monad -- the same check as the Python, in Rust.  No crates.
// Part 1 finds the list-monad algebras on the bits {0, 1} by brute force over
// every table on lists up to length 3, and the monoids on {0, 1} from binary
// operations, and matches them.  Part 2 does the Maybe monad and its Kleisli
// arrows.  Part 3 does vector spaces over F2.  Part 4 counts spaces on small
// sets, where the discrete-space adjunction gives the identity monad.
type L = Vec<u8>;
const N: usize = 2; // Maybe: 0, 1 are just 0, just 1; 2 is nothing
const FUNS: [[u8; 2]; 4] = [[0, 0], [0, 1], [1, 0], [1, 1]]; // every function from bits to bits

fn name(c: u32) -> &'static str {
    match c { 6 => "parity (2-hour clock)", 9 => "parity, labels swapped", 8 => "all clear (AND)", _ => "any alarm (OR)" }
}
fn lists(n: usize) -> Vec<L> { // every bit list of length 0 to n, shortest first
    let (mut out, mut layer): (Vec<L>, Vec<L>) = (vec![vec![]], vec![vec![]]);
    for _ in 0..n {
        layer = layer.iter().flat_map(|l| (0..2u8).map(move |b| { let mut m = l.clone(); m.push(b); m })).collect();
        out.extend(layer.iter().cloned());
    }
    out
}
fn pos(l: &[u8]) -> usize { // where a list sits in the shortest-first order
    let mut v = 0;
    for &b in l { v = 2 * v + b as usize }
    (1 << l.len()) - 1 + v
}
fn nests(l3: &[L], k: usize, room: usize) -> Vec<Vec<L>> { // k chunks, joined length at most room
    if k == 0 { return vec![vec![]] }
    let mut out = Vec::new();
    for c in l3.iter().filter(|c| c.len() <= room) {
        for r in nests(l3, k - 1, room - c.len()) {
            let mut n = vec![c.clone()];
            n.extend(r);
            out.push(n);
        }
    }
    out
}
fn join(n: &[L]) -> L { // mu, flatten: join a list of lists end to end
    let mut out = Vec::new();
    for c in n { out.extend(c.iter().copied()) }
    out
}
fn ev(t: u32, l: &[u8]) -> u8 { ((t >> pos(l)) & 1) as u8 } // a table gives each short list one bit
fn unit_law(t: u32) -> bool { (0..2u8).all(|b| ev(t, &[b]) == b) }
fn flat_law(t: u32, ns: &[Vec<L>]) -> bool {
    ns.iter().all(|n| ev(t, &join(n)) == ev(t, &n.iter().map(|c| ev(t, c)).collect::<L>()))
}
fn op(c: u32, x: u8, y: u8) -> u8 { ((c >> (2 * x + y)) & 1) as u8 } // binary operation number c
fn fold(c: u32, e: u8, xs: &[u8]) -> u8 { // multiply a list out, from the identity
    let mut acc = e;
    for &x in xs { acc = op(c, acc, x) }
    acc
}
fn table(c: u32, e: u8, l3: &[L]) -> u32 { l3.iter().map(|l| (fold(c, e, l) as u32) << pos(l)).sum() }
fn yn(claim: bool) -> &'static str { if claim { "yes" } else { "no" } }
fn major(xs: &[u8]) -> u8 { if 2 * xs.iter().map(|&x| x as usize).sum::<usize>() > xs.len() { 1 } else { 0 } }
fn mu(m: usize) -> usize { if m < 3 { m } else { N } } // Maybe of Maybe: 0..2 = just m, 3 = nothing
fn f2_law(a: &[u8], n: usize, plus: fn(usize, usize) -> usize) -> bool { // n points; subsets as masks; flatten by plus
    (0..n).all(|x| a[1 << x] as usize == x) && (0..1usize << (1 << n)).all(|s| { // the unit law, then flattening
        let (mut mu_s, mut ta) = (0usize, 0usize);
        for sub in 0..1usize << n { if s >> sub & 1 == 1 { mu_s = plus(mu_s, sub); ta = plus(ta, 1 << a[sub]) } }
        a[mu_s] == a[ta] })
}
fn topologies(n: u32) -> Vec<Vec<u32>> { // families closed under union and meet
    let full = (1u32 << n) - 1;
    (0..1u64 << (1u32 << n)).map(|f| (0..1u32 << n).filter(|&s| f >> s & 1 == 1).collect::<Vec<u32>>())
        .filter(|f| f.contains(&0) && f.contains(&full)
            && f.iter().all(|a| f.iter().all(|b| f.contains(&(a | b)) && f.contains(&(a & b)))))
        .collect()
}
fn cont(f: &[u8; 2], s: &[u32], t: &[u32]) -> bool {
    t.iter().all(|v| s.contains(&(0..2u8).filter(|&x| v >> f[x as usize] & 1 == 1).map(|x| 1u32 << x).sum()))
}

fn main() {
    let l3 = lists(3);
    let ns: Vec<Vec<L>> = (0..4).flat_map(|k| nests(&l3, k, 3)).collect();
    let all: u32 = 1 << l3.len();
    let algebras: Vec<u32> = (0..all).filter(|&t| unit_law(t) && flat_law(t, &ns)).collect();
    let only_unit = (0..all).filter(|&t| unit_law(t)).count();
    let flat_only: Vec<u32> = (0..all).filter(|&t| flat_law(t, &ns) && !algebras.contains(&t)).collect();
    let assoc: Vec<u32> = (0..16).filter(|&c| (0..8u8).all(|i| { let (x, y, z) = (i >> 2, i >> 1 & 1, i & 1);
        op(c, op(c, x, y), z) == op(c, x, op(c, y, z)) })).collect();
    let mut monoids: Vec<(u32, u8)> = Vec::new();
    for &c in &assoc { for e in 0..2u8 { if (0..2u8).all(|x| op(c, e, x) == x && op(c, x, e) == x) { monoids.push((c, e)) } } }
    let mut back: Vec<(u32, u8)> = algebras.iter().map(|&t| ((0..4u32).map(|i|
        (ev(t, &[(i >> 1) as u8, (i & 1) as u8]) as u32) << i).sum(), ev(t, &[]))).collect();
    back.sort();
    println!("bit lists up to length 3: {}; tables on them: {}", l3.len(), all);
    println!("flatten law checked on {} lists of chunks", ns.len());
    println!("tables keeping the unit law: {}; the flatten law: {}; both: {}", only_unit, flat_only.len() + algebras.len(), algebras.len());
    println!("the {} tables keeping only the flatten law are constant: {}", flat_only.len(), yn(flat_only == vec![0, (1 << 15) - 1]));
    println!("binary operations: 16; associative: {}; with an identity, monoids: {}", assoc.len(), monoids.len());
    println!("labelled structures with a constant and an operation, no laws: {}", 16 * 2);
    for &(c, e) in &monoids {
        println!("monoid {}: 00->{} 01->{} 10->{} 11->{}, identity {}; its fold is an algebra: {}", name(c),
                 op(c, 0, 0), op(c, 0, 1), op(c, 1, 0), op(c, 1, 1), e, yn(algebras.contains(&table(c, e, &l3))));
    }
    println!("every algebra read back as (operation, identity) is a monoid: {}", yn(back == monoids));
    let mut maps: Vec<(usize, usize, [u8; 2])> = Vec::new();
    for (i, &s) in algebras.iter().enumerate() { for (j, &t) in algebras.iter().enumerate() { for h in FUNS {
        if l3.iter().all(|l| h[ev(s, l) as usize] == ev(t, &l.iter().map(|&x| h[x as usize]).collect::<L>())) { maps.push((i, j, h)) }
    } } }
    let hom_a: Vec<usize> = (0..16).map(|k| maps.iter().filter(|m| (m.0, m.1) == (k / 4, k % 4)).count()).collect();
    let mut order = monoids.clone();
    order.sort_by_key(|&(c, e)| table(c, e, &l3));
    let mut hom_m: Vec<usize> = Vec::new();
    for &(c, e) in &order { for &(d, f) in &order {
        hom_m.push(FUNS.iter().filter(|h| h[e as usize] == f && (0..4u8).all(|i| { let (x, y) = (i >> 1, i & 1);
            h[op(c, x, y) as usize] == op(d, h[x as usize], h[y as usize]) })).count());
    } }
    println!("algebra maps over the 16 pairs: {}; monoid maps: {}; pair by pair equal: {}",
             hom_a.iter().sum::<usize>(), hom_m.iter().sum::<usize>(), yn(hom_a == hom_m));
    let (msg, cut): (L, usize) = (vec![1, 0, 1, 1, 0, 0, 1], 2); // the 7-bit code of the letter Y
    let parts = vec![fold(6, 0, &msg[..cut]), fold(6, 0, &msg[cut..])];
    println!("parity of {:?}: whole {}; chunks {:?} {:?} give {:?}, then {}", msg, fold(6, 0, &msg),
             &msg[..cut], &msg[cut..], parts, fold(6, 0, &parts));
    let chunks: Vec<L> = vec![vec![1, 1, 0], vec![1, 1, 0], vec![0, 0, 0, 0, 0]];
    let votes: L = chunks.iter().map(|c| major(c)).collect();
    println!("majority: whole list {}; chunk votes {:?}, then {}", major(&join(&chunks)), votes, major(&votes));
    let maj: u32 = l3.iter().map(|l| (major(l) as u32) << pos(l)).sum();
    println!("majority table up to length 3 keeps the flatten law: {}", yn(flat_law(maj, &ns)));
    let maybe_alg: Vec<[u8; 3]> = (0..8u8).map(|i| [i >> 2, i >> 1 & 1, i & 1])
        .filter(|a| a[0] == 0 && a[1] == 1 && (0..4).all(|m| a[mu(m)] == a[if m < 3 { a[m] as usize } else { N }])).collect();
    println!("Maybe: maps from 0, 1, nothing to bits: 8; algebras: {}; chosen points {:?}",
             maybe_alg.len(), maybe_alg.iter().map(|a| a[N]).collect::<L>());
    let free_maps: Vec<[usize; 3]> = (0..27usize).map(|i| [i / 9, i / 3 % 3, i % 3])
        .filter(|h| (0..4).all(|m| h[mu(m)] == mu(if m < 3 { h[m] } else { 3 }))).collect();
    let kleisli: Vec<[usize; 2]> = (0..9usize).map(|i| [i / 3, i % 3]).collect();
    let mut restr: Vec<[usize; 2]> = free_maps.iter().map(|h| [h[0], h[1]]).collect();
    restr.sort();
    println!("Kleisli arrows from bits to Maybe bits: {}; maps of free algebras: {} of 27; each is its Kleisli arrow plus nothing to nothing: {}",
             kleisli.len(), free_maps.len(), yn(restr == kleisli));
    let (xor, or): (fn(usize, usize) -> usize, fn(usize, usize) -> usize) = (|p, q| p ^ q, |p, q| p | q); // F2: odd counts; OR: union
    let cands: Vec<[u8; 4]> = (0..16u8).map(|i| [i >> 3, i >> 2 & 1, i >> 1 & 1, i & 1]).collect();
    let f2: Vec<&[u8; 4]> = cands.iter().filter(|a| f2_law(&a[..], 2, xor)).collect();
    println!("F2 vector-space structures on bits: {}; zero is {:?}; with union flattening instead: {}; free one on 2 letters has {} members",
             f2.len(), f2.iter().map(|a| a[0]).collect::<L>(), cands.iter().filter(|a| f2_law(&a[..], 2, or)).count(), 1 << 2);
    let (mut adds, mut ors) = ([0u8; 16], [0u8; 16]); // F2^2 as the 4 points 0..3: add a subset out, or OR it out
    for s in 0..16usize { for x in 0..4u8 { if s >> x & 1 == 1 { adds[s] ^= x; ors[s] |= x } } }
    let k4: Vec<bool> = [adds, ors].iter().flat_map(|t| [xor, or].map(|p| f2_law(t, 4, p))).collect();
    println!("on the 4 points of F2^2: adding out keeps odd-count flattening: {}, union: {}; OR-ing out keeps odd-count: {}, union: {}",
             yn(k4[0]), yn(k4[1]), yn(k4[2]), yn(k4[3]));
    let (t2, t3) = (topologies(2), topologies(3));
    let mut pairs: Vec<(usize, usize, [u8; 2])> = Vec::new();
    for (i, s) in t2.iter().enumerate() { for (j, t) in t2.iter().enumerate() { for f in [[0u8, 1], [1, 0]] {
        if cont(&f, s, t) { pairs.push((i, j, f)) }
    } } }
    let homeo = pairs.iter().filter(|p| cont(&p.2, &t2[p.1], &t2[p.0])).count();
    let id_alg: Vec<[u8; 2]> = FUNS.iter().copied()
        .filter(|a| (0..2u8).all(|x| a[x as usize] == x && a[a[x as usize] as usize] == a[x as usize])).collect();
    println!("topologies on 2 points: {}; on 3 points: {}; identity-monad algebras on 2 points: {}", t2.len(), t3.len(), id_alg.len());
    println!("continuous bijections between them: {}; homeomorphisms: {}", pairs.len(), homeo);
    println!("functions from indiscrete to discrete bits: 4; continuous: {}",
             FUNS.iter().filter(|f| cont(f, &[0, 3], &[0, 1, 2, 3])).count());
    let bij: Vec<&(usize, usize, [u8; 2])> = maps.iter().filter(|m| m.2[0] != m.2[1]).collect();
    let inv_ok = bij.iter().all(|&&(i, j, h)| maps.contains(&(j, i, h)));
    println!("bijective algebra maps among the 4 algebras: {}; inverse also an algebra map: {}", bij.len(), yn(inv_ok));
    let mut st: Vec<u32> = monoids.iter().map(|&(c, e)| table(c, e, &l3)).collect();
    st.sort();
    assert!(algebras.len() == 4 && monoids.len() == 4); // brute force against monoid search
    assert!(st == algebras && back == monoids);
    assert!(hom_a == hom_m && assoc.len() == 8); // the maps match pair by pair
    assert!(fold(6, 0, &msg) == fold(6, 0, &parts) && major(&join(&chunks)) != major(&votes));
    assert!(maybe_alg.iter().map(|a| a[N]).collect::<L>() == vec![0, 1] && restr == kleisli);
    assert!(f2.len() == 2 && k4 == vec![true, false, false, true] && t2.len() == 4 && t3.len() == 29); // 29: the known count
    assert!(homeo < pairs.len() && id_alg == vec![[0, 1]] && inv_ok);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
bit lists up to length 3: 15; tables on them: 32768
flatten law checked on 176 lists of chunks
tables keeping the unit law: 8192; the flatten law: 6; both: 4
the 2 tables keeping only the flatten law are constant: yes
binary operations: 16; associative: 8; with an identity, monoids: 4
labelled structures with a constant and an operation, no laws: 32
monoid parity (2-hour clock): 00->0 01->1 10->1 11->0, identity 0; its fold is an algebra: yes
monoid all clear (AND): 00->0 01->0 10->0 11->1, identity 1; its fold is an algebra: yes
monoid parity, labels swapped: 00->1 01->0 10->0 11->1, identity 1; its fold is an algebra: yes
monoid any alarm (OR): 00->0 01->1 10->1 11->1, identity 0; its fold is an algebra: yes
every algebra read back as (operation, identity) is a monoid: yes
algebra maps over the 16 pairs: 24; monoid maps: 24; pair by pair equal: yes
parity of [1, 0, 1, 1, 0, 0, 1]: whole 0; chunks [1, 0] [1, 1, 0, 0, 1] give [1, 1], then 0
majority: whole list 0; chunk votes [1, 1, 0], then 1
majority table up to length 3 keeps the flatten law: no
Maybe: maps from 0, 1, nothing to bits: 8; algebras: 2; chosen points [0, 1]
Kleisli arrows from bits to Maybe bits: 9; maps of free algebras: 9 of 27; each is its Kleisli arrow plus nothing to nothing: yes
F2 vector-space structures on bits: 2; zero is [0, 1]; with union flattening instead: 2; free one on 2 letters has 4 members
on the 4 points of F2^2: adding out keeps odd-count flattening: yes, union: no; OR-ing out keeps odd-count: no, union: yes
topologies on 2 points: 4; on 3 points: 29; identity-monad algebras on 2 points: 1
continuous bijections between them: 18; homeomorphisms: 8
functions from indiscrete to discrete bits: 4; continuous: 2
bijective algebra maps among the 4 algebras: 8; inverse also an algebra map: yes
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves the theorems of Steps 1, 2 and 6 for every set, and checks the small counts by full search.

- Take any set $`A`$ and a collapse rule $`a`$ from lists of members of $`A`$ to $`A`$. Then $`a`$ is a list-monad algebra exactly when it multiplies lists out in some monoid on $`A`$.
- That monoid is unique, so list-monad algebras on a set match its monoids one for one.
- Groups are monadic over sets: the comparison functor from groups to the algebras of the free-group monad is an equivalence.
- Spaces are not monadic over sets, whatever left adjoint is chosen. The identity from the discrete to the indiscrete two-point space is a continuous bijection with no continuous inverse.
- On bits there are 16 binary operations, 8 of them associative and 4 of them monoids.
- Of the 8 maps from {0, 1, nothing} to {0, 1}, exactly 2 are Maybe algebras.
- Of the 27 maps from {0, 1, nothing} to itself, 9 are maps of free algebras, matching the 9 Kleisli arrows.
- Two points carry 4 topologies, and three points carry 29.
- Parity of the Y message gives 0 by both roads. Majority vote gives 1 from the chunks 110, 110, 00000 and 0 from the whole.

The search over all 32,768 tables, the algebra-map counts, the continuous-bijection counts and the F2 vector spaces are left to the Python and Rust checks.

```lean
-- Algebras for a monad: the list-monad algebras on a set are exactly its monoids, groups are monadic over sets and spaces are not.
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monad.Adjunction
import Mathlib.Data.List.Monad
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Algebra.Category.Grp.Adjunctions
import Mathlib.Topology.Category.TopCat.Adjunctions
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Option
import Mathlib.Data.Fintype.Powerset
import Mathlib.Algebra.Group.Ext

open CategoryTheory

universe u

theorem list_algebra_laws_iff (A : Type u) (a : List A → A) :
    ((ofTypeMonad List.{u}).η.app A ≫ (↾a : (ofTypeMonad List.{u}).obj A ⟶ A) = 𝟙 A ∧
      (ofTypeMonad List.{u}).μ.app A ≫ (↾a : (ofTypeMonad List.{u}).obj A ⟶ A) =
        (ofTypeMonad List.{u}).map (↾a : (ofTypeMonad List.{u}).obj A ⟶ A) ≫ ↾a) ↔
      ((∀ x, a [x] = x) ∧ ∀ L : List (List A), a L.flatten = a (L.map a)) := by
  constructor
  · rintro ⟨h1, h2⟩
    refine ⟨fun x => ?_, fun L => ?_⟩
    · have := congrArg (fun k => k x) h1
      exact this
    · have := congrArg (fun k => k L) h2
      change a (joinM L) = a (Functor.map a L) at this
      simpa [joinM] using this
  · rintro ⟨h1, h2⟩
    constructor
    · ext x; exact h1 x
    · ext (L : List (List A))
      change a (joinM L) = a (Functor.map a L)
      have e1 : (L >>= id) = L.flatten := by simp
      have e2 : (a <$> L) = L.map a := rfl
      simp only [joinM, e1, e2]
      exact h2 L

#print axioms list_algebra_laws_iff

theorem list_laws_iff_unique_monoid (A : Type u) (a : List A → A) :
    ((∀ x, a [x] = x) ∧ ∀ L : List (List A), a L.flatten = a (L.map a)) ↔
      ∃! M : Monoid A, ∀ l : List A, a l = @List.prod A M.toMul M.toOne l := by
  constructor
  · rintro ⟨h1, h2⟩
    have hcons : ∀ x l, a (x :: l) = a [x, a l] := by
      intro x l
      have := h2 [[x], l]
      simpa [h1] using this
    let M : Monoid A :=
      { mul := fun x y => a [x, y]
        one := a []
        mul_assoc := by
          intro x y z
          show a [a [x, y], z] = a [x, a [y, z]]
          have e1 := h2 [[x, y], [z]]
          have e2 := h2 [[x], [y, z]]
          simp only [List.flatten_cons, List.flatten_nil, List.map_cons, List.map_nil, h1,
            List.cons_append, List.nil_append, List.append_nil] at e1 e2
          exact e1.symm.trans e2
        one_mul := by
          intro x
          show a [a [], x] = x
          have e := h2 [[], [x]]
          simp only [List.flatten_cons, List.flatten_nil, List.map_cons, List.map_nil, h1,
            List.nil_append, List.append_nil] at e
          exact e.symm
        mul_one := by
          intro x
          show a [x, a []] = x
          have e := h2 [[x], []]
          simp only [List.flatten_cons, List.flatten_nil, List.map_cons, List.map_nil, h1,
            List.append_nil] at e
          exact e.symm }
    have hM : ∀ l : List A, a l = @List.prod A M.toMul M.toOne l := by
      intro l
      induction l with
      | nil => rfl
      | cons x l ih =>
        rw [hcons, ih]
        rfl
    refine ⟨M, hM, fun M' hM' => ?_⟩
    apply Monoid.ext
    funext x y
    let _ := M'
    have e := hM' [x, y]
    rw [List.prod_cons, List.prod_singleton] at e
    exact e.symm
  · rintro ⟨M, hM, -⟩
    let _ := M
    refine ⟨fun x => by rw [hM, List.prod_singleton], fun L => ?_⟩
    rw [hM, hM, List.prod_flatten]
    congr 1
    exact List.map_congr_left (fun l _ => (hM l).symm)

#print axioms list_laws_iff_unique_monoid

theorem grp_comparison_full : (Monad.comparison GrpCat.adj.{u}).Full := by
  constructor
  intro G H φ
  have hφ := φ.h
  let f : G → H := fun x => φ.f x
  have key : ∀ x y : G, f (x * y) = f x * f y := by
    intro x y
    have := congrArg (fun k => k (FreeGroup.of x * FreeGroup.of y : FreeGroup G)) hφ
    change FreeGroup.lift id (FreeGroup.map f (FreeGroup.of x * FreeGroup.of y)) =
      f (FreeGroup.lift id (FreeGroup.of x * FreeGroup.of y)) at this
    simpa using this.symm
  refine ⟨GrpCat.ofHom (MonoidHom.mk' f key), ?_⟩
  ext x
  rfl

#print axioms grp_comparison_full

theorem grp_comparison_essSurj : (Monad.comparison GrpCat.adj.{u}).EssSurj := by
  constructor
  intro X
  let α : FreeGroup X.A → X.A := fun w => X.a w
  have h1 : ∀ x, α (FreeGroup.of x) = x := fun x => congrArg (fun k => k x) X.unit
  have h2 : ∀ W : FreeGroup (FreeGroup X.A),
      α (FreeGroup.lift id W) = α (FreeGroup.map α W) := fun W => congrArg (fun k => k W) X.assoc
  have hmul : ∀ w₁ w₂ : FreeGroup X.A,
      α (w₁ * w₂) = α (FreeGroup.of (α w₁) * FreeGroup.of (α w₂)) := by
    intro w₁ w₂
    have := h2 (FreeGroup.of w₁ * FreeGroup.of w₂)
    simpa using this
  let grp : Group X.A :=
    { mul := fun x y => α (FreeGroup.of x * FreeGroup.of y)
      one := α 1
      inv := fun x => α (FreeGroup.of x)⁻¹
      mul_assoc := by
        intro x y z
        show α (FreeGroup.of (α (FreeGroup.of x * FreeGroup.of y)) * FreeGroup.of z) =
          α (FreeGroup.of x * FreeGroup.of (α (FreeGroup.of y * FreeGroup.of z)))
        have e1 := hmul (FreeGroup.of x * FreeGroup.of y) (FreeGroup.of z)
        rw [h1] at e1
        have e2 := hmul (FreeGroup.of x) (FreeGroup.of y * FreeGroup.of z)
        rw [h1] at e2
        rw [← e1, ← e2, mul_assoc]
      one_mul := by
        intro x
        show α (FreeGroup.of (α 1) * FreeGroup.of x) = x
        have e := hmul 1 (FreeGroup.of x)
        rw [h1] at e
        rw [← e, one_mul, h1]
      mul_one := by
        intro x
        show α (FreeGroup.of x * FreeGroup.of (α 1)) = x
        have e := hmul (FreeGroup.of x) 1
        rw [h1] at e
        rw [← e, mul_one, h1]
      inv_mul_cancel := by
        intro x
        show α (FreeGroup.of (α (FreeGroup.of x)⁻¹) * FreeGroup.of x) = α 1
        have e := hmul (FreeGroup.of x)⁻¹ (FreeGroup.of x)
        rw [h1] at e
        rw [← e, inv_mul_cancel] }
  let αhom : FreeGroup X.A →* X.A := MonoidHom.mk' α hmul
  have hlift : ∀ w, α w = FreeGroup.lift id w := by
    intro w
    have := FreeGroup.ext_hom αhom (FreeGroup.lift id)
      (fun x => by
        show α (FreeGroup.of x) = _
        rw [h1, FreeGroup.lift_apply_of]; rfl)
    exact congrArg (fun f => f w) this
  refine ⟨GrpCat.of X.A, ⟨Monad.Algebra.isoMk (Iso.refl _) ?_⟩⟩
  ext (w : FreeGroup X.A)
  change α (FreeGroup.map (id : X.A → X.A) w) = (FreeGroup.lift (id : X.A → X.A) w : X.A)
  rw [FreeGroup.map.id]
  exact hlift w

#print axioms grp_comparison_essSurj

/-- A collapse rule `a : List A → A` is an algebra for the list monad (Mathlib's
`Monad.Algebra` laws for the list monad on sets: `a ∘ η = id` and `a ∘ μ = a ∘ T a`,
a one-item list collapses to its own item and flattening then collapsing equals
collapsing each chunk then collapsing the answers) exactly when it is the
multiply-out of a monoid on `A`, and that monoid is unique. So list-monad algebras
on `A` correspond one for one to monoids on `A`. -/
theorem list_monad_algebras_are_monoids (A : Type u) (a : List A → A) :
    ((ofTypeMonad List.{u}).η.app A ≫ (↾a : (ofTypeMonad List.{u}).obj A ⟶ A) = 𝟙 A ∧
      (ofTypeMonad List.{u}).μ.app A ≫ (↾a : (ofTypeMonad List.{u}).obj A ⟶ A) =
        (ofTypeMonad List.{u}).map (↾a : (ofTypeMonad List.{u}).obj A ⟶ A) ≫ ↾a) ↔
      ∃! M : Monoid A, ∀ l : List A, a l = @List.prod A M.toMul M.toOne l := by
  rw [list_algebra_laws_iff]
  exact list_laws_iff_unique_monoid A a

/-- Groups are monadic over sets: the forgetful functor from groups to sets has a left
adjoint and its comparison functor into the algebras of the resulting monad is an
equivalence. -/
theorem groups_are_monadic : Nonempty (MonadicRightAdjoint (forget GrpCat.{u})) := by
  have := grp_comparison_full.{u}
  have := grp_comparison_essSurj.{u}
  exact ⟨{ L := GrpCat.free, adj := GrpCat.adj, eqv := { } }⟩

/-- Spaces are not monadic over sets: although the forgetful functor from topological
spaces to sets has a left adjoint (the discrete topology), no choice of left adjoint
makes the comparison functor into the algebras of its monad an equivalence. -/
theorem spaces_are_not_monadic : ¬ Nonempty (MonadicRightAdjoint (forget TopCat.{u})) := by
  rintro ⟨h⟩
  have : (forget TopCat.{u}).ReflectsIsomorphisms :=
    reflectsIsomorphisms_of_iso (Monad.comparisonForget (monadicAdjunction (forget TopCat.{u})))
  let f := @TopCat.ofHom (ULift.{u} Bool) (ULift.{u} Bool) ⊥ ⊤
    (@ContinuousMap.mk _ _ ⊥ ⊤ id (by
      rw [@continuous_def _ _ ⊥ ⊤]; intro s _; trivial))
  have hf : IsIso ((forget TopCat.{u}).map f) := by
    refine ⟨⟨↾(id : ULift.{u} Bool → ULift.{u} Bool), ?_, ?_⟩⟩ <;> ext x <;> rfl
  have : IsIso f := isIso_of_reflects_iso f (forget TopCat.{u})
  obtain ⟨g, hfg, -⟩ := this.out
  have key : ∀ y, g y = y := fun y => congrArg (fun k => k y) hfg
  have hc : ∀ s : Set (ULift.{u} Bool), @IsOpen _ ⊥ s → @IsOpen _ ⊤ (g ⁻¹' s) :=
    fun s hs => (@continuous_def _ _ ⊤ ⊥ _).mp
      (@ContinuousMap.continuous_toFun _ _ ⊤ ⊥ g.hom') s hs
  have ho := hc {ULift.up true} trivial
  rw [TopologicalSpace.isOpen_top_iff] at ho
  rcases ho with ho | ho
  · have : ULift.up true ∈ g ⁻¹' {ULift.up true} := by
      change g _ = _; exact key _
    rw [ho] at this; exact this
  · have : ULift.up false ∈ g ⁻¹' {ULift.up true} := by rw [ho]; trivial
    change g _ = _ at this
    rw [key] at this
    exact Bool.false_ne_true (congrArg ULift.down this)

-- Parity of the letter Y, 1011001, cut as 10 | 11001: chunks give 1 and 1, then 0; the whole gives 0.
example :
    let par := fun l : List ℕ => l.sum % 2
    let L : List (List ℕ) := [[1, 0], [1, 1, 0, 0, 1]]
    L.map par = [1, 1] ∧ par (L.map par) = 0 ∧ par L.flatten = 0 := by decide

-- Majority vote breaks the flatten law: chunks 110, 110, 00000 vote 1, 1, 0, then 1; the whole 11 readings give 0.
example :
    let maj := fun l : List ℕ => if 2 * l.sum > l.length then 1 else 0
    let L : List (List ℕ) := [[1, 1, 0], [1, 1, 0], [0, 0, 0, 0, 0]]
    L.map maj = [1, 1, 0] ∧ maj (L.map maj) = 1 ∧ maj L.flatten = 0 := by decide

-- 15 bit lists of length 0 to 3, so 2^15 = 32,768 tables.
example : 1 + 2 + 4 + 8 = 15 ∧ 2 ^ 15 = 32768 := by decide

-- On {0, 1}: 16 binary operations, 8 associative, 4 monoids (operation with an identity).
example : Fintype.card (Bool → Bool → Bool) = 16 := by decide
example : (Finset.univ.filter (fun f : Bool → Bool → Bool =>
    ∀ x y z, f (f x y) z = f x (f y z))).card = 8 := by decide
example : (Finset.univ.filter (fun p : (Bool → Bool → Bool) × Bool =>
    (∀ x y z, p.1 (p.1 x y) z = p.1 x (p.1 y z)) ∧
      ∀ x, p.1 p.2 x = x ∧ p.1 x p.2 = x)).card = 4 := by decide

-- Maybe monad on bits: of the 8 maps from {0, 1, nothing} to {0, 1}, exactly 2 are algebras.
example : Fintype.card (Option Bool → Bool) = 8 := by decide
example : (Finset.univ.filter (fun a : Option Bool → Bool =>
    (∀ x, a (some x) = x) ∧
      ∀ m : Option (Option Bool), a (m.bind id) = a (m.map a))).card = 2 := by decide

-- Of the 27 maps from Maybe bits to itself, exactly 9 are free-algebra maps, as many as the
-- 3 × 3 Kleisli arrows from bits to Maybe bits.
example : Fintype.card (Option Bool → Option Bool) = 27 ∧
    Fintype.card (Bool → Option Bool) = 9 := by decide
example : (Finset.univ.filter (fun h : Option Bool → Option Bool =>
    ∀ m : Option (Option Bool), h (m.bind id) = (m.map h).bind id)).card = 9 := by decide

-- Topologies (families of subsets with the empty set and the whole set, closed under
-- union and intersection) on 2 points: 4; on 3 points: 29.
example : (Finset.univ.filter (fun F : Finset (Finset (Fin 2)) => ∅ ∈ F ∧ Finset.univ ∈ F ∧
    ∀ s ∈ F, ∀ t ∈ F, s ∪ t ∈ F ∧ s ∩ t ∈ F)).card = 4 := by decide
example : (Finset.univ.filter (fun F : Finset (Finset (Fin 3)) => ∅ ∈ F ∧ Finset.univ ∈ F ∧
    ∀ s ∈ F, ∀ t ∈ F, s ∪ t ∈ F ∧ s ∩ t ∈ F)).card = 29 := by decide

#print axioms list_monad_algebras_are_monoids
#print axioms groups_are_monadic
#print axioms spaces_are_not_monadic
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'list_algebra_laws_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'list_laws_iff_unique_monoid' depends on axioms: [propext, Quot.sound]
'grp_comparison_full' depends on axioms: [propext, Classical.choice, Quot.sound]
'grp_comparison_essSurj' depends on axioms: [propext, Classical.choice, Quot.sound]
'list_monad_algebras_are_monoids' depends on axioms: [propext, Classical.choice, Quot.sound]
'groups_are_monadic' depends on axioms: [propext, Classical.choice, Quot.sound]
'spaces_are_not_monadic' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> Guess first, then run it. The asserts are pinned to these counts, so expect one to stop the program.
> - **Drop the unit law.** In the `algebras` line, delete `unit_law(t) and`. Guess first: how many tables pass? 6, the 4 monoids and 2 constant tables, and an assert stops it.
> - **Majority over other chunks.** Set `chunks` to `[(1, 1, 1), (0, 0, 0)]`. Guess first: do the two roads disagree? No: the chunk votes 1, 0 give 0 and the whole six give 0, so the assert on the mistake stops it. One agreeing cut proves nothing.
> - **Cut the message elsewhere.** Set `cut` to 5. Guess first: the chunks 10110 and 01 give 1 and 1, and parity still gives 0. Every assert passes.
> - **Drop the Maybe unit law.** In the `maybe_alg` line, delete `a[0] == 0 and a[1] == 1 and`. Guess first: how many rules keep the flatten law alone? 4, with chosen points 0, 0, 1, 1, and the assert on the Maybe algebras stops it.

---

## The usual mistake

> [!warning]
> **Treating any collapse rule as an algebra.** A function from lists to a set is only an F-algebra for the list functor. An algebra for the list monad must also agree with flattening and leave a one-item list as it is, and those two laws together force a monoid. Majority vote collapses lists but gives 1 from the chunks 110, 110, 00000 and 0 from the whole.
>
> - **Forgetting the unit law.** The constant table "every list to 0" passes the flatten law but sends $`[1]`$ to 0: 6 tables pass instead of 4.
> - **Taking a left adjoint as proof of monadic.** Discrete spaces give a left adjoint, yet the monad is the identity, with 1 algebra on two points against 4 spaces.
> - **Counting structures up to relabelling.** There are 2 monoids on {0, 1} up to renaming the points, but 4 labelled ones, and the brute force counts labelled tables.
> - **Testing one cut only.** Majority vote agrees on the cut 111 | 000, both 0, yet the cut 110, 110, 00000 gives 1 against 0. The law must hold for every cut.

---

## Where you meet it in real life

- **Parallel reductions.** MapReduce-style systems split a list across machines and combine partial answers. They need the combining step to be a list-monad algebra, a monoid, or the answer depends on the split, as majority vote's does.
- **Error checks on serial lines.** A parity bit is the parity algebra; it can be computed in any chunks, byte by byte or all at once.
- **Default values in programs.** A function with a fallback, such as reading a missing setting as a stated default, is a Maybe algebra. It is safe because the chosen point is explicit.
- **Effect handlers.** In functional programming, an interpreter for a monad's effects, such as a handler that runs a stateful program, is an algebra for that monad.
- **Universal algebra.** Groups, rings and vector spaces are monadic over sets, so free objects, products and quotients behave alike for all of them. Spaces fail the test, which is why topology needs its own tools.

> **Say it back**
> An algebra for a monad is a rule that collapses one package to one member, sending a single item to itself and agreeing with flattening. For the list monad, such rules are exactly monoids: on bits, 4 of 32,768 rules, the 4 monoids. Free algebras are the flattening rules themselves, and the maps between them are the Kleisli arrows. A forgetful functor is monadic when its structures are just the algebras of its monad, and Beck's theorem tests that. Groups pass; spaces fail, because their monad is the identity and cannot tell 4 topologies apart.

---

## What this builds on

- [Monoids and monads](../07-Category%20Theory%20in%20Outline/07-monoids-and-monads-for-programmers.md): the monad's unit, flatten and laws, Kleisli "then", and the two-tills fact behind Step 2.
- [Adjunctions](../07-Category%20Theory%20in%20Outline/06-adjunctions.md): free against forget, the counit, and the fact that every adjunction makes a monad.
- [F-algebras](../07-Category%20Theory%20in%20Outline/08-f-algebras-and-folds.md): algebras for a functor, with no laws; this card adds the unit and flatten laws.
- [Equivalence of categories](../07-Category%20Theory%20in%20Outline/10-equivalence-of-categories.md): full, faithful and essentially surjective, the test the comparison functor must pass.
- [Universal properties](../07-Category%20Theory%20in%20Outline/04-universal-properties-limits-and-colimits.md): coequalisers, the gluing in Beck's condition 3.

## Where this goes next

- [Lawvere theories](04-lawvere-theories.md): the next card describes a monadic structure by its operations alone, starting from the 4 binary operations of F2 vector spaces.
- [Operads](07-operads.md): operations with many inputs and one output, plugged into each other; each operad gives a monad whose algebras are its models.
- Universal algebra (planned): the order, lattice and universal-algebra shelves of this wing study the monadic structures themselves.

Beck's theorem says when a structure is algebraic; how to read off its operations and equations directly from the monad is the question this card leaves open.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Eilenberg, Samuel, and John C. Moore. "Adjoint functors and triples." *Illinois Journal of Mathematics* 9(3), 1965. [doi:10.1215/ijm/1256068141](https://doi.org/10.1215/ijm/1256068141). Defines the algebras for a monad and the comparison with an adjunction.
- Kleisli, Heinrich. "Every standard construction is induced by a pair of adjoint functors." *Proceedings of the American Mathematical Society* 16, 1965. [doi:10.1090/S0002-9939-1965-0177024-4](https://doi.org/10.1090/S0002-9939-1965-0177024-4). The Kleisli category.
- Beck, Jonathan Mock. *Triples, Algebras and Cohomology*. Thesis, Columbia University, 1967; Reprints in Theory and Applications of Categories 2, 2003. [Reprint page](http://www.tac.mta.ca/tac/reprints/articles/2/tr2abs.html). The monadicity theorem.
- Mac Lane, Saunders. *Categories for the Working Mathematician*, 2nd ed. Springer, Graduate Texts in Mathematics 5, 1998. [doi:10.1007/978-1-4757-4721-8](https://doi.org/10.1007/978-1-4757-4721-8). Chapter VI: algebras, the Kleisli and comparison functors, and Beck's theorem.
- Riehl, Emily. *Category Theory in Context*. Dover, 2016. [Publisher page](https://store.doverpublications.com/products/9780486809038). Chapter 5: monadicity stated with reflected isomorphisms and split coequalisers, with groups and spaces as examples.

# Elementary toposes: universes of sets in which the law of excluded middle can fail

[Syllabus](../../../SYLLABUS.md) → [Computability and complexity](../README.md) → [Toposes and Higher Categories](../README.md#s09) → Elementary toposes

---

## General Overview

A courier's tracking system is read twice on a Monday: at 9:00 ("now") and at 18:00 ("later"). Parcels A, B and C are on the books at 9:00. Parcel D is booked during the day, so it exists only later. A was delivered before 9:00. B is delivered at 14:00. C is still on the van at 18:00.

At 9:00, ask: "is B delivered?" The system cannot say yes. Can it say "B will never be delivered"? Also no, because by 18:00 it is. So at 9:00 neither "B is delivered" nor "B is not delivered" can be asserted. The honest answer is a third truth value: **true only later**, written 1/2.

Sets that change in two stages form a **topos**: a category that behaves enough like sets to do mathematics inside it, but with richer truth values. At 9:00 a statement about a parcel has three: 0 (never true by 18:00), 1/2 (true only later) and 1 (true from now on).

Their logic is not the school logic of true and false. "Not 1/2" is 0, so "not not 1/2" is 1, not 1/2. And "B is delivered or not" has value 1/2 at 9:00, not 1: the law of excluded middle, "p or not p", fails.

**An elementary topos is a category with finite limits, function objects and an object of truth values; the parts of any object then form a Heyting algebra, the logic of what can be established, and in sets observed in two stages "not not p" differs from p and "p or not p" fails.**

**What kind of fact this is:** "elementary topos" and "Heyting algebra" are definitions. That the parts of an object form a Heyting algebra is a theorem, proved here for presheaf toposes and stated with key steps for all toposes (Mac Lane and Moerdijk, Chapter IV). That two-stage sets form a topos is a theorem (Mac Lane and Moerdijk, Chapter I), checked by brute force on the card's objects. The slice theorem and Kripke's completeness theorem are stated with their sources.

### The picture: the truth values now and later

```mermaid
flowchart LR
    N1["1: true from now on"] -->|"still true"| L1["1: true"]
    Nh["1/2: true only later"] -->|"has become true"| L1
    N0["0: never true"] -->|"still not true"| L0["0: not true"]
```

Schematic. Left, the three truth values at 9:00; right, the two at 18:00. Each arrow says what a value has become by 18:00.

---

## The formula

Notation from earlier cards, in one line each. A category has objects and arrows $`f : A \to B`$; $`\mathrm{Hom}(X, Y)`$ is the set of arrows from X to Y ([Categories and functors](../07-Category%20Theory%20in%20Outline/01-categories-and-functors.md)). A **terminal object** 1 has exactly one arrow into it from every object. A **pullback** is the object of matching pairs over a shared object ([Pullbacks and pushouts](../07-Category%20Theory%20in%20Outline/05-pullbacks-pushouts-and-gluing.md)). The **exponential** $`Y^X`$ is an object of arrows from X to Y, defined by currying ([Cartesian closed categories](../07-Category%20Theory%20in%20Outline/11-cartesian-closed-categories-and-curry-howard.md)). Clash, said once: 1 is the terminal object and also the truth value "true"; the context tells them apart.

A **subobject** of X is a part of X: an arrow $`U \hookrightarrow X`$ that is one-to-one, counted up to relabelling. $`\mathrm{Sub}(X)`$ is the set of them. In two-stage sets, a subobject is a set of things now and a set of things later, such that whatever is in it now is still in it later.

An **elementary topos** is a category with three things:

1. **finite limits**: a terminal object, products and pullbacks;
2. **exponentials**: an object $`Y^X`$ for any X and Y, so the category is cartesian closed;
3. a **subobject classifier**: an object $`\Omega`$ of truth values with an arrow $`\mathrm{true} : 1 \to \Omega`$, such that each subobject is the pullback of true along exactly one arrow into $`\Omega`$.

```math
\mathrm{Sub}(X) \;\cong\; \mathrm{Hom}(X, \Omega), \qquad U \;\mapsto\; \chi_U
```

**Read it aloud:** the parts of X match one for one with the arrows from X to the truth values; a part U goes to its **characteristic map** $`\chi_U`$, which tells each thing in X how true "it is in U" is.

The parts of X carry "and" (the meet $`\wedge`$, the common part), "or" (the join $`\vee`$, everything in either), a bottom 0 (the empty part) and a top (X itself). A **Heyting algebra** adds an implication $`\Rightarrow`$, defined by one rule:

```math
W \wedge U \;\le\; V \quad\Longleftrightarrow\quad W \;\le\; (U \Rightarrow V), \qquad \neg U = (U \Rightarrow 0)
```

**Read it aloud:** W together with U lies inside V exactly when W lies inside "if U then V"; and "not U" is "if U then nothing", the largest part that shares nothing with U.

On the three truth values now, $`0 < \tfrac12 < 1`$, the rule gives this table:

```math
a \Rightarrow b = \begin{cases} 1 & \text{if } a \le b \\ b & \text{otherwise} \end{cases} \qquad \neg 0 = 1, \quad \neg \tfrac12 = 0, \quad \neg 1 = 0, \quad \neg\neg\tfrac12 = 1 \ne \tfrac12
```

**Read it aloud:** "if a then b" is fully true when b is at least as true as a, and otherwise is only as true as b; "not 1/2" is 0, because "true only later" will not stay false.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`\mathcal{E}`$; $`1`$ | a topos: a category that behaves like sets; its terminal object, one thing at each stage | sets in two stages, now and later | — |
| $`X`$, $`Y`$, $`Z`$; $`f`$ | objects: things now, things later, and f saying what each thing now has become later | X: A, B, C now; A, B, C, D later; f keeps each parcel. Z: one thing now, two later | each parcel now triples the subobjects; each new parcel later doubles them |
| $`U`$, $`V`$, $`W`$; $`\mathrm{Sub}(X)`$ | subobjects (parts) of X; the set of all of them | S = delivered: A now, A and B later; 54 parts | — |
| $`\Omega`$, $`\mathrm{true}`$; $`a`$, $`b`$, $`p`$, $`q`$ | the object of truth values; the arrow picking "true"; single truth values | 0, 1/2, 1 now; 0, 1 later | more stages, more values |
| $`\chi_U`$ | characteristic map: each thing's truth value for "in U" | $`\chi_S`$: A 1, B 1/2, C 0 | — |
| $`\le`$; $`\wedge`$, $`\vee`$, $`\bigvee`$, $`0`$ | "is inside" for parts, "is at most as true" for values; meet (and), join (or), join of a whole family, the empty part (false) | S ∨ ¬S = A, C now | — |
| $`\Rightarrow`$, $`\neg`$ | implication (if … then); negation, $`\neg U = U \Rightarrow 0`$ | ¬S = C now; C, D later | — |
| $`Y^X`$, $`PX`$ | exponential; power object $`PX = \Omega^X`$, the object of parts | PX: 54 elements now, 16 later | — |
| $`\mathrm{Hom}(X, Y)`$, $`\cong`$, $`\hookrightarrow`$, $`\mapsto`$; $`\forall`$, $`\exists`$, $`\forall_m`$ | the arrows from X to Y; matches one for one; a one-to-one arrow; "goes to"; for all, there is; "for all" along the inclusion m of a part | $`\mathrm{Hom}(Z \times X, \Omega)`$: 864 | — |
| $`j`$ | a Lawvere–Tierney topology: a rule for "true enough" on $`\Omega`$ | 4 of them here | — |
| $`\mathcal{E}/X`$ | the slice: objects of $`\mathcal{E}`$ with an arrow to X | things labelled by a parcel | — |

### When it holds

- **The truth values must be the topos's own $`\Omega`$.** With only the two values true and false at each stage, 16 maps classify 54 parts: 38 parts, such as "delivered", have no characteristic map.
- **"Not" is not the complement stage by stage.** The stagewise complement of S is B, C now and C, D later. That is not a part, because B is in it now but not later. Only 16 of the 54 parts have a stagewise complement that is a part.
- **Excluded middle needs a Boolean topos.** In the topos of sets every part is complemented. So is every part of an object with nothing now and 4 things later: all 16. For the parcels, only 16 of 54 are.
- **Knowledge only grows along the arrow.** A part must keep everything it holds now at the later stage. A record that could be "undelivered" at 18:00 is not a part, and the three-value logic does not apply to it.
- **"Elementary" means first-order axioms only.** An elementary topos need not have infinite joins. Presheaf toposes do, so their parts form complete lattices; the [Grothendieck toposes](05-grothendieck-toposes-and-geometric-morphisms.md) card takes that up.

---

## Why it works

### Step 0: a truth value says from when on a statement holds

In sets that change, a part may gain members as time passes, but never lose them. So the right question is not "is x in U?" but "from when on is x in U?" At 9:00 there are three answers: from now on, only from 18:00, or not by 18:00. At 18:00 there are two. The object $`\Omega`$ collects exactly these answers.

### Step 1: two-stage sets have finite limits and exponentials

An object is a set $`X_{\mathrm{now}}`$, a set $`X_{\mathrm{later}}`$ and a function $`f : X_{\mathrm{now}} \to X_{\mathrm{later}}`$. An arrow $`X \to Y`$ is a pair of functions, one per stage, that agree with f. These are the presheaves of the [Presheaf categories](01-presheaf-toposes-and-the-subobject-classifier.md) card on the index category with two stages and one arrow. That card's presheaves run against the arrow; turned round, the arrow is still an arrow, so they are also sets with a map forward in time.

Limits are computed stage by stage: the product has pairs now and pairs later. The exponential is subtler. An element of $`Y^X`$ now must say what it does now **and** what it does later, consistently:

```math
(Y^X)_{\mathrm{now}} = \mathrm{Hom}(X, Y), \qquad (Y^X)_{\mathrm{later}} = \text{all functions } X_{\mathrm{later}} \to Y_{\mathrm{later}}
```

**Read it aloud:** a function object now is a whole arrow from X to Y; later, only the later stage is left, so any function will do.

The code builds $`Y^X`$ this way and checks currying map by map. Take Z to be one thing now that gains a companion later. Each of the 864 arrows $`Z \times X \to \Omega`$ is turned into its arrow $`Z \to \Omega^X`$, and these are exactly the 864 arrows there, each met once. With Y = Z the same holds for 32. A count alone would not test the map from now to later: an arrow out of this Z is one choice now and one free choice later, whatever that map is.

### Step 2: Ω has three values now, and it classifies every part

A part U of X gives each thing x now a value: 1 if x is in U now, 1/2 if x is not in U now but f(x) is in U later, 0 otherwise. Later, the values are 1 and 0. The arrow $`\Omega_{\mathrm{now}} \to \Omega_{\mathrm{later}}`$ sends 1 and 1/2 to 1, and 0 to 0, as in the picture.

Conversely, an arrow $`a : X \to \Omega`$ gives back a part: the things whose value is 1. That is the pullback of true along a.

The code lists the 54 parts of the parcels directly and the 54 arrows $`X \to \Omega`$ directly. Going round each way gives back what it started from, 54 of 54 times. A product formula agrees: each parcel now has 3 choices, and D, which exists only later, has 2. So $`3 \cdot 3 \cdot 3 \cdot 2 = 54`$.

### Step 3: the parts of any object form a Heyting algebra

The meet and join of two parts are computed stage by stage: if both keep their members later, so do their common part and their union. The same holds for any family of parts. So $`\mathrm{Sub}(X)`$ is a complete lattice, as on the [Knaster-Tarski](../../01-Foundations/08-Relations%20and%20Functions/09-complete-lattices-and-knaster-tarski.md) card. Its meet spreads over joins, because sets' intersection spreads over union at each stage.

That is enough. Define $`U \Rightarrow V`$ as the join of every W with $`W \wedge U \le V`$. Because the meet spreads over that join, $`(U \Rightarrow V) \wedge U \le V`$ too, so it is the largest such W. That is the defining rule of a Heyting algebra.

For two-stage sets, the largest W has a direct formula. Later, it is "not in U, or in V". Now, a thing qualifies if it is "not in U, or in V" now **and** still qualifies later. The code reaches $`U \Rightarrow V`$ three ways: by this formula, by a brute-force search for the largest W, and by applying the table for $`a \Rightarrow b`$ to the characteristic maps. All three agree on all 2,916 pairs. The defining rule holds on all 157,464 triples (W, U, V).

<details>
<summary>Detailed proof: a complete lattice whose meet spreads over joins is a Heyting algebra, and the general topos case</summary>

Let $`I = \bigvee \{ W : W \wedge U \le V \}`$. Because the meet spreads over any join:

$`\displaystyle I \wedge U = \bigvee \{ W \wedge U : W \wedge U \le V \} \le V .`$

So I is itself one of the W, and it lies above all of them. Hence $`W \wedge U \le V`$ implies $`W \le I`$. Conversely, if $`W \le I`$ then $`W \wedge U \le I \wedge U \le V`$. That is the rule, with $`U \Rightarrow V = I`$.

In a presheaf topos the meet spreads over joins because at each stage it is intersection over union of sets. In a general elementary topos, $`\mathrm{Sub}(X)`$ need not have infinite joins, so the argument changes. Meets are pullbacks. Joins are the image of the sum of two parts. Implication comes from the slice theorem of Step 5. Write $`m : U \hookrightarrow X`$ for the inclusion. Pulling parts of X back to parts of U has a right adjoint $`\forall_m`$, and $`U \Rightarrow V = \forall_m (U \wedge V)`$, with $`U \wedge V`$ read as a part of U. Mac Lane and Moerdijk, Chapter IV, give the full proof and show that $`\Omega`$ itself carries the same operations as arrows.

</details>

### Step 4: the logic is intuitionistic, and excluded middle fails

Take S = "delivered": A now; A and B later. Its characteristic map gives A the value 1, B 1/2 and C 0.

- **¬S, "never delivered by 18:00".** Later, it is everything outside S: C and D. Now, it holds the parcels still outside S later: only C. B is not in ¬S now, because B will be delivered.
- **¬¬S.** Later, everything outside ¬S: A and B. Now, the parcels still outside ¬S later: A and B. So ¬¬S holds 2 parcels now, while S holds 1. Double negation is not the identity.
- **S ∨ ¬S.** Now, A and C: 2 of the 3 parcels. B, the parcel delivered later today, is in neither. Excluded middle fails at B.

The same story on $`\Omega`$ now, one value at a time:

| p | ¬p | ¬¬p | p ∨ ¬p | ¬¬p ⇒ p |
| --- | --- | --- | --- | --- |
| 0 | 1 | 0 | 1 | 1 |
| 1/2 | 0 | 1 | 1/2 | 1/2 |
| 1 | 0 | 1 | 1 | 1 |

Some classical laws survive: $`p \Rightarrow \neg\neg p`$ and $`\neg\neg\neg p = \neg p`$ each hold for all 3 values.

This $`\Omega`$ is the two-stage Kripke model of the [Cartesian closed categories](../07-Category%20Theory%20in%20Outline/11-cartesian-closed-categories-and-curry-howard.md) card, with that card's values 0, 1, 2 read as 0, 1/2, 1. The code recomputes that card's count. Its table has 27 rows, one per choice of values for three letters p, q, r, where r plays no part. Peirce's law $`((p \Rightarrow q) \Rightarrow p) \Rightarrow p`$ is true in 24 of them: it fails only when p is 1/2 and q is 0. Kripke's theorem (1965) says a formula holds in every Kripke model, with any pattern of growing stages, exactly when it has a constructive proof. Toposes contain all these models, so the laws true in every topos are those of **intuitionistic logic**: logic without excluded middle. This one topos satisfies a few extra laws, such as $`(p \Rightarrow q) \vee (q \Rightarrow p)`$, because its two stages form a line.

Which parts behave classically? Those with $`U \vee \neg U = X`$, the **complemented** parts. Here a parcel's value must be 0 or 1 now, never 1/2. That leaves $`2 \cdot 2 \cdot 2 \cdot 2 = 16`$ of 54, and the same 16 satisfy $`\neg\neg U = U`$. An object with nothing now and 4 things later has 16 parts, all complemented: with no "now", nothing is pending. A topos where every part is complemented is **Boolean**; the [Boolean algebra](../../03-Algebra/10-For%20the%20Curious/05-boolean-algebra-and-lattices.md) card is its logic.

### Step 5: power objects and slices

The **power object** $`PX = \Omega^X`$ is the object of parts of X. For the parcels it has 54 elements now, one per part, and $`2^4 = 16`$ later, one per subset of the 4 later parcels. Its **global elements**, the arrows $`1 \to PX`$, are the parts of X: 54 again. So "the set of all subsets" exists as an object, and a topos can do set theory.

The **slice** $`\mathcal{E}/X`$ has as objects the arrows $`A \to X`$: things labelled by a parcel. The fundamental theorem of topos theory says every slice of a topos is a topos (Mac Lane and Moerdijk, Chapter IV, stated here without proof). For a presheaf topos, the slice over X is presheaves on X's **category of elements**: one object per thing at each stage, here 7 (3 now, 4 later), and one arrow per thing now, here 3, besides identities.

So every slice is cartesian closed: a topos is **locally cartesian closed**. Then pulling back along any arrow $`X \to Y`$ has a left adjoint $`\exists`$ and a right adjoint $`\forall`$. These are "there is" and "for all", and in type theory they are dependent sums and products, types such as "lists of length n". That partly answers the open question of the Cartesian closed categories card.

### Step 6: Lawvere–Tierney topologies, in one paragraph

A **Lawvere–Tierney topology** is an arrow $`j : \Omega \to \Omega`$, read "true enough", that keeps true as true, applied twice equals applied once, and respects "and". The code tests all 108 candidate pairs of maps and finds 4: the identity; double negation ¬¬; "everything counts at 18:00", sending everything to at least 1/2 now and to 1 later; and "everything counts". Each topology has its **sheaves**, the objects that agree with it. For ¬¬ they are the objects whose map from now to later is one-to-one and onto, the same as plain sets: there the logic is Boolean again (Mac Lane and Moerdijk, Chapters V and VI). The [Sites](03-sites-and-grothendieck-topologies.md) and [Sheaves on a site](04-sheaves-on-a-site-and-sheafification.md) cards build such topologies from coverings.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| parts of the parcels | 3 choices each for A, B, C now; 2 for D | 3 · 3 · 3 · 2 = 54 |
| arrows X → Ω | one truth value per parcel, same choices | 54 |
| $`\chi_S`$ at B now | not delivered now, delivered later | 1/2 |
| ¬S | later: outside {A, B}; now: parcels still outside later | C; and C, D later |
| ¬¬S | later: outside {C, D}; now: still outside later | A, B: 2 parcels, not 1 |
| ¬(1/2), ¬¬(1/2) | 1/2 ⇒ 0 = 0, since 1/2 > 0; then 0 ⇒ 0 = 1 | 0, then 1 |
| B delivered or not, at 9:00 | 1/2 ∨ 0, the larger value | **1/2** |
| complemented parts | values 0 or 1 only: 2 · 2 · 2 · 2 | 16 of 54 |
| power object PX | 54 parts now; $`2^4`$ subsets later | 54 and 16 |

At 9:00 the system can neither confirm B's delivery nor rule it out, and its logic records exactly that: "B is delivered or not" has value 1/2, not 1.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| two truth values at each stage | 16 maps for 54 parts; 38 left out | "true only later" has nowhere to go |
| ¬S as the stagewise complement | B, C now; C, D later: not a part | B is in it now but not later |
| ¬¬S taken to be S | 2 parcels now against 1 | ¬¬ means "will not stay false", not "true now" |
| S ∨ ¬S taken to be all of X | 2 of 3 parcels now | B is pending, in neither |
| Peirce's law taken as valid | true in 24 of 27 rows | it is classical, not intuitionistic |

The code prints all five.

---

## Code, from first principles, and it actually runs

The code stores an object as two counts, the things now and the things later, and a list f, and an arrow as a pair of functions checked against f. It takes three roads. First, it lists the parts of the parcels directly and, separately, every arrow into $`\Omega`$, and shows they match through the pullback of true; a product formula gives the same count. Second, it computes implication three ways, by the stage formula, by a brute-force search for the largest W, and by the truth-value table, and checks the Heyting rule on every triple. Third, it builds exponentials and matches the two sides of currying arrow by arrow, then lists the Lawvere–Tierney topologies by testing every candidate.

### Python

```python
# Elementary toposes -- the check behind the card.  Nothing is imported.
# Sets in two stages: an object is (n0, n1, f), n0 things now, n1 later, f[x] = what thing x is later.
# Truth values Omega: 3 now (0 never, 1/2 only later, 1 from now on), 2 later; later(v) sends 1/2 to 1.
# Roads: subobjects listed directly against maps into Omega; implication by formula, by brute-force
# largest-W search and by Omega's table; exponentials built, then both sides of currying counted.
def functions(n, m):                      # every list of n outputs, each below m
    out = [()]
    for _ in range(n):
        out = [g + (v,) for g in out for v in range(m)]
    return out
def nat(X, Y):                            # all maps X -> Y: a now part and a later part that commute
    return [(a0, a1) for a0 in functions(X[0], Y[0]) for a1 in functions(X[1], Y[1])
            if all(a1[X[2][x]] == Y[2][a0[x]] for x in range(X[0]))]
def times(X, Y):                          # product, computed stage by stage
    return (X[0] * Y[0], X[1] * Y[1], tuple(X[2][i // Y[0]] * Y[1] + Y[2][i % Y[0]] for i in range(X[0] * Y[0])))
def expo(X, Y):                           # Y^X: now, all maps X -> Y; later, all functions on the later sets
    N, L = nat(X, Y), functions(X[1], Y[1])
    return (len(N), len(L), tuple(L.index(a1) for _, a1 in N))
OM = (3, 2, (0, 1, 1))
VN, VL = ["0", "1/2", "1"], ["0", "1"]
X = (3, 4, (0, 1, 2))                     # parcels A, B, C now; A, B, C, D later
NAMES = "ABCD"
FULL = (7, 15)
def subs(X):                              # a subobject: a set now and a set later, closed under f
    return [(u0, u1) for u0 in range(1 << X[0]) for u1 in range(1 << X[1])
            if all(u1 >> X[2][x] & 1 for x in range(X[0]) if u0 >> x & 1)]
def chi(U):                               # the characteristic map: each thing's truth value
    return (tuple(2 if U[0] >> x & 1 else (1 if U[1] >> X[2][x] & 1 else 0) for x in range(X[0])),
            tuple(U[1] >> y & 1 for y in range(X[1])))
def pull(a):                              # pull "true" back along a: the things whose value is 1
    return (sum(1 << x for x in range(X[0]) if a[0][x] == 2), sum(1 << y for y in range(X[1]) if a[1][y] == 1))
def meet(U, V): return (U[0] & V[0], U[1] & V[1])
def join(U, V): return (U[0] | V[0], U[1] | V[1])
def leq(U, V): return meet(U, V) == U
def imp(U, V):                            # road 1: later, not-U or V; now, the same and still so later
    i1 = (~U[1] | V[1]) & FULL[1]
    return (sum(1 << x for x in range(X[0]) if (not U[0] >> x & 1 or V[0] >> x & 1) and i1 >> X[2][x] & 1), i1)
def neg(U): return imp(U, (0, 0))
def hi(a, b, top): return top if a <= b else b       # implication on a chain of truth values
def show(U):
    return "now {" + ", ".join(NAMES[x] for x in range(X[0]) if U[0] >> x & 1) + "}, later {" + \
        ", ".join(NAMES[y] for y in range(X[1]) if U[1] >> y & 1) + "}"
SB = subs(X)
MAPS = nat(X, OM)
hits = [sum(X[2][x] == y for x in range(X[0])) for y in range(X[1])]
formula = 1
for k in hits:
    formula *= 1 + 2 ** k
print("== the topos of sets in two stages: parcels A, B, C now; A, B, C, D later ==")
print(f"Omega: {OM[0]} values now ({', '.join(VN)}), {OM[1]} later; later value of each: "
      + ", ".join(f"{VN[v]} -> {VL[OM[2][v]]}" for v in range(3)))
print(f"subobjects of X listed: {len(SB)}; maps X -> Omega listed: {len(MAPS)}; product formula: {formula}")
cl_ok = sum(pull(chi(U)) == U for U in SB) + sum(chi(pull(a)) == a for a in MAPS)
print(f"pullback of true along chi(U) gives back U: {sum(pull(chi(U)) == U for U in SB)} of {len(SB)}; "
      f"chi(pullback of a) gives back a: {sum(chi(pull(a)) == a for a in MAPS)} of {len(MAPS)}")
S = (0b001, 0b011)                        # delivered: A now; A and B later
print("S = delivered:", show(S))
print("chi(S) now:", ", ".join(f"{NAMES[x]} {VN[chi(S)[0][x]]}" for x in range(3)),
      "| later:", ", ".join(f"{NAMES[y]} {VL[chi(S)[1][y]]}" for y in range(4)))
nS, nnS, em = neg(S), neg(neg(S)), join(S, neg(S))
print("not S (never delivered):", show(nS))
print("not not S:", show(nnS))
print("S or not S:", show(em))
print("== the Heyting algebra of subobjects ==")
brute = {(U, V): max((W for W in SB if leq(meet(W, U), V)), key=lambda W: bin(W[0]).count("1") + bin(W[1]).count("1"))
         for U in SB for V in SB}
by_table = {(U, V): pull((tuple(hi(a, b, 2) for a, b in zip(chi(U)[0], chi(V)[0])),
                          tuple(hi(a, b, 1) for a, b in zip(chi(U)[1], chi(V)[1])))) for U in SB for V in SB}
agree = sum(imp(U, V) == brute[(U, V)] == by_table[(U, V)] for U in SB for V in SB)
largest = sum(all(leq(W, brute[(U, V)]) for W in SB if leq(meet(W, U), V)) for U in SB for V in SB)
print(f"U => V by formula, by largest-W search and by Omega's table agree: {agree} of {len(SB) ** 2} pairs; "
      f"search result above every W: {largest}")
adj = dist = 0
for W in SB:
    for U in SB:
        for V in SB:
            adj += leq(meet(W, U), V) == leq(W, imp(U, V))
            dist += meet(U, join(V, W)) == join(meet(U, V), meet(U, W))
print(f"W and U <= V exactly when W <= (U => V): {adj} of {len(SB) ** 3} triples; meet spreads over join: {dist}")
comp = sum(join(U, neg(U)) == FULL for U in SB)
stable = sum(neg(neg(U)) == U for U in SB)
print(f"subobjects with U or not U = X: {comp} of {len(SB)}; with not not U = U: {stable}")
LATER_ONLY = (0, 4, ())
cl = len(subs(LATER_ONLY))                # complemented: some V meets U in nothing and joins it to the whole
cl_comp = sum(any(meet(U, V) == (0, 0) and join(U, V) == (0, 15) for V in subs(LATER_ONLY)) for U in subs(LATER_ONLY))
print(f"an object with 4 things later and none now: {cl} subobjects, every one complemented")
print("== logic on Omega now ==")
print("p | not p | not not p | p or not p | (not not p) => p")
for p in range(3):
    n = hi(p, 0, 2)
    print(f"{VN[p]} | {VN[n]} | {VN[hi(n, 0, 2)]} | {VN[max(p, n)]} | {VN[hi(hi(n, 0, 2), p, 2)]}")
peirce = sum(hi(hi(hi(p, q, 2), p, 2), p, 2) == 2 for p in range(3) for q in range(3) for r in range(3))
dn_intro = sum(hi(p, hi(hi(p, 0, 2), 0, 2), 2) == 2 for p in range(3))
tri = sum(hi(hi(hi(p, 0, 2), 0, 2), 0, 2) == hi(p, 0, 2) for p in range(3))
print(f"Peirce's law true in {peirce} of 27 rows; p => not not p in {dn_intro} of 3; not not not p = not p in {tri} of 3")
print("== exponentials and power objects ==")
P = expo(X, OM)
print(f"power object P(X) = Omega^X: {P[0]} elements now, {P[1]} later; global elements: {P[0]}")
Z = (1, 2, (0,))                          # one thing now, which is p later; q appears later
def curry(g, Y):                          # the map Z -> Y^X that names g: Z x X -> Y, thing by thing
    N, L, w = nat(X, Y), functions(X[1], Y[1]), lambda h, z, n: h[z * n:(z + 1) * n]
    return (tuple(N.index((w(g[0], z, X[0]), w(g[1], Z[2][z], X[1]))) for z in range(Z[0])),
            tuple(L.index(w(g[1], z, X[1])) for z in range(Z[1])))
cur = []
for name, Y in [("Omega", OM), ("Z", Z)]:
    lhs, rhs = nat(times(Z, X), Y), nat(Z, expo(X, Y))
    cur.append((len(lhs), len(rhs), sorted(curry(g, Y) for g in lhs) == sorted(rhs)))
    print(f"Y = {name}: Hom(Z x X, Y) = {len(lhs)}, Hom(Z, Y^X) = {len(rhs)}")
TOP = [(j0, j1) for j0 in functions(3, 3) for j1 in functions(2, 2)
       if all(OM[2][j0[v]] == j1[OM[2][v]] for v in range(3)) and j0[2] == 2 and j1[1] == 1
       and all(j0[j0[v]] == j0[v] for v in range(3)) and all(j1[j1[v]] == j1[v] for v in range(2))
       and all(j0[min(a, b)] == min(j0[a], j0[b]) for a in range(3) for b in range(3))
       and all(j1[min(a, b)] == min(j1[a], j1[b]) for a in range(2) for b in range(2))]
print(f"Lawvere-Tierney topologies j: Omega -> Omega: {len(TOP)} of {3 ** 3 * 2 ** 2} candidates")
for j0, j1 in TOP:
    print("  now", " ".join(f"{VN[v]}->{VN[j0[v]]}" for v in range(3)), "| later",
          " ".join(f"{VL[v]}->{VL[j1[v]]}" for v in range(2)))
print(f"category of elements of X (the slice over X): {X[0] + X[1]} objects, {X[0]} arrows besides identities")
print("== what breaks ==")
two = len(nat(X, (2, 2, (0, 1))))
print(f"two truth values only: {two} maps classify {len(SB)} subobjects, {len(SB) - two} left out")
stage = (FULL[0] & ~S[0], FULL[1] & ~S[1])
print(f"complement stage by stage: {show(stage)}; a subobject: {'yes' if stage in SB else 'no'}; "
      f"subobjects whose stagewise complement is one: {sum((FULL[0] & ~U[0], FULL[1] & ~U[1]) in SB for U in SB)}")
print(f"parcels delivered now: S {bin(S[0]).count('1')}, not not S {bin(nnS[0]).count('1')}; "
      f"covered now by S or not S: {bin(em[0]).count('1')} of 3")
assert len(SB) == len(MAPS) == formula == 54 and cl_ok == 108          # two listings and a product formula
assert nS == (0b100, 0b1100) and nnS == (0b011, 0b011) and em == (0b101, 15)   # by hand: C; A, B; A, C
assert agree == largest == 54 ** 2 and adj == dist == 54 ** 3          # three roads; Heyting adjunction
assert comp == stable == two == 16
assert cl == cl_comp == 16                # every part of the later-only object is complemented
assert peirce == 24 and dn_intro == tri == 3 and P[:2] == (54, 16)
assert [(hi(p, 0, 2), max(p, hi(p, 0, 2)), hi(hi(hi(p, 0, 2), 0, 2), p, 2)) for p in range(3)] == [(2, 2, 2), (0, 1, 1), (0, 2, 2)]
assert cur == [(864, 864, True), (32, 32, True)]                       # currying, map by map
assert len(TOP) == 4 and ((0, 2, 2), (0, 1)) in TOP                    # identity, not not, closed, true
assert stage not in SB
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
== the topos of sets in two stages: parcels A, B, C now; A, B, C, D later ==
Omega: 3 values now (0, 1/2, 1), 2 later; later value of each: 0 -> 0, 1/2 -> 1, 1 -> 1
subobjects of X listed: 54; maps X -> Omega listed: 54; product formula: 54
pullback of true along chi(U) gives back U: 54 of 54; chi(pullback of a) gives back a: 54 of 54
S = delivered: now {A}, later {A, B}
chi(S) now: A 1, B 1/2, C 0 | later: A 1, B 1, C 0, D 0
not S (never delivered): now {C}, later {C, D}
not not S: now {A, B}, later {A, B}
S or not S: now {A, C}, later {A, B, C, D}
== the Heyting algebra of subobjects ==
U => V by formula, by largest-W search and by Omega's table agree: 2916 of 2916 pairs; search result above every W: 2916
W and U <= V exactly when W <= (U => V): 157464 of 157464 triples; meet spreads over join: 157464
subobjects with U or not U = X: 16 of 54; with not not U = U: 16
an object with 4 things later and none now: 16 subobjects, every one complemented
== logic on Omega now ==
p | not p | not not p | p or not p | (not not p) => p
0 | 1 | 0 | 1 | 1
1/2 | 0 | 1 | 1/2 | 1/2
1 | 0 | 1 | 1 | 1
Peirce's law true in 24 of 27 rows; p => not not p in 3 of 3; not not not p = not p in 3 of 3
== exponentials and power objects ==
power object P(X) = Omega^X: 54 elements now, 16 later; global elements: 54
Y = Omega: Hom(Z x X, Y) = 864, Hom(Z, Y^X) = 864
Y = Z: Hom(Z x X, Y) = 32, Hom(Z, Y^X) = 32
Lawvere-Tierney topologies j: Omega -> Omega: 4 of 108 candidates
  now 0->0 1/2->1/2 1->1 | later 0->0 1->1
  now 0->0 1/2->1 1->1 | later 0->0 1->1
  now 0->1/2 1/2->1/2 1->1 | later 0->1 1->1
  now 0->1 1/2->1 1->1 | later 0->1 1->1
category of elements of X (the slice over X): 7 objects, 3 arrows besides identities
== what breaks ==
two truth values only: 16 maps classify 54 subobjects, 38 left out
complement stage by stage: now {B, C}, later {C, D}; a subobject: no; subobjects whose stagewise complement is one: 16
parcels delivered now: S 1, not not S 2; covered now by S or not S: 2 of 3
ALL CHECKS PASS
```

### Rust

```rust
// Elementary toposes -- the check behind the card.  Standard library only.
// Sets in two stages: an object is (n0, n1, f), n0 things now, n1 later, f[x] = what thing x is later.
// Truth values Omega: 3 now (0 never, 1/2 only later, 1 from now on), 2 later; later(v) sends 1/2 to 1.
// Roads: subobjects listed directly against maps into Omega; implication by formula, by brute-force
// largest-W search and by Omega's table; exponentials built, then both sides of currying counted.
type Obj = (usize, usize, Vec<usize>);
type Map = (Vec<usize>, Vec<usize>); type Sub = (u32, u32);
const VN: [&str; 3] = ["0", "1/2", "1"]; const VL: [&str; 2] = ["0", "1"];
const NAMES: [&str; 4] = ["A", "B", "C", "D"];
const FULL: Sub = (7, 15); const XF: [usize; 3] = [0, 1, 2];
fn functions(n: usize, m: usize) -> Vec<Vec<usize>> {
    let mut out: Vec<Vec<usize>> = vec![vec![]];
    for _ in 0..n { out = out.iter().flat_map(|g| (0..m).map(move |v| { let mut h = g.clone(); h.push(v); h })).collect(); }
    out
}
fn nat(x: &Obj, y: &Obj) -> Vec<Map> {
    let mut r = vec![];
    for a0 in functions(x.0, y.0) { for a1 in functions(x.1, y.1) { if (0..x.0).all(|i| a1[x.2[i]] == y.2[a0[i]]) { r.push((a0.clone(), a1)); } } }
    r
}
fn times(x: &Obj, y: &Obj) -> Obj {
    (x.0 * y.0, x.1 * y.1, (0..x.0 * y.0).map(|i| x.2[i / y.0] * y.1 + y.2[i % y.0]).collect())
}
fn expo(x: &Obj, y: &Obj) -> Obj {
    let (n, l) = (nat(x, y), functions(x.1, y.1));
    (n.len(), l.len(), n.iter().map(|(_, a1)| l.iter().position(|v| v == a1).unwrap()).collect())
}
fn subs(x: &Obj) -> Vec<Sub> {
    let mut r = vec![];
    for u0 in 0..(1u32 << x.0) {
        for u1 in 0..(1u32 << x.1) {
            if (0..x.0).all(|i| u0 >> i & 1 == 0 || u1 >> x.2[i] & 1 == 1) { r.push((u0, u1)); }
        }
    }
    r
}
fn chi(u: Sub) -> Map {
    ((0..3).map(|x| if u.0 >> x & 1 == 1 { 2 } else if u.1 >> XF[x] & 1 == 1 { 1 } else { 0 }).collect(),
     (0..4).map(|y| (u.1 >> y & 1) as usize).collect())
}
fn pull(a: &Map) -> Sub {
    ((0..3).filter(|&x| a.0[x] == 2).map(|x| 1u32 << x).sum(), (0..4).filter(|&y| a.1[y] == 1).map(|y| 1u32 << y).sum())
}
fn meet(u: Sub, v: Sub) -> Sub { (u.0 & v.0, u.1 & v.1) }
fn join(u: Sub, v: Sub) -> Sub { (u.0 | v.0, u.1 | v.1) }
fn leq(u: Sub, v: Sub) -> bool { meet(u, v) == u }
fn imp(u: Sub, v: Sub) -> Sub {
    let i1 = (!u.1 | v.1) & FULL.1;
    ((0..3).filter(|&x| (u.0 >> x & 1 == 0 || v.0 >> x & 1 == 1) && i1 >> XF[x] & 1 == 1).map(|x| 1u32 << x).sum(), i1)
}
fn neg(u: Sub) -> Sub { imp(u, (0, 0)) }
fn hi(a: usize, b: usize, top: usize) -> usize { if a <= b { top } else { b } }
fn names(m: u32, n: usize) -> String { (0..n).filter(|&i| m >> i & 1 == 1).map(|i| NAMES[i]).collect::<Vec<_>>().join(", ") }
fn show(u: Sub) -> String { format!("now {{{}}}, later {{{}}}", names(u.0, 3), names(u.1, 4)) }
fn pc(m: u32) -> u32 { m.count_ones() }
fn main() {
    let om: Obj = (3, 2, vec![0, 1, 1]);
    let x: Obj = (3, 4, XF.to_vec());
    let sb = subs(&x);
    let maps = nat(&x, &om);
    let mut formula = 1usize;
    for y in 0..x.1 { formula *= 1 + (1usize << (0..x.0).filter(|&i| x.2[i] == y).count()); }
    println!("== the topos of sets in two stages: parcels A, B, C now; A, B, C, D later ==");
    println!("Omega: {} values now ({}), {} later; later value of each: {}", om.0, VN.join(", "), om.1,
             (0..3).map(|v| format!("{} -> {}", VN[v], VL[om.2[v]])).collect::<Vec<_>>().join(", "));
    println!("subobjects of X listed: {}; maps X -> Omega listed: {}; product formula: {}", sb.len(), maps.len(), formula);
    let back1 = sb.iter().filter(|&&u| pull(&chi(u)) == u).count();
    let back2 = maps.iter().filter(|a| chi(pull(a)) == **a).count();
    let cl_ok = back1 + back2;
    println!("pullback of true along chi(U) gives back U: {} of {}; chi(pullback of a) gives back a: {} of {}", back1, sb.len(), back2, maps.len());
    let s: Sub = (0b001, 0b011);
    println!("S = delivered: {}", show(s));
    let cs = chi(s);
    println!("chi(S) now: {} | later: {}", (0..3).map(|i| format!("{} {}", NAMES[i], VN[cs.0[i]])).collect::<Vec<_>>().join(", "),
             (0..4).map(|i| format!("{} {}", NAMES[i], VL[cs.1[i]])).collect::<Vec<_>>().join(", "));
    let (ns, nns, em) = (neg(s), neg(neg(s)), join(s, neg(s)));
    println!("not S (never delivered): {}", show(ns));
    println!("not not S: {}", show(nns));
    println!("S or not S: {}", show(em));
    println!("== the Heyting algebra of subobjects ==");
    let (mut agree, mut largest) = (0, 0);
    for &u in &sb {
        for &v in &sb {
            let mut best = (0u32, 0u32);
            for &w in &sb { if leq(meet(w, u), v) && pc(w.0) + pc(w.1) > pc(best.0) + pc(best.1) { best = w; } }
            let (cu, cv) = (chi(u), chi(v));
            let t: Map = ((0..3).map(|i| hi(cu.0[i], cv.0[i], 2)).collect(), (0..4).map(|i| hi(cu.1[i], cv.1[i], 1)).collect());
            if imp(u, v) == best && best == pull(&t) { agree += 1; }
            if sb.iter().all(|&w| !leq(meet(w, u), v) || leq(w, best)) { largest += 1; }
        }
    }
    let n = sb.len();
    println!("U => V by formula, by largest-W search and by Omega's table agree: {} of {} pairs; search result above every W: {}", agree, n * n, largest);
    let (mut adj, mut dist) = (0, 0);
    for &w in &sb {
        for &u in &sb {
            for &v in &sb {
                if leq(meet(w, u), v) == leq(w, imp(u, v)) { adj += 1; }
                if meet(u, join(v, w)) == join(meet(u, v), meet(u, w)) { dist += 1; }
            }
        }
    }
    println!("W and U <= V exactly when W <= (U => V): {} of {} triples; meet spreads over join: {}", adj, n * n * n, dist);
    let comp = sb.iter().filter(|&&u| join(u, neg(u)) == FULL).count();
    let stable = sb.iter().filter(|&&u| neg(neg(u)) == u).count();
    println!("subobjects with U or not U = X: {} of {}; with not not U = U: {}", comp, n, stable);
    let cl_sub = subs(&(0, 4, vec![])); // complemented: some V meets U in nothing and joins it to the whole
    let (cl, cl_comp) = (cl_sub.len(), cl_sub.iter().filter(|&&u| cl_sub.iter().any(|&v| meet(u, v) == (0, 0) && join(u, v) == (0, 15))).count());
    println!("an object with 4 things later and none now: {} subobjects, every one complemented", cl);
    println!("== logic on Omega now ==");
    println!("p | not p | not not p | p or not p | (not not p) => p");
    for p in 0..3 {
        let q = hi(p, 0, 2);
        println!("{} | {} | {} | {} | {}", VN[p], VN[q], VN[hi(q, 0, 2)], VN[p.max(q)], VN[hi(hi(q, 0, 2), p, 2)]);
    }
    let mut peirce = 0;
    for p in 0..3 { for q in 0..3 { for _r in 0..3 { if hi(hi(hi(p, q, 2), p, 2), p, 2) == 2 { peirce += 1; } } } }
    let dn_intro = (0..3).filter(|&p| hi(p, hi(hi(p, 0, 2), 0, 2), 2) == 2).count();
    let tri = (0..3).filter(|&p| hi(hi(hi(p, 0, 2), 0, 2), 0, 2) == hi(p, 0, 2)).count();
    println!("Peirce's law true in {} of 27 rows; p => not not p in {} of 3; not not not p = not p in {} of 3", peirce, dn_intro, tri);
    println!("== exponentials and power objects ==");
    let pw = expo(&x, &om);
    println!("power object P(X) = Omega^X: {} elements now, {} later; global elements: {}", pw.0, pw.1, pw.0);
    let z: Obj = (1, 2, vec![0]);
    let mut cur = vec![];
    for (name, y) in [("Omega", &om), ("Z", &z)] {
        let (l, r) = (nat(&times(&z, &x), y), nat(&z, &expo(&x, y)));
        let (nx, lx) = (nat(&x, y), functions(x.1, y.1)); // the map Z -> Y^X that names g: Z x X -> Y, thing by thing
        let w = |h: &Vec<usize>, k: usize, n: usize| h[k * n..(k + 1) * n].to_vec();
        let mut tr: Vec<Map> = l.iter().map(|g| ((0..z.0).map(|k| nx.iter().position(|a| *a == (w(&g.0, k, x.0), w(&g.1, z.2[k], x.1))).unwrap()).collect(),
            (0..z.1).map(|k| lx.iter().position(|v| *v == w(&g.1, k, x.1)).unwrap()).collect())).collect();
        let mut rs = r.clone(); tr.sort(); rs.sort();
        cur.push((l.len(), r.len(), tr == rs));
        println!("Y = {}: Hom(Z x X, Y) = {}, Hom(Z, Y^X) = {}", name, l.len(), r.len());
    }
    let mut top = vec![];
    for j0 in functions(3, 3) {
        for j1 in functions(2, 2) {
            if (0..3).all(|v| om.2[j0[v]] == j1[om.2[v]]) && j0[2] == 2 && j1[1] == 1
                && (0..3).all(|v| j0[j0[v]] == j0[v]) && (0..2).all(|v| j1[j1[v]] == j1[v])
                && (0..9).all(|k| j0[(k / 3).min(k % 3)] == j0[k / 3].min(j0[k % 3]))
                && (0..4).all(|k| j1[(k / 2).min(k % 2)] == j1[k / 2].min(j1[k % 2])) { top.push((j0.clone(), j1)); }
        }
    }
    println!("Lawvere-Tierney topologies j: Omega -> Omega: {} of {} candidates", top.len(), 27 * 4);
    for (j0, j1) in &top {
        println!("  now {} | later {}", (0..3).map(|v| format!("{}->{}", VN[v], VN[j0[v]])).collect::<Vec<_>>().join(" "),
                 (0..2).map(|v| format!("{}->{}", VL[v], VL[j1[v]])).collect::<Vec<_>>().join(" "));
    }
    println!("category of elements of X (the slice over X): {} objects, {} arrows besides identities", x.0 + x.1, x.0);
    println!("== what breaks ==");
    let two = nat(&x, &(2, 2, vec![0, 1])).len();
    println!("two truth values only: {} maps classify {} subobjects, {} left out", two, n, n - two);
    let stage = (FULL.0 & !s.0, FULL.1 & !s.1);
    let st_ok = sb.iter().filter(|&&u| sb.contains(&(FULL.0 & !u.0, FULL.1 & !u.1))).count();
    println!("complement stage by stage: {}; a subobject: {}; subobjects whose stagewise complement is one: {}",
             show(stage), if sb.contains(&stage) { "yes" } else { "no" }, st_ok);
    println!("parcels delivered now: S {}, not not S {}; covered now by S or not S: {} of 3", pc(s.0), pc(nns.0), pc(em.0));
    assert!(n == maps.len() && maps.len() == formula && formula == 54 && cl_ok == 108);
    assert!(ns == (0b100, 0b1100) && nns == (0b011, 0b011) && em == (0b101, 15));
    assert!(agree == 54 * 54 && largest == 54 * 54 && adj == 54 * 54 * 54 && dist == 54 * 54 * 54);
    assert!(comp == 16 && stable == 16 && two == 16);
    assert!(cl == 16 && cl_comp == cl); // every part of the later-only object is complemented
    assert!(peirce == 24 && dn_intro == 3 && tri == 3 && pw.0 == 54 && pw.1 == 16);
    assert!((0..3).map(|p| (hi(p, 0, 2), p.max(hi(p, 0, 2)), hi(hi(hi(p, 0, 2), 0, 2), p, 2))).collect::<Vec<_>>() == vec![(2, 2, 2), (0, 1, 1), (0, 2, 2)]);
    assert!(cur == vec![(864, 864, true), (32, 32, true)]); // currying, map by map
    assert!(top.len() == 4 && top.contains(&(vec![0, 2, 2], vec![0, 1])));
    assert!(!sb.contains(&stage)); println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
== the topos of sets in two stages: parcels A, B, C now; A, B, C, D later ==
Omega: 3 values now (0, 1/2, 1), 2 later; later value of each: 0 -> 0, 1/2 -> 1, 1 -> 1
subobjects of X listed: 54; maps X -> Omega listed: 54; product formula: 54
pullback of true along chi(U) gives back U: 54 of 54; chi(pullback of a) gives back a: 54 of 54
S = delivered: now {A}, later {A, B}
chi(S) now: A 1, B 1/2, C 0 | later: A 1, B 1, C 0, D 0
not S (never delivered): now {C}, later {C, D}
not not S: now {A, B}, later {A, B}
S or not S: now {A, C}, later {A, B, C, D}
== the Heyting algebra of subobjects ==
U => V by formula, by largest-W search and by Omega's table agree: 2916 of 2916 pairs; search result above every W: 2916
W and U <= V exactly when W <= (U => V): 157464 of 157464 triples; meet spreads over join: 157464
subobjects with U or not U = X: 16 of 54; with not not U = U: 16
an object with 4 things later and none now: 16 subobjects, every one complemented
== logic on Omega now ==
p | not p | not not p | p or not p | (not not p) => p
0 | 1 | 0 | 1 | 1
1/2 | 0 | 1 | 1/2 | 1/2
1 | 0 | 1 | 1 | 1
Peirce's law true in 24 of 27 rows; p => not not p in 3 of 3; not not not p = not p in 3 of 3
== exponentials and power objects ==
power object P(X) = Omega^X: 54 elements now, 16 later; global elements: 54
Y = Omega: Hom(Z x X, Y) = 864, Hom(Z, Y^X) = 864
Y = Z: Hom(Z x X, Y) = 32, Hom(Z, Y^X) = 32
Lawvere-Tierney topologies j: Omega -> Omega: 4 of 108 candidates
  now 0->0 1/2->1/2 1->1 | later 0->0 1->1
  now 0->0 1/2->1 1->1 | later 0->0 1->1
  now 0->1/2 1/2->1/2 1->1 | later 0->1 1->1
  now 0->1 1/2->1 1->1 | later 0->1 1->1
category of elements of X (the slice over X): 7 objects, 3 arrows besides identities
== what breaks ==
two truth values only: 16 maps classify 54 subobjects, 38 left out
complement stage by stage: now {B, C}, later {C, D}; a subobject: no; subobjects whose stagewise complement is one: 16
parcels delivered now: S 1, not not S 2; covered now by S or not S: 2 of 3
ALL CHECKS PASS
```

### Lean

Lean proves the Heyting algebra theorem and the topos axioms for every presheaf topos, then checks the two-stage logic on $`\Omega`$ now.

- The parts of any presheaf form a Heyting algebra, ordered by "is inside".
- Presheaves on any index category form an elementary topos: finite limits, exponentials and a subobject classifier.
- Take p = 1/2, "true only later", a truth value now in two-stage sets. Then $`\neg\neg p \ne p`$, and $`p \vee \neg p`$ is not 1: excluded middle fails.
- On $`\Omega`$ now, not 1/2 is 0 and not not 1/2 is 1. And 1/2 or not 1/2 is 1/2, not 1.
- On $`\Omega`$ now, $`p \Rightarrow \neg\neg p`$ and $`\neg\neg\neg p = \neg p`$ hold for all 3 values.
- Peirce's law $`((p \Rightarrow q) \Rightarrow p) \Rightarrow p`$ is true in 24 of the 27 rows.
- The parcels have $`3 \cdot 3 \cdot 3 \cdot 2 = 54`$ parts. Of these, $`2 \cdot 2 \cdot 2 \cdot 2 = 16`$ are complemented and $`54 - 16 = 38`$ are not.
- Squaring and cubing 54 give 2,916 pairs and 157,464 triples, and $`3^3 \cdot 2^2`$ gives 108 candidates for j.

Listing the parcels' parts, the roads to implication, currying, power objects, slices and the four topologies is left to the Python and Rust checks.

```lean
-- Elementary toposes: presheaves form an elementary topos, the subobjects of any presheaf form a Heyting algebra, and in sets observed in two stages not-not-p differs from p and p-or-not-p fails.
import Mathlib.CategoryTheory.Topos.Sheaf
import Mathlib.CategoryTheory.Monoidal.Closed.FunctorToTypes
import Mathlib.CategoryTheory.Subobject.Lattice
import Mathlib.CategoryTheory.Limits.FunctorCategory.Finite
import Mathlib.CategoryTheory.Category.Preorder
import Mathlib.Order.Heyting.Basic
import Mathlib.Order.Fin.Basic
import Mathlib.Data.Fintype.Prod
import Mathlib.CategoryTheory.Subfunctor.Subobject

open CategoryTheory Limits

universe u v w

theorem exists_heytingAlgebra_of_orderIso {α β : Type*} [HeytingAlgebra α] [PartialOrder β]
    (e : β ≃o α) : ∃ H : HeytingAlgebra β, ∀ x y : β, @LE.le _ H.toLE x y ↔ x ≤ y := by
  let _ : Max β := ⟨fun x y => e.symm (e x ⊔ e y)⟩
  let _ : Min β := ⟨fun x y => e.symm (e x ⊓ e y)⟩
  let _ : Top β := ⟨e.symm ⊤⟩
  let _ : Bot β := ⟨e.symm ⊥⟩
  let _ : Compl β := ⟨fun x => e.symm (e x)ᶜ⟩
  let _ : HImp β := ⟨fun x y => e.symm (e x ⇨ e y)⟩
  exact ⟨Function.Injective.heytingAlgebra e e.injective e.le_iff_le e.lt_iff_lt
    (fun a b => e.apply_symm_apply _) (fun a b => e.apply_symm_apply _) (e.apply_symm_apply _)
    (e.apply_symm_apply _) (fun a => e.apply_symm_apply _) (fun a b => e.apply_symm_apply _),
    fun _ _ => Iff.rfl⟩

#print axioms exists_heytingAlgebra_of_orderIso

theorem subfunctor_inf_sSup_le {D : Type u} [Category.{v} D] {F : D ⥤ Type w}
    (a : Subfunctor F) (s : Set (Subfunctor F)) : a ⊓ sSup s ≤ ⨆ b ∈ s, a ⊓ b := by
  intro U x hx
  obtain ⟨ha, hs⟩ := hx
  rw [Subfunctor.sSup_obj] at hs
  obtain ⟨_, ⟨T, hT, rfl⟩, hxT⟩ := hs
  simp only [Subfunctor.iSup_obj, Subfunctor.min_obj, Set.mem_iUnion, Set.mem_inter_iff]
  exact ⟨T, hT, ha, hxT⟩

#print axioms subfunctor_inf_sSup_le

/-- The subobjects (parts) of any object of a presheaf topos form a Heyting algebra: the
partial order "U is inside V" on `Sub(F)` carries a Heyting algebra structure, so meets, joins,
a bottom, a top and an implication `U ⇒ V` (with `W ⊓ U ≤ V ↔ W ≤ (U ⇒ V)`) all exist. -/
theorem subobjects_form_heyting_algebra {C : Type u} [Category.{v} C] (F : Cᵒᵖ ⥤ Type w) :
    ∃ H : HeytingAlgebra (Subobject F),
      ∀ U V : Subobject F, @LE.le _ H.toLE U V ↔ U ≤ V := by
  let _ : Order.Frame (Subfunctor F) :=
    Order.Frame.ofMinimalAxioms ⟨subfunctor_inf_sSup_le⟩
  exact exists_heytingAlgebra_of_orderIso (Subfunctor.orderIsoSubobject F).symm

/-- Presheaves on a small category form an elementary topos: they have finite limits, they are
(cartesian) closed, so exponentials `Y ^ X` exist, and they have a subobject classifier `Ω`. -/
theorem presheaves_form_elementary_topos (C : Type u) [SmallCategory C] :
    HasFiniteLimits (Cᵒᵖ ⥤ Type u) ∧ Nonempty (MonoidalClosed (Cᵒᵖ ⥤ Type u)) ∧
      HasSubobjectClassifier (Cᵒᵖ ⥤ Type u) := by
  exact ⟨inferInstance, ⟨inferInstance⟩, inferInstance⟩

/-- Sets in two stages are presheaves on the arrow `0 ⟶ 1` of `Fin 2`; in Mathlib's convention
such a presheaf restricts from stage `1` ("now") to stage `0` ("later"), and the truth values now
are the sieves on `1`: `⊥` (never), the sieve `p` generated by `0 ⟶ 1` (true only later) and `⊤`
(true from now on). For `p`, "not p" (the largest sieve meeting `p` in `⊥`) is `n`, "not not p"
is `nn`; then `nn ≠ p` and `p ⊔ n ≠ ⊤`: double negation is not the identity and excluded
middle fails. -/
theorem two_stage_not_not_ne_and_excluded_middle_fails :
    ∃ n nn : Sieve (1 : Fin 2),
      (∀ q : Sieve (1 : Fin 2),
          q ⊓ Sieve.generate (Presieve.singleton (homOfLE (by decide : (0 : Fin 2) ≤ 1))) = ⊥ ↔
            q ≤ n) ∧
      (∀ q : Sieve (1 : Fin 2), q ⊓ n = ⊥ ↔ q ≤ nn) ∧
      nn ≠ Sieve.generate (Presieve.singleton (homOfLE (by decide : (0 : Fin 2) ≤ 1))) ∧
      Sieve.generate (Presieve.singleton (homOfLE (by decide : (0 : Fin 2) ≤ 1))) ⊔ n ≠ ⊤ := by
  have h01 : (0 : Fin 2) ≤ 1 := by decide
  -- the identity of `1` is not in `p`
  have hid : ¬ Sieve.generate (Presieve.singleton (homOfLE h01)) (𝟙 (1 : Fin 2)) := by
    rintro ⟨Z, g, f, hf, -⟩
    cases hf
    exact absurd (leOfHom g) (by decide)
  have hmem : Sieve.generate (Presieve.singleton (homOfLE h01)) (homOfLE h01) :=
    ⟨0, 𝟙 _, homOfLE h01, Presieve.singleton_self _, Category.id_comp _⟩
  refine ⟨⊥, ⊤, fun q => ?_, fun q => ?_, ?_, ?_⟩
  · constructor
    · intro h
      rw [le_bot_iff]
      ext Y f
      simp only [Sieve.bot_apply, iff_false]
      intro hf
      have h0 : q (homOfLE (show (0 : Fin 2) ≤ Y from Fin.zero_le _) ≫ f) := q.downward_closed hf _
      have hp : Sieve.generate (Presieve.singleton (homOfLE h01))
          (homOfLE (show (0 : Fin 2) ≤ Y from Fin.zero_le _) ≫ f) := by
        have : homOfLE (show (0 : Fin 2) ≤ Y from Fin.zero_le _) ≫ f = homOfLE h01 := rfl
        rw [this]; exact hmem
      have : (q ⊓ Sieve.generate (Presieve.singleton (homOfLE h01)))
          (homOfLE (show (0 : Fin 2) ≤ Y from Fin.zero_le _) ≫ f) := ⟨h0, hp⟩
      rw [h] at this
      exact this
    · intro h
      rw [le_bot_iff] at h
      rw [h, bot_inf_eq]
  · simp
  · intro h
    apply hid
    rw [← h]
    trivial
  · intro h
    rw [sup_bot_eq] at h
    apply hid
    rw [h]
    trivial

-- The card's truth values now, 0 < 1/2 < 1, as the chain `Fin 3` (0, 1, 2) with its Heyting algebra.
example : (1 : Fin 3)ᶜ = 0 := by decide              -- not (1/2) = 0
example : (1 : Fin 3)ᶜᶜ = 2 := by decide             -- not not (1/2) = 1, not 1/2
example : (1 : Fin 3) ⊔ (1 : Fin 3)ᶜ = 1 := by decide  -- (1/2) or not (1/2) = 1/2, not 1
example : ∀ p : Fin 3, p ⇨ pᶜᶜ = ⊤ := by decide      -- p ⇒ not not p, for all 3 values
example : ∀ p : Fin 3, pᶜᶜᶜ = pᶜ := by decide        -- not not not p = not p, for all 3 values
-- Peirce's law ((p ⇒ q) ⇒ p) ⇒ p is true in 24 of the 27 rows (p, q, r).
example : (Finset.univ.filter
    (fun t : Fin 3 × Fin 3 × Fin 3 => ((t.1 ⇨ t.2.1) ⇨ t.1) ⇨ t.1 = ⊤)).card = 24 := by decide
-- Parts of the parcels: 3 choices for each of A, B, C now and 2 for D; complemented parts.
example : (3 * 3 * 3 * 2 : ℕ) = 54 ∧ (2 * 2 * 2 * 2 : ℕ) = 16 ∧ (54 - 16 : ℕ) = 38 := by decide
example : (54 ^ 2 : ℕ) = 2916 ∧ (54 ^ 3 : ℕ) = 157464 ∧ (3 ^ 3 * 2 ^ 2 : ℕ) = 108 := by decide

#print axioms subobjects_form_heyting_algebra
#print axioms presheaves_form_elementary_topos
#print axioms two_stage_not_not_ne_and_excluded_middle_fails
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'exists_heytingAlgebra_of_orderIso' depends on axioms: [propext, Quot.sound]
'subfunctor_inf_sSup_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'subobjects_form_heyting_algebra' depends on axioms: [propext, Classical.choice, Quot.sound]
'presheaves_form_elementary_topos' depends on axioms: [propext, Classical.choice, Quot.sound]
'two_stage_not_not_ne_and_excluded_middle_fails' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
>
> Guess first, then run it.
>
> - **Bundle A and B into one parcel later.** Set `X = (3, 4, (0, 0, 2))`. Guess first: how many parts? Later parcel A now has two parcels mapping to it, giving 1 + 4 = 5 choices, so 5 · 2 · 3 · 2 = 60. The code prints 60 three times, then the first assert stops it, since it expects 54.
> - **B is never delivered.** Set `S = (0b001, 0b001)`. Guess first: does excluded middle hold for this S? Yes: ¬S is B, C now, and S ∨ ¬S covers all 3 parcels. The second assert stops the program.
> - **D is booked before 9:00.** Set `X = (4, 4, (0, 1, 2, 3))` and `FULL = (15, 15)`. Guess first: how many parts? $`3^4 = 81`$, and the first assert stops it.

---

## The usual mistake

> [!warning]
> **Reading "not p" as "p is false right now".** In a topos, ¬p means "p will never become true", the largest part that shares nothing with p. At 9:00 parcel B is undelivered, yet "B is not delivered" has value 0, because B will be delivered. So ¬¬S holds 2 parcels now while S holds 1, and "S or not S" covers only 2 of 3.
>
> - **Two truth values.** Only 16 maps into a two-valued object, for 54 parts: 38 parts go unclassified.
> - **Negation as the complement at each stage.** For S that gives B, C now and C, D later, which is not a part.
> - **Expecting every classical law to fail.** $`p \Rightarrow \neg\neg p`$ holds for all 3 values, and $`\neg\neg\neg p = \neg p`$ for all 3. Only the laws that would decide a "not yet" fail.
> - **Taking a truth table for a proof.** Peirce's law is true in every row of the true-false table, but in only 24 of the 27 rows of $`\Omega`$ now.

---

## Where you meet it in real life

- **Append-only records.** A ledger, a version history or a tracking log only gains facts. Read at two moments, it is a two-stage object like the parcels, and its honest answers to "is this done?" are yes, not yet, and no.
- **Proof assistants without excluded middle.** Coq and Agda do not assume "p or not p" by default. A proof in intuitionistic higher-order logic, the internal language of a topos, is valid in every topos, and one that uses the natural numbers is valid in every topos with an object of natural numbers (Lambek and Scott, Part II). Coq's and Agda's full type theories, with inductive types and universes of types, cannot be interpreted in every topos.
- **Dependent types.** Types such as "lists of length n" are read through locally cartesian closed categories, and every topos is one (Step 5).
- **Computability as a universe.** In Hyland's **effective topos**, every function from numbers to numbers is given by a program. That is a theorem about that topos, not the Church–Turing thesis.

> **Say it back**
>
> An elementary topos is a category with finite limits, exponentials and an object of truth values Ω that classifies every part of every object. In sets that change in two stages, Ω has three values now: never, only later, and from now on. The parts of any object form a Heyting algebra, where "if U then V" is the largest part that with U lies inside V, and "not U" is "if U then nothing". For a parcel delivered later today, "not delivered" is 0, so "not not delivered" is 1, and "delivered or not" is only 1/2. The logic is intuitionistic, and every slice of a topos is a topos, so "there is" and "for all" exist along every arrow.

---

## What this builds on

- [Presheaf categories](01-presheaf-toposes-and-the-subobject-classifier.md): presheaves and the subobject classifier Ω built from sieves; this card uses them on the smallest interesting index category, two stages and one arrow.
- [Cartesian closed categories](../07-Category%20Theory%20in%20Outline/11-cartesian-closed-categories-and-curry-howard.md): exponentials, Curry–Howard and the two-stage Kripke model, which returns here as Ω.
- [Boolean algebra](../../03-Algebra/10-For%20the%20Curious/05-boolean-algebra-and-lattices.md): meets, joins and complements; a Heyting algebra keeps the first two and weakens the third.
- [Knaster-Tarski](../../01-Foundations/08-Relations%20and%20Functions/09-complete-lattices-and-knaster-tarski.md): complete lattices, the setting in which implication is defined as a largest element.

## Where this goes next

- [Sites](03-sites-and-grothendieck-topologies.md): the next card. It describes which families of pieces cover an object, the coverings behind Lawvere–Tierney topologies.
- [Sheaves on a site](04-sheaves-on-a-site-and-sheafification.md): the objects that agree with a topology, such as the ¬¬-sheaves of Step 6, and how to turn a presheaf into one.
- [Grothendieck toposes](05-grothendieck-toposes-and-geometric-morphisms.md): the toposes of sheaves on a site, with all joins, and the maps between toposes.
- The Proof Theory and Type Theory shelf of this wing (planned): the internal language of a topos as a type theory, and dependent types in full.

This card leaves open how to build the truth values for a space glued from overlapping pieces rather than from stages in time, which is what sites and sheaves answer.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Mac Lane, Saunders, and Ieke Moerdijk. *Sheaves in Geometry and Logic: A First Introduction to Topos Theory*. Springer, Universitext, 1992. [doi:10.1007/978-1-4612-0927-0](https://doi.org/10.1007/978-1-4612-0927-0). Chapter I: presheaves, their exponentials and subobject classifier; Chapter IV: the axioms of an elementary topos, the slice theorem and the Heyting algebra of subobjects; Chapters V and VI: Lawvere–Tierney topologies, double-negation sheaves and the logic of a topos.
- Johnstone, Peter T. *Sketches of an Elephant: A Topos Theory Compendium*, Volume 1. Oxford University Press, Oxford Logic Guides 43, 2002. [doi:10.1093/oso/9780198534259.001.0001](https://doi.org/10.1093/oso/9780198534259.001.0001). Part A: toposes as categories, power objects, local cartesian closure and Lawvere–Tierney topologies, in full generality.
- Lambek, J., and P. J. Scott. *Introduction to Higher Order Categorical Logic*. Cambridge University Press, Cambridge Studies in Advanced Mathematics 7, 1986. [Publisher's front matter](https://assets.cambridge.org/97805213/56534/frontmatter/9780521356534_frontmatter.pdf). Part II: the match between toposes and intuitionistic type theories, and the internal language of a topos.
- Awodey, Steve. *Category Theory*. Oxford University Press, Oxford Logic Guides 49, 2006. [doi:10.1093/acprof:oso/9780198568612.001.0001](https://doi.org/10.1093/acprof:oso/9780198568612.001.0001). Chapter 6: Heyting algebras and their implication as an adjoint.
- Kripke, Saul A. "Semantical Analysis of Intuitionistic Logic I." In *Formal Systems and Recursive Functions*, Studies in Logic and the Foundations of Mathematics 40, North-Holland, 1965, pp. 92–130. [doi:10.1016/S0049-237X(08)71685-9](https://doi.org/10.1016/S0049-237X%2808%2971685-9). The models of growing knowledge, and the theorem that a formula holds in all of them exactly when it has an intuitionistic proof.

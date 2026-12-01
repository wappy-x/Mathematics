# Grothendieck toposes: categories of sheaves on a site, and maps between them as adjoint pairs

[Syllabus](../../../SYLLABUS.md) → [Computability and complexity](../README.md) → [Toposes and Higher Categories](../README.md#s09) → Grothendieck toposes

---

## General Overview

A build server runs one job. At any moment the run is in one of two states: **0, still running**, or **1, halted**. Watching the run for a while can confirm "it has halted". No finite watch can confirm "it will never halt". That is the pattern of a semidecidable property ([Decidable and semidecidable](../02-Computability%20and%20Logic/01-decidable-and-semidecidable-sets.md)).

So only three properties of the run can be confirmed by watching: nothing (the empty set), "halted" ({1}), and "anything" ({0, 1}). Taken as the open sets of the two points 0 and 1, they make the **Sierpiński space**. A sheaf on it attaches data to each confirmable property ([Sheaves on a site](04-sheaves-on-a-site-and-sheafification.md)).

Here is one sheaf, the **jobs sheaf** F. Over {0, 1} it holds the 3 jobs in the queue: compile, test and deploy. Over {1} it holds the 2 exit codes, pass and fail. Restricting a job to "halted" gives its exit code: compile and test pass, deploy fails. Data over a confirmable property is what is known once that property is confirmed: a job's name is known from the start, its exit code only once it has halted.

Every cover of {1} or of {0, 1} contains that set itself, so the gluing rule asks nothing more there. Over the empty set, the empty cover forces exactly one section. So a sheaf on this space is just a map of sets, here 3 → 2. These are the sets in two stages, now and later, of [Elementary toposes](02-elementary-toposes-and-intuitionistic-logic.md).

Two questions follow. Do all sheaves on a site form a universe of sets with its own logic? And in how many ways can plain sets look at that universe? Here the answers are yes, and exactly two: while the job runs, one sees the 3 jobs; after it halts, the 2 exit codes. The two ways of looking are the two points 0 and 1.

**The sheaves on a small site form an elementary topos, called a Grothendieck topos; a map between toposes is an adjoint pair whose left half keeps finite limits; and the maps from plain sets into the sheaves on a finite space that tells its points apart are exactly the stalks at its points.**

**What kind of fact this is:** "geometric morphism" and "point" are definitions. That sheaves form an elementary topos is a theorem, stated with its key steps and checked on the jobs sheaf (Mac Lane and Moerdijk, Chapter III). That points are flat functors respecting covers is a theorem stated with its source (Mac Lane and Moerdijk, Chapter VII). That these are the stalks at the points of a finite T0 space is a theorem proved on this card in Why it works. Giraud's theorem is stated without proof.

### The picture: one sheaf, two ways of looking

```mermaid
flowchart LR
    N["over {0, 1}: compile, test, deploy"] -->|"restrict to 'halted'"| L["over {1}: pass, fail"]
    N -.->|"stalk at 0, still running"| P0["a plain set of 3"]
    L -.->|"stalk at 1, halted"| P1["a plain set of 2"]
```

Schematic. The solid arrow is the sheaf's restriction map: compile and test go to pass, deploy goes to fail. Each dashed arrow is a point of the topos, which turns every sheaf into a plain set.

---

## The formula

Reminders, one line each.

- An **adjunction** $`L \dashv R`$ matches arrows $`L A \to B`$ one for one with arrows $`A \to R B`$, naturally ([Adjunctions](../07-Category%20Theory%20in%20Outline/06-adjunctions.md)). L is the left half, R the right half.
- **Finite limits** are the terminal object 1 (among sets, the one-element set; this 1 is not the state "halted"), products and pullbacks: "and"-type constructions. **Colimits**, such as sums, glue many objects into one ([Universal properties](../07-Category%20Theory%20in%20Outline/04-universal-properties-limits-and-colimits.md)). A functor **keeps** them when it sends each one to the same construction on the other side.
- An **elementary topos** has finite limits, exponentials (objects of arrows) and a subobject classifier $`\Omega`$, an object of truth values ([Elementary toposes](02-elementary-toposes-and-intuitionistic-logic.md)).
- A **site** $`(\mathcal{C}, J)`$ is a category with a rule J for which sieves (families of smaller objects, closed under shrinking) cover ([Sites](03-sites-and-grothendieck-topologies.md)). $`\mathbf{Sh}(\mathcal{C}, J)`$ is its category of sheaves, and $`\mathbf{Sh}(X)`$ is the one for the open sets of a space X.

A **Grothendieck topos** is a category equivalent to $`\mathbf{Sh}(\mathcal{C}, J)`$ for some small site, one whose objects form a set. The next definition is new on this card. A **geometric morphism** $`f : \mathcal{F} \to \mathcal{E}`$ between toposes is a pair of functors:

```math
f^* : \mathcal{E} \to \mathcal{F}, \qquad f_* : \mathcal{F} \to \mathcal{E}, \qquad f^* \dashv f_*, \qquad f^* \text{ keeps finite limits}
```

**Read it aloud:** a map from topos F to topos E is a pull-back functor from E to F and a push-forward functor from F to E, where pull-back is left adjoint to push-forward and keeps finite limits.

$`f^*`$ is the **inverse image** and $`f_*`$ the **direct image**. A **point** of a topos $`\mathcal{E}`$ is a geometric morphism $`p : \mathbf{Set} \to \mathcal{E}`$. For a point p of a space X, the inverse image is the **stalk** and the direct image is the **skyscraper**:

```math
p^*(F) = F_p = \mathrm{colim}_{U \ni p}\, F(U), \qquad p_*(A)(U) = \begin{cases} A & \text{if } p \in U \\ 1 & \text{if not} \end{cases}
```

**Read it aloud:** the stalk of F at p is the data of F on smaller and smaller open sets around p, glued into one set; the skyscraper of a set A puts A over every open set that contains p and one element over the rest.

In a finite space each point p has a smallest open set around it, $`U_p`$, and the stalk is just $`F(U_p)`$. In the Sierpiński space, $`U_0 = \{0, 1\}`$ and $`U_1 = \{1\}`$. So the jobs sheaf has stalk 3 at 0 and stalk 2 at 1.

The adjunction of a point, written out:

```math
\mathrm{Hom}_{\mathbf{Set}}(F_p,\ A) \;\cong\; \mathrm{Hom}_{\mathbf{Sh}(X)}(F,\ p_* A)
```

**Read it aloud:** functions from the stalk at p into a set A match one for one with sheaf maps from F into the skyscraper of A at p.

With A a set of 2: at point 0 both sides count 8, and at point 1 both count 4.

Every point has a formula behind it. A functor out of sheaves that keeps all colimits is fixed by its values on the basic sheaves, one per open set. That is a left Kan extension ([Kan extensions](../07-Category%20Theory%20in%20Outline/12-kan-extensions.md)). Record those values as a functor M from the open sets to sets. Then:

```math
p^*(F) = F \otimes M = \Big( \textstyle\coprod_{U} F(U) \times M(U) \Big) \Big/ \big( x\vert_V,\ m \big) \sim \big( x,\ M(V \subseteq U)\, m \big)
```

**Read it aloud:** take every pair of a section over an open set and an element of M there, then identify a section cut down to a smaller set, paired with m, with the original section paired with m pushed up.

For point p the right M is $`M_p(U)`$ = one element if p is in U, none if not. The pairs then survive only over open sets containing p, and the gluing leaves $`F(U_p)`$. The code computes $`F \otimes M_p`$ directly and gets 3 and 2 again.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`0`$, $`1`$; $`U`$, $`V`$, $`c`$ | the two states; any open sets | still running, halted; empty, {1}, {0, 1} | — |
| $`X`$; $`a`$, $`b`$ | a space; the points of the two-point test spaces | the Sierpiński space; discrete and indiscrete {a, b} | — |
| $`F`$, $`G`$, $`F(U)`$, $`x\vert_V`$, $`y(U)`$ | sheaves; the sections of F over U; section x cut down to V; the basic sheaf of U, one element over each open set inside U and none elsewhere | jobs sheaf: 3 jobs, 2 exit codes; deploy restricts to fail; $`y(\{0, 1\})`$ is the one-point sheaf | more jobs, a bigger stalk at 0 |
| $`\mathbf{Set}`$, $`\mathbf{Sh}(X)`$, $`\mathcal{C}`$, $`J`$, $`\mathbf{Sh}(\mathcal{C}, J)`$ | plain sets; sheaves on a space; a category and its rule for covers; sheaves on that site | sheaves on the Sierpiński space are maps of sets | — |
| $`\Omega`$, $`\Omega_J`$, $`S`$ | the truth values; the closed-sieve truth values of a site; a sieve | over empty, {1}, {0, 1}: 1, 2, 3 closed sieves of 2, 3, 4 | — |
| $`\chi`$, $`\varphi`$ | a subsheaf's map into $`\Omega`$; any map into $`\Omega`$ | 15 of each | more jobs, more subsheaves |
| $`j`$ | a Lawvere–Tierney topology: the "true enough" map on $`\Omega`$ | a sieve goes to the open sets it covers | — |
| $`f`$, $`f^*`$, $`f_*`$, $`\mathcal{E}`$, $`\mathcal{F}`$, $`g`$ | a geometric morphism from topos F to topos E, its inverse and direct images; a continuous map | — | — |
| $`p`$, $`q`$, $`p^*`$, $`p_*`$, $`F_p`$, $`U_p`$ | points; the stalk and skyscraper functors; the stalk of F; the smallest open set around p | stalk 3 at 0, 2 at 1; $`U_0 = \{0, 1\}`$, $`U_1 = \{1\}`$ | — |
| $`M`$, $`M_p`$, $`m`$, $`r`$, $`\otimes`$ | a functor from open sets to sets, the one for point p, its elements; the Kan-extension formula | $`M_1`$: one element over {1} and over {0, 1} | M not flat: $`p^*`$ loses finite limits |
| $`A`$, $`1`$ | a plain set; the one-element set, or the one-point sheaf | A of size 2: 8 maps at 0, 4 at 1 | larger A, more maps on both sides |
| $`L \dashv R`$, $`\mathrm{Hom}`$, $`\cong`$ | an adjunction; the set of arrows; a one-for-one match | $`p^* \dashv p_*`$ | — |

### When it holds

- **The site is small.** Its objects and covers form a set. Giraud's theorem below needs a set of generators; sheaves on all rings at once are too big without extra care about size.
- **The left half keeps finite limits.** Adding the two stalks together keeps all colimits, so it has a right adjoint. It sends the one-point sheaf to 2 points, not 1, so it is no geometric morphism.
- **The point respects covers.** Drop the gluing rule and the presheaves on the Sierpiński space's three open sets have 3 points. The extra one reads off $`F(\varnothing)`$, data over the empty set, which no sheaf has.
- **The space tells its points apart (T0).** On the two-point space whose only open sets are empty and everything, both points have the same stalks. The topos has 1 point; the space has 2.
- **The smallest open set exists.** That needs a finite space, or at least one where each point has a smallest neighbourhood. On the real line the stalk is a true colimit over shrinking intervals. In general, topos points equal space points exactly for **sober** spaces. In a sober space, each nonempty closed set that is not a union of two smaller closed sets is the closure of exactly one point. Every Hausdorff space (any two points have disjoint neighbourhoods) is sober.

---

## Why it works

### Step 0: work in presheaves, then sheafify

Presheaves are easy: limits and colimits are computed one open set at a time, and the exponential is $`G^F(U) = \mathrm{Hom}(y(U) \times F,\ G)`$, as on [Presheaf categories](01-presheaf-toposes-and-the-subobject-classifier.md). The exponential is not taken one open set at a time: over {0, 1}, where $`y(\{0, 1\})`$ is the one-point sheaf, it is all of $`\mathrm{Hom}(F, G)`$. Sheafification turns any presheaf into a sheaf, it is left adjoint to the inclusion, and it keeps finite limits ([Sheaves on a site](04-sheaves-on-a-site-and-sheafification.md)). Those two facts carry the whole card. The inclusion of sheaves into presheaves, with sheafification as its left half, is already a geometric morphism.

### Step 1: sheaves form an elementary topos

Three things need checking: finite limits, exponentials and truth values.

- **Finite limits.** A limit of sheaves, taken one open set at a time, is again a sheaf. The sheaf rule is itself a limit condition, and limits commute with limits.
- **Exponentials.** For sheaves F and G, the presheaf exponential $`G^F`$ is a sheaf. A family of maps into G that agree on a cover glues, because G glues.
- **Truth values.** The presheaf $`\Omega`$ of all sieves is not a sheaf. Keep only the **closed** sieves: a sieve S on U is closed when it already contains every smaller open set V that S covers. These form a sheaf $`\Omega_J`$, and it classifies subsheaves.

On the Sierpiński space the presheaf truth values number 2, 3 and 4 over the empty set, {1} and {0, 1}. The closed ones number 1, 2 and 3. Those are exactly the open sets inside each one. Over {0, 1} the three truth values are "never", "only once halted" and "throughout": the values 0, 1/2 and 1 of the two-stage topos.

The jobs sheaf checks the classifier. It has 15 subsheaves. Independently, there are 15 sheaf maps $`F \to \Omega`$. Sending each subsheaf to the map "for each job, the largest open set on which it stays inside" hits each of those 15 maps once.

<details>
<summary>Detailed proof sketch: why the closed sieves classify subsheaves</summary>

Let A be a subpresheaf of a sheaf F. A is a sheaf exactly when it is **closed**: if a section x of F lies in A on each piece of a cover, then x lies in A. One direction: if A is a sheaf, the pieces glue inside A, and by uniqueness in F the glued section is x. The other: gluing happens in F, and closedness puts the result in A.

For a section x over U, let $`\chi(x)`$ be the sieve of open sets $`V \subseteq U`$ with $`x\vert_V`$ in A. If A is closed, $`\chi(x)`$ is a closed sieve. Conversely, given a map $`\varphi : F \to \Omega_J`$, the sections sent to the maximal sieve form a closed subpresheaf. The two constructions undo each other, which is the classifier property. Mac Lane and Moerdijk prove this in Chapter III, Section 7.

</details>

Subobjects in a Grothendieck topos also have all joins (least upper bounds), not just finite ones. So the parts of any sheaf form a complete Heyting algebra: the logic of [Elementary toposes](02-elementary-toposes-and-intuitionistic-logic.md), with a join for every family. For the one-point sheaf on the Sierpiński space it is the 3 open sets, ordered by inclusion.

### Step 2: maps of spaces give geometric morphisms

A continuous map $`g : X \to Y`$ gives two functors. The direct image reads F over $`g^{-1}(V)`$ as a section over V. The inverse image pulls a sheaf on Y back to X; its stalk at x is the stalk at $`g(x)`$.

The inverse image keeps finite limits because stalks are **filtered** colimits: any two neighbourhoods contain a third. Filtered colimits of sets commute with finite limits (Mac Lane and Moerdijk, Chapter VII, Section 1).

A point of X is a continuous map from the one-point space, whose sheaves are just $`\mathbf{Set}`$. Its geometric morphism is the stalk and the skyscraper. A point of a topos is the same thing for a topos with no space behind it.

### Step 3: every point is a tensor with a flat functor

Let p be any point of $`\mathbf{Sh}(\mathcal{C}, J)`$. The functor $`p^*`$ is a left adjoint, so it keeps all colimits. Every sheaf is a colimit of the basic sheaves, one for each object of $`\mathcal{C}`$. So $`p^*`$ is fixed by its values on them: a functor $`M : \mathcal{C} \to \mathbf{Set}`$. The Kan-extension formula then gives $`p^*(F) = F \otimes M`$.

Two conditions on M say when this is a point. Both are theorems, stated here from Mac Lane and Moerdijk, Chapter VII, Sections 5 to 7 (Diaconescu's theorem):

- $`F \otimes M`$ keeps finite limits exactly when M is **flat**: M is not empty; any two elements of M come from one common element over a smaller object; and when two arrows with the same ends send an element to the same place, that element comes from one lower down along an arrow on which the two already agree. On a poset, such as the open sets of a space, two arrows with the same ends are equal, so the third condition holds by itself.
- The point lives on sheaves, not just on presheaves, exactly when M **respects covers**: for every covering sieve of U, the images of its pieces fill $`M(U)`$.

So the points of a Grothendieck topos are the flat functors on the site that respect covers.

### Step 4: on a finite T0 space, these are the stalks

On a finite space the flat functors are easy to list. Each one is "one element over every open set containing a fixed open set c, none elsewhere". The cover rule then forces c to be some $`U_p`$, and $`F \otimes M`$ is then the stalk at p.

<details>
<summary>Detailed proof: points of the sheaves on a finite T0 space are its points</summary>

Let M be flat on the finite set of open sets, ordered by inclusion. Its elements, pairs (open set, element of M there), form a finite collection in which any two come from a common one lower down. A finite collection with that property has a least element $`(c, r)`$. Every element comes from it in exactly one way, so $`M(U)`$ has one element when $`c \subseteq U`$ and none otherwise.

Now apply the cover rule. Take U = c and any family of open sets whose union is c. Their images must fill $`M(c)`$, which has one element. So some member of the family contains c, and c is not a union of strictly smaller open sets. The empty set is the union of the empty family, so c is not empty.

Pick p in c. Then $`U_p \subseteq c`$, and c is the union of the $`U_q`$ for q in c. Since c is no union of smaller open sets, $`c = U_q`$ for some q. Conversely, each $`U_p`$ passes the cover rule: whatever covers it has a member containing p, and that member contains $`U_p`$. So the points of the topos are the distinct sets $`U_p`$.

Two points give the same $`U_p`$ exactly when they lie in the same open sets. T0 forbids that, so on a finite T0 space the points of the topos match the points of the space one for one.

</details>

The code checks this by brute force on three spaces. It lists every functor from the open sets to sets of at most 2 elements, keeps the flat ones, then those that respect covers. The survivors are compared with the functors $`M_p`$ built from the points of the space.

| Space | Functors listed | Flat | Respecting covers | Points of the space |
| --- | --- | --- | --- | --- |
| Sierpiński, {0, 1} | 47 | 3 | **2** | 2 |
| discrete {a, b} | 249 | 4 | **2** | 2 |
| indiscrete {a, b} | 11 | 2 | **1** | 2, with one functor between them |

On the discrete space the cover rule removes two flat functors. One reads off $`F(\{a, b\})`$, the global sections. The other reads off $`F(\varnothing)`$.

### Step 5: Lawvere–Tierney topologies and Giraud's theorem

Step 1 found the sheaf truth values as the fixed points of one map $`j : \Omega \to \Omega`$, sending a sieve to the sieve of open sets it covers. Any such map that keeps "true", gives the same result applied twice as once, and respects "and" is a **Lawvere–Tierney topology**.

Theorem, stated from Mac Lane and Moerdijk, Chapter V: on a presheaf topos, Grothendieck topologies and Lawvere–Tierney topologies match one for one. So "a rule for covers" and "a rule for true enough" are the same idea. The second works in any elementary topos ([Elementary toposes](02-elementary-toposes-and-intuitionistic-logic.md), Step 6).

**Giraud's theorem** (stated, Mac Lane and Moerdijk, Appendix) says which categories are Grothendieck toposes, without naming a site. A category is one exactly when:

- it has finite limits and all small colimits;
- sums are disjoint, and colimits are stable under pullback;
- every equivalence relation is the kernel of its quotient map;
- it has a set of objects that generates every other.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| open sets of the Sierpiński space | empty, "halted", "anything" | 3 |
| truth values over empty, {1}, {0, 1} | the open sets inside each | 1, 2, 3 |
| the same, as sieves before closing | all sieves on each | 2, 3, 4 |
| jobs sheaf | 3 jobs, 2 exit codes, deploy fails | 3 → 2 |
| subsheaves, and maps into $`\Omega`$ | listed separately | 15 and 15 |
| stalk at 0, still running | $`F(U_0) = F(\{0, 1\})`$ | **3** |
| stalk at 1, halted | $`F(U_1) = F(\{1\})`$ | **2** |
| stalks of $`F \times F`$ | 3 × 3 and 2 × 2 | 9 and 4 |
| adjunction at 0, A of size 2 | functions from 3 to 2, against sheaf maps | 8 = 8 |
| adjunction at 1, A of size 2 | functions from 2 to 2, against sheaf maps | 4 = 4 |
| points of the topos | flat functors respecting covers | **2** |

The topos of sheaves on the build server's space has exactly two points: one sees the 3 queued jobs, the other the 2 exit codes.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Presheaves, with no cover rule | 3 points, not 2 | the extra point reads data over the empty set |
| Indiscrete two-point space | 1 topos point, 2 space points | the space cannot tell its points apart (not T0) |
| Global sections $`F \mapsto F(\{a, b\})`$ as a point | the sheaf 1 + 1 goes to 4, not 1 + 1 = 2 | it keeps limits but not sums, so it has no right adjoint |
| Sum of the two stalks as a point | the one-point sheaf goes to 2, not 1 | it keeps sums but not the terminal object |

The sheaf 1 + 1 on the discrete space has 2 values at each point, so 4 matching pairs over {a} and {b}. The code prints all four rows.

---

## Code, from first principles, and it actually runs

The code stores a space as its list of open sets, and a sheaf or functor as element counts with tables of maps. It takes three independent roads. Road 1 lists every functor from the open sets to sets of at most 2 elements and keeps the flat ones that respect covers. Road 2 builds a functor from each point of the space and reads stalks off the smallest open set around each point. Road 3 computes stalks as $`F \otimes M`$ with a union-find gluing, and counts both sides of each point's adjunction. The truth values are counted twice too: as open sets, and as closed sieves.

### Python

```python
# Grothendieck toposes and geometric morphisms -- the check behind the card.
# Standard library only.  A space is (points, opens).  A functor or presheaf on
# the opens is (sizes, maps): sizes[i] elements over opens[i], numbered from 0.
# Road 1: points of the topos found by brute force over functors.  Road 2: the
# points of the space and their stalks.  Road 3: stalks as the Kan-extension
# formula F (x) M, and the adjunction counted on both sides.
from itertools import product

E, H, X = frozenset(), frozenset({1}), frozenset({0, 1})
SIER = ([0, 1], [E, H, X])         # 0 = still running, 1 = halted
DISC = (["a", "b"], [E, frozenset("a"), frozenset("b"), frozenset("ab")])
INDISC = (["a", "b"], [E, frozenset("ab")])

def sieves(opens, U):              # families of opens inside U, closed under shrinking
    ins = [V for V in opens if V <= U]
    fams = [frozenset(V for V, b in zip(ins, bits) if b) for bits in product([0, 1], repeat=len(ins))]
    return [S for S in fams if all(W in S for V in S for W in ins if W <= V)]

def covers(S, V):                  # the members of S inside V have union V
    return frozenset().union(*[W for W in S if W <= V]) == V

def closed(opens, U):              # sieves with j(S) = S, j(S) = the opens S covers
    return [S for S in sieves(opens, U) if S == frozenset(V for V in opens if V <= U and covers(S, V))]

def functors(opens, cap=2):        # every functor from the opens, by inclusion, to sets of size <= cap
    n = len(opens)
    pairs = [(i, j) for i in range(n) for j in range(n) if opens[i] < opens[j]]
    for sizes in product(range(cap + 1), repeat=n):
        for pick in product(*[product(range(sizes[j]), repeat=sizes[i]) for i, j in pairs]):
            mp = dict(zip(pairs, pick)) | {(i, i): tuple(range(sizes[i])) for i in range(n)}
            if all(mp[i, k][m] == mp[j, k][mp[i, j][m]] for i, j in pairs
                   for j2, k in pairs if j2 == j for m in range(sizes[i])):
                yield sizes, mp

def flat(opens, M):                # elements exist, and any two come from one element lower down
    s, mp = M
    els = [(i, m) for i in range(len(opens)) for m in range(s[i])]
    return bool(els) and all(any(opens[k] <= opens[i] and opens[k] <= opens[j] and mp[k, i][r] == m
                                 and mp[k, j][r] == q for k, r in els) for i, m in els for j, q in els)

def cover_ok(opens, M):            # each covering sieve's images fill M(U)
    s, mp = M
    ix = {V: i for i, V in enumerate(opens)}
    return all(len({mp[ix[V], k][m] for V in S for m in range(s[ix[V]])}) == s[k]
               for k, U in enumerate(opens) for S in sieves(opens, U) if covers(S, U))

def at_point(opens, p):            # M_p(V) = one element if p is in V, else none
    s = tuple(1 if p in V else 0 for V in opens)
    return s, {(i, j): (0,) * s[i] for i in range(len(opens)) for j in range(len(opens)) if opens[i] <= opens[j]}

def key(M):
    return M[0], tuple(sorted(M[1].items()))

def tensor(opens, F, M):           # F (x) M: triples (V, section, element), glued along inclusions
    (fs, res), (ms, mp) = F, M
    up = {}
    def find(x):
        while up.get(x, x) != x:
            x = up[x]
        return x
    for (i, j), g in mp.items():
        for a in range(fs[j]):
            for m in range(ms[i]):
                up[find((i, res[j, i][a], m))] = find((j, a, g[m]))
    return len({find((i, a, m)) for i in range(len(opens)) for a in range(fs[i]) for m in range(ms[i])})

def times(F, G):                   # product, open by open
    (fs, fr), (gs, gr) = F, G
    return tuple(a * b for a, b in zip(fs, gs)), {k: tuple(fr[k][x // gs[k[0]]] * gs[k[1]] + gr[k][x % gs[k[0]]]
                                                         for x in range(fs[k[0]] * gs[k[0]])) for k in fr}

def sheaf(now, later, f):          # a sheaf on Sierpinski: 1 over {}, `later` over {1}, `now` over {0,1}
    return (1, later, now), {(0, 0): (0,), (1, 1): tuple(range(later)), (2, 2): tuple(range(now)),
                             (1, 0): (0,) * later, (2, 0): (0,) * now, (2, 1): f}

def homs(A, B):                    # all functions from a set of size A to one of size B
    return list(product(range(B), repeat=A))

def sheaf_maps(F, G):              # (g now, h later) with G's restriction after g = h after F's
    (fs, fr), (gs, gr) = F, G
    return [(g, h) for g in homs(fs[2], gs[2]) for h in homs(fs[1], gs[1])
            if all(gr[2, 1][g[a]] == h[fr[2, 1][a]] for a in range(fs[2]))]

def yn(c):
    return "yes" if c else "no"

pts, opens = SIER
inside, cl = [sum(1 for V in opens if V <= U) for U in opens], [len(closed(opens, U)) for U in opens]
print("Sierpinski space: points 0 (still running), 1 (halted); opens {}, {1}, {0,1}")
print(f"truth values over {{}}, {{1}}, {{0,1}}: opens inside {inside}; closed sieves {cl}; "
      f"all sieves {[len(sieves(opens, U)) for U in opens]}")
JOBS, f = sheaf(3, 2, (0, 0, 1)), (0, 0, 1)       # compile, test, deploy now; pass, fail later
print("jobs sheaf: 3 jobs over {0,1}, 2 exit codes over {1}, restriction (0, 0, 1)")
subs = [(a, b) for a in range(8) for b in range(4) if all(b >> f[x] & 1 for x in range(3) if a >> x & 1)]
maps = [(g, h) for g in product([E, H, X], repeat=3) for h in product([E, H], repeat=2)
        if all(g[x] & H == h[f[x]] for x in range(3))]
chis = {(tuple(X if a >> x & 1 else (H if b >> f[x] & 1 else E) for x in range(3)),
         tuple(H if b >> y & 1 else E for y in range(2))) for a, b in subs}
print(f"subsheaves: {len(subs)}; natural maps into Omega: {len(maps)}; one map per subsheaf: {yn(chis == set(maps))}")
nbhd = [JOBS[0][opens.index(min((U for U in opens if p in U), key=len))] for p in pts]
print(f"stalks from the smallest open around each point: at 0 {nbhd[0]}, at 1 {nbhd[1]}")
rows, bad = {}, {}
for name, (P, O) in [("Sierpinski", SIER), ("discrete {a,b}", DISC), ("indiscrete {a,b}", INDISC)]:
    cands = list(functors(O))
    fl = [M for M in cands if flat(O, M)]
    ok, bad[name] = [M for M in fl if cover_ok(O, M)], [M for M in fl if not cover_ok(O, M)]
    space = {key(at_point(O, p)) for p in P}
    rows[name] = (len(fl), len(ok), len(P), len(space), {key(M) for M in ok} == space)
    print(f"{name}: functors {len(cands)}; flat {len(fl)}; flat and respecting covers {len(ok)}; "
          f"space points {len(P)}, giving {len(space)} distinct functors; same functors: {yn(rows[name][4])}")
cut = [M[0] for M in bad["discrete {a,b}"]]
print(f"discrete {{a,b}}, flat but breaking covers: sizes {cut}, the functors F -> F({{a,b}}) and F -> F({{}})")
pts_M = [at_point(opens, p) for p in pts]
tens = [tensor(opens, JOBS, M) for M in pts_M]
print(f"stalks as F (x) M_p, the Kan-extension formula: at 0 {tens[0]}, at 1 {tens[1]}")
sq = [tensor(opens, times(JOBS, JOBS), M) for M in pts_M]
print(f"products kept: F x F has {sq[0]} at 0 = 3 x 3 and {sq[1]} at 1 = 2 x 2")
skys = [sheaf(2, 1, (0, 0)), sheaf(2, 2, (0, 1))]           # p_* of a 2-element set, at 0 and at 1
adj = [(len(homs(tens[p], 2)), len(sheaf_maps(JOBS, skys[p]))) for p in pts]
for p in pts:
    print(f"adjunction at {p}: stalk to a 2-set {adj[p][0]}, sheaf maps into the skyscraper {adj[p][1]}")
print(f"mistake 1, presheaves with no cover rule: {rows['Sierpinski'][0]} points, not 2")
print(f"mistake 2, indiscrete space: topos points {rows['indiscrete {a,b}'][1]}, space points 2")
ZERO = {(i, 0): (0,) * n for i, n in [(1, 2), (2, 2), (3, 4)]}  # 1 + 1 on discrete {a,b}: 2 at a, 2 at b
TWO = (1, 2, 2, 4), ZERO | {(i, i): tuple(range(n)) for i, n in enumerate((1, 2, 2, 4))} | \
      {(3, 1): tuple(x // 2 for x in range(4)), (3, 2): tuple(x % 2 for x in range(4))}
glob = len([(s, t) for s in range(2) for t in range(2) if ZERO[1, 0][s] == ZERO[2, 0][t]])
gs = tensor(DISC[1], TWO, bad["discrete {a,b}"][0])
print(f"mistake 3, F -> F({{a,b}}) as a point: 1 + 1 has {glob} matching pairs, so it goes to {gs}, not 1 + 1 = 2")
both = ((0, 1, 2), {(0, 0): (), (1, 1): (0,), (2, 2): (0, 1), (0, 1): (), (0, 2): (), (1, 2): (1,)})
lump = tensor(opens, sheaf(1, 1, (0,)), both)
print(f"mistake 4, sum of the two stalks: the one-point sheaf goes to {lump}, not 1")
assert inside == cl == [1, 2, 3] and len(subs) == len(maps) == 15 and chis == set(maps)
assert rows["Sierpinski"][1:] == (2, 2, 2, True) and rows["discrete {a,b}"][1:] == (2, 2, 2, True)
assert rows["indiscrete {a,b}"][1] == 1 and rows["indiscrete {a,b}"][3] == 1 and rows["Sierpinski"][0] == 3
assert tens == nbhd == [3, 2] and sq == [9, 4] and all(a == b for a, b in adj)
assert cut == [(0, 0, 0, 1), (1, 1, 1, 1)] and gs == 4 and lump == 2
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
Sierpinski space: points 0 (still running), 1 (halted); opens {}, {1}, {0,1}
truth values over {}, {1}, {0,1}: opens inside [1, 2, 3]; closed sieves [1, 2, 3]; all sieves [2, 3, 4]
jobs sheaf: 3 jobs over {0,1}, 2 exit codes over {1}, restriction (0, 0, 1)
subsheaves: 15; natural maps into Omega: 15; one map per subsheaf: yes
stalks from the smallest open around each point: at 0 3, at 1 2
Sierpinski: functors 47; flat 3; flat and respecting covers 2; space points 2, giving 2 distinct functors; same functors: yes
discrete {a,b}: functors 249; flat 4; flat and respecting covers 2; space points 2, giving 2 distinct functors; same functors: yes
indiscrete {a,b}: functors 11; flat 2; flat and respecting covers 1; space points 2, giving 1 distinct functors; same functors: yes
discrete {a,b}, flat but breaking covers: sizes [(0, 0, 0, 1), (1, 1, 1, 1)], the functors F -> F({a,b}) and F -> F({})
stalks as F (x) M_p, the Kan-extension formula: at 0 3, at 1 2
products kept: F x F has 9 at 0 = 3 x 3 and 4 at 1 = 2 x 2
adjunction at 0: stalk to a 2-set 8, sheaf maps into the skyscraper 8
adjunction at 1: stalk to a 2-set 4, sheaf maps into the skyscraper 4
mistake 1, presheaves with no cover rule: 3 points, not 2
mistake 2, indiscrete space: topos points 1, space points 2
mistake 3, F -> F({a,b}) as a point: 1 + 1 has 4 matching pairs, so it goes to 4, not 1 + 1 = 2
mistake 4, sum of the two stalks: the one-point sheaf goes to 2, not 1
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Grothendieck toposes and geometric morphisms -- the same check as the Python, in Rust.
// No crates.  An open set is a bitmask of points.  A functor or presheaf on the opens is
// (sizes, maps): sizes[i] elements over opens[i], maps keyed by (from open, to open).
// Road 1: points of the topos by brute force over functors.  Road 2: the points of the
// space and their stalks.  Road 3: stalks as F (x) M, and the adjunction counted both ways.
use std::collections::{BTreeMap, BTreeSet, HashMap};
type Maps = BTreeMap<(usize, usize), Vec<usize>>;
type Fun = (Vec<usize>, Maps);
type Node = (usize, usize, usize);
const E: u8 = 0b00;
const H: u8 = 0b10; // {1}: point 1 is bit 1
const X: u8 = 0b11;

fn sub(v: u8, u: u8) -> bool { v & u == v }

fn sieves(opens: &[u8], u: u8) -> Vec<Vec<u8>> {      // opens inside u, closed under shrinking
    let ins: Vec<u8> = opens.iter().copied().filter(|&v| sub(v, u)).collect();
    (0..1u32 << ins.len()).map(|bits| (0..ins.len()).filter(|&k| bits >> k & 1 == 1).map(|k| ins[k]).collect::<Vec<u8>>())
        .filter(|s| s.iter().all(|&v| ins.iter().all(|&w| !sub(w, v) || s.contains(&w)))).collect()
}
fn covers(s: &[u8], v: u8) -> bool { s.iter().filter(|&&w| sub(w, v)).fold(0, |a, &w| a | w) == v }
fn closed(opens: &[u8], u: u8) -> usize {              // sieves with j(S) = S, j(S) = the opens S covers
    sieves(opens, u).iter().filter(|s| **s == opens.iter().copied().filter(|&v| sub(v, u) && covers(s, v)).collect::<Vec<u8>>()).count()
}
fn homs(a: usize, b: usize) -> Vec<Vec<usize>> {       // all functions from a set of size a to one of size b
    let mut out = vec![vec![]];
    for _ in 0..a { out = out.iter().flat_map(|g| (0..b).map(move |v| { let mut h = g.clone(); h.push(v); h })).collect() }
    out
}

fn functors(opens: &[u8], cap: usize) -> Vec<Fun> {    // every functor to sets of size <= cap
    let n = opens.len();
    let pairs: Vec<(usize, usize)> = (0..n).flat_map(|i| (0..n).map(move |j| (i, j)))
        .filter(|&(i, j)| opens[i] != opens[j] && sub(opens[i], opens[j])).collect();
    let mut out = Vec::new();
    for code in 0..(cap + 1).pow(n as u32) {
        let sizes: Vec<usize> = (0..n).rev().map(|k| code / (cap + 1).pow(k as u32) % (cap + 1)).collect();
        let choices: Vec<Vec<Vec<usize>>> = pairs.iter().map(|&(i, j)| homs(sizes[i], sizes[j])).collect();
        if choices.iter().any(|c| c.is_empty()) { continue }
        let mut idx = vec![0usize; pairs.len()];
        loop {
            let mut mp: Maps = pairs.iter().enumerate().map(|(p, &ij)| (ij, choices[p][idx[p]].clone())).collect();
            for i in 0..n { mp.insert((i, i), (0..sizes[i]).collect()); }
            if pairs.iter().all(|&(i, j)| pairs.iter().filter(|&&(j2, _)| j2 == j)
                .all(|&(_, k)| (0..sizes[i]).all(|m| mp[&(i, k)][m] == mp[&(j, k)][mp[&(i, j)][m]]))) { out.push((sizes.clone(), mp)) }
            let mut p = 0;
            while p < idx.len() { idx[p] += 1; if idx[p] < choices[p].len() { break } idx[p] = 0; p += 1 }
            if p == idx.len() { break }
        }
    }
    out
}
fn flat(opens: &[u8], m: &Fun) -> bool {               // elements exist, any two come from one lower down
    let (s, mp) = m;
    let els: Vec<(usize, usize)> = (0..opens.len()).flat_map(|i| (0..s[i]).map(move |x| (i, x))).collect();
    !els.is_empty() && els.iter().all(|&(i, a)| els.iter().all(|&(j, b)| els.iter().any(|&(k, r)|
        sub(opens[k], opens[i]) && sub(opens[k], opens[j]) && mp[&(k, i)][r] == a && mp[&(k, j)][r] == b)))
}
fn cover_ok(opens: &[u8], m: &Fun) -> bool {           // each covering sieve's images fill M(U)
    let (s, mp) = m;
    let ix = |v: u8| opens.iter().position(|&w| w == v).unwrap();
    opens.iter().enumerate().all(|(k, &u)| sieves(opens, u).iter().filter(|sv| covers(sv, u)).all(|sv|
        sv.iter().flat_map(|&v| (0..s[ix(v)]).map(move |x| mp[&(ix(v), k)][x])).collect::<BTreeSet<usize>>().len() == s[k]))
}
fn at_point(opens: &[u8], p: u8) -> Fun {              // M_p(V) = one element if p is in V, else none
    let s: Vec<usize> = opens.iter().map(|&v| (v >> p & 1) as usize).collect();
    let n = opens.len();
    let mp = (0..n).flat_map(|i| (0..n).map(move |j| (i, j))).filter(|&(i, j)| sub(opens[i], opens[j]))
        .map(|(i, j)| ((i, j), vec![0; s[i]])).collect();
    (s, mp)
}
fn find(up: &HashMap<Node, Node>, mut x: Node) -> Node {
    while let Some(&y) = up.get(&x) { if y == x { break } x = y }
    x
}

fn tensor(n: usize, f: &Fun, m: &Fun) -> usize {       // F (x) M: triples (V, section, element), glued along inclusions
    let ((fs, res), (ms, mp)) = (f, m);
    let mut up = HashMap::new();
    for (&(i, j), g) in mp.iter() { for a in 0..fs[j] { for x in 0..ms[i] {
        let (r1, r2) = (find(&up, (i, res[&(j, i)][a], x)), find(&up, (j, a, g[x])));
        if r1 != r2 { up.insert(r1, r2); }
    } } }
    (0..n).flat_map(|i| (0..fs[i]).flat_map(move |a| (0..ms[i]).map(move |x| (i, a, x))))
        .map(|t| find(&up, t)).collect::<BTreeSet<Node>>().len()
}
fn times(f: &Fun, g: &Fun) -> Fun {                    // product, open by open
    let ((fs, fr), (gs, gr)) = (f, g);
    (fs.iter().zip(gs).map(|(a, b)| a * b).collect(), fr.iter().map(|(&(a, b), v)| ((a, b), (0..fs[a] * gs[a])
        .map(|x| v[x / gs[a]] * gs[b] + gr[&(a, b)][x % gs[a]]).collect())).collect())
}
fn sheaf(now: usize, later: usize, f: &[usize]) -> Fun { // 1 over {}, `later` over {1}, `now` over {0,1}
    (vec![1, later, now], [((0, 0), vec![0]), ((1, 1), (0..later).collect()), ((2, 2), (0..now).collect()),
        ((1, 0), vec![0; later]), ((2, 0), vec![0; now]), ((2, 1), f.to_vec())].into_iter().collect())
}
fn sheaf_maps(f: &Fun, g: &Fun) -> usize {             // (g now, h later) commuting with restriction
    let ((fs, fr), (gs, gr)) = (f, g);
    homs(fs[2], gs[2]).iter().map(|gn| homs(fs[1], gs[1]).iter()
        .filter(|h| (0..fs[2]).all(|a| gr[&(2, 1)][gn[a]] == h[fr[&(2, 1)][a]])).count()).sum()
}
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn tup(v: &[usize]) -> String { format!("({})", v.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(", ")) }

fn main() {
    let opens = [E, H, X];
    let inside: Vec<usize> = opens.iter().map(|&u| opens.iter().filter(|&&v| sub(v, u)).count()).collect();
    let cl: Vec<usize> = opens.iter().map(|&u| closed(&opens, u)).collect();
    let all: Vec<usize> = opens.iter().map(|&u| sieves(&opens, u).len()).collect();
    println!("Sierpinski space: points 0 (still running), 1 (halted); opens {{}}, {{1}}, {{0,1}}");
    println!("truth values over {{}}, {{1}}, {{0,1}}: opens inside {:?}; closed sieves {:?}; all sieves {:?}", inside, cl, all);
    let f = [0usize, 0, 1];
    let jobs = sheaf(3, 2, &f);                                // compile, test, deploy now; pass, fail later
    println!("jobs sheaf: 3 jobs over {{0,1}}, 2 exit codes over {{1}}, restriction (0, 0, 1)");
    let subs: Vec<(usize, usize)> = (0..8).flat_map(|a| (0..4).map(move |b| (a, b)))
        .filter(|&(a, b)| (0..3).all(|x| a >> x & 1 == 0 || b >> f[x] & 1 == 1)).collect();
    let maps: BTreeSet<(Vec<u8>, Vec<u8>)> = homs(3, 3).iter().flat_map(|g| homs(2, 2).into_iter().map(move |h|
        (g.iter().map(|&k| [E, H, X][k]).collect::<Vec<u8>>(), h.iter().map(|&k| [E, H][k]).collect::<Vec<u8>>())))
        .filter(|(g, h)| (0..3).all(|x| g[x] & H == h[f[x]])).collect();
    let chis: BTreeSet<(Vec<u8>, Vec<u8>)> = subs.iter().map(|&(a, b)| (
        (0..3).map(|x| if a >> x & 1 == 1 { X } else if b >> f[x] & 1 == 1 { H } else { E }).collect(),
        (0..2).map(|y| if b >> y & 1 == 1 { H } else { E }).collect())).collect();
    println!("subsheaves: {}; natural maps into Omega: {}; one map per subsheaf: {}", subs.len(), maps.len(), yn(chis == maps));
    let nbhd: Vec<usize> = (0..2u8).map(|p| {
        let u = opens.iter().copied().filter(|&v| v >> p & 1 == 1).min_by_key(|v| v.count_ones()).unwrap();
        jobs.0[opens.iter().position(|&w| w == u).unwrap()]
    }).collect();
    println!("stalks from the smallest open around each point: at 0 {}, at 1 {}", nbhd[0], nbhd[1]);
    let spaces: [(&str, Vec<u8>); 3] = [("Sierpinski", vec![E, H, X]), ("discrete {a,b}", vec![0, 1, 2, 3]), ("indiscrete {a,b}", vec![0, 3])];
    let (mut rows, mut cut) = (Vec::new(), Vec::new());
    for (name, o) in spaces.iter() {
        let cands = functors(o, 2);
        let fl: Vec<&Fun> = cands.iter().filter(|m| flat(o, m)).collect();
        let ok: BTreeSet<Fun> = fl.iter().filter(|m| cover_ok(o, m)).map(|m| (*m).clone()).collect();
        if *name == "discrete {a,b}" { cut = fl.iter().filter(|m| !cover_ok(o, m)).map(|m| (*m).clone()).collect(); }
        let npts = o.iter().fold(0u8, |a, &v| a | v).count_ones() as u8;  // the points: the bits of the top open set
        let space: BTreeSet<Fun> = (0..npts).map(|p| at_point(o, p)).collect();
        let row = (fl.len(), ok.len(), npts as usize, space.len(), ok == space);
        println!("{}: functors {}; flat {}; flat and respecting covers {}; space points {}, giving {} distinct functors; same functors: {}",
                 name, cands.len(), row.0, row.1, row.2, row.3, yn(row.4));
        rows.push(row);
    }
    let cs: Vec<String> = cut.iter().map(|m: &Fun| tup(&m.0)).collect();
    println!("discrete {{a,b}}, flat but breaking covers: sizes [{}], the functors F -> F({{a,b}}) and F -> F({{}})", cs.join(", "));
    let pts_m: Vec<Fun> = (0..2u8).map(|p| at_point(&opens, p)).collect();
    let tens: Vec<usize> = pts_m.iter().map(|m| tensor(3, &jobs, m)).collect();
    println!("stalks as F (x) M_p, the Kan-extension formula: at 0 {}, at 1 {}", tens[0], tens[1]);
    let sq: Vec<usize> = pts_m.iter().map(|m| tensor(3, &times(&jobs, &jobs), m)).collect();
    println!("products kept: F x F has {} at 0 = 3 x 3 and {} at 1 = 2 x 2", sq[0], sq[1]);
    let skys = [sheaf(2, 1, &[0, 0]), sheaf(2, 2, &[0, 1])];   // p_* of a 2-element set, at 0 and at 1
    let adj: Vec<(usize, usize)> = (0..2).map(|p| (homs(tens[p], 2).len(), sheaf_maps(&jobs, &skys[p]))).collect();
    for p in 0..2 { println!("adjunction at {}: stalk to a 2-set {}, sheaf maps into the skyscraper {}", p, adj[p].0, adj[p].1) }
    println!("mistake 1, presheaves with no cover rule: {} points, not 2", rows[0].0);
    println!("mistake 2, indiscrete space: topos points {}, space points 2", rows[2].1);
    let mut two: Maps = BTreeMap::new();                       // 1 + 1 on discrete {a,b}: 2 at a, 2 at b
    for (i, n) in [(0usize, 1usize), (1, 2), (2, 2), (3, 4)] { two.insert((i, i), (0..n).collect()); two.insert((i, 0), vec![0; n]); }
    two.insert((3, 1), (0..4).map(|x| x / 2).collect()); two.insert((3, 2), (0..4).map(|x| x % 2).collect());
    let glob = (0..2).flat_map(|s| (0..2).map(move |t| (s, t))).filter(|&(s, t)| two[&(1, 0)][s] == two[&(2, 0)][t]).count();
    let gs = tensor(4, &(vec![1, 2, 2, 4], two), &cut[0]);
    println!("mistake 3, F -> F({{a,b}}) as a point: 1 + 1 has {} matching pairs, so it goes to {}, not 1 + 1 = 2", glob, gs);
    let both: Maps = [((0, 0), vec![]), ((1, 1), vec![0]), ((2, 2), vec![0, 1]), ((0, 1), vec![]), ((0, 2), vec![]), ((1, 2), vec![1])]
        .into_iter().collect();
    let lump = tensor(3, &sheaf(1, 1, &[0]), &(vec![0, 1, 2], both));
    println!("mistake 4, sum of the two stalks: the one-point sheaf goes to {}, not 1", lump);
    assert!(inside == vec![1, 2, 3] && cl == inside && subs.len() == 15 && maps.len() == 15 && chis == maps);
    assert!(rows[0].1 == 2 && rows[0].4 && rows[1].1 == 2 && rows[1].4);
    assert!(rows[2].1 == 1 && rows[2].3 == 1 && rows[0].0 == 3);
    assert!(tens == vec![3, 2] && nbhd == tens && sq == vec![9, 4] && adj.iter().all(|&(a, b)| a == b));
    assert!(cs == vec!["(0, 0, 0, 1)", "(1, 1, 1, 1)"] && gs == 4 && lump == 2);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
Sierpinski space: points 0 (still running), 1 (halted); opens {}, {1}, {0,1}
truth values over {}, {1}, {0,1}: opens inside [1, 2, 3]; closed sieves [1, 2, 3]; all sieves [2, 3, 4]
jobs sheaf: 3 jobs over {0,1}, 2 exit codes over {1}, restriction (0, 0, 1)
subsheaves: 15; natural maps into Omega: 15; one map per subsheaf: yes
stalks from the smallest open around each point: at 0 3, at 1 2
Sierpinski: functors 47; flat 3; flat and respecting covers 2; space points 2, giving 2 distinct functors; same functors: yes
discrete {a,b}: functors 249; flat 4; flat and respecting covers 2; space points 2, giving 2 distinct functors; same functors: yes
indiscrete {a,b}: functors 11; flat 2; flat and respecting covers 1; space points 2, giving 1 distinct functors; same functors: yes
discrete {a,b}, flat but breaking covers: sizes [(0, 0, 0, 1), (1, 1, 1, 1)], the functors F -> F({a,b}) and F -> F({})
stalks as F (x) M_p, the Kan-extension formula: at 0 3, at 1 2
products kept: F x F has 9 at 0 = 3 x 3 and 4 at 1 = 2 x 2
adjunction at 0: stalk to a 2-set 8, sheaf maps into the skyscraper 8
adjunction at 1: stalk to a 2-set 4, sheaf maps into the skyscraper 4
mistake 1, presheaves with no cover rule: 3 points, not 2
mistake 2, indiscrete space: topos points 1, space points 2
mistake 3, F -> F({a,b}) as a point: 1 + 1 has 4 matching pairs, so it goes to 4, not 1 + 1 = 2
mistake 4, sum of the two stalks: the one-point sheaf goes to 2, not 1
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves the card's three theorems for every small site and every space, not just the Sierpiński space, and checks the worked numbers.

- The sheaves on any small site form an elementary topos. They have finite limits, exponentials and a sheaf $`\Omega`$ of truth values.
- At any point p of any space, the stalk is the left half of a geometric morphism. It has a right adjoint and keeps finite limits.
- Suppose p has a smallest open set $`U_p`$. Then the stalk of every sheaf F at p is $`F(U_p)`$.
- Take a finite space that tells its points apart (T0). Then each flat functor on its open sets that respects covers matches the stalk at exactly one point.
- The jobs sheaf has 15 subsheaves. Functions from the stalks 3 and 2 into a set of 2 number 8 and 4.

The search over functors, the 15 maps into $`\Omega`$, each skyscraper's side of the adjunction and the four mistakes are left to Python and Rust.

```lean
-- Grothendieck toposes: sheaves on a small site form an elementary topos, each stalk is the inverse image of a geometric morphism and equals the sections over the smallest open set, and the points of the sheaf topos on a finite T0 space are exactly the points of the space.
import Mathlib.Topology.Sheaves.Points
import Mathlib.CategoryTheory.Topos.Sheaf
import Mathlib.CategoryTheory.Sites.CartesianClosed
import Mathlib.CategoryTheory.Sites.Point.Skyscraper
import Mathlib.CategoryTheory.Sites.Point.Category
import Mathlib.CategoryTheory.Monoidal.Closed.FunctorToTypes
import Mathlib.CategoryTheory.Monoidal.Closed.Types

universe u

open CategoryTheory Limits Opposite TopologicalSpace GrothendieckTopology

/-- On a finite space that tells its points apart (T0), the points of the topos of sheaves
are exactly the points of the space: every point of the site of open sets (a flat functor
on the open sets that respects covers) is isomorphic to the stalk point of exactly one
point `x` of the space. -/
theorem points_of_sheaf_topos_on_finite_T0_space_are_its_points
    {X : Type u} [TopologicalSpace X] [Finite X] [T0Space X]
    (Φ : Point.{u} (Opens.grothendieckTopology X)) :
    ∃! x : X, Nonempty (Φ ≅ Opens.pointGrothendieckTopology x) := by
  -- `P V` : the fiber of `Φ` over `V` is inhabited
  let P : Opens X → Prop := fun V => Nonempty (Φ.fiber.obj V)
  have hmono : ∀ V W : Opens X, V ≤ W → P V → P W :=
    fun V W h ⟨a⟩ => ⟨Φ.fiber.map (homOfLE h) a⟩
  have hinf : ∀ V W : Opens X, P V → P W → P (V ⊓ W) := by
    rintro V W ⟨a⟩ ⟨b⟩
    let a' := Functor.elementsMk _ V a
    let b' := Functor.elementsMk _ W b
    exact hmono (IsCofiltered.min a' b').obj _
      (le_inf (leOfHom (IsCofiltered.minToLeft a' b').hom)
        (leOfHom (IsCofiltered.minToRight a' b').hom)) ⟨(IsCofiltered.min a' b').val⟩
  have htop : P ⊤ := by
    obtain ⟨e⟩ := IsCofiltered.nonempty (C := Φ.fiber.Elements)
    exact hmono e.obj ⊤ le_top ⟨e.val⟩
  obtain ⟨U₀, hU₀, hmin⟩ := WellFounded.has_min wellFounded_lt {V | P V} ⟨⊤, htop⟩
  have hle : ∀ V, P V → U₀ ≤ V := by
    intro V hV
    have h1 : P (U₀ ⊓ V) := hinf _ _ hU₀ hV
    have h2 : ¬ U₀ ⊓ V < U₀ := hmin _ h1
    have h3 : U₀ ⊓ V = U₀ := by
      by_contra h
      exact h2 (lt_of_le_of_ne inf_le_left h)
    rw [← h3]; exact inf_le_right
  -- a point whose smallest neighbourhood is `U₀`
  have hy : ∃ y ∈ U₀, ∀ V : Opens X, y ∈ V → U₀ ≤ V := by
    by_contra hne
    push Not at hne
    let R : Sieve U₀ :=
      { arrows := fun W _ => ¬ U₀ ≤ W
        downward_closed := fun {W W'} _ hf g h => hf (h.trans (leOfHom g)) }
    have hR : R ∈ Opens.grothendieckTopology X U₀ := by
      intro y hyU
      obtain ⟨V, hyV, hV⟩ := hne y hyU
      exact ⟨V ⊓ U₀, homOfLE inf_le_right,
        fun h => hV (h.trans inf_le_left), ⟨hyV, hyU⟩⟩
    obtain ⟨a⟩ := hU₀
    obtain ⟨W, f, hf, b, -⟩ := Φ.jointly_surjective R hR a
    exact hf (hle W ⟨b⟩)
  obtain ⟨y, hyU, hyV⟩ := hy
  have hP : ∀ V, P V ↔ y ∈ V := fun V =>
    ⟨fun h => hle V h hyU, fun h => hmono _ _ (hyV V h) hU₀⟩
  let e : Φ ≅ Opens.pointGrothendieckTopology y :=
    { hom := ⟨{ app := fun V => ↾fun h => Classical.choice ((hP V).2 h.down.down),
                naturality := fun _ _ _ => by ext; subsingleton }⟩
      inv := ⟨{ app := fun V => ↾fun a => ⟨⟨(hP V).1 ⟨a⟩⟩⟩,
                naturality := fun _ _ _ => by ext; subsingleton }⟩
      hom_inv_id := Subsingleton.elim _ _
      inv_hom_id := Subsingleton.elim _ _ }
  refine ⟨y, ⟨e⟩, fun y' ⟨e'⟩ => ?_⟩
  let g : Opens.pointGrothendieckTopology y ≅ Opens.pointGrothendieckTopology y' := e.symm ≪≫ e'
  exact ((Opens.pointGrothendieckTopologyHomEquiv g.inv).antisymm
    (Opens.pointGrothendieckTopologyHomEquiv g.hom)).eq

/-- The sheaves of sets on a small site form an elementary topos: they have finite limits,
exponentials (the category is cartesian closed) and a subobject classifier. -/
theorem sheaves_on_small_site_form_elementary_topos
    {C : Type u} [SmallCategory C] (J : GrothendieckTopology C) :
    HasFiniteLimits (Sheaf J (Type u)) ∧
      Nonempty (MonoidalClosed (Sheaf J (Type u))) ∧
      HasSubobjectClassifier (Sheaf J (Type u)) := by
  exact ⟨inferInstance, ⟨inferInstance⟩, inferInstance⟩

/-- For a point `x` of a space, the stalk functor at `x` is the inverse image of a geometric
morphism from plain sets: it has a right adjoint (the skyscraper) and keeps finite limits.
When `x` has a smallest open neighbourhood `U`, the stalk of every sheaf `F` at `x` is
just `F(U)`. -/
theorem stalk_is_geometric_morphism_and_equals_sections_on_smallest_open
    {X : Type u} [TopologicalSpace X] (x : X) (U : Opens X) (hxU : x ∈ U)
    (hU : ∀ V : Opens X, x ∈ V → U ≤ V) :
    (Opens.pointGrothendieckTopology x).sheafFiber
        (A := Type u).IsLeftAdjoint ∧
      PreservesFiniteLimits ((Opens.pointGrothendieckTopology x).sheafFiber (A := Type u)) ∧
      ∀ F : Sheaf (Opens.grothendieckTopology X) (Type u),
        Nonempty ((Opens.pointGrothendieckTopology x).sheafFiber.obj F ≅ F.obj.obj (op U)) := by
  refine ⟨inferInstance, inferInstance, fun F => ?_⟩
  let e0 : (Opens.pointGrothendieckTopology x).fiber.Elements :=
    Functor.elementsMk _ U ⟨⟨hxU⟩⟩
  have hI : IsInitial e0 := by
    refine @IsInitial.ofUnique _ _ _ (fun y => ⟨⟨Functor.Elements.homMk (homOfLE
      (hU _ y.val.down.down)) (Subsingleton.elim _ _)⟩, fun a => ?_⟩)
    ext
    exact Subsingleton.elim _ _
  exact ⟨colimit.isoColimitCocone ⟨_, colimitOfDiagramTerminal hI.op
    ((Functor.Elements.π _).op ⋙ F.obj)⟩⟩

-- The jobs sheaf: 3 jobs over {0, 1}, 2 exit codes over {1}, deploy restricts to fail.
-- Its subsheaves (a set of jobs and a set of exit codes, closed under restriction): 15.
example : ((Finset.univ : Finset (Finset (Fin 3) × Finset (Fin 2))).filter
    (fun p => ∀ j ∈ p.1, (![0, 0, 1] : Fin 3 → Fin 2) j ∈ p.2)).card = 15 := by decide

-- Stalks of F × F: 3 × 3 at point 0 and 2 × 2 at point 1.
example : 3 * 3 = 9 ∧ 2 * 2 = 4 := by norm_num

-- The adjunction with A of size 2: functions from the stalk 3 into 2, and from the stalk 2 into 2.
example : Fintype.card (Fin 3 → Fin 2) = 8 := by decide
example : Fintype.card (Fin 2 → Fin 2) = 4 := by decide

#print axioms points_of_sheaf_topos_on_finite_T0_space_are_its_points
#print axioms sheaves_on_small_site_form_elementary_topos
#print axioms stalk_is_geometric_morphism_and_equals_sections_on_smallest_open
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'points_of_sheaf_topos_on_finite_T0_space_are_its_points' depends on axioms: [propext, Classical.choice, Quot.sound]
'sheaves_on_small_site_form_elementary_topos' depends on axioms: [propext, Classical.choice, Quot.sound]
'stalk_is_geometric_morphism_and_equals_sections_on_smallest_open' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> Guess first, then run it. The asserts are pinned to the card's numbers, so the last two experiments stop the program.
> - **Bigger sets.** Change `cap=2` to `cap=3` in `functors`. Guess first: do new points appear? No. The Sierpiński space now has 1,678 functors, still 3 flat and 2 points; the discrete space has 74,112, still 2 points.
> - **Every job passes.** Change the restriction `(0, 0, 1)` to `(0, 0, 0)` on the line defining `JOBS, f`. Guess first: more or fewer subsheaves? More: 18 subsheaves and 18 maps into $`\Omega`$, still matched one for one. The first assert stops it.
> - **Split the indiscrete space.** Give `INDISC` the open sets `[E, frozenset("a"), frozenset("ab")]`. Guess first: how many points now? It is a Sierpiński space again: 47 functors, 3 flat, 2 points, matching its 2 points. The third assert stops it.

---

## The usual mistake

> [!warning]
> **Taking the global sections as a point.** "Look at everything at once", $`F \mapsto F(X)`$, keeps finite limits, so it feels like a way of looking. But it does not keep sums. On the discrete space {a, b} the sheaf 1 + 1 has 4 global sections, not 1 + 1 = 2, so it has no right adjoint. The search finds it flat but breaking the cover {a}, {b}.
>
> - **Any left adjoint will do.** Adding the two stalks keeps every colimit, but it sends the one-point sheaf to 2. A point's left half must keep finite limits too.
> - **Forgetting the empty cover.** Presheaves on the Sierpiński space's three open sets have 3 points; the third reads data over the empty set. Sheaves have 2.
> - **Counting points of the space, not of the topos.** On the indiscrete two-point space both points have the same stalks, so the topos has 1 point, not 2.
> - **Stalk as the data over a point.** In the Sierpiński space {0} is not open. The stalk at 0 is the data over its smallest open set, {0, 1}: 3 jobs.

---

## Where you meet it in real life

- **Program semantics.** The Sierpiński space is the space of one semidecidable answer: "halted" can be confirmed, "runs forever" cannot. Continuous maps from a space into it are exactly its open sets, which is how domain theory models observable properties of programs.
- **Algebraic geometry.** Grothendieck built toposes for the étale site of a scheme, where covers are étale maps (maps that look locally like an isomorphism), not open sets. Its points are geometric points, and its cohomology drove Deligne's proof of the Weil conjectures. Giraud's theorem first appeared in the same seminar, SGA 4.
- **Logic as geometry.** Each geometric theory (axioms built from "and", "or" and "there exists") has a classifying topos, whose points are the theory's models. The sheaves on the Sierpiński space classify a single proposition: its two points are the two models, "false" and "true".

> **Say it back**
> A Grothendieck topos is the category of sheaves on a small site, and it is an elementary topos: limits and exponentials come from presheaves, and the closed sieves give its truth values. A geometric morphism is an adjoint pair whose left half keeps finite limits. A point is a geometric morphism from plain sets, and its left half is a tensor with a flat functor that respects covers. On a finite space that tells its points apart, these are exactly the stalks at its points. For the build server's Sierpiński space there are two: 3 jobs while running, 2 exit codes once halted.

---

## What this builds on

- [Sheaves on a site](04-sheaves-on-a-site-and-sheafification.md): the gluing rule, and sheafification as a left adjoint that keeps finite limits.
- [Elementary toposes](02-elementary-toposes-and-intuitionistic-logic.md): the axioms checked here, the two-stage topos that sheaves on the Sierpiński space reproduce, and Lawvere–Tierney topologies.
- [Adjunctions](../07-Category%20Theory%20in%20Outline/06-adjunctions.md): the left and right halves of a geometric morphism, and why a left adjoint keeps colimits.
- [Kan extensions](../07-Category%20Theory%20in%20Outline/12-kan-extensions.md): the colimit formula that writes every point as $`F \otimes M`$.
- [Decidable and semidecidable](../02-Computability%20and%20Logic/01-decidable-and-semidecidable-sets.md): why "halted" is observable and "runs forever" is not.

## Where this goes next

- [Descent and stacks](06-descent-and-stacks.md): the next card. It glues objects, not sections, along a cover, where the gluing must agree on triple overlaps.
- [Simplicial sets](07-simplicial-sets-and-nerves.md): another presheaf topos, on the category of simplices, which carries homotopy theory.

This card leaves open what to do when the data over a cover agree only up to an isomorphism, as line bundles on a circle do: the question descent answers.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Mac Lane, Saunders, and Ieke Moerdijk. *Sheaves in Geometry and Logic: A First Introduction to Topos Theory*. Springer, Universitext, 1992. [doi:10.1007/978-1-4612-0927-0](https://doi.org/10.1007/978-1-4612-0927-0). Chapter III: sheaves on a site form a topos; Chapter V: Lawvere–Tierney topologies; Chapter VII: geometric morphisms, points and flat functors; Appendix: Giraud's theorem.
- Johnstone, Peter T. *Sketches of an Elephant: A Topos Theory Compendium*, Volume 1. Oxford University Press, Oxford Logic Guides 43, 2002. [doi:10.1093/oso/9780198534259.001.0001](https://doi.org/10.1093/oso/9780198534259.001.0001). Part A4, "Geometric Morphisms – Basic Theory": geometric morphisms in full generality.
- Artin, Michael, Alexander Grothendieck, and Jean-Louis Verdier. *Théorie des topos et cohomologie étale des schémas* (SGA 4), Tome 1. Springer, Lecture Notes in Mathematics 269, 1972. [doi:10.1007/BFb0081551](https://doi.org/10.1007/BFb0081551). Where Grothendieck toposes, their points and Giraud's theorem first appeared.

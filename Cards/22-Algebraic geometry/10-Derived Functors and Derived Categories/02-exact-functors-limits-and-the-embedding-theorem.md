# Exact functors: which constructions keep exact sequences, why left adjoints keep cokernels, and the embedding that licenses diagram chases

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Derived Functors and Derived Categories](../README.md#s10) → Exact functors

---

## General Overview

Work on clocks with 3, 9, 27, 81, … hours. On each clock, ask which hour doubles to 1. On the 3-hour clock it is 2, since 2 × 2 = 4 reads 1. On the 9-hour clock it is 5, on the 27-hour clock 14, then 41 on the 81-hour clock. Each answer reduces to the one before: 41 on the 27-hour clock reads 14.

Every clock has an answer, yet no whole number answers them all. A whole number N with 2N reading 1 on every clock would make 2N − 1 divisible by every power of 3, so 2N − 1 = 0. The list 2, 5, 14, 41, … is a genuine number of a larger kind: the **3-adic number** 1/2 ([The p-adic numbers](../../21-Algebraic%20and%20analytic%20number%20theory/06-Algebraic%20Numbers/10-p-adic-numbers-and-hensels-lemma.md)).

That gap is a failure of exactness. Each clock sits in an exact row: the multiples of $`3^n`$ go into the whole numbers, which go onto the $`3^n`$-hour clock. The **inverse limit** of the rows collects, at each place, the lists with one entry per level that agree when reduced. It keeps the left end exact and breaks the right end. "Onto" does not survive: the whole numbers miss 1/2.

A construction that turns objects into objects and maps into maps is a **functor**. This card sorts functors by which end of an exact row they keep. It proves the rule behind the sorting. A functor with a partner on its right (it is then a **left adjoint**) keeps cokernels, so tensoring keeps the right end. A partner on the left keeps kernels, so limits and Hom keep the left end. Then it states the Freyd–Mitchell theorem, which says when chasing elements round a diagram is a valid proof outside modules.

**A functor is left exact, right exact or exact by which ends of a short exact sequence it keeps; left adjoints keep cokernels and right adjoints keep kernels, so tensoring is right exact while Hom and inverse limits are left exact, with lim¹ measuring the limit's loss; and by Freyd–Mitchell, a diagram lemma proved by chasing elements in modules holds in every abelian category.**

**What kind of fact this is:** left, right and exact are definitions. The adjoint rule and the six-term lim¹ sequence are theorems, proved on this card in Why it works. The exactness of directed limits is a theorem whose key reason, finiteness, is given there. The Freyd–Mitchell embedding theorem is stated with its key steps and a named source.

### The picture: three levels of the tower, and the limit

```mermaid
flowchart RL
    L3["level 3: 0 → 27Z → Z → Z/27 → 0<br/>1/2 is 14"] -->|"forget the top digit"| L2["level 2: 0 → 9Z → Z → Z/9 → 0<br/>1/2 is 5"]
    L2 -->|"forget the top digit"| L1["level 1: 0 → 3Z → Z → Z/3 → 0<br/>1/2 is 2"]
    LIM["the limit: 0 → 0 → Z → Z₃<br/>1/2 = (2, 5, 14, 41, …): no integer above it"] -.->|"read off level n"| L3
```

Every level is exact. The limit row is exact at its first three places and not onto at the end.

---

## The formula

Words first, one sentence each, using the 3-adic rows as the running example.

- An **abelian category** is a setting like modules, where arrows add, every arrow has a kernel and a cokernel, and exact rows make sense ([Abelian categories](01-abelian-categories.md)). A **category** in general is objects with arrows between them that compose.
- A **functor** F sends objects to objects and arrows to arrows, keeping composition and identity arrows. It is **additive** when $`F(f + g) = F(f) + F(g)`$.
- $`\mathrm{Hom}(X, Y)`$ is the set of arrows from X to Y.
- F is a **left adjoint** of G, and G a **right adjoint** of F, when arrows $`FX \to Y`$ match arrows $`X \to GY`$ one for one, and the matching respects composing with other arrows.
- A **universal property** defines an object by the arrows into or out of it. The cokernel of $`f\colon A \to B`$ is defined this way: an arrow out of $`\mathrm{coker}\, f`$ is the same as an arrow out of B that kills f.

Take a short exact sequence $`0 \to A \xrightarrow{f} B \xrightarrow{g} C \to 0`$: f one-to-one, g onto, and the image of f equal to the kernel of g ([Exact sequences of modules](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/01-exact-sequences-and-the-snake-lemma.md)). Apply an additive functor F to every object and arrow:

```math
0 \to FA \xrightarrow{Ff} FB \xrightarrow{Fg} FC \to 0
```

**Read it aloud:** apply F to the row and ask which of its three places stay exact.

| F is called | Exact for every short exact sequence at | Keeps |
| --- | --- | --- |
| left exact | FA and FB | kernels |
| right exact | FB and FC | cokernels |
| exact | all three | both |

The adjoint rule, with "for all Y" meaning one matching for every object Y:

```math
\mathrm{Hom}(FX, Y) \cong \mathrm{Hom}(X, GY) \ \text{for all } X, Y \implies F(\mathrm{coker}\, f) \cong \mathrm{coker}(Ff) \ \text{and} \ G(\ker h) \cong \ker(Gh)
```

**Read it aloud:** a functor with a right adjoint keeps cokernels, and a functor with a left adjoint keeps kernels.

Inverse limits. A **tower** is a list $`A_1 \leftarrow A_2 \leftarrow A_3 \leftarrow \cdots`$ with **transition maps** $`t\colon A_{n+1} \to A_n`$. Its **inverse limit** $`\varprojlim A_n`$ is the set of compatible lists $`(a_1, a_2, \dots)`$ with $`t(a_{n+1}) = a_n`$. For a short exact sequence of towers $`0 \to A_n \to B_n \to C_n \to 0`$:

```math
0 \to \varprojlim A_n \to \varprojlim B_n \to \varprojlim C_n \xrightarrow{\;\delta\;} \varprojlim{}^1 A_n \to \varprojlim{}^1 B_n \to \varprojlim{}^1 C_n \to 0
```

**Read it aloud:** the limit keeps the left end exact, and what it loses on the right lands in a correction group called lim¹.

Here $`\varprojlim^1 A_n`$ is the cokernel of the difference map $`\Delta(a_1, a_2, \dots) = (a_1 - t(a_2),\ a_2 - t(a_3),\ \dots)`$ on the product of all the $`A_n`$, and the limit itself is the kernel of $`\Delta`$. On the 3-adic tower the row reads

```math
0 \to 0 \to \mathbb{Z} \to \mathbb{Z}_3 \to \mathbb{Z}_3/\mathbb{Z} \to 0
```

Direct limits go the other way: a list $`A_1 \to A_2 \to \cdots`$, with every element living at some finite stage. Their limit $`\varinjlim`$ is exact.

The **Freyd–Mitchell embedding theorem**: for every **small** abelian category $`\mathcal{A}`$ (its objects form a set), there is a ring R and a functor from $`\mathcal{A}`$ to modules over R that is **exact**, and **fully faithful**: it matches arrows in $`\mathcal{A}`$ one for one with module maps between the images.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`A, B, C`$; $`f, g`$, $`h`$ | objects of a short exact sequence; its maps; any arrow | $`3^n\mathbb{Z}`$, $`\mathbb{Z}`$, $`\mathbb{Z}/3^n`$; inclusion and reduction | — |
| $`F`$, $`G`$ | functors; F a left adjoint of G | F = tensor with Z/6, G = Hom(Z/6, −) | — |
| $`\mathrm{Hom}(X, Y)`$ | the arrows from X to Y | Hom(Z/6, Z/4) has 2 | — |
| $`\ker`$, $`\mathrm{coker}`$ | what a map kills; what it misses | coker of times 4 on Z is Z/4 | — |
| $`n`$; $`A_n, B_n, C_n`$; $`t`$ | the level; the towers; the transition map | n = 1 to 8; reduce mod $`3^n`$ | a higher n pins 1/2 more finely |
| $`\varprojlim`$, $`\varprojlim^1`$, $`\Delta`$, $`\delta`$ | inverse limit; its correction group; the difference map; the connecting map | 0, Z, Z₃; lim¹ of $`3^n\mathbb{Z}`$ is Z₃/Z | — |
| $`\varinjlim`$ | direct limit | Z, Z[1/3], Z[1/3]/Z | — |
| $`\mathbb{Z}_3`$; $`x_n`$ | the 3-adic integers; the residue of 1/2 mod $`3^n`$ | 2, 5, 14, 41, … | — |
| $`M`$, $`\otimes`$ | the module tensored in; tensor product | M = Z/6 | — |
| $`R`$, $`\mathcal{A}`$ | the ring; a small abelian category | modules over R | — |
| $`N`$; $`c`$ | a whole number tested against 1/2; the size of a test clock Z/c | 41 fails mod 243; c = 1 to 12 | a larger N agrees longer |
| $`X, Y, P, Q, E`$; $`\varphi, u, v, w, k`$ | objects in the proofs and folds; arrows in the Yoneda fold | Y = Z/c in the checks | — |

### When it holds

- **The functor is additive.** Exactness talks about zero arrows and sums. A functor that sends every group to Z and every arrow to the identity is not additive: it turns the exact row 0 → 0 → 0 into Z → Z → Z with identity maps, which is not exact in the middle.
- **The adjunction is real.** The matching must hold for every X and Y, compatibly. Hom(Z/6, −) has a left adjoint, not a right one, and it fails to keep the cokernel of times 4: 1 element against 2.
- **Inverse limits need a correction, unless the left tower's maps are onto.** When every transition map of the left tower $`A_n`$ is onto (the **Mittag-Leffler** case, simplest form), $`\varprojlim^1 A_n`$ is 0 and the limit row is exact. For $`A_n = 3^n\mathbb{Z}`$ the maps are not onto, and here lim¹ is Z₃/Z (Step 4).
- **Direct limits must be directed.** Any two stages must map to a common later stage. A general colimit (a limit built from arrows going out, such as a cokernel) is a left adjoint, so it is right exact and no more.
- **Freyd–Mitchell needs a small category and finite diagrams.** The embedding keeps finite kernels, cokernels and sums. It promises nothing about infinite products or limits, and it does not make the embedded module's elements into elements of the original objects.

---

## Why it works

### Step 0: exactness is a statement about kernels and cokernels

A row $`A \xrightarrow{f} B \to C \to 0`$ is exact exactly when C is the cokernel of f. A row $`0 \to A \to B \xrightarrow{g} C`$ is exact exactly when A is the kernel of g.

So "right exact" means "keeps cokernels", and "left exact" means "keeps kernels". Kernels and cokernels are defined by arrows, so a functor that matches up arrows, as an adjoint does, can keep them (Step 1).

### Step 1: a left adjoint keeps cokernels

Fix $`f\colon A \to B`$ and a left adjoint F of G. Count arrows out of $`F(\mathrm{coker}\, f)`$ into any Y:

1. Arrows $`F(\mathrm{coker}\, f) \to Y`$ match arrows $`\mathrm{coker}\, f \to GY`$, by the adjunction.
2. Those match arrows $`B \to GY`$ that kill f, by the universal property of the cokernel.
3. Those match arrows $`FB \to Y`$ that kill Ff, by the adjunction again, which respects composing with f.
4. Those match arrows $`\mathrm{coker}(Ff) \to Y`$, by the universal property once more.

So the two objects have the same arrows out, into every Y, compatibly. An object is fixed by its arrows out (the **Yoneda** principle), so $`F(\mathrm{coker}\, f) \cong \mathrm{coker}(Ff)`$. Turning every arrow round proves that a right adjoint keeps kernels.

<details>
<summary>Detailed proof: why the same arrows out means the same object</summary>

Suppose $`\varphi_Y\colon \mathrm{Hom}(P, Y) \to \mathrm{Hom}(Q, Y)`$ is a matching for every Y, compatible with composing: $`\varphi_{Y'}(k \circ u) = k \circ \varphi_Y(u)`$ for every $`k\colon Y \to Y'`$.

Put $`Y = P`$ and $`u = \mathrm{id}_P`$, and call $`v = \varphi_P(\mathrm{id}_P)\colon Q \to P`$. Compatibility gives $`\varphi_Y(u) = u \circ v`$ for every u. In the same way the inverse matching is $`w \mapsto w \circ v'`$ for some $`v'\colon P \to Q`$.

Then $`\mathrm{id}_P = \varphi^{-1}(\varphi(\mathrm{id}_P)) = v \circ v'`$, and in the same way $`v' \circ v = \mathrm{id}_Q`$. So v is an isomorphism.

</details>

The checks run Step 1 on f = times 4 on Z, with F = tensoring with Z/6. The cokernel of f is Z/4. Tensoring f with Z/6 gives times 4 on Z/6, whose image is {0, 2, 4}, so $`\mathrm{coker}(Ff)`$ has 2 elements. For each clock Z/c with c = 1 to 12, they count both sides: arrows from Z into Hom(Z/6, Z/c) that kill 4, and arrows from $`\mathrm{coker}(Ff)`$ into Z/c. Both lists read 1, 2, 1, 2, …: the same object, Z/2.

### Step 2: tensoring is right exact; Hom and inverse limits are left exact

Three adjunctions do the sorting.

- **Tensoring is a left adjoint.** An arrow $`A \otimes M \to Y`$ is a rule on pairs, linear in each slot ([Tensor products](../../03-Algebra/11-Duals%2C%20Quotients%20and%20Tensors/03-tensor-products.md)). Fixing the first slot turns it into an arrow $`A \to \mathrm{Hom}(M, Y)`$. So $`- \otimes M`$ is left adjoint to $`\mathrm{Hom}(M, -)`$, and Step 1 makes it right exact.
- **Hom out of M is a right adjoint**, by the same matching read the other way, so it is left exact.
- **The inverse limit is a right adjoint.** An arrow from X into $`\varprojlim A_n`$ is a list of arrows $`X \to A_n`$ that agree under the transition maps. That is an arrow from the constant tower (X, X, X, …) to the tower $`A_n`$. So the limit is right adjoint to "make the constant tower", and Step 1 makes it left exact.

Where each fails on the other end was shown for modules on [Projective, injective and flat](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/02-projective-injective-and-flat-modules.md): Hom and tensor each break one end. The adjoint rule is the reason they break the end they do.

### Step 3: the 3-adic tower, where the limit misses 1/2

The towers are $`A_n = 3^n\mathbb{Z}`$, $`B_n = \mathbb{Z}`$ and $`C_n = \mathbb{Z}/3^n`$. Going down a level includes $`3^{n+1}\mathbb{Z}`$ in $`3^n\mathbb{Z}`$, keeps Z fixed, and reduces mod $`3^n`$.

- $`\varprojlim A_n`$ is the integers divisible by every power of 3: only 0.
- $`\varprojlim B_n`$ is Z, since every transition is the identity.
- $`\varprojlim C_n`$ is the compatible residue lists: the 3-adic integers $`\mathbb{Z}_3`$.

The limit row $`0 \to 0 \to \mathbb{Z} \to \mathbb{Z}_3`$ is exact, as Step 2 promised. It is not onto. The residues of 1/2 are $`x_n = (3^n + 1)/2`$: 2, 5, 14, 41, 122, 365, 1094, 3281. An integer N matches them up to level n exactly when $`3^n`$ divides $`2N - 1`$. Since $`2N - 1`$ is odd, it is never 0, so every N fails at some level.

The 3-adic digits tell the same story. An integer's digits end in all 0s (N ≥ 0) or all 2s (N < 0). The digits of 1/2 are 2, 1, 1, 1, …: they end in 1s, so 1/2 is no integer.

### Step 4: lim¹ measures exactly what is missed

The limit of a tower is the kernel of the difference map $`\Delta`$ on the product $`\prod A_n`$ of all levels. Define lim¹ as the cokernel of $`\Delta`$. A short exact sequence of towers gives a short exact sequence of products, since products are exact for abelian groups. Apply the snake lemma ([Exact sequences of modules](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/01-exact-sequences-and-the-snake-lemma.md)) to $`\Delta`$ on the three products. Its six-term row is the lim¹ row of The formula.

On the 3-adic tower, lim¹ of the constant tower Z is 0, because its transition maps are onto. So $`\varprojlim^1 3^n\mathbb{Z} \cong \mathbb{Z}_3/\mathbb{Z}`$: the correction group is exactly what Z misses.

The connecting map δ is the snake's chase. Lift each residue of 1/2 to an integer, here $`x_n`$ itself. The lifts do not agree: their gaps $`x_{n+1} - x_n`$ are 3, 9, 27, 81, …, with each gap $`3^n`$ lying in $`3^n\mathbb{Z}`$. Up to sign, that gap list is δ(1/2): $`\Delta`$ subtracts the other way, $`x_n - x_{n+1} = -3^n`$. It would be a difference $`\Delta(a)`$ only if one integer lifted every level at once.

<details>
<summary>Detailed proof: onto transition maps make lim¹ zero</summary>

Let every $`t\colon A_{n+1} \to A_n`$ be onto, and take any list $`(d_1, d_2, \dots)`$. Solve $`a_n - t(a_{n+1}) = d_n`$ one level at a time.

Put $`a_1 = 0`$. Given $`a_n`$, the target $`a_n - d_n`$ is some element of $`A_n`$. Since t is onto, pick $`a_{n+1}`$ with $`t(a_{n+1}) = a_n - d_n`$. Then $`a_n - t(a_{n+1}) = d_n`$.

So every list is a difference: $`\Delta`$ is onto and lim¹ is 0. For $`3^n\mathbb{Z}`$ the inclusions are not onto, and the recursion jams: it needs a fixed integer to subtract.

</details>

### Step 5: directed limits keep exactness

Take the direct limit of $`0 \to \mathbb{Z} \to 3^{-n}\mathbb{Z} \to 3^{-n}\mathbb{Z}/\mathbb{Z} \to 0`$, where $`3^{-n}\mathbb{Z}`$ is the fractions $`k/3^n`$. Write $`\mathbb{Z}[1/3]`$ for all fractions whose denominator is a power of 3. The limit row is $`0 \to \mathbb{Z} \to \mathbb{Z}[1/3] \to \mathbb{Z}[1/3]/\mathbb{Z} \to 0`$, and it is exact.

The reason is finiteness. Every element of a directed limit lives at some finite stage, and every relation holds at some finite stage. The class 1/9 + Z lives at stage 2. One lift, 1/9, is chosen there and carried forward as 3/27, 9/81 and 27/243. Fresh lifts at each stage give the same fractions: misfit 0, where the inverse limit had 3, 9, 27 and so on. No infinite list of choices has to fit together, which is what broke the inverse limit.

### Step 6: Freyd–Mitchell, and what it licenses

Diagram lemmas, such as the snake lemma and the five lemma, are proved for modules by chasing elements. An abelian category such as sheaves on a space has objects whose "elements" do not behave like members of a set. Freyd–Mitchell closes the gap.

**What it licenses.** Take a statement of this shape: "if these finitely many rows are exact and these squares commute, then this row is exact" or "then this arrow exists". If it holds for modules, it holds in every abelian category. The finitely many objects lie in a small abelian subcategory. Embed it. An exact, faithful functor keeps and reflects exactness, so the hypotheses carry over and the conclusion comes back. Fullness brings back any arrow the chase builds, such as the connecting map.

**What it does not license.**

- **Infinite constructions.** The embedding keeps finite kernels and cokernels, not infinite products or inverse limits.
- **Real elements.** The elements live in the image modules, not in the original objects. For sheaves on the punctured plane, the exponential map from functions onto nowhere-zero functions is onto as a map of sheaves: near each point every such function has a logarithm. Yet the function z has no logarithm on the whole punctured plane. A chase of global functions would give a false proof.
- **Facts about R.** The ring is built by the proof and is usually enormous. It is not canonical and far too large to compute with, so nothing practical is read off it.

<details>
<summary>Key steps of the proof, after Mitchell (1964)</summary>

1. Embed $`\mathcal{A}`$, fully faithfully and exactly, into a much larger abelian category. The standard choice is built from the left exact functors from $`\mathcal{A}`$ to abelian groups, with each object X sent to its arrows $`\mathrm{Hom}(X, -)`$, the Yoneda principle again. Proving this embedding exact is the hard lemma.
2. The larger category has exact directed limits and a generator. Such a category has an **injective cogenerator** E: an object into which maps always extend, with enough arrows into it to tell any two different arrows apart.
3. The embedding of step 1 reverses arrows, so turn the larger category round. There E becomes a **projective generator** P: maps out of it lift, and they tell arrows apart. $`\mathcal{A}`$ itself need not have such an object. Restricted to $`\mathcal{A}`$, the functor $`\mathrm{Hom}(P, -)`$ is exact, because P is projective, and faithful, because P is a generator.
4. Each $`\mathrm{Hom}(P, Y)`$ is a module over the ring R of arrows from P to itself. Mitchell chooses P as a large enough sum of copies of a generator, which makes the functor full as well.

Freyd's book gives the exact, faithful version. Mitchell's paper adds fullness. Weibel, section 1.6, states the result as it is used in practice.

</details>

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| 1/2 on the 3-hour clock | 2 × 2 = 4, which reads 1 | 2 |
| on the 9-, 27-, 81-hour clocks | $`(3^n + 1)/2`$ | 5, 14, 41 |
| compatible | 41 mod 27 = 14, 14 mod 9 = 5, 5 mod 3 = 2 | yes |
| does 41 work? | 2 × 41 − 1 = 81 = $`3^4`$, so it fails mod $`3^5`$ = 243 | 41 against 122 |
| does 3281 work? | 2 × 3281 − 1 = 6561 = $`3^8`$, fails mod $`3^9`$ = 19683 | 3281 against 9842 |
| gaps between lifts | 5 − 2, 14 − 5, 41 − 14, 122 − 41 | 3, 9, 27, 81 |
| limit row | $`0 \to 0 \to \mathbb{Z} \to \mathbb{Z}_3`$, missing 1/2 | **not onto** |

Every integer agrees with 1/2 for a while and then fails, so the inverse limit of an onto map is not onto.

The adjoint side, by hand. The cokernel of times 4 on Z is Z/4. Tensoring with Z/6 first gives times 4 on Z/6, with image {0, 2, 4}, so the cokernel has 6 ÷ 3 = 2 elements. In the other order, $`\mathbb{Z}/4 \otimes \mathbb{Z}/6 = \mathbb{Z}/\gcd(4, 6) = \mathbb{Z}/2`$. **Both orders give Z/2**, as Step 1 says.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Treat the inverse limit as right exact | the candidate 41 matches 1/2 to level 4, then gives 41 against 122 mod 243 | A limit is a right adjoint: it keeps kernels, not onto maps |
| Lift each level on its own | lifts 2, 5, 14, 41, 122, …, with gaps 3, 9, 27, 81: no single integer | Separate lifts need not fit together; that misfit is lim¹ |
| Use the finite-stage argument on an inverse limit | cutting 1/2 at level 8 gives 3281, which fails mod 19683 | An element of Z₃ needs every level, not one |
| Expect the right adjoint Hom(Z/6, −) to keep a cokernel | 1 element, against 2 in Hom(Z/6, Z/4) | Only left adjoints keep cokernels |

The code prints every entry.

---

## Code, from first principles, and it actually runs

The code checks the three claims with integers only. For the inverse limit it takes three roads to the residues of 1/2: a search on each clock, the base-3 digits 2, 1, 1, …, and the formula $`(3^n + 1)/2`$. Two roads show no integer is 1/2: comparing residues for every N from −4000 to 4000, and counting the 3s in 2N − 1. For the direct limit it counts the fractions in [0, 2] with denominator at most $`3^6`$ by gluing the stages and by lowest terms: 1459 both times. Only 0, 1 and 2 go to 0, all 729 classes of Z[1/3]/Z are reached, and fresh lifts of 1/9 + Z fit with misfit 0. For the adjoint rule it counts arrows into twelve test clocks two ways, through the adjunction and through the cokernel.

### Python

```python
# Exact functors, limits and the embedding theorem -- the check behind the card.
# Standard library only.  Part 1: the tower of exact rows 0 -> 3^n Z -> Z -> Z/3^n -> 0
# and its inverse limit, where Z -> Z_3 misses the 3-adic number 1/2.  Part 2: the
# direct limit 0 -> Z -> 3^-n Z -> 3^-n Z / Z -> 0, which stays exact.  Part 3: a left
# adjoint keeps a cokernel (tensoring with Z/6), a right adjoint need not (Hom(Z/6, -)).
LEVELS, WINDOW = 8, 4000

def search_half(m):                      # road 1: hunt the x in 0..m-1 with 2x = 1 mod m
    return [x for x in range(m) if (2 * x) % m == 1]

def from_digits(digits):                 # road 2: add up base-3 digits, lowest first
    return sum(d * 3 ** i for i, d in enumerate(digits))

def first_fail(n_int, xs):               # first level where N's residue differs from 1/2's
    for n, x in enumerate(xs, start=1):
        if n_int % 3 ** n != x:
            return n
    return None

def val3_plus_one(v):                    # road 2 to first_fail: 1 + (number of 3s in 2N - 1)
    k = 0
    while v % 3 == 0:
        v //= 3
        k += 1
    return k + 1

def yn(claim):
    return "yes" if claim else "no"

# Part 1: the inverse limit
xs = []
for n in range(1, LEVELS + 1):
    found = search_half(3 ** n)
    assert len(found) == 1               # 2 is a unit mod 3^n: exactly one answer
    xs.append(found[0])
by_digits = [from_digits([2] + [1] * (n - 1)) for n in range(1, LEVELS + 1)]
by_formula = [(3 ** n + 1) // 2 for n in range(1, LEVELS + 1)]
compatible = all(xs[n] % 3 ** n == xs[n - 1] for n in range(1, LEVELS))
print(f"rows 0 -> 3^n Z -> Z -> Z/3^n -> 0 for n = 1..{LEVELS}; limits 0, Z, Z_3")
print(f"residues of 1/2 mod 3^n, by search: {xs}")
print(f"by the digits 2, 1, 1, 1, ...: {by_digits}; by (3^n + 1)/2: {by_formula}")
print(f"each residue reduces to the one before: {yn(compatible)}")
assert xs == by_digits == by_formula and compatible

def digits3(v, k):                       # lowest k base-3 digits of an integer (negatives too)
    out = []
    for _ in range(k):
        out.append(v % 3)
        v = (v - v % 3) // 3
    return out

for v in (41, 3281, -1):
    print(f"base-3 digits of {v}, lowest first: {digits3(v, LEVELS)}")
fails = {N: first_fail(N, xs) for N in range(-WINDOW, WINDOW + 1)}
match_all = [N for N, f in fails.items() if f is None]
print(f"integers in [-{WINDOW}, {WINDOW}] matching all {LEVELS} residues: {match_all}")
both_roads = all(f == val3_plus_one(2 * N - 1) for N, f in fails.items() if f is not None)
print(f"first failing level equals 1 + (3s in 2N - 1), for every other N: {yn(both_roads)}")
for N in (0, -1, 2, 5, 14, 41, 122, 3281, -3280):
    f = val3_plus_one(2 * N - 1)
    print(f"N = {N}: 2N - 1 = {2 * N - 1}, first fails mod 3^{f} = {3 ** f}: "
          f"{N % 3 ** f} against {(3 ** f + 1) // 2}")
assert match_all == [-3280, 3281] and both_roads and fails[41] == 5
assert val3_plus_one(2 * 3281 - 1) == 9 and first_fail(3281, by_formula + [(3 ** 9 + 1) // 2]) == 9
gaps = [xs[n] - xs[n - 1] for n in range(1, LEVELS)]
print(f"lim^1 witness, the gaps between lifts x(n+1) - x(n): {gaps}")
print(f"each gap is 3^n, so it lies in 3^n Z: {yn(gaps == [3 ** n for n in range(1, LEVELS)])}")
in_all = [N for N in range(-WINDOW, WINDOW + 1) if all(N % 3 ** n == 0 for n in range(1, LEVELS + 1))]
print(f"integers in [-{WINDOW}, {WINDOW}] inside every 3^n Z, n <= {LEVELS}: {in_all}")
assert in_all == [0] and gaps == [3 ** n for n in range(1, LEVELS)]

# Part 2: the direct limit; at stage n the integer k stands for k/3^n, and one stage up sends k to 3k
TOP = 6
def up(n, k, m):                         # carry k from stage n to stage m >= n
    return k * 3 ** (m - n)

def lowest(n, k):                        # road 2: lowest terms, dividing out 3s
    while n > 0 and k % 3 == 0:
        n, k = n - 1, k // 3
    return n, k

window = [(n, k) for n in range(TOP + 1) for k in range(2 * 3 ** n + 1)]   # fractions in [0, 2]
glued = {up(n, k, TOP) for n, k in window}                # road 1: glue every stage at the top one
reduced = {lowest(n, k) for n, k in window}
killed = sorted(v // 3 ** TOP for v in glued if v % 3 ** TOP == 0)        # sent to 0 in Z[1/3]/Z
classes = {v % 3 ** TOP for v in glued}
print(f"direct limit, k/3^n in [0, 2] with n <= {TOP}: {len(glued)} after gluing, {len(reduced)} in lowest terms")
print(f"  sent to 0 in Z[1/3]/Z: {killed}, the image of Z; classes of Z[1/3]/Z reached: {len(classes)} of {3 ** TOP}")
assert len(glued) == len(reduced) == 2 * 3 ** TOP + 1, "two roads against the count of j/3^TOP in [0, 2]"
assert killed == list(range(3)), "the kernel against the integers 0, 1, 2 in the window"
assert classes == set(range(3 ** TOP)), "every class has a preimage"
fresh = [next(k for k in range(3 ** n) if (9 * k - 3 ** n) % (9 * 3 ** n) == 0) for n in range(2, 6)]
misfit = [up(n, fresh[n - 2], n + 1) - fresh[n - 1] for n in range(2, 5)]
print(f"class 1/9 + Z, lifted at stages 2..5 as k/3^n with k = {fresh}; misfits 3 k(n) - k(n+1): {misfit}")
assert misfit == [0, 0, 0], "lifts chosen at each stage, against the stage map"

# Part 3: adjoints and cokernels.  f = times 4 on Z, so coker f = Z/4; M = Z/6.
image_f_m = sorted({(4 * u) % 6 for u in range(6)})          # f tensor M is times 4 on Z/6
coker_size = 6 // len(image_f_m)
road_a, road_b = [], []
for c in range(1, 13):                   # count maps into Z/c two ways, for c = 1..12
    road_a.append(sum(1 for t in range(c) if (6 * t) % c == 0 and (4 * t) % c == 0))
    road_b.append(sum(1 for t in range(c) if (6 * t) % c == 0
                      and all((u * t) % c == 0 for u in image_f_m)))

def gcd(a, b):
    while b:
        a, b = b, a % b
    return a

print(f"image of f tensor Z/6 in Z/6: {image_f_m}; coker(f tensor Z/6) has {coker_size} elements")
print(f"Z/4 tensor Z/6 = Z/gcd(4, 6) = Z/{gcd(4, 6)}")
print(f"maps Z -> Hom(Z/6, Z/c) killing 4, c = 1..12: {road_a}")
print(f"maps coker(f tensor Z/6) -> Z/c, c = 1..12:     {road_b}")
assert road_a == road_b and coker_size == gcd(4, 6) == 2
hom_coker = sum(1 for t in range(4) if (6 * t) % 4 == 0)     # Hom(Z/6, Z/4)
hom_into_z = sum(1 for t in range(-50, 51) if 6 * t == 0)   # Hom(Z/6, Z): only t = 0
print(f"right adjoint Hom(Z/6, -): Hom(Z/6, coker f) has {hom_coker} elements; "
      f"coker of times 4 on Hom(Z/6, Z) = 0 has {hom_into_z}")
assert hom_coker == 2 and hom_into_z == 1
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
rows 0 -> 3^n Z -> Z -> Z/3^n -> 0 for n = 1..8; limits 0, Z, Z_3
residues of 1/2 mod 3^n, by search: [2, 5, 14, 41, 122, 365, 1094, 3281]
by the digits 2, 1, 1, 1, ...: [2, 5, 14, 41, 122, 365, 1094, 3281]; by (3^n + 1)/2: [2, 5, 14, 41, 122, 365, 1094, 3281]
each residue reduces to the one before: yes
base-3 digits of 41, lowest first: [2, 1, 1, 1, 0, 0, 0, 0]
base-3 digits of 3281, lowest first: [2, 1, 1, 1, 1, 1, 1, 1]
base-3 digits of -1, lowest first: [2, 2, 2, 2, 2, 2, 2, 2]
integers in [-4000, 4000] matching all 8 residues: [-3280, 3281]
first failing level equals 1 + (3s in 2N - 1), for every other N: yes
N = 0: 2N - 1 = -1, first fails mod 3^1 = 3: 0 against 2
N = -1: 2N - 1 = -3, first fails mod 3^2 = 9: 8 against 5
N = 2: 2N - 1 = 3, first fails mod 3^2 = 9: 2 against 5
N = 5: 2N - 1 = 9, first fails mod 3^3 = 27: 5 against 14
N = 14: 2N - 1 = 27, first fails mod 3^4 = 81: 14 against 41
N = 41: 2N - 1 = 81, first fails mod 3^5 = 243: 41 against 122
N = 122: 2N - 1 = 243, first fails mod 3^6 = 729: 122 against 365
N = 3281: 2N - 1 = 6561, first fails mod 3^9 = 19683: 3281 against 9842
N = -3280: 2N - 1 = -6561, first fails mod 3^9 = 19683: 16403 against 9842
lim^1 witness, the gaps between lifts x(n+1) - x(n): [3, 9, 27, 81, 243, 729, 2187]
each gap is 3^n, so it lies in 3^n Z: yes
integers in [-4000, 4000] inside every 3^n Z, n <= 8: [0]
direct limit, k/3^n in [0, 2] with n <= 6: 1459 after gluing, 1459 in lowest terms
  sent to 0 in Z[1/3]/Z: [0, 1, 2], the image of Z; classes of Z[1/3]/Z reached: 729 of 729
class 1/9 + Z, lifted at stages 2..5 as k/3^n with k = [1, 3, 9, 27]; misfits 3 k(n) - k(n+1): [0, 0, 0]
image of f tensor Z/6 in Z/6: [0, 2, 4]; coker(f tensor Z/6) has 2 elements
Z/4 tensor Z/6 = Z/gcd(4, 6) = Z/2
maps Z -> Hom(Z/6, Z/c) killing 4, c = 1..12: [1, 2, 1, 2, 1, 2, 1, 2, 1, 2, 1, 2]
maps coker(f tensor Z/6) -> Z/c, c = 1..12:     [1, 2, 1, 2, 1, 2, 1, 2, 1, 2, 1, 2]
right adjoint Hom(Z/6, -): Hom(Z/6, coker f) has 2 elements; coker of times 4 on Hom(Z/6, Z) = 0 has 1
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Exact functors, limits and the embedding theorem -- the same check as the Python, in Rust.
// No crates.  Part 1: the tower of exact rows 0 -> 3^n Z -> Z -> Z/3^n -> 0 and its
// inverse limit, where Z -> Z_3 misses the 3-adic number 1/2.  Part 2: the direct limit
// 0 -> Z -> 3^-n Z -> 3^-n Z / Z -> 0, which stays exact.  Part 3: a left adjoint keeps
// a cokernel (tensoring with Z/6), a right adjoint need not (Hom(Z/6, -)).
use std::collections::BTreeSet;
const LEVELS: u32 = 8;
const WINDOW: i64 = 4000;

fn p3(n: u32) -> i64 { 3i64.pow(n) }

fn md(a: i64, m: i64) -> i64 { ((a % m) + m) % m }      // remainder in 0..m-1, like Python's %

fn search_half(m: i64) -> Vec<i64> {                     // road 1: hunt the x with 2x = 1 mod m
    (0..m).filter(|x| (2 * x) % m == 1).collect()
}

fn from_digits(d: &[i64]) -> i64 {                       // road 2: add up base-3 digits
    d.iter().enumerate().map(|(i, x)| x * p3(i as u32)).sum()
}

fn first_fail(n_int: i64, xs: &[i64]) -> Option<u32> {  // first level where N differs from 1/2
    for (i, x) in xs.iter().enumerate() {
        let n = i as u32 + 1;
        if md(n_int, p3(n)) != *x { return Some(n); }
    }
    None
}

fn val3_plus_one(mut v: i64) -> u32 {                    // 1 + (number of 3s in 2N - 1)
    let mut k = 0;
    while v % 3 == 0 { v /= 3; k += 1; }
    k + 1
}

fn digits3(mut v: i64, k: u32) -> Vec<i64> {             // lowest k base-3 digits
    let mut out = Vec::new();
    for _ in 0..k { let d = md(v, 3); out.push(d); v = (v - d) / 3; }
    out
}

fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }

fn show(v: &[i64]) -> String {
    format!("[{}]", v.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(", "))
}

fn gcd(mut a: i64, mut b: i64) -> i64 { while b != 0 { let t = a % b; a = b; b = t; } a }

fn up(n: u32, k: i64, m: u32) -> i64 { k * p3(m - n) }   // carry k from stage n to stage m >= n

fn lowest(mut n: u32, mut k: i64) -> (u32, i64) {        // road 2: lowest terms, dividing out 3s
    while n > 0 && k % 3 == 0 { n -= 1; k /= 3; }
    (n, k)
}

fn main() {
    // Part 1: the inverse limit
    let mut xs = Vec::new();
    for n in 1..=LEVELS {
        let found = search_half(p3(n));
        assert!(found.len() == 1);
        xs.push(found[0]);
    }
    let by_digits: Vec<i64> = (1..=LEVELS).map(|n| {
        let mut d = vec![2i64]; d.extend(std::iter::repeat(1).take(n as usize - 1)); from_digits(&d)
    }).collect();
    let by_formula: Vec<i64> = (1..=LEVELS).map(|n| (p3(n) + 1) / 2).collect();
    let compatible = (1..LEVELS as usize).all(|n| md(xs[n], p3(n as u32)) == xs[n - 1]);
    println!("rows 0 -> 3^n Z -> Z -> Z/3^n -> 0 for n = 1..{}; limits 0, Z, Z_3", LEVELS);
    println!("residues of 1/2 mod 3^n, by search: {}", show(&xs));
    println!("by the digits 2, 1, 1, 1, ...: {}; by (3^n + 1)/2: {}", show(&by_digits), show(&by_formula));
    println!("each residue reduces to the one before: {}", yn(compatible));
    assert!(xs == by_digits && by_digits == by_formula && compatible);
    for v in [41i64, 3281, -1] {
        println!("base-3 digits of {}, lowest first: {}", v, show(&digits3(v, LEVELS)));
    }
    let mut match_all = Vec::new();
    let mut both_roads = true;
    for nn in -WINDOW..=WINDOW {
        match first_fail(nn, &xs) {
            None => match_all.push(nn),
            Some(f) => if f != val3_plus_one(2 * nn - 1) { both_roads = false; },
        }
    }
    println!("integers in [-{}, {}] matching all {} residues: {}", WINDOW, WINDOW, LEVELS, show(&match_all));
    println!("first failing level equals 1 + (3s in 2N - 1), for every other N: {}", yn(both_roads));
    for nn in [0i64, -1, 2, 5, 14, 41, 122, 3281, -3280] {
        let f = val3_plus_one(2 * nn - 1);
        println!("N = {}: 2N - 1 = {}, first fails mod 3^{} = {}: {} against {}",
                 nn, 2 * nn - 1, f, p3(f), md(nn, p3(f)), (p3(f) + 1) / 2);
    }
    assert!(match_all == vec![-3280, 3281] && both_roads && first_fail(41, &xs) == Some(5));
    let mut ext = by_formula.clone(); ext.push((p3(9) + 1) / 2);
    assert!(val3_plus_one(2 * 3281 - 1) == 9 && first_fail(3281, &ext) == Some(9));
    let gaps: Vec<i64> = (1..LEVELS as usize).map(|n| xs[n] - xs[n - 1]).collect();
    let powers: Vec<i64> = (1..LEVELS).map(p3).collect();
    println!("lim^1 witness, the gaps between lifts x(n+1) - x(n): {}", show(&gaps));
    println!("each gap is 3^n, so it lies in 3^n Z: {}", yn(gaps == powers));
    let in_all: Vec<i64> = (-WINDOW..=WINDOW).filter(|nn| (1..=LEVELS).all(|n| nn % p3(n) == 0)).collect();
    println!("integers in [-{}, {}] inside every 3^n Z, n <= {}: {}", WINDOW, WINDOW, LEVELS, show(&in_all));
    assert!(in_all == vec![0] && gaps == powers);

    // Part 2: the direct limit; at stage n the integer k stands for k/3^n, and one stage up sends k to 3k
    const TOP: u32 = 6;
    let window: Vec<(u32, i64)> = (0..=TOP).flat_map(|n| (0..=2 * p3(n)).map(move |k| (n, k))).collect();
    let glued: BTreeSet<i64> = window.iter().map(|&(n, k)| up(n, k, TOP)).collect();   // road 1: glue at the top
    let reduced: BTreeSet<(u32, i64)> = window.iter().map(|&(n, k)| lowest(n, k)).collect();
    let killed: Vec<i64> = glued.iter().filter(|v| *v % p3(TOP) == 0).map(|v| v / p3(TOP)).collect();
    let classes: BTreeSet<i64> = glued.iter().map(|v| v % p3(TOP)).collect();
    println!("direct limit, k/3^n in [0, 2] with n <= {}: {} after gluing, {} in lowest terms", TOP, glued.len(), reduced.len());
    println!("  sent to 0 in Z[1/3]/Z: {}, the image of Z; classes of Z[1/3]/Z reached: {} of {}",
             show(&killed), classes.len(), p3(TOP));
    assert!(glued.len() == reduced.len() && glued.len() as i64 == 2 * p3(TOP) + 1, "two roads against the count of j/3^TOP in [0, 2]");
    assert!(killed == vec![0, 1, 2], "the kernel against the integers 0, 1, 2 in the window");
    assert!(classes == (0..p3(TOP)).collect::<BTreeSet<i64>>(), "every class has a preimage");
    let fresh: Vec<i64> = (2..6u32).map(|n| (0..p3(n)).find(|k| (9 * k - p3(n)) % (9 * p3(n)) == 0).unwrap()).collect();
    let misfit: Vec<i64> = (2..5u32).map(|n| up(n, fresh[n as usize - 2], n + 1) - fresh[n as usize - 1]).collect();
    println!("class 1/9 + Z, lifted at stages 2..5 as k/3^n with k = {}; misfits 3 k(n) - k(n+1): {}", show(&fresh), show(&misfit));
    assert!(misfit == vec![0, 0, 0], "lifts chosen at each stage, against the stage map");

    // Part 3: adjoints and cokernels.  f = times 4 on Z, so coker f = Z/4; M = Z/6.
    let mut image_f_m: Vec<i64> = (0..6).map(|u| (4 * u) % 6).collect();
    image_f_m.sort(); image_f_m.dedup();
    let coker_size = 6 / image_f_m.len() as i64;
    let mut road_a = Vec::new();
    let mut road_b = Vec::new();
    for c in 1..=12i64 {
        road_a.push((0..c).filter(|t| (6 * t) % c == 0 && (4 * t) % c == 0).count() as i64);
        road_b.push((0..c).filter(|t| (6 * t) % c == 0 && image_f_m.iter().all(|u| (u * t) % c == 0)).count() as i64);
    }
    println!("image of f tensor Z/6 in Z/6: {}; coker(f tensor Z/6) has {} elements", show(&image_f_m), coker_size);
    println!("Z/4 tensor Z/6 = Z/gcd(4, 6) = Z/{}", gcd(4, 6));
    println!("maps Z -> Hom(Z/6, Z/c) killing 4, c = 1..12: {}", show(&road_a));
    println!("maps coker(f tensor Z/6) -> Z/c, c = 1..12:     {}", show(&road_b));
    assert!(road_a == road_b && coker_size == gcd(4, 6) && coker_size == 2);
    let hom_coker = (0..4i64).filter(|t| (6 * t) % 4 == 0).count();
    let hom_into_z = (-50..=50i64).filter(|t| 6 * t == 0).count();
    println!("right adjoint Hom(Z/6, -): Hom(Z/6, coker f) has {} elements; coker of times 4 on Hom(Z/6, Z) = 0 has {}",
             hom_coker, hom_into_z);
    assert!(hom_coker == 2 && hom_into_z == 1);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
rows 0 -> 3^n Z -> Z -> Z/3^n -> 0 for n = 1..8; limits 0, Z, Z_3
residues of 1/2 mod 3^n, by search: [2, 5, 14, 41, 122, 365, 1094, 3281]
by the digits 2, 1, 1, 1, ...: [2, 5, 14, 41, 122, 365, 1094, 3281]; by (3^n + 1)/2: [2, 5, 14, 41, 122, 365, 1094, 3281]
each residue reduces to the one before: yes
base-3 digits of 41, lowest first: [2, 1, 1, 1, 0, 0, 0, 0]
base-3 digits of 3281, lowest first: [2, 1, 1, 1, 1, 1, 1, 1]
base-3 digits of -1, lowest first: [2, 2, 2, 2, 2, 2, 2, 2]
integers in [-4000, 4000] matching all 8 residues: [-3280, 3281]
first failing level equals 1 + (3s in 2N - 1), for every other N: yes
N = 0: 2N - 1 = -1, first fails mod 3^1 = 3: 0 against 2
N = -1: 2N - 1 = -3, first fails mod 3^2 = 9: 8 against 5
N = 2: 2N - 1 = 3, first fails mod 3^2 = 9: 2 against 5
N = 5: 2N - 1 = 9, first fails mod 3^3 = 27: 5 against 14
N = 14: 2N - 1 = 27, first fails mod 3^4 = 81: 14 against 41
N = 41: 2N - 1 = 81, first fails mod 3^5 = 243: 41 against 122
N = 122: 2N - 1 = 243, first fails mod 3^6 = 729: 122 against 365
N = 3281: 2N - 1 = 6561, first fails mod 3^9 = 19683: 3281 against 9842
N = -3280: 2N - 1 = -6561, first fails mod 3^9 = 19683: 16403 against 9842
lim^1 witness, the gaps between lifts x(n+1) - x(n): [3, 9, 27, 81, 243, 729, 2187]
each gap is 3^n, so it lies in 3^n Z: yes
integers in [-4000, 4000] inside every 3^n Z, n <= 8: [0]
direct limit, k/3^n in [0, 2] with n <= 6: 1459 after gluing, 1459 in lowest terms
  sent to 0 in Z[1/3]/Z: [0, 1, 2], the image of Z; classes of Z[1/3]/Z reached: 729 of 729
class 1/9 + Z, lifted at stages 2..5 as k/3^n with k = [1, 3, 9, 27]; misfits 3 k(n) - k(n+1): [0, 0, 0]
image of f tensor Z/6 in Z/6: [0, 2, 4]; coker(f tensor Z/6) has 2 elements
Z/4 tensor Z/6 = Z/gcd(4, 6) = Z/2
maps Z -> Hom(Z/6, Z/c) killing 4, c = 1..12: [1, 2, 1, 2, 1, 2, 1, 2, 1, 2, 1, 2]
maps coker(f tensor Z/6) -> Z/c, c = 1..12:     [1, 2, 1, 2, 1, 2, 1, 2, 1, 2, 1, 2]
right adjoint Hom(Z/6, -): Hom(Z/6, coker f) has 2 elements; coker of times 4 on Hom(Z/6, Z) = 0 has 1
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves the adjoint rule for all abelian categories, the miss of 1/2 on every clock, and Freyd–Mitchell, and checks the hand arithmetic.

- Suppose F is a left adjoint of G between abelian categories. Then F keeps the cokernel of every arrow, and G keeps the kernel of every arrow.
- Take, on each $`3^n`$-hour clock, the hour that doubles to 1. Then each reduces to the one before, yet no whole number N reads it on every clock.
- Take any small abelian category $`\mathcal{A}`$. Then some ring R has a functor from $`\mathcal{A}`$ to modules over R that is exact and fully faithful.
- Take the 3-, 9-, 27- and 81-hour clocks. Then 1/2 reads 2, 5, 14 and 41, and each reduces to the one before.
- Take $`(3^n + 1)/2`$ for n = 1 to 8. Then it gives 2, 5, 14, 41, 122, 365, 1094 and 3281.
- Take the candidates 41 and 3281. Then 41 fails mod 243 against 122, and 3281 fails mod 19683 against 9842.
- Take the lifts 2, 5, 14, 41 and 122. Then their gaps are 3, 9, 27 and 81.
- Take times 4 on Z/6. Then its image is {0, 2, 4}, so its cokernel has 2 elements, and gcd(4, 6) = 2.
- Take the test clocks Z/c for c = 1 to 12. Then the arrows Z → Hom(Z/6, Z/c) killing 4 number 1, 2, 1, 2, … in turn.
- Take Hom(Z/6, Z/4), the arrows from Z/6 to Z/4. Then it has 2 elements.

The direct limit, the base-3 digits and the search over a window of integers are left to the Python and Rust checks.

```lean
-- Exact functors: a functor with a right adjoint keeps every cokernel and one with a left adjoint keeps every kernel, the inverse limit of the rows 0 → 3^n ℤ → ℤ → ℤ/3^n → 0 is not onto because no integer is the 3-adic number 1/2, and every small abelian category embeds exactly and fully faithfully in modules over a ring.
import Mathlib.CategoryTheory.Adjunction.Limits
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Abelian.FreydMitchell
import Mathlib.Data.ZMod.Basic

open CategoryTheory CategoryTheory.Limits

universe u

/-- The adjoint rule: if `F` is a left adjoint of `G` between abelian categories
(arrows `F X ⟶ Y` match arrows `X ⟶ G Y`, compatibly), then `F` keeps the cokernel of every
arrow `f`, so `F (coker f) ≅ coker (F f)`, and `G` keeps the kernel of every arrow `h`, so
`G (ker h) ≅ ker (G h)`. -/
theorem left_adjoint_keeps_cokernels_right_adjoint_keeps_kernels
    {C : Type*} {D : Type*} [Category C] [Category D] [Abelian C] [Abelian D]
    {F : C ⥤ D} {G : D ⥤ C} (adj : F ⊣ G)
    {A B : C} (f : A ⟶ B) {X Y : D} (h : X ⟶ Y) :
    PreservesColimit (parallelPair f 0) F ∧ PreservesLimit (parallelPair h 0) G := by
  have := adj.leftAdjoint_preservesColimits
  have := adj.rightAdjoint_preservesLimits
  exact ⟨inferInstance, inferInstance⟩

/-- The inverse limit of the exact rows `0 → 3^n ℤ → ℤ → ℤ/3^n → 0` is not onto at the end:
the residues of `1/2` modulo `3^n` (one `x n` with `2 * x n = 1` on each clock, each reducing
to the one before) form a point of the limit of the `ℤ/3^n`, yet no integer `N` reduces to
`x n` on every clock. -/
theorem inverse_limit_of_tower_misses_three_adic_half :
    ∃ x : (n : ℕ) → ZMod (3 ^ n),
      (∀ n, ZMod.castHom (pow_dvd_pow 3 (Nat.le_succ n)) (ZMod (3 ^ n)) (x (n + 1)) = x n) ∧
      (∀ n, 2 * x n = 1) ∧
      ¬ ∃ N : ℤ, ∀ n, (N : ZMod (3 ^ n)) = x n := by
  have hx : ∀ n : ℕ, 2 * (((3 ^ n + 1) / 2 : ℕ) : ZMod (3 ^ n)) = 1 := by
    intro n
    have hodd : Odd (3 ^ n) := Odd.pow (by decide)
    have h2 : 2 * ((3 ^ n + 1) / 2) = 3 ^ n + 1 := by
      have := Nat.two_mul_div_two_of_even (n := 3 ^ n + 1) (hodd.add_one)
      omega
    have : ((2 * ((3 ^ n + 1) / 2) : ℕ) : ZMod (3 ^ n)) = ((3 ^ n + 1 : ℕ) : ZMod (3 ^ n)) := by
      rw [h2]
    push_cast at this
    have h0 : ((3 ^ n : ℕ) : ZMod (3 ^ n)) = 0 := ZMod.natCast_self _
    push_cast at h0
    rw [this, h0, zero_add]
  have uniq : ∀ (R : Type) [CommRing R] (a b : R), 2 * a = 1 → 2 * b = 1 → a = b := by
    intro R _ a b ha hb
    calc a = a * (2 * b) := by rw [hb, mul_one]
      _ = (2 * a) * b := by ring
      _ = b := by rw [ha, one_mul]
  refine ⟨fun n => (((3 ^ n + 1) / 2 : ℕ) : ZMod (3 ^ n)), ?_, hx, ?_⟩
  · intro n
    apply uniq
    · rw [← map_ofNat (ZMod.castHom (pow_dvd_pow 3 (Nat.le_succ n)) (ZMod (3 ^ n))) 2, ← map_mul,
        hx, map_one]
    · exact hx n
  · rintro ⟨N, hN⟩
    have hdvd : ∀ n : ℕ, ((3 : ℤ) ^ n) ∣ 2 * N - 1 := by
      intro n
      have := (ZMod.intCast_zmod_eq_zero_iff_dvd (2 * N - 1) (3 ^ n)).1 (by
        push_cast
        rw [hN n, hx n, sub_self])
      exact_mod_cast this
    have hne : 2 * N - 1 ≠ 0 := by omega
    have := Int.natAbs_le_of_dvd_ne_zero (hdvd (2 * N - 1).natAbs) hne
    have hlt : (2 * N - 1).natAbs < 3 ^ (2 * N - 1).natAbs :=
      Nat.lt_pow_self (by norm_num)
    rw [Int.natAbs_pow] at this
    simp at this
    omega

/-- The Freyd–Mitchell embedding theorem: for every small abelian category there is a ring `R`
and a functor into `R`-modules that is fully faithful and exact (it keeps finite limits, such as
kernels, and finite colimits, such as cokernels). -/
theorem freyd_mitchell_embedding_of_small_abelian
    (𝒜 : Type u) [SmallCategory 𝒜] [Abelian 𝒜] :
    ∃ (R : Type u) (_ : Ring R) (E : 𝒜 ⥤ ModuleCat.{u} R),
      E.Full ∧ E.Faithful ∧ PreservesFiniteLimits E ∧ PreservesFiniteColimits E := by
  exact CategoryTheory.Abelian.freyd_mitchell 𝒜

-- The residues of 1/2 on the 3-, 9-, 27- and 81-hour clocks.
example : (2 : ZMod 3) * 2 = 1 := by decide
example : (2 : ZMod 9) * 5 = 1 := by decide
example : (2 : ZMod 27) * 14 = 1 := by decide
example : (2 : ZMod 81) * 41 = 1 := by decide
-- They are compatible: 41 mod 27 = 14, 14 mod 9 = 5, 5 mod 3 = 2.
example : 41 % 27 = 14 ∧ 14 % 9 = 5 ∧ 5 % 3 = 2 := by decide
-- The formula (3^n + 1)/2 for n = 1..8.
example : (List.range' 1 8).map (fun n => (3 ^ n + 1) / 2)
    = [2, 5, 14, 41, 122, 365, 1094, 3281] := by decide
-- 41 matches 1/2 to level 4 and fails mod 243: 41 against 122.
example : 2 * 41 - 1 = 3 ^ 4 ∧ (3 ^ 5 + 1) / 2 = 122 ∧ 41 % 243 ≠ 122 := by decide
-- 3281 matches 1/2 to level 8 and fails mod 19683: 3281 against 9842.
example : 2 * 3281 - 1 = 3 ^ 8 ∧ (3 ^ 9 + 1) / 2 = 9842 ∧ 3281 % 19683 ≠ 9842 := by norm_num
-- The gaps between the lifts are 3, 9, 27, 81.
example : [5 - 2, 14 - 5, 41 - 14, 122 - 41] = [3, 9, 27, 81] := by decide
-- Times 4 on Z/6 has image {0, 2, 4}, so its cokernel has 6 / 3 = 2 elements = gcd(4, 6).
example : (Finset.univ.image (fun u : ZMod 6 => 4 * u)) = {0, 2, 4} := by decide
example : 6 / 3 = Nat.gcd 4 6 ∧ Nat.gcd 4 6 = 2 := by decide
-- Arrows Z → Hom(Z/6, Z/c) killing 4, for c = 1..12.
example : (List.range' 1 12).map
    (fun c => ((Finset.range c).filter (fun t => 6 * t % c = 0 ∧ 4 * t % c = 0)).card)
    = [1, 2, 1, 2, 1, 2, 1, 2, 1, 2, 1, 2] := by decide
-- Hom(Z/6, Z/4) has 2 elements.
example : ((Finset.range 4).filter (fun t => 6 * t % 4 = 0)).card = 2 := by decide

#print axioms left_adjoint_keeps_cokernels_right_adjoint_keeps_kernels
#print axioms inverse_limit_of_tower_misses_three_adic_half
#print axioms freyd_mitchell_embedding_of_small_abelian
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'left_adjoint_keeps_cokernels_right_adjoint_keeps_kernels' depends on axioms: [propext, Classical.choice, Quot.sound]
'inverse_limit_of_tower_misses_three_adic_half' depends on axioms: [propext, Classical.choice, Quot.sound]
'freyd_mitchell_embedding_of_small_abelian' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: set `TOP = 7`. How many fractions does the direct-limit window hold, and how many classes of Z[1/3]/Z does it reach? Answer: 4375 by both roads, and all 2187 classes; still only 0, 1 and 2 go to 0.
> - Guess first: set `LEVELS, WINDOW = 9, 10000`. Which integers then match every residue? Answer: −9841 and 9842. The assert naming −3280 and 3281 fails, as it should: one more level removes them.
> - Guess first: for which test clocks Z/c do both Part 3 counts read 2? Answer: the even ones, c = 2, 4, …, 12. An arrow out of Z/2 sends 1 to an element t with 2t = 0, and Z/c has such a t other than 0 only when c is even.
> - Guess first: how many integers in the window lie in every $`3^n\mathbb{Z}`$ for n ≤ 8? Only 0, because $`3^8`$ = 6561 is larger than 4000.

---

## The usual mistake

> [!warning]
> **Applying an element chase to objects that have no elements.** Freyd–Mitchell makes a chase valid as a proof of a finite diagram lemma. It does not make the original objects into sets. For sheaves, a map that is onto as a sheaf map need not be onto on global functions: z on the punctured plane has a logarithm near every point and none overall.
>
> Smaller traps:
> - **Treating the inverse limit as exact.** The integer 41 matches 1/2 for four levels and fails at 243. Every integer fails somewhere.
> - **Mixing up the sides.** Left adjoints keep cokernels; right adjoints keep kernels. Hom(Z/6, −) is a right adjoint and turns the cokernel Z/4 into 1 element where 2 are needed.
> - **Forgetting the directedness.** Directed limits are exact. A general colimit, such as a cokernel, is only right exact.
> - **Reading lim¹ as always zero.** It is zero when the transition maps are onto. For $`3^n\mathbb{Z}`$ it is Z₃/Z, which is uncountable.

---

## Where you meet it in real life

- **Lifting answers modulo prime powers.** Computer algebra solves a problem mod 3, then mod 9, 27, … by Hensel lifting. The answers form a p-adic number, and Step 3 shows it need not be an integer. A size bound on the true answer is what lets the program stop and read off an integer, or report that there is none.
- **Sheaf cohomology.** Taking global functions of a sheaf is left exact, not exact. The first cohomology group measures what is lost on the right, exactly as lim¹ does for limits.
- **Computing tensor products from presentations.** Right exactness means $`M \otimes N`$ can be computed from a presentation of M: tensor the matrix of relations and take the cokernel. That is how $`\mathbb{Z}/4 \otimes \mathbb{Z}/6 = \mathbb{Z}/2`$ is found here.
- **Topology of spaces built in stages.** Milnor's lim¹ sequence gives the cohomology of an increasing union of spaces. The lim¹ term is the correction for compatible classes on the stages that do not glue.
- **Diagram lemmas for sheaves and complexes.** The snake lemma and five lemma are used for sheaves on every page of algebraic geometry. Freyd–Mitchell is the licence for proving them once, for modules.

> **Say it back**
> A functor is left exact if it keeps kernels, right exact if it keeps cokernels, and exact if it keeps both. A functor with a right adjoint keeps cokernels, so tensoring is right exact; a functor with a left adjoint keeps kernels, so Hom and inverse limits are left exact. The inverse limit of 0 → 3ⁿZ → Z → Z/3ⁿ → 0 is 0 → 0 → Z → Z₃, which misses the 3-adic 1/2 = (2, 5, 14, 41, …), and lim¹ = Z₃/Z records the miss. Directed limits stay exact because every element lives at a finite stage. Freyd–Mitchell makes element chases valid for finite diagram lemmas in any abelian category, but not for infinite limits or real elements.

---

## What this builds on

- [Abelian categories](01-abelian-categories.md): the setting, with kernels, cokernels and exact rows defined by arrows alone.
- [Exact sequences of modules](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/01-exact-sequences-and-the-snake-lemma.md): exactness, and the snake lemma that builds the lim¹ row in Step 4.
- [Projective, injective and flat](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/02-projective-injective-and-flat-modules.md): Hom and tensor each failing at one end, for modules; this card gives the reason.
- [Tensor products](../../03-Algebra/11-Duals%2C%20Quotients%20and%20Tensors/03-tensor-products.md): the universal property behind the tensor-Hom adjunction.
- [The p-adic numbers](../../21-Algebraic%20and%20analytic%20number%20theory/06-Algebraic%20Numbers/10-p-adic-numbers-and-hensels-lemma.md): Z₃ as compatible residue lists, and lifting one power at a time.

## Where this goes next

- [Injective envelopes](03-injective-envelopes-and-enough-injectives.md): the next card on this shelf. Enough injectives, the ingredient that both Freyd–Mitchell and derived functors need.
- [Derived functors](06-derived-functors-and-delta-functors.md): a left exact functor extended to a long exact sequence; lim¹ is the first derived functor of the inverse limit.
- [Group cohomology](11-group-cohomology-and-the-bar-resolution.md): the derived functors of "take the fixed points", which is left exact.
- [Adjunctions](../../24-Computability%20and%20complexity/07-Category%20Theory%20in%20Outline/06-adjunctions.md): adjoint functors in general, beyond abelian categories.
- [Universal properties](../../24-Computability%20and%20complexity/07-Category%20Theory%20in%20Outline/04-universal-properties-limits-and-colimits.md): limits and colimits of any shape, and why right adjoints keep all limits.
- [Modules over a noncommutative ring](../12-Noncommutative%20Rings/01-bimodules-and-tensor-products-over-noncommutative-rings.md): left and right are different, bimodules carry both, and a right module tensored with a left one gives an abelian group.
- [Morita equivalence](../12-Noncommutative%20Rings/05-morita-equivalence.md): a ring and its n by n matrix ring have the same modules, and every such equivalence comes from a finitely generated projective generator.

The question this card leaves open: a left exact functor loses information on the right, so is there a systematic list of correction groups, one in each degree as lim¹ is for the limit, that recovers it?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Weibel, Charles A. *An Introduction to Homological Algebra*. Cambridge University Press, 1994. [doi:10.1017/CBO9781139644136](https://doi.org/10.1017/CBO9781139644136). Section 2.6 for adjoints and exactness, section 3.5 for lim¹ and Mittag-Leffler, section 1.6 for the embedding theorem as used.
- Mitchell, Barry. "The Full Imbedding Theorem." *American Journal of Mathematics* 86, no. 3 (1964): 619–637. [doi:10.2307/2373027](https://doi.org/10.2307/2373027). The fully faithful exact embedding into modules.
- Freyd, Peter. *Abelian Categories*. Harper and Row, 1964; Reprints in Theory and Applications of Categories 3, 2003. [Reprint page](http://www.tac.mta.ca/tac/reprints/articles/3/tr3abs.html). Exact embeddings and the theory of abelian categories.
- Kan, Daniel M. "Adjoint Functors." *Transactions of the American Mathematical Society* 87, no. 2 (1958): 294–329. [doi:10.1090/S0002-9947-1958-0131451-0](https://doi.org/10.1090/S0002-9947-1958-0131451-0). Adjoint functors defined, and their preservation of limits and colimits.
- Milnor, John. "On Axiomatic Homology Theory." *Pacific Journal of Mathematics* 12, no. 1 (1962): 337–341. [doi:10.2140/pjm.1962.12.337](https://doi.org/10.2140/pjm.1962.12.337). The lim¹ sequence for a space built as an increasing union.

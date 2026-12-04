# Derived functors: one recipe behind Ext, Tor and sheaf cohomology, and what makes the answer unique

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Derived Functors and Derived Categories](../README.md#s10) → Derived functors

---

## General Overview

Take the field $`\mathbb{F}_2 = \{0, 1\}`$, where 1 + 1 = 0. Add one new symbol x with the single rule x · x = 0. The result is a ring A with four members: 0, 1, x and 1 + x. In symbols, $`A = \mathbb{F}_2[x]/(x^2)`$.

This ring is not a toy. Put x = 1 + g, where g is a reflection, so g · g = 1. Then x · x = 1 + 2g + g² = 0 over $`\mathbb{F}_2`$. So A is the algebra of a two-element symmetry group, read modulo 2, and its Ext groups are that group's cohomology.

Now ask the [Ext](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/05-ext-and-extensions.md) question (Ext counts the ways to glue two modules together, degree by degree) about the module $`\mathbb{F}_2`$ over A, on which x acts as 0. Over the integers $`\mathbb{Z}`$, or over the polynomial ring $`\mathbb{F}_2[x]`$, the answer stops after degree 1. Over A it never stops: $`\mathrm{Ext}^n_A(\mathbb{F}_2, \mathbb{F}_2) = \mathbb{F}_2`$ for every n = 0, 1, 2, 3, …

The reason is visible by hand. Ext is computed from a resolution: a chain of free modules that rebuilds the module. Multiplying by x kills exactly the multiples of x, so this resolution repeats itself forever.

Ext, [Tor](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/04-free-resolutions-and-tor.md) and [Sheaf cohomology](../08-Sheaf%20Cohomology%20and%20Differentials/05-sheaf-cohomology-as-a-derived-functor.md) were all built by the same three moves: resolve, apply an operation, measure the gaps. This card names that recipe, the **derived functor**, and answers two questions. Why is the answer independent of every choice made? And why is it the only sensible answer?

**A derived functor measures what an operation loses: resolve, apply, read the gaps; it is the only extension of the operation with long exact sequences that vanishes on injectives.**

**What kind of fact this is:** a definition (left and right derived functors), two theorems and a computation. That derived functors form a δ-functor is proved in outline in Why it works, with the horseshoe and comparison steps cited to earlier cards. Grothendieck's theorem, that vanishing on injectives makes a δ-functor universal, is proved on this card, with the naturality bookkeeping in a fold. The computation over A is checked three ways by the code.

### The picture: the resolution that never ends

```mermaid
flowchart LR
    subgraph R["Projective resolution of F2 over A = F2[x]/(x²)"]
        P3["… A"] -->|"× x"| P2["A"] -->|"× x"| P1["A"] -->|"× x"| P0["A"] -->|"x ↦ 0"| M["F2"]
    end
    subgraph H["Apply Hom(−, F2), drop F2"]
        H0["F2"] -->|"0"| H1["F2"] -->|"0"| H2["F2"] -->|"0"| H3["F2 …"]
    end
    R -->|"arrows reverse"| H
    H1 -.->|"kernel F2, image 0"| E["Extⁿ = F2 for every n"]
```

Each map in the top row has kernel $`\{0, x\}`$, which is again a copy of $`\mathbb{F}_2`$. So the row cannot stop. Every map in the bottom row is 0, so every gap is a whole $`\mathbb{F}_2`$.

---

## The formula

Carried over, each in one line:

- A sequence of maps is **exact** when each map's image is the next map's kernel ([Exact sequences of modules](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/01-exact-sequences-and-the-snake-lemma.md)). A **short exact sequence** is $`0 \to M' \to M \to M'' \to 0`$.
- A **projective** module lets maps lift along surjections; an **injective** module lets maps extend along inclusions ([Projective, injective and flat](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/02-projective-injective-and-flat-modules.md)). Every module embeds in an injective one ([Injective envelopes](03-injective-envelopes-and-enough-injectives.md)).
- A **complex** is a chain of maps where any two in a row compose to 0; its **cohomology** $`H^n`$ is kernel over image at spot n ([Complexes in an abelian category](05-complexes-chain-homotopy-and-mapping-cones.md)).

New words, one sentence each:

- A **category** is a collection of objects with arrows between them that compose, such as A-modules and A-linear maps.
- A **functor** F sends objects to objects and arrows to arrows, keeping composition. It is **additive** when it keeps sums of arrows.
- F is **left exact** when it turns $`0 \to M' \to M \to M''`$ into an exact $`0 \to F(M') \to F(M) \to F(M'')`$, but may lose the last arrow's surjectivity ([Exact functors](02-exact-functors-limits-and-the-embedding-theorem.md)). **Right exact** is the mirror image.
- A **natural transformation** $`f : T \to S`$ is one map $`T(M) \to S(M)`$ for each object, commuting with every arrow.
- A **universal property** defines an object by the unique arrow it has to (or from) every rival, so it is fixed up to one isomorphism.
- Two functors are **adjoint** when arrows $`F(M) \to N`$ match arrows $`M \to G(N)`$ one for one. A right adjoint, such as $`\mathrm{Hom}(M, -)`$, is always left exact; a left adjoint, such as $`M \otimes -`$, right exact.

The definition. Take a left exact additive functor F and an **injective resolution** $`0 \to M \to I^0 \to I^1 \to I^2 \to \cdots`$, an exact sequence of injectives. Drop M and apply F:

```math
R^nF(M) = H^n\big(0 \to F(I^0) \to F(I^1) \to F(I^2) \to \cdots\big)
```

**Read it aloud:** the n-th right derived functor of F at M is the n-th gap after F is applied to an injective resolution of M.

For a right exact F, resolve by projectives $`\cdots \to P_1 \to P_0 \to M \to 0`$ and take $`L_nF(M) = H_n(\cdots \to F(P_1) \to F(P_0) \to 0)`$, the **left derived functors**. The three named cases:

```math
\mathrm{Ext}^n_R(M, N) = R^n\,\mathrm{Hom}_R(M, -)(N), \qquad \mathrm{Tor}_n^R(M, N) = L_n(M \otimes_R -)(N), \qquad H^n(X, \mathcal{F}) = R^n\Gamma(X, -)(\mathcal{F})
```

**Read it aloud:** Ext derives Hom out of M, Tor derives tensoring with M, and sheaf cohomology derives global sections Γ.

A **δ-functor** is a list $`T^0, T^1, T^2, \ldots`$ of additive functors with, for each short exact sequence, **connecting maps** $`\delta : T^n(M'') \to T^{n+1}(M')`$ making this long sequence exact, and natural in the sequence:

```math
0 \to T^0(M') \to T^0(M) \to T^0(M'') \xrightarrow{\;\delta\;} T^1(M') \to T^1(M) \to T^1(M'') \xrightarrow{\;\delta\;} T^2(M') \to \cdots
```

**Read it aloud:** each short exact sequence becomes one long exact sequence, the connecting maps carrying each level up to the next.

A δ-functor T is **universal** when every natural transformation $`T^0 \to S^0`$, into any δ-functor S, extends in exactly one way to maps $`T^n \to S^n`$ that commute with δ. A functor T is **effaceable** when every M embeds in some I with $`T(I) = 0`$.

```math
T^n \text{ effaceable for every } n \ge 1 \;\Longrightarrow\; T \text{ is universal}, \qquad \text{so } R^nF \text{ is the unique universal } \delta\text{-functor with } R^0F = F
```

**Read it aloud:** if every higher piece can be killed by embedding into a bigger object, the δ-functor is universal; derived functors are such, so they are the only extension of F with long exact sequences.

The working tool is **dimension shifting**. Embed $`0 \to M \to I \to Q \to 0`$ with I injective. Then, for $`n \ge 1`$,

```math
R^1F(M) = \mathrm{coker}\big(F(I) \to F(Q)\big), \qquad R^{n+1}F(M) \cong R^nF(Q)
```

**Read it aloud:** the first derived functor is what F of the quotient has beyond F of the injective, and each higher one moves down a degree onto the quotient.

For Ext in the first slot the arrows reverse, so map a projective onto M instead: from $`0 \to K \to P \to M \to 0`$ with P projective, $`\mathrm{Ext}^1(M, N) = \mathrm{coker}(\mathrm{Hom}(P, N) \to \mathrm{Hom}(K, N))`$ and $`\mathrm{Ext}^{n+1}(M, N) \cong \mathrm{Ext}^n(K, N)`$ for $`n \ge 1`$.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`A = \mathbb{F}_2[x]/(x^2)`$ | the ring: 0, 1, x, 1 + x, with x · x = 0 | the reflection group's algebra mod 2 | $`x^3 = 0`$ instead: same pattern, two alternating maps |
| $`\mathbb{F}_2`$ | the module where x acts as 0 | $`A/(x)`$ | — |
| $`K`$ | the kernel of $`A \to \mathbb{F}_2`$, the ideal of multiples of x | $`\{0, x\}`$, again a copy of $`\mathbb{F}_2`$ | — |
| $`F`$ | a left (or right) exact additive functor | $`\mathrm{Hom}_A(-, \mathbb{F}_2)`$ | — |
| $`I^n`$, $`P_n`$ | injective and projective resolution pieces | every one is A; every map is × x | over $`\mathbb{F}_2[x]`$ the pieces stop at $`P_1`$ |
| $`M`$, $`N`$; $`M' \to M \to M''`$ | the modules being measured; the three terms of a short exact sequence | $`M = N = \mathbb{F}_2`$; $`K \to A \to \mathbb{F}_2`$ | — |
| $`R^nF`$, $`L_nF`$; $`\mathrm{Ext}^n`$, $`\mathrm{Tor}_n`$, $`H^n(X, \mathcal{F})`$ | right and left derived functors; derived Hom, derived tensor, derived global sections Γ of a sheaf $`\mathcal{F}`$ on a space X | Ext and Tor are both $`\mathbb{F}_2`$ for every n | — |
| $`T^n`$, $`S^n`$ | the pieces of two δ-functors | $`T^n = \mathrm{Ext}^n_A(\mathbb{F}_2, -)`$ | — |
| $`\delta`$ | the connecting map, one level up | an isomorphism $`\mathrm{Ext}^n \to \mathrm{Ext}^{n+1}`$ here | — |
| $`f^n`$ | the extended maps $`T^n \to S^n`$ | forced by $`f^0`$ | — |
| $`Q`$ | the quotient after embedding M in an injective | $`A/\{0, x\} = \mathbb{F}_2`$ | — |
| $`n`$ | the degree | 0 to 7 in the check | over A, never stops |

### When it holds

- **The resolution is projective (or injective).** Stop at the module K, which is not projective, and Ext² reads 0 instead of $`\mathbb{F}_2`$.
- **F is additive.** Additivity makes F send a chain homotopy to a chain homotopy, which is what makes the answer independent of the resolution. A functor that is not additive, such as $`M \mapsto M \otimes M`$, has no derived functors in this sense.
- **There are enough injectives (or projectives).** Every module embeds in an injective one, which is what both the definition and effaceability need. In abelian categories without them, such as finite abelian groups, the recipe has nothing to resolve with.
- **Dimension shifting needs a projective or injective middle.** Shift through $`\mathbb{F}_2 \oplus \mathbb{F}_2`$, which is neither over A, and Ext¹ reads 0 instead of $`\mathbb{F}_2`$.
- **Finite length is a property of the ring, not of the recipe.** Over $`\mathbb{Z}`$ or $`\mathbb{F}_2[x]`$, Ext stops after degree 1. Over A it never does: A has infinite **global dimension** (the longest projective resolution a module needs; [Global dimension](../13-Ring%20Constructions/08-global-dimension-of-rings.md)).

---

## Why it works

### Step 0: the loss sits at the end, so measure it there

A left exact functor keeps the start of a short exact sequence and can lose the end. For $`0 \to K \to A \to \mathbb{F}_2 \to 0`$ and $`F = \mathrm{Hom}_A(-, \mathbb{F}_2)`$, the arrows reverse to $`0 \to \mathrm{Hom}(\mathbb{F}_2, \mathbb{F}_2) \to \mathrm{Hom}(A, \mathbb{F}_2) \to \mathrm{Hom}(K, \mathbb{F}_2)`$. The last map is 0, not onto. Something is missing.

Injective objects (and, for reversed arrows, projective ones) are objects on which F loses nothing: a short exact sequence that starts with an injective splits, and an additive F keeps split sequences exact. So replace M by a resolution made of them. F keeps that chain intact term by term, and the gaps in the result record exactly what F lost on M.

### Step 1: the answer does not depend on the resolution

Two injective resolutions of M are joined by maps lifting the identity on M, and any two such lifts differ by a chain homotopy. An additive F keeps chain homotopies, so the gaps agree. This is the comparison theorem. [Tor](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/04-free-resolutions-and-tor.md) proves it for projective resolutions and [Sheaf cohomology](../08-Sheaf%20Cohomology%20and%20Differentials/05-sheaf-cohomology-as-a-derived-functor.md) for injective ones. The same proof makes $`R^nF`$ a functor: a map $`M \to N`$ lifts to the resolutions, uniquely up to homotopy.

### Step 2: the long exact sequence

Given $`0 \to M' \to M \to M'' \to 0`$, the **horseshoe lemma** builds resolutions of the three that form a short exact sequence of complexes. [Sheaf cohomology](../08-Sheaf%20Cohomology%20and%20Differentials/05-sheaf-cohomology-as-a-derived-functor.md) does this step. Each row splits, because its first term is injective, and F keeps split sequences exact. So F gives a short exact sequence of complexes. The snake lemma turns that into the long exact sequence, with δ as the connecting map.

So $`(R^nF)`$ is a δ-functor with $`R^0F = F`$. The last fact holds because F is left exact: $`R^0F(M) = \ker(F(I^0) \to F(I^1)) = F(M)`$.

### Step 3: derived functors vanish on injectives

An injective I is its own resolution: $`0 \to I \to I \to 0 \to 0 \to \cdots`$. Apply F and there is nothing after degree 0. So $`R^nF(I) = 0`$ for $`n \ge 1`$. With enough injectives, every M embeds in some I, so each $`R^nF`$ with $`n \ge 1`$ is effaceable.

On the house example, A is injective as a module over itself. The check confirms this by **Baer's test**: every A-linear map from an ideal of A into A extends to all of A. The ideals are 0, $`\{0, x\}`$ and A. Then $`\mathrm{Ext}^n_A(\mathbb{F}_2, A) = 0`$ for $`n \ge 1`$, and the code prints $`[1, 0, 0, 0, 0]`$ for the dimensions in degrees 0 to 4. The module $`\mathbb{F}_2`$ fails Baer's test, so it is not injective over A. It is not projective either: the identity of $`\mathbb{F}_2`$ does not lift through $`A \to \mathbb{F}_2`$.

### Step 4: Grothendieck's theorem, effaceable means universal

Take T with $`T^n`$ effaceable for $`n \ge 1`$, any δ-functor S, and a natural transformation $`f^0 : T^0 \to S^0`$. Build $`f^1`$ on M.

1. Embed $`0 \to M \to I \to Q \to 0`$ with $`T^1(I) = 0`$.
2. T's long sequence then ends $`T^0(I) \to T^0(Q) \to T^1(M) \to 0`$. So $`T^1(M)`$ is a quotient of $`T^0(Q)`$.
3. S's sequence gives $`S^0(I) \to S^0(Q) \xrightarrow{\delta} S^1(M)`$, and that composite is 0.
4. So $`\delta \circ f^0(Q)`$ kills the image of $`T^0(I)`$ and passes to the quotient. That is $`f^1(M) : T^1(M) \to S^1(M)`$.
5. It is the only choice. Any $`f^1`$ commuting with δ must agree with this one on $`T^0(Q)`$, and $`T^0(Q)`$ maps onto $`T^1(M)`$.

For $`n \ge 1`$ the same embedding gives $`T^{n+1}(M) \cong T^n(Q)`$, since both $`T^n(I)`$ and $`T^{n+1}(I)`$ are 0. So induction on n builds every $`f^n`$.

<details>
<summary>Detailed proof: f¹ does not depend on the embedding, and is natural</summary>

Take two embeddings $`M \to I_1`$ and $`M \to I_2`$, with quotients $`Q_1`$ and $`Q_2`$. Embed M diagonally into $`I_1 \oplus I_2`$, with quotient $`Q_3`$. The projections $`I_1 \oplus I_2 \to I_k`$ fix M, so they induce maps $`Q_3 \to Q_k`$ and a map between the two short exact sequences.

Write $`q_k : Q_3 \to Q_k`$ for these maps and $`\delta_k`$ for the connecting map of the k-th sequence. Naturality of $`f^0`$ and of δ gives

$`\displaystyle \delta_k \circ f^0(Q_k) \circ T^0(q_k) = \delta_k \circ S^0(q_k) \circ f^0(Q_3) = \delta_3 \circ f^0(Q_3)`$

T's connecting maps satisfy the same rule, and $`T^0(Q_3)`$ maps onto $`T^1(M)`$. So the $`f^1`$ built from $`Q_3`$ equals the one built from $`Q_k`$, for k = 1 and k = 2. Hence the two are equal.

For naturality, take $`u : M \to N`$. Embed N in J and M in $`I \oplus J`$ by $`m \mapsto (\iota(m), j(u(m)))`$. The projection to J is a map of short exact sequences over u. Naturality of $`f^0`$ and of both δ's then gives $`f^1(N) \circ T^1(u) = S^1(u) \circ f^1(M)`$.

Commuting with δ for a general short exact sequence $`0 \to M' \to M \to M'' \to 0`$: embed M in I, so M' also embeds in I. Compare the two sequences $`0 \to M' \to M \to M'' \to 0`$ and $`0 \to M' \to I \to I/M' \to 0`$, joined by the identity on M'. Naturality of δ in each functor reduces the square to the definition of $`f^1(M')`$.

</details>

So two universal δ-functors that agree at degree 0 are joined by a unique isomorphism. Derived functors are universal by Steps 2 and 3. **That is why every correct method gives the same Ext**: resolutions of the first slot, resolutions of the second, extensions, or a long exact sequence. Each produces a universal δ-functor extending Hom.

### Step 5: dimension shifting on the house example

The short exact sequence is $`0 \to K \to A \to \mathbb{F}_2 \to 0`$, with A projective (it is free) and $`K = \{0, x\}`$.

- An A-linear map $`\varphi : A \to \mathbb{F}_2`$ is fixed by $`\varphi(1)`$, so $`\mathrm{Hom}(A, \mathbb{F}_2)`$ has 2 members.
- Restricted to K it gives $`\varphi(x) = x \cdot \varphi(1) = 0`$, because x acts as 0 on $`\mathbb{F}_2`$. So the restriction map is 0.
- Its cokernel is all of $`\mathrm{Hom}(K, \mathbb{F}_2)`$, which has 2 members. So $`\mathrm{Ext}^1_A(\mathbb{F}_2, \mathbb{F}_2) = \mathbb{F}_2`$.
- x acts as 0 on K too, since x · x = 0. So K is a copy of $`\mathbb{F}_2`$, and $`\mathrm{Ext}^{n+1}(\mathbb{F}_2, \mathbb{F}_2) \cong \mathrm{Ext}^n(K, \mathbb{F}_2) = \mathrm{Ext}^n(\mathbb{F}_2, \mathbb{F}_2)`$ for $`n \ge 1`$.

Induction from Ext¹ gives $`\mathbb{F}_2`$ in every degree. No resolution was written down. Over $`\mathbb{F}_2[x]`$ the same sequence reads $`0 \to x\,\mathbb{F}_2[x] \to \mathbb{F}_2[x] \to \mathbb{F}_2 \to 0`$. There the kernel $`x\,\mathbb{F}_2[x]`$ is free, so $`\mathrm{Ext}^{n+1} \cong \mathrm{Ext}^n(\text{free}) = 0`$ for $`n \ge 1`$, and Ext stops at degree 1.

### Step 6: the second slot gives the same answer

Ext can also be computed as $`R^n\,\mathrm{Hom}_A(\mathbb{F}_2, -)`$, by an injective resolution of the second $`\mathbb{F}_2`$. Since A is injective (Step 3), one is $`0 \to \mathbb{F}_2 \to A \xrightarrow{\times x} A \xrightarrow{\times x} A \to \cdots`$, with $`\mathbb{F}_2`$ sent onto $`\{0, x\}`$.

$`\mathrm{Hom}_A(\mathbb{F}_2, A)`$ has 2 members: 0 and the map $`1 \mapsto x`$, since 1 must go to an element that x kills. Composing with × x gives $`x \cdot x = 0`$. So every map is 0 again, and every gap is $`\mathbb{F}_2`$. The two slots agreeing is the **balancing theorem**, and Step 4 explains it: both are universal δ-functors extending the same Hom.

### Step 7: acyclic resolutions are enough

An object J is **F-acyclic** when $`R^nF(J) = 0`$ for all $`n \ge 1`$. Dimension shifting proves that a resolution by F-acyclic objects computes $`R^nF`$ as well as an injective one. This is how the recipe is used in practice. Tor is computed with flat modules, sheaf cohomology with flasque sheaves (every restriction map onto) or with the Čech complex of an open cover, as on [Sheaf cohomology](../08-Sheaf%20Cohomology%20and%20Differentials/05-sheaf-cohomology-as-a-derived-functor.md), and here free A-modules.

The same recipe with $`F = \mathbb{F}_2 \otimes_A -`$ gives Tor. Tensoring A with $`\mathbb{F}_2`$ gives $`A/xA = \mathbb{F}_2`$, and × x becomes 0. So $`\mathrm{Tor}^A_n(\mathbb{F}_2, \mathbb{F}_2) = \mathbb{F}_2`$ for every n as well.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| the ring | 0, 1, x, 1 + x; x · x = 0 | A has 4 members |
| resolve $`\mathbb{F}_2`$ | $`\cdots A \xrightarrow{\times x} A \xrightarrow{\times x} A \to \mathbb{F}_2`$ | each kernel is $`\{0, x\}`$, size 2, never 0 |
| $`\mathrm{Hom}_A(A, \mathbb{F}_2)`$ | φ fixed by φ(1) | 2 maps: a copy of $`\mathbb{F}_2`$ |
| apply Hom to × x | $`\varphi(x \cdot a) = x \cdot \varphi(a) = 0`$ | every map in the complex is 0 |
| gaps | kernel $`\mathbb{F}_2`$ over image 0 | dimension 1 in each degree |
| second slot | $`\mathrm{Hom}_A(\mathbb{F}_2, A) = \{0, 1 \mapsto x\}`$, then $`x \cdot x = 0`$ | dimension 1 in each degree |
| shift | $`\mathrm{Hom}(A, \mathbb{F}_2) \to \mathrm{Hom}(K, \mathbb{F}_2)`$ is 0; K is a copy of $`\mathbb{F}_2`$ | Ext¹ dimension 1, then all degrees |
| over $`\mathbb{Z}`$ | $`\mathbb{Z}/2 \xrightarrow{\times 2 = 0} \mathbb{Z}/2`$, then nothing | dimensions 1, 1, 0, 0, … |
| over $`\mathbb{F}_2[x]`$ | $`\mathbb{F}_2 \xrightarrow{x = 0} \mathbb{F}_2`$, then nothing | dimensions 1, 1, 0, 0, … |
| answer | three roads agree for n = 0 to 7 | **$`\mathrm{Ext}^n_A(\mathbb{F}_2, \mathbb{F}_2) = \mathbb{F}_2`$ for every n** |

Over A the module $`\mathbb{F}_2`$ has a nonzero Ext in every degree, so no finite resolution of it exists, while over $`\mathbb{Z}`$ and $`\mathbb{F}_2[x]`$ two steps suffice.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Stop the resolution at $`0 \to K \to A \to \mathbb{F}_2 \to 0`$ | $`\mathrm{Ext}^2 = 0`$, not $`\mathbb{F}_2`$ | K is not projective over A, so it must be resolved too |
| Keep M in the complex before applying Hom | $`\mathrm{Ext}^0 = 0`$, not $`\mathbb{F}_2`$ | the augmented chain is exact at the start; M must be dropped |
| Shift through $`0 \to \mathbb{F}_2 \to \mathbb{F}_2 \oplus \mathbb{F}_2 \to \mathbb{F}_2 \to 0`$ | $`\mathrm{Ext}^1 = 0`$, not $`\mathbb{F}_2`$ | the middle is not projective, so its own Ext¹ is not 0 |
| Borrow the answer from $`\mathbb{F}_2[x]`$ | $`\mathrm{Ext}^2 = 0`$, not $`\mathbb{F}_2`$ | over A, x is a zero divisor, so the kernel of × x never vanishes |

The code prints all four.

---

## Code, from first principles, and it actually runs

The code writes each A-module as a vector space over $`\mathbb{F}_2`$ with the matrix of "multiply by x". It finds every A-linear map by listing all matrices and keeping those that commute with x. It then reaches $`\mathrm{Ext}^n_A(\mathbb{F}_2, \mathbb{F}_2)`$ for n = 0 to 7 by three roads through three different exact sequences: the projective resolution, the injective resolution, and dimension shifting. The shift road finds each kernel and its x-action for itself and computes one Ext¹ per degree. The roads share only the routines that list Hom sets and take cohomology. Tor is computed the same way, on cosets of $`xA`$. The code also runs Baer's test, the vanishing on A, the first connecting map, the contrast with $`\mathbb{Z}`$ and $`\mathbb{F}_2[x]`$, and the four mistakes.

### Python

```python
# Derived functors and delta-functors -- the check behind the card.  Nothing is imported.
# The ring A = F2[x]/(x^2) has four members 0, 1, x, 1 + x.  An A-module is a
# pair (dim, X): a vector space over F2 and the matrix X of "multiply by x".
# Ext^n_A(F2, F2) by three roads through three different sequences: a projective
# resolution with Hom(-, F2), an injective resolution with Hom(F2, -), and
# dimension shifting, one kernel at a time, starting from 0 -> K -> A -> F2 -> 0.  Then Tor, the rings Z and F2[x],
# the vanishing that makes Ext universal, and four ways to get it wrong.

def mul(P, Q):
    return [[sum(P[i][k] * Q[k][j] for k in range(len(Q))) % 2 for j in range(len(Q[0]))] for i in range(len(P))]

def mats(r, c):                          # every r x c matrix over F2
    return [[[(code >> (i * c + j)) & 1 for j in range(c)] for i in range(r)] for code in range(2 ** (r * c))]

def homs(M, N):                          # A-linear maps M -> N: F X_M = X_N F, found by listing every matrix
    return [F for F in mats(N[0], M[0]) if mul(F, M[1]) == mul(N[1], F)]

def key(F):
    return tuple(map(tuple, F))

def log2(n):
    return n.bit_length() - 1

def cohomology(groups, maps):            # dims of ker(maps[n]) / im(maps[n-1]); the last group maps to 0
    dims = []
    for n, G in enumerate(groups):
        zero = None if n == len(maps) else key([[0] * len(maps[n](G[0])[0])] * len(maps[n](G[0])))
        ker = len(G) if n == len(maps) else sum(1 for g in G if key(maps[n](g)) == zero)
        im = 1 if n == 0 else len({key(maps[n - 1](g)) for g in groups[n - 1]})
        dims.append(log2(ker) - log2(im))
    return dims

F2 = (1, [[0]])                          # x acts as 0
A = (2, [[0, 0], [1, 0]])                # basis 1, x: x * 1 = x, x * x = 0
S = (2, [[0, 0], [0, 0]])                # F2 + F2, side by side
eps, first = [[1, 0]], [[1], [0]]       # A -> F2 (x -> 0), F2 -> S (first slot)
X, TOP = A[1], 7

print("ring A = F2[x]/(x^2):", len(mats(2, 1)), "members; x times x is zero:", mul(X, X) == [[0, 0], [0, 0]])
print("sizes: Hom(A,F2) =", len(homs(A, F2)), " Hom(F2,A) =", len(homs(F2, A)), " Hom(A,A) =", len(homs(A, A)))
vecs = mats(2, 1)                        # exactness of ... -> A --x--> A --x--> A --eps--> F2 -> 0
ker_x = {key(v) for v in vecs if mul(X, v) == [[0], [0]]}
im_x = {key(mul(X, v)) for v in vecs}
ker_eps = {key(v) for v in vecs if mul(eps, v) == [[0]]}
print("resolution: ker(eps) = im(x):", ker_eps == im_x, " ker(x) = im(x):", ker_x == im_x, " size", len(im_x), "= {0, x}")
assert ker_eps == im_x and ker_x == im_x and len(ker_x) == 2

def kernel(e):                           # ker(e : A -> M): its x-action and its inclusion into A
    vs = [v for v in vecs if not any(map(any, mul(e, v)))]
    v, xv = max(vs), mul(X, max(vs))
    assert len(vs) == 2 and xv in ([[0], [0]], v)          # one-dimensional, and x maps it into itself
    return (1, [[0 if xv == [[0], [0]] else 1]]), v

K, iota = kernel(eps)                    # K = ker(eps), found, not typed in
print(f"K = ker(eps) is spanned by {iota} in the basis 1, x;  x acts on K as {K[1]};  same as on F2: {K == F2}")
assert K == F2 and iota == [[0], [1]]

def ext_by_projective(N, top=TOP):      # Hom(A, N) --(. x)--> Hom(A, N) --> ..., one spare term
    return cohomology([homs(A, N)] * (top + 2), [lambda f: mul(f, X)] * (top + 1))[:top + 1]

def ext_by_injective(M, top=TOP):       # 0 -> F2 --iota--> A --x--> A --x--> ...; apply Hom(M, -)
    return cohomology([homs(M, A)] * (top + 2), [lambda g: mul(X, g)] * (top + 1))[:top + 1]

proj, inj = ext_by_projective(F2), ext_by_injective(F2)
shift, cover = [log2(len(homs(F2, F2)))], eps            # Ext^0 = Hom(F2, F2), listed
for n in range(1, TOP + 1):              # Ext^n(F2) = Ext^1(M), M the kernel found one step earlier
    Kn, inc = kernel(cover)              # 0 -> Kn -> A -> M -> 0, then Ext^1(M) = coker(Hom(A) -> Hom(Kn))
    shift.append(cohomology([homs(A, F2), homs(Kn, F2)], [lambda f: mul(f, inc)])[1])
    cover = next(g for g in homs(A, Kn) if len({key(mul(g, v)) for v in vecs}) == 2 ** Kn[0])

def vec_coset(v, sub):                   # canonical member of v + sub
    return min(tuple((a + b) % 2 for a, b in zip(v, w)) for w in sub)

xA = [tuple(r[0] for r in mul(X, v)) for v in vecs]       # Tor_n(F2, F2) = homology of A/xA --x--> A/xA
cos = sorted({vec_coset(tuple(r[0] for r in v), xA) for v in vecs})
dx = lambda c: vec_coset(tuple(r[0] for r in mul(X, [[c[0]], [c[1]]])), xA)
tor = [log2(sum(1 for c in cos if dx(c) == vec_coset((0, 0), xA)) if n else len(cos))
       - log2(len({dx(c) for c in cos})) for n in range(TOP + 1)]

def length_one(size, times):             # over Z or F2[x]: Hom(R, N) = N and 0 -> R --times--> R -> N
    return cohomology([list(range(size))] * 2, [lambda a: [[times * a % size]]])
ext_z = length_one(2, 2) + [0] * (TOP - 1)                       # Z/2 over Z: Z/2 --x2--> Z/2
ext_kx = length_one(2, 0) + [0] * (TOP - 1)                      # F2 over F2[x]: x acts as 0
print("dimension over F2 of Ext^n(F2, F2), and of Tor_n(F2, F2) over A")
print("n   over Z   over F2[x]   over A: projective injective shift   Tor over A")
for n in range(TOP + 1):
    print(f"{n}   {ext_z[n]}        {ext_kx[n]}                    {proj[n]}         {inj[n]}       {shift[n]}       {tor[n]}")
assert proj == inj == shift == tor == [1] * (TOP + 1)
assert ext_z[2] == ext_kx[2] == 0 and ext_z[:2] == ext_kx[:2] == [1, 1] and proj[2] == 1

def extends(J, inc, T):                  # does every A-map J -> T extend along J --inc--> A?
    return {key(mul(f, inc)) for f in homs(A, T)} == {key(g) for g in homs(J, T)}
ideals = [((1, [[0]]), iota), (A, [[1, 0], [0, 1]])]           # (x) and A; 0 extends trivially
inj_A, inj_F2 = all(extends(J, i, A) for J, i in ideals), all(extends(J, i, F2) for J, i in ideals)
proj_F2 = any(mul(eps, g) == [[1]] for g in homs(F2, A))        # does F2 -> F2 lift through A?
print("Baer test: A injective:", inj_A, " F2 injective:", inj_F2, " F2 projective:", proj_F2)
assert inj_A and not inj_F2 and not proj_F2
vanish_A = ext_by_projective(A, 4)                               # Ext^n(F2, A): A is injective
vanish_P = cohomology([homs(A, F2)], [])                         # Ext^n(A, F2): A is projective
print("effaceable: Ext^n(F2, A) for n = 0..4:", vanish_A, " Ext^0(A, F2):", vanish_P[0], "and A resolves itself")
assert vanish_A == [1, 0, 0, 0, 0]
i_star = len({key(mul(iota, g)) for g in homs(F2, F2)})          # Hom(F2,F2) -> Hom(F2,A)
p_star = len({key(mul(eps, g)) for g in homs(F2, A)})            # Hom(F2,A) -> Hom(F2,F2)
delta0 = proj[0] - log2(p_star)                                  # rank of delta forced by exactness
print("long exact sequence of 0 -> F2 -> A -> F2 -> 0: rank iota_* =", log2(i_star),
      " rank pi_* =", log2(p_star), " rank delta_0 =", delta0, "= dim Ext^1 =", proj[1])
assert log2(i_star) == 1 and delta0 == proj[1] and vanish_A[1] == 0

bad_res = cohomology([homs(A, F2), homs(K, F2)], [lambda f: mul(f, iota)]) + [0]   # 0 -> K -> A: no P_2
aug = cohomology([homs(F2, F2)] + [homs(A, F2)] * 3, [lambda f: mul(f, eps)] + [lambda f: mul(f, X)] * 2)
split = cohomology([homs(S, F2), homs(F2, F2)], [lambda f: mul(f, first)])[1]
print("mistake 1, stop at the non-projective K: Ext^2 =", bad_res[2], "not", proj[2])
print("mistake 2, keep M in the complex: Ext^0 =", aug[0], "not", proj[0])
print("mistake 3, shift through F2 + F2, not A: Ext^1 =", split, "not", proj[1])
print("mistake 4, borrow the F2[x] answer: Ext^2 =", ext_kx[2], "not", proj[2])
assert bad_res[:2] == proj[:2] and aug[0] == 0 and split == 0 and ext_kx[2] != proj[2]
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
ring A = F2[x]/(x^2): 4 members; x times x is zero: True
sizes: Hom(A,F2) = 2  Hom(F2,A) = 2  Hom(A,A) = 4
resolution: ker(eps) = im(x): True  ker(x) = im(x): True  size 2 = {0, x}
K = ker(eps) is spanned by [[0], [1]] in the basis 1, x;  x acts on K as [[0]];  same as on F2: True
dimension over F2 of Ext^n(F2, F2), and of Tor_n(F2, F2) over A
n   over Z   over F2[x]   over A: projective injective shift   Tor over A
0   1        1                    1         1       1       1
1   1        1                    1         1       1       1
2   0        0                    1         1       1       1
3   0        0                    1         1       1       1
4   0        0                    1         1       1       1
5   0        0                    1         1       1       1
6   0        0                    1         1       1       1
7   0        0                    1         1       1       1
Baer test: A injective: True  F2 injective: False  F2 projective: False
effaceable: Ext^n(F2, A) for n = 0..4: [1, 0, 0, 0, 0]  Ext^0(A, F2): 1 and A resolves itself
long exact sequence of 0 -> F2 -> A -> F2 -> 0: rank iota_* = 1  rank pi_* = 0  rank delta_0 = 1 = dim Ext^1 = 1
mistake 1, stop at the non-projective K: Ext^2 = 0 not 1
mistake 2, keep M in the complex: Ext^0 = 0 not 1
mistake 3, shift through F2 + F2, not A: Ext^1 = 0 not 1
mistake 4, borrow the F2[x] answer: Ext^2 = 0 not 1
ALL CHECKS PASS
```

### Rust

```rust
// Derived functors and delta-functors -- the check behind the card.  std only.
// The ring A = F2[x]/(x^2) has four members 0, 1, x, 1 + x.  An A-module is a
// pair (dim, X): a vector space over F2 and the matrix X of "multiply by x".
// Ext^n_A(F2, F2) by three roads through three different sequences: a projective
// resolution with Hom(-, F2), an injective resolution with Hom(F2, -), and
// dimension shifting, one kernel at a time, starting from 0 -> K -> A -> F2 -> 0.  Then Tor, the rings Z and F2[x],
// the vanishing that makes Ext universal, and four ways to get it wrong.
use std::collections::BTreeSet;

type Mat = Vec<Vec<u8>>;
type Map<'a> = Box<dyn Fn(&Mat) -> Mat + 'a>;
struct Module { dim: usize, x: Mat }

fn mul(p: &Mat, q: &Mat) -> Mat {
    (0..p.len()).map(|i| (0..q[0].len()).map(|j| (0..q.len()).map(|k| p[i][k] * q[k][j]).sum::<u8>() % 2).collect()).collect()
}
fn mats(r: usize, c: usize) -> Vec<Mat> { // every r x c matrix over F2
    (0..1usize << (r * c)).map(|code| (0..r).map(|i| (0..c).map(|j| ((code >> (i * c + j)) & 1) as u8).collect()).collect()).collect()
}
fn homs(m: &Module, n: &Module) -> Vec<Mat> { // A-linear maps M -> N: F X_M = X_N F
    mats(n.dim, m.dim).into_iter().filter(|f| mul(f, &m.x) == mul(&n.x, f)).collect()
}
fn log2(n: usize) -> i64 { (usize::BITS - 1 - n.leading_zeros()) as i64 }
fn zero_like(m: &Mat) -> Mat { vec![vec![0; m[0].len()]; m.len()] }

fn cohomology(groups: &[Vec<Mat>], maps: &[Map]) -> Vec<i64> { // dims of ker(maps[n]) / im(maps[n-1])
    let mut dims = vec![];
    for (n, g) in groups.iter().enumerate() {
        let ker = if n == maps.len() { g.len() } else {
            let z = zero_like(&maps[n](&g[0]));
            g.iter().filter(|f| maps[n](f) == z).count()
        };
        let im = if n == 0 { 1 } else { groups[n - 1].iter().map(|f| maps[n - 1](f)).collect::<BTreeSet<_>>().len() };
        dims.push(log2(ker) - log2(im));
    }
    dims
}
fn rep<'a>(f: impl Fn(&Mat) -> Mat + Clone + 'a, k: usize) -> Vec<Map<'a>> {
    (0..k).map(|_| Box::new(f.clone()) as Map).collect()
}
fn tf(b: bool) -> &'static str { if b { "True" } else { "False" } }
fn list(v: &[i64]) -> String { format!("[{}]", v.iter().map(|d| d.to_string()).collect::<Vec<_>>().join(", ")) }
fn mat(m: &Mat) -> String { format!("[{}]", m.iter().map(|r| format!("[{}]", r.iter().map(|d| d.to_string()).collect::<Vec<_>>().join(", "))).collect::<Vec<_>>().join(", ")) }

fn main() {
    let f2 = Module { dim: 1, x: vec![vec![0]] };
    let a = Module { dim: 2, x: vec![vec![0, 0], vec![1, 0]] };
    let s = Module { dim: 2, x: vec![vec![0, 0], vec![0, 0]] };
    let eps: Mat = vec![vec![1, 0]];
    let first: Mat = vec![vec![1], vec![0]];
    let x = a.x.clone();
    let top = 7usize;

    println!("ring A = F2[x]/(x^2): {} members; x times x is zero: {}", mats(2, 1).len(), tf(mul(&x, &x) == vec![vec![0, 0], vec![0, 0]]));
    println!("sizes: Hom(A,F2) = {}  Hom(F2,A) = {}  Hom(A,A) = {}", homs(&a, &f2).len(), homs(&f2, &a).len(), homs(&a, &a).len());
    let vecs = mats(2, 1);
    let ker_x: BTreeSet<Mat> = vecs.iter().filter(|v| mul(&x, v) == vec![vec![0], vec![0]]).cloned().collect();
    let im_x: BTreeSet<Mat> = vecs.iter().map(|v| mul(&x, v)).collect();
    let ker_eps: BTreeSet<Mat> = vecs.iter().filter(|v| mul(&eps, v) == vec![vec![0]]).cloned().collect();
    println!("resolution: ker(eps) = im(x): {}  ker(x) = im(x): {}  size {} = {{0, x}}", tf(ker_eps == im_x), tf(ker_x == im_x), im_x.len());
    assert!(ker_eps == im_x && ker_x == im_x && ker_x.len() == 2);
    let kernel = |e: &Mat| -> (Module, Mat) {  // ker(e : A -> M): its x-action and its inclusion into A
        let vs: Vec<Mat> = vecs.iter().filter(|v| mul(e, v).iter().all(|r| r.iter().all(|&b| b == 0))).cloned().collect();
        let v = vs.iter().max().unwrap().clone();
        let xv = mul(&x, &v);
        let z = vec![vec![0], vec![0]];
        assert!(vs.len() == 2 && (xv == z || xv == v));  // one-dimensional, and x maps it into itself
        (Module { dim: 1, x: vec![vec![if xv == z { 0 } else { 1 }]] }, v)
    };
    let (k, iota) = kernel(&eps);             // K = ker(eps), found, not typed in
    let same = k.dim == f2.dim && k.x == f2.x;
    println!("K = ker(eps) is spanned by {} in the basis 1, x;  x acts on K as {};  same as on F2: {}", mat(&iota), mat(&k.x), tf(same));
    assert!(same && iota == vec![vec![0], vec![1]]);

    let ext_by_projective = |n: &Module, t: usize| {
        let xx = x.clone();
        cohomology(&vec![homs(&a, n); t + 2], &rep(move |f: &Mat| mul(f, &xx), t + 1))[..t + 1].to_vec()
    };
    let ext_by_injective = |m: &Module, t: usize| {
        let xx = x.clone();
        cohomology(&vec![homs(m, &a); t + 2], &rep(move |g: &Mat| mul(&xx, g), t + 1))[..t + 1].to_vec()
    };
    let proj = ext_by_projective(&f2, top);
    let inj = ext_by_injective(&f2, top);
    let mut shift = vec![log2(homs(&f2, &f2).len())];  // Ext^0 = Hom(F2, F2), listed
    let mut cover = eps.clone();
    for _ in 1..=top {                        // Ext^n(F2) = Ext^1(M), M the kernel found one step earlier
        let (kn, inc) = kernel(&cover);
        shift.push(cohomology(&[homs(&a, &f2), homs(&kn, &f2)], &rep(move |f: &Mat| mul(f, &inc), 1))[1]);
        cover = homs(&a, &kn).into_iter().find(|g| vecs.iter().map(|v| mul(g, v)).collect::<BTreeSet<_>>().len() == 1 << kn.dim).unwrap();
    }

    let to_t = |v: &Mat| -> Vec<u8> { v.iter().map(|r| r[0]).collect() };
    let xa: Vec<Vec<u8>> = vecs.iter().map(|v| to_t(&mul(&x, v))).collect();
    let coset = |v: &Vec<u8>| -> Vec<u8> { xa.iter().map(|w| v.iter().zip(w).map(|(p, q)| (p + q) % 2).collect::<Vec<u8>>()).min().unwrap() };
    let cos: BTreeSet<Vec<u8>> = vecs.iter().map(|v| coset(&to_t(v))).collect();
    let dx = |c: &Vec<u8>| coset(&to_t(&mul(&x, &vec![vec![c[0]], vec![c[1]]])));
    let z0 = coset(&vec![0, 0]);
    let im_d = cos.iter().map(|c| dx(c)).collect::<BTreeSet<_>>().len();
    let tor: Vec<i64> = (0..=top).map(|n| log2(if n > 0 { cos.iter().filter(|c| dx(c) == z0).count() } else { cos.len() }) - log2(im_d)).collect();

    let length_one = |size: u8, times: u8| {
        let g: Vec<Mat> = (0..size).map(|v| vec![vec![v]]).collect();
        cohomology(&[g.clone(), g], &rep(move |m: &Mat| vec![vec![times * m[0][0] % size]], 1))
    };
    let mut ext_z = length_one(2, 2);
    ext_z.extend(vec![0; top - 1]);
    let mut ext_kx = length_one(2, 0);
    ext_kx.extend(vec![0; top - 1]);
    println!("dimension over F2 of Ext^n(F2, F2), and of Tor_n(F2, F2) over A");
    println!("n   over Z   over F2[x]   over A: projective injective shift   Tor over A");
    for n in 0..=top {
        println!("{}   {}        {}                    {}         {}       {}       {}", n, ext_z[n], ext_kx[n], proj[n], inj[n], shift[n], tor[n]);
    }
    let ones = vec![1i64; top + 1];
    assert!(proj == ones && inj == ones && shift == ones && tor == ones);
    assert!(ext_z[2] == 0 && ext_kx[2] == 0 && ext_z[..2] == [1, 1] && ext_kx[..2] == [1, 1] && proj[2] == 1);

    let extends = |j: &Module, inc: &Mat, t: &Module| {
        homs(&a, t).iter().map(|f| mul(f, inc)).collect::<BTreeSet<_>>() == homs(j, t).into_iter().collect::<BTreeSet<_>>()
    };
    let ideals = [(Module { dim: 1, x: vec![vec![0]] }, iota.clone()), (Module { dim: 2, x: a.x.clone() }, vec![vec![1, 0], vec![0, 1]])];
    let inj_a = ideals.iter().all(|(j, i)| extends(j, i, &a));
    let inj_f2 = ideals.iter().all(|(j, i)| extends(j, i, &f2));
    let proj_f2 = homs(&f2, &a).iter().any(|g| mul(&eps, g) == vec![vec![1]]);
    println!("Baer test: A injective: {}  F2 injective: {}  F2 projective: {}", tf(inj_a), tf(inj_f2), tf(proj_f2));
    assert!(inj_a && !inj_f2 && !proj_f2);
    let vanish_a = ext_by_projective(&a, 4);
    let vanish_p = cohomology(&[homs(&a, &f2)], &[]);
    println!("effaceable: Ext^n(F2, A) for n = 0..4: {}  Ext^0(A, F2): {} and A resolves itself", list(&vanish_a), vanish_p[0]);
    assert!(vanish_a == vec![1, 0, 0, 0, 0]);
    let i_star = homs(&f2, &f2).iter().map(|g| mul(&iota, g)).collect::<BTreeSet<_>>().len();
    let p_star = homs(&f2, &a).iter().map(|g| mul(&eps, g)).collect::<BTreeSet<_>>().len();
    let delta0 = proj[0] - log2(p_star);
    println!("long exact sequence of 0 -> F2 -> A -> F2 -> 0: rank iota_* = {}  rank pi_* = {}  rank delta_0 = {} = dim Ext^1 = {}",
             log2(i_star), log2(p_star), delta0, proj[1]);
    assert!(log2(i_star) == 1 && delta0 == proj[1] && vanish_a[1] == 0);

    let io2 = iota.clone();
    let mut bad_res = cohomology(&[homs(&a, &f2), homs(&k, &f2)], &rep(move |f: &Mat| mul(f, &io2), 1));
    bad_res.push(0);
    let (e2, x2) = (eps.clone(), x.clone());
    let mut aug_maps: Vec<Map> = vec![Box::new(move |f: &Mat| mul(f, &e2))];
    aug_maps.extend(rep(move |f: &Mat| mul(f, &x2), 2));
    let aug = cohomology(&[homs(&f2, &f2), homs(&a, &f2), homs(&a, &f2), homs(&a, &f2)], &aug_maps);
    let fs = first.clone();
    let split = cohomology(&[homs(&s, &f2), homs(&f2, &f2)], &rep(move |f: &Mat| mul(f, &fs), 1))[1];
    println!("mistake 1, stop at the non-projective K: Ext^2 = {} not {}", bad_res[2], proj[2]);
    println!("mistake 2, keep M in the complex: Ext^0 = {} not {}", aug[0], proj[0]);
    println!("mistake 3, shift through F2 + F2, not A: Ext^1 = {} not {}", split, proj[1]);
    println!("mistake 4, borrow the F2[x] answer: Ext^2 = {} not {}", ext_kx[2], proj[2]);
    assert!(bad_res[..2] == proj[..2] && aug[0] == 0 && split == 0 && ext_kx[2] != proj[2]);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
ring A = F2[x]/(x^2): 4 members; x times x is zero: True
sizes: Hom(A,F2) = 2  Hom(F2,A) = 2  Hom(A,A) = 4
resolution: ker(eps) = im(x): True  ker(x) = im(x): True  size 2 = {0, x}
K = ker(eps) is spanned by [[0], [1]] in the basis 1, x;  x acts on K as [[0]];  same as on F2: True
dimension over F2 of Ext^n(F2, F2), and of Tor_n(F2, F2) over A
n   over Z   over F2[x]   over A: projective injective shift   Tor over A
0   1        1                    1         1       1       1
1   1        1                    1         1       1       1
2   0        0                    1         1       1       1
3   0        0                    1         1       1       1
4   0        0                    1         1       1       1
5   0        0                    1         1       1       1
6   0        0                    1         1       1       1
7   0        0                    1         1       1       1
Baer test: A injective: True  F2 injective: False  F2 projective: False
effaceable: Ext^n(F2, A) for n = 0..4: [1, 0, 0, 0, 0]  Ext^0(A, F2): 1 and A resolves itself
long exact sequence of 0 -> F2 -> A -> F2 -> 0: rank iota_* = 1  rank pi_* = 0  rank delta_0 = 1 = dim Ext^1 = 1
mistake 1, stop at the non-projective K: Ext^2 = 0 not 1
mistake 2, keep M in the complex: Ext^0 = 0 not 1
mistake 3, shift through F2 + F2, not A: Ext^1 = 0 not 1
mistake 4, borrow the F2[x] answer: Ext^2 = 0 not 1
ALL CHECKS PASS
```

### Lean

Lean proves Steps 2 and 3 for every left exact additive F with enough injectives, and Step 5's facts over A.

- Take a left exact additive functor F, with enough injectives. Then $`R^0F \cong F`$.
- Take any object M and any $`n \ge 1`$. Then M embeds in an injective I with $`R^nF(I) = 0`$, so $`R^nF`$ is effaceable.
- In A, x is not 0. Take a in A. Then $`x \cdot a = 0`$ exactly when a is a multiple of x.
- Take $`\mathbb{F}_2 = A/(x)`$ and an A-linear map $`\varphi : A \to \mathbb{F}_2`$. Then $`\varphi(x \cdot a) = 0`$ for every a in A.
- There are exactly 2 such maps $`\varphi`$. So each map in the Hom complex is 0.
- In the code's basis 1, x, the matrix of × x squares to 0. Its kernel has 2 members and equals its image.
- The code's Hom counts hold. There are 2 maps $`A \to \mathbb{F}_2`$, 2 maps $`\mathbb{F}_2 \to A`$ and 4 maps $`A \to A`$.
- Over $`\mathbb{Z}`$, doubling is the zero map on $`\mathbb{Z}/2`$.

Grothendieck's theorem, the Ext and Tor tables, Baer's test, the connecting map and the four mistakes are left to the Python and Rust checks.

```lean
-- Derived functors: the right derived functors of a left exact additive functor start with the functor itself and vanish in every higher degree on an injective object that each object embeds in, and over F2[x]/(x^2) the kernel of multiplication by x is its image {0, x}, so the resolution of F2 never ends while every map in the Hom complex is 0.
import Mathlib.CategoryTheory.Abelian.RightDerived
import Mathlib.Algebra.Polynomial.Basic
import Mathlib.RingTheory.Ideal.Quotient.Operations
import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.RingTheory.Polynomial.Quotient
import Mathlib.Algebra.Polynomial.Div
import Mathlib.Algebra.Field.ZMod

open CategoryTheory Limits Polynomial

universe v u

section Derived

variable {C : Type u} [Category.{v} C] [Abelian C] [HasInjectiveResolutions C]
  {D : Type*} [Category* D] [Abelian D]

/-- The derived functors of a left exact additive F extend F and are effaceable (Steps 2 and 3).
In a category with enough injectives, the 0-th right derived functor R⁰F is F itself, and for
every degree n ≥ 1 every object M embeds (by a monomorphism) into an injective object I on which
Rⁿ F vanishes. These are the two facts that, by Grothendieck's theorem, make (RⁿF) the unique
universal δ-functor extending F. -/
theorem rightDerived_extends_and_is_effaceable (F : C ⥤ D) [F.Additive] [PreservesFiniteLimits F] :
    Nonempty (F.rightDerived 0 ≅ F) ∧
    ∀ (n : ℕ) (M : C), ∃ (I : C) (f : M ⟶ I),
      Mono f ∧ Injective I ∧ IsZero ((F.rightDerived (n + 1)).obj I) := by
  refine ⟨⟨F.rightDerivedZeroIsoSelf⟩, fun n M => ?_⟩
  exact ⟨(injectiveResolution M).cocomplex.X 0, (injectiveResolution M).ι.f 0,
    mono_of_isLimit_fork (injectiveResolution M).isLimitKernelFork, inferInstance,
    F.isZero_rightDerived_obj_injective_succ n _⟩

end Derived

/-- The resolution that never ends (house example). In A = F₂[x]/(x²), the element x is not 0,
and multiplying by x kills exactly the multiples of x: the kernel of × x equals its image,
{0, x}, which is never 0. So `⋯ → A --×x--> A --×x--> A → F₂ → 0` is exact at every spot and
cannot stop. -/
theorem kernel_of_times_x_eq_image_in_dual_numbers_mod_two :
    let A := (ZMod 2)[X] ⧸ Ideal.span {(X : (ZMod 2)[X]) ^ 2}
    let xA : A := Ideal.Quotient.mk _ X
    xA ≠ 0 ∧ ∀ a : A, xA * a = 0 ↔ ∃ b : A, a = xA * b := by
  intro A xA
  have hx2 : xA * xA = 0 := by
    rw [← map_mul, ← pow_two]
    exact Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.subset_span rfl)
  refine ⟨?_, fun a => ⟨fun h => ?_, ?_⟩⟩
  · intro h
    have h' := Ideal.mem_span_singleton.mp (Ideal.Quotient.eq_zero_iff_mem.mp h)
    rw [Polynomial.X_pow_dvd_iff] at h'
    have := h' 1 (by norm_num)
    simp at this
  · obtain ⟨p, rfl⟩ := Ideal.Quotient.mk_surjective a
    rw [← map_mul] at h
    have h' := Ideal.mem_span_singleton.mp (Ideal.Quotient.eq_zero_iff_mem.mp h)
    rw [pow_two] at h'
    have hp : (X : (ZMod 2)[X]) ∣ p := (mul_dvd_mul_iff_left Polynomial.X_ne_zero).mp h'
    obtain ⟨q, rfl⟩ := hp
    exact ⟨Ideal.Quotient.mk _ q, by simp [xA]⟩
  · rintro ⟨b, rfl⟩
    rw [← mul_assoc, hx2, zero_mul]

/-- Every map in the Hom complex is 0 (house example, Step 5). Over A = F₂[x]/(x²), with F₂ the
module A/(x) on which x acts as 0, an A-linear map φ : A → F₂ is one of exactly 2 maps, and it
kills every multiple of x. So applying Hom_A(−, F₂) to the resolution gives F₂ in every degree
with all maps 0, and Extⁿ_A(F₂, F₂) = F₂ for every n ≥ 0. -/
theorem hom_complex_of_dual_numbers_mod_two_has_zero_maps :
    let A := (ZMod 2)[X] ⧸ Ideal.span {(X : (ZMod 2)[X]) ^ 2}
    let xA : A := Ideal.Quotient.mk _ X
    Nat.card (A →ₗ[A] (A ⧸ Ideal.span {xA})) = 2 ∧
    ∀ (φ : A →ₗ[A] (A ⧸ Ideal.span {xA})) (a : A), φ (xA * a) = 0 := by
  intro A xA
  refine ⟨?_, fun φ a => ?_⟩
  · rw [Nat.card_congr (LinearMap.ringLmapEquivSelf A A (A ⧸ Ideal.span {xA})).toEquiv]
    have hmap : Ideal.span {xA} =
        (Ideal.span {(X : (ZMod 2)[X])}).map
          (Ideal.Quotient.mk (Ideal.span {(X : (ZMod 2)[X]) ^ 2})) := by
      rw [Ideal.map_span, Set.image_singleton]
    have hsup : Ideal.span {(X : (ZMod 2)[X]) ^ 2} ⊔ Ideal.span {(X : (ZMod 2)[X])} =
        Ideal.span {X - C 0} := by
      rw [map_zero, sub_zero, sup_eq_right, Ideal.span_singleton_le_span_singleton]
      exact dvd_pow_self _ two_ne_zero
    rw [Nat.card_congr ((Ideal.quotientEquivAlgOfEq A hmap).toEquiv.trans
      ((DoubleQuot.quotQuotEquivQuotSup _ _).toEquiv.trans
      ((Ideal.quotientEquivAlgOfEq (ZMod 2) hsup).toEquiv.trans
      (Polynomial.quotientSpanXSubCAlgEquiv (0 : ZMod 2)).toEquiv)))]
    simp
  · rw [← smul_eq_mul, map_smul]
    obtain ⟨m, hm⟩ := Ideal.Quotient.mk_surjective (φ a)
    rw [← hm]
    show Ideal.Quotient.mk _ (xA * m) = 0
    exact Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.mul_mem_right _ _ (Ideal.subset_span rfl))

-- The card's code writes A in the basis 1, x, with "multiply by x" as this matrix.
-- x times x is zero:
example : !![(0 : ZMod 2), 0; 1, 0] * !![(0 : ZMod 2), 0; 1, 0] = 0 := by decide
-- A has 4 members:
example : Fintype.card (Fin 2 → ZMod 2) = 4 := by decide
-- the kernel of × x has 2 members, {0, x}, and equals the image of × x:
example : (Finset.univ.filter (fun v : Fin 2 → ZMod 2 => !![(0 : ZMod 2), 0; 1, 0].mulVec v = 0)).card = 2 := by
  decide
example : Finset.univ.filter (fun v : Fin 2 → ZMod 2 => !![(0 : ZMod 2), 0; 1, 0].mulVec v = 0)
    = Finset.univ.image (fun v : Fin 2 → ZMod 2 => !![(0 : ZMod 2), 0; 1, 0].mulVec v) := by
  decide
-- Hom_A(A, F₂) has 2 members (row vectors F with F X = 0 · F), Hom_A(F₂, A) has 2, Hom_A(A, A) has 4:
example : (Finset.univ.filter (fun F : Matrix (Fin 1) (Fin 2) (ZMod 2) =>
    F * !![(0 : ZMod 2), 0; 1, 0] = 0)).card = 2 := by decide
example : (Finset.univ.filter (fun G : Matrix (Fin 2) (Fin 1) (ZMod 2) =>
    !![(0 : ZMod 2), 0; 1, 0] * G = 0)).card = 2 := by decide
example : (Finset.univ.filter (fun F : Matrix (Fin 2) (Fin 2) (ZMod 2) =>
    F * !![(0 : ZMod 2), 0; 1, 0] = !![(0 : ZMod 2), 0; 1, 0] * F)).card = 4 := by decide
-- over ℤ, Hom(ℤ, ℤ/2) --(× 2)--> Hom(ℤ, ℤ/2) is the zero map, so Ext⁰ and Ext¹ of ℤ/2 are ℤ/2:
example : ∀ a : ZMod 2, 2 * a = 0 := by decide

#print axioms rightDerived_extends_and_is_effaceable
#print axioms kernel_of_times_x_eq_image_in_dual_numbers_mod_two
#print axioms hom_complex_of_dual_numbers_mod_two_has_zero_maps
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'rightDerived_extends_and_is_effaceable' depends on axioms: [propext, Classical.choice, Quot.sound]
'kernel_of_times_x_eq_image_in_dual_numbers_mod_two' depends on axioms: [propext, Classical.choice, Quot.sound]
'hom_complex_of_dual_numbers_mod_two_has_zero_maps' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> Guess first, then run it.
> - **Does it ever stop?** Change `X, TOP = A[1], 7` to `X, TOP = A[1], 12`. Guess whether Ext over A dies by degree 12. It does not: every A column still reads 1 through n = 12, while $`\mathbb{Z}`$ and $`\mathbb{F}_2[x]`$ read 0 from n = 2.
> - **A different clock over the integers.** Change `ext_z = length_one(2, 2)` to `ext_z = length_one(2, 3)`, which computes $`\mathrm{Ext}^n_{\mathbb{Z}}(\mathbb{Z}/3, \mathbb{Z}/2)`$. Guess the column. It reads 0 in every degree, because 3 is invertible mod 2, and the assert on the $`\mathbb{Z}`$ column stops the run.
> - **Shift through the wrong kernel.** In the loop that builds `shift`, change `mul(f, inc)` to `mul(f, first)`, so the submodule is spanned by 1, not x. Guess what happens. The shift column drops to 0 from n = 1 and the assert stops the run: $`\{0, 1\}`$ is not a submodule of A, since x · 1 = x lies outside it.

---

## The usual mistake

> [!warning]
> **Assuming Ext and Tor stop after degree 1.** Over $`\mathbb{Z}`$ and over $`\mathbb{F}_2[x]`$ every module has a resolution of length at most 1, so experience there suggests Ext² is always 0. Over $`A = \mathbb{F}_2[x]/(x^2)`$, x is a zero divisor (x · x = 0 with x ≠ 0). The kernel of × x is $`\{0, x\}`$ forever, and $`\mathrm{Ext}^n_A(\mathbb{F}_2, \mathbb{F}_2) = \mathbb{F}_2`$ for every n. Borrowing the $`\mathbb{F}_2[x]`$ answer gives Ext² = 0 instead of $`\mathbb{F}_2`$.
>
> - **Stopping at a module that is not projective.** Treating $`0 \to K \to A \to \mathbb{F}_2 \to 0`$ as a finished resolution gives Ext² = 0.
> - **Keeping M in the complex.** The augmented chain is exact at its start, and Ext⁰ reads 0 instead of $`\mathrm{Hom}(\mathbb{F}_2, \mathbb{F}_2) = \mathbb{F}_2`$.
> - **Shifting through a middle that is neither projective nor injective.** With $`\mathbb{F}_2 \oplus \mathbb{F}_2`$ in the middle the restriction map is onto, and Ext¹ reads 0.

---

## Where you meet it in real life

- **Symmetry modulo 2.** A is the algebra of a two-element group, such as a single reflection, read mod 2. Its Ext is that group's cohomology with $`\mathbb{F}_2`$ coefficients, which is nonzero in every degree. Topologists see the same groups as the cohomology of infinite real projective space, the classifying space of that group.
- **Deformation theory.** Over a field k, the ring $`k[x]/(x^2)`$ is the ring of dual numbers, where x is an infinitely small step. First-order deformations of a variety or a module are classified by an Ext¹ or $`H^1`$, and the obstructions to extending them live in Ext² or $`H^2`$.
- **Computer algebra.** Programs that compute Ext or sheaf cohomology for polynomial ideals build a free resolution and apply a functor, exactly as on this card. Step 7 is what justifies free modules.
- **Algebraic geometry.** Sheaf cohomology, higher direct images and local cohomology are all derived functors. Universality lets one use whichever resolution or cover is easiest, such as a Čech cover.

> **Say it back**
> A derived functor repairs a functor that keeps only part of an exact sequence. Resolve by injective or projective objects, on which the functor loses nothing, apply it, and read the gaps. The result forms a δ-functor: it turns every short exact sequence into a long one. It also vanishes on injectives, and Grothendieck's theorem says that makes it the unique such extension, so every correct method gives the same groups. Over $`\mathbb{F}_2[x]/(x^2)`$, Ext of $`\mathbb{F}_2`$ is $`\mathbb{F}_2`$ in every degree, because multiplying by x never stops having a kernel.

---

## What this builds on

- [Complexes in an abelian category](05-complexes-chain-homotopy-and-mapping-cones.md): complexes, their cohomology and chain homotopies, which Step 1 uses to show the answer does not depend on the resolution.
- [Injective envelopes](03-injective-envelopes-and-enough-injectives.md): every module sits inside an injective one, the "enough injectives" behind the definition and effaceability.
- [Exact functors](02-exact-functors-limits-and-the-embedding-theorem.md): left and right exact functors, the ones this card derives.
- [Ext](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/05-ext-and-extensions.md): Ext from a resolution and Ext¹ as extensions, now one case of the general recipe.
- [Tor](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/04-free-resolutions-and-tor.md): free resolutions and the comparison theorem for left derived functors.
- [Sheaf cohomology](../08-Sheaf%20Cohomology%20and%20Differentials/05-sheaf-cohomology-as-a-derived-functor.md): the horseshoe lemma, independence of the injective resolution, and the long exact sequence, done for sheaves.
- [Projective, injective and flat](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/02-projective-injective-and-flat-modules.md): the modules on which Hom and tensor lose nothing, and Baer's test.

## Where this goes next

- [Yoneda Ext](07-yoneda-ext-and-the-yoneda-product.md): the next card. It reads $`\mathrm{Ext}^n`$ as long extensions and multiplies them, which makes the house example's Ext the polynomial ring $`\mathbb{F}_2[t]`$.
- [The spectral sequence of a double complex](08-spectral-sequence-of-a-double-complex.md): a machine for computing derived functors from two resolutions at once.
- [Derived categories](09-derived-categories.md): one object that remembers the whole resolution, not just its gaps, with $`RF`$ as a single functor.
- [Group cohomology](11-group-cohomology-and-the-bar-resolution.md): Ext over a group ring; the house example is the cyclic group of order 2 mod 2.
- [The Grothendieck spectral sequence](14-grothendieck-spectral-sequence-and-lyndon-hochschild-serre.md): what the derived functor of a composite $`G \circ F`$ is.
- [Universal properties](../../24-Computability%20and%20complexity/07-Category%20Theory%20in%20Outline/04-universal-properties-limits-and-colimits.md) and [Adjunctions](../../24-Computability%20and%20complexity/07-Category%20Theory%20in%20Outline/06-adjunctions.md): the category language used here in one sentence each, treated in full.
- [Lie algebra cohomology](../../23-Differential%20geometry%20and%20Lie%20groups/09-Lie%20and%20Nonassociative%20Algebras/04-lie-algebra-cohomology-and-whitehead-lemmas.md): H^1 counts derivations that are not brackets, H^2 counts central extensions, and over the complex numbers both vanish for a semisimple algebra.
- [Global dimension](../13-Ring%20Constructions/08-global-dimension-of-rings.md): the longest projective resolution a module over a ring needs, 0 exactly for semisimple rings, 1 for hereditary rings such as Z, n for polynomials in n variables over a field, and infinite for Z/4.

This card measures what a functor loses on one object at a time; whether the derived functor can be made into a single object, with maps that see more than the gaps, is the question it leaves open.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Weibel, Charles A. *An Introduction to Homological Algebra*. Cambridge University Press, 1994. [doi:10.1017/CBO9781139644136](https://doi.org/10.1017/CBO9781139644136). Chapter 2: δ-functors, left and right derived functors, universality, dimension shifting and acyclic resolutions.
- Grothendieck, Alexander. "Sur quelques points d'algèbre homologique, I". *Tôhoku Mathematical Journal* 9 (1957), 119–221. [doi:10.2748/tmj/1178244839](https://doi.org/10.2748/tmj/1178244839). Chapter II: universal ∂-functors and the effaceability criterion proved in Step 4.
- Hilton, Peter J., and Urs Stammbach. *A Course in Homological Algebra*, 2nd ed. Springer, 1997. [doi:10.1007/978-1-4419-8566-8](https://doi.org/10.1007/978-1-4419-8566-8). Chapter IV: derived functors from projective and injective resolutions, and their long exact sequences.
- Hartshorne, Robin. *Algebraic Geometry*. Springer, 1977. [doi:10.1007/978-1-4757-3849-0](https://doi.org/10.1007/978-1-4757-3849-0). Section III.1: δ-functors, effaceable functors and derived functors as used for sheaf cohomology.

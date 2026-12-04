# Amalgamated free products: glue two groups along a common subgroup, with a normal form for every element, and SL(2, Z) is Z/4 and Z/6 glued along {I, -I}

[Syllabus](../../../SYLLABUS.md) → [Differential geometry and Lie groups](../README.md) → [Geometric Group Theory](../README.md#s11) → Amalgamated free products

---

## General Overview

Take two whole-number matrices. $`S`$ = `[[0, -1], [1, 0]]` is a quarter turn of the plane. $`U`$ = `[[0, -1], [1, 1]]` is a sixth of a turn, seen through a skewed grid. Each has determinant 1 (the area factor $`ad - bc`$ of a matrix `[[a, b], [c, d]]`).

Multiply $`S`$ by itself and it returns to the identity $`I`$ after 4 steps. $`U`$ returns after 6. On the way, both pass through the same matrix: $`S^2 = U^3 = -I`$, the half turn.

These two matrices build every 2 by 2 whole-number matrix with determinant 1. That group is $`\mathrm{SL}(2, \mathbb{Z})`$, the modular group of [Modular forms](../../21-Algebraic%20and%20analytic%20number%20theory/07-Diophantine%20and%20Modular/07-modular-forms-in-outline.md). For example, Arnold's cat map `[[2, 1], [1, 1]]` is $`S\,U\,S\,U^2`$.

Which rules hold between $`S`$ and $`U`$? Three are enough: $`S^4 = I`$, $`U^6 = I`$ and $`S^2 = U^3`$ imply every other. So each matrix in the group is plus or minus an alternating word in $`S`$ and $`U`$ or $`U^2`$, in exactly one way.

Two groups glued along a shared subgroup, with no other rule between them, form an **amalgamated free product**. Here the 4 powers of $`S`$ and the 6 powers of $`U`$ are glued along $`\{I, -I\}`$.

**An amalgamated free product joins two groups along a common subgroup and adds nothing else, so every element has exactly one normal form, a short piece of the glue times an alternating word of letters from outside the glue; and $`\mathrm{SL}(2, \mathbb{Z})`$ is exactly the 4 powers of S and the 6 powers of U glued along $`\{I, -I\}`$.**

**What kind of fact this is:** a definition (the amalgam) and three theorems proved on this card in Why it works: the normal form theorem, amalgams from glued spaces, and $`\mathrm{SL}(2, \mathbb{Z}) \cong \mathbb{Z}/4 *_{\mathbb{Z}/2} \mathbb{Z}/6`$. Kurosh's subgroup theorem and the area formula are stated with sources. All are exact, global statements.

### The picture: two cyclic groups glued along the half turn

```mermaid
flowchart LR
    C["the glue C = {I, -I}<br/>2 elements"] -->|"-I is S squared"| G["Z/4, the powers of S<br/>I, S, -I, -S"]
    C -->|"-I is U cubed"| H["Z/6, the powers of U<br/>I, U, U², -I, -U, -U²"]
    G --> A["SL(2, Z)<br/>each element is ± an alternating word<br/>in S and U or U², one way only"]
    H --> A
```

Schematic. Each arrow is a one-to-one map of groups. The amalgam identifies the glue's two copies and nothing more.

---

## The formula

$`\mathbb{Z}/n`$ is the cyclic group of order $`n`$: the powers $`I, g, \dots, g^{n-1}`$ of one element $`g`$ with $`g^n = I`$. A **homomorphism** is a map between groups that respects multiplication ([Presentations](../../03-Algebra/08-Groups/15-group-presentations.md)).

**The free product.** For groups $`G`$ and $`H`$, the free product $`G * H`$ is all words that alternate between members of $`G`$ and members of $`H`$, none of them the identity ([Van Kampen's theorem](../../17-Topology/04-Homotopy/06-van-kampens-theorem.md) builds it). No rule links the two groups.

**The amalgam.** Now let a third group $`C`$ sit inside both, by one-to-one homomorphisms $`\alpha: C \to G`$ and $`\beta: C \to H`$. The **amalgamated free product** declares the two copies of each member $`k`$ of $`C`$ equal:

```math
G *_C H \;=\; (G * H)\,/\,N, \qquad N = \text{the smallest normal subgroup containing every } \alpha(k)\,\beta(k)^{-1}
```

**Read it aloud:** G amalgamated with H over C is the free product of G and H, with each element of C in G set equal to the same element of C in H.

In a presentation: list the generators and relations of $`G`$ and of $`H`$, then add $`\alpha(k) = \beta(k)`$ for each generator $`k`$ of $`C`$.

**The normal form theorem.** In $`G`$, choose one representative from each right coset $`\alpha(C)\,g`$ (a slid copy of the glue, see [Cosets and Lagrange's theorem](../../03-Algebra/08-Groups/04-cosets-and-lagranges-theorem.md)), taking $`I`$ for the glue itself. Do the same in $`H`$. Then every element of $`G *_C H`$ is

```math
k\; t_1 t_2 \cdots t_n, \qquad k \in C, \quad t_j \text{ a representative other than } I, \quad t_j, t_{j+1} \text{ from different factors}
```

in exactly one way. A **reduced word** is a product $`w_1 w_2 \cdots w_n`$ whose letters alternate between the factors and each lie outside the glue. Corollary: a reduced word with $`n \ge 1`$ letters is never the identity.

**The example.** With $`S`$ and $`U`$ as above:

```math
\mathrm{SL}(2, \mathbb{Z}) \;\cong\; \mathbb{Z}/4 *_{\mathbb{Z}/2} \mathbb{Z}/6 \;=\; \langle\, S, U \mid S^4 = I,\; U^6 = I,\; S^2 = U^3 \,\rangle
```

**Read it aloud:** SL two of Z is the cyclic group of order 4 and the cyclic group of order 6, glued along their shared group of order 2. The modular forms card writes the same group as $`\mathrm{SL}_2(\mathbb{Z})`$.

The representatives are $`I, S`$ in the first factor and $`I, U, U^2`$ in the second. So every matrix is $`\pm`$ an alternating word in $`S`$ and $`U`$ or $`U^2`$. The shift $`T`$ = `[[1, 1], [0, 1]]` is $`S^3 U = -S\,U`$.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`\mathrm{SL}(2, \mathbb{Z})`$; $`\mathrm{PSL}(2, \mathbb{Z})`$; $`s`$, $`u`$ | whole-number 2 by 2 matrices with determinant 1; the same with $`M`$ and $`-M`$ counted as one; the images of $`S`$ and $`U`$ there | the modular group; $`s`$, $`u`$ of orders 2 and 3 | — |
| $`S`$, $`U`$, $`T`$; $`I`$, $`-I`$; $`M`$ | the quarter turn, the sixth turn, the shift; the identity and the half turn; any matrix of the group | `[[0, -1], [1, 0]]`, `[[0, -1], [1, 1]]`, `[[1, 1], [0, 1]]`; $`-I = S^2 = U^3`$; the cat map `[[2, 1], [1, 1]]` | — |
| $`G`$, $`H`$; $`\mathbb{Z}/n`$; $`g`$ | the two groups being glued; the cyclic group of order $`n`$; a member of $`G`$ | $`\mathbb{Z}/4 = \langle S\rangle`$, $`\mathbb{Z}/6 = \langle U\rangle`$ | bigger factors: more letters to alternate |
| $`C`$; $`\alpha`$, $`\beta`$; $`k`$ | the glue; its one-to-one maps into $`G`$ and $`H`$; a member of the glue | $`C = \{I, -I\}`$, a copy of $`\mathbb{Z}/2`$ | a bigger glue: fewer distinct words |
| $`G * H`$; $`G *_C H`$; $`N`$ | the free product; the amalgam; the rules $`\alpha(k) = \beta(k)`$ and everything they force | $`\mathbb{Z}/4 * \mathbb{Z}/6`$; $`\mathrm{SL}(2, \mathbb{Z})`$; the smallest normal subgroup containing $`S^2 U^{-3}`$ | a bigger $`N`$: a smaller group |
| $`k\,t_1 \cdots t_n`$; $`n`$; $`w`$, $`w_j`$; $`\Omega`$; $`v`$; $`\varphi`$ | a normal form; its length; a word and its letters; the set of all normal forms as lists; a product formed in the proof; the map from the amalgam to the matrices | $`+\,S\,U\,S\,U^2`$, length 4 | longer words: more half-plane crossings |
| $`a, b, c, d`$; $`q`$, $`m`$ | a matrix's entries `[[a, b], [c, d]]`; Euclid's quotient; the final power of $`T`$ | cat map: $`q = 2`$, $`m = 1`$ | — |
| $`\mathbb{H}^2`$; $`z = x + iy`$; $`P`$, $`Q`$ | the hyperbolic plane as the upper half-plane; a point of it, height $`y > 0`$; its right half $`x > 0`$ and left half $`x < 0`$ | $`z = 1 + i`$ starts in $`P`$ | — |
| $`X_1`$, $`X_2`$; $`\pi_1`$; $`\xi`$, $`\eta`$ | two open pieces of a space; the loop group (fundamental group); loops round two solid tori | trefoil: $`\langle \xi, \eta \mid \xi^2 = \eta^3\rangle`$ | — |
| $`\chi`$; $`F`$; $`r`$ | the Euler characteristic of a group, $`1/\text{order}`$ for a finite one; the region holding one point of each orbit; the number of letters of a free group | $`\chi(\mathrm{SL}(2, \mathbb{Z})) = -1/12`$; area of $`F`$ is $`\pi/3`$; $`r = 2`$ | more negative $`\chi`$: a bigger area |

### When it holds

- **Both maps from the glue are one-to-one.** If not, the presentation still defines a group, but a factor can shrink inside it. Glue $`\mathbb{Z}/4`$ to $`\mathbb{Z}/6`$ by $`k \mapsto S`$ and $`k \mapsto U^3`$, with $`C = \mathbb{Z}/4`$ generated by $`k`$: then $`S`$ ends up of order 2, not 4.
- **Every letter lies outside the glue.** The word $`S\,U^3\,S`$ alternates, but $`U^3 = -I`$ is in the glue, and the word equals $`I`$.
- **The representatives include $`I`$ for the glue itself.** Otherwise "a letter other than $`I`$" no longer means "outside the glue", and uniqueness fails.
- **For van Kampen: the overlap's loops map one-to-one into each piece's loop group.** Without that, the loop group of the union is still the pushout $`(\pi_1 X_1 * \pi_1 X_2)/N`$, but the pieces' groups need not sit inside it.
- **Signs matter.** $`\mathrm{PSL}(2, \mathbb{Z})`$ forgets the sign, so there $`S`$ has order 2 and the glue is gone: $`\mathbb{Z}/2 * \mathbb{Z}/3`$, a plain free product.

---

## Why it works

### Step 0: let the group act on its own normal forms

Showing that a word is not the identity needs something the word visibly moves. Bartel van der Waerden's trick builds that thing from the normal forms themselves: the group acts on the set of normal forms, and a reduced word moves the empty form to itself written out. The ping-pong argument of [Van Kampen's theorem](../../17-Topology/04-Homotopy/06-van-kampens-theorem.md) is the geometric version: let the group move points of a space, and watch a word bounce between regions.

The normal form theorem uses the trick; the identification of $`\mathrm{SL}(2, \mathbb{Z})`$ uses ping-pong on the hyperbolic plane.

### Step 1: every element has a normal form

Start from any word in members of $`G`$ and $`H`$. Rewrite it in three moves:

1. Multiply neighbours from the same factor into one letter.
2. Delete a letter that has become the identity; its neighbours now touch, so return to move 1.
3. Working from the right, write each letter as $`k\,t`$ with $`k`$ in the glue and $`t`$ a representative. Push $`k`$ into the letter on its left.

Each move shortens the word or moves glue leftwards, so the process stops. What is left is $`k\,t_1 \cdots t_n`$. For $`\mathrm{SL}(2, \mathbb{Z})`$ the glue $`\{I, -I\}`$ commutes with everything, so move 3 only collects a sign: $`S^3 = -S`$, $`U^4 = -U`$, $`U^5 = -U^2`$.

### Step 2: the normal form is unique

Let $`\Omega`$ be the set of all normal forms $`(k;\, t_1, \dots, t_n)`$, as formal lists. Each member of $`G`$ acts on a list by multiplying into its front, and so does each member of $`H`$. The two actions agree on the glue. By von Dyck's theorem ([Presentations](../../03-Algebra/08-Groups/15-group-presentations.md)), the whole amalgam then acts on $`\Omega`$.

The element $`k\,t_1 \cdots t_n`$ sends the empty list $`(1;)`$ to the list $`(k;\, t_1, \dots, t_n)`$. So different normal forms are different elements: they move $`(1;)`$ to different lists.

<details>
<summary>Detailed proof: the action on lists, and the corollary for reduced words</summary>

For $`g \in G`$ and a list $`\omega = (k;\, t_1, \dots, t_n)`$, set $`v = g\,\alpha(k)\,t_1`$ if $`t_1`$ is a $`G`$-representative, and $`v = g\,\alpha(k)`$ otherwise. Write $`v = \alpha(k')\,t'`$ with $`t'`$ the representative of the coset $`\alpha(C)\,v`$. The new list is $`k'`$, then $`t'`$ unless it is $`I`$, then the rest of the old list.

This is an action of $`G`$: acting by $`g`$ and then $`g'`$ multiplies the front block by $`g' g`$, and the rewrite into $`\alpha(k')\,t'`$ is unique. The action of $`H`$ is defined in the same way with $`\beta`$. An element $`k_0`$ of the glue acts as $`\alpha(k_0)`$ in $`G`$ and as $`\beta(k_0)`$ in $`H`$. Both send the list to $`(k_0 k;\, t_1, \dots, t_n)`$, so the relations $`\alpha(k_0) = \beta(k_0)`$ hold for the actions.

Von Dyck's theorem turns the actions into a homomorphism from $`G *_C H`$ to the permutations of $`\Omega`$. Act on $`(1;)`$ by $`t_n`$, then $`t_{n-1}`$, and so on, then $`k`$. Each letter comes from the other factor than the one before, so each step adds one entry at the front, and the end result is $`(k;\, t_1, \dots, t_n)`$. Hence the map from normal forms to elements is one-to-one.

For a reduced word $`w_1 \cdots w_n`$, Step 1's move 3 changes each letter only by glue, so no letter becomes $`I`$. The normal form has the same length $`n`$. If $`n \ge 1`$ it moves $`(1;)`$ to a list with $`n`$ entries, so it is not the identity. Taking $`n = 1`$ shows that $`G`$ and $`H`$ sit inside the amalgam unchanged.

</details>

### Step 3: gluing spaces glues their loop groups

[Van Kampen's theorem](../../17-Topology/04-Homotopy/06-van-kampens-theorem.md) cuts a space $`X`$ into open, path-connected pieces $`X_1`$ and $`X_2`$ with a path-connected overlap. It gives the loop group of $`X`$ as $`\pi_1 X_1 * \pi_1 X_2`$ with each overlap loop's two readings set equal. That is exactly the amalgam over $`\pi_1(X_1 \cap X_2)`$ whenever the overlap's loops map one-to-one into both pieces. Step 2 then says each piece's loops survive unchanged in the whole.

The trefoil knot is the standard case (Hatcher, section 1.2). Its outside in space splits into two solid tori, with loop groups $`\mathbb{Z}`$ generated by loops $`\xi`$ ("xi") and $`\eta`$ ("eta"). They meet in a ring (an annulus) whose core loop runs twice round the first torus and three times round the second. So

```math
\pi_1(\text{outside of the trefoil}) \;=\; \mathbb{Z} *_{\mathbb{Z}} \mathbb{Z} \;=\; \langle\, \xi, \eta \mid \xi^2 = \eta^3 \,\rangle
```

Send $`\xi`$ to $`S`$ and $`\eta`$ to $`U`$: the rule holds, since $`S^2 = U^3`$. Add the one rule $`\xi^4 = 1`$, and $`\eta^6 = \xi^4 = 1`$ follows. The result is the presentation of $`\mathbb{Z}/4 *_{\mathbb{Z}/2} \mathbb{Z}/6`$. So, once Step 6 is done, $`\mathrm{SL}(2, \mathbb{Z})`$ is the trefoil's loop group with $`\xi^4 = 1`$ added.

### Step 4: S and U build every matrix

Take $`M`$ = `[[a, b], [c, d]]` in $`\mathrm{SL}(2, \mathbb{Z})`$. Two moves run the Euclidean algorithm on its first column:

- $`T^{-q} M`$ subtracts $`q`$ times the bottom row from the top row. With $`q = \lfloor a/c \rfloor`$ ($`a/c`$ rounded down), the new top-left entry is smaller in size than $`c`$.
- $`S^{-1} M`$ swaps the rows, changing one sign.

Each round shrinks the bottom-left entry, so it reaches 0. Then $`ad = 1`$ forces $`M = \pm T^m`$ for a whole number $`m`$. Undoing the moves writes $`M`$ in $`S`$ and $`T`$, and $`T = S^3 U`$ turns that into $`S`$ and $`U`$. So the map from $`\mathbb{Z}/4 *_{\mathbb{Z}/2} \mathbb{Z}/6`$ to $`\mathrm{SL}(2, \mathbb{Z})`$ is onto.

### Step 5: ping-pong on the hyperbolic plane

A matrix moves a point $`z`$ of the upper half-plane by $`z \mapsto (az + b)/(cz + d)`$ ([SL(2, R) and the hyperbolic plane](../10-Lie%20and%20Topological%20Groups%20in%20Depth/05-sl2r-and-the-upper-half-plane.md)). Here $`i`$ is $`\sqrt{-1}`$. $`M`$ and $`-M`$ move every point the same way, and only $`\pm I`$ fixes every point. So $`\mathrm{PSL}(2, \mathbb{Z})`$ acts faithfully, and $`s`$, $`u`$ have orders 2 and 3.

Write $`z = x + iy`$, and split the plane into the right half $`P`$ ($`x > 0`$) and the left half $`Q`$ ($`x < 0`$). Three short computations of real parts:

```math
\mathrm{Re}\, s(z) = \frac{-x}{\lvert z\rvert^2}, \qquad \mathrm{Re}\, u(z) = \frac{-(x + 1)}{\lvert z + 1\rvert^2}, \qquad \mathrm{Re}\, u^2(z) = -1 - \frac{x}{\lvert z\rvert^2}
```

**Read it aloud:** $`s`$ swaps the two halves; $`u`$ and $`u^2`$ both send the right half into the left half.

So a reduced word that starts and ends with a power of $`u`$ bounces $`P \to Q \to P \to \dots \to Q`$. It moves $`P`$ off itself, so it is not the identity. Every other non-trivial reduced word is either $`s`$ itself, which moves $`1 + i`$, or becomes such a word after conjugating by $`s`$ or a power of $`u`$. Hence $`\mathrm{PSL}(2, \mathbb{Z}) \cong \mathbb{Z}/2 * \mathbb{Z}/3`$. Roger Alperin gave this proof on one page in 1993.

The cat map $`S\,U\,S\,U^2`$, read from the right, bounces $`1 + i`$ like this:

```mermaid
flowchart LR
    A["1 + i<br/>right half P"] -->|"U²"| B["-1.5 + 0.5i<br/>left half Q"]
    B -->|"S"| C["0.6 + 0.2i<br/>P"]
    C -->|"U"| D["-0.615385 + 0.076923i<br/>Q"]
    D -->|"S"| E["1.6 + 0.2i<br/>P"]
```

Each arrow crosses the line $`x = 0`$. The last point equals `[[2, 1], [1, 1]]` applied to $`1 + i`$ directly: $`(3 + 2i)/(2 + i) = 1.6 + 0.2i`$.

### Step 6: put the sign back

Let $`\varphi`$ send the amalgam onto $`\mathrm{SL}(2, \mathbb{Z})`$, as in Step 4. Suppose $`\varphi(w) = I`$, with $`w = \pm t_1 \cdots t_n`$ in normal form. Forgetting signs, $`t_1 \cdots t_n`$ read in $`s`$ and $`u`$ is a reduced word that acts as the identity, so $`n = 0`$ by Step 5. Then $`w`$ is one of the two glue elements, and the non-identity one goes to $`-I \ne I`$. So $`w`$ is the identity and $`\varphi`$ is one-to-one:

```math
\mathrm{SL}(2, \mathbb{Z}) \cong \mathbb{Z}/4 *_{\mathbb{Z}/2} \mathbb{Z}/6, \qquad \mathrm{PSL}(2, \mathbb{Z}) \cong \mathbb{Z}/2 * \mathbb{Z}/3
```

### Step 7: what the gluing measures

The **Euler characteristic** $`\chi`$ of a group is $`1/\text{order}`$ for a finite group. Over an amalgam it adds like vertex and edge counts, $`\chi(G *_C H) = \chi(G) + \chi(H) - \chi(C)`$, and on a subgroup it multiplies by the index (Serre, *Trees*). So

```math
\chi(\mathrm{SL}(2, \mathbb{Z})) = \tfrac14 + \tfrac16 - \tfrac12 = -\tfrac{1}{12}, \qquad \chi(\mathrm{PSL}(2, \mathbb{Z})) = \tfrac12 + \tfrac13 - 1 = -\tfrac16
```

The region $`F`$ of the modular forms card holds one point from each orbit. It is a hyperbolic triangle with angles $`\pi/3`$, $`\pi/3`$ and 0, so its area is $`\pi - 2\pi/3 = \pi/3`$ by the angle-defect formula. That is also $`-2\pi\,\chi(\mathrm{PSL}(2, \mathbb{Z}))`$, an instance of the area formula of [Fuchsian groups](13-fuchsian-groups-and-the-area-formula.md). Since $`\chi(\mathrm{SL}(2, \mathbb{Z}))`$ is half of $`\chi(\mathrm{PSL}(2, \mathbb{Z}))`$, the same area is $`-4\pi\,\chi(\mathrm{SL}(2, \mathbb{Z}))`$.

**Kurosh's subgroup theorem** (stated; proved in Serre's *Trees*): every subgroup of a free product is a free product of a free group and conjugates of subgroups of the factors. So in $`\mathbb{Z}/2 * \mathbb{Z}/3`$ a subgroup with no element of finite order is free.

The matrices congruent to $`I`$ mod 2, modulo $`\pm I`$, form such a subgroup. Its index is the size of $`\mathrm{SL}(2, \mathbb{Z}/2)`$, which is 6, so its $`\chi`$ is $`6 \times (-1/6) = -1`$. A free group on $`r`$ letters has $`\chi = 1 - r`$, so $`r = 2`$.

---

## Worked numbers, by hand

The cat map $`M`$ = `[[2, 1], [1, 1]]`, written in normal form by Steps 4 and 1.

| Step | Arithmetic | Value |
| --- | --- | --- |
| Euclid, round 1 | $`q = \lfloor 2/1 \rfloor = 2`$; top row minus 2 times bottom row | `[[0, -1], [1, 1]]` |
| swap the rows | apply $`S^{-1}`$ | `[[1, 1], [0, 1]]`, which is $`T`$ |
| undo the moves | $`M = T^2\, S\, T`$ | — |
| spell $`T = S^3 U`$ | substitute into $`T^2\, S\, T`$ | $`S^3 U\; S^3 U\; S\; S^3 U`$ |
| $`S^3 = -S`$, twice | two minus signs cancel | $`S\,U\,S\,U\,S^4\,U`$ |
| $`S^4 = I`$, then $`U \cdot U = U^2`$ | the two $`U`$s become neighbours | $`S\,U\,S\,U^2`$ |
| **normal form** | sign $`+`$, length 4 | **$`M = +\,S\,U\,S\,U^2`$** |
| check by listing | all 436 signed words of length 0 to 10 | one match, the same word |
| $`T`$ itself | $`S^3 U`$ | $`-\,S\,U`$ |
| Euler characteristic | $`1/4 + 1/6 - 1/2`$ | $`-1/12`$ |
| area of $`F`$ | $`-2\pi \times (-1/6)`$ | $`1.047198 = \pi/3`$ |

So Arnold's cat map is quarter turn, sixth turn, quarter turn, third turn, and no other word in these letters gives it. The four letters are the four half-plane crossings of the bounce in Step 5.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Drop the glue: take $`\mathbb{Z}/4 * \mathbb{Z}/6`$ | $`S^2 U^3`$ = `[[1, 0], [0, 1]]` | A length-2 reduced word of the free product gives $`I`$: the matrices obey $`S^2 = U^3`$, the free product does not |
| Let a letter lie in the glue | $`S\,U^3\,S`$ = `[[1, 0], [0, 1]]` | $`U^3 = -I`$ is in $`C`$, so the word is not reduced |
| Glue by a map that is not one-to-one | $`S`$ of order 2, not 4 | $`k \mapsto U^3`$ kills $`k^2`$, which drags $`S^2`$ to the identity |
| Count $`\chi`$ as a free product | $`-7/12`$, area 7.330383 | $`1/4 + 1/6 - 1`$ subtracts 1 for the joint; the glue has 2 elements, so subtract $`1/2`$; the area $`-4\pi\chi`$ comes out 7 times too big |

---

## Code, from first principles, and it actually runs

The code builds the matrices from scratch and reaches the normal form by two independent roads. Road 1 runs the Euclidean algorithm and the rewriting of Step 1. Road 2 lists all 436 signed alternating words of length 0 to 10, multiplies each out, and finds them all different, which is the normal form theorem tested up to length 10. A third road checks the ping-pong regions on a grid of 12 points and replays the bounce against the matrix's own action. A fourth gets the area $`\pi/3`$ three ways: by integrating, by the angle defect of corner angles measured where the sides of $`F`$ meet, and from $`\chi`$ as exact fractions built from the computed orders of $`S`$, $`U`$ and $`-I`$. Each of the last two is checked against the integral.

### Python

```python
# Amalgamated free products and SL(2, Z) -- the check behind the card.  Standard
# library only.  A matrix [[a, b], [c, d]] is the tuple (a, b, c, d).  A word is a
# sign (+1 or -1, standing for I or -I) and a list of letters (name, power).
from math import sqrt, pi, acos
from fractions import Fraction

def mul(m, n):
    a, b, c, d = m; e, f, g, h = n
    return (a*e + b*g, a*f + b*h, c*e + d*g, c*f + d*h)
def power(m, k):
    r = (1, 0, 0, 1)
    for _ in range(k): r = mul(r, m)
    return r
def order(m):                                    # smallest k <= 12 with m^k = I; 0 if there is none
    return next((k for k in range(1, 13) if power(m, k) == (1, 0, 0, 1)), 0)
I, NEG, S, U, T = (1, 0, 0, 1), (-1, 0, 0, -1), (0, -1, 1, 0), (0, -1, 1, 1), (1, 1, 0, 1)
GEN, ORD = {'S': S, 'U': U}, {'S': 4, 'U': 6}
def value(sign, word):
    r = I if sign > 0 else NEG
    for x, e in word: r = mul(r, power(GEN[x], e))
    return r
def show(sign, word):
    return ('+ ' if sign > 0 else '- ') + (' '.join(x if e == 1 else f'{x}^{e}' for x, e in word) or 'I')
def mat(m): return f'[[{m[0]}, {m[1]}], [{m[2]}, {m[3]}]]'

# Road 1: the Euclidean algorithm writes m in S and T, T = S^3 U and T^-1 = U^5 S
# spell it in S and U, then the reduction of the normal form theorem tidies it.
def reduce_word(letters):
    sign, stack = 1, []
    for x, e in letters:
        if stack and stack[-1][0] == x: e += stack.pop()[1]   # same factor: multiply
        e %= ORD[x]; half = ORD[x] // 2                          # S^2 = U^3 = -I
        if e >= half: sign, e = -sign, e - half                  # pull the glue out
        if e: stack.append((x, e))
    return sign, stack
def euclid(m):
    a, b, c, d = m; letters = []
    while c != 0:
        q = a // c
        a, b = a - q*c, b - q*d                                  # m <- T^-q m
        letters += ([('S', 3), ('U', 1)] * q) if q > 0 else ([('U', 5), ('S', 1)] * -q)
        a, b, c, d = c, d, -a, -b                                # m <- S^-1 m
        letters.append(('S', 1))
    k = a * b                                                    # now m = a T^k, a = +-1
    letters += ([('S', 3), ('U', 1)] * k) if k > 0 else ([('U', 5), ('S', 1)] * -k)
    s, w = reduce_word(letters)
    return s * a, w

# Road 2: list every alternating word up to length 10 and multiply it out.
def normal_forms(n):
    level, out = [[]], [[]]
    for _ in range(n):
        level = [w + [(x, e)] for w in level for x, es in (('S', (1,)), ('U', (1, 2)))
                 if not w or w[-1][0] != x for e in es]
        out += level
    return out

forms = normal_forms(10)
by_len = [sum(1 for w in forms if len(w) == L) for L in range(11)]
mats = {value(s, w): (s, w) for w in forms for s in (1, -1)}
print('order of S, order of U        ', order(S), order(U))
assert order(S) == 4 and order(U) == 6, 'orders 4 and 6'
print('S^2 =', mat(power(S, 2)), ' U^3 =', mat(power(U, 3)))
print('S^3 U =', mat(mul(power(S, 3), U)), ' (this is T)')
print('words of length 0..10         ', ' '.join(map(str, by_len)))
print('signed words, distinct matrices', 2 * len(forms), len(mats))
M = (2, 1, 1, 1)
hits = [show(*mats[m]) for m in mats if m == M]
print('[[2, 1], [1, 1]] by Euclid    ', show(*euclid(M)))
print('[[2, 1], [1, 1]] by listing   ', ', '.join(hits))
print('T by Euclid                   ', show(*euclid(T)))

# Ping-pong on the hyperbolic plane (PSL(2, Z) acts; -I moves nothing).
def act(m, z):
    a, b, c, d = m
    return (a*z + b) / (c*z + d)
def pz(z): return f'{z.real:.6f}{z.imag:+.6f}i'
grid = [complex(x, y) for x in (0.1, 0.5, 1.0, 3.0) for y in (0.1, 1.0, 5.0)]
u_ok = all(act(g, z).real < 0 for z in grid for g in (U, power(U, 2)))
s_ok = all(act(S, -z.conjugate()).real > 0 for z in grid)
print('U, U^2 send right to left; S sends left to right:', 'yes' if u_ok and s_ok else 'no', len(grid), 'points each')
z, path = complex(1, 1), [pz(complex(1, 1))]
for x, e in reversed(euclid(M)[1]):
    z = act(power(GEN[x], e), z); path.append(f'{x if e == 1 else x + "^" + str(e)} -> {pz(z)}')
print('bounce of 1+i:', ' | '.join(path))
print('[[2, 1], [1, 1]] sends 1+i to ', pz(act(M, complex(1, 1))))

# The quotient's area pi/3, three ways.
n = 1000; h = 1.0 / n
f = lambda x: 1 / sqrt(1 - x*x)                                  # area under the arc, per unit x
simpson = h / 3 * sum((1 if i in (0, n) else 4 if i % 2 else 2) * f(-0.5 + i*h) for i in range(n + 1))
def angle(u, w): return acos((u.conjugate() * w).real / (abs(u) * abs(w)))   # between two directions
def corner(x):              # where Re z = x meets |z| = 1: the side going up against the arc going towards i
    v = complex(x, sqrt(1 - x*x)); t = complex(-v.imag, v.real)                # t: the circle's tangent at v
    return angle(1j, t if (t.conjugate() * (1j - v)).real > 0 else -t)
angles = [corner(0.5), corner(-0.5), angle(1j, 1j)]                          # at infinity both sides run up
defect = pi - sum(angles)
def chi(g, h, c): return Fraction(1, g) + Fraction(1, h) - Fraction(1, c)   # chi(G *_C H) from the three orders
chi_sl, chi_psl = chi(order(S), order(U), order(NEG)), chi(order(S) // 2, order(U) // 2, order(NEG) // 2)
print('corner angles of F', ' '.join(f'{a:.6f}' for a in angles))
print('area: integral, angle defect, -2 pi chi', f'{simpson:.6f} {defect:.6f} {-2*pi*chi_psl:.6f}')
print(f'chi(SL(2, Z)) = 1/4 + 1/6 - 1/2 = {chi_sl}  chi(PSL(2, Z)) = {chi_psl}')
level2 = sum(1 for a in range(2) for b in range(2) for c in range(2) for d in range(2) if (a*d - b*c) % 2 == 1)
rank = 1 - level2 * chi_psl                                      # a free group on r letters has chi = 1 - r
print('SL(2, Z/2) has', level2, 'elements; free rank of the index-6 subgroup =', rank)

# What breaks, and Try changing.
print('free product, no glue: S^2 U^3 =', mat(mul(power(S, 2), power(U, 3))))
print('letter inside C:       S U^3 S =', mat(mul(mul(S, power(U, 3)), S)))
chi_free = chi(order(S), order(U), order(I))                     # no glue: the trivial group, order 1
print(f'free-product chi 1/4 + 1/6 - 1 = {chi_free}, area {-4*pi*chi_free:.6f}')
collapsed = order(power(U, 3))                   # the pushout is <U>, order 6, with S = U^3
print('glue k -> S, k -> U^3 (not one-to-one): order of S becomes', collapsed)
tries = (('[[5, 3], [3, 2]]', mul(M, M)), ('T^3', power(T, 3)), ('[[1, 0], [1, 1]]', (1, 0, 1, 1)), ('[[1, -1], [-1, 2]]', (1, -1, -1, 2)))
for name, m in tries:
    print(f'try {name:<18}', show(*euclid(m)), ' check:', mat(value(*euclid(m))))

assert power(S, 2) == NEG == power(U, 3), 'the glue S^2 = U^3 = -I'
assert mul(power(S, 3), U) == T and mul(T, mul(power(U, 5), S)) == I, 'T = S^3 U and T^-1 = U^5 S'
assert len(mats) == 2 * len(forms), 'normal form theorem: no two signed words give one matrix'
assert hits == [show(*euclid(M))], 'listing and Euclid find the same word'
assert all(value(*euclid(m)) == m for m in (M, T) + tuple(t for _, t in tries)), 'the words multiply back'
assert u_ok and s_ok, 'ping-pong regions'
assert abs(act(M, complex(1, 1)) - z) < 1e-12, 'bounce ends where the matrix sends 1+i'
assert abs(simpson - defect) < 1e-9, 'area: integral against the angle defect'
assert abs(simpson + 2*pi*chi_psl) < 1e-9 and abs(simpson + 4*pi*chi_sl) < 1e-9, 'area: integral against chi'
assert level2 == 6 and rank == 2, 'index 6, free rank 2'
assert collapsed == 2, 'a glue map that is not one-to-one makes S of order 2'
print('ALL CHECKS PASS')
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
order of S, order of U         4 6
S^2 = [[-1, 0], [0, -1]]  U^3 = [[-1, 0], [0, -1]]
S^3 U = [[1, 1], [0, 1]]  (this is T)
words of length 0..10          1 3 4 6 8 12 16 24 32 48 64
signed words, distinct matrices 436 436
[[2, 1], [1, 1]] by Euclid     + S U S U^2
[[2, 1], [1, 1]] by listing    + S U S U^2
T by Euclid                    - S U
U, U^2 send right to left; S sends left to right: yes 12 points each
bounce of 1+i: 1.000000+1.000000i | U^2 -> -1.500000+0.500000i | S -> 0.600000+0.200000i | U -> -0.615385+0.076923i | S -> 1.600000+0.200000i
[[2, 1], [1, 1]] sends 1+i to  1.600000+0.200000i
corner angles of F 1.047198 1.047198 0.000000
area: integral, angle defect, -2 pi chi 1.047198 1.047198 1.047198
chi(SL(2, Z)) = 1/4 + 1/6 - 1/2 = -1/12  chi(PSL(2, Z)) = -1/6
SL(2, Z/2) has 6 elements; free rank of the index-6 subgroup = 2
free product, no glue: S^2 U^3 = [[1, 0], [0, 1]]
letter inside C:       S U^3 S = [[1, 0], [0, 1]]
free-product chi 1/4 + 1/6 - 1 = -7/12, area 7.330383
glue k -> S, k -> U^3 (not one-to-one): order of S becomes 2
try [[5, 3], [3, 2]]   + S U S U^2 S U S U^2  check: [[5, 3], [3, 2]]
try T^3                - S U S U S U  check: [[1, 3], [0, 1]]
try [[1, 0], [1, 1]]   - S U^2  check: [[1, 0], [1, 1]]
try [[1, -1], [-1, 2]] + U S U^2 S  check: [[1, -1], [-1, 2]]
ALL CHECKS PASS
```

### Rust

```rust
// Amalgamated free products and SL(2, Z) -- the check behind the card.  std only.
// A matrix [[a, b], [c, d]] is [a, b, c, d].  A word is a sign (+1 or -1, standing
// for I or -I) and a list of letters (name, power).
use std::collections::HashMap;
use std::f64::consts::PI;

type Mat = [i64; 4];
type Word = Vec<(char, i64)>;
const I: Mat = [1, 0, 0, 1]; const NEG: Mat = [-1, 0, 0, -1];
const S: Mat = [0, -1, 1, 0]; const U: Mat = [0, -1, 1, 1]; const T: Mat = [1, 1, 0, 1];

fn mul(m: Mat, n: Mat) -> Mat {
    [m[0] * n[0] + m[1] * n[2], m[0] * n[1] + m[1] * n[3], m[2] * n[0] + m[3] * n[2], m[2] * n[1] + m[3] * n[3]]
}
fn power(m: Mat, k: i64) -> Mat { let mut r = I; for _ in 0..k { r = mul(r, m); } r }
fn order(m: Mat) -> i64 { (1..13).find(|&k| power(m, k) == I).unwrap_or(0) } // smallest k <= 12 with m^k = I; 0 if none
fn gen(x: char) -> Mat { if x == 'S' { S } else { U } }
fn ord(x: char) -> i64 { if x == 'S' { 4 } else { 6 } }
fn value(sign: i64, word: &Word) -> Mat { word.iter().fold(if sign > 0 { I } else { NEG }, |r, &(x, e)| mul(r, power(gen(x), e))) }
fn show(sign: i64, word: &Word) -> String {
    let w: Vec<String> = word.iter().map(|&(x, e)| if e == 1 { x.to_string() } else { format!("{}^{}", x, e) }).collect();
    format!("{}{}", if sign > 0 { "+ " } else { "- " }, if w.is_empty() { "I".to_string() } else { w.join(" ") })
}
fn mat(m: Mat) -> String { format!("[[{}, {}], [{}, {}]]", m[0], m[1], m[2], m[3]) }

// Road 1: the Euclidean algorithm writes m in S and T, T = S^3 U and T^-1 = U^5 S
// spell it in S and U, then the reduction of the normal form theorem tidies it.
fn reduce_word(letters: &Word) -> (i64, Word) {
    let (mut sign, mut stack): (i64, Word) = (1, Vec::new());
    for &(x, e0) in letters {
        let mut e = e0;
        if let Some(&(y, f)) = stack.last() { if y == x { e += f; stack.pop(); } } // same factor: multiply
        e = e.rem_euclid(ord(x));
        let half = ord(x) / 2; // S^2 = U^3 = -I
        if e >= half { sign = -sign; e -= half; } // pull the glue out
        if e != 0 { stack.push((x, e)); }
    }
    (sign, stack)
}
fn t_power(k: i64, out: &mut Word) { for _ in 0..k.abs() { out.extend(if k > 0 { [('S', 3), ('U', 1)] } else { [('U', 5), ('S', 1)] }); } }
fn floor_div(a: i64, c: i64) -> i64 { let q = a / c; if a % c != 0 && ((a < 0) != (c < 0)) { q - 1 } else { q } }
fn euclid(m: Mat) -> (i64, Word) {
    let (mut a, mut b, mut c, mut d) = (m[0], m[1], m[2], m[3]);
    let mut letters: Word = Vec::new();
    while c != 0 {
        let q = floor_div(a, c);
        a -= q * c; b -= q * d; // m <- T^-q m
        t_power(q, &mut letters);
        (a, b, c, d) = (c, d, -a, -b); // m <- S^-1 m
        letters.push(('S', 1));
    }
    let _ = d;
    t_power(a * b, &mut letters); // now m = a T^k, a = +-1
    let (s, w) = reduce_word(&letters);
    (s * a, w)
}

// Road 2: list every alternating word up to length 10 and multiply it out.
fn normal_forms(n: usize) -> Vec<Word> {
    let (mut level, mut out): (Vec<Word>, Vec<Word>) = (vec![Vec::new()], vec![Vec::new()]);
    for _ in 0..n {
        let mut next = Vec::new();
        for w in &level { for &(x, es) in &[('S', &[1i64][..]), ('U', &[1i64, 2][..])] {
            if w.last().map_or(true, |l| l.0 != x) { for &e in es { let mut v = w.clone(); v.push((x, e)); next.push(v); } }
        } }
        out.extend(next.iter().cloned());
        level = next;
    }
    out
}

// Complex numbers for the action on the hyperbolic plane.
#[derive(Clone, Copy)]
struct Cx { re: f64, im: f64 }
fn cmul(p: Cx, q: Cx) -> Cx { Cx { re: p.re * q.re - p.im * q.im, im: p.re * q.im + p.im * q.re } }
fn cdiv(p: Cx, q: Cx) -> Cx { let n = q.re * q.re + q.im * q.im; Cx { re: (p.re * q.re + p.im * q.im) / n, im: (p.im * q.re - p.re * q.im) / n } }
fn act(m: Mat, z: Cx) -> Cx {
    let r = |v: i64| Cx { re: v as f64, im: 0.0 };
    let top = cmul(r(m[0]), z); let bot = cmul(r(m[2]), z);
    cdiv(Cx { re: top.re + m[1] as f64, im: top.im }, Cx { re: bot.re + m[3] as f64, im: bot.im })
}
fn pz(z: Cx) -> String { format!("{:.6}{:+.6}i", z.re, z.im) }
fn angle(u: Cx, w: Cx) -> f64 { ((u.re * w.re + u.im * w.im) / (u.re.hypot(u.im) * w.re.hypot(w.im))).acos() } // between two directions
fn corner(x: f64) -> f64 { // where Re z = x meets |z| = 1: the side going up against the arc going towards i
    let v = Cx { re: x, im: (1.0 - x * x).sqrt() }; let t = Cx { re: -v.im, im: v.re }; // t: the circle's tangent at v
    angle(Cx { re: 0.0, im: 1.0 }, if t.re * (0.0 - v.re) + t.im * (1.0 - v.im) > 0.0 { t } else { Cx { re: -t.re, im: -t.im } })
}
fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn chi(g: i64, h: i64, c: i64) -> (i64, i64) { // chi(G *_C H) = 1/g + 1/h - 1/c from the three orders, in lowest terms
    let (num, den) = (h * c + g * c - g * h, g * h * c); (num / gcd(num, den), den / gcd(num, den))
}

fn main() {
    let forms = normal_forms(10);
    let by_len: Vec<String> = (0..11).map(|l| forms.iter().filter(|w| w.len() == l).count().to_string()).collect();
    let mut mats: HashMap<Mat, (i64, Word)> = HashMap::new();
    for w in &forms { for &s in &[1i64, -1] { mats.insert(value(s, w), (s, w.clone())); } }
    println!("order of S, order of U         {} {}", order(S), order(U));
    assert!(order(S) == 4 && order(U) == 6, "orders 4 and 6");
    println!("S^2 = {}  U^3 = {}", mat(power(S, 2)), mat(power(U, 3)));
    println!("S^3 U = {}  (this is T)", mat(mul(power(S, 3), U)));
    println!("words of length 0..10          {}", by_len.join(" "));
    println!("signed words, distinct matrices {} {}", 2 * forms.len(), mats.len());
    let m: Mat = [2, 1, 1, 1];
    let hits: Vec<String> = mats.iter().filter(|(k, _)| **k == m).map(|(_, (s, w))| show(*s, w)).collect();
    let (es, ew) = euclid(m);
    println!("[[2, 1], [1, 1]] by Euclid     {}", show(es, &ew));
    println!("[[2, 1], [1, 1]] by listing    {}", hits.join(", "));
    let (ts, tw) = euclid(T);
    println!("T by Euclid                    {}", show(ts, &tw));

    // Ping-pong on the hyperbolic plane (PSL(2, Z) acts; -I moves nothing).
    let mut grid = Vec::new();
    for &x in &[0.1, 0.5, 1.0, 3.0] { for &y in &[0.1, 1.0, 5.0] { grid.push(Cx { re: x, im: y }); } }
    let u_ok = grid.iter().all(|&z| act(U, z).re < 0.0 && act(power(U, 2), z).re < 0.0);
    let s_ok = grid.iter().all(|&z| act(S, Cx { re: -z.re, im: z.im }).re > 0.0);
    println!("U, U^2 send right to left; S sends left to right: {} {} points each", if u_ok && s_ok { "yes" } else { "no" }, grid.len());
    let mut z = Cx { re: 1.0, im: 1.0 };
    let mut path = vec![pz(z)];
    for &(x, e) in ew.iter().rev() {
        z = act(power(gen(x), e), z);
        path.push(format!("{} -> {}", if e == 1 { x.to_string() } else { format!("{}^{}", x, e) }, pz(z)));
    }
    println!("bounce of 1+i: {}", path.join(" | "));
    let mz = act(m, Cx { re: 1.0, im: 1.0 });
    println!("[[2, 1], [1, 1]] sends 1+i to  {}", pz(mz));

    // The quotient's area pi/3, three ways.
    let n = 1000; let h = 1.0 / n as f64;
    let f = |x: f64| 1.0 / (1.0 - x * x).sqrt(); // area under the arc, per unit x
    let mut sum = 0.0;
    for i in 0..=n { let w = if i == 0 || i == n { 1.0 } else if i % 2 == 1 { 4.0 } else { 2.0 }; sum += w * f(-0.5 + i as f64 * h); }
    let simpson = h / 3.0 * sum;
    let angles = [corner(0.5), corner(-0.5), angle(Cx { re: 0.0, im: 1.0 }, Cx { re: 0.0, im: 1.0 })]; // at infinity both sides run up
    let defect = PI - angles.iter().sum::<f64>();
    let (sl, psl) = (chi(order(S), order(U), order(NEG)), chi(order(S) / 2, order(U) / 2, order(NEG) / 2));
    println!("corner angles of F {:.6} {:.6} {:.6}", angles[0], angles[1], angles[2]);
    println!("area: integral, angle defect, -2 pi chi {:.6} {:.6} {:.6}", simpson, defect, -2.0 * PI * (psl.0 as f64 / psl.1 as f64));
    println!("chi(SL(2, Z)) = 1/4 + 1/6 - 1/2 = {}/{}  chi(PSL(2, Z)) = {}/{}", sl.0, sl.1, psl.0, psl.1);
    let mut level2 = 0i64;
    for a in 0..2i64 { for b in 0..2i64 { for c in 0..2i64 { for d in 0..2i64 { if (a * d - b * c).rem_euclid(2) == 1 { level2 += 1; } } } } }
    let rank = (psl.1 - level2 * psl.0, psl.1); // 1 - level2 chi: a free group on r letters has chi = 1 - r
    println!("SL(2, Z/2) has {} elements; free rank of the index-6 subgroup = {}", level2, rank.0 / rank.1);

    // What breaks, and Try changing.
    println!("free product, no glue: S^2 U^3 = {}", mat(mul(power(S, 2), power(U, 3))));
    println!("letter inside C:       S U^3 S = {}", mat(mul(mul(S, power(U, 3)), S)));
    let free = chi(order(S), order(U), order(I)); // no glue: the trivial group, order 1
    println!("free-product chi 1/4 + 1/6 - 1 = {}/{}, area {:.6}", free.0, free.1, -4.0 * PI * (free.0 as f64 / free.1 as f64));
    let collapsed = order(power(U, 3)); // the pushout is <U>, order 6, with S = U^3
    println!("glue k -> S, k -> U^3 (not one-to-one): order of S becomes {}", collapsed);
    let tries = [("[[5, 3], [3, 2]]", mul(m, m)), ("T^3", power(T, 3)), ("[[1, 0], [1, 1]]", [1, 0, 1, 1]), ("[[1, -1], [-1, 2]]", [1, -1, -1, 2])];
    for &(name, t) in &tries {
        let (s, w) = euclid(t);
        println!("try {:<18} {}  check: {}", name, show(s, &w), mat(value(s, &w)));
    }

    assert!(power(S, 2) == NEG && NEG == power(U, 3), "the glue S^2 = U^3 = -I");
    assert!(mul(power(S, 3), U) == T && mul(T, mul(power(U, 5), S)) == I, "T = S^3 U and T^-1 = U^5 S");
    assert!(mats.len() == 2 * forms.len(), "normal form theorem: no two signed words give one matrix");
    assert!(hits == vec![show(es, &ew)], "listing and Euclid find the same word");
    assert!(value(es, &ew) == m && value(ts, &tw) == T && tries.iter().all(|&(_, t)| { let (s, w) = euclid(t); value(s, &w) == t }), "the words multiply back");
    assert!(u_ok && s_ok, "ping-pong regions");
    assert!((mz.re - z.re).abs() < 1e-12 && (mz.im - z.im).abs() < 1e-12, "bounce ends where the matrix sends 1+i");
    assert!((simpson - defect).abs() < 1e-9, "area: integral against the angle defect");
    assert!((simpson + 2.0 * PI * (psl.0 as f64 / psl.1 as f64)).abs() < 1e-9 && (simpson + 4.0 * PI * (sl.0 as f64 / sl.1 as f64)).abs() < 1e-9, "area: integral against chi");
    assert!(level2 == 6 && rank == (2 * psl.1, psl.1), "index 6, free rank 2");
    assert!(collapsed == 2, "a glue map that is not one-to-one makes S of order 2");
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
order of S, order of U         4 6
S^2 = [[-1, 0], [0, -1]]  U^3 = [[-1, 0], [0, -1]]
S^3 U = [[1, 1], [0, 1]]  (this is T)
words of length 0..10          1 3 4 6 8 12 16 24 32 48 64
signed words, distinct matrices 436 436
[[2, 1], [1, 1]] by Euclid     + S U S U^2
[[2, 1], [1, 1]] by listing    + S U S U^2
T by Euclid                    - S U
U, U^2 send right to left; S sends left to right: yes 12 points each
bounce of 1+i: 1.000000+1.000000i | U^2 -> -1.500000+0.500000i | S -> 0.600000+0.200000i | U -> -0.615385+0.076923i | S -> 1.600000+0.200000i
[[2, 1], [1, 1]] sends 1+i to  1.600000+0.200000i
corner angles of F 1.047198 1.047198 0.000000
area: integral, angle defect, -2 pi chi 1.047198 1.047198 1.047198
chi(SL(2, Z)) = 1/4 + 1/6 - 1/2 = -1/12  chi(PSL(2, Z)) = -1/6
SL(2, Z/2) has 6 elements; free rank of the index-6 subgroup = 2
free product, no glue: S^2 U^3 = [[1, 0], [0, 1]]
letter inside C:       S U^3 S = [[1, 0], [0, 1]]
free-product chi 1/4 + 1/6 - 1 = -7/12, area 7.330383
glue k -> S, k -> U^3 (not one-to-one): order of S becomes 2
try [[5, 3], [3, 2]]   + S U S U^2 S U S U^2  check: [[5, 3], [3, 2]]
try T^3                - S U S U S U  check: [[1, 3], [0, 1]]
try [[1, 0], [1, 1]]   - S U^2  check: [[1, 0], [1, 1]]
try [[1, -1], [-1, 2]] + U S U^2 S  check: [[1, -1], [-1, 2]]
ALL CHECKS PASS
```

The word counts by length, 1, 3, 4, 6, 8, 12, …, 64, double every two letters. That is the exponential growth of [Growth of groups](07-growth-of-groups.md), at $`\sqrt 2`$ per normal-form letter. With $`S`$ and $`T`$ as generators that card finds the golden ratio instead: the rate depends on the generators, the exponential type does not.

### Lean

Lean proves the normal form theorem for every amalgam, and that $`\mathrm{SL}(2, \mathbb{Z})`$ is this card's amalgam exactly.

- Suppose both maps from the glue are one-to-one, and the representatives are fixed as in the normal form theorem. Then every element has exactly one normal form $`k\,t_1 \cdots t_n`$.
- Suppose both maps from the glue are one-to-one. Then a reduced word with $`n \ge 1`$ letters is never the identity.
- Glue $`\mathbb{Z}/4`$ and $`\mathbb{Z}/6`$ along their elements of order 2. Then a one-to-one homomorphism takes the result onto $`\mathrm{SL}(2, \mathbb{Z})`$, and the generators to $`S`$ and $`U`$.
- $`S`$ has order 4, $`U`$ has order 6, and $`S^2 = U^3 = -I`$.
- The shift is $`T = S^3 U = -S\,U`$, and the cat map is $`S\,U\,S\,U^2`$.
- Both $`S^2 U^3`$ and $`S\,U^3\,S`$ equal $`I`$, the first two rows of What breaks.

The ping-pong regions, the 436 distinct words and the area $`\pi/3`$ are left to the Python and Rust checks.

```lean
-- Amalgamated free products: every element of an amalgam has exactly one normal form, a reduced word is never the identity, and SL(2, Z) is Z/4 and Z/6 glued along {I, -I}.
import Mathlib.GroupTheory.PushoutI
import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.Parity
import Mathlib.LinearAlgebra.Matrix.FixedDetMatrices

open Monoid Monoid.PushoutI Matrix

/-- The orders of the two factors: 4 for the powers of S, 6 for the powers of U. -/
abbrev factorOrder : Fin 2 → ℕ := ![4, 6]

/-- The two factors, the cyclic groups Z/4 and Z/6, written multiplicatively. -/
abbrev Factor (i : Fin 2) : Type := Multiplicative (ZMod (factorOrder i))

/-- The glue Z/2 = {1, k} sits in each factor on its element of order 2:
k goes to 2 in Z/4 (the image of S^2) and to 3 in Z/6 (the image of U^3). -/
def glue (i : Fin 2) : Multiplicative (ZMod 2) →* Factor i :=
  AddMonoidHom.toMultiplicative
    (ZMod.lift 2 ⟨zmultiplesHom (ZMod (factorOrder i)) ((factorOrder i / 2 : ℕ) : ZMod (factorOrder i)),
      by fin_cases i <;> decide⟩)

/-- The quarter turn S = [[0, -1], [1, 0]]. -/
def S : SpecialLinearGroup (Fin 2) ℤ := ⟨!![0, -1; 1, 0], by norm_num [det_fin_two]⟩

/-- The sixth turn U = [[0, -1], [1, 1]]. -/
def U : SpecialLinearGroup (Fin 2) ℤ := ⟨!![0, -1; 1, 1], by norm_num [det_fin_two]⟩

/-- The shift T = [[1, 1], [0, 1]]. -/
def T : SpecialLinearGroup (Fin 2) ℤ := ⟨!![1, 1; 0, 1], by norm_num [det_fin_two]⟩

/-- Arnold's cat map [[2, 1], [1, 1]]. -/
def catMap : SpecialLinearGroup (Fin 2) ℤ := ⟨!![2, 1; 1, 1], by norm_num [det_fin_two]⟩


lemma S_pow_four : S ^ 4 = 1 := by decide

lemma U_pow_six : U ^ 6 = 1 := by decide

/-- The map from Z/n to SL(2, Z) sending the generator to an element g with g^n = 1. -/
def cycHom (n : ℕ) (g : SpecialLinearGroup (Fin 2) ℤ) (hg : g ^ n = 1) :
    Multiplicative (ZMod n) →* SpecialLinearGroup (Fin 2) ℤ :=
  AddMonoidHom.toMultiplicativeLeft
    (ZMod.lift n ⟨zmultiplesHom (Additive (SpecialLinearGroup (Fin 2) ℤ)) (Additive.ofMul g), by
      simp only [zmultiplesHom_apply, natCast_zsmul]; rw [← ofMul_pow, hg]; rfl⟩)

lemma cycHom_ofAdd_one (n : ℕ) (g : SpecialLinearGroup (Fin 2) ℤ) (hg : g ^ n = 1) :
    cycHom n g hg (Multiplicative.ofAdd 1) = g := by
  have : (1 : ZMod n) = ((1 : ℤ) : ZMod n) := by simp
  simp only [cycHom, AddMonoidHom.coe_toMultiplicativeLeft, Function.comp_apply, toAdd_ofAdd]
  rw [this, ZMod.lift_coe]
  simp

/-- The two factor maps, Z/4 → SL(2, Z) through S and Z/6 → SL(2, Z) through U. -/
def factorHom : ∀ i : Fin 2, Factor i →* SpecialLinearGroup (Fin 2) ℤ :=
  fun i => Fin.cases (motive := fun i => Factor i →* SpecialLinearGroup (Fin 2) ℤ)
    (cycHom 4 S S_pow_four)
    (fun j => Fin.cases (motive := fun j => Factor j.succ →* SpecialLinearGroup (Fin 2) ℤ)
      (cycHom 6 U U_pow_six) (fun k => k.elim0) j) i

lemma factorHom_comp_glue (i : Fin 2) : (factorHom i).comp (glue i) = (factorHom 0).comp (glue 0) := by
  refine MonoidHom.ext fun x => ?_
  fin_cases i
  · rfl
  · show cycHom 6 U U_pow_six (glue 1 x) = cycHom 4 S S_pow_four (glue 0 x)
    revert x
    decide

/-- The map from the amalgam to SL(2, Z). -/
def toSL : PushoutI glue →* SpecialLinearGroup (Fin 2) ℤ :=
  PushoutI.lift factorHom ((factorHom 0).comp (glue 0)) factorHom_comp_glue

/-- The generator of Z/4 in the amalgam. -/
def sP : PushoutI glue := of (φ := glue) 0 (Multiplicative.ofAdd 1)
/-- The generator of Z/6 in the amalgam. -/
def uP : PushoutI glue := of (φ := glue) 1 (Multiplicative.ofAdd 1)
/-- The glued element of order 2 in the amalgam. -/
def zP : PushoutI glue := base glue (Multiplicative.ofAdd 1)

lemma toSL_sP : toSL sP = S := by
  simp only [toSL, sP, lift_of]
  exact cycHom_ofAdd_one 4 S S_pow_four

lemma toSL_uP : toSL uP = U := by
  simp only [toSL, uP, lift_of]
  exact cycHom_ofAdd_one 6 U U_pow_six

lemma toSL_zP : toSL zP = -1 := by
  simp only [toSL, zP, lift_base]
  decide

lemma sP_sq : sP ^ 2 = zP := by
  rw [sP, zP, ← map_pow, ← of_apply_eq_base glue 0]
  congr 1

lemma uP_cube : uP ^ 3 = zP := by
  rw [uP, zP, ← map_pow, ← of_apply_eq_base glue 1]
  congr 1

lemma zP_sq : zP ^ 2 = 1 := by
  rw [zP, ← map_pow]
  have : (Multiplicative.ofAdd (1 : ZMod 2)) ^ 2 = 1 := by decide
  rw [this, map_one]

lemma zP_comm (p : PushoutI glue) : zP * p = p * zP := by
  induction p using PushoutI.induction_on with
  | of i g =>
    fin_cases i
    · show zP * PushoutI.of (φ := glue) 0 g = PushoutI.of (φ := glue) 0 g * zP
      rw [zP, ← of_apply_eq_base glue 0, ← map_mul, ← map_mul, mul_comm]
    · show zP * PushoutI.of (φ := glue) 1 g = PushoutI.of (φ := glue) 1 g * zP
      rw [zP, ← of_apply_eq_base glue 1, ← map_mul, ← map_mul, mul_comm]
  | base h => rw [zP, ← map_mul, ← map_mul, mul_comm]
  | mul x y hx hy => rw [← mul_assoc, hx, mul_assoc, hy, mul_assoc]

lemma zP_left (x y : PushoutI glue) : x * (zP * y) = zP * (x * y) := by
  rw [← mul_assoc, ← zP_comm, mul_assoc]

/-- A word in a = s u (true) and b = s u^2 (false). -/
def wordP (l : List Bool) : PushoutI glue :=
  (l.map fun x => if x then sP * uP else sP * uP ^ 2).prod

lemma wordP_nil : wordP [] = 1 := rfl

lemma wordP_append (l : List Bool) (x : Bool) :
    wordP (l ++ [x]) = wordP l * (if x then sP * uP else sP * uP ^ 2) := by
  simp [wordP, List.map_append, List.prod_append]

/-- The elements written z^e u^c w s^δ with e < 2, c < 3, δ < 2 and w a word in a and b. -/
def IsForm (p : PushoutI glue) : Prop :=
  ∃ e c δ : ℕ, e < 2 ∧ c < 3 ∧ δ < 2 ∧ ∃ l : List Bool, p = zP ^ e * uP ^ c * wordP l * sP ^ δ

lemma isForm_zP_mul {e c δ : ℕ} (he : e < 2) (hc : c < 3) (hδ : δ < 2) (l : List Bool) :
    IsForm (zP * (zP ^ e * uP ^ c * wordP l * sP ^ δ)) := by
  interval_cases e
  · exact ⟨1, c, δ, by norm_num, hc, hδ, l, by simp [mul_assoc]⟩
  · refine ⟨0, c, δ, by norm_num, hc, hδ, l, ?_⟩
    rw [← mul_assoc, ← mul_assoc, ← mul_assoc, pow_one, ← sq, zP_sq]
    simp

lemma isForm_mul_sP {p : PushoutI glue} (hp : IsForm p) : IsForm (p * sP) := by
  obtain ⟨e, c, δ, he, hc, hδ, l, rfl⟩ := hp
  interval_cases δ
  · exact ⟨e, c, 1, he, hc, by norm_num, l, by simp⟩
  · have : zP ^ e * uP ^ c * wordP l * sP ^ 1 * sP = zP * (zP ^ e * uP ^ c * wordP l * sP ^ 0) := by
      rw [pow_one, mul_assoc _ sP sP, ← sq, sP_sq, pow_zero, mul_one, zP_comm]
    rw [this]
    exact isForm_zP_mul he hc (by norm_num) l

lemma isForm_mul_uP {p : PushoutI glue} (hp : IsForm p) : IsForm (p * uP) := by
  obtain ⟨e, c, δ, he, hc, hδ, l, rfl⟩ := hp
  interval_cases δ
  · induction l using List.reverseRecOn with
    | nil =>
      interval_cases c
      · exact ⟨e, 1, 0, he, by norm_num, by norm_num, [], by simp [wordP_nil]⟩
      · exact ⟨e, 2, 0, he, by norm_num, by norm_num, [], by simp [wordP_nil, mul_assoc, sq]⟩
      · have : zP ^ e * uP ^ 2 * wordP [] * sP ^ 0 * uP = zP * (zP ^ e * uP ^ 0 * wordP [] * sP ^ 0) := by
          simp only [wordP_nil, pow_zero, mul_one]
          rw [mul_assoc, ← pow_succ, uP_cube, zP_comm]
        rw [this]
        exact isForm_zP_mul he (by norm_num) (by norm_num) []
    | append_singleton L x _ =>
      cases x
      · have : zP ^ e * uP ^ c * wordP (L ++ [false]) * sP ^ 0 * uP =
            zP * (zP ^ e * uP ^ c * wordP L * sP ^ 1) := by
          rw [wordP_append]
          simp only [Bool.false_eq_true, ↓reduceIte, pow_zero, mul_one, pow_one]
          simp only [mul_assoc]
          rw [← pow_succ, uP_cube, ← zP_comm sP, zP_left, zP_left, zP_left]
        rw [this]
        exact isForm_zP_mul he hc (by norm_num) L
      · refine ⟨e, c, 0, he, hc, by norm_num, L ++ [false], ?_⟩
        rw [wordP_append, wordP_append]
        simp only [↓reduceIte, Bool.false_eq_true, pow_zero, mul_one, mul_assoc, sq]
  · refine ⟨e, c, 0, he, hc, by norm_num, l ++ [true], ?_⟩
    rw [wordP_append]
    simp only [↓reduceIte, pow_zero, mul_one, pow_one, mul_assoc]

lemma ofAdd_eq_pow {n : ℕ} [NeZero n] (g : Multiplicative (ZMod n)) :
    g = Multiplicative.ofAdd 1 ^ (Multiplicative.toAdd g).val := by
  rw [← ofAdd_nsmul, nsmul_eq_mul, mul_one, ZMod.natCast_zmod_val]
  rfl

lemma isForm_all (p : PushoutI glue) : IsForm p := by
  suffices h : ∀ q, IsForm q → IsForm (q * p) by
    simpa using h 1 ⟨0, 0, 0, by norm_num, by norm_num, by norm_num, [], by simp [wordP_nil]⟩
  induction p using PushoutI.induction_on with
  | of i g =>
    fin_cases i
    · show ∀ q, IsForm q → IsForm (q * PushoutI.of (φ := glue) 0 g)
      intro q hq
      have hg : (g : Factor 0) = Multiplicative.ofAdd 1 ^ (Multiplicative.toAdd g).val :=
        ofAdd_eq_pow (n := 4) g
      rw [hg, map_pow, ← sP]
      generalize (Multiplicative.toAdd g).val = n
      induction n with
      | zero => simpa using hq
      | succ n ih => rw [pow_succ, ← mul_assoc]; exact isForm_mul_sP ih
    · show ∀ q, IsForm q → IsForm (q * PushoutI.of (φ := glue) 1 g)
      intro q hq
      have hg : (g : Factor 1) = Multiplicative.ofAdd 1 ^ (Multiplicative.toAdd g).val :=
        ofAdd_eq_pow (n := 6) g
      rw [hg, map_pow, ← uP]
      generalize (Multiplicative.toAdd g).val = n
      induction n with
      | zero => simpa using hq
      | succ n ih => rw [pow_succ, ← mul_assoc]; exact isForm_mul_uP ih
  | base h =>
    intro q hq
    rw [← of_apply_eq_base glue 0]
    have hg : (glue 0 h : Factor 0) = Multiplicative.ofAdd 1 ^ (Multiplicative.toAdd (glue 0 h)).val :=
      ofAdd_eq_pow (n := 4) _
    rw [hg, map_pow, ← sP]
    generalize (Multiplicative.toAdd (glue 0 h)).val = n
    induction n with
    | zero => simpa using hq
    | succ n ih => rw [pow_succ, ← mul_assoc]; exact isForm_mul_sP ih
  | mul x y hx hy =>
    intro q hq
    rw [← mul_assoc]
    exact hy _ (hx q hq)

/-- Up to a sign σ, the matrix has diagonal entries at least 1, off-diagonal entries at least 0,
and entries summing to at least 2 + n. -/
def Positive (M : SpecialLinearGroup (Fin 2) ℤ) (n : ℕ) : Prop :=
  ∃ σ : ℤ, (σ = 1 ∨ σ = -1) ∧ 1 ≤ σ * M 0 0 ∧ 0 ≤ σ * M 0 1 ∧ 0 ≤ σ * M 1 0 ∧ 1 ≤ σ * M 1 1 ∧
    (2 + n : ℤ) ≤ σ * (M 0 0 + M 0 1 + M 1 0 + M 1 1)

lemma SU_coe : ((S * U : SpecialLinearGroup (Fin 2) ℤ) : Matrix (Fin 2) (Fin 2) ℤ) = !![-1, -1; 0, -1] := by
  decide

lemma SU2_coe : ((S * U ^ 2 : SpecialLinearGroup (Fin 2) ℤ) : Matrix (Fin 2) (Fin 2) ℤ) =
    !![-1, 0; -1, -1] := by
  decide

lemma positive_wordP (l : List Bool) : Positive (toSL (wordP l)) l.length := by
  induction l using List.reverseRecOn with
  | nil => exact ⟨1, Or.inl rfl, by simp [wordP_nil]⟩
  | append_singleton L x ih =>
    obtain ⟨σ, hσ, h00, h01, h10, h11, hsum⟩ := ih
    refine ⟨-σ, by rcases hσ with h | h <;> simp [h], ?_⟩
    rw [wordP_append]
    cases x
    · simp only [Bool.false_eq_true, ↓reduceIte, map_mul, map_pow, toSL_sP, toSL_uP,
        SpecialLinearGroup.coe_mul]
      rw [← SpecialLinearGroup.coe_mul S, SU2_coe]
      simp only [Matrix.mul_apply, Fin.sum_univ_two, List.length_append, List.length_singleton]
      simp
      refine ⟨by linarith, by linarith, by linarith, by linarith, by linarith⟩
    · simp only [↓reduceIte, map_mul, toSL_sP, toSL_uP, SpecialLinearGroup.coe_mul]
      rw [← SpecialLinearGroup.coe_mul S, SU_coe]
      simp only [Matrix.mul_apply, Fin.sum_univ_two, List.length_append, List.length_singleton]
      simp
      refine ⟨by linarith, by linarith, by linarith, by linarith, by linarith⟩

lemma positive_zP_pow_mul (e : ℕ) (he : e < 2) (l : List Bool) :
    Positive (toSL (zP ^ e * wordP l)) l.length := by
  interval_cases e
  · simpa using positive_wordP l
  · obtain ⟨σ, hσ, h00, h01, h10, h11, hsum⟩ := positive_wordP l
    refine ⟨-σ, by rcases hσ with h | h <;> simp [h], ?_⟩
    simp only [pow_one, map_mul, toSL_zP, neg_one_mul, SpecialLinearGroup.coe_neg, Matrix.neg_apply]
    refine ⟨by linarith, by linarith, by linarith, by linarith, by linarith⟩

lemma solve_middle {M : SpecialLinearGroup (Fin 2) ℤ} {c δ : ℕ} (hc : c ≤ 6) (hδ : δ ≤ 4)
    (h : U ^ c * M * S ^ δ = 1) : M = U ^ (6 - c) * S ^ (4 - δ) := by
  have h1 : U ^ (6 - c) * U ^ c = 1 := by rw [← pow_add, Nat.sub_add_cancel hc, U_pow_six]
  have h2 : S ^ δ * S ^ (4 - δ) = 1 := by rw [← pow_add, Nat.add_sub_cancel' hδ, S_pow_four]
  calc M = U ^ (6 - c) * U ^ c * M * (S ^ δ * S ^ (4 - δ)) := by rw [h1, h2, one_mul, mul_one]
    _ = U ^ (6 - c) * (U ^ c * M * S ^ δ) * S ^ (4 - δ) := by simp only [mul_assoc]
    _ = U ^ (6 - c) * S ^ (4 - δ) := by rw [h, mul_one]

lemma middle_table : ∀ c : Fin 3, ∀ δ : Fin 2, (c = 0 ∧ δ = 0) ∨
    (((U ^ (6 - c.val) * S ^ (4 - δ.val) : SpecialLinearGroup (Fin 2) ℤ) 0 0 < 1 ∨
      (U ^ (6 - c.val) * S ^ (4 - δ.val) : SpecialLinearGroup (Fin 2) ℤ) 0 1 < 0 ∨
      (U ^ (6 - c.val) * S ^ (4 - δ.val) : SpecialLinearGroup (Fin 2) ℤ) 1 0 < 0 ∨
      (U ^ (6 - c.val) * S ^ (4 - δ.val) : SpecialLinearGroup (Fin 2) ℤ) 1 1 < 1) ∧
    (-(U ^ (6 - c.val) * S ^ (4 - δ.val) : SpecialLinearGroup (Fin 2) ℤ) 0 0 < 1 ∨
      -(U ^ (6 - c.val) * S ^ (4 - δ.val) : SpecialLinearGroup (Fin 2) ℤ) 0 1 < 0 ∨
      -(U ^ (6 - c.val) * S ^ (4 - δ.val) : SpecialLinearGroup (Fin 2) ℤ) 1 0 < 0 ∨
      -(U ^ (6 - c.val) * S ^ (4 - δ.val) : SpecialLinearGroup (Fin 2) ℤ) 1 1 < 1)) := by
  decide

lemma toSL_eq_one {p : PushoutI glue} (hp : toSL p = 1) : p = 1 := by
  obtain ⟨e, c, δ, he, hc, hδ, l, rfl⟩ := isForm_all p
  have hcomm : zP ^ e * uP ^ c = uP ^ c * zP ^ e := ((show Commute zP (uP ^ c) from zP_comm _).pow_left e).eq
  have hM : toSL (zP ^ e * wordP l) = U ^ (6 - c) * S ^ (4 - δ) := by
    apply solve_middle (by omega) (by omega)
    rw [hcomm, mul_assoc (uP ^ c), map_mul, map_mul, map_mul] at hp
    simpa [toSL_uP, toSL_sP] using hp
  have hpos := positive_zP_pow_mul e he l
  rw [hM] at hpos
  obtain ⟨σ, hσ, h00, h01, h10, h11, hsum⟩ := hpos
  rcases middle_table ⟨c, hc⟩ ⟨δ, hδ⟩ with ⟨hc0, hδ0⟩ | ⟨hA, hB⟩
  · simp only [Fin.ext_iff, Fin.val_zero] at hc0 hδ0
    subst hc0 hδ0
    simp only [Nat.sub_zero, U_pow_six, S_pow_four, mul_one] at hM hsum
    simp only [SpecialLinearGroup.coe_one, Matrix.one_apply_eq, Matrix.one_apply_ne, ne_eq,
      zero_ne_one, not_false_eq_true, one_ne_zero, add_zero] at hsum
    have hl : l.length = 0 := by rcases hσ with rfl | rfl <;> omega
    rw [List.length_eq_zero_iff] at hl
    subst hl
    interval_cases e
    · simp [wordP_nil]
    · exfalso
      simp only [pow_one, wordP_nil, mul_one, toSL_zP] at hM
      exact absurd hM (by decide)
  · exfalso
    simp only at hA hB
    rcases hσ with rfl | rfl
    · simp only [one_mul] at h00 h01 h10 h11
      omega
    · simp only [neg_one_mul] at h00 h01 h10 h11
      omega

lemma toSL_injective : Function.Injective toSL := by
  intro p q h
  have : toSL (p * q⁻¹) = 1 := by rw [map_mul, map_inv, h, mul_inv_cancel]
  exact mul_inv_eq_one.mp (toSL_eq_one this)

lemma toSL_surjective : Function.Surjective toSL := by
  rw [← MonoidHom.range_eq_top, eq_top_iff, ← SpecialLinearGroup.SL2Z_generators,
    Subgroup.closure_le]
  have hS : ModularGroup.S = S := by decide
  have hT : ModularGroup.T = S ^ 3 * U := by decide
  rintro x (rfl | rfl)
  · exact ⟨sP, by rw [toSL_sP, hS]⟩
  · exact ⟨sP ^ 3 * uP, by rw [map_mul, map_pow, toSL_sP, toSL_uP, hT]⟩

/-- SL(2, Z) is the amalgamated free product Z/4 *_{Z/2} Z/6: the cyclic groups of orders 4 and 6
glued along their common subgroup of order 2, by an isomorphism sending the generator of Z/4 to the
quarter turn S and the generator of Z/6 to the sixth turn U. -/
theorem sl2z_equiv_amalgam_z4_z6 :
    ∃ e : PushoutI glue ≃* SpecialLinearGroup (Fin 2) ℤ,
      e (of (0 : Fin 2) (Multiplicative.ofAdd 1)) = S ∧
      e (of (1 : Fin 2) (Multiplicative.ofAdd 1)) = U := by
  exact ⟨MulEquiv.ofBijective toSL ⟨toSL_injective, toSL_surjective⟩, toSL_sP, toSL_uP⟩

/-- The normal form theorem: if every map from the glue H into the factors is one-to-one, and a
representative is chosen in each coset of the glue (with 1 for the glue itself), then every element
of the amalgam is, in exactly one way, a member k of the glue times an alternating word
t_1 ⋯ t_n of representatives other than 1. -/
theorem normal_form_unique {ι H : Type*} {G : ι → Type*} [∀ i, Group (G i)] [Group H]
    {φ : ∀ i, H →* G i} (d : NormalWord.Transversal φ) :
    Function.Bijective (NormalWord.prod : NormalWord d → PushoutI φ) := by
  classical
  refine ⟨NormalWord.prod_injective, fun g => ⟨NormalWord.equiv g, ?_⟩⟩
  exact NormalWord.equiv.symm_apply_apply g

/-- Corollary: if every map from the glue into the factors is one-to-one, a reduced word (letters
alternating between factors, each outside the glue) with at least one letter is never the identity
of the amalgam. -/
theorem reduced_word_ne_one {ι H : Type*} {G : ι → Type*} [∀ i, Group (G i)] [Group H]
    {φ : ∀ i, H →* G i} (hφ : ∀ i, Function.Injective (φ i))
    (w : CoprodI.Word G) (hw : Reduced φ w) (hne : w ≠ CoprodI.Word.empty) :
    ofCoprodI (φ := φ) w.prod ≠ 1 := by
  intro h
  exact hne (hw.eq_empty_of_mem_range hφ (h ▸ one_mem _))

-- The card's whole-number examples, checked exactly.
-- S has order 4 and U has order 6.
example : S ^ 4 = 1 ∧ S ^ 2 ≠ 1 := by decide
example : U ^ 6 = 1 ∧ U ^ 2 ≠ 1 ∧ U ^ 3 ≠ 1 := by decide
-- S^2 = U^3 = -I.
example : S ^ 2 = -1 ∧ U ^ 3 = -1 := by decide
-- T = S^3 U = -S U.
example : T = S ^ 3 * U ∧ T = -(S * U) := by decide
-- The cat map [[2, 1], [1, 1]] is S U S U^2.
example : catMap = S * U * S * U ^ 2 := by decide
-- What breaks: in the free product S^2 U^3 has length 2, but as matrices it is I; and S U^3 S = I.
example : S ^ 2 * U ^ 3 = 1 ∧ S * U ^ 3 * S = 1 := by decide

#print axioms S_pow_four
#print axioms U_pow_six
#print axioms cycHom_ofAdd_one
#print axioms factorHom_comp_glue
#print axioms toSL_sP
#print axioms toSL_uP
#print axioms toSL_zP
#print axioms sP_sq
#print axioms uP_cube
#print axioms zP_sq
#print axioms zP_comm
#print axioms zP_left
#print axioms wordP_nil
#print axioms wordP_append
#print axioms isForm_zP_mul
#print axioms isForm_mul_sP
#print axioms isForm_mul_uP
#print axioms ofAdd_eq_pow
#print axioms isForm_all
#print axioms SU_coe
#print axioms SU2_coe
#print axioms positive_wordP
#print axioms positive_zP_pow_mul
#print axioms solve_middle
#print axioms middle_table
#print axioms toSL_eq_one
#print axioms toSL_injective
#print axioms toSL_surjective
#print axioms sl2z_equiv_amalgam_z4_z6
#print axioms normal_form_unique
#print axioms reduced_word_ne_one
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'S_pow_four' depends on axioms: [propext, Classical.choice, Quot.sound]
'U_pow_six' depends on axioms: [propext, Classical.choice, Quot.sound]
'cycHom_ofAdd_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'factorHom_comp_glue' depends on axioms: [propext, Classical.choice, Quot.sound]
'toSL_sP' depends on axioms: [propext, Classical.choice, Quot.sound]
'toSL_uP' depends on axioms: [propext, Classical.choice, Quot.sound]
'toSL_zP' depends on axioms: [propext, Classical.choice, Quot.sound]
'sP_sq' depends on axioms: [propext, Classical.choice, Quot.sound]
'uP_cube' depends on axioms: [propext, Classical.choice, Quot.sound]
'zP_sq' depends on axioms: [propext, Classical.choice, Quot.sound]
'zP_comm' depends on axioms: [propext, Classical.choice, Quot.sound]
'zP_left' depends on axioms: [propext, Classical.choice, Quot.sound]
'wordP_nil' depends on axioms: [propext, Classical.choice, Quot.sound]
'wordP_append' depends on axioms: [propext, Classical.choice, Quot.sound]
'isForm_zP_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
'isForm_mul_sP' depends on axioms: [propext, Classical.choice, Quot.sound]
'isForm_mul_uP' depends on axioms: [propext, Classical.choice, Quot.sound]
'ofAdd_eq_pow' depends on axioms: [propext, Quot.sound]
'isForm_all' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU_coe' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU2_coe' depends on axioms: [propext, Classical.choice, Quot.sound]
'positive_wordP' depends on axioms: [propext, Classical.choice, Quot.sound]
'positive_zP_pow_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
'solve_middle' depends on axioms: [propext, Classical.choice, Quot.sound]
'middle_table' depends on axioms: [propext, Classical.choice, Quot.sound]
'toSL_eq_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'toSL_injective' depends on axioms: [propext, Classical.choice, Quot.sound]
'toSL_surjective' depends on axioms: [propext, Classical.choice, Quot.sound]
'sl2z_equiv_amalgam_z4_z6' depends on axioms: [propext, Classical.choice, Quot.sound]
'normal_form_unique' depends on axioms: [propext, Classical.choice, Quot.sound]
'reduced_word_ne_one' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: what is the word for the square of the cat map? Change `M` to `mul(M, M)`, which is `[[5, 3], [3, 2]]`. Answer: $`+\,S\,U\,S\,U^2\,S\,U\,S\,U^2`$, the word written twice. It starts with $`S`$ and ends with a power of $`U`$, so nothing cancels at the joint.
> - Guess first: how long is the word for $`T^3`$? Set `M = (1, 3, 0, 1)` and read the Euclid line. Answer: $`-\,S\,U\,S\,U\,S\,U`$, length 6. Each $`T`$ adds two letters, so $`T`$ has infinite order.
> - Guess first: the word for the inverse `[[1, -1], [-1, 2]]`. Set `M = (1, -1, -1, 2)`. Answer: $`+\,U\,S\,U^2\,S`$: the word read backwards, each letter inverted. The four inverses are $`U^{-2} = -U`$, $`S^{-1} = -S`$, $`U^{-1} = -U^2`$ and $`S^{-1} = -S`$, and their four signs cancel.
> - Guess first: the word for `[[1, 0], [1, 1]]`, the downward shear. Set `M = (1, 0, 1, 1)`. Answer: $`-\,S\,U^2`$, length 2.

---

## The usual mistake

> [!warning]
> **Treating $`\mathrm{SL}(2, \mathbb{Z})`$ as the free product $`\mathbb{Z}/4 * \mathbb{Z}/6`$.** The two cyclic groups share $`-I`$, and that one shared element is the whole difference. In the free product, $`S^2 U^3`$ is a reduced word of length 2. In the matrices it is $`I`$. Free products have no rules across the factors; amalgams have exactly the glue's rules.
>
> Smaller traps:
> - **Mixing up $`\mathrm{SL}`$ and $`\mathrm{PSL}`$.** $`S`$ has order 4 in $`\mathrm{SL}(2, \mathbb{Z})`$ and order 2 in $`\mathrm{PSL}(2, \mathbb{Z})`$. Using order 2 in $`\mathrm{SL}`$ puts $`S^2 = I`$, but $`S^2`$ is `[[-1, 0], [0, -1]]`.
> - **Reading "alternating" as "reduced".** $`S\,U^3\,S`$ alternates and equals $`I`$. Each letter must lie outside the glue.
> - **Forgetting the representatives.** The normal form is unique only after one representative per coset is fixed. $`-S\,U`$ and $`S^3 U`$ are the same element; only the first uses the representatives $`S`$ and $`U`$.
> - **Counting $`\chi`$ with the free-product formula.** $`1/4 + 1/6 - 1 = -7/12`$ predicts an area of 7.330383 for $`F`$, not 1.047198.

---

## Where you meet it in real life

- **Modular forms.** Symmetry under $`S`$ and $`T`$ gives symmetry under all of $`\mathrm{SL}(2, \mathbb{Z})`$. The fixed points of $`S`$ and $`U`$, at $`i`$ and $`e^{2\pi i/3}`$, are the special points of the dimension formula in [Modular forms](../../21-Algebraic%20and%20analytic%20number%20theory/07-Diophantine%20and%20Modular/07-modular-forms-in-outline.md).
- **Knots and braids.** The trefoil's loop group $`\langle \xi, \eta \mid \xi^2 = \eta^3\rangle`$ is also the group of braids on three strands, and $`\mathrm{SL}(2, \mathbb{Z})`$ is its quotient by $`\xi^4 = 1`$. See [Braid groups](12-braid-groups.md).
- **Maps of a doughnut.** $`\mathrm{SL}(2, \mathbb{Z})`$ is the group of orientation-keeping ways to map a torus onto itself, up to deformation. Arnold's cat map is one.
- **Surfaces.** Two one-holed tori glued along their boundary circles make a two-holed torus. Its loop group is two free groups on 2 letters, amalgamated over the boundary loop's $`\mathbb{Z}`$.
- **Continued fractions.** Step 4's quotients $`q`$ are the terms of a continued fraction of $`a/c`$ written with minus signs, $`a/c = q_1 - 1/(q_2 - 1/(q_3 - \dots))`$, so a normal form and a continued fraction carry the same information.

> **Say it back**
> An amalgamated free product glues two groups along a shared subgroup and adds no other rule. The normal form theorem says each element is a piece of the glue times an alternating word of letters outside the glue, in exactly one way, so a reduced word is never the identity. Van Kampen's theorem produces amalgams whenever two spaces are glued along a piece whose loops survive in both. $`\mathrm{SL}(2, \mathbb{Z})`$ is the 4 powers of $`S`$ and the 6 powers of $`U`$ glued along $`\{I, -I\}`$: ping-pong on the hyperbolic plane proves it, and the cat map comes out as $`S\,U\,S\,U^2`$.

---

## What this builds on

- [Cayley graphs and quasi-isometry](04-cayley-graphs-and-quasi-isometry.md): pictures a group as a graph of its words. The normal forms here give each element one preferred path from the identity in such a graph.
- [Van Kampen's theorem](../../17-Topology/04-Homotopy/06-van-kampens-theorem.md): free products, the ping-pong argument, and the loop group of a glued space, which Step 3 turns into an amalgam.
- [Presentations](../../03-Algebra/08-Groups/15-group-presentations.md): generators and relations, and von Dyck's theorem, which lets Step 2 build the action on normal forms.
- [Modular forms](../../21-Algebraic%20and%20analytic%20number%20theory/07-Diophantine%20and%20Modular/07-modular-forms-in-outline.md): the matrices $`S`$ and $`T`$ and the region $`F`$ whose area Step 7 reads off.
- [SL(2, R) and the hyperbolic plane](../10-Lie%20and%20Topological%20Groups%20in%20Depth/05-sl2r-and-the-upper-half-plane.md): how a matrix moves the half-plane, used for ping-pong in Step 5.

## Where this goes next

- [HNN extensions](09-hnn-extensions-and-baumslag-solitar-groups.md): the second way to glue, a group glued to itself along two copies of a subgroup.
- [Bass-Serre theory](10-bass-serre-trees.md): every amalgam acts on a tree, and $`\mathrm{SL}(2, \mathbb{Z})`$ acts on one with vertex groups $`\mathbb{Z}/4`$, $`\mathbb{Z}/6`$ and edge group $`\{I, -I\}`$.
- [Braid groups](12-braid-groups.md): the trefoil group of Step 3 as braids on three strands.
- [Fuchsian groups](13-fuchsian-groups-and-the-area-formula.md): the area formula behind $`\pi/3 = -2\pi\chi`$.
- [Arithmetic groups](15-arithmetic-groups-and-congruence-subgroups.md): the subgroup of matrices congruent to $`I`$ mod 2, and its relatives for every modulus.

The question this card leaves open: which groups split as an amalgam at all, and how can a group's action on a tree reveal that splitting?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page, except Hatcher's author page, which carries the full text.

- Serre, Jean-Pierre. *Trees*. Springer, 1980. [doi:10.1007/978-3-642-61856-7](https://doi.org/10.1007/978-3-642-61856-7). Amalgams and their normal form (chapter I), $`\mathrm{SL}(2, \mathbb{Z})`$ as an amalgam, Kurosh's theorem, and the Euler characteristic of groups.
- Lyndon, Roger C., and Paul E. Schupp. *Combinatorial Group Theory*. Springer, 2001. [doi:10.1007/978-3-642-61896-3](https://doi.org/10.1007/978-3-642-61896-3). Chapter IV: free products with amalgamation, reduced words and the normal form, at textbook pace.
- Alperin, Roger C. "PSL2(Z) = Z2 * Z3." *The American Mathematical Monthly* 100, no. 4 (1993): 385. [doi:10.2307/2324963](https://doi.org/10.2307/2324963). The one-page ping-pong proof of Step 5.
- Hatcher, Allen. *Algebraic Topology*. Cambridge University Press, 2002. [Author's page for the book, with the full text](https://pi.math.cornell.edu/~hatcher/AT/ATpage.html). Section 1.2: van Kampen's theorem and the loop groups of torus knots, which are amalgams of two copies of $`\mathbb{Z}`$.

# The word problem: deciding whether a word in the generators is the identity, solved for free groups and by Dehn's algorithm for surface groups, and measured by the area of van Kampen diagrams

[Syllabus](../../../SYLLABUS.md) → [Differential geometry and Lie groups](../README.md) → [Geometric Group Theory](../README.md#s11) → The word problem

---

## General Overview

A courier in a grid city drives 3 blocks east, 3 north, 3 west and 3 south. The van is back at the depot. Write a for one block east, b for one block north, and capitals for the reverse moves: A is west, B is south. The route is the word aaabbbAAABBB, and it spells "stay put".

A proof that uses only the city's one rule, "east then north equals north then east", must use it 9 times: once for each block the route encloses. A square route of side n needs n² uses. That count is the word's **area**.

The **word problem** asks: given a group by letters and rules (a presentation), and a word in the letters, does the word equal the identity, the do-nothing element? Three answers:

- **Free group**, no rules: cancel neighbouring pairs such as aA; the word is the identity exactly when nothing is left.
- **Surface group of genus 2**, the loops on a two-holed doughnut: Dehn's algorithm finds more than half of the one rule inside the word, swaps it for the shorter rest, and repeats.
- **Some finite presentations:** Novikov and Boone showed that no computer program can decide.

The worst area over all words of length at most N that equal the identity is the **Dehn function**: quadratic for the grid city, linear for the doughnut.

**A word equals the identity exactly when it bounds a van Kampen diagram, a flat map built from rule-shaped cells; the fewest cells is the word's area, and the worst area at each length, the Dehn function, measures how hard the word problem is.**

**What kind of fact this is:** definitions (area, van Kampen diagram, Dehn function) and theorems. Free reduction, the grid city's areas and its Dehn function bounds are proved on this card in Why it works. Van Kampen's lemma is proved in outline. Dehn's "more than half" theorem and the Novikov-Boone theorem are stated with sources, not proved; the genus-2 bound $`N/2`$ follows from Dehn's theorem.

### The picture: the courier's route as a van Kampen diagram

<p align="center"><img src="../figures/word-problem-and-dehn-functions.svg" alt="A 3 by 3 grid of square cells numbered 1 to 9. Every edge carries an arrow: right on horizontal edges, up on vertical edges. The outer arrows are labelled a along the bottom and top and b along the left and right. A dot marks the start at the bottom-left corner." width="420"></p>

Drawn to scale, 80 units per block. Every horizontal edge, inside or out, reads a in its arrow's direction, and every vertical edge reads b; only the outer ones carry the letter. Read counterclockwise from the dot, the outside spells aaabbbAAABBB: top and left edges are run against their arrows. Each of the 9 cells, read counterclockwise from its lower-left corner, spells abAB: one use of the rule.

---

## The formula

A **presentation** $`\langle S \mid R \rangle`$ lists generators $`S`$ and relators $`R`$, words declared equal to 1 ([Presentations](../../03-Algebra/08-Groups/15-group-presentations.md)). A capital letter is the inverse: A is $`a^{-1}`$. A word $`w`$ has length $`|w|`$, its number of letters, written $`N`$.

Two moves are free: deleting or inserting a letter next to its inverse, such as aA. One move costs 1: inserting or deleting a relator, or its inverse, anywhere in the word. Then:

```math
\mathrm{Area}(w) = \text{fewest paid moves that turn } w \text{ into the empty word}, \qquad D(N) = \max\{\, \mathrm{Area}(w) : w = 1 \text{ in } G,\ |w| \le N \,\}
```

**Read it aloud:** the area of a word that equals the identity is the fewest uses of the rules that prove it; the Dehn function at N is the worst area among such words of length at most N.

The three groups on this card:

```math
D_{F_2}(N) = 0, \qquad \tfrac{1}{16}N^2 \le D_{\mathbb{Z}^2}(N) \le \tfrac{1}{4}N^2 \ (N \text{ a multiple of } 4), \qquad D_{\pi_1(\Sigma_2)}(N) \le \tfrac{1}{2}N
```

**Read it aloud:** the free group needs no rules; the grid's worst area grows like the square of the length; the two-holed doughnut's grows at most like half the length.

Here $`F_2 = \langle a, b \mid \ \rangle`$, $`\mathbb{Z}^2 = \langle a, b \mid abAB \rangle`$, and $`\pi_1(\Sigma_2) = \langle a_1, b_1, a_2, b_2 \mid a_1 b_1 A_1 B_1 a_2 b_2 A_2 B_2 \rangle`$, the loop group of the genus-2 surface $`\Sigma_2`$ ([CW complexes](../../17-Topology/04-Homotopy/07-cw-complexes-and-gluing-cells.md) reads it off one octagon with its sides glued in pairs).

**Dehn's algorithm.** Call $`r`$ the genus-2 relator. A **cyclic conjugate** of $`r`$ is $`r`$ read from a different starting letter, wrapping round: b1 A1 B1 a2 b2 A2 B2 a1 is one. There are 16, counting those of $`r^{-1}`$. If a word contains $`k \ge 5`$ consecutive letters (a run of $`k`$ letters in a row) of one of them, the rest of that conjugate has $`8 - k \le 3`$ letters, and

```math
(\text{the } k \text{ letters}) = (\text{the other } 8 - k \text{ letters})^{-1} \text{ in } \pi_1(\Sigma_2)
```

**Read it aloud:** more than half of a relator equals the inverse of the less than half that remains. For example a1 b1 A1 B1 a2 = b2 a2 B2: five letters become three.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`G`$, $`\langle S \mid R \rangle`$ | a group, given by generators $`S`$ and relators $`R`$ | $`\mathbb{Z}^2`$: $`S = \{a, b\}`$, $`R = \{abAB\}`$ | more relators: more words equal 1 |
| $`w`$, $`N = \lvert w\rvert`$ | a word; its length in letters | aaabbbAAABBB, $`N = 12`$ | longer words can enclose more area |
| A, B, $`A_1`$… | the inverse of a, b, $`a_1`$… | A is one block west | — |
| $`F_2`$; $`\mathbb{Z}^2`$ | the free group on a and b, with no relators; pairs of whole numbers, the grid city | abAB is not the identity in $`F_2`$, but is in $`\mathbb{Z}^2`$ | — |
| $`a_1, b_1, a_2, b_2`$; $`r`$ | the genus-2 surface's four loops; its one relator | $`r = a_1 b_1 A_1 B_1 a_2 b_2 A_2 B_2`$ | — |
| $`\Sigma_2`$, $`\pi_1(\Sigma_2)`$; $`g`$ | the two-holed doughnut; its loop group; the genus, the number of holes | 14-letter word in the worked numbers; $`g = 2`$ | higher genus: longer relator, same method |
| $`k`$ | letters of one cyclic conjugate found in a row in the word | 6, then 8 | at least 5 needed; the word shortens by $`2k - 8`$ |
| $`n`$; $`x`$, $`\Delta y`$ | side of the square route; the walk's east coordinate, and $`\pm 1`$ for a north or south step | 3; north leg at $`x = 3`$ | area $`n^2`$ grows |
| $`\mathrm{Area}(w)`$; $`D(N)`$ | fewest relator uses proving $`w = 1`$; Dehn function, the worst area at length up to $`N`$ | 9 for $`n = 3`$; $`D_{\mathbb{Z}^2}(8) = 4`$ | — |
| $`c`$, $`s`$; $`\varphi`$, $`\psi`$ | cosh and sinh of the octagon's inradius, its centre-to-side distance; angles that pick the side | 2.414214, 2.197368; $`(\pi/4, -\pi/4)`$ for $`a_1`$ | — |
| $`S`$, $`T`$ | the house example's matrices `[[0, -1], [1, 0]]` and `[[1, 1], [0, 1]]` | $`(ST)^3 = S^2 = -I`$ | — |
| $`p`$, $`q`$; $`u`$, U, $`R`$; $`m`$, $`u_i`$, $`r_i`$ | in the proofs and code: a word's numbers of a-letters and b-letters; a short word, its inverse and one cyclic conjugate of $`r^{\pm 1}`$, in a test word u R U; a proof's number of relator moves, and each move's conjugating word and relator | set A: $`\lvert u\rvert \le 2`$ | — |

The house letter $`S`$ is a matrix only in its row and in Step 5; elsewhere it is a generating set. Here U is only the inverse of u, not the matrix U of [Amalgamated free products](08-amalgamated-free-products-and-sl2z.md), and R in u R U is one relator, not the set of relators.

### When it holds

- **A finite presentation.** Changing the finite presentation of a group changes $`D`$ only up to a constant factor, a rescaling of $`N`$ and a linear term, so "quadratic" and "linear" belong to the group.
- **Genus at least 2 for Dehn's algorithm.** On the torus, the trivial word aabbAABB holds no 3 consecutive letters of abAB's cyclic conjugates, so the algorithm stops at 8 letters.
- **More than half, not half.** Trading 4 letters for 4 never shortens the word, so the loop need not end.
- **Free reduction decides only the free group.** In $`\pi_1(\Sigma_2)`$ the relator $`r`$ cancels nothing, yet equals 1.
- **Some presentations have no algorithm.** That is the Novikov-Boone theorem in Step 6.

---

## Why it works

### Step 0: a proof of "w = 1" is a sequence of moves, and its cost is an area

In a presented group, $`w = 1`$ means exactly this: free moves and relator moves turn $`w`$ into the empty word. Searching all move sequences, shortest first, therefore confirms every trivial word in the end. The hard answer is "no": a search that has found nothing yet may be about to succeed. A bound on how many relator moves a proof can need turns the search into a decision. The area, and its worst case the Dehn function, is that bound.

### Step 1: the free group, by free reduction

Cancel neighbouring inverse pairs until none remain. Two facts make this a decision:

- **The end result does not depend on the order of cancelling.** Two different cancellations either overlap, as in aAa, where both leave a, or are separate and can be done in either order. So every word has one reduced form ([Van Kampen's theorem](../../17-Topology/04-Homotopy/06-van-kampens-theorem.md) builds $`F_2`$ this way).
- **Reduced words are different elements.** So $`w = 1`$ in $`F_2`$ exactly when its reduced form is empty: abBaAA reduces to nothing, abAB stays as it is.

The check takes a second road: the matrices `[[1, 2], [0, 1]]` for a and `[[1, 0], [2, 1]]` for b. They make a free group, by the ping-pong argument of [Van Kampen's theorem](../../17-Topology/04-Homotopy/06-van-kampens-theorem.md), so a word is the identity exactly when its matrix product is the identity matrix. On all 87380 words of 1 to 8 letters the two roads agree.

### Step 2: the grid city costs n² uses of its rule

**Upper road, by swapping.** Each use of the rule turns "b-letter then a-letter" into "a-letter then b-letter": ba into ab, bA into Ab, and so on. Each swap inserts one copy of a relator. Sort every a-letter in front of every b-letter. In aⁿbⁿAⁿBⁿ, each of the n letters b must pass each of the n letters A: $`n^2`$ swaps. The sorted word $`a^n A^n b^n B^n`$ then cancels to nothing for free.

**Lower road, by signed area.** Draw the word as a walk on the grid: a is a step east, b a step north. Add up $`x \cdot \Delta y`$ over the walk, with $`x`$ the current east coordinate and $`\Delta y = \pm 1`$ on each north or south step. For a closed walk this is the enclosed area, counted with a sign.

- **A free move changes it by 0.** Inserting aA steps east and back with no north step; inserting bB steps north and back at the same $`x`$.
- **A relator move changes it by exactly 1, up or down.** Inserting abAB inserts a closed unit-square loop and leaves the rest of the walk where it was.
- **The empty word has 0, and aⁿbⁿAⁿBⁿ has $`n \cdot n`$:** the north leg runs at $`x = n`$, the south leg at $`x = 0`$.

So any proof needs at least $`n^2`$ relator moves, and swapping uses exactly $`n^2`$. The area is $`n^2`$: 9 for the courier.

**The Dehn function.** At $`N = 4n`$ this gives $`D(N) \ge n^2 = N^2/16`$. Any trivial word of length N with $`p`$ a-letters and $`q`$ b-letters needs at most $`pq \le N^2/4`$ swaps. So $`D_{\mathbb{Z}^2}`$ is quadratic. The check computes $`D(4) = 1`$, $`D(6) = 2`$ and $`D(8) = 4`$ exactly, over every trivial word of lengths 4, 6 and 8.

### Step 3: van Kampen's lemma, so the area is a count of cells

A **van Kampen diagram** for $`w`$ is a finite, connected, flat map made of polygon cells with no holes. Its edges carry generator letters, each cell's boundary reads a relator (from some corner, in some direction), and the outside boundary reads $`w`$. It is a 2-dimensional cell complex ([CW complexes](../../17-Topology/04-Homotopy/07-cw-complexes-and-gluing-cells.md)) drawn in the plane.

**Van Kampen's lemma:** $`w = 1`$ in $`G`$ exactly when $`w`$ has a van Kampen diagram, and the fewest cells in one equals $`\mathrm{Area}(w)`$. The courier's diagram is the 3 by 3 grid in the picture.

<details>
<summary>Detailed proof, in outline: moves to diagrams and back</summary>

From moves to a diagram: a proof with $`m`$ relator moves shows that, in the free group, $`w`$ equals a product of $`m`$ pieces $`u_i\, r_i^{\pm 1}\, u_i^{-1}`$. Draw each piece as a lollipop: a stick reading $`u_i`$, ending in a cell whose boundary reads $`r_i^{\pm 1}`$. Join the $`m`$ lollipops at the start point. Its outside reads the product. Each free cancellation in reducing the product to $`w`$ folds two neighbouring edges with the same letter together. That leaves a diagram for $`w`$ with $`m`$ cells.

From a diagram back to moves: remove a cell that touches the outside along a run of edges. The outside word changes by inserting one relator, and the diagram loses one cell. After $`m`$ removals the diagram is a tree, whose outside word cancels freely to nothing.

The full proof is in Lyndon and Schupp, chapter V, and in Bridson and Haefliger, chapter I.8A.

</details>

### Step 4: Dehn's algorithm decides the genus-2 surface group in at most N/2 steps

**Dehn's theorem** (stated, not proved): in $`\pi_1(\Sigma_g)`$ with $`g \ge 2`$, every nonempty freely reduced word that equals 1 contains more than half of a cyclic conjugate of $`r`$ or $`r^{-1}`$, as consecutive letters.

**The algorithm.** Freely reduce. Look for at least 5 consecutive letters of one of the 16 cyclic conjugates. If found, replace them by the inverse of the at most 3 letters left over, and reduce again. Stop when nothing is found. The word equals 1 exactly when it ends empty.

**Why it stops, and fast.** Each replacement trades $`k \ge 5`$ letters for $`8 - k \le 3`$: the word shortens by at least 2. A word of length N takes at most $`N/2`$ steps, each one relator use. So $`\mathrm{Area}(w) \le N/2`$ and the Dehn function is at most linear.

**Why more than half must appear, in outline.** Take a van Kampen diagram for $`w`$ with the fewest cells. Every cell is an octagon, two neighbouring octagons share at most one edge, and at least three cells meet at each inner corner. A curvature count, the combinatorial form of [Gauss-Bonnet](../02-Surfaces/10-gauss-bonnet-theorem.md), gives each cell surrounded on all sides negative curvature, like the hyperbolic plane. The disc's positive total must then come from cells on the edge, and one of them has more than half of its boundary on the outside, as part of $`w`$. Lyndon and Schupp prove this as Greendlinger's lemma (chapter V); Dehn first proved it with the geometry of the hyperbolic plane.

### Step 5: a second road through the hyperbolic plane

The genus-2 surface is a regular octagon in the hyperbolic plane $`\mathbb{H}^2`$, with angles of $`\pi/4`$ (45°), sides glued in pairs ([Cayley graphs and quasi-isometry](04-cayley-graphs-and-quasi-isometry.md)). Each generator is the motion carrying one side onto its partner. In the disc map of $`\mathbb{H}^2`$, such a motion is a 2-by-2 complex matrix

```math
\begin{pmatrix} c\, e^{i\varphi} & s\, e^{i\psi} \\ s\, e^{-i\psi} & c\, e^{-i\varphi} \end{pmatrix}, \qquad c = 1 + \sqrt{2}, \quad s = \sqrt{2 + 2\sqrt{2}}
```

**Read it aloud:** rotate by $`\varphi - \psi`$, push the octagon one tile along, then rotate by $`\varphi + \psi`$; $`c`$ and $`s`$ are the cosh and sinh of the octagon's inradius, and the two turns pick the side.

The check uses $`(\varphi, \psi) = (\pi/4, -\pi/4)`$ for $`a_1`$, $`(3\pi/4, 0)`$ for $`b_1`$, $`(\pi/4, 3\pi/4)`$ for $`a_2`$ and $`(3\pi/4, \pi)`$ for $`b_2`$. The product along $`r`$ is the identity matrix.

The octagon's copies tile $`\mathbb{H}^2`$, so a word is trivial exactly when its matrix leaves the octagon's centre where it is. Any other element moves the centre to another tile's centre. A neighbouring tile's centre sits at radius 0.910180 in the disc, and no tile's centre is nearer. On the three test sets, of 1040, 81088 and 20736 words, Dehn's algorithm and the matrices agree every time.

Groups of matrices with whole-number entries answer the same way. In the shelf's house example $`SL(2, \mathbb{Z})`$, with $`S`$ = `[[0, -1], [1, 0]]` and $`T`$ = `[[1, 1], [0, 1]]`, multiplying gives $`(ST)^3 = S^2 = -I`$, so STSTSTSS is the identity ([Amalgamated free products](08-amalgamated-free-products-and-sl2z.md)).

### Step 6: when no algorithm exists

**The Novikov-Boone theorem** (Novikov 1955, Boone 1959; stated, not proved): there is a finite presentation whose word problem no algorithm solves. No program, however long it runs, answers correctly for every word.

The Dehn function says why. If $`D(N)`$ were bounded by some computable function $`f(N)`$, a program could decide: try every proof with at most $`f(N)`$ relator moves, with conjugating words no longer than the diagram allows. If none works, the word is not trivial. So for a Novikov-Boone presentation, no computable function bounds $`D`$. The reverse also holds: a solvable word problem makes $`D`$ computable.

---

## Worked numbers, by hand

The courier's route in $`\mathbb{Z}^2`$, then a 14-letter word on the two-holed doughnut.

| Step | Arithmetic | Value |
| --- | --- | --- |
| courier's word, $`n = 3`$ | aaabbbAAABBB | $`N = 12`$ |
| swaps: each b passes each A | 3 × 3 | 9 |
| signed area: north leg at $`x = 3`$, south leg at $`x = 0`$ | 3 × 3 + 0 × 3 | 9 |
| area of the route | both roads | **9** |
| Dehn function bounds at $`N = 12`$ | $`12^2/16`$ and $`12^2/4`$ | 9 and 36 |
| genus-2 word | a1 b1 A1 B1 a2 b2 b2 A2 B2 a1 b1 A1 B1 B2 | 14 letters |
| step 1: first 6 letters are 6 of $`r`$ | a1 b1 A1 B1 a2 b2 → inverse of A2 B2 | b2 a2 |
| word now | b2 a2 b2 A2 B2 a1 b1 A1 B1 B2 | 10 letters |
| step 2: letters 2 to 9 are a cyclic conjugate of $`r`$ | a2 b2 A2 B2 a1 b1 A1 B1 → nothing | b2 B2 |
| free cancellation | b2 B2 | **empty: the word is 1, area at most 2** |
| the octagon's road, on the 1040 conjugates $`u\, R\, U`$ | trivial by Dehn, trivial by matrices | 1040 and 1040 |

The courier's route needs 9 uses of the city's rule, one per enclosed block. The doughnut word needs only 2 uses for 14 letters: on the doughnut, area grows with length, not with its square.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Dehn's algorithm on the torus $`\mathbb{Z}^2`$ | aabbAABB stops at 8 letters, though its signed area is 4 | genus 1: a trivial word need not hold more than half of abAB |
| Free reduction alone, genus 2 | $`r`$ stays at 8 letters: "not the identity" | the relator is invisible to free reduction |
| Exactly half allowed | a1 b1 A1 B1 → b2 a2 B2 A2 → a1 b1 A1 B1, still 4 letters after 50 steps | trading 4 letters for 4 never shortens |
| The genus-2 bound N/2 used on $`\mathbb{Z}^2`$ | bound 12 at $`n = 6`$, $`N = 24`$; true area 36 | the grid's Dehn function is quadratic, not linear |

The code prints all four.

---

## Code, from first principles, and it actually runs

The code writes letters as whole numbers, with $`-x`$ the inverse of $`x`$, and takes two independent roads in each group:

- **$`F_2`$:** free reduction against integer matrix products, on every word up to 8 letters.
- **$`\mathbb{Z}^2`$:** the swap count, an upper bound on area, against the signed area, a lower bound, for the square routes and every trivial word of lengths 4, 6 and 8.
- **Genus 2:** Dehn's algorithm against the octagon's matrices, on three test sets. Set A is each conjugate $`u\, R\, U`$ of a relator $`R`$, with U the inverse of u and u at most 2 letters. Set B changes one letter of a set A word, which upsets the balance of each letter against its inverse, so none can be trivial. Set C multiplies two conjugates.

### Python

```python
# The word problem: free reduction, Dehn's algorithm, van Kampen area.  Standard library only.
import itertools, math

def reduce(w):  # cancel neighbouring x, -x pairs; letter -x is the inverse of letter x
    out = []
    for x in w:
        if out and out[-1] == -x: out.pop()
        else: out.append(x)
    return out
def inv(w): return [-x for x in reversed(w)]
def show(w, names):
    s = [names[x - 1] if x > 0 else names[-x - 1].upper() for x in w]
    return (' ' if len(names[0]) > 1 else '').join(s) or '(empty)'
def dehn(w, rel, keep=None):  # replace more than half of a relator by the inverse of the rest
    keep = keep or len(rel) // 2 + 1
    conj = [R[k:] + R[:k] for R in (rel, inv(rel)) for k in range(len(rel))]
    w, trace = reduce(w), []
    while len(trace) < 50:
        hit = next(((i, k, R) for i in range(len(w)) for R in conj
                    for k in [next((j for j in range(len(R)) if i + j >= len(w) or w[i + j] != R[j]), len(R))]
                    if k >= keep), None)
        if hit is None: break
        i, k, R = hit
        trace.append((i, k))
        w = reduce(w[:i] + inv(R[k:]) + w[i + k:])
    return w, trace
def mul(A, B): return [[sum(A[i][k] * B[k][j] for k in range(2)) for j in range(2)] for i in range(2)]
def prod(w, M):
    P = [[1, 0], [0, 1]]
    for x in w: P = mul(P, M[x])
    return P
AB, G2 = ['a', 'b'], ['a1', 'b1', 'a2', 'b2']

# 1. Free group F2: free reduction against the integer matrices a = [[1,2],[0,1]], b = [[1,0],[2,1]]
M = {1: [[1, 2], [0, 1]], 2: [[1, 0], [2, 1]], -1: [[1, -2], [0, 1]], -2: [[1, 0], [-2, 1]]}
for w in ([1, 2, -2, 1, -1, -1], [1, 2, -1, -2]):
    print(f"F2: {show(w, AB)} reduces to {show(reduce(w), AB)}; matrix {prod(w, M)}")
agree, triv = 0, {}
for n in range(1, 9):
    for w in itertools.product([1, 2, -1, -2], repeat=n):
        t = reduce(w) == []
        agree += t == (prod(w, M) == [[1, 0], [0, 1]])
        triv[n] = triv.get(n, 0) + t
assert agree == sum(4 ** n for n in range(1, 9))
assert [triv[n] for n in (2, 4, 6, 8)] == [4, 28, 232, 2092]  # closed walks on the 4-regular tree
print(f"F2, all {agree} words of 1 to 8 letters: reduction and matrices agree on every one")
print(f"F2 trivial words of length 2, 4, 6, 8: {triv[2]}, {triv[4]}, {triv[6]}, {triv[8]}")

# 2. Z^2 = <a, b | abAB>: area of a^n b^n A^n B^n, upper road by swaps, lower road by signed area
def swaps(w):  # rewrite with ab = ba (one relator each) until all a-letters stand before all b-letters
    w, n = reduce(w), 0
    while True:
        i = next((i for i in range(len(w) - 1) if abs(w[i]) == 2 and abs(w[i + 1]) == 1), None)
        if i is None: return n, reduce(w)
        w[i], w[i + 1], n = w[i + 1], w[i], n + 1
        w = reduce(w)
def area_up(w): return min(swaps(w)[0], swaps([c // abs(c) * (3 - abs(c)) for c in w])[0])  # sort a-first or b-first
def signed_area(w):  # sum of x * dy along the walk; a relator changes it by exactly 1
    x = s = 0
    for c in w:
        if abs(c) == 1: x += c
        else: s += x * (c // 2)
    return s
print("Z2: n, word length N = 4n, swaps used, signed area, N^2/16, N^2/4")
for n in range(1, 7):
    w = [1] * n + [2] * n + [-1] * n + [-2] * n
    k, rest = swaps(w)
    assert rest == [] and k == signed_area(w) == n * n
    print(f"  n {n}: N {4 * n}, swaps {k}, signed area {signed_area(w)}, {(4 * n) ** 2 // 16}, {(4 * n) ** 2 // 4}")
for N in (4, 6, 8):
    trivial = [list(w) for w in itertools.product([1, 2, -1, -2], repeat=N)
               if sum(c for c in w if abs(c) == 1) == 0 and sum(c for c in w if abs(c) == 2) == 0]
    lo, hi = max(abs(signed_area(w)) for w in trivial), max(area_up(w) for w in trivial)
    assert all(swaps(w)[1] == [] for w in trivial) and lo == hi == N * N // 16
    print(f"Z2 Dehn function, all {len(trivial)} trivial words of length {N}: lower {lo}, upper {hi}")

# 3. Genus 2: <a1, b1, a2, b2 | a1 b1 A1 B1 a2 b2 A2 B2>, Dehn's algorithm against the octagon's matrices
r = [1, 2, -1, -2, 3, 4, -3, -4]
w = [1, 2, -1, -2, 3, 4, 4, -3, -4, 1, 2, -1, -2, -4]
cur = reduce(w)
for i, k in dehn(w, r)[1]:
    R = next(R for R in [r[j:] + r[:j] for j in range(8)] + [inv(r)[j:] + inv(r)[:j] for j in range(8)] if cur[i:i + k] == R[:k])
    print(f"Dehn step: {show(cur, G2)} ({len(cur)}): {k} letters {show(R[:k], G2)} -> {show(inv(R[k:]), G2)}")
    cur = reduce(cur[:i] + inv(R[k:]) + cur[i + k:])
print(f"Dehn result: {show(cur, G2)}, area at most {len(dehn(w, r)[1])}")
c, s = 1 + math.sqrt(2), math.sqrt(2 + 2 * math.sqrt(2))  # cosh and sinh of the octagon's inradius
def side(phi, psi): return [[c * complex(math.cos(phi), math.sin(phi)), s * complex(math.cos(psi), math.sin(psi))],
                            [s * complex(math.cos(psi), -math.sin(psi)), c * complex(math.cos(phi), -math.sin(phi))]]
H = {1: side(math.pi / 4, -math.pi / 4), 2: side(3 * math.pi / 4, 0), 3: side(math.pi / 4, 3 * math.pi / 4), 4: side(3 * math.pi / 4, math.pi)}
for g in range(1, 5): H[-g] = [[H[g][1][1], -H[g][0][1]], [-H[g][1][0], H[g][0][0]]]
def moved(w): P = prod(w, H); return abs(P[0][1] / P[1][1])  # where the octagon's centre lands, in the disc
P = prod(r, H)
assert max(abs(P[i][j] - (i == j)) for i in range(2) for j in range(2)) < 1e-9
print(f"octagon: c = {c:.6f}, s = {s:.6f}; each generator moves the centre to radius {moved([1]):.6f}; relator matrix = I")
conj = [R[k:] + R[:k] for R in (r, inv(r)) for k in range(8)]
short = [list(g) for n in range(3) for g in itertools.product([1, 2, 3, 4, -1, -2, -3, -4], repeat=n) if reduce(list(g)) == list(g)]
setA = [reduce(g + R + inv(g)) for g in short for R in conj]
setB = [x[:i] + [y] + x[i + 1:] for x in setA for i in range(len(x)) for y in (1, 2, 3, 4, -1, -2, -3, -4) if y != x[i]]
setC = [reduce(g + R + inv(g) + h + Q + inv(h)) for g in short[:9] for R in conj for h in short[:9] for Q in conj]
for name, ws in (("one conjugate u R U, |u| <= 2", setA), ("set A with one letter changed", setB), ("two conjugates, |u|, |v| <= 1", setC)):
    res, mv = [dehn(x, r) for x in ws], [moved(x) for x in ws]
    d, m = [e[0] == [] for e in res], [v < 0.5 for v in mv]
    assert d == m and all(v < 1e-6 or v > 0.9 for v in mv)  # the identity, or a whole tile away
    assert all(2 * len(e[1]) <= len(reduce(x)) for e, x in zip(res, ws))  # steps <= N/2: a linear Dehn function
    print(f"genus 2, {name}: {len(ws)} words, {sum(d)} trivial by Dehn, {sum(m)} by matrices, all agree")

# 4. What breaks
t = [1, 1, 2, 2, -1, -1, -2, -2]
print(f"torus: Dehn on {show(t, AB)} (signed area {signed_area(t)}) stops at {show(dehn(t, [1, 2, -1, -2])[0], AB)}")
print(f"genus 2, free reduction only: {show(r, G2)} stays at {len(reduce(r))} letters")
x1 = inv(r[4:])
cyc = dehn([1, 2, -1, -2], r, keep=4)
assert len(cyc[1]) == 50 and len(cyc[0]) == 4 and dehn([1, 2, -1, -2], r)[0] == [1, 2, -1, -2]
print(f"exactly half allowed: {show(r[:4], G2)} -> {show(x1, G2)} -> {show(r[:4], G2)}, still 4 letters after 50 steps")
print(f"length bound N/2 used on Z2 at n = 6: N 24, bound {24 // 2}, true area {signed_area([1] * 6 + [2] * 6 + [-1] * 6 + [-2] * 6)}")

# 5. SL(2, Z), the shelf's house example: a matrix group answers by multiplying
S, T = [[0, -1], [1, 0]], [[1, 1], [0, 1]]
ST3 = prod([1, 2] * 3, {1: S, 2: T})
assert ST3 == mul(S, S) == [[-1, 0], [0, -1]]
print(f"SL(2,Z): (ST)^3 = {ST3} = S^2, so the word STSTSTSS is trivial")
f = [1] * 3 + [2] * 3 + [-1] * 3 + [-2] * 3
print(f"figure, grid 3 x 3 cells of side 80, corner (60, 300); boundary {show(f, AB)}; signed area {signed_area(f)}, swaps {swaps(f)[0]}")
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
F2: abBaAA reduces to (empty); matrix [[1, 0], [0, 1]]
F2: abAB reduces to abAB; matrix [[21, -8], [8, -3]]
F2, all 87380 words of 1 to 8 letters: reduction and matrices agree on every one
F2 trivial words of length 2, 4, 6, 8: 4, 28, 232, 2092
Z2: n, word length N = 4n, swaps used, signed area, N^2/16, N^2/4
  n 1: N 4, swaps 1, signed area 1, 1, 4
  n 2: N 8, swaps 4, signed area 4, 4, 16
  n 3: N 12, swaps 9, signed area 9, 9, 36
  n 4: N 16, swaps 16, signed area 16, 16, 64
  n 5: N 20, swaps 25, signed area 25, 25, 100
  n 6: N 24, swaps 36, signed area 36, 36, 144
Z2 Dehn function, all 36 trivial words of length 4: lower 1, upper 1
Z2 Dehn function, all 400 trivial words of length 6: lower 2, upper 2
Z2 Dehn function, all 4900 trivial words of length 8: lower 4, upper 4
Dehn step: a1 b1 A1 B1 a2 b2 b2 A2 B2 a1 b1 A1 B1 B2 (14): 6 letters a1 b1 A1 B1 a2 b2 -> b2 a2
Dehn step: b2 a2 b2 A2 B2 a1 b1 A1 B1 B2 (10): 8 letters a2 b2 A2 B2 a1 b1 A1 B1 -> (empty)
Dehn result: (empty), area at most 2
octagon: c = 2.414214, s = 2.197368; each generator moves the centre to radius 0.910180; relator matrix = I
genus 2, one conjugate u R U, |u| <= 2: 1040 words, 1040 trivial by Dehn, 1040 by matrices, all agree
genus 2, set A with one letter changed: 81088 words, 0 trivial by Dehn, 0 by matrices, all agree
genus 2, two conjugates, |u|, |v| <= 1: 20736 words, 20736 trivial by Dehn, 20736 by matrices, all agree
torus: Dehn on aabbAABB (signed area 4) stops at aabbAABB
genus 2, free reduction only: a1 b1 A1 B1 a2 b2 A2 B2 stays at 8 letters
exactly half allowed: a1 b1 A1 B1 -> b2 a2 B2 A2 -> a1 b1 A1 B1, still 4 letters after 50 steps
length bound N/2 used on Z2 at n = 6: N 24, bound 12, true area 36
SL(2,Z): (ST)^3 = [[-1, 0], [0, -1]] = S^2, so the word STSTSTSS is trivial
figure, grid 3 x 3 cells of side 80, corner (60, 300); boundary aaabbbAAABBB; signed area 9, swaps 9
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// The word problem: free reduction, Dehn's algorithm, van Kampen area.  Rust std only, no crates.
type W = Vec<i32>; // letter -x is the inverse of letter x
type M2 = [[i64; 2]; 2];
#[derive(Clone, Copy)]
struct C { re: f64, im: f64 }
type H2 = [[C; 2]; 2];

fn reduce(w: &[i32]) -> W {
    let mut out: W = vec![];
    for &x in w { if out.last() == Some(&-x) { out.pop(); } else { out.push(x); } }
    out
}
fn inv(w: &[i32]) -> W { w.iter().rev().map(|x| -x).collect() }
fn cat(parts: &[&[i32]]) -> W { parts.concat() }
fn show(w: &[i32], names: &[&str]) -> String {
    let s: Vec<String> = w.iter().map(|&x| if x > 0 { names[(x - 1) as usize].to_string() } else { names[(-x - 1) as usize].to_uppercase() }).collect();
    if s.is_empty() { "(empty)".to_string() } else { s.join(if names[0].len() > 1 { " " } else { "" }) }
}
fn conjugates(rel: &[i32]) -> Vec<W> { [rel.to_vec(), inv(rel)].iter().flat_map(|r| (0..r.len()).map(move |k| cat(&[&r[k..], &r[..k]]))).collect() }
// replace more than half of a relator by the inverse of the rest; returns the final word and the steps (i, k, R)
fn dehn(w: &[i32], rel: &[i32], keep: usize) -> (W, Vec<(usize, usize, W)>) {
    let conj = conjugates(rel);
    let (mut w, mut trace) = (reduce(w), vec![]);
    while trace.len() < 50 {
        let mut hit = None;
        'scan: for i in 0..w.len() {
            for r in &conj {
                let k = (0..r.len()).find(|&j| i + j >= w.len() || w[i + j] != r[j]).unwrap_or(r.len());
                if k >= keep { hit = Some((i, k, r.clone())); break 'scan; }
            }
        }
        match hit {
            None => break,
            Some((i, k, r)) => { w = reduce(&cat(&[&w[..i], &inv(&r[k..]), &w[i + k..]])); trace.push((i, k, r)); }
        }
    }
    (w, trace)
}
fn mul(a: &M2, b: &M2) -> M2 { [0, 1].map(|i| [0, 1].map(|j| a[i][0] * b[0][j] + a[i][1] * b[1][j])) }
fn prod(w: &[i32], m: &dyn Fn(i32) -> M2) -> M2 { w.iter().fold([[1, 0], [0, 1]], |p, &x| mul(&p, &m(x))) }
fn fmt(m: &M2) -> String { format!("[[{}, {}], [{}, {}]]", m[0][0], m[0][1], m[1][0], m[1][1]) }
fn cm(a: C, b: C) -> C { C { re: a.re * b.re - a.im * b.im, im: a.re * b.im + a.im * b.re } }
fn ca(a: C, b: C) -> C { C { re: a.re + b.re, im: a.im + b.im } }
fn hmul(a: &H2, b: &H2) -> H2 { [0, 1].map(|i| [0, 1].map(|j| ca(cm(a[i][0], b[0][j]), cm(a[i][1], b[1][j])))) }
fn product_words(letters: &[i32], n: usize) -> Vec<W> {
    let mut out: Vec<W> = vec![vec![]];
    for _ in 0..n { out = out.iter().flat_map(|w| letters.iter().map(move |&l| cat(&[w, &[l]]))).collect(); }
    out
}
fn swaps(w: &[i32]) -> (usize, W) { // rewrite with ab = ba, one relator each, until a-letters precede b-letters
    let (mut w, mut n) = (reduce(w), 0);
    while let Some(i) = (0..w.len().saturating_sub(1)).find(|&i| w[i].abs() == 2 && w[i + 1].abs() == 1) {
        w.swap(i, i + 1); n += 1; w = reduce(&w);
    }
    (n, w)
}
fn area_up(w: &[i32]) -> usize { let f: W = w.iter().map(|c| c.signum() * (3 - c.abs())).collect(); swaps(w).0.min(swaps(&f).0) }
fn signed_area(w: &[i32]) -> i64 { // sum of x * dy along the walk; a relator changes it by exactly 1
    let (mut x, mut s) = (0i64, 0i64);
    for &c in w { if c.abs() == 1 { x += c as i64; } else { s += x * (c / 2) as i64; } }
    s
}

fn main() {
    let (ab, g2) = (["a", "b"], ["a1", "b1", "a2", "b2"]);
    // 1. Free group F2: free reduction against the integer matrices a = [[1,2],[0,1]], b = [[1,0],[2,1]]
    let m = |x: i32| -> M2 { match x { 1 => [[1, 2], [0, 1]], 2 => [[1, 0], [2, 1]], -1 => [[1, -2], [0, 1]], _ => [[1, 0], [-2, 1]] } };
    for w in [vec![1, 2, -2, 1, -1, -1], vec![1, 2, -1, -2]] {
        println!("F2: {} reduces to {}; matrix {}", show(&w, &ab), show(&reduce(&w), &ab), fmt(&prod(&w, &m)));
    }
    let (mut agree, mut triv) = (0usize, [0usize; 9]);
    for n in 1..9 {
        for w in product_words(&[1, 2, -1, -2], n) {
            let t = reduce(&w).is_empty();
            if t == (prod(&w, &m) == [[1, 0], [0, 1]]) { agree += 1; }
            if t { triv[n] += 1; }
        }
    }
    assert_eq!(agree, (1..9).map(|n| 4usize.pow(n)).sum::<usize>());
    assert_eq!([triv[2], triv[4], triv[6], triv[8]], [4, 28, 232, 2092]); // closed walks on the 4-regular tree
    println!("F2, all {} words of 1 to 8 letters: reduction and matrices agree on every one", agree);
    println!("F2 trivial words of length 2, 4, 6, 8: {}, {}, {}, {}", triv[2], triv[4], triv[6], triv[8]);

    // 2. Z^2 = <a, b | abAB>: area of a^n b^n A^n B^n, upper road by swaps, lower road by signed area
    let grid = |n: usize| -> W { cat(&[&vec![1; n], &vec![2; n], &vec![-1; n], &vec![-2; n]]) };
    println!("Z2: n, word length N = 4n, swaps used, signed area, N^2/16, N^2/4");
    for n in 1..7 {
        let (k, rest) = swaps(&grid(n));
        assert!(rest.is_empty() && k as i64 == signed_area(&grid(n)) && k == n * n);
        println!("  n {}: N {}, swaps {}, signed area {}, {}, {}", n, 4 * n, k, signed_area(&grid(n)), (4 * n) * (4 * n) / 16, (4 * n) * (4 * n) / 4);
    }
    for big_n in [4usize, 6, 8] {
        let trivial: Vec<W> = product_words(&[1, 2, -1, -2], big_n).into_iter()
            .filter(|w| w.iter().filter(|c| c.abs() == 1).sum::<i32>() == 0 && w.iter().filter(|c| c.abs() == 2).sum::<i32>() == 0).collect();
        let lo = trivial.iter().map(|w| signed_area(w).abs()).max().unwrap() as usize;
        let hi = trivial.iter().map(|w| area_up(w)).max().unwrap();
        assert!(trivial.iter().all(|w| swaps(w).1.is_empty()) && lo == hi && hi == big_n * big_n / 16);
        println!("Z2 Dehn function, all {} trivial words of length {}: lower {}, upper {}", trivial.len(), big_n, lo, hi);
    }

    // 3. Genus 2: <a1, b1, a2, b2 | a1 b1 A1 B1 a2 b2 A2 B2>, Dehn's algorithm against the octagon's matrices
    let r: W = vec![1, 2, -1, -2, 3, 4, -3, -4];
    let w: W = vec![1, 2, -1, -2, 3, 4, 4, -3, -4, 1, 2, -1, -2, -4];
    let mut cur = reduce(&w);
    let trace = dehn(&w, &r, 5).1;
    for (i, k, rr) in &trace {
        println!("Dehn step: {} ({}): {} letters {} -> {}", show(&cur, &g2), cur.len(), k, show(&rr[..*k], &g2), show(&inv(&rr[*k..]), &g2));
        cur = reduce(&cat(&[&cur[..*i], &inv(&rr[*k..]), &cur[i + k..]]));
    }
    println!("Dehn result: {}, area at most {}", show(&cur, &g2), trace.len());
    let (c, s) = (1.0 + 2f64.sqrt(), (2.0 + 2.0 * 2f64.sqrt()).sqrt()); // cosh and sinh of the octagon's inradius
    let pi = std::f64::consts::PI;
    let side = |phi: f64, psi: f64| -> H2 {
        [[C { re: c * phi.cos(), im: c * phi.sin() }, C { re: s * psi.cos(), im: s * psi.sin() }],
         [C { re: s * psi.cos(), im: -s * psi.sin() }, C { re: c * phi.cos(), im: -c * phi.sin() }]]
    };
    let gens = [side(pi / 4.0, -pi / 4.0), side(3.0 * pi / 4.0, 0.0), side(pi / 4.0, 3.0 * pi / 4.0), side(3.0 * pi / 4.0, pi)];
    let neg = |z: C| C { re: -z.re, im: -z.im };
    let h = |x: i32| -> H2 { let g = gens[(x.abs() - 1) as usize]; if x > 0 { g } else { [[g[1][1], neg(g[0][1])], [neg(g[1][0]), g[0][0]]] } };
    let hprod = |w: &[i32]| -> H2 { w.iter().fold([[C { re: 1.0, im: 0.0 }, C { re: 0.0, im: 0.0 }], [C { re: 0.0, im: 0.0 }, C { re: 1.0, im: 0.0 }]], |p, &x| hmul(&p, &h(x))) };
    let moved = |w: &[i32]| -> f64 { let p = hprod(w); p[0][1].re.hypot(p[0][1].im) / p[1][1].re.hypot(p[1][1].im) }; // where the centre lands
    let p = hprod(&r);
    let dev = (0..4).map(|q| { let z = p[q / 2][q % 2]; let d = if q / 2 == q % 2 { 1.0 } else { 0.0 }; (z.re - d).hypot(z.im) }).fold(0.0, f64::max);
    assert!(dev < 1e-9);
    println!("octagon: c = {:.6}, s = {:.6}; each generator moves the centre to radius {:.6}; relator matrix = I", c, s, moved(&[1]));
    let conj = conjugates(&r);
    let letters = [1, 2, 3, 4, -1, -2, -3, -4];
    let short: Vec<W> = (0..3).flat_map(|n| product_words(&letters, n)).filter(|g| reduce(g) == *g).collect();
    let set_a: Vec<W> = short.iter().flat_map(|g| conj.iter().map(move |q| reduce(&cat(&[g, q, &inv(g)])))).collect();
    let mut set_b: Vec<W> = vec![];
    for x in &set_a { for i in 0..x.len() { for &y in &letters { if y != x[i] { let mut z = x.clone(); z[i] = y; set_b.push(z); } } } }
    let mut set_c: Vec<W> = vec![];
    for g in &short[..9] { for q in &conj { for hh in &short[..9] { for q2 in &conj { set_c.push(reduce(&cat(&[g, q, &inv(g), hh, q2, &inv(hh)]))); } } } }
    for (name, ws) in [("one conjugate u R U, |u| <= 2", &set_a), ("set A with one letter changed", &set_b), ("two conjugates, |u|, |v| <= 1", &set_c)] {
        let (mut nd, mut nm) = (0, 0);
        for x in ws.iter() {
            let (e, mv) = (dehn(x, &r, 5), moved(x));
            assert_eq!(e.0.is_empty(), mv < 0.5);
            assert!(mv < 1e-6 || mv > 0.9); // the identity, or a whole tile away
            assert!(2 * e.1.len() <= reduce(x).len()); // steps <= N/2: a linear Dehn function
            if e.0.is_empty() { nd += 1; }
            if mv < 0.5 { nm += 1; }
        }
        println!("genus 2, {}: {} words, {} trivial by Dehn, {} by matrices, all agree", name, ws.len(), nd, nm);
    }

    // 4. What breaks
    let t: W = vec![1, 1, 2, 2, -1, -1, -2, -2];
    println!("torus: Dehn on {} (signed area {}) stops at {}", show(&t, &ab), signed_area(&t), show(&dehn(&t, &[1, 2, -1, -2], 3).0, &ab));
    println!("genus 2, free reduction only: {} stays at {} letters", show(&r, &g2), reduce(&r).len());
    let x1 = inv(&r[4..]);
    let cyc = dehn(&[1, 2, -1, -2], &r, 4);
    assert!(cyc.1.len() == 50 && cyc.0.len() == 4 && dehn(&[1, 2, -1, -2], &r, 5).0 == vec![1, 2, -1, -2]);
    println!("exactly half allowed: {} -> {} -> {}, still 4 letters after 50 steps", show(&r[..4], &g2), show(&x1, &g2), show(&r[..4], &g2));
    println!("length bound N/2 used on Z2 at n = 6: N 24, bound {}, true area {}", 24 / 2, signed_area(&grid(6)));

    // 5. SL(2, Z), the shelf's house example: a matrix group answers by multiplying
    let (sm, tm): (M2, M2) = ([[0, -1], [1, 0]], [[1, 1], [0, 1]]);
    let st3 = prod(&[1, 2, 1, 2, 1, 2], &|x: i32| if x == 1 { sm } else { tm });
    assert!(st3 == mul(&sm, &sm) && st3 == [[-1, 0], [0, -1]]);
    println!("SL(2,Z): (ST)^3 = {} = S^2, so the word STSTSTSS is trivial", fmt(&st3));
    println!("figure, grid 3 x 3 cells of side 80, corner (60, 300); boundary {}; signed area {}, swaps {}", show(&grid(3), &ab), signed_area(&grid(3)), swaps(&grid(3)).0);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
F2: abBaAA reduces to (empty); matrix [[1, 0], [0, 1]]
F2: abAB reduces to abAB; matrix [[21, -8], [8, -3]]
F2, all 87380 words of 1 to 8 letters: reduction and matrices agree on every one
F2 trivial words of length 2, 4, 6, 8: 4, 28, 232, 2092
Z2: n, word length N = 4n, swaps used, signed area, N^2/16, N^2/4
  n 1: N 4, swaps 1, signed area 1, 1, 4
  n 2: N 8, swaps 4, signed area 4, 4, 16
  n 3: N 12, swaps 9, signed area 9, 9, 36
  n 4: N 16, swaps 16, signed area 16, 16, 64
  n 5: N 20, swaps 25, signed area 25, 25, 100
  n 6: N 24, swaps 36, signed area 36, 36, 144
Z2 Dehn function, all 36 trivial words of length 4: lower 1, upper 1
Z2 Dehn function, all 400 trivial words of length 6: lower 2, upper 2
Z2 Dehn function, all 4900 trivial words of length 8: lower 4, upper 4
Dehn step: a1 b1 A1 B1 a2 b2 b2 A2 B2 a1 b1 A1 B1 B2 (14): 6 letters a1 b1 A1 B1 a2 b2 -> b2 a2
Dehn step: b2 a2 b2 A2 B2 a1 b1 A1 B1 B2 (10): 8 letters a2 b2 A2 B2 a1 b1 A1 B1 -> (empty)
Dehn result: (empty), area at most 2
octagon: c = 2.414214, s = 2.197368; each generator moves the centre to radius 0.910180; relator matrix = I
genus 2, one conjugate u R U, |u| <= 2: 1040 words, 1040 trivial by Dehn, 1040 by matrices, all agree
genus 2, set A with one letter changed: 81088 words, 0 trivial by Dehn, 0 by matrices, all agree
genus 2, two conjugates, |u|, |v| <= 1: 20736 words, 20736 trivial by Dehn, 20736 by matrices, all agree
torus: Dehn on aabbAABB (signed area 4) stops at aabbAABB
genus 2, free reduction only: a1 b1 A1 B1 a2 b2 A2 B2 stays at 8 letters
exactly half allowed: a1 b1 A1 B1 -> b2 a2 B2 A2 -> a1 b1 A1 B1, still 4 letters after 50 steps
length bound N/2 used on Z2 at n = 6: N 24, bound 12, true area 36
SL(2,Z): (ST)^3 = [[-1, 0], [0, -1]] = S^2, so the word STSTSTSS is trivial
figure, grid 3 x 3 cells of side 80, corner (60, 300); boundary aaabbbAAABBB; signed area 9, swaps 9
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves that free reduction decides every free group, and that the square route of every side $`n`$ has area $`n^2`$.

- A word equals the identity in a free group exactly when free reduction leaves nothing, for any set of letters.
- The end result does not depend on the order of cancelling: every order that stops ends at the one reduced form.
- Take the courier's square route of any side $`n`$, the word $`a^n b^n A^n B^n`$ in $`\mathbb{Z}^2`$. Then its area is exactly $`n^2`$: some proof uses $`n^2`$ relator moves, and none uses fewer.
- Relator moves are counted as in Step 3's outline: a proof with $`m`$ of them is a product of $`m`$ pieces in the free group.
- The worked words check: abBaAA reduces to nothing, abAB stays as it is, and abAB is not the identity in $`F_2`$.
- Counting also checks: 87380 words of 1 to 8 letters, and 4 and 28 trivial words in $`F_2`$ of lengths 2 and 4.
- The courier's numbers check: area 3 × 3 = 9, and bounds 9 and 36 at $`N = 12`$.
- The genus-2 relator $`r`$ cancels nothing under free reduction.
- Take the 14-letter genus-2 word of the worked numbers. Then, in the free group, it is a product of two conjugates of $`r`$: its area is at most 2.
- In $`SL(2, \mathbb{Z})`$, multiplying the house matrices gives $`(ST)^3 = S^2 = -I`$.

Dehn's algorithm, the matrix roads, $`D(4)`$ to $`D(8)`$ and the genus-2 test sets are left to the Python and Rust checks.

```lean
-- The word problem: free reduction decides whether a word is the identity in a free group, and the courier's square route a^n b^n A^n B^n has area exactly n^2 in the grid city Z^2.
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.GroupTheory.PresentedGroup
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.Matrix.Mul
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Group
import Mathlib.Tactic.Ring

/-- Free reduction decides the word problem in a free group: a word (a list of letters, each a
generator with a sign, `false` for the inverse) equals the identity of the free group exactly
when cancelling neighbouring inverse pairs leaves nothing. -/
theorem free_reduction_decides_word_problem {α : Type*} [DecidableEq α] (w : List (α × Bool)) :
    FreeGroup.mk w = 1 ↔ FreeGroup.reduce w = [] := by
  rw [← FreeGroup.toWord_mk, FreeGroup.toWord_eq_nil_iff]

/-- The end result of free reduction does not depend on the order of cancelling: any sequence of
cancellations of neighbouring inverse pairs that ends at a word with nothing left to cancel ends
at the one reduced form of the word. -/
theorem free_reduction_order_independent {α : Type*} [DecidableEq α] (w w' : List (α × Bool))
    (h : FreeGroup.Red w w') (hstop : ∀ w'', ¬ FreeGroup.Red.Step w' w'') :
    w' = FreeGroup.reduce w := by
  obtain ⟨c, h1, h2⟩ := FreeGroup.Red.church_rosser h (FreeGroup.reduce.red (L := w))
  have hc : w' = c := by
    rcases Relation.ReflTransGen.cases_head h1 with h | ⟨d, hd, _⟩
    · exact h
    · exact absurd hd (hstop d)
  subst hc
  exact (FreeGroup.reduce.min h2).symm

/-- A proof of `w = 1` in the grid city `Z^2 = ⟨a, b | abAB⟩` with `m` relator moves writes `w`,
in the free group on `a` and `b`, as a product of `m` conjugates `u (abAB)^(±1) u⁻¹`. -/
def gridRelatorProduct (l : List (FreeGroup (Fin 2) × Bool)) : FreeGroup (Fin 2) :=
  let a : FreeGroup (Fin 2) := FreeGroup.of 0
  let b : FreeGroup (Fin 2) := FreeGroup.of 1
  (l.map fun p => p.1 * (if p.2 then a * b * a⁻¹ * b⁻¹ else (a * b * a⁻¹ * b⁻¹)⁻¹) * p.1⁻¹).prod

/-- The integer Heisenberg group, used to count signed relator moves. -/
@[ext] structure HeisInt where
  x : ℤ
  y : ℤ
  z : ℤ

instance : Mul HeisInt := ⟨fun p q => ⟨p.x + q.x, p.y + q.y, p.z + q.z + p.x * q.y⟩⟩
instance : One HeisInt := ⟨⟨0, 0, 0⟩⟩
instance : Inv HeisInt := ⟨fun p => ⟨-p.x, -p.y, -p.z + p.x * p.y⟩⟩

theorem HeisInt.mul_def (p q : HeisInt) :
    p * q = ⟨p.x + q.x, p.y + q.y, p.z + q.z + p.x * q.y⟩ := rfl

theorem HeisInt.inv_def (p : HeisInt) : p⁻¹ = ⟨-p.x, -p.y, -p.z + p.x * p.y⟩ := rfl

theorem HeisInt.one_def : (1 : HeisInt) = ⟨0, 0, 0⟩ := rfl

instance : Group HeisInt where
  mul_assoc p q r := by simp only [HeisInt.mul_def]; ext <;> simp <;> ring
  one_mul p := by simp only [HeisInt.mul_def, HeisInt.one_def]; ext <;> simp
  mul_one p := by simp only [HeisInt.mul_def, HeisInt.one_def]; ext <;> simp
  inv_mul_cancel p := by
    simp only [HeisInt.mul_def, HeisInt.one_def, HeisInt.inv_def]; ext <;> simp

theorem HeisInt.conj_central (g : HeisInt) (k : ℤ) : g * ⟨0, 0, k⟩ * g⁻¹ = ⟨0, 0, k⟩ := by
  simp only [HeisInt.mul_def, HeisInt.inv_def]
  ext <;> simp; ring

/-- The map from the free group on `a`, `b` to the Heisenberg group. -/
def heisMap : FreeGroup (Fin 2) →* HeisInt :=
  FreeGroup.lift fun i => if i = 0 then ⟨1, 0, 0⟩ else ⟨0, 1, 0⟩

theorem heisMap_relator :
    heisMap (FreeGroup.of 0 * FreeGroup.of 1 * (FreeGroup.of 0)⁻¹ * (FreeGroup.of 1)⁻¹)
      = ⟨0, 0, 1⟩ := by
  simp only [heisMap, map_mul, map_inv, FreeGroup.lift_apply_of]
  rfl

theorem heisMap_gridRelatorProduct (l : List (FreeGroup (Fin 2) × Bool)) :
    ∃ k : ℤ, heisMap (gridRelatorProduct l) = ⟨0, 0, k⟩ ∧ k ≤ l.length := by
  induction l with
  | nil => exact ⟨0, rfl, by simp⟩
  | cons p l ih =>
    obtain ⟨k, hk, hkl⟩ := ih
    obtain ⟨g, s⟩ := p
    have hstep : gridRelatorProduct ((g, s) :: l) =
        g * (if s then FreeGroup.of 0 * FreeGroup.of 1 * (FreeGroup.of 0)⁻¹ * (FreeGroup.of 1)⁻¹
          else (FreeGroup.of 0 * FreeGroup.of 1 * (FreeGroup.of 0)⁻¹ * (FreeGroup.of 1)⁻¹)⁻¹) * g⁻¹
          * gridRelatorProduct l := by
      simp [gridRelatorProduct]
    rw [hstep, map_mul, map_mul, map_mul, map_inv, hk]
    cases s
    · refine ⟨-1 + k, ?_, ?_⟩
      · simp only [Bool.false_eq_true, ↓reduceIte]
        rw [map_inv, heisMap_relator,
          show (⟨0, 0, 1⟩ : HeisInt)⁻¹ = ⟨0, 0, -1⟩ from rfl, HeisInt.conj_central]
        simp only [HeisInt.mul_def]; ext <;> simp
      · simp; omega
    · refine ⟨1 + k, ?_, ?_⟩
      · simp only [↓reduceIte]
        rw [heisMap_relator, HeisInt.conj_central]
        simp only [HeisInt.mul_def]; ext <;> simp
      · simp; omega

theorem heisMap_route (n : ℕ) :
    heisMap ((FreeGroup.of 0) ^ n * (FreeGroup.of 1) ^ n * (FreeGroup.of 0)⁻¹ ^ n
      * (FreeGroup.of 1)⁻¹ ^ n) = ⟨0, 0, (n : ℤ) ^ 2⟩ := by
  have hx : ∀ m : ℕ, (⟨1, 0, 0⟩ : HeisInt) ^ m = ⟨m, 0, 0⟩ := by
    intro m; induction m with
    | zero => rfl
    | succ m ih => rw [pow_succ, ih, HeisInt.mul_def]; ext <;> simp
  have hy : ∀ m : ℕ, (⟨0, 1, 0⟩ : HeisInt) ^ m = ⟨0, m, 0⟩ := by
    intro m; induction m with
    | zero => rfl
    | succ m ih => rw [pow_succ, ih, HeisInt.mul_def]; ext <;> simp
  simp only [heisMap, map_mul, map_pow, map_inv, FreeGroup.lift_apply_of, inv_pow]
  simp only [show ((1 : Fin 2) = 0) = False from by decide, ite_false, ite_true]
  simp only [hx, hy, HeisInt.mul_def, HeisInt.inv_def]
  ext <;> simp; ring

theorem gridRelatorProduct_append (l₁ l₂ : List (FreeGroup (Fin 2) × Bool)) :
    gridRelatorProduct (l₁ ++ l₂) = gridRelatorProduct l₁ * gridRelatorProduct l₂ := by
  simp [gridRelatorProduct, List.prod_append]

theorem gridRelatorProduct_conj (g : FreeGroup (Fin 2)) (l : List (FreeGroup (Fin 2) × Bool)) :
    gridRelatorProduct (l.map fun p => (g * p.1, p.2)) = g * gridRelatorProduct l * g⁻¹ := by
  induction l with
  | nil => simp [gridRelatorProduct]
  | cons p l ih =>
    have h : ∀ m : List (FreeGroup (Fin 2) × Bool), gridRelatorProduct (p :: m) =
        p.1 * (if p.2 then FreeGroup.of 0 * FreeGroup.of 1 * (FreeGroup.of 0)⁻¹ * (FreeGroup.of 1)⁻¹
          else (FreeGroup.of 0 * FreeGroup.of 1 * (FreeGroup.of 0)⁻¹ * (FreeGroup.of 1)⁻¹)⁻¹) * p.1⁻¹
          * gridRelatorProduct m := by
      intro m; simp [gridRelatorProduct]
    have h' : gridRelatorProduct ((g * p.1, p.2) :: l.map fun p => (g * p.1, p.2)) =
        (g * p.1) * (if p.2 then FreeGroup.of 0 * FreeGroup.of 1 * (FreeGroup.of 0)⁻¹ * (FreeGroup.of 1)⁻¹
          else (FreeGroup.of 0 * FreeGroup.of 1 * (FreeGroup.of 0)⁻¹ * (FreeGroup.of 1)⁻¹)⁻¹) * (g * p.1)⁻¹
          * gridRelatorProduct (l.map fun p => (g * p.1, p.2)) := by
      simp [gridRelatorProduct]
    rw [List.map_cons, h', ih, h]
    generalize (if p.2 then FreeGroup.of 0 * FreeGroup.of 1 * (FreeGroup.of 0)⁻¹ * (FreeGroup.of 1)⁻¹
          else (FreeGroup.of 0 * FreeGroup.of 1 * (FreeGroup.of 0)⁻¹ * (FreeGroup.of 1)⁻¹)⁻¹) = r
    group

/-- Relator moves for `a bᵐ A Bᵐ`. -/
def gridListOne : ℕ → List (FreeGroup (Fin 2) × Bool)
  | 0 => []
  | m + 1 => (1, true) :: (gridListOne m).map fun p => (FreeGroup.of 1 * p.1, p.2)

/-- Relator moves for `aⁿ bᵐ Aⁿ Bᵐ`. -/
def gridList : ℕ → ℕ → List (FreeGroup (Fin 2) × Bool)
  | 0, _ => []
  | n + 1, m => (gridList n m).map (fun p => (FreeGroup.of 0 * p.1, p.2)) ++ gridListOne m

theorem gridListOne_spec (m : ℕ) :
    (gridListOne m).length = m ∧
    gridRelatorProduct (gridListOne m) =
      FreeGroup.of 0 * FreeGroup.of 1 ^ m * (FreeGroup.of 0)⁻¹ * (FreeGroup.of 1 ^ m)⁻¹ := by
  induction m with
  | zero => simp [gridListOne, gridRelatorProduct]
  | succ m ih =>
    refine ⟨by simp [gridListOne, ih.1], ?_⟩
    have h : gridListOne (m + 1) = [(1, true)] ++ (gridListOne m).map fun p => (FreeGroup.of 1 * p.1, p.2) := rfl
    rw [h, gridRelatorProduct_append, gridRelatorProduct_conj, ih.2]
    simp only [gridRelatorProduct, List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, ↓reduceIte]
    group

theorem gridList_spec (n m : ℕ) :
    (gridList n m).length = n * m ∧
    gridRelatorProduct (gridList n m) =
      FreeGroup.of 0 ^ n * FreeGroup.of 1 ^ m * (FreeGroup.of 0 ^ n)⁻¹ * (FreeGroup.of 1 ^ m)⁻¹ := by
  induction n with
  | zero => simp [gridList, gridRelatorProduct]
  | succ n ih =>
    refine ⟨by simp [gridList, ih.1, (gridListOne_spec m).1]; ring, ?_⟩
    rw [gridList, gridRelatorProduct_append, gridRelatorProduct_conj, ih.2, (gridListOne_spec m).2]
    group

#print axioms HeisInt.mul_def
#print axioms HeisInt.inv_def
#print axioms HeisInt.one_def
#print axioms HeisInt.conj_central
#print axioms heisMap_relator
#print axioms heisMap_gridRelatorProduct
#print axioms heisMap_route
#print axioms gridRelatorProduct_append
#print axioms gridRelatorProduct_conj
#print axioms gridListOne_spec
#print axioms gridList_spec

/-- The courier's square route of side `n`, the word aⁿbⁿAⁿBⁿ, has area exactly `n²` in
`Z^2 = ⟨a, b | abAB⟩`: some proof that it equals the identity uses `n²` relator moves, and every
proof uses at least `n²`. -/
theorem courier_route_area_eq_sq (n : ℕ) :
    let a : FreeGroup (Fin 2) := FreeGroup.of 0
    let b : FreeGroup (Fin 2) := FreeGroup.of 1
    (∃ l, l.length = n ^ 2 ∧ a ^ n * b ^ n * a⁻¹ ^ n * b⁻¹ ^ n = gridRelatorProduct l) ∧
    ∀ l, a ^ n * b ^ n * a⁻¹ ^ n * b⁻¹ ^ n = gridRelatorProduct l → n ^ 2 ≤ l.length := by
  intro a b
  refine ⟨⟨gridList n n, by rw [(gridList_spec n n).1]; ring, ?_⟩, ?_⟩
  · rw [(gridList_spec n n).2, inv_pow, inv_pow]
  · intro l hl
    have h1 := heisMap_route n
    obtain ⟨k, hk, hkl⟩ := heisMap_gridRelatorProduct l
    have h2 : heisMap (a ^ n * b ^ n * a⁻¹ ^ n * b⁻¹ ^ n) = ⟨0, 0, k⟩ := by rw [hl, hk]
    rw [h1] at h2
    have h3 : ((n : ℤ) ^ 2) = k := congrArg HeisInt.z h2
    have : ((n ^ 2 : ℕ) : ℤ) ≤ (l.length : ℤ) := by push_cast; omega
    exact_mod_cast this

-- abBaAA reduces to nothing, so it is the identity in F₂; abAB stays as it is.
example : FreeGroup.reduce [((0 : Fin 2), true), (1, true), (1, false), (0, true), (0, false), (0, false)] = [] := by
  decide
example : FreeGroup.reduce [((0 : Fin 2), true), (1, true), (0, false), (1, false)]
    = [(0, true), (1, true), (0, false), (1, false)] := by
  decide

-- abAB is not the identity in F₂, but is the identity in Z² = ⟨a, b | abAB⟩.
example : (FreeGroup.of 0 * FreeGroup.of 1 * (FreeGroup.of 0)⁻¹ * (FreeGroup.of 1)⁻¹ : FreeGroup (Fin 2)) ≠ 1 := by
  decide

-- Words of 1 to 8 letters over a, b, A, B: 87380.
example : ∑ k ∈ Finset.range 8, 4 ^ (k + 1) = 87380 := by
  decide

-- Trivial words in F₂ of length 2 and 4: 4 and 28.
example : (Finset.univ.filter fun f : Fin 2 → Fin 2 × Bool => FreeGroup.reduce (List.ofFn f) = []).card = 4 := by
  decide
example : (Finset.univ.filter fun f : Fin 4 → Fin 2 × Bool => FreeGroup.reduce (List.ofFn f) = []).card = 28 := by
  decide

-- The courier's numbers at n = 3, N = 12: area 3 × 3 = 9, Dehn function bounds 12²/16 = 9 and 12²/4 = 36.
example : 3 * 3 = 9 ∧ 12 ^ 2 / 16 = 9 ∧ 12 ^ 2 / 4 = 36 := by
  norm_num

-- Genus 2, letters a1 = 0, b1 = 1, a2 = 2, b2 = 3: the relator r cancels nothing under free reduction.
example : FreeGroup.reduce [((0 : Fin 4), true), (1, true), (0, false), (1, false), (2, true), (3, true), (2, false), (3, false)]
    = [(0, true), (1, true), (0, false), (1, false), (2, true), (3, true), (2, false), (3, false)] := by
  decide

-- The 14-letter word a1 b1 A1 B1 a2 b2 b2 A2 B2 a1 b1 A1 B1 B2 is, in the free group, a product of
-- two conjugates of r, so it is the identity in the genus-2 group with area at most 2.
example :
    let a1 : FreeGroup (Fin 4) := FreeGroup.of 0
    let b1 : FreeGroup (Fin 4) := FreeGroup.of 1
    let a2 : FreeGroup (Fin 4) := FreeGroup.of 2
    let b2 : FreeGroup (Fin 4) := FreeGroup.of 3
    let r := a1 * b1 * a1⁻¹ * b1⁻¹ * a2 * b2 * a2⁻¹ * b2⁻¹
    let u := b2 * (a1 * b1 * a1⁻¹ * b1⁻¹)⁻¹
    a1 * b1 * a1⁻¹ * b1⁻¹ * a2 * b2 * b2 * a2⁻¹ * b2⁻¹ * a1 * b1 * a1⁻¹ * b1⁻¹ * b2⁻¹
      = r * (u * r * u⁻¹) := by
  decide

-- SL(2, Z): with S = [[0, -1], [1, 0]] and T = [[1, 1], [0, 1]], (ST)³ = S² = -I.
example : (!![0, -1; 1, 0] * !![1, 1; 0, 1] : Matrix (Fin 2) (Fin 2) ℤ) ^ 3 = !![0, -1; 1, 0] ^ 2 ∧
    (!![0, -1; 1, 0] : Matrix (Fin 2) (Fin 2) ℤ) ^ 2 = !![-1, 0; 0, -1] := by
  decide

#print axioms free_reduction_decides_word_problem
#print axioms free_reduction_order_independent
#print axioms courier_route_area_eq_sq
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'HeisInt.mul_def' does not depend on any axioms
'HeisInt.inv_def' does not depend on any axioms
'HeisInt.one_def' does not depend on any axioms
'HeisInt.conj_central' depends on axioms: [propext]
'heisMap_relator' depends on axioms: [propext, Quot.sound]
'heisMap_gridRelatorProduct' depends on axioms: [propext, Quot.sound]
'heisMap_route' depends on axioms: [propext, Quot.sound]
'gridRelatorProduct_append' depends on axioms: [propext, Quot.sound]
'gridRelatorProduct_conj' depends on axioms: [propext, Quot.sound]
'gridListOne_spec' depends on axioms: [propext, Quot.sound]
'gridList_spec' depends on axioms: [propext, Quot.sound]
'free_reduction_decides_word_problem' depends on axioms: [propext, Classical.choice, Quot.sound]
'free_reduction_order_independent' depends on axioms: [propext, Classical.choice, Quot.sound]
'courier_route_area_eq_sq' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: the area of the square route with side 10. Change `range(1, 7)` to `range(1, 11)` in section 2. Swaps and signed area both print 100, and $`N^2/16 = 100`$ at $`N = 40`$.
> - Guess first: what Dehn's algorithm leaves of the 14-letter genus-2 word without its last letter B2. Delete the final `-4`. It ends at the single letter b2, after the same two steps: the word is not the identity, and the octagon's matrix agrees.
> - Guess first: whether `[[1, 1], [0, 1]]` and `[[1, 0], [1, 1]]` also make a free group. Put 1 in place of each 2 in `M`. The agreement assert fails: 332 words disagree, the first being abAbaB, which these matrices send to the identity. They generate $`SL(2, \mathbb{Z})`$, which is not free.
> - Guess first: whether allowing exactly half rescues Dehn's algorithm on the torus. Call `dehn(t, [1, 2, -1, -2], keep=2)`. It runs all 50 steps and still holds 8 letters, ending at baabAABB.

---

## The usual mistake

> [!warning]
> **Treating "it does not cancel" as "it is not the identity".** Free reduction decides only the free group. In the genus-2 group the relator a1 b1 A1 B1 a2 b2 A2 B2 cancels nothing, yet it is the identity. In $`\mathbb{Z}^2`$, abAB is the identity though its free-group matrix is `[[21, -8], [8, -3]]`.
>
> - **Dehn's algorithm used beyond its hypothesis.** On the torus, aabbAABB is trivial but the algorithm stops at 8 letters.
> - **Half taken for more than half.** Trading 4 letters for 4 cycles forever: a1 b1 A1 B1 and b2 a2 B2 A2 swap back and forth.
> - **Area confused with length.** The grid word of length 24 at $`n = 6`$ has area 36, three times the genus-2 bound of 12.
> - **Novikov-Boone read as "some word is undecidable".** Each word has an answer. What cannot exist is one program that answers correctly for every word.

---

## Where you meet it in real life

- **Curves on surfaces.** Whether a closed curve on a surface shrinks to a point is the word problem for the surface's loop group. Dehn posed the problem for this reason in 1911; his algorithm takes steps in proportion to the curve's length.
- **Matrix groups and puzzles.** For matrices the word problem is a multiplication: $`(ST)^3 S^2`$ is the identity because the 2-by-2 product is. The moves of a twisting-cube puzzle are permutations, checked the same way.
- **Braids.** Tangled strands and knots are described by [Braid groups](12-braid-groups.md), which have fast word-problem algorithms.
- **Filling loops.** The Dehn function is an isoperimetric inequality: the area needed to fill a loop of given length. The grid's quadratic law is the flat plane's; the doughnut's linear law is the hyperbolic plane's ([Hyperbolic groups](06-hyperbolic-groups-and-thin-triangles.md)).
- **Limits of computation.** Every finite presentation is the loop group of some closed 4-dimensional manifold. The Adian–Rabin theorem, which builds on Novikov-Boone, shows that no algorithm decides whether a finite presentation gives the trivial group. Through it, Markov showed in 1958 that no algorithm decides whether two 4-dimensional manifolds are the same shape.

> **Say it back**
> The word problem asks whether a word in a group's generators equals the identity. In a free group, cancelling neighbouring inverses decides it. In the genus-2 surface group, Dehn's algorithm swaps more than half of the relator for the shorter rest, so at most $`N/2`$ steps decide it. A trivial word bounds a van Kampen diagram, and its area is the fewest cells: 9 for the courier's 3-block square. The worst area at each length, the Dehn function, is quadratic for the grid, linear for the surface, and bounded by no computable function where no algorithm exists.

---

## What this builds on

- [Cayley graphs and quasi-isometry](04-cayley-graphs-and-quasi-isometry.md): the group as a street map, where a trivial word is a closed walk and the octagon tiles the hyperbolic plane.
- [Presentations](../../03-Algebra/08-Groups/15-group-presentations.md): generators and relators, and the first statement of the word problem and of Novikov-Boone.
- [Van Kampen's theorem](../../17-Topology/04-Homotopy/06-van-kampens-theorem.md): free groups by reduced words, the ping-pong proof that `[[1, 2], [0, 1]]` and `[[1, 0], [2, 1]]` make one, and the torus's group $`\langle a, b \mid abAB \rangle`$.
- [CW complexes](../../17-Topology/04-Homotopy/07-cw-complexes-and-gluing-cells.md): a 2-cell glued along a word adds that word as a relation, which is what each cell of a van Kampen diagram does.

## Where this goes next

- [Hyperbolic groups](06-hyperbolic-groups-and-thin-triangles.md): thin triangles in the Cayley graph, and the theorem that they occur exactly when the Dehn function is linear.
- [Amalgamated free products](08-amalgamated-free-products-and-sl2z.md): normal forms that solve the word problem in $`SL(2, \mathbb{Z})`$ without matrices.
- [HNN extensions](09-hnn-extensions-and-baumslag-solitar-groups.md): Britton's lemma, which decides when a word in an HNN extension is trivial, and Higman's embedding theorem, which writes groups like Novikov and Boone's with finitely many rules.
- [Braid groups](12-braid-groups.md): a word problem solved by a normal form.
- [Fuchsian groups](13-fuchsian-groups-and-the-area-formula.md): discrete groups of hyperbolic motions, such as the octagon's four matrices, and their area formula.
- [Universal machines](../../24-Computability%20and%20complexity/01-Models%20of%20Computation/09-universal-machines-and-the-halting-problem.md): the halting problem, the undecidable question that Novikov and Boone encode into a group.
- [Decidable and semidecidable](../../24-Computability%20and%20complexity/02-Computability%20and%20Logic/01-decidable-and-semidecidable-sets.md): why "w = 1" can always be confirmed by search but not always refuted.

This card leaves open which growth rates a Dehn function can have, and how the area between linear and quadratic is shared out among groups.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page, and every DOI was checked against Crossref for title and first author.

- Dehn, Max. "Über unendliche diskontinuierliche Gruppen." *Mathematische Annalen* 71 (1911): 116–144. [doi:10.1007/BF01456932](https://doi.org/10.1007/BF01456932). The paper that poses the word problem and solves it for surface groups.
- Boone, William W. "The Word Problem." *Annals of Mathematics* 70, no. 2 (1959): 207–265. [doi:10.2307/1970103](https://doi.org/10.2307/1970103). A finite presentation whose word problem no algorithm solves.
- Lyndon, Roger C., and Paul E. Schupp. *Combinatorial Group Theory*. Springer, Classics in Mathematics, 2001 (first published 1977). [doi:10.1007/978-3-642-61896-3](https://doi.org/10.1007/978-3-642-61896-3). Chapter V: van Kampen diagrams, Greendlinger's lemma and Dehn's algorithm.
- Bridson, Martin R., and André Haefliger. *Metric Spaces of Non-Positive Curvature*. Springer, Grundlehren 319, 1999. [doi:10.1007/978-3-662-12494-9](https://doi.org/10.1007/978-3-662-12494-9). Chapter I.8A: van Kampen diagrams and Dehn functions; Part III.H: Dehn functions of hyperbolic groups.

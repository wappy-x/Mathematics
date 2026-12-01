# The spectral sequence of a double complex: compute homology row by row or column by column, and why Tor is the same from either side

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Derived Functors and Derived Categories](../README.md#s10) → The spectral sequence of a double complex

---

## General Overview

Take a counter that wraps at 4, the group $`\mathbb{Z}/4`$, and one that wraps at 6, $`\mathbb{Z}/6`$. The [Tor](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/04-free-resolutions-and-tor.md) card measures how they clash. It writes $`\mathbb{Z}/4`$ as the end of the chain $`\mathbb{Z} \xrightarrow{\times 4} \mathbb{Z}`$, reduces that chain mod 6, and finds $`\mathrm{Tor}_1(\mathbb{Z}/4, \mathbb{Z}/6) = \mathbb{Z}/2`$.

That recipe is lopsided: it resolves one counter and leaves the other alone. Resolving $`\mathbb{Z}/6`$ instead also gives $`\mathbb{Z}/2`$. This card explains why.

The tool is to resolve **both** counters at once. Multiplying the two chains (their tensor product) gives a square of four copies of $`\mathbb{Z}`$: "times 4" along the rows, "times 6" down the columns. There are two ways to take its homology (what its maps leave over: kernel over image):

- **Columns first.** Each column $`\mathbb{Z} \xrightarrow{\times 6} \mathbb{Z}`$ leaves $`\mathbb{Z}/6`$. The row of leftovers is $`\mathbb{Z}/6 \xrightarrow{\times 4} \mathbb{Z}/6`$, which leaves $`\mathbb{Z}/2`$ twice: Tor by resolving $`\mathbb{Z}/4`$.
- **Rows first.** Each row $`\mathbb{Z} \xrightarrow{\times 4} \mathbb{Z}`$ leaves $`\mathbb{Z}/4`$. The column of leftovers is $`\mathbb{Z}/4 \xrightarrow{\times 6} \mathbb{Z}/4`$, which leaves $`\mathbb{Z}/2`$ twice: Tor by resolving $`\mathbb{Z}/6`$.

Both roads end at the homology of the whole square, flattened into one chain: $`\mathbb{Z}/2`$ in degrees 0 and 1. The stages "one direction, then the other, then corrections" are the pages of a **spectral sequence**. Here the corrections are zero; the card also shows a case where they are not.

**A double complex flattens into one complex, whose homology can be reached in stages: columns first or rows first, then zig-zag corrections; when both directions are free resolutions the stages stop at once, so Tor by resolving M equals Tor by resolving N.**

**What kind of fact this is:** a construction (the two spectral sequences of a double complex) and two theorems proved on this card in Why it works: the pages converge to the homology of the total complex when the double complex sits in the first quadrant, and Tor is balanced (the same from either side). The step "the homology of each page is the next page" is proved in outline, with Weibel as the named source for the bookkeeping.

### The picture: the square of four copies of Z

```mermaid
flowchart RL
    A["(1,1): Z"] -->|"× 4"| B["(0,1): Z"]
    A -->|"× 6, sign −"| C["(1,0): Z"]
    B -->|"× 6"| D["(0,0): Z"]
    C -->|"× 4"| D
```

Schematic. Position (p, q) means column p, row q. Arrows to the left are the horizontal maps, "times 4", from resolving $`\mathbb{Z}/4`$. Arrows down are the vertical maps, "times 6", from resolving $`\mathbb{Z}/6`$. The minus sign on the arrow out of column 1 is the sign that makes the flattened chain a complex (Step 1).

---

## The formula

Carried over, each in one line:

- A **chain complex** is a row of maps $`\cdots \to C_1 \to C_0`$ where two steps give zero; its **homology** $`H_k`$ is kernel over image at spot k ([Complexes in an abelian category](05-complexes-chain-homotopy-and-mapping-cones.md)).
- A **free resolution** P of M is a chain of free modules whose homology is M at spot 0 and zero elsewhere; $`\mathrm{Tor}_k(M, N) = H_k(P \otimes N)`$, with $`\otimes`$ the tensor product ([Tor](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/04-free-resolutions-and-tor.md)).
- A **spectral sequence** is a list of pages, each a grid with a map on it, each the homology of the one before ([Spectral sequences in outline](../../17-Topology/07-Higher%20Homotopy%20and%20Mapping%20Spaces/04-spectral-sequences-and-eilenberg-maclane-spaces-in-outline.md), in cohomology). This card works in homology, so its arrows point left.

New notation, in words first. A **double complex** C is a grid of modules $`C_{p,q}`$, one at each column p and row q, with p, q ≥ 0 (the **first quadrant**). It has two maps:

- a **horizontal** map $`d^h : C_{p,q} \to C_{p-1,q}`$, one column to the left;
- a **vertical** map $`d^v : C_{p,q} \to C_{p,q-1}`$, one row down.

Each map gives zero twice in a row, and every square commutes: $`d^h d^v = d^v d^h`$. The **total complex** flattens the grid along its diagonals. Its degree-k module is everything on the diagonal $`p + q = k`$:

```math
\mathrm{Tot}(C)_k = \bigoplus_{p+q=k} C_{p,q}, \qquad d = d^h + (-1)^p\, d^v
```

**Read it aloud:** degree k of the total complex is everything on diagonal k; its map is the horizontal map plus the vertical map, sign flipped in odd columns.

The **column filtration** cuts the total complex into layers: $`F_p\,\mathrm{Tot}`$ is everything in columns 0 to p. No map moves right, so no map leaves a layer. That gives a spectral sequence. Its page r is a grid $`E^r_{p,q}`$ with a map $`d^r`$ that moves r columns left and r − 1 rows up:

```math
d^r : E^r_{p,q} \to E^r_{p-r,\; q+r-1}, \qquad E^{r+1}_{p,q} = \frac{\ker\,(d^r \text{ out of } (p,q))}{\mathrm{im}\,(d^r \text{ into } (p,q))}
```

**Read it aloud:** the page-r map lowers the total degree by 1; the next page keeps what it sends to zero, modulo what it hits.

The first two pages have a closed form. Write $`H^v`$ for homology down the columns and $`H^h`$ for homology along the rows:

```math
E^1_{p,q} = H^v_q(C_{p,*}), \qquad E^2_{p,q} = H^h_p\big(H^v_q(C)\big) \;\Longrightarrow\; H_{p+q}\big(\mathrm{Tot}(C)\big)
```

**Read it aloud:** page 1 is the homology of each column; page 2 is the homology, along the rows, of page 1; the double arrow says the pages converge to the homology of the total complex.

**Converge** means: for a first-quadrant double complex the pages stop changing, and the last page $`E^\infty`$ holds the **layers** of the answer. On diagonal k, the entry at column p is $`F_pH_k / F_{p-1}H_k`$, where $`F_pH_k`$ is the part of $`H_k`$ that comes from columns 0 to p.

The **row filtration** does the same with rows and columns swapped. Its page 2 is $`H^v_q(H^h_p(C))`$, rows first, and it converges to the same $`H_{p+q}(\mathrm{Tot}(C))`$.

For Tor, take free resolutions P of M and Q of N, and the double complex $`C_{p,q} = P_p \otimes Q_q`$. Then:

```math
H_k(P \otimes N) \;\cong\; H_k\big(\mathrm{Tot}(P \otimes Q)\big) \;\cong\; H_k(M \otimes Q)
```

**Read it aloud:** Tor computed by resolving M, the homology of the total complex, and Tor computed by resolving N are the same group in every degree k. On the example all three are $`\mathbb{Z}/2`$ for k = 0 and 1.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`C_{p,q}`$, $`(p, q)`$ | the module at column p, row q of the grid | $`\mathbb{Z}`$ at (0,0), (1,0), (0,1), (1,1) | more entries, more diagonals to read |
| $`d^h`$, $`d^v`$ | the horizontal map (one column left) and the vertical map (one row down) | times 4; times 6 | — |
| $`\mathrm{Tot}(C)_k`$, $`k`$, $`d`$ | the total complex in degree $`k = p + q`$ (diagonal k), and its map | ranks 1, 2, 1; $`d_1 = (6\ \ 4)`$ | — |
| $`H_k`$, $`\otimes`$ | homology at spot k (kernel over image); the tensor product | $`H_1 = \mathbb{Z}/2`$; $`\mathbb{Z} \otimes \mathbb{Z}/6 = \mathbb{Z}/6`$ | — |
| $`e(p, q)`$ | the generator 1 of the copy of $`\mathbb{Z}`$ at (p, q) | the class $`2e(0,1) - 3e(1,0)`$ | — |
| $`F_p`$ | the column filtration: columns 0 to p | $`F_0`$ is column 0 | — |
| $`E^r_{p,q}`$, $`d^r`$ | the entry of page r; the map on page r | $`E^1_{0,0} = \mathbb{Z}/6`$; $`d^1`$ = times 4 | later pages: fewer entries |
| $`E^\infty`$ | the last page: the layers of the answer | $`\mathbb{Z}/2`$ at (0,0) and (1,0) | — |
| $`H^v`$, $`H^h`$ | homology down the columns; along the rows | $`H^v`$ of a column is $`\mathbb{Z}/6`$ in row 0 | — |
| $`M`$, $`N`$, $`P`$, $`Q`$ | the two modules; their free resolutions | $`\mathbb{Z}/4`$, $`\mathbb{Z}/6`$; $`\mathbb{Z} \xrightarrow{\times 4} \mathbb{Z}`$, $`\mathbb{Z} \xrightarrow{\times 6} \mathbb{Z}`$ | — |
| $`m`$, $`n`$, $`\gcd`$ | the two moduli; their greatest common divisor | 4, 6; $`\gcd = 2`$ | a larger gcd, a larger Tor |
| $`R`$, $`\mathbb{F}_2`$ | the shelf's house ring $`\mathbb{F}_2[x]/(x^2)`$; the field with two elements | $`\mathrm{Tor}^R_k(\mathbb{F}_2, \mathbb{F}_2) = \mathbb{F}_2`$ for every k | — |

### When it holds

- **First quadrant.** Each diagonal is then finite, so its entries stop changing. On a grid that runs off in two directions the pages may never settle, and the two filtrations can disagree.
- **Free (or projective, or flat: tensoring with it keeps exactness) resolutions, for balancing.** Resolve $`\mathbb{Z}/4`$ by the exact but not free $`\mathbb{Z}/3 \xrightarrow{\times 4} \mathbb{Z}/12`$, and the columns-first page spills out of row 0: row 0 alone gives $`\mathrm{Tor}_1`$ of order 1, not 2.
- **The sign in the total complex.** Without $`(-1)^p`$, $`d_1 d_2 = 48`$, not 0: no complex, no homology.
- **One entry per diagonal, to read $`E^\infty`$ directly.** $`E^\infty`$ gives layers, not the group: two layers $`\mathbb{Z}/2`$ can build $`\mathbb{Z}/4`$ (Step 5). Over a field, layers always build their direct sum.
- **Every $`d^r`$, not only $`d^1`$.** On the staircase of Step 3, $`d^2`$ = 1; stopping at page 2 leaves two copies of $`\mathbb{Z}`$ where the homology is 0.

---

## Why it works

### Step 0: compute in layers, then correct

The total complex mixes two kinds of map. The idea is to switch them on one at a time.

Keep only the vertical maps: each column's homology is page 1. Switch on the horizontal maps: their homology on page 1 is page 2. What remains are zig-zags across two or more columns, each acting on the page before. On a first-quadrant grid this stops, and what is left is the answer, in layers.

### Step 1: flatten the square

The square has $`C_{p,q} = \mathbb{Z}`$ at four spots. The total complex has rank 1 in degree 2, rank 2 in degree 1 (basis $`e(0,1)`$, $`e(1,0)`$) and rank 1 in degree 0.

- $`d_2`$ sends $`e(1,1)`$ to $`4e(0,1) - 6e(1,0)`$: times 4 to the left, and times 6 down with the sign of column 1.
- $`d_1`$ sends $`(a, b)`$ to $`6a + 4b`$: times 6 down from (0,1), times 4 left from (1,0).
- $`d_1 d_2 = 6 \cdot 4 + 4 \cdot (-6) = 0`$. The sign makes the two paths around the square cancel.

Its homology is $`\mathbb{Z}/2`$, $`\mathbb{Z}/2`$, 0 in degrees 0, 1, 2; Worked numbers does the arithmetic. The degree-1 class is $`2e(0,1) - 3e(1,0)`$. The code gets the same groups from a Smith normal form (the diagonal form reached by row and column moves over $`\mathbb{Z}`$).

### Step 2: page 1 and page 2, columns first

Keep only the vertical maps. Each column is $`\mathbb{Z} \xrightarrow{\times 6} \mathbb{Z}`$. Its homology is $`\mathbb{Z}/6`$ in row 0 and 0 in row 1. So page 1 has $`\mathbb{Z}/6`$ at (0,0) and (1,0), and nothing in row 1.

The horizontal map, times 4, now acts on page 1 as $`d^1 : \mathbb{Z}/6 \to \mathbb{Z}/6`$. Its kernel is $`\{0, 3\}`$ and its image is $`\{0, 2, 4\}`$. So page 2 has $`\mathbb{Z}/2`$ at (1,0), the kernel, and $`\mathbb{Z}/2`$ at (0,0), the leftover $`\mathbb{Z}/6 / \{0, 2, 4\}`$.

Rows first gives the mirror image. Each row $`\mathbb{Z} \xrightarrow{\times 4} \mathbb{Z}`$ leaves $`\mathbb{Z}/4`$ in column 0. Times 6 on $`\mathbb{Z}/4`$ has kernel $`\{0, 2\}`$ and image $`\{0, 2\}`$. So the row-first page 2 has $`\mathbb{Z}/2`$ at (0,0) and (0,1).

### Step 3: page 2 onwards, and the zig-zag map

On page 2 the map $`d^2`$ jumps two columns left and one row up, by a zig-zag. Take a class x at (p, q) on page 2:

1. Apply $`d^h`$. Because $`d^1 x = 0`$, the result is a vertical boundary: $`d^v`$ of some y at (p − 1, q + 1), up to sign.
2. Apply $`d^h`$ to y. It lands at (p − 2, q + 1), and its class there is $`d^2 x`$.

In the Tor square, page 2 lives on row 0 only, and $`d^2`$ moves up a row, into nothing. So page 2 is the last page.

A **staircase** shows $`d^2`$ at work. Put $`\mathbb{Z}`$ at (2,0), (1,0), (1,1) and (0,1). Let $`d^h`$ be 1 from (2,0) to (1,0) and from (1,1) to (0,1), and let $`d^v`$ be 1 from (1,1) to (1,0). Column 1 is $`\mathbb{Z} \xrightarrow{1} \mathbb{Z}`$, whose homology is 0. So page 1, and page 2, hold $`\mathbb{Z}`$ at (2,0) and at (0,1). The zig-zag from (2,0) goes left to (1,0), lifts to (1,1), and goes left to (0,1): $`d^2`$ is 1. It kills both copies, and page 3 is empty. The total complex agrees: its homology is 0 in every degree.

### Step 4: the pages converge

The proof's shape, in words:

1. Page r is built from the elements of layer p whose boundary falls at least r layers down: cycles "up to r layers".
2. The boundary map drops such an element r layers. That is $`d^r`$, and its homology is page r + 1.
3. Diagonal k meets only columns 0 to k. Once r > k + 1, every such element there is a true cycle, and every boundary has been counted. The page stops changing.
4. What is left at (p, k − p) is the cycles in layer p modulo those in layer p − 1 and the boundaries: $`F_pH_k / F_{p-1}H_k`$.

<details>
<summary>Detailed proof: the pages of a bounded filtration end at the layers of the homology</summary>

Let T be a chain complex with layers $`0 = F_{-1}T \subseteq F_0T \subseteq F_1T \subseteq \cdots`$, kept by the map d, and with $`F_kT_k = T_k`$ in each degree k. For r ≥ 0 set

$`\displaystyle Z^r_p = \{\, x \in F_pT : dx \in F_{p-r}T \,\}, \qquad E^r_p = \frac{Z^r_p}{Z^{r-1}_{p-1} + d\,Z^{r-1}_{p+r-1}}.`$

The map d sends $`Z^r_p`$ into $`Z^r_{p-r}`$ and sends the bottom of the fraction into the bottom, so it induces $`d^r : E^r_p \to E^r_{p-r}`$. Weibel (Theorem 5.4.1 and Construction 5.4.6) checks that the kernel of $`d^r`$ over its image is $`E^{r+1}_p`$; the check is a direct comparison of the two fractions.

For r = 0, $`E^0_p = F_pT / F_{p-1}T`$, which for the column filtration is column p with its vertical map. So $`E^1`$ is the vertical homology. The map $`d^1`$ is the horizontal map acting on it, which makes $`E^2 = H^h H^v`$.

Fix the degree k and take r > k + 1. Then $`F_{p-r}T_{k-1} = 0`$, because a total degree k − 1 element has column at most k − 1 and $`p - r < 0`$. So $`Z^r_p`$ is the cycles $`Z \cap F_pT_k`$. Also $`F_{p+r-1}T_{k+1} = T_{k+1}`$, so $`d\,Z^{r-1}_{p+r-1}`$ is all boundaries that land in $`F_pT_k`$: the set $`B \cap F_pT_k`$. Therefore

$`\displaystyle E^\infty_p = \frac{Z \cap F_pT_k}{(Z \cap F_{p-1}T_k) + (B \cap F_pT_k)} \;\cong\; \frac{F_pH_k}{F_{p-1}H_k}.`$

The same argument with the row filtration proves the rows-first statement.

</details>

### Step 5: reading the last page

For the Tor square, the last page has $`\mathbb{Z}/2`$ at (0,0) and $`\mathbb{Z}/2`$ at (1,0). Diagonal 0 has one entry, so $`H_0 = \mathbb{Z}/2`$. Diagonal 1 has one entry, so $`H_1 = \mathbb{Z}/2`$.

The class $`2e(0,1) - 3e(1,0)`$ shows the layers at work. It has a part in column 1, so by columns it sits in layer 1 and shows up at (1,0). It has a part in row 1, so by rows it shows up at (0,1). One class, two addresses, and each filtration finds it.

When a diagonal holds two entries, the layers do not fix the group. This is the **extension problem**. Take $`\mathbb{Z}`$ at (0,1), (0,2), (1,0) and (1,1), with $`d^v`$ = 2 down each column and $`d^h`$ = 1 from (1,1) to (0,1). Each column leaves $`\mathbb{Z}/2`$, at (0,1) and at (1,0), and no $`d^r`$ can move either. Yet the total complex has $`H_1 = \mathbb{Z}/4`$: one class of order 4, whose double is the class from column 0.

### Step 6: Tor is balanced

**Theorem.** If P is a free resolution of M and Q a free resolution of N, then $`H_k(P \otimes N) \cong H_k(M \otimes Q)`$ for every k.

**Proof.** Use the double complex $`C_{p,q} = P_p \otimes Q_q`$, with horizontal map from P and vertical map from Q.

1. **Columns first.** Column p is $`P_p \otimes Q`$. $`P_p`$ is free, a sum of copies of the base ring, so $`P_p \otimes Q`$ is a sum of copies of Q. Q is exact except at the bottom, where it leaves N. So the column's homology is $`P_p \otimes N`$ in row 0 and zero above.
2. **Page 2.** Page 1 is the single row $`P \otimes N`$, with the map from P. Page 2 is its homology, $`H_p(P \otimes N)`$, in row 0.
3. **Collapse.** Every $`d^r`$ with r ≥ 2 moves up r − 1 ≥ 1 rows, off the only nonzero row. So page 2 is the last page. Each diagonal holds one entry, so $`H_k(\mathrm{Tot}) = H_k(P \otimes N)`$.
4. **Rows first.** The same three steps with the roles swapped give $`H_k(\mathrm{Tot}) = H_k(M \otimes Q)`$.

Both are $`H_k(\mathrm{Tot})`$, so they are equal. ∎

Swapping the two factors of the tensor product gives one more fact: $`\mathrm{Tor}_k(M, N) \cong \mathrm{Tor}_k(N, M)`$. The [Tor](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/04-free-resolutions-and-tor.md) card stated both facts and named a source; this is the proof.

The check runs all three computations for every pair m, n from 1 to 12. All 144 agree with $`\mathbb{Z}/\gcd(m, n)`$ in degrees 0 and 1.

### Step 7: the house example, with resolutions that never stop

The shelf's house example is the ring $`R = \mathbb{F}_2[x]/(x^2)`$ and its module $`\mathbb{F}_2`$, where x acts as 0. Its free resolution never ends: $`\cdots \to R \xrightarrow{x} R \xrightarrow{x} R`$. Each step's kernel is again the multiples of x.

The double complex $`P \otimes_R Q`$ fills the whole first quadrant, with R at every spot and "times x" both ways. Diagonal k still has only k + 1 spots, so the theorem applies.

- **Columns first.** Column p leaves $`R \otimes_R \mathbb{F}_2 = \mathbb{F}_2`$ in row 0. The induced map is times x on $`\mathbb{F}_2`$, which is zero. So page 2 is $`\mathbb{F}_2`$ at every (p, 0).
- **Total complex.** The code finds homology of dimension 1 over $`\mathbb{F}_2`$ in each degree from 0 to 5. Page 1, from the columns alone, has the same dimensions; pages only shrink, so every $`d^r`$ is zero.

So $`\mathrm{Tor}^R_k(\mathbb{F}_2, \mathbb{F}_2) = \mathbb{F}_2`$ in every degree, matching [Yoneda Ext](07-yoneda-ext-and-the-yoneda-product.md), where Ext of the same pair is $`\mathbb{F}_2`$ in every degree.

---

## Worked numbers, by hand

$`M = \mathbb{Z}/4`$ resolved by $`\mathbb{Z} \xrightarrow{\times 4} \mathbb{Z}`$; $`N = \mathbb{Z}/6`$ resolved by $`\mathbb{Z} \xrightarrow{\times 6} \mathbb{Z}`$.

| Step | Arithmetic | Value |
| --- | --- | --- |
| total complex ranks | one spot on diagonal 0, two on diagonal 1, one on diagonal 2 | 1, 2, 1 |
| $`d_2`$ on $`e(1,1)`$ | $`4e(0,1) + (-1)^1 \cdot 6\,e(1,0)`$ | $`(4, -6)`$ |
| $`d_1`$ on $`(a, b)`$ | $`6a + 4b`$ | $`(6\ \ 4)`$ |
| $`d_1 d_2`$ | $`6 \cdot 4 + 4 \cdot (-6)`$ | 0 |
| $`H_0`$ | $`\mathbb{Z} / \gcd(6, 4)\,\mathbb{Z}`$ | $`\mathbb{Z}/2`$ |
| $`H_1`$ | kernel spanned by $`(2, -3)`$; image $`(4, -6)`$ is 2 times it | $`\mathbb{Z}/2`$ |
| $`H_2`$ | $`d_2`$ is one-to-one | 0 |
| columns first, page 1 | $`\mathbb{Z} \xrightarrow{\times 6} \mathbb{Z}`$ leaves $`\mathbb{Z}/6`$ in row 0 | $`\mathbb{Z}/6`$ at (0,0), (1,0) |
| columns first, page 2 | times 4 on $`\mathbb{Z}/6`$: kernel $`\{0, 3\}`$, image $`\{0, 2, 4\}`$ | orders 2, 2 |
| rows first, page 1 | $`\mathbb{Z} \xrightarrow{\times 4} \mathbb{Z}`$ leaves $`\mathbb{Z}/4`$ in column 0 | $`\mathbb{Z}/4`$ at (0,0), (0,1) |
| rows first, page 2 | times 6 on $`\mathbb{Z}/4`$: kernel $`\{0, 2\}`$, image $`\{0, 2\}`$ | orders 2, 2 |
| gcd rule | $`\gcd(4, 6)`$ | 2 |
| **Tor** | four roads agree | **$`\mathrm{Tor}_0 = \mathrm{Tor}_1 = \mathbb{Z}/2`$** |

A counter at 4 and a counter at 6 share one factor of 2, and that shared 2 is all either side can see of the other, in degree 0 and in degree 1.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Stop at page 1 | $`H_0`$ read as $`\mathbb{Z}/6`$, $`H_1`$ as $`\mathbb{Z}/6`$ | The horizontal map $`d^1`$ was never applied |
| Drop the sign $`(-1)^p`$ | $`d_1 d_2 = 48`$, not 0 | The two paths round the square add instead of cancel |
| Resolve $`\mathbb{Z}/4`$ by $`\mathbb{Z}/3 \xrightarrow{\times 4} \mathbb{Z}/12`$, not free, and read row 0 | $`\mathrm{Tor}_1`$ of order 1; the total $`H_1`$ has order 2 | Without freeness the column homology spills into row 1 |
| Read the last page as a direct sum | $`\mathbb{Z}/2 \oplus \mathbb{Z}/2`$; the total $`H_1`$ is $`\mathbb{Z}/4`$ | Two layers on one diagonal: an extension problem |
| Stop at page 2 on the staircase | $`\mathbb{Z}`$ at (2,0) and at (0,1); the truth is 0 | The zig-zag $`d^2`$ = 1 kills both |

---

## Code, from first principles, and it actually runs

The code stores each double complex as spots and maps, flattens it with the sign, and takes homology from a hand-written Smith normal form; finite groups such as $`\mathbb{Z}/6`$ are handled by listing every element. It reaches Tor four independent ways: the total complex, the columns-first and rows-first pages read off the square's own columns and rows, and the gcd rule. Then it sweeps 144 pairs, computes every row of "What breaks", and checks the house example over $`\mathbb{F}_2`$: its total complex squares to zero and matches page 1.

### Python

```python
# The spectral sequence of a double complex, on Tor(Z/4, Z/6).  Standard library only.
# Homology over Z comes from a Smith normal form written out below; homology of
# finite groups comes from listing every element.  Nothing imported knows Tor.
from itertools import product
from math import gcd

def snf(M):
    """Diagonal of the Smith normal form of an integer matrix (a list of rows)."""
    A = [r[:] for r in M]; m = len(A); n = len(A[0]) if m else 0; d = []; t = 0
    while t < min(m, n):
        nz = [(abs(A[i][j]), i, j) for i in range(t, m) for j in range(t, n) if A[i][j]]
        if not nz: break
        _, i, j = min(nz)
        A[t], A[i] = A[i], A[t]
        for r in A: r[t], r[j] = r[j], r[t]
        clean = True
        for i in range(t + 1, m):
            q = A[i][t] // A[t][t]; A[i] = [a - q * b for a, b in zip(A[i], A[t])]
            clean = clean and A[i][t] == 0
        for j in range(t + 1, n):
            q = A[t][j] // A[t][t]
            for r in A: r[j] -= q * r[t]
            clean = clean and A[t][j] == 0
        if not clean: continue
        bad = [i for i in range(t + 1, m) for j in range(t + 1, n) if A[i][j] % A[t][t]]
        if bad: A[t] = [a + b for a, b in zip(A[t], A[bad[0]])]; continue
        d.append(abs(A[t][t])); t += 1
    return d

def homology(c, D):
    """Free complex, ranks c[k], matrices D[k]: C_k -> C_(k-1). Returns H_k as text."""
    s = {k: snf(D[k]) for k in D if c[k] and c[k - 1]}
    out = []
    for k in range(len(c)):
        rk = c[k] - len(s.get(k, [])) - len(s.get(k + 1, []))
        tors = [f"Z/{e}" for e in s.get(k + 1, []) if e > 1]
        out.append(" + ".join(["Z"] * rk + tors) or "0")
    return out

def total(cells, dh, dv):
    """Total complex of a double complex of copies of Z: d = dh + (-1)^p dv."""
    top = max(p + q for p, q in cells)
    basis = [[x for x in sorted(cells) if sum(x) == n] for n in range(top + 1)]
    D = {}
    for n in range(1, top + 1):
        M = [[0] * len(basis[n]) for _ in basis[n - 1]]
        for j, (p, q) in enumerate(basis[n]):
            for tgt, a in (((p - 1, q), dh.get((p, q), 0)), ((p, q - 1), (-1) ** p * dv.get((p, q), 0))):
                if tgt in basis[n - 1]: M[basis[n - 1].index(tgt)][j] += a
        D[n] = M
    return [len(b) for b in basis], D

def finite_h(src, mid, tgt, A, B):
    """Order of ker(B: mid -> tgt) / im(A: src -> mid); each group a product of Z/k."""
    els = lambda mods: product(*[range(k) for k in mods])
    app = lambda M, x, mods: tuple(sum(a * b for a, b in zip(r, x)) % k for r, k in zip(M, mods))
    ker = sum(1 for x in els(mid) if not any(app(B, x, tgt)))
    return ker // len({app(A, x, mid) for x in els(src)})

def square(m, n):  # Z --m--> Z tensor Z --n--> Z: four copies of Z
    return {(0, 0): 1, (1, 0): 1, (0, 1): 1, (1, 1): 1}, {(1, 0): m, (1, 1): m}, {(0, 1): n, (1, 1): n}

def pages(cells, dh, dv):
    """Read off the square: E1 = each column's (row's) homology; E2 = homology of the map induced on E1."""
    col = [homology([1, 1], {1: [[dv[(p, 1)]]]}) for p in (0, 1)]
    row = [homology([1, 1], {1: [[dh[(1, q)]]]}) for q in (0, 1)]
    e2c = (finite_h([dv[(1, 1)]], [dv[(0, 1)]], [], [[dh[(1, 0)]]], []), finite_h([], [dv[(1, 1)]], [dv[(0, 1)]], [[]], [[dh[(1, 0)]]]))
    e2r = (finite_h([dh[(1, 1)]], [dh[(1, 0)]], [], [[dv[(0, 1)]]], []), finite_h([], [dh[(1, 1)]], [dh[(1, 0)]], [[]], [[dv[(0, 1)]]]))
    return col, row, e2c, e2r  # E2 orders: columns-first (0,0), (1,0); rows-first (0,0), (0,1)

m, n = 4, 6
cells, dh, dv = square(m, n)
c, D = total(cells, dh, dv)
H, g = homology(c, D), gcd(m, n)
print(f"example: M = Z/{m} resolved by Z --{m}--> Z, N = Z/{n} resolved by Z --{n}--> Z")
print(f"total complex ranks in degrees 0, 1, 2: {c}; basis of degree 1: e(0,1), e(1,0)")
print(f"total d1 = {D[1]}, total d2 = {D[2]}, d1 d2 = {D[1][0][0] * D[2][0][0] + D[1][0][1] * D[2][1][0]}")
print(f"road 1, total complex by Smith form: H0 = {H[0]}, H1 = {H[1]}, H2 = {H[2]}")
print(f"H1 class: kernel of d1 spanned by ({m // g}, {-n // g}); d2 is {g} times it")
col, row, e2c, e2r = pages(cells, dh, dv)
print(f"road 2, column-first E1: column 0 rows 0, 1 = {col[0]}; column 1 rows 0, 1 = {col[1]}")
print(f"road 2, column-first E2 from Z/{n} --{m}--> Z/{n}: kernel {[x for x in range(n) if m * x % n == 0]}, image {sorted({m * x % n for x in range(n)})}: (0,0) order {e2c[0]}, (1,0) order {e2c[1]}")
print(f"road 3, row-first E1: row 0 columns 0, 1 = {row[0]}; row 1 columns 0, 1 = {row[1]}")
print(f"road 3, row-first E2 from Z/{m} --{n}--> Z/{m}: kernel {[x for x in range(m) if n * x % m == 0]}, image {sorted({n * x % m for x in range(m)})}: (0,0) order {e2r[0]}, (0,1) order {e2r[1]}")
print(f"road 4, gcd({m}, {n}) = {g}")
assert H[:3] == [("0" if g == 1 else f"Z/{g}")] * 2 + ["0"]
assert e2c == (g, g) and e2r == (g, g) and col[0] == [f"Z/{n}", "0"] and row[0] == [f"Z/{m}", "0"]
agree = 0
for a, b in product(range(1, 13), repeat=2):
    h, want = homology(*total(*square(a, b))), ("0" if gcd(a, b) == 1 else f"Z/{gcd(a, b)}")
    agree += h[:2] == [want, want] and pages(*square(a, b))[2] == pages(*square(a, b))[3] == (gcd(a, b), gcd(a, b))
print(f"sweep m, n = 1..12: total, column-first and row-first agree with Z/gcd in {agree} of 144")
assert agree == 144
for a, b in ((4, 9), (6, 6), (12, 18)): print(f"try: Z/{a}, Z/{b}: H0, H1 = {homology(*total(*square(a, b)))[:2]}")
# what breaks 1: a double complex whose diagonal 1 holds two E-infinity entries
k = 2
ce, De = total({(0, 1): 1, (0, 2): 1, (1, 0): 1, (1, 1): 1}, {(1, 1): 1}, {(0, 2): k, (1, 1): k})
ek = homology([1, 1], {1: [[k]]})  # each column is Z --k--> Z
print(f"extension: E-infinity (0,1) = {ek[0]}, (1,0) = {ek[0]}; total H1 = {homology(ce, De)[1]}")
assert homology(ce, De)[1] == f"Z/{k * k}" and ek[0] == f"Z/{k}"
# what breaks 2: resolve Z/4 by Z/3 --4--> Z/12 (not free), tensor with Z --6--> Z
row0 = finite_h([], [3], [6], [[]], [[4]])
tot1 = finite_h([3], [3, 12], [12], [[-6], [4]], [[4, 6]])
print(f"non-free: row 0 alone reads Tor1 order {row0}; total H1 order {tot1}")
assert row0 == 1 and tot1 == 2
# what breaks 3 and 4: no sign on dv (cancel it); stopping at E1
_, Dn = total(cells, {(1, 0): m, (1, 1): m}, {(0, 1): n, (1, 1): -n})
dd = Dn[1][0][0] * Dn[2][0][0] + Dn[1][0][1] * Dn[2][1][0]
print(f"no sign: d1 d2 = {dd}; stop at E1: H0 read as {col[0][0]}, H1 read as {col[1][0]}")
assert dd == 2 * m * n and col[0][0] != H[0]
# what breaks 5: a staircase where d2 is not zero; stopping at E2
sh, sv = {(2, 0): 1, (1, 1): 1}, {(1, 1): 1}
cs, Ds = total({(2, 0): 1, (1, 0): 1, (1, 1): 1, (0, 1): 1}, sh, sv)
z = sh[(2, 0)] // sv[(1, 1)]  # lift: d(e(2,0) + z e(1,1)) has no (1,0) part
print(f"staircase: E1 column 1 = {homology([1, 1], {1: [[sv[(1, 1)]]]})}, so E2 holds Z at (2,0) and (0,1)")
print(f"staircase: zig-zag d2 from (2,0) to (0,1) = {sh[(1, 1)] * z}; total H0, H1, H2 = {homology(cs, Ds)}")
assert homology(cs, Ds) == ["0", "0", "0"]; assert abs(sh[(1, 1)] * z) == 1
# house example: R = F2[x]/(x^2), M = N = F2, each resolved by ... R --x--> R --x--> R
def rank2(M):
    M, r = [x[:] for x in M], 0
    for j in range(len(M[0]) if M else 0):
        piv = next((i for i in range(r, len(M)) if M[i][j]), None)
        if piv is None: continue
        M[r], M[piv] = M[piv], M[r]
        M = [[a ^ b for a, b in zip(x, M[r])] if i != r and x[j] else x for i, x in enumerate(M)]
        r += 1
    return r
def d_house(t, h=True):  # Tot_t: R at (p, t - p), basis 1, x; x sends 1 to x and x to 0
    M = [[0] * (2 * t + 2) for _ in range(2 * t)]
    for p in range(t + 1):
        for s in (p - 1, p)[1 - h:]:  # horizontal to (p-1, t-p) unless h is off, vertical to (p, t-p-1)
            if 0 <= s < t: M[2 * s + 1][2 * p] ^= 1
    return M
dims = [2 * (t + 1) - rank2(d_house(t)) - rank2(d_house(t + 1)) for t in range(6)]
e1 = [2 * (t + 1) - rank2(d_house(t, False)) - rank2(d_house(t + 1, False)) for t in range(6)]  # columns only
dd0 = all(not any(sum(a * b for a, b in zip(r, c)) % 2 for r in d_house(t - 1) for c in zip(*d_house(t))) for t in range(2, 7))
print(f"house example over F2[x]/(x^2): page 1 (columns only), dimensions on diagonals 0..5 = {e1}")
print(f"house example: total H0..H5 dimensions over F2 = {dims}; d o d = 0 mod 2: {'yes' if dd0 else 'no'}")
assert dims == e1 == [1] * 6 and dd0
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
example: M = Z/4 resolved by Z --4--> Z, N = Z/6 resolved by Z --6--> Z
total complex ranks in degrees 0, 1, 2: [1, 2, 1]; basis of degree 1: e(0,1), e(1,0)
total d1 = [[6, 4]], total d2 = [[4], [-6]], d1 d2 = 0
road 1, total complex by Smith form: H0 = Z/2, H1 = Z/2, H2 = 0
H1 class: kernel of d1 spanned by (2, -3); d2 is 2 times it
road 2, column-first E1: column 0 rows 0, 1 = ['Z/6', '0']; column 1 rows 0, 1 = ['Z/6', '0']
road 2, column-first E2 from Z/6 --4--> Z/6: kernel [0, 3], image [0, 2, 4]: (0,0) order 2, (1,0) order 2
road 3, row-first E1: row 0 columns 0, 1 = ['Z/4', '0']; row 1 columns 0, 1 = ['Z/4', '0']
road 3, row-first E2 from Z/4 --6--> Z/4: kernel [0, 2], image [0, 2]: (0,0) order 2, (0,1) order 2
road 4, gcd(4, 6) = 2
sweep m, n = 1..12: total, column-first and row-first agree with Z/gcd in 144 of 144
try: Z/4, Z/9: H0, H1 = ['0', '0']
try: Z/6, Z/6: H0, H1 = ['Z/6', 'Z/6']
try: Z/12, Z/18: H0, H1 = ['Z/6', 'Z/6']
extension: E-infinity (0,1) = Z/2, (1,0) = Z/2; total H1 = Z/4
non-free: row 0 alone reads Tor1 order 1; total H1 order 2
no sign: d1 d2 = 48; stop at E1: H0 read as Z/6, H1 read as Z/6
staircase: E1 column 1 = ['0', '0'], so E2 holds Z at (2,0) and (0,1)
staircase: zig-zag d2 from (2,0) to (0,1) = 1; total H0, H1, H2 = ['0', '0', '0']
house example over F2[x]/(x^2): page 1 (columns only), dimensions on diagonals 0..5 = [1, 1, 1, 1, 1, 1]
house example: total H0..H5 dimensions over F2 = [1, 1, 1, 1, 1, 1]; d o d = 0 mod 2: yes
ALL CHECKS PASS
```

### Rust

The same checks, line for line. Python's floor division is written out as `fdiv`, so negative entries round the same way.

```rust
// The spectral sequence of a double complex, on Tor(Z/4, Z/6): the same check in Rust.
// Standard library only, no crates.  Homology over Z comes from a Smith normal form
// written out below; homology of finite groups comes from listing every element.
use std::collections::{BTreeMap, HashSet};
type Mat = Vec<Vec<i64>>; type Cells = BTreeMap<(i64, i64), i64>;

fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn fdiv(a: i64, b: i64) -> i64 { let q = a / b; if a % b != 0 && ((a < 0) != (b < 0)) { q - 1 } else { q } }

fn snf(m: &Mat) -> Vec<i64> {
    let (mut a, mut d, mut t) = (m.clone(), vec![], 0);
    let (rows, cols) = (a.len(), if a.is_empty() { 0 } else { a[0].len() });
    while t < rows.min(cols) {
        let mut best: Option<(i64, usize, usize)> = None;
        for i in t..rows { for j in t..cols {
            let c = (a[i][j].abs(), i, j);
            if a[i][j] != 0 && best.map_or(true, |b| c < b) { best = Some(c); }
        } }
        let (_, i, j) = match best { Some(b) => b, None => break };
        a.swap(t, i); for r in a.iter_mut() { r.swap(t, j); }
        let mut clean = true;
        for i in t + 1..rows {
            let q = fdiv(a[i][t], a[t][t]);
            for c in 0..cols { a[i][c] -= q * a[t][c]; }
            clean = clean && a[i][t] == 0;
        }
        for j in t + 1..cols {
            let q = fdiv(a[t][j], a[t][t]);
            for r in a.iter_mut() { r[j] -= q * r[t]; }
            clean = clean && a[t][j] == 0;
        }
        if !clean { continue; }
        let bad = (t + 1..rows).find(|&i| (t + 1..cols).any(|j| a[i][j] % a[t][t] != 0));
        if let Some(i) = bad { for c in 0..cols { a[t][c] += a[i][c]; } continue; }
        d.push(a[t][t].abs()); t += 1;
    }
    d
}

// Free complex, ranks c[k], matrices d[k]: C_k -> C_(k-1).  Returns H_k as text.
fn homology(c: &[usize], d: &BTreeMap<usize, Mat>) -> Vec<String> {
    let s: BTreeMap<usize, Vec<i64>> = d.iter().filter(|(&k, _)| c[k] > 0 && c[k - 1] > 0).map(|(&k, m)| (k, snf(m))).collect();
    let len = |k: usize| s.get(&k).map_or(0, |v| v.len());
    (0..c.len()).map(|k| {
        let mut parts: Vec<String> = vec!["Z".to_string(); c[k] - len(k) - len(k + 1)];
        if let Some(v) = s.get(&(k + 1)) { for e in v { if *e > 1 { parts.push(format!("Z/{}", e)); } } }
        if parts.is_empty() { "0".to_string() } else { parts.join(" + ") }
    }).collect()
}

// Total complex of a double complex of copies of Z: d = dh + (-1)^p dv.
fn total(cells: &Cells, dh: &Cells, dv: &Cells) -> (Vec<usize>, BTreeMap<usize, Mat>) {
    let top = cells.keys().map(|&(p, q)| p + q).max().unwrap();
    let basis: Vec<Vec<(i64, i64)>> = (0..=top).map(|n| cells.keys().cloned().filter(|&(p, q)| p + q == n).collect()).collect();
    let mut dm = BTreeMap::new();
    for n in 1..=top as usize {
        let mut m = vec![vec![0i64; basis[n].len()]; basis[n - 1].len()];
        for (j, &(p, q)) in basis[n].iter().enumerate() { let sign = if p % 2 == 0 { 1 } else { -1 };
            for (tgt, a) in [((p - 1, q), *dh.get(&(p, q)).unwrap_or(&0)), ((p, q - 1), sign * *dv.get(&(p, q)).unwrap_or(&0))] {
                if let Some(i) = basis[n - 1].iter().position(|&b| b == tgt) { m[i][j] += a; }
            }
        }
        dm.insert(n, m);
    } (basis.iter().map(|b| b.len()).collect(), dm)
}

fn elems(mods: &[i64]) -> Vec<Vec<i64>> {
    let mut out = vec![vec![]];
    for &k in mods { out = out.iter().flat_map(|x| (0..k).map(move |v| { let mut y = x.clone(); y.push(v); y })).collect(); }
    out
}
fn app(m: &Mat, x: &[i64], mods: &[i64]) -> Vec<i64> {
    m.iter().zip(mods).map(|(r, &k)| r.iter().zip(x).map(|(a, b)| a * b).sum::<i64>().rem_euclid(k)).collect()
}
// Order of ker(B: mid -> tgt) / im(A: src -> mid); each group a product of Z/k.
fn finite_h(src: &[i64], mid: &[i64], tgt: &[i64], a: &Mat, b: &Mat) -> i64 {
    let ker = elems(mid).iter().filter(|x| app(b, x, tgt).iter().all(|&v| v == 0)).count();
    let img: HashSet<Vec<i64>> = elems(src).iter().map(|x| app(a, x, mid)).collect();
    (ker / img.len()) as i64
}

fn cells_of(v: &[((i64, i64), i64)]) -> Cells { v.iter().cloned().collect() }
fn square(m: i64, n: i64) -> (Cells, Cells, Cells) {
    (cells_of(&[((0, 0), 1), ((1, 0), 1), ((0, 1), 1), ((1, 1), 1)]), cells_of(&[((1, 0), m), ((1, 1), m)]), cells_of(&[((0, 1), n), ((1, 1), n)]))
}
fn tot_h(t: (Cells, Cells, Cells)) -> Vec<String> { let (c, d) = total(&t.0, &t.1, &t.2); homology(&c, &d) }
fn one(n: i64) -> BTreeMap<usize, Mat> { BTreeMap::from([(1, vec![vec![n]])]) }
fn pages(dh: &Cells, dv: &Cells) -> (Vec<Vec<String>>, Vec<Vec<String>>, (i64, i64), (i64, i64)) { // read off the square
    let (col, row, e) = ((0..2).map(|p| homology(&[1, 1], &one(dv[&(p, 1)]))).collect(), (0..2).map(|q| homology(&[1, 1], &one(dh[&(1, q)]))).collect(), vec![vec![]]);
    let e2c = (finite_h(&[dv[&(1, 1)]], &[dv[&(0, 1)]], &[], &vec![vec![dh[&(1, 0)]]], &vec![]), finite_h(&[], &[dv[&(1, 1)]], &[dv[&(0, 1)]], &e, &vec![vec![dh[&(1, 0)]]]));
    let e2r = (finite_h(&[dh[&(1, 1)]], &[dh[&(1, 0)]], &[], &vec![vec![dv[&(0, 1)]]], &vec![]), finite_h(&[], &[dh[&(1, 1)]], &[dh[&(1, 0)]], &e, &vec![vec![dv[&(0, 1)]]]));
    (col, row, e2c, e2r) // E2 orders: columns-first (0,0), (1,0); rows-first (0,0), (0,1)
}
fn kernel(k: i64, a: i64) -> Vec<i64> { (0..k).filter(|x| a * x % k == 0).collect() } // of times a on Z/k
fn image(k: i64, a: i64) -> Vec<i64> { (0..k).map(|x| a * x % k).collect::<std::collections::BTreeSet<_>>().into_iter().collect() }
fn sl(v: &[String]) -> String { format!("[{}]", v.iter().map(|s| format!("'{}'", s)).collect::<Vec<_>>().join(", ")) }

fn rank2(m0: &Vec<Vec<u8>>) -> usize {
    let (mut m, mut r) = (m0.clone(), 0);
    for j in 0..m.first().map_or(0, |x| x.len()) {
        let piv = match (r..m.len()).find(|&i| m[i][j] == 1) { Some(p) => p, None => continue };
        m.swap(r, piv); let pr = m[r].clone();
        for i in 0..m.len() { if i != r && m[i][j] == 1 { for c in 0..pr.len() { m[i][c] ^= pr[c]; } } }
        r += 1;
    }
    r
}
fn d_house(t: usize, h: bool) -> Vec<Vec<u8>> { // Tot_t: R at (p, t - p), basis 1, x; x sends 1 to x and x to 0
    let mut m = vec![vec![0u8; 2 * t + 2]; 2 * t]; // horizontal to (p-1, t-p) unless h is off, vertical to (p, t-p-1)
    for p in 0..=t { for s in [p as i64 - 1, p as i64] { if (h || s == p as i64) && s >= 0 && (s as usize) < t { m[2 * s as usize + 1][2 * p] ^= 1; } } } m
}
fn main() {
    let (m, n) = (4i64, 6i64);
    let (cells, dh, dv) = square(m, n); let (c, d) = total(&cells, &dh, &dv);
    let (h, g) = (homology(&c, &d), gcd(m, n));
    println!("example: M = Z/{m} resolved by Z --{m}--> Z, N = Z/{n} resolved by Z --{n}--> Z");
    println!("total complex ranks in degrees 0, 1, 2: {:?}; basis of degree 1: e(0,1), e(1,0)", c);
    println!("total d1 = {:?}, total d2 = {:?}, d1 d2 = {}", d[&1], d[&2], d[&1][0][0] * d[&2][0][0] + d[&1][0][1] * d[&2][1][0]);
    println!("road 1, total complex by Smith form: H0 = {}, H1 = {}, H2 = {}", h[0], h[1], h[2]);
    println!("H1 class: kernel of d1 spanned by ({}, {}); d2 is {} times it", m / g, -n / g, g);
    let (col, row, e2c, e2r) = pages(&dh, &dv);
    println!("road 2, column-first E1: column 0 rows 0, 1 = {}; column 1 rows 0, 1 = {}", sl(&col[0]), sl(&col[1]));
    println!("road 2, column-first E2 from Z/{n} --{m}--> Z/{n}: kernel {:?}, image {:?}: (0,0) order {}, (1,0) order {}", kernel(n, m), image(n, m), e2c.0, e2c.1);
    println!("road 3, row-first E1: row 0 columns 0, 1 = {}; row 1 columns 0, 1 = {}", sl(&row[0]), sl(&row[1]));
    println!("road 3, row-first E2 from Z/{m} --{n}--> Z/{m}: kernel {:?}, image {:?}: (0,0) order {}, (0,1) order {}", kernel(m, n), image(m, n), e2r.0, e2r.1);
    println!("road 4, gcd({m}, {n}) = {g}");
    assert!(h[..3] == [if g == 1 { "0".to_string() } else { format!("Z/{g}") }, if g == 1 { "0".to_string() } else { format!("Z/{g}") }, "0".to_string()]);
    assert!(e2c == (g, g) && e2r == (g, g) && col[0] == ["Z/6", "0"] && row[0] == ["Z/4", "0"]);
    let mut agree = 0;
    for a in 1..13 { for b in 1..13 {
        let gg = gcd(a, b); let want = if gg == 1 { "0".to_string() } else { format!("Z/{gg}") };
        let (hh, p) = (tot_h(square(a, b)), { let s = square(a, b); pages(&s.1, &s.2) });
        if hh[..2] == [want.clone(), want] && p.2 == (gg, gg) && p.3 == (gg, gg) { agree += 1; }
    } }
    println!("sweep m, n = 1..12: total, column-first and row-first agree with Z/gcd in {agree} of 144");
    assert!(agree == 144);
    for (a, b) in [(4, 9), (6, 6), (12, 18)] { println!("try: Z/{a}, Z/{b}: H0, H1 = {}", sl(&tot_h(square(a, b))[..2])); }
    // what breaks 1: a double complex whose diagonal 1 holds two E-infinity entries
    let k = 2i64;
    let ext = (cells_of(&[((0, 1), 1), ((0, 2), 1), ((1, 0), 1), ((1, 1), 1)]), cells_of(&[((1, 1), 1)]), cells_of(&[((0, 2), k), ((1, 1), k)]));
    let (ek, he) = (homology(&[1, 1], &one(k)), tot_h(ext)); // each column is Z --k--> Z
    println!("extension: E-infinity (0,1) = {}, (1,0) = {}; total H1 = {}", ek[0], ek[0], he[1]);
    assert!(he[1] == format!("Z/{}", k * k) && ek[0] == format!("Z/{k}"));
    // what breaks 2: resolve Z/4 by Z/3 --4--> Z/12 (not free), tensor with Z --6--> Z
    let row0 = finite_h(&[], &[3], &[6], &vec![vec![]], &vec![vec![4]]);
    let tot1 = finite_h(&[3], &[3, 12], &[12], &vec![vec![-6], vec![4]], &vec![vec![4, 6]]);
    println!("non-free: row 0 alone reads Tor1 order {row0}; total H1 order {tot1}");
    assert!(row0 == 1 && tot1 == 2);
    // what breaks 3 and 4: no sign on dv (cancel it); stopping at E1
    let (_, dn) = total(&cells, &cells_of(&[((1, 0), m), ((1, 1), m)]), &cells_of(&[((0, 1), n), ((1, 1), -n)]));
    let dd = dn[&1][0][0] * dn[&2][0][0] + dn[&1][0][1] * dn[&2][1][0];
    println!("no sign: d1 d2 = {dd}; stop at E1: H0 read as {}, H1 read as {}", col[0][0], col[1][0]);
    assert!(dd == 2 * m * n && col[0][0] != h[0]);
    // what breaks 5: a staircase where d2 is not zero; stopping at E2
    let (sh, sv) = (cells_of(&[((2, 0), 1), ((1, 1), 1)]), cells_of(&[((1, 1), 1)]));
    let hs = tot_h((cells_of(&[((2, 0), 1), ((1, 0), 1), ((1, 1), 1), ((0, 1), 1)]), sh.clone(), sv.clone()));
    let z = fdiv(sh[&(2, 0)], sv[&(1, 1)]); // lift: d(e(2,0) + z e(1,1)) has no (1,0) part
    println!("staircase: E1 column 1 = {}, so E2 holds Z at (2,0) and (0,1)", sl(&homology(&[1, 1], &one(sv[&(1, 1)]))));
    println!("staircase: zig-zag d2 from (2,0) to (0,1) = {}; total H0, H1, H2 = {}", sh[&(1, 1)] * z, sl(&hs));
    assert!(hs == ["0", "0", "0"]); assert!((sh[&(1, 1)] * z).abs() == 1);
    // house example: R = F2[x]/(x^2), M = N = F2, each resolved by ... R --x--> R --x--> R
    let dims: Vec<usize> = (0..6).map(|t| 2 * (t + 1) - rank2(&d_house(t, true)) - rank2(&d_house(t + 1, true))).collect();
    let e1: Vec<usize> = (0..6).map(|t| 2 * (t + 1) - rank2(&d_house(t, false)) - rank2(&d_house(t + 1, false))).collect(); // columns only
    let dd0 = (2..7).all(|t| { let (a, b) = (d_house(t - 1, true), d_house(t, true)); a.iter().all(|r| (0..b[0].len()).all(|j| r.iter().zip(&b).map(|(x, row)| x * row[j]).sum::<u8>() % 2 == 0)) });
    println!("house example over F2[x]/(x^2): page 1 (columns only), dimensions on diagonals 0..5 = {:?}", e1);
    println!("house example: total H0..H5 dimensions over F2 = {:?}; d o d = 0 mod 2: {}", dims, if dd0 { "yes" } else { "no" });
    assert!(dims == vec![1; 6] && e1 == dims && dd0);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
example: M = Z/4 resolved by Z --4--> Z, N = Z/6 resolved by Z --6--> Z
total complex ranks in degrees 0, 1, 2: [1, 2, 1]; basis of degree 1: e(0,1), e(1,0)
total d1 = [[6, 4]], total d2 = [[4], [-6]], d1 d2 = 0
road 1, total complex by Smith form: H0 = Z/2, H1 = Z/2, H2 = 0
H1 class: kernel of d1 spanned by (2, -3); d2 is 2 times it
road 2, column-first E1: column 0 rows 0, 1 = ['Z/6', '0']; column 1 rows 0, 1 = ['Z/6', '0']
road 2, column-first E2 from Z/6 --4--> Z/6: kernel [0, 3], image [0, 2, 4]: (0,0) order 2, (1,0) order 2
road 3, row-first E1: row 0 columns 0, 1 = ['Z/4', '0']; row 1 columns 0, 1 = ['Z/4', '0']
road 3, row-first E2 from Z/4 --6--> Z/4: kernel [0, 2], image [0, 2]: (0,0) order 2, (0,1) order 2
road 4, gcd(4, 6) = 2
sweep m, n = 1..12: total, column-first and row-first agree with Z/gcd in 144 of 144
try: Z/4, Z/9: H0, H1 = ['0', '0']
try: Z/6, Z/6: H0, H1 = ['Z/6', 'Z/6']
try: Z/12, Z/18: H0, H1 = ['Z/6', 'Z/6']
extension: E-infinity (0,1) = Z/2, (1,0) = Z/2; total H1 = Z/4
non-free: row 0 alone reads Tor1 order 1; total H1 order 2
no sign: d1 d2 = 48; stop at E1: H0 read as Z/6, H1 read as Z/6
staircase: E1 column 1 = ['0', '0'], so E2 holds Z at (2,0) and (0,1)
staircase: zig-zag d2 from (2,0) to (0,1) = 1; total H0, H1, H2 = ['0', '0', '0']
house example over F2[x]/(x^2): page 1 (columns only), dimensions on diagonals 0..5 = [1, 1, 1, 1, 1, 1]
house example: total H0..H5 dimensions over F2 = [1, 1, 1, 1, 1, 1]; d o d = 0 mod 2: yes
ALL CHECKS PASS
```

### Lean

Lean proves Step 6 for projective resolutions over any commutative ring, and the worked numbers for $`\mathbb{Z}/4`$ and $`\mathbb{Z}/6`$.

- Take free (or projective) resolutions P of M and Q of N. Then $`H_k(P \otimes N) \cong H_k(M \otimes Q)`$ for every k, so Tor is balanced.
- Take the same P and Q. Then $`H_k(\mathrm{Tot}(P \otimes Q)) \cong H_k(P \otimes N)`$ for every k, as the columns-first collapse says.
- Keep the sign $`(-1)^p`$ in the total complex. Then $`d_1 d_2 = 6 \cdot 4 + 4 \cdot (-6) = 0`$.
- Drop the sign. Then $`d_1 d_2 = 6 \cdot 4 + 4 \cdot 6 = 48`$.
- Take the degree-1 class $`2e(0,1) - 3e(1,0)`$. Then $`d_1`$ sends it to $`6 \cdot 2 + 4 \cdot (-3) = 0`$. Also $`d_2 e(1,1) = (4, -6)`$ is twice it.
- Take times 4 on $`\mathbb{Z}/6`$. Then its kernel is $`\{0, 3\}`$ and its image is $`\{0, 2, 4\}`$.
- Take times 6 on $`\mathbb{Z}/4`$. Then its kernel and its image are both $`\{0, 2\}`$.
- Take the moduli 4 and 6. Then $`\gcd(4, 6) = 2`$.

General pages, convergence, the extension and staircase examples, the 144 pairs and the house example are left to the Python and Rust checks.

```lean
-- The spectral sequence of a double complex: for projective resolutions P of M and Q of N, the total complex of P ⊗ Q has the homology of P ⊗ N, so Tor computed by resolving M equals Tor computed by resolving N.
import Mathlib.Algebra.Category.ModuleCat.Abelian
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Basic
import Mathlib.Algebra.Homology.Monoidal
import Mathlib.CategoryTheory.Preadditive.Projective.Resolution
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Homology.Refinements
import Mathlib.Algebra.Homology.BifunctorFlip
import Mathlib.RingTheory.Flat.CategoryTheory
import Mathlib.Algebra.Category.ModuleCat.Projective
import Mathlib.CategoryTheory.Abelian.Refinements

open CategoryTheory MonoidalCategory

universe u

variable {R : Type u} [CommRing R]

section Staircase

open Limits HomologicalComplex
variable {C : Type*} [Category C] [Abelian C] (F : C ⥤ C ⥤ C)
  [F.PreservesZeroMorphisms] [∀ X, (F.obj X).PreservesZeroMorphisms]
  (K₁ K₂ : ChainComplex C ℕ) [HasMapBifunctor K₁ K₂ F (ComplexShape.down ℕ)]

noncomputable def ssPr (i j n : ℕ) :
    (mapBifunctor K₁ K₂ F (ComplexShape.down ℕ)).X n ⟶ (F.obj (K₁.X i)).obj (K₂.X j) :=
  mapBifunctorDesc (K₁ := K₁) (K₂ := K₂) (F := F) (c := ComplexShape.down ℕ) (j := n)
    (fun i' j' _ => if hh : i' = i ∧ j' = j then eqToHom (by rw [hh.1, hh.2]) else 0)

@[reassoc]
lemma ss_ι_pr_self (i j n : ℕ) (h : i + j = n) :
    ιMapBifunctor K₁ K₂ F (ComplexShape.down ℕ) i j n h ≫ ssPr F K₁ K₂ i j n = 𝟙 _ := by
  simp [ssPr]

lemma ss_ι_pr_ne (i j i' j' n : ℕ) (h : i + j = n) (hne : i ≠ i') :
    ιMapBifunctor K₁ K₂ F (ComplexShape.down ℕ) i j n h ≫ ssPr F K₁ K₂ i' j' n = 0 := by
  simp [ssPr, hne]

lemma ss_ι_pr_ne' (i j i' j' n : ℕ) (h : i + j = n) (hne : j ≠ j') :
    ιMapBifunctor K₁ K₂ F (ComplexShape.down ℕ) i j n h ≫ ssPr F K₁ K₂ i' j' n = 0 := by
  simp [ssPr, hne]

lemma ss_ext (n : ℕ) {A : C} (f g : A ⟶ (mapBifunctor K₁ K₂ F (ComplexShape.down ℕ)).X n)
    (H : ∀ i j, i + j = n → f ≫ ssPr F K₁ K₂ i j n = g ≫ ssPr F K₁ K₂ i j n) : f = g := by
  have key : 𝟙 _ = ∑ i ∈ Finset.range (n + 1), ssPr F K₁ K₂ i (n - i) n ≫
      ιMapBifunctorOrZero K₁ K₂ F (ComplexShape.down ℕ) i (n - i) n := by
    ext a b h
    rw [Preadditive.comp_sum, Finset.sum_eq_single a]
    · have e : b = n - a := by
        change a + b = n at h
        omega
      subst e
      rw [ιMapBifunctorOrZero_eq _ _ _ _ _ _ _ h, reassoc_of% (ss_ι_pr_self F K₁ K₂ a (n - a) n h)]
      simp
    · intro i _ hi
      rw [reassoc_of% (ss_ι_pr_ne F K₁ K₂ a b i (n - i) n h (Ne.symm hi)), zero_comp]
    · intro ha
      exfalso
      change a + b = n at h
      simp at ha
      omega
  rw [← Category.comp_id f, ← Category.comp_id g, key, Preadditive.comp_sum, Preadditive.comp_sum]
  refine Finset.sum_congr rfl (fun i hi => ?_)
  simp at hi
  rw [← Category.assoc, ← Category.assoc, H i (n - i) (by omega)]


lemma ss_d₁_pr_ne (i j n a b : ℕ) (hne : i ≠ a + 1) :
    mapBifunctor.d₁ K₁ K₂ F (ComplexShape.down ℕ) i j n ≫ ssPr F K₁ K₂ a b n = 0 := by
  rcases i with _ | i
  · rw [mapBifunctor.d₁_eq_zero _ _ _ _ _ _ _ (by simp), zero_comp]
  · rw [mapBifunctor.d₁_eq' _ _ _ _ (i₁' := i) (by simp), Linear.units_smul_comp, Category.assoc]
    by_cases hh : ComplexShape.π (ComplexShape.down ℕ) (ComplexShape.down ℕ) (ComplexShape.down ℕ) (i, j) = n
    · rw [ιMapBifunctorOrZero_eq _ _ _ _ _ _ _ hh, ss_ι_pr_ne _ _ _ _ _ _ _ _ _ (by omega),
        comp_zero, smul_zero]
    · rw [ιMapBifunctorOrZero_eq_zero _ _ _ _ _ _ _ hh, zero_comp, comp_zero, smul_zero]

lemma ss_d₂_pr_ne (i j n a b : ℕ) (hne : i ≠ a) :
    mapBifunctor.d₂ K₁ K₂ F (ComplexShape.down ℕ) i j n ≫ ssPr F K₁ K₂ a b n = 0 := by
  rcases j with _ | j
  · rw [mapBifunctor.d₂_eq_zero _ _ _ _ _ _ _ (by simp), zero_comp]
  · rw [mapBifunctor.d₂_eq' _ _ _ _ _ (i₂' := j) (by simp), Linear.units_smul_comp, Category.assoc]
    by_cases hh : ComplexShape.π (ComplexShape.down ℕ) (ComplexShape.down ℕ) (ComplexShape.down ℕ) (i, j) = n
    · rw [ιMapBifunctorOrZero_eq _ _ _ _ _ _ _ hh, ss_ι_pr_ne _ _ _ _ _ _ _ _ _ hne,
        comp_zero, smul_zero]
    · rw [ιMapBifunctorOrZero_eq_zero _ _ _ _ _ _ _ hh, zero_comp, comp_zero, smul_zero]

lemma ss_d₁_pr_self (a b : ℕ) :
    mapBifunctor.d₁ K₁ K₂ F (ComplexShape.down ℕ) (a + 1) b (a + b) ≫ ssPr F K₁ K₂ a b (a + b) =
      (F.map (K₁.d (a + 1) a)).app (K₂.X b) := by
  rw [mapBifunctor.d₁_eq K₁ K₂ F _ (i₁' := a) (by simp) b (a + b) rfl, Linear.units_smul_comp,
    Category.assoc, ss_ι_pr_self]
  simp

lemma ss_d₂_pr_self (a b : ℕ) :
    mapBifunctor.d₂ K₁ K₂ F (ComplexShape.down ℕ) a (b + 1) (a + b) ≫ ssPr F K₁ K₂ a b (a + b) =
      (ComplexShape.ε₂ (ComplexShape.down ℕ) (ComplexShape.down ℕ) (ComplexShape.down ℕ) (a, b + 1)) •
        (F.obj (K₁.X a)).map (K₂.d (b + 1) b) := by
  rw [mapBifunctor.d₂_eq K₁ K₂ F _ a (i₂' := b) (by simp) (a + b) rfl, Linear.units_smul_comp,
    Category.assoc, ss_ι_pr_self, Category.comp_id]

lemma ss_d_pr (a b : ℕ) :
    (mapBifunctor K₁ K₂ F (ComplexShape.down ℕ)).d (a + b + 1) (a + b) ≫ ssPr F K₁ K₂ a b (a + b) =
      ssPr F K₁ K₂ (a + 1) b (a + b + 1) ≫ (F.map (K₁.d (a + 1) a)).app (K₂.X b) +
      (ComplexShape.ε₂ (ComplexShape.down ℕ) (ComplexShape.down ℕ) (ComplexShape.down ℕ) (a, b + 1)) •
        (ssPr F K₁ K₂ a (b + 1) (a + b + 1) ≫ (F.obj (K₁.X a)).map (K₂.d (b + 1) b)) := by
  ext i j h
  change i + j = a + b + 1 at h
  simp only [mapBifunctor.d_eq, Preadditive.add_comp, Preadditive.comp_add, mapBifunctor.ι_D₁_assoc,
    mapBifunctor.ι_D₂_assoc, Linear.comp_units_smul]
  obtain ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨h1, h2⟩ :
      (i = a + 1 ∧ j = b) ∨ (i = a ∧ j = b + 1) ∨ (i ≠ a + 1 ∧ i ≠ a) := by omega
  · rw [ss_d₁_pr_self, ss_d₂_pr_ne _ _ _ _ _ _ _ _ (by omega), reassoc_of% (ss_ι_pr_self F K₁ K₂),
      reassoc_of% (ss_ι_pr_ne F K₁ K₂ _ _ _ _ _ _ (by omega)), zero_comp, smul_zero]
  · rw [ss_d₂_pr_self, ss_d₁_pr_ne _ _ _ _ _ _ _ _ (by omega), reassoc_of% (ss_ι_pr_self F K₁ K₂),
      reassoc_of% (ss_ι_pr_ne F K₁ K₂ _ _ _ _ _ _ (by omega)), zero_comp]
  · rw [ss_d₂_pr_ne _ _ _ _ _ _ _ _ h2, ss_d₁_pr_ne _ _ _ _ _ _ _ _ (by omega),
      reassoc_of% (ss_ι_pr_ne F K₁ K₂ _ _ _ _ _ _ h1),
      reassoc_of% (ss_ι_pr_ne F K₁ K₂ _ _ _ _ _ _ h2)]
    simp

lemma ss_d_pr' (a b n : ℕ) (h : a + b = n) :
    (mapBifunctor K₁ K₂ F (ComplexShape.down ℕ)).d (n + 1) n ≫ ssPr F K₁ K₂ a b n =
      ssPr F K₁ K₂ (a + 1) b (n + 1) ≫ (F.map (K₁.d (a + 1) a)).app (K₂.X b) +
      (ComplexShape.ε₂ (ComplexShape.down ℕ) (ComplexShape.down ℕ) (ComplexShape.down ℕ) (a, b + 1)) •
        (ssPr F K₁ K₂ a (b + 1) (n + 1) ≫ (F.obj (K₁.X a)).map (K₂.d (b + 1) b)) := by
  subst h
  exact ss_d_pr F K₁ K₂ a b

variable {K₁ K₂} {Y : C} (ε : K₂.X 0 ⟶ Y)

lemma ss_stair
    (hcol : ∀ (i j : ℕ) ⦃A : C⦄ (x : A ⟶ (F.obj (K₁.X i)).obj (K₂.X (j + 1))),
      x ≫ (F.obj (K₁.X i)).map (K₂.d (j + 1) j) = 0 →
      ∃ (A' : C) (π : A' ⟶ A) (_ : Epi π) (y : A' ⟶ (F.obj (K₁.X i)).obj (K₂.X (j + 2))),
        π ≫ x = y ≫ (F.obj (K₁.X i)).map (K₂.d (j + 2) (j + 1)))
    (haug : ∀ (i : ℕ) ⦃A : C⦄ (x : A ⟶ (F.obj (K₁.X i)).obj (K₂.X 0)),
      x ≫ (F.obj (K₁.X i)).map ε = 0 →
      ∃ (A' : C) (π : A' ⟶ A) (_ : Epi π) (y : A' ⟶ (F.obj (K₁.X i)).obj (K₂.X 1)),
        π ≫ x = y ≫ (F.obj (K₁.X i)).map (K₂.d 1 0)) :
    ∀ (r n : ℕ) ⦃A : C⦄ (x : A ⟶ (mapBifunctor K₁ K₂ F (ComplexShape.down ℕ)).X n),
      x ≫ (mapBifunctor K₁ K₂ F (ComplexShape.down ℕ)).d n (n - 1) = 0 →
      (∀ i j, i + j = n → r ≤ i → x ≫ ssPr F K₁ K₂ i j n = 0) →
      x ≫ ssPr F K₁ K₂ n 0 n ≫ (F.obj (K₁.X n)).map ε = 0 →
      ∃ (A' : C) (π : A' ⟶ A) (_ : Epi π)
        (z : A' ⟶ (mapBifunctor K₁ K₂ F (ComplexShape.down ℕ)).X (n + 1)),
        π ≫ x = z ≫ (mapBifunctor K₁ K₂ F (ComplexShape.down ℕ)).d (n + 1) n ∧
        z ≫ ssPr F K₁ K₂ (n + 1) 0 (n + 1) = 0 := by
  intro r
  induction r with
  | zero =>
    intro n A x _ hx _
    have : x = 0 := ss_ext F K₁ K₂ n x 0 (fun i j h => by rw [hx i j h (Nat.zero_le _), zero_comp])
    subst this
    exact ⟨A, 𝟙 A, inferInstance, 0, by simp, by simp⟩
  | succ r ih =>
    intro n A x hcyc hx htop
    by_cases hrn : n < r
    · exact ih n x hcyc (fun i j h hi => hx i j h (by omega)) htop
    obtain ⟨j, rfl⟩ : ∃ j, n = r + j := ⟨n - r, by omega⟩
    obtain ⟨A₁, π₁, hπ₁, y, hy⟩ : ∃ (A₁ : C) (π₁ : A₁ ⟶ A) (_ : Epi π₁)
        (y : A₁ ⟶ (F.obj (K₁.X r)).obj (K₂.X (j + 1))),
        π₁ ≫ x ≫ ssPr F K₁ K₂ r j (r + j) = y ≫ (F.obj (K₁.X r)).map (K₂.d (j + 1) j) := by
      rcases j with _ | j
      · exact haug r _ (by simpa using htop)
      · apply hcol r j
        have h1 := ss_d_pr F K₁ K₂ r j
        have h3 : x ≫ ssPr F K₁ K₂ (r + 1) j (r + j + 1) = 0 := hx (r + 1) j (by omega) le_rfl
        have h4 : x ≫ (mapBifunctor K₁ K₂ F (ComplexShape.down ℕ)).d (r + j + 1) (r + j) ≫
            ssPr F K₁ K₂ r j (r + j) = 0 := by
          have hcyc' : x ≫ (mapBifunctor K₁ K₂ F (ComplexShape.down ℕ)).d (r + j + 1) (r + j) = 0 :=
            hcyc
          rw [reassoc_of% hcyc', zero_comp]
        rw [h1, Preadditive.comp_add, reassoc_of% h3, zero_comp, zero_add,
          Linear.comp_units_smul, smul_eq_zero_iff_eq] at h4
        rw [Category.assoc]
        exact h4
    set s := ComplexShape.ε₂ (ComplexShape.down ℕ) (ComplexShape.down ℕ) (ComplexShape.down ℕ)
      (r, j + 1) with hs
    set z₀ := y ≫ ιMapBifunctor K₁ K₂ F (ComplexShape.down ℕ) r (j + 1) (r + j + 1) rfl with hz₀
    set x' := π₁ ≫ x - s⁻¹ • (z₀ ≫ (mapBifunctor K₁ K₂ F (ComplexShape.down ℕ)).d
      (r + j + 1) (r + j)) with hx'
    have hcomp : ∀ i b, i + b = r + j → r ≤ i → x' ≫ ssPr F K₁ K₂ i b (r + j) = 0 := by
      intro i b hib hri
      have e1 : z₀ ≫ ssPr F K₁ K₂ (i + 1) b (r + j + 1) = 0 := by
        rw [hz₀, Category.assoc, ss_ι_pr_ne F K₁ K₂ r (j + 1) (i + 1) b (r + j + 1) rfl (by omega),
          comp_zero]
      have e4 : z₀ ≫ (mapBifunctor K₁ K₂ F (ComplexShape.down ℕ)).d (r + j + 1) (r + j) ≫
          ssPr F K₁ K₂ i b (r + j) = (z₀ ≫ ssPr F K₁ K₂ (i + 1) b (r + j + 1)) ≫
            (F.map (K₁.d (i + 1) i)).app (K₂.X b) +
          (ComplexShape.ε₂ (ComplexShape.down ℕ) (ComplexShape.down ℕ) (ComplexShape.down ℕ)
            (i, b + 1)) • ((z₀ ≫ ssPr F K₁ K₂ i (b + 1) (r + j + 1)) ≫
              (F.obj (K₁.X i)).map (K₂.d (b + 1) b)) := by
        rw [ss_d_pr' F K₁ K₂ i b (r + j) hib, Preadditive.comp_add, Linear.comp_units_smul]
        simp only [Category.assoc]
      rw [hx', Preadditive.sub_comp, Linear.units_smul_comp, Category.assoc, Category.assoc, e4, e1,
        zero_comp, zero_add]
      by_cases hir : i = r
      · subst hir
        obtain rfl : b = j := by omega
        have e3 : z₀ ≫ ssPr F K₁ K₂ i (b + 1) (i + b + 1) = y := by
          rw [hz₀, Category.assoc, ss_ι_pr_self, Category.comp_id]
        rw [e3, ← hs, smul_smul, inv_mul_cancel, one_smul]
        rw [hy, sub_self]
      · have e2 : z₀ ≫ ssPr F K₁ K₂ i (b + 1) (r + j + 1) = 0 := by
          rw [hz₀, Category.assoc,
            ss_ι_pr_ne F K₁ K₂ r (j + 1) i (b + 1) (r + j + 1) rfl (Ne.symm hir), comp_zero]
        rw [e2, zero_comp, smul_zero, smul_zero, sub_zero, hx i b hib (by omega), comp_zero]
    have hcyc' : x' ≫ (mapBifunctor K₁ K₂ F (ComplexShape.down ℕ)).d (r + j) (r + j - 1) = 0 := by
      rw [hx', Preadditive.sub_comp, Category.assoc, hcyc, comp_zero, Linear.units_smul_comp,
        Category.assoc, HomologicalComplex.d_comp_d, comp_zero, smul_zero, sub_zero]
    obtain ⟨A₂, π₂, hπ₂, z', hz'1, hz'2⟩ := ih (r + j) x' hcyc' hcomp
      (by rw [reassoc_of% (hcomp (r + j) 0 rfl (by omega)), zero_comp])
    refine ⟨A₂, π₂ ≫ π₁, epi_comp _ _, z' + s⁻¹ • (π₂ ≫ z₀), ?_, ?_⟩
    · have : π₁ ≫ x = x' + s⁻¹ • (z₀ ≫ (mapBifunctor K₁ K₂ F (ComplexShape.down ℕ)).d
          (r + j + 1) (r + j)) := by rw [hx', sub_add_cancel]
      rw [Category.assoc, this, Preadditive.comp_add, hz'1, Linear.comp_units_smul]
      simp only [Preadditive.add_comp, Linear.units_smul_comp, Category.assoc]
    · rw [Preadditive.add_comp, hz'2, zero_add, Linear.units_smul_comp, hz₀, Category.assoc,
        Category.assoc, ss_ι_pr_ne' F K₁ K₂ r (j + 1) (r + j + 1) 0 (r + j + 1) rfl (by omega),
        comp_zero, comp_zero, smul_zero]

omit [∀ X, (F.obj X).PreservesZeroMorphisms] in
lemma ss_flip_map_zero (X Z : C) : (F.flip.obj Y).map (0 : X ⟶ Z) = 0 := by
  simp

instance ss_flip_pzm : (F.flip.obj Y).PreservesZeroMorphisms :=
  ⟨fun X Z => ss_flip_map_zero F X Z⟩

variable (K₁)

noncomputable def ssMap (hε : K₂.d 1 0 ≫ ε = 0) :
    mapBifunctor K₁ K₂ F (ComplexShape.down ℕ) ⟶
      ((F.flip.obj Y).mapHomologicalComplex (ComplexShape.down ℕ)).obj K₁ where
  f n := ssPr F K₁ K₂ n 0 n ≫ (F.obj (K₁.X n)).map ε
  comm' i j hij := by
    obtain rfl : i = j + 1 := by simpa using hij.symm
    dsimp
    rw [← Category.assoc _ (ssPr F K₁ K₂ j 0 j), ss_d_pr' F K₁ K₂ j 0 j (add_zero j)]
    simp only [zero_add, Preadditive.add_comp, Linear.units_smul_comp, Category.assoc,
      ← Functor.map_comp, hε, Functor.map_zero, comp_zero, smul_zero, add_zero, NatTrans.naturality]

lemma ssMap_f (hε : K₂.d 1 0 ≫ ε = 0) (n : ℕ) :
    (ssMap F K₁ ε hε).f n = ssPr F K₁ K₂ n 0 n ≫ (F.obj (K₁.X n)).map ε := rfl

lemma ss_next_down (k : ℕ) : (ComplexShape.down ℕ).next k = k - 1 := by
  cases k with
  | zero => simp
  | succ k => simp

lemma ss_quasiIsoAt (hε : K₂.d 1 0 ≫ ε = 0)
    (hcol : ∀ (i j : ℕ) ⦃A : C⦄ (x : A ⟶ (F.obj (K₁.X i)).obj (K₂.X (j + 1))),
      x ≫ (F.obj (K₁.X i)).map (K₂.d (j + 1) j) = 0 →
      ∃ (A' : C) (π : A' ⟶ A) (_ : Epi π) (y : A' ⟶ (F.obj (K₁.X i)).obj (K₂.X (j + 2))),
        π ≫ x = y ≫ (F.obj (K₁.X i)).map (K₂.d (j + 2) (j + 1)))
    (haug : ∀ (i : ℕ) ⦃A : C⦄ (x : A ⟶ (F.obj (K₁.X i)).obj (K₂.X 0)),
      x ≫ (F.obj (K₁.X i)).map ε = 0 →
      ∃ (A' : C) (π : A' ⟶ A) (_ : Epi π) (y : A' ⟶ (F.obj (K₁.X i)).obj (K₂.X 1)),
        π ≫ x = y ≫ (F.obj (K₁.X i)).map (K₂.d 1 0))
    (hepi : ∀ i, Epi ((F.obj (K₁.X i)).map ε)) (k : ℕ) :
    QuasiIsoAt (ssMap F K₁ ε hε) k := by
  rw [quasiIsoAt_iff_isIso_homologyMap]
  have hmono : Mono (homologyMap (ssMap F K₁ ε hε) k) := by
    rw [mono_homologyMap_iff_up_to_refinements _ (k + 1) k (k - 1) (by simp) (ss_next_down k)]
    intro A x₂ hx₂ y₁ hxy
    obtain ⟨A₁, π₁, hπ₁, w, hw⟩ := surjective_up_to_refinements_of_epi
      ((F.obj (K₁.X (k + 1))).map ε) y₁
    set ι₀ := ιMapBifunctor K₁ K₂ F (ComplexShape.down ℕ) (k + 1) 0 (k + 1) rfl with hι₀
    set x' := π₁ ≫ x₂ - w ≫ ι₀ ≫ (mapBifunctor K₁ K₂ F (ComplexShape.down ℕ)).d (k + 1) k with hx'
    have hcyc : x' ≫ (mapBifunctor K₁ K₂ F (ComplexShape.down ℕ)).d k (k - 1) = 0 := by
      rw [hx', Preadditive.sub_comp, Category.assoc, hx₂, comp_zero, Category.assoc, Category.assoc,
        HomologicalComplex.d_comp_d, comp_zero, comp_zero, sub_zero]
    have hι₀f : ι₀ ≫ (ssMap F K₁ ε hε).f (k + 1) = (F.obj (K₁.X (k + 1))).map ε := by
      rw [ssMap_f, hι₀, ss_ι_pr_self_assoc]
    have htop : x' ≫ ssPr F K₁ K₂ k 0 k ≫ (F.obj (K₁.X k)).map ε = 0 := by
      rw [← ssMap_f F K₁ ε hε, hx', Preadditive.sub_comp, Category.assoc, hxy, Category.assoc,
        Category.assoc, ← (ssMap F K₁ ε hε).comm, reassoc_of% hι₀f, ← reassoc_of% hw, sub_self]
    obtain ⟨A₂, π₂, hπ₂, z, hz, -⟩ := ss_stair F ε hcol haug (k + 1) k x' hcyc
      (fun i j h hi => by omega) htop
    refine ⟨A₂, π₂ ≫ π₁, epi_comp _ _, z + π₂ ≫ w ≫ ι₀, ?_⟩
    have : π₁ ≫ x₂ = x' + w ≫ ι₀ ≫ (mapBifunctor K₁ K₂ F (ComplexShape.down ℕ)).d (k + 1) k := by
      rw [hx', sub_add_cancel]
    rw [Category.assoc, this, Preadditive.comp_add, hz, Preadditive.add_comp]
    simp only [Category.assoc]
  have hepi' : Epi (homologyMap (ssMap F K₁ ε hε) k) := by
    rw [epi_homologyMap_iff_up_to_refinements _ (k + 1) k (k - 1) (by simp) (ss_next_down k)]
    intro A y₂ hy₂
    obtain ⟨A₁, π₁, hπ₁, w, hw⟩ := surjective_up_to_refinements_of_epi
      ((F.obj (K₁.X k)).map ε) y₂
    set x₀ := w ≫ ιMapBifunctor K₁ K₂ F (ComplexShape.down ℕ) k 0 k rfl with hx₀
    have hx₀f : x₀ ≫ (ssMap F K₁ ε hε).f k = π₁ ≫ y₂ := by
      rw [ssMap_f, hx₀, Category.assoc, ss_ι_pr_self_assoc, hw]
    cases k with
    | zero =>
      refine ⟨A₁, π₁, hπ₁, x₀, ?_, 0, ?_⟩
      · rw [(mapBifunctor K₁ K₂ F (ComplexShape.down ℕ)).shape 0 (0 - 1) (by simp), comp_zero]
      · rw [zero_comp, add_zero, hx₀f]
    | succ m =>
      set u := x₀ ≫ (mapBifunctor K₁ K₂ F (ComplexShape.down ℕ)).d (m + 1) m with hu
      have hcyc : u ≫ (mapBifunctor K₁ K₂ F (ComplexShape.down ℕ)).d m (m - 1) = 0 := by
        rw [hu, Category.assoc, HomologicalComplex.d_comp_d, comp_zero]
      have htop : u ≫ ssPr F K₁ K₂ m 0 m ≫ (F.obj (K₁.X m)).map ε = 0 := by
        have hy₂' : y₂ ≫ (((F.flip.obj Y).mapHomologicalComplex (ComplexShape.down ℕ)).obj K₁).d
            (m + 1) m = 0 := hy₂
        rw [← ssMap_f F K₁ ε hε, hu, Category.assoc, ← (ssMap F K₁ ε hε).comm, reassoc_of% hx₀f,
          hy₂', comp_zero]
      obtain ⟨A₂, π₂, hπ₂, z, hz1, hz2⟩ := ss_stair F ε hcol haug (m + 1) m u hcyc
        (fun i j h hi => by omega) htop
      refine ⟨A₂, π₂ ≫ π₁, epi_comp _ _, π₂ ≫ x₀ - z, ?_, 0, ?_⟩
      · show (π₂ ≫ x₀ - z) ≫ (mapBifunctor K₁ K₂ F (ComplexShape.down ℕ)).d (m + 1) m = 0
        rw [Preadditive.sub_comp, Category.assoc, ← hu, hz1, sub_self]
      · rw [zero_comp, add_zero, Preadditive.sub_comp]
        simp only [Category.assoc]
        rw [hx₀f, ssMap_f, reassoc_of% hz2, zero_comp, sub_zero]
  exact isIso_of_mono_of_epi _

#print axioms ss_ι_pr_self
#print axioms ss_ι_pr_ne
#print axioms ss_ι_pr_ne'
#print axioms ss_ext
#print axioms ss_d₁_pr_ne
#print axioms ss_d₂_pr_ne
#print axioms ss_d₁_pr_self
#print axioms ss_d₂_pr_self
#print axioms ss_d_pr
#print axioms ss_d_pr'
#print axioms ss_stair
#print axioms ss_flip_map_zero
#print axioms ssMap_f
#print axioms ss_next_down
#print axioms ss_quasiIsoAt

end Staircase

@[instance_reducible]
def ssSymm : TotalComplexShapeSymmetry (ComplexShape.down ℕ) (ComplexShape.down ℕ)
    (ComplexShape.down ℕ) where
  symm p q := add_comm q p
  σ p q := (-1 : ℤˣ) ^ (p * q)
  σ_ε₁ := by
    rintro _ p rfl q
    simp only [ComplexShape.ε₁, ComplexShape.ε₂]
    dsimp
    rw [mul_one, add_mul, one_mul, pow_add, mul_comm]
  σ_ε₂ := by
    rintro p _ q rfl
    simp only [ComplexShape.ε₁, ComplexShape.ε₂]
    dsimp
    rw [one_mul, mul_add, mul_one, pow_add, mul_assoc, Int.units_mul_self, mul_one]

lemma ss_epi_whiskerLeft (X : ModuleCat.{u} R) {A B : ModuleCat.{u} R} (f : A ⟶ B) (hf : Epi f) :
    Epi (X ◁ f) := by
  rw [ModuleCat.epi_iff_surjective]
  change Function.Surjective (ModuleCat.Hom.hom (X ◁ f))
  rw [ModuleCat.hom_whiskerLeft]
  exact LinearMap.lTensor_surjective _ ((ModuleCat.epi_iff_surjective f).1 hf)

lemma ss_epi_whiskerRight (X : ModuleCat.{u} R) {A B : ModuleCat.{u} R} (f : A ⟶ B) (hf : Epi f) :
    Epi (f ▷ X) := by
  rw [ModuleCat.epi_iff_surjective]
  change Function.Surjective (ModuleCat.Hom.hom (f ▷ X))
  rw [ModuleCat.hom_whiskerRight]
  exact LinearMap.rTensor_surjective _ ((ModuleCat.epi_iff_surjective f).1 hf)

lemma ss_total_iso {M N : ModuleCat.{u} R}
    (P : ProjectiveResolution M) (Q : ProjectiveResolution N) (k : ℕ) :
    Nonempty
      ((HomologicalComplex.tensorObj P.complex Q.complex).homology k ≅
        (((tensorRight N).mapHomologicalComplex (ComplexShape.down ℕ)).obj P.complex).homology k) := by
  have hS : (ShortComplex.mk _ _ Q.complex_d_comp_π_f_zero).Exact :=
    ShortComplex.exact_of_g_is_cokernel _ Q.isColimitCokernelCofork
  have hπ : Epi (Q.π.f 0) := inferInstance
  have := ss_quasiIsoAt (curriedTensor (ModuleCat.{u} R)) P.complex (Y := N) (Q.π.f 0)
    Q.complex_d_comp_π_f_zero
    (fun i j A x hx => (Module.Flat.lTensor_shortComplex_exact (P.complex.X i) _
      (Q.exact_succ j)).exact_up_to_refinements x hx)
    (fun i A x hx => (Module.Flat.lTensor_shortComplex_exact (P.complex.X i) _
      hS).exact_up_to_refinements x hx)
    (fun i => ss_epi_whiskerLeft _ _ hπ) k
  exact ⟨isoOfQuasiIsoAt (ssMap (curriedTensor (ModuleCat.{u} R)) P.complex (Y := N) (Q.π.f 0)
    Q.complex_d_comp_π_f_zero) k⟩

#print axioms ss_epi_whiskerLeft
#print axioms ss_epi_whiskerRight
#print axioms ss_total_iso

/-- Tor is balanced: if `P` is a projective (for instance free) resolution of `M` and `Q` a
projective resolution of `N`, then for every degree `k` the homology of `P ⊗ N` (Tor by
resolving `M`) is isomorphic to the homology of `M ⊗ Q` (Tor by resolving `N`). -/
theorem tor_balanced {M N : ModuleCat.{u} R}
    (P : ProjectiveResolution M) (Q : ProjectiveResolution N) (k : ℕ) :
    Nonempty
      ((((tensorRight N).mapHomologicalComplex (ComplexShape.down ℕ)).obj P.complex).homology k ≅
        (((tensorLeft M).mapHomologicalComplex (ComplexShape.down ℕ)).obj Q.complex).homology k) := by
  let := ssSymm
  obtain ⟨e₁⟩ := ss_total_iso P Q k
  have hS : (ShortComplex.mk _ _ P.complex_d_comp_π_f_zero).Exact :=
    ShortComplex.exact_of_g_is_cokernel _ P.isColimitCokernelCofork
  have hπ : Epi (P.π.f 0) := inferInstance
  have := ss_quasiIsoAt (curriedTensor (ModuleCat.{u} R)).flip Q.complex (Y := M) (P.π.f 0)
    P.complex_d_comp_π_f_zero
    (fun i j A x hx => (Module.Flat.rTensor_shortComplex_exact (Q.complex.X i) _
      (P.exact_succ j)).exact_up_to_refinements x hx)
    (fun i A x hx => (Module.Flat.rTensor_shortComplex_exact (Q.complex.X i) _
      hS).exact_up_to_refinements x hx)
    (fun i => ss_epi_whiskerRight _ _ hπ) k
  exact ⟨e₁.symm ≪≫ HomologicalComplex.homologyMapIso
    (HomologicalComplex.mapBifunctorFlipIso P.complex Q.complex (curriedTensor _)
      (ComplexShape.down ℕ)).symm k ≪≫
    isoOfQuasiIsoAt (ssMap (curriedTensor (ModuleCat.{u} R)).flip Q.complex
      (Y := M) (P.π.f 0) P.complex_d_comp_π_f_zero) k⟩

/-- The columns-first spectral sequence of the double complex `P_p ⊗ Q_q` collapses: when `Q` is a
projective resolution of `N`, each column `P_p ⊗ Q` has homology `P_p ⊗ N` in row 0 only, so the
homology of the total complex `Tot(P ⊗ Q)` in degree `k` is the homology of `P ⊗ N` in degree `k`. -/
theorem homology_total_tensor_iso_homology_tensor_right {M N : ModuleCat.{u} R}
    (P : ProjectiveResolution M) (Q : ProjectiveResolution N) (k : ℕ) :
    Nonempty
      ((HomologicalComplex.tensorObj P.complex Q.complex).homology k ≅
        (((tensorRight N).mapHomologicalComplex (ComplexShape.down ℕ)).obj P.complex).homology k) := by
  exact ss_total_iso P Q k

/-! The card's worked numbers for `M = ℤ/4` (resolved by `ℤ --×4--> ℤ`) and
`N = ℤ/6` (resolved by `ℤ --×6--> ℤ`). -/

-- The total complex: `d₂ e(1,1) = (4, -6)`, `d₁ (a, b) = 6a + 4b`, and `d₁ d₂ = 0`.
example : (6 : ℤ) * 4 + 4 * (-6) = 0 := by norm_num

-- Without the sign `(-1)^p` the two paths add: `d₁ d₂ = 48`.
example : (6 : ℤ) * 4 + 4 * 6 = 48 := by norm_num

-- The degree-1 class `2 e(0,1) - 3 e(1,0)` is a cycle, and `d₂ e(1,1)` is twice it.
example : (6 : ℤ) * 2 + 4 * (-3) = 0 ∧ ((4 : ℤ), (-6 : ℤ)) = (2 * 2, 2 * (-3)) := by norm_num

-- Columns first: times 4 on `ℤ/6` has kernel {0, 3} and image {0, 2, 4}.
example : (Finset.univ.filter fun x : ZMod 6 => 4 * x = 0) = {0, 3} := by decide
example : Finset.univ.image (fun x : ZMod 6 => 4 * x) = {0, 2, 4} := by decide

-- Rows first: times 6 on `ℤ/4` has kernel {0, 2} and image {0, 2}.
example : (Finset.univ.filter fun x : ZMod 4 => 6 * x = 0) = {0, 2} := by decide
example : Finset.univ.image (fun x : ZMod 4 => 6 * x) = {0, 2} := by decide

-- The gcd rule: `gcd(4, 6) = 2`.
example : Nat.gcd 4 6 = 2 := by decide

#print axioms tor_balanced
#print axioms homology_total_tensor_iso_homology_tensor_right
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'ss_ι_pr_self' depends on axioms: [propext, Classical.choice, Quot.sound]
'ss_ι_pr_ne' depends on axioms: [propext, Classical.choice, Quot.sound]
'ss_ι_pr_ne'' depends on axioms: [propext, Classical.choice, Quot.sound]
'ss_ext' depends on axioms: [propext, Classical.choice, Quot.sound]
'ss_d₁_pr_ne' depends on axioms: [propext, Classical.choice, Quot.sound]
'ss_d₂_pr_ne' depends on axioms: [propext, Classical.choice, Quot.sound]
'ss_d₁_pr_self' depends on axioms: [propext, Classical.choice, Quot.sound]
'ss_d₂_pr_self' depends on axioms: [propext, Classical.choice, Quot.sound]
'ss_d_pr' depends on axioms: [propext, Classical.choice, Quot.sound]
'ss_d_pr'' depends on axioms: [propext, Classical.choice, Quot.sound]
'ss_stair' depends on axioms: [propext, Classical.choice, Quot.sound]
'ss_flip_map_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'ssMap_f' depends on axioms: [propext, Classical.choice, Quot.sound]
'ss_next_down' depends on axioms: [propext, Classical.choice, Quot.sound]
'ss_quasiIsoAt' depends on axioms: [propext, Classical.choice, Quot.sound]
'ss_epi_whiskerLeft' depends on axioms: [propext, Classical.choice, Quot.sound]
'ss_epi_whiskerRight' depends on axioms: [propext, Classical.choice, Quot.sound]
'ss_total_iso' depends on axioms: [propext, Classical.choice, Quot.sound]
'tor_balanced' depends on axioms: [propext, Classical.choice, Quot.sound]
'homology_total_tensor_iso_homology_tensor_right' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: set `m, n = 4, 9`. Every road ends at 0 or order 1: the counters share no factor. The run passes, since the asserts are written in $`\gcd(m, n)`$.
> - Guess first: set `m, n = 6, 6`. Every road gives $`\mathbb{Z}/6`$ twice. Now $`d^1`$ is times 6 on $`\mathbb{Z}/6`$, which is 0, so page 1 is already right, and the assert that page 1 is wrong stops the run.
> - Guess first: set `k = 3` in the extension example. The last page holds $`\mathbb{Z}/3`$ twice on diagonal 1, but the total $`H_1`$ is $`\mathbb{Z}/9`$.

---

## The usual mistake

> [!warning]
> **Reading a page as the answer.** A page holds layers, not the group, and it may not be the last page. The total homology is assembled from the last page's entries on one diagonal. Over the integers the assembly can be a non-split extension: two layers $`\mathbb{Z}/2`$ build $`\mathbb{Z}/4`$ in the extension example of Step 5, not $`\mathbb{Z}/2 \oplus \mathbb{Z}/2`$.
>
> Smaller traps:
> - **Stopping one page early.** Page 1 of the Tor square reads $`\mathbb{Z}/6`$, not $`\mathbb{Z}/2`$. Page 2 of the staircase reads two copies of $`\mathbb{Z}`$, not 0.
> - **Forgetting the sign.** Without $`(-1)^p`$ the flattened map squares to 48, not 0.
> - **Using the cohomology direction.** In homology $`d^r`$ moves left and up; in cohomology, right and down. Mixing them sends $`d^2`$ to the wrong spot.
> - **Resolutions that are not free.** With $`\mathbb{Z}/3 \xrightarrow{\times 4} \mathbb{Z}/12`$, row 0 gives $`\mathrm{Tor}_1`$ of order 1 instead of 2.

---

## Where you meet it in real life

- **Computer algebra.** To get the Betti numbers of an ideal (the sizes of its resolution's steps), software can resolve the field k by the Koszul complex, a ready-made free resolution of k, instead of resolving the ideal. Balance makes that legal; [Hilbert's syzygy theorem](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/06-hilbert-syzygy-theorem.md) uses it on the twisted cubic.
- **Product spaces.** The cellular chains of $`X \times Y`$ are the total complex of "chains of X times chains of Y". [Universal coefficients and Kunneth](../../17-Topology/05-Homology/11-universal-coefficients-and-kunneth.md) works this card's square as its building piece. Over a field, page 2 is $`H(X) \otimes H(Y)`$ and nothing moves: Künneth is a collapse at page 2.
- **Sheaf cohomology from a cover.** Why [Cech cohomology](../08-Sheaf%20Cohomology%20and%20Differentials/04-cech-cohomology-of-projective-space.md) agrees with [Sheaf cohomology](../08-Sheaf%20Cohomology%20and%20Differentials/05-sheaf-cohomology-as-a-derived-functor.md) on a good cover: a double complex, Čech one way and an injective resolution the other, whose two spectral sequences collapse.
- **Composing two derived functors.** [The Grothendieck spectral sequence](14-grothendieck-spectral-sequence-and-lyndon-hochschild-serre.md) is the spectral sequence of a double complex of resolutions inside resolutions.

> **Say it back**
> A double complex is a grid of modules with a map left and a map down, and the total complex flattens it along diagonals, with a sign that makes it a complex. Filtering by columns gives a spectral sequence: page 1 is the homology of each column, page 2 the homology of that along the rows, and later pages correct by zig-zag maps. On a first-quadrant grid the pages stop, and the last page holds the layers of the total homology, which may still need an extension problem solved. For two free resolutions, one direction is exact, so each spectral sequence collapses onto one line, and Tor by resolving M equals Tor by resolving N. For $`\mathbb{Z}/4`$ and $`\mathbb{Z}/6`$ both sides give $`\mathbb{Z}/2`$ in degrees 0 and 1.

---

## What this builds on

- [Derived functors](06-derived-functors-and-delta-functors.md): Tor as a derived functor of the tensor product, built from a resolution of one slot. This card shows the other slot gives the same thing.
- [Tor](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/04-free-resolutions-and-tor.md): free resolutions, the tensored chain, and $`\mathrm{Tor}_1(\mathbb{Z}/4, \mathbb{Z}/6) = \mathbb{Z}/2`$ from one side, with balance stated.
- [Complexes in an abelian category](05-complexes-chain-homotopy-and-mapping-cones.md): chain complexes, homology and chain maps, the parts a double complex is made of.
- [Spectral sequences in outline](../../17-Topology/07-Higher%20Homotopy%20and%20Mapping%20Spaces/04-spectral-sequences-and-eilenberg-maclane-spaces-in-outline.md): pages, differentials and convergence, met first for a fibration and in cohomology.
- [Universal coefficients and Kunneth](../../17-Topology/05-Homology/11-universal-coefficients-and-kunneth.md): Tor in topology, and the product of two chain complexes that this card reads as a double complex.

## Where this goes next

- [Derived categories](09-derived-categories.md): keep the whole complex instead of its homology, so that a total complex becomes a single object and balance becomes an isomorphism of objects.
- [Triangulated categories](10-triangulated-categories.md): the structure that long exact sequences and filtrations leave behind in a derived category.
- [Group homology and the Schur multiplier](13-group-homology-and-the-schur-multiplier.md): Tor over a group ring, where balance lets either the trivial module or the coefficients be resolved.
- [The Grothendieck spectral sequence](14-grothendieck-spectral-sequence-and-lyndon-hochschild-serre.md): a double complex built from resolutions of resolutions, whose page 2 composes two derived functors.

The last page fixes only the layers of the homology; when two layers share a diagonal, which extension the total complex chooses, and how to detect it without computing the total complex, is the question this card leaves open.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page, and every DOI was checked against Crossref.

- Weibel, Charles A. *An Introduction to Homological Algebra*. Cambridge University Press, 1994. [doi:10.1017/CBO9781139644136](https://doi.org/10.1017/CBO9781139644136). Chapter 5: the spectral sequence of a filtration, its convergence, and the two spectral sequences of a double complex; section 2.7: balancing Tor.
- McCleary, John. *A User's Guide to Spectral Sequences*, 2nd ed. Cambridge University Press, 2001. [doi:10.1017/CBO9780511626289](https://doi.org/10.1017/CBO9780511626289). Chapters 1 and 2: what convergence means, the extension problem, and the spectral sequences of a filtered complex and of a double complex.
- Bott, Raoul, and Loring W. Tu. *Differential Forms in Algebraic Topology*. Springer, 1982. [doi:10.1007/978-1-4757-3951-0](https://doi.org/10.1007/978-1-4757-3951-0). Section 14: the spectral sequence of a filtered complex, with the zig-zag description of $`d^r`$ used in Step 3.
- Rotman, Joseph J. *An Introduction to Homological Algebra*, 2nd ed. Springer, 2009. [doi:10.1007/b98977](https://doi.org/10.1007/b98977). The chapter on spectral sequences: bicomplexes and their two spectral sequences, in the language of modules.

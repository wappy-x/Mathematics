# Modules over a noncommutative ring: left and right are different, bimodules carry both, and a right module tensored with a left one gives an abelian group

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Noncommutative Rings](../README.md#s12) → Modules over a noncommutative ring

---

## General Overview

A workshop buys two parts, priced at 1 and 2 dollars. Write the prices as a row, $`w = (1, 2)`$. An order asks for 3 of the first part and 4 of the second: a column, $`v = (3, 4)`$. The bill is the row times the column, 1 × 3 + 2 × 4 = 11 dollars.

Now the parts come in kits. Kit 1 holds one part 1. Kit 2 holds one part 1 and one part 2. The packing list is the matrix A = `[[1, 1], [0, 1]]`, one column per kit. The workshop can bill an order of 3 kit 1 and 4 kit 2 in two ways:

- **Price the kits first.** The row times A gives kit prices, $`wA = (1, 3)`$, and $`(1, 3) \cdot (3, 4) = 15`$.
- **Unpack the kits first.** A times the column gives parts, $`Av = (7, 4)`$, and $`(1, 2) \cdot (7, 4) = 15`$.

The matrix acts on rows from the right and on columns from the left. Matrices do not commute, so that side is real information: a row run through A and then B = `[[1, 0], [1, 1]]` gives (4, 3), and through B and then A gives (3, 5). Yet the bill does not care where A sits. It may slide from the row to the column.

This card turns that slide into a construction. Pairing a row with a column so that every matrix may slide across the pairing gives the **tensor product over the matrix ring**. It comes out as the rational numbers $`\mathbb{Q}`$, and the pair (1, 2), (3, 4) lands on 11. Pairing a column with a row, where only numbers may slide, keeps the whole 2 by 2 table instead.

**Over a noncommutative ring a module is a left module or a right module, a bimodule carries a left action and a right action that do not interfere, and a right R-module tensored with a left R-module is the abelian group in which every ring element slides across the tensor sign; for an (S, R)-bimodule P, maps out of that tensor product are the same as R-linear maps into the S-linear maps out of P.**

**What kind of fact this is:** left module, right module, bimodule and the tensor product are definitions; the existence of the tensor product, the computations over $`M_2(\mathbb{Q})`$ and the Hom-tensor adjunction are theorems, proved on this card in Why it works and checked by exact arithmetic in the code. The field throughout is $`\mathbb{Q}`$.

### The picture: one matrix slides across the tensor sign

```mermaid
flowchart LR
    A["(1, 2) ⊗ (3, 4)<br/>a row paired with a column"] -->|"write the row as (1, 0) times A' = [1 2; 0 0]"| B["(1, 0) A' ⊗ (3, 4)"]
    B -->|"slide A' across the tensor sign"| C["(1, 0) ⊗ A'(3, 4) = (1, 0) ⊗ (11, 0)"]
    C -->|"pull out the number"| D["11 · (1, 0) ⊗ (1, 0)"]
    D -->|"read off with the dot product"| E["11"]
```

Every row-column pair collapses this way onto a multiple of one tensor, so the whole tensor product is one copy of $`\mathbb{Q}`$.

---

## The formula

Notation first, in words. A **ring** adds, subtracts and multiplies, with a 1 ([Rings](../../03-Algebra/09-Rings%20and%20Fields/01-rings.md)). It is **noncommutative** when $`ab`$ and $`ba`$ can differ.

- $`M_2(\mathbb{Q})`$ is the ring of 2 by 2 matrices with rational entries. $`E_{ij}`$ is the matrix with a 1 in row i, column j and 0 elsewhere.
- A **left R-module** M is a set that adds, with ring members multiplying from the left and $`(ab)m = a(bm)`$. This is the module of [Modules](../06-Schemes%20and%20Modern%20Language/05-modules-and-the-structure-theorem.md) with the side now fixed. Columns $`\mathbb{Q}^2`$ are a left $`M_2(\mathbb{Q})`$-module.
- A **right R-module** P multiplies from the right, with $`p(ab) = (pa)b`$. Rows are a right $`M_2(\mathbb{Q})`$-module.
- An **(S, R)-bimodule** P is a left S-module and a right R-module at once, and the two actions do not interfere:

```math
(s\,p)\,r = s\,(p\,r) \quad \text{for every } s \in S,\; p \in P,\; r \in R
```

**Read it aloud:** acting with s on the left and then r on the right gives the same as r first and s second.

Columns are an $`(M_2(\mathbb{Q}), \mathbb{Q})`$-bimodule: matrices on the left, numbers on the right, and $`(Av)c = A(vc)`$. Rows are a $`(\mathbb{Q}, M_2(\mathbb{Q}))`$-bimodule.

The **tensor product** $`P \otimes_R M`$ of a right R-module P and a left R-module M is all finite sums of symbols $`p \otimes m`$, added like an abelian group, subject to three rules: additive in p, additive in m, and the **balance** rule

```math
p\,r \otimes m = p \otimes r\,m
```

**Read it aloud:** a ring member next to the tensor sign may move from the right of p to the left of m.

A map $`\beta`$ from pairs (p, m) to an abelian group is **balanced** when it is additive in each slot and $`\beta(pr, m) = \beta(p, rm)`$. The **universal property** says each balanced map is $`p \otimes m \mapsto \beta(p, m)`$ for exactly one additive map out of $`P \otimes_R M`$. For rows and columns the dot product is balanced: $`(wA) \cdot v = w \cdot (Av)`$, 15 on both sides above.

The **Hom-tensor adjunction**: for an (S, R)-bimodule P, a left R-module M and a left S-module N,

```math
\mathrm{Hom}_S(P \otimes_R M,\; N) \;\cong\; \mathrm{Hom}_R\big(M,\; \mathrm{Hom}_S(P, N)\big), \qquad \varphi \mapsto \big(m \mapsto (p \mapsto \varphi(p \otimes m))\big)
```

**Read it aloud:** an S-linear map out of the tensor product is the same thing as an R-linear rule that turns each m into an S-linear map out of P.

Here $`\mathrm{Hom}_S(U, W)`$ is the set of S-linear maps from U to W: maps that keep sums and commute with the S-action. With P the rows, S = $`\mathbb{Q}`$, R = $`M_2(\mathbb{Q})`$, M the columns and N = $`\mathbb{Q}^3`$, both sides have dimension 3.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`R`$, $`S`$ | the rings acting on the right and on the left | $`R = M_2(\mathbb{Q})`$, $`S = \mathbb{Q}`$ | a bigger R means more balance rules, so a smaller tensor product |
| $`M_2(\mathbb{Q})`$, $`E_{ij}`$; $`T`$, $`D`$ | 2 by 2 rational matrices; the one with a single 1 at (i, j); the upper triangular ones and the diagonal ones (Step 6) | $`E_{11}`$, $`E_{12}`$, $`E_{21}`$, $`E_{22}`$ span it; T lacks $`E_{21}`$, D keeps only $`E_{11}`$ and $`E_{22}`$ | — |
| $`A`$, $`B`$, $`A'`$ | particular matrices | `[[1, 1], [0, 1]]`, `[[1, 0], [1, 1]]`, `[[1, 2], [0, 0]]` | — |
| $`w`$, $`v`$; $`e_1`$, $`e_2`$ | a row and a column; the unit vectors | (1, 2) and (3, 4); (1, 0) and (0, 1) | the bill $`w \cdot v`$ grows with each entry |
| $`P`$, $`M`$ | a right R-module, here also an (S, R)-bimodule; a left R-module | the rows; the columns | — |
| $`N`$ | a left S-module, the target of maps | $`\mathbb{Q}^n`$ for n = 1, 2, 3 | both sides of the adjunction grow to n |
| $`R^{\mathrm{op}}`$ | the opposite ring: same members, product taken in reverse order | $`M_2(\mathbb{Q})^{\mathrm{op}}`$, matched to $`M_2(\mathbb{Q})`$ by transposing | — |
| $`p \otimes m`$, $`P \otimes_R M`$ | a tensor of two members; all sums of them, balanced over R | $`(1, 2) \otimes (3, 4) = 11 \cdot (1, 0) \otimes (1, 0)`$ | — |
| $`\beta`$, $`X`$ | a balanced map; a 2 by 2 matrix, which gives the balanced map $`\beta(w, v) = wXv`$ when it commutes with all of R | the dot product, with X the identity | — |
| $`\mathrm{Hom}_S(U, W)`$ | the S-linear maps from U to W | $`\mathrm{Hom}_{\mathbb{Q}}(\text{rows}, \mathbb{Q}^3)`$, the 3 by 2 matrices | — |
| $`\varphi`$, $`\Phi`$, $`\psi`$, $`f_v`$ | an S-linear map out of $`P \otimes_R M`$; its partner, an R-linear map from M into $`\mathrm{Hom}_S(P, N)`$; such a partner given first; the partner's value at v | $`\varphi`$ the dot product, $`f_v(w) = w \cdot v`$, $`f_v(1, 2) = 11`$ | — |
| $`\mathrm{End}_R(M)`$ | the R-linear maps from M to itself | for the columns over $`M_2(\mathbb{Q})`$: the multiples of the identity, dimension 1 | — |

### When it holds

- **The sides must match.** $`P \otimes_R M`$ needs R acting on the right of P and on the left of M. Columns tensored with columns over $`M_2(\mathbb{Q})`$ is not defined: no rule says where a matrix goes.
- **The ring under the tensor sign decides the answer.** Over $`M_2(\mathbb{Q})`$ rows tensored with columns has dimension 1. Over $`\mathbb{Q}`$ the same two modules give dimension 4, and $`(1, 0) \otimes (0, 1)`$, zero over the matrices, is no longer zero.
- **Only an abelian group, unless bimodules supply more.** The tensor product of a right and a left R-module has no R-action of its own. It becomes a left S-module when P is an (S, R)-bimodule (Step 3).
- **The adjunction needs the bimodule law.** Without $`(sp)r = s(pr)`$, the S-action on $`P \otimes_R M`$ breaks the balance rule, and $`\mathrm{Hom}_S(P, N)`$ is not an R-module. Taking Hom over $`\mathbb{Q}`$ in place of $`M_2(\mathbb{Q})`$ on the right side gives dimension 12, not 3.
- **The dimension counts need a field.** Over $`\mathbb{Q}`$ every module here is a vector space and dimensions decide equality. Over the integers, sizes and torsion must be tracked instead ([Projective, injective and flat](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/02-projective-injective-and-flat-modules.md)).

---

## Why it works

### Step 0: in a product of three, the middle factor can join either neighbour

The bill $`w \cdot v`$ is a row times a column. A matrix between them, $`wAv`$, may be grouped as $`(wA)v`$ or $`w(Av)`$. Associativity is all the balance rule asks for.

So the tensor product over a ring R is "a row times a column" in general: the most general product of a right module with a left module in which R sits in the middle and joins either side. Everything else follows from bookkeeping about which side each ring acts on.

### Step 1: left and right, and the opposite ring

A right action read as a left one breaks the module law. Define $`A \ast w = wA`$ on rows. Then $`(AB) \ast w = wAB`$ while $`A \ast (B \ast w) = wBA`$. With the numbers above these are (4, 3) and (3, 5).

The fix is to reverse the multiplication. The **opposite ring** $`R^{\mathrm{op}}`$ has the same members and the product $`a \cdot_{\mathrm{op}} b = ba`$. A right R-module is then a left $`R^{\mathrm{op}}`$-module. Set $`r \ast p = pr`$. Then $`(a \cdot_{\mathrm{op}} b) \ast p = p(ba) = (pb)a = a \ast (b \ast p)`$, which is the left-module law.

For matrices, transposing reverses products: $`(AB)^T = B^T A^T`$. So $`M_2(\mathbb{Q})^{\mathrm{op}}`$ is a copy of $`M_2(\mathbb{Q})`$, and rows stood upright are columns. The checks confirm $`B^T (A^T w^T) = (4, 3)`$, the row $`wAB`$ stood up.

Another noncommutative ring is the group algebra $`\mathbb{Q}[G]`$: formal sums of members of a group G, multiplied by the group law. A representation of G is a left $`\mathbb{Q}[G]`$-module ([Representations](../../03-Algebra/12-Group%20Representations/01-representations-and-maschkes-theorem.md)). In $`\mathbb{Q}[S_3]`$ the swaps (1 2) and (1 3) do not commute: (1 2)(1 3) sends 1, 2, 3 to 3, 1, 2, while (1 3)(1 2) sends them to 2, 3, 1.

### Step 2: bimodules, two actions that do not interfere

A bimodule holds two rings at once, one on each side. The law $`(sp)r = s(pr)`$ says neither action disturbs the other.

Three sources of bimodules matter:

- **A ring is a bimodule over itself.** $`M_2(\mathbb{Q})`$ acts on itself by multiplying on the left and on the right, and associativity is the bimodule law.
- **A module and its endomorphisms.** If P is a right R-module, every R-linear map f from P to P obeys $`f(pr) = f(p)r`$. So $`\mathrm{End}_R(P)`$ acts on the left and P is an $`(\mathrm{End}_R(P), R)`$-bimodule. The columns as a $`\mathbb{Q}`$-module have $`\mathrm{End}_{\mathbb{Q}} = M_2(\mathbb{Q})`$, which is exactly why columns are an $`(M_2(\mathbb{Q}), \mathbb{Q})`$-bimodule.
- **Modules over a combined ring.** For rings over a field k acting the same way on both sides, an (S, R)-bimodule is a left module over $`S \otimes_k R^{\mathrm{op}}`$: s acts as $`s \otimes 1`$ and r as $`1 \otimes r`$, and the two commute.

The other way round, $`\mathrm{End}_{M_2(\mathbb{Q})}`$ of the columns is small. A 2 by 2 matrix X with $`XA = AX`$ for every A is a multiple of the identity. The checks find this set has dimension 1.

### Step 3: build the tensor product, and see why it is only an abelian group

Take every pair (p, m) as a free symbol, and form all finite whole-number combinations of them. Divide out by the combinations that the three rules declare zero: $`(p + p', m) - (p, m) - (p', m)`$, the same in m, and $`(pr, m) - (p, rm)`$. Write $`p \otimes m`$ for the class of (p, m).

The universal property holds by construction. A balanced map $`\beta`$ defines an additive map on the free symbols. It sends every declared-zero combination to 0, because that is what balanced means. So it passes to the quotient, in exactly one way, since the symbols $`p \otimes m`$ generate it.

Why no R-action survives: try $`r(p \otimes m) = p \otimes rm`$. It must respect the balance rule $`pr' \otimes m = p \otimes r'm`$. The left side would go to $`pr' \otimes rm = p \otimes r'rm`$, the right side to $`p \otimes rr'm`$. These can differ when $`rr' \neq r'r`$. Take $`r = E_{11}`$ and $`r' = E_{12}`$, so $`r'r = 0`$ and $`rr' = E_{12}`$. With p = (1, 0) and m = (0, 1), the first is 0 and the second is $`(1, 0) \otimes (1, 0)`$, which is not 0 (Step 4). So the rule is not well defined. Over a commutative ring the two agree, which is why [Tensor products](../../03-Algebra/11-Duals%2C%20Quotients%20and%20Tensors/03-tensor-products.md) over a field never met the problem.

A bimodule restores an action from outside. If P is an (S, R)-bimodule, set $`s(p \otimes m) = sp \otimes m`$. The balance rule survives because $`(sp)r = s(pr)`$. So $`P \otimes_R M`$ is a left S-module.

### Step 4: rows tensored with columns over the matrices is one copy of Q

Take any row w and column v. Let $`A'`$ be the matrix whose first row is w and whose second row is 0. Then $`w = (1, 0)A'`$, and the balance rule slides $`A'`$ across:

```math
w \otimes v = (1, 0)\,A' \otimes v = (1, 0) \otimes A' v = (1, 0) \otimes (w \cdot v,\; 0) = (w \cdot v)\,(1, 0) \otimes (1, 0)
```

**Read it aloud:** every row-column tensor is the bill $`w \cdot v`$ times one fixed tensor.

For (1, 2) and (3, 4), $`A' = `$ `[[1, 2], [0, 0]]` and $`A'v = (11, 0)`$. So $`(1, 2) \otimes (3, 4) = 11 \cdot (1, 0) \otimes (1, 0)`$.

So the tensor product has dimension at most 1. It is not zero: the dot product is balanced and sends $`(1, 0) \otimes (1, 0)`$ to 1. So rows tensored over $`M_2(\mathbb{Q})`$ with columns is $`\mathbb{Q}`$, and the dot product is the isomorphism.

The same slide kills mixed pairs: $`(1, 0) = (1, 0)E_{11}`$ and $`E_{11}(0, 1) = 0`$, so $`(1, 0) \otimes (0, 1) = 0`$.

### Step 5: columns tensored with rows over Q is the whole matrix ring

Swap the order. Columns are a right $`\mathbb{Q}`$-module and rows a left one, so columns tensored with rows over $`\mathbb{Q}`$ is defined. Only numbers slide now, and numbers commute with everything, so no new relations appear.

With $`e_1 = (1, 0)`$ and $`e_2 = (0, 1)`$, the four products $`e_i \otimes e_j`$ stay independent, and the tensor product has dimension 4. The map $`v \otimes w \mapsto vw`$, a column times a row, is an isomorphism onto $`M_2(\mathbb{Q})`$. For (3, 4) and (1, 2) it gives `[[3, 6], [4, 8]]`.

Its trace, the sum of the diagonal, is 3 + 8 = 11: the bill again. The trace is the map that collapses the 4-dimensional "column times row" to the 1-dimensional "row times column".

### Step 6: the general count, ring by ring

Step 4 generalises to any ring R of 2 by 2 matrices. A balanced bilinear form on rows and columns is $`\beta(w, v) = wXv`$ for a matrix X. Balance says $`wAXv = wXAv`$ for every A in R, which means $`AX = XA`$.

The universal property matches balanced forms with linear maps from $`P \otimes_R M`$ to $`\mathbb{Q}`$. So the tensor product's dimension equals the dimension of the set of matrices that commute with every member of R. That set is the **commutant** of R. The checks compute the tensor product from its relations and the commutant from its equations, separately:

```
dimension of rows ⊗_R columns, against the ring R
M_2(Q), all 2 by 2   █                    1
T, upper triangular  █                    1
D, diagonal          ██                   2
Q, scalars only      ████                 4
```

The upper triangular ring T is this shelf's house example. It lacks only $`E_{21}`$, yet still collapses the tensor product to one dimension. The matrices that commute with $`E_{11}`$ are the diagonal ones. Of those, only the multiples of the identity also commute with $`E_{12}`$.

### Step 7: the Hom-tensor adjunction

This generalises the commutative adjunction of [Exact functors](../10-Derived%20Functors%20and%20Derived%20Categories/02-exact-functors-limits-and-the-embedding-theorem.md). There, tensoring with a module was left adjoint to Hom out of it. Here the sides are tracked.

Let P be an (S, R)-bimodule. Then $`\mathrm{Hom}_S(P, N)`$ is a left R-module by $`(r f)(p) = f(pr)`$. The law checks out: $`(r(r'f))(p) = (r'f)(pr) = f(prr') = ((rr')f)(p)`$.

The matching goes both ways:

1. Given an S-linear $`\varphi`$ out of $`P \otimes_R M`$, set $`\Phi(m)(p) = \varphi(p \otimes m)`$. Each $`\Phi(m)`$ is S-linear in p, by Step 3's S-action.
2. $`\Phi`$ is R-linear: $`\Phi(rm)(p) = \varphi(p \otimes rm) = \varphi(pr \otimes m) = (r\,\Phi(m))(p)`$. That is the balance rule, read as a fact about functions.
3. Given an R-linear $`\psi`$ from M into $`\mathrm{Hom}_S(P, N)`$, the rule $`(p, m) \mapsto \psi(m)(p)`$ is balanced: $`\psi(rm)(p) = (r\,\psi(m))(p) = \psi(m)(pr)`$. The universal property turns it into a map out of $`P \otimes_R M`$.

The two constructions undo each other, since each only re-brackets $`\varphi(p \otimes m)`$.

In the example, take $`\varphi`$ = the dot product into $`\mathbb{Q}`$. Its partner sends a column v to $`f_v`$, where $`f_v(w) = w \cdot v`$. Then $`f_v(1, 2) = 11`$. R-linearity says $`(Af_v)(w) = f_v(wA) = f_{Av}(w)`$: with A = `[[1, 1], [0, 1]]`, $`f_v(1, 3) = 15`$ and $`f_{(7, 4)}(1, 2) = 15`$.

The checks also count both sides with N = $`\mathbb{Q}^n`$. The left side is solved as balanced maps into $`\mathbb{Q}^n`$. The right side is solved as maps $`\psi`$ from columns into the n by 2 matrices, with $`\psi(Av) = A \cdot \psi(v)`$. For n = 1, 2 and 3 both sides have dimension n.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| bill on parts | 1 × 3 + 2 × 4 | 11 |
| kit prices | $`wA = (1, 2)`$ `[[1, 1], [0, 1]]` | (1, 3) |
| bill on kits, two ways | (1, 3) · (3, 4) and (1, 2) · (7, 4) | 15 and 15 |
| A then B on the right | (1, 2)A = (1, 3), then (1, 3)B | (4, 3) |
| B then A on the right | (1, 2)B, then that row times A | (3, 5) |
| write the row | $`(1, 0)A'`$ with $`A' = `$ `[[1, 2], [0, 0]]` | (1, 2) |
| slide $`A'`$ across | $`A'(3, 4)`$ = (1 × 3 + 2 × 4, 0) | (11, 0) |
| the tensor | $`(1, 0) \otimes (11, 0)`$ | $`11 \cdot (1, 0) \otimes (1, 0)`$ |
| rows ⊗ columns over $`M_2(\mathbb{Q})`$ | every tensor is a multiple of one, which is not 0 | **dimension 1** |
| columns ⊗ rows over $`\mathbb{Q}`$ | (3, 4) times (1, 2), as a table | `[[3, 6], [4, 8]]`, trace 11, **dimension 4** |

Over the matrix ring, the pair (1, 2), (3, 4) carries exactly one number, the bill 11; over the numbers alone it keeps the whole table.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Right action read as a left action | (AB) on (1, 2) gives (4, 3), A after B gives (3, 5) | the module law fails; a right module is a left module over the opposite ring |
| Tensoring over $`\mathbb{Q}`$ in place of $`M_2(\mathbb{Q})`$ | dimension 4, not 1 | the matrices no longer slide, so $`(1, 0) \otimes (0, 1)`$ survives |
| Hom over $`\mathbb{Q}`$ on the right side of the adjunction, N = $`\mathbb{Q}^3`$ | dimension 12, not 3 | the R-linearity that matches the balance rule was dropped |

The code prints all three.

---

## Code, from first principles, and it actually runs

The code works in exact whole-number arithmetic: every dimension is a count of unknowns minus a rank, found by row reduction without fractions. It reaches the tensor product by two roads that share no equations. Road one writes every balance relation $`(wA) \otimes v - w \otimes (Av)`$ in coordinates and takes their rank. Road two solves $`AX = XA`$ for the balanced forms. A third road puts the hand computation back in: the difference $`(1, 2) \otimes (3, 4) - 11 \cdot (1, 0) \otimes (1, 0)`$ must lie in the span of the relations. The adjunction is checked by solving its two sides as separate linear systems.

### Python

```python
# Bimodules and tensor products over a noncommutative ring -- the check behind
# the card.  Nothing is imported.  The ring is M_2(Q), the 2 by 2 rational
# matrices: rows are a right module, columns a left module.  Every dimension is
# 4 or 4n minus a rank, found by exact whole-number row reduction written here.

def mul(a, b):                     # product of two 2 by 2 matrices
    return [[a[i][0] * b[0][j] + a[i][1] * b[1][j] for j in range(2)] for i in range(2)]

def row_times(w, a):               # the right action: row vector times matrix
    return [w[0] * a[0][j] + w[1] * a[1][j] for j in range(2)]

def mat_times(a, v):               # the left action: matrix times column vector
    return [a[i][0] * v[0] + a[i][1] * v[1] for i in range(2)]

def dot(w, v):
    return w[0] * v[0] + w[1] * v[1]

def gcd(a, b):
    while b:
        a, b = b, a % b
    return a

def rank(rows):                    # fraction-free elimination: exact over Q
    m, r = [list(x) for x in rows if any(x)], 0
    for c in range(len(m[0]) if m else 0):
        piv = next((i for i in range(r, len(m)) if m[i][c] != 0), None)
        if piv is None:
            continue
        m[r], m[piv] = m[piv], m[r]
        for i in range(len(m)):
            if i != r and m[i][c] != 0:
                f, p = m[i][c], m[r][c]
                m[i] = [p * x - f * y for x, y in zip(m[i], m[r])]
                g = 0
                for x in m[i]:
                    g = gcd(g, abs(x))
                m[i] = [x // g for x in m[i]] if g > 1 else m[i]
        r += 1
    return r

def E(i, j):                       # the matrix with one 1, in row i, column j
    return [[1 if (r, c) == (i, j) else 0 for c in range(2)] for r in range(2)]

def tens(w, v):                    # w (x) v in the basis e_i (x) f_j: 4 numbers
    return [w[i] * v[j] for i in range(2) for j in range(2)]

BASIS = [[1, 0], [0, 1]]
RINGS = [("M_2(Q), all 2 by 2", [E(0, 0), E(0, 1), E(1, 0), E(1, 1)]),
         ("T, upper triangular", [E(0, 0), E(0, 1), E(1, 1)]),
         ("D, diagonal", [E(0, 0), E(1, 1)]), ("Q, scalars only", [[[1, 0], [0, 1]]])]

def relations(ring):               # road one: (wA) (x) v - w (x) (Av), basis w, v, A
    return [[x - y for x, y in zip(tens(row_times(w, a), v), tens(w, mat_times(a, v)))]
            for a in ring for w in BASIS for v in BASIS]

def commutant_dim(ring):           # road two: balanced forms w B v, so AB = BA
    eqs = []                       # unknown B[k][l]; one equation per A and entry (i, j)
    for a in ring:
        for i in range(2):
            for j in range(2):
                eqs.append([mul(a, E(k, l))[i][j] - mul(E(k, l), a)[i][j]
                            for k in range(2) for l in range(2)])
    return 4 - rank(eqs)

def in_span(rels, x):
    return rank(rels + [x]) == rank(rels)

def yn(claim):
    return "yes" if claim else "no"

def hom_left(ring, n):             # balanced maps rows x columns -> Q^n
    eqs = [[row_times(w, a)[i] * v[j] - w[i] * mat_times(a, v)[j] if kk == k else 0
            for kk in range(n) for i in range(2) for j in range(2)]
           for a in ring for w in BASIS for v in BASIS for k in range(n)]
    return 4 * n - rank(eqs)

def hom_right(ring, n):            # T: columns -> Hom_Q(rows, Q^n), T(Av) = A.T(v)
    eqs = []                       # unknown T[l][k][d]: entry (k, d) of T(f_l); A.F = F A^T
    for a in ring:
        for j in range(2):
            for k in range(n):
                for c in range(2):
                    eqs.append([(a[l][j] if (kk, d) == (k, c) else 0) - (a[c][d] if (l, kk) == (j, k) else 0)
                                for l in range(2) for kk in range(n) for d in range(2)])
    return 4 * n - rank(eqs)

w, v, A, B = [1, 2], [3, 4], [[1, 1], [0, 1]], [[1, 0], [1, 1]]
mat2 = RINGS[0][1]
rels = relations(mat2)
move = [[1, 2], [0, 0]]
slid = mat_times(move, v)
diff = [x - 11 * y for x, y in zip(tens(w, v), tens([1, 0], [1, 0]))]
outer = [[v[i] * w[j] for j in range(2)] for i in range(2)]
ts, tt = [1, 0, 2], [2, 1, 0]                       # (1 2) and (1 3) on the points 0, 1, 2
st, tsx = [ts[tt[x]] + 1 for x in range(3)], [tt[ts[x]] + 1 for x in range(3)]
wab, wba = row_times(row_times(w, A), B), row_times(row_times(w, B), A)
at, bt = [[A[j][i] for j in range(2)] for i in range(2)], [[B[j][i] for j in range(2)] for i in range(2)]
print(f"row w = {w}, column v = {v}, A = {A}, B = {B}")
print(f"right action, w then A then B: {wab}; w then B then A: {wba}")
print(f"transpose to the left: B^T (A^T w^T) = {mat_times(bt, mat_times(at, w))}, the row {wab} stood up")
print(f"group algebra Q[S_3]: (1 2)(1 3) sends 1, 2, 3 to {st}; (1 3)(1 2) to {tsx}")
print(f"w = (1, 0) A' with A' = {move}: {yn(row_times([1, 0], move) == w)}")
print(f"slide A' across: A' v = {slid}, so w (x) v = (1, 0) (x) {slid} = 11 (1, 0) (x) (1, 0)")
print(f"that difference lies in the relations: {yn(in_span(rels, diff))}; dot product w.v = {dot(w, v)}")
print(f"(1, 0) (x) (0, 1) is zero over M_2(Q): {yn(in_span(rels, tens([1, 0], [0, 1])))}; "
      f"over Q: {yn(in_span(relations(RINGS[3][1]), tens([1, 0], [0, 1])))}")
print(f"columns (x)_Q rows: v (x) w -> {outer}, trace {outer[0][0] + outer[1][1]}; "
      f"span of the four basis products has dimension {rank([tens(p, q) for p in BASIS for q in BASIS])}")
print("ring R                 relations rank  dim rows (x)_R cols  commutant dim")
dims = []
for name, ring in RINGS:
    rk, cd = rank(relations(ring)), commutant_dim(ring)
    dims.append((4 - rk, cd))
    print(f"{name:<22} {rk:>15} {4 - rk:>20} {cd:>14}")
adj = [(n, hom_left(mat2, n), hom_right(mat2, n)) for n in range(1, 4)]
for n, left, right in adj:
    print(f"N = Q^{n}: Hom_Q(rows (x)_R cols, N) dim {left}; Hom_R(cols, Hom_Q(rows, N)) dim {right}")
av = mat_times(A, v)
print(f"partner of the dot product: f_v(w) = {dot(w, v)}; w A = {row_times(w, A)}, f_v(w A) = {dot(row_times(w, A), v)}, "
      f"f_(Av)(w) = {dot(w, av)} with A v = {av}")
print(f"mistake 1, right action read as left: (AB).w = {wab} but A.(B.w) = {wba}")
print(f"mistake 2, tensoring over Q: dim rows (x)_Q cols = {dims[3][0]}, not {dims[0][0]}")
print(f"mistake 3, Hom over Q not M_2(Q) on the right, N = Q^3: dim {hom_right(RINGS[3][1], 3)}, not {adj[2][2]}")
assert all(a == b for a, b in dims) and [a for a, _ in dims] == [1, 1, 2, 4]   # two roads
assert in_span(rels, diff) and dot(w, v) == 11 and slid == [11, 0]              # slide = dot
assert not in_span(relations(RINGS[3][1]), tens([1, 0], [0, 1]))
assert all(left == right == n for n, left, right in adj)                       # adjunction
assert wab != wba and dot(row_times(w, A), v) == dot(w, av) == 15
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
row w = [1, 2], column v = [3, 4], A = [[1, 1], [0, 1]], B = [[1, 0], [1, 1]]
right action, w then A then B: [4, 3]; w then B then A: [3, 5]
transpose to the left: B^T (A^T w^T) = [4, 3], the row [4, 3] stood up
group algebra Q[S_3]: (1 2)(1 3) sends 1, 2, 3 to [3, 1, 2]; (1 3)(1 2) to [2, 3, 1]
w = (1, 0) A' with A' = [[1, 2], [0, 0]]: yes
slide A' across: A' v = [11, 0], so w (x) v = (1, 0) (x) [11, 0] = 11 (1, 0) (x) (1, 0)
that difference lies in the relations: yes; dot product w.v = 11
(1, 0) (x) (0, 1) is zero over M_2(Q): yes; over Q: no
columns (x)_Q rows: v (x) w -> [[3, 6], [4, 8]], trace 11; span of the four basis products has dimension 4
ring R                 relations rank  dim rows (x)_R cols  commutant dim
M_2(Q), all 2 by 2                   3                    1              1
T, upper triangular                  3                    1              1
D, diagonal                          2                    2              2
Q, scalars only                      0                    4              4
N = Q^1: Hom_Q(rows (x)_R cols, N) dim 1; Hom_R(cols, Hom_Q(rows, N)) dim 1
N = Q^2: Hom_Q(rows (x)_R cols, N) dim 2; Hom_R(cols, Hom_Q(rows, N)) dim 2
N = Q^3: Hom_Q(rows (x)_R cols, N) dim 3; Hom_R(cols, Hom_Q(rows, N)) dim 3
partner of the dot product: f_v(w) = 11; w A = [1, 3], f_v(w A) = 15, f_(Av)(w) = 15 with A v = [7, 4]
mistake 1, right action read as left: (AB).w = [4, 3] but A.(B.w) = [3, 5]
mistake 2, tensoring over Q: dim rows (x)_Q cols = 4, not 1
mistake 3, Hom over Q not M_2(Q) on the right, N = Q^3: dim 12, not 3
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Bimodules and tensor products over a noncommutative ring -- the same check
// as the Python, in Rust.  No crates.  The ring is M_2(Q), the 2 by 2 rational
// matrices: rows are a right module, columns a left module.  Every dimension is
// 4 or 4n minus a rank, found by exact whole-number row reduction written here.
type M = [[i64; 2]; 2];
type V = [i64; 2];

fn mul(a: &M, b: &M) -> M {                    // product of two 2 by 2 matrices
    let mut c = [[0; 2]; 2];
    for i in 0..2 { for j in 0..2 { c[i][j] = a[i][0] * b[0][j] + a[i][1] * b[1][j] } }
    c
}
fn row_times(w: V, a: &M) -> V {               // the right action: row vector times matrix
    [w[0] * a[0][0] + w[1] * a[1][0], w[0] * a[0][1] + w[1] * a[1][1]]
}
fn mat_times(a: &M, v: V) -> V {               // the left action: matrix times column vector
    [a[0][0] * v[0] + a[0][1] * v[1], a[1][0] * v[0] + a[1][1] * v[1]]
}
fn dot(w: V, v: V) -> i64 { w[0] * v[0] + w[1] * v[1] }
fn gcd(mut a: i64, mut b: i64) -> i64 {
    while b != 0 { (a, b) = (b, a % b) }
    a
}
fn rank(rows: &[Vec<i64>]) -> usize {          // fraction-free elimination: exact over Q
    let mut m: Vec<Vec<i64>> = rows.iter().filter(|x| x.iter().any(|&y| y != 0)).cloned().collect();
    let mut r = 0;
    let ncol = if m.is_empty() { 0 } else { m[0].len() };
    for c in 0..ncol {
        let piv = match (r..m.len()).find(|&i| m[i][c] != 0) { Some(p) => p, None => continue };
        m.swap(r, piv);
        for i in 0..m.len() {
            if i != r && m[i][c] != 0 {
                let (f, p) = (m[i][c], m[r][c]);
                let new: Vec<i64> = m[i].iter().zip(m[r].iter()).map(|(x, y)| p * x - f * y).collect();
                let g = new.iter().fold(0, |g, &x| gcd(g, x.abs()));
                m[i] = if g > 1 { new.iter().map(|x| x / g).collect() } else { new };
            }
        }
        r += 1;
    }
    r
}
fn e(i: usize, j: usize) -> M {                // the matrix with one 1, in row i, column j
    let mut a = [[0; 2]; 2];
    a[i][j] = 1;
    a
}
fn tens(w: V, v: V) -> Vec<i64> {              // w (x) v in the basis e_i (x) f_j: 4 numbers
    vec![w[0] * v[0], w[0] * v[1], w[1] * v[0], w[1] * v[1]]
}
const BASIS: [V; 2] = [[1, 0], [0, 1]];

fn relations(ring: &[M]) -> Vec<Vec<i64>> {    // road one: (wA) (x) v - w (x) (Av), basis w, v, A
    let mut out = Vec::new();
    for a in ring { for &w in &BASIS { for &v in &BASIS {
        let (x, y) = (tens(row_times(w, a), v), tens(w, mat_times(a, v)));
        out.push(x.iter().zip(y.iter()).map(|(p, q)| p - q).collect());
    } } }
    out
}
fn commutant_dim(ring: &[M]) -> usize {        // road two: balanced forms w B v, so AB = BA
    let mut eqs = Vec::new();                  // unknown B[k][l]; one equation per A and entry (i, j)
    for a in ring { for i in 0..2 { for j in 0..2 {
        let mut row = Vec::new();
        for k in 0..2 { for l in 0..2 { row.push(mul(a, &e(k, l))[i][j] - mul(&e(k, l), a)[i][j]) } }
        eqs.push(row);
    } } }
    4 - rank(&eqs)
}
fn in_span(rels: &[Vec<i64>], x: Vec<i64>) -> bool {
    let mut all = rels.to_vec();
    all.push(x);
    rank(&all) == rank(rels)
}
fn yn(claim: bool) -> &'static str { if claim { "yes" } else { "no" } }
fn hom_left(ring: &[M], n: usize) -> usize {   // balanced maps rows x columns -> Q^n
    let mut eqs = Vec::new();
    for a in ring { for &w in &BASIS { for &v in &BASIS { for k in 0..n {
        let mut row = Vec::new();
        for kk in 0..n { for i in 0..2 { for j in 0..2 {
            row.push(if kk == k { row_times(w, a)[i] * v[j] - w[i] * mat_times(a, v)[j] } else { 0 });
        } } }
        eqs.push(row);
    } } } }
    4 * n - rank(&eqs)
}
fn hom_right(ring: &[M], n: usize) -> usize {  // T: columns -> Hom_Q(rows, Q^n), T(Av) = A.T(v)
    let mut eqs = Vec::new();                  // unknown T[l][k][d]: entry (k, d) of T(f_l); A.F = F A^T
    for a in ring { for j in 0..2 { for k in 0..n { for c in 0..2 {
        let mut row = Vec::new();
        for l in 0..2 { for kk in 0..n { for d in 0..2 {
            let x = if (kk, d) == (k, c) { a[l][j] } else { 0 };
            let y = if (l, kk) == (j, k) { a[c][d] } else { 0 };
            row.push(x - y);
        } } }
        eqs.push(row);
    } } } }
    4 * n - rank(&eqs)
}
fn show(a: &M) -> String { format!("[[{}, {}], [{}, {}]]", a[0][0], a[0][1], a[1][0], a[1][1]) }
fn sv(v: V) -> String { format!("[{}, {}]", v[0], v[1]) }

fn main() {
    let rings: Vec<(&str, Vec<M>)> = vec![
        ("M_2(Q), all 2 by 2", vec![e(0, 0), e(0, 1), e(1, 0), e(1, 1)]),
        ("T, upper triangular", vec![e(0, 0), e(0, 1), e(1, 1)]),
        ("D, diagonal", vec![e(0, 0), e(1, 1)]), ("Q, scalars only", vec![[[1, 0], [0, 1]]])];
    let (w, v): (V, V) = ([1, 2], [3, 4]);
    let (a, b): (M, M) = ([[1, 1], [0, 1]], [[1, 0], [1, 1]]);
    let mat2 = &rings[0].1;
    let rels = relations(mat2);
    let mv: M = [[1, 2], [0, 0]];
    let slid = mat_times(&mv, v);
    let diff: Vec<i64> = tens(w, v).iter().zip(tens([1, 0], [1, 0]).iter()).map(|(x, y)| x - 11 * y).collect();
    let outer: M = [[v[0] * w[0], v[0] * w[1]], [v[1] * w[0], v[1] * w[1]]];
    let (ts, tt) = ([1usize, 0, 2], [2usize, 1, 0]);   // (1 2) and (1 3) on the points 0, 1, 2
    let st: Vec<usize> = (0..3).map(|x| ts[tt[x]] + 1).collect();
    let tsx: Vec<usize> = (0..3).map(|x| tt[ts[x]] + 1).collect();
    let (wab, wba) = (row_times(row_times(w, &a), &b), row_times(row_times(w, &b), &a));
    let (at, bt): (M, M) = ([[a[0][0], a[1][0]], [a[0][1], a[1][1]]], [[b[0][0], b[1][0]], [b[0][1], b[1][1]]]);
    let zero01 = in_span(&rels, tens([1, 0], [0, 1]));
    let zero01_q = in_span(&relations(&rings[3].1), tens([1, 0], [0, 1]));
    let prods: Vec<Vec<i64>> = BASIS.iter().flat_map(|&p| BASIS.iter().map(move |&q| tens(p, q))).collect();
    println!("row w = {}, column v = {}, A = {}, B = {}", sv(w), sv(v), show(&a), show(&b));
    println!("right action, w then A then B: {}; w then B then A: {}", sv(wab), sv(wba));
    println!("transpose to the left: B^T (A^T w^T) = {}, the row {} stood up", sv(mat_times(&bt, mat_times(&at, w))), sv(wab));
    println!("group algebra Q[S_3]: (1 2)(1 3) sends 1, 2, 3 to {:?}; (1 3)(1 2) to {:?}", st, tsx);
    println!("w = (1, 0) A' with A' = {}: {}", show(&mv), yn(row_times([1, 0], &mv) == w));
    println!("slide A' across: A' v = {}, so w (x) v = (1, 0) (x) {} = 11 (1, 0) (x) (1, 0)", sv(slid), sv(slid));
    println!("that difference lies in the relations: {}; dot product w.v = {}", yn(in_span(&rels, diff.clone())), dot(w, v));
    println!("(1, 0) (x) (0, 1) is zero over M_2(Q): {}; over Q: {}", yn(zero01), yn(zero01_q));
    println!("columns (x)_Q rows: v (x) w -> {}, trace {}; span of the four basis products has dimension {}",
             show(&outer), outer[0][0] + outer[1][1], rank(&prods));
    println!("ring R                 relations rank  dim rows (x)_R cols  commutant dim");
    let mut dims = Vec::new();
    for (name, ring) in &rings {
        let (rk, cd) = (rank(&relations(ring)), commutant_dim(ring));
        dims.push((4 - rk, cd));
        println!("{:<22} {:>15} {:>20} {:>14}", name, rk, 4 - rk, cd);
    }
    let adj: Vec<(usize, usize, usize)> = (1..4).map(|n| (n, hom_left(mat2, n), hom_right(mat2, n))).collect();
    for &(n, l, r) in &adj {
        println!("N = Q^{}: Hom_Q(rows (x)_R cols, N) dim {}; Hom_R(cols, Hom_Q(rows, N)) dim {}", n, l, r);
    }
    let av = mat_times(&a, v);
    println!("partner of the dot product: f_v(w) = {}; w A = {}, f_v(w A) = {}, f_(Av)(w) = {} with A v = {}",
             dot(w, v), sv(row_times(w, &a)), dot(row_times(w, &a), v), dot(w, av), sv(av));
    println!("mistake 1, right action read as left: (AB).w = {} but A.(B.w) = {}", sv(wab), sv(wba));
    println!("mistake 2, tensoring over Q: dim rows (x)_Q cols = {}, not {}", dims[3].0, dims[0].0);
    println!("mistake 3, Hom over Q not M_2(Q) on the right, N = Q^3: dim {}, not {}", hom_right(&rings[3].1, 3), adj[2].2);
    assert!(dims.iter().all(|(x, y)| x == y) && dims.iter().map(|d| d.0).collect::<Vec<_>>() == vec![1, 1, 2, 4]);
    assert!(in_span(&rels, diff) && dot(w, v) == 11 && slid == [11, 0]);
    assert!(!zero01_q);
    assert!(adj.iter().all(|&(n, l, r)| l == n && r == n));
    assert!(wab != wba && dot(row_times(w, &a), v) == dot(w, av) && dot(w, av) == 15);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
row w = [1, 2], column v = [3, 4], A = [[1, 1], [0, 1]], B = [[1, 0], [1, 1]]
right action, w then A then B: [4, 3]; w then B then A: [3, 5]
transpose to the left: B^T (A^T w^T) = [4, 3], the row [4, 3] stood up
group algebra Q[S_3]: (1 2)(1 3) sends 1, 2, 3 to [3, 1, 2]; (1 3)(1 2) to [2, 3, 1]
w = (1, 0) A' with A' = [[1, 2], [0, 0]]: yes
slide A' across: A' v = [11, 0], so w (x) v = (1, 0) (x) [11, 0] = 11 (1, 0) (x) (1, 0)
that difference lies in the relations: yes; dot product w.v = 11
(1, 0) (x) (0, 1) is zero over M_2(Q): yes; over Q: no
columns (x)_Q rows: v (x) w -> [[3, 6], [4, 8]], trace 11; span of the four basis products has dimension 4
ring R                 relations rank  dim rows (x)_R cols  commutant dim
M_2(Q), all 2 by 2                   3                    1              1
T, upper triangular                  3                    1              1
D, diagonal                          2                    2              2
Q, scalars only                      0                    4              4
N = Q^1: Hom_Q(rows (x)_R cols, N) dim 1; Hom_R(cols, Hom_Q(rows, N)) dim 1
N = Q^2: Hom_Q(rows (x)_R cols, N) dim 2; Hom_R(cols, Hom_Q(rows, N)) dim 2
N = Q^3: Hom_Q(rows (x)_R cols, N) dim 3; Hom_R(cols, Hom_Q(rows, N)) dim 3
partner of the dot product: f_v(w) = 11; w A = [1, 3], f_v(w A) = 15, f_(Av)(w) = 15 with A v = [7, 4]
mistake 1, right action read as left: (AB).w = [4, 3] but A.(B.w) = [3, 5]
mistake 2, tensoring over Q: dim rows (x)_Q cols = 4, not 1
mistake 3, Hom over Q not M_2(Q) on the right, N = Q^3: dim 12, not 3
ALL CHECKS PASS
```

### Lean

Lean proves the tensor product results for rows and columns over $`M_2(\mathbb{Q})`$ and over $`\mathbb{Q}`$, and checks the worked numbers.

- Take any matrix A in $`M_2(\mathbb{Q})`$, row w and column v. Then $`(wA) \cdot v = w \cdot (Av)`$, so the dot product is balanced.
- Take any balanced map $`\beta`$ from rows and columns to an abelian group. Then $`\beta(w, v) = f(w \cdot v)`$ for exactly one additive map f out of $`\mathbb{Q}`$.
- So rows tensored with columns over $`M_2(\mathbb{Q})`$ is $`\mathbb{Q}`$, with the dot product as the isomorphism.
- Take a 2 by 2 rational matrix X with $`AX = XA`$ for every A. Then X is a multiple of the identity.
- Over $`\mathbb{Q}`$ the same rows and columns give dimension 4. There $`(1, 0) \otimes (0, 1)`$ is not zero.
- The bill 11, both kit bills of 15, and the rows (4, 3) and (3, 5) come out as on the card.
- So do $`A'v = (11, 0)`$ and the table `[[3, 6], [4, 8]]` with trace 11.

The adjunction, the rings T and D, the opposite ring and the group algebra are left to the Python and Rust checks.

```lean
-- Modules over a noncommutative ring: rows tensored with columns over the 2 by 2 rational matrices is one copy of Q, read off by the dot product, while over Q alone the same two modules give dimension 4.
import Mathlib.Data.Matrix.Mul
import Mathlib.Data.Matrix.Basis
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.TensorProduct.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Defs
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith

open Matrix TensorProduct

/-- Rows tensored with columns over `M_2(Q)` is `Q`, with the dot product as the
isomorphism. Rows are a right `M_2(Q)`-module (`w ↦ w A`) and columns a left one
(`v ↦ A v`). The dot product is balanced, `(w A) · v = w · (A v)`, and it is the
universal balanced map: every map `β` from rows and columns to an abelian group that is
additive in each slot and lets every matrix slide, `β (w A) v = β w (A v)`, is
`β w v = f (w · v)` for exactly one additive map `f` out of `Q`. -/
theorem rows_tensor_columns_over_matrix_ring_is_dot_product :
    (∀ (A : Matrix (Fin 2) (Fin 2) ℚ) (w v : Fin 2 → ℚ), (w ᵥ* A) ⬝ᵥ v = w ⬝ᵥ (A *ᵥ v)) ∧
    ∀ {G : Type*} [AddCommGroup G] (β : (Fin 2 → ℚ) →+ (Fin 2 → ℚ) →+ G),
      (∀ (A : Matrix (Fin 2) (Fin 2) ℚ) (w v : Fin 2 → ℚ), β (w ᵥ* A) v = β w (A *ᵥ v)) →
      ∃! f : ℚ →+ G, ∀ w v : Fin 2 → ℚ, β w v = f (w ⬝ᵥ v) := by
  refine ⟨fun A w v => (dotProduct_mulVec w A v).symm, ?_⟩
  intro G _ β hβ
  let e : ℚ →+ (Fin 2 → ℚ) :=
    { toFun := fun q => ![q, 0]
      map_zero' := by ext i; fin_cases i <;> simp
      map_add' := by intro a b; ext i; fin_cases i <;> simp }
  have he : ∀ q, e q = ![q, 0] := fun q => rfl
  refine ⟨(β ![1, 0]).comp e, ?_, ?_⟩
  · intro w v
    have h := hβ (Matrix.of ![w, 0]) ![1, 0] v
    have h1 : (![1, 0] : Fin 2 → ℚ) ᵥ* Matrix.of ![w, 0] = w := by
      ext i; fin_cases i <;> simp [vecMul, dotProduct, Fin.sum_univ_two]
    have h2 : Matrix.of ![w, 0] *ᵥ v = ![w ⬝ᵥ v, 0] := by
      ext i; fin_cases i <;> simp [mulVec]
    rw [h1, h2] at h
    simpa [he] using h
  · intro g hg
    ext q
    have h := hg ![1, 0] ![q, 0]
    simp [dotProduct, Fin.sum_univ_two] at h
    simp [he, ← h]

/-- A matrix that commutes with every 2 by 2 rational matrix is a multiple of the
identity: the commutant of `M_2(Q)` is one-dimensional, matching the dimension 1 of rows
tensored with columns over `M_2(Q)`. -/
theorem commutes_with_all_matrices_is_scalar (X : Matrix (Fin 2) (Fin 2) ℚ)
    (hX : ∀ A : Matrix (Fin 2) (Fin 2) ℚ, A * X = X * A) :
    ∃ c : ℚ, X = scalar (Fin 2) c := by
  have h1 := hX !![1, 0; 0, 0]
  have h2 := hX !![0, 1; 0, 0]
  have h3 := hX !![0, 0; 1, 0]
  refine ⟨X 0 0, ?_⟩
  have a1 := congrFun (congrFun h1 0) 1
  have a2 := congrFun (congrFun h1 1) 0
  have a3 := congrFun (congrFun h2 0) 0
  have a4 := congrFun (congrFun h2 0) 1
  simp [Matrix.mul_apply, Fin.sum_univ_two] at a1 a2 a3 a4
  ext i j
  fin_cases i <;> fin_cases j <;> simp [a1, a2]
  linarith

/-- Over `Q` in place of `M_2(Q)` the same two modules give dimension 4, and the tensor
`(1, 0) ⊗ (0, 1)`, zero over the matrices, is no longer zero. -/
theorem tensor_over_rationals_has_dimension_four :
    Module.finrank ℚ ((Fin 2 → ℚ) ⊗[ℚ] (Fin 2 → ℚ)) = 4 ∧
    ((![1, 0] : Fin 2 → ℚ) ⊗ₜ[ℚ] (![0, 1] : Fin 2 → ℚ)) ≠ 0 := by
  refine ⟨?_, ?_⟩
  · rw [Module.finrank_tensorProduct]; simp
  · intro h
    have := congrArg (TensorProduct.lift ((LinearMap.mul ℚ ℚ).compl₁₂
      (LinearMap.proj (R := ℚ) (φ := fun _ : Fin 2 => ℚ) 0)
      (LinearMap.proj (R := ℚ) (φ := fun _ : Fin 2 => ℚ) 1))) h
    simp at this

/-! The card's worked numbers, with `w = (1, 2)`, `v = (3, 4)`, `A = [[1, 1], [0, 1]]`,
`B = [[1, 0], [1, 1]]` and `A' = [[1, 2], [0, 0]]`. -/

-- The bill: 1 × 3 + 2 × 4 = 11.
example : (![1, 2] : Fin 2 → ℚ) ⬝ᵥ ![3, 4] = 11 := by
  simp [dotProduct, Fin.sum_univ_two]; norm_num

-- Kit prices w A = (1, 3) and unpacked parts A v = (7, 4); both bills are 15.
example : (![1, 2] : Fin 2 → ℚ) ᵥ* !![1, 1; 0, 1] = ![1, 3] := by
  ext i; fin_cases i <;> norm_num [vecMul, dotProduct, Fin.sum_univ_two]
example : (!![1, 1; 0, 1] : Matrix (Fin 2) (Fin 2) ℚ) *ᵥ ![3, 4] = ![7, 4] := by
  ext i; fin_cases i <;> norm_num [mulVec, dotProduct, Fin.sum_univ_two]
example : (![1, 3] : Fin 2 → ℚ) ⬝ᵥ ![3, 4] = 15 ∧ (![1, 2] : Fin 2 → ℚ) ⬝ᵥ ![7, 4] = 15 := by
  simp [dotProduct, Fin.sum_univ_two]; norm_num

-- A then B on the right gives (4, 3); B then A gives (3, 5).
example : (![1, 2] : Fin 2 → ℚ) ᵥ* !![1, 1; 0, 1] ᵥ* !![1, 0; 1, 1] = ![4, 3] := by
  ext i; fin_cases i <;> norm_num [vecMul, dotProduct, Fin.sum_univ_two]
example : (![1, 2] : Fin 2 → ℚ) ᵥ* !![1, 0; 1, 1] ᵥ* !![1, 1; 0, 1] = ![3, 5] := by
  ext i; fin_cases i <;> norm_num [vecMul, dotProduct, Fin.sum_univ_two]

-- w = (1, 0) A' and A' v = (11, 0): the slide across the tensor sign.
example : (![1, 0] : Fin 2 → ℚ) ᵥ* !![1, 2; 0, 0] = ![1, 2] := by
  ext i; fin_cases i <;> norm_num [vecMul, dotProduct, Fin.sum_univ_two]
example : (!![1, 2; 0, 0] : Matrix (Fin 2) (Fin 2) ℚ) *ᵥ ![3, 4] = ![11, 0] := by
  ext i; fin_cases i <;> norm_num [mulVec, dotProduct, Fin.sum_univ_two]

-- Column times row: (3, 4) times (1, 2) is [[3, 6], [4, 8]], with trace 11.
example : vecMulVec (![3, 4] : Fin 2 → ℚ) ![1, 2] = !![3, 6; 4, 8] := by
  ext i j; fin_cases i <;> fin_cases j <;> norm_num [vecMulVec]
example : (!![3, 6; 4, 8] : Matrix (Fin 2) (Fin 2) ℚ).trace = 11 := by
  simp [trace, Fin.sum_univ_two]; norm_num

#print axioms rows_tensor_columns_over_matrix_ring_is_dot_product
#print axioms commutes_with_all_matrices_is_scalar
#print axioms tensor_over_rationals_has_dimension_four
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'rows_tensor_columns_over_matrix_ring_is_dot_product' depends on axioms: [propext, Classical.choice, Quot.sound]
'commutes_with_all_matrices_is_scalar' depends on axioms: [propext, Classical.choice, Quot.sound]
'tensor_over_rationals_has_dimension_four' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: the upper triangular ring T lacks $`E_{21}`$. Does the tensor product grow? Answer: no, dimension 1. Its commutant is still the multiples of the identity.
> - Guess first: the matrices `[[a, b], [0, a]]`, spanned by the identity and $`E_{12}`$, form a ring that is not in the table. Append it to `RINGS` as `[[[1, 0], [0, 1]], E(0, 1)]`. What is the dimension of rows tensored with columns? Answer: 2, with relations rank 2. Its commutant is the ring itself. The first assert, pinned to the four printed rings, stops the run.
> - Guess first: run the adjunction over the ring of the previous experiment, putting `[[[1, 0], [0, 1]], E(0, 1)]` in place of `mat2` in the `adj` line. What do the two sides give for N = $`\mathbb{Q}^n`$? Answer: 2n and 2n, so 2, 4 and 6: both sides double with the tensor product, and the adjunction assert, pinned to n, stops the run.
> - Guess first: the matrix `[[0, -1], [1, 0]]` squares to minus the identity, so it and the identity span a commutative ring, a copy of the numbers a + bi with a, b rational. Append it to `RINGS` as `[[[1, 0], [0, 1]], [[0, -1], [1, 0]]]`. Does a commutative ring give back the full table of Step 5? Answer: no, dimension 2. That matrix still slides across the tensor sign, and the commutant is the ring itself, not all four dimensions.

---

## The usual mistake

> [!warning]
> **Forgetting which ring sits under the tensor sign.** $`P \otimes_R M`$ and $`P \otimes_{\mathbb{Q}} M`$ are different objects built from the same two modules. Rows tensored with columns has dimension 1 over $`M_2(\mathbb{Q})`$ and 4 over $`\mathbb{Q}`$. The tensor $`(1, 0) \otimes (0, 1)`$ is zero in the first and not in the second. The subscript is the list of things allowed to slide.
>
> Smaller traps:
> - **Reading a right action as a left one.** Writing $`A \ast w`$ for $`wA`$ breaks the module law: (4, 3) against (3, 5) above. Use the opposite ring, or keep the action on its own side.
> - **Treating the tensor product as an R-module.** For a right and a left R-module it is only an abelian group. An action needs a bimodule on one side (Step 3).
> - **Swapping the factors.** Columns tensored with rows over $`\mathbb{Q}`$ is the matrix ring, dimension 4. Rows tensored with columns over $`M_2(\mathbb{Q})`$ is $`\mathbb{Q}`$, dimension 1. Order and base ring change together.
> - **Taking Hom over the wrong ring in the adjunction.** The right side must use R-linear maps. Over $`\mathbb{Q}`$ it has dimension 12 for N = $`\mathbb{Q}^3`$, against 3 on the left.

---

## Where you meet it in real life

- **Quantum mechanics.** A bra is a row and a ket a column. Bra times ket is a number, the amplitude; ket times bra is an operator. That is Steps 4 and 5: 11 against the table `[[3, 6], [4, 8]]`, with the trace linking them.
- **Induced representations.** A representation V of a subgroup H is extended to the whole group G as $`\mathbb{Q}[G] \otimes_{\mathbb{Q}[H]} V`$. Here $`\mathbb{Q}[G]`$ is a $`(\mathbb{Q}[G], \mathbb{Q}[H])`$-bimodule. Frobenius reciprocity is this card's adjunction for that bimodule.
- **Changing the field.** A real vector space V becomes complex as $`\mathbb{C} \otimes_{\mathbb{R}} V`$, with $`\mathbb{C}`$ a $`(\mathbb{C}, \mathbb{R})`$-bimodule. Engineers do this to diagonalise a real rotation.
- **Matrix rings and their modules.** Columns, as an $`(M_2(\mathbb{Q}), \mathbb{Q})`$-bimodule, carry every $`\mathbb{Q}`$-vector space to an $`M_2(\mathbb{Q})`$-module and back. That two-way passage is [Morita equivalence](05-morita-equivalence.md).
- **Differential operators.** Differentiation d/dx and multiplication by x do not commute, so computer algebra systems that solve linear differential equations keep left and right ideals of operators apart. They build tensor products from presentations, as road one of the code does.

> **Say it back**
> Over a noncommutative ring the side of the action is part of the data: rows are a right module over the 2 by 2 matrices and columns a left one. A bimodule carries a left and a right action that do not interfere, like columns with matrices on the left and numbers on the right. The tensor product of a right R-module with a left one lets every member of R slide across the tensor sign, so rows tensored with columns over the matrices collapses to the bill, one copy of Q, with (1, 2) and (3, 4) giving 11. Over Q alone the same two modules keep the full 2 by 2 table. For an (S, R)-bimodule P, S-linear maps out of the tensor product match R-linear maps into the S-linear maps out of P.

---

## What this builds on

- [Rings](../../03-Algebra/09-Rings%20and%20Fields/01-rings.md): rings in general, with the 2 by 2 matrices as the first ring where $`ab \neq ba`$.
- [Tensor products](../../03-Algebra/11-Duals%2C%20Quotients%20and%20Tensors/03-tensor-products.md): the tensor product of vector spaces and its universal property, which this card makes balanced over a ring.
- [Representations](../../03-Algebra/12-Group%20Representations/01-representations-and-maschkes-theorem.md): a group acting by matrices, the same thing as a module over the group algebra.
- [Modules](../06-Schemes%20and%20Modern%20Language/05-modules-and-the-structure-theorem.md): modules over a commutative ring, where left and right coincide.
- [Projective, injective and flat](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/02-projective-injective-and-flat-modules.md): Hom and tensor over a commutative ring, and which modules keep them exact.
- [Exact functors](../10-Derived%20Functors%20and%20Derived%20Categories/02-exact-functors-limits-and-the-embedding-theorem.md): the commutative tensor-Hom adjunction and why a left adjoint is right exact; Step 7 adds the sides.

## Where this goes next

- [Two-sided ideals and simple rings](02-two-sided-ideals-simple-rings-and-primitive-ideals.md): the next card. A two-sided ideal is a sub-bimodule of the ring itself, and $`M_2(\mathbb{Q})`$ has none but 0 and itself.
- [Semisimple rings and Artin-Wedderburn](03-semisimple-rings-and-artin-wedderburn.md): why every module over $`M_2(\mathbb{Q})`$ is a sum of copies of the columns.
- [Morita equivalence](05-morita-equivalence.md): the columns as a bimodule, tensored on each side, match the modules of $`M_2(\mathbb{Q})`$ with those of $`\mathbb{Q}`$.
- [Central simple algebras and the Brauer group](06-central-simple-algebras-and-the-brauer-group.md): tensoring algebras over a field, where $`S \otimes_k R^{\mathrm{op}}`$ from Step 2 becomes a group law.
- [The Jacobson radical](07-jacobson-radical.md): the house example T again, whose strictly upper triangular part J is its radical.
- [Semirings](18-semirings-and-max-plus-algebra.md): rings without subtraction, from the natural numbers and true/false logic to max-plus arithmetic, where a square matrix's eigenvalue is its heaviest average cycle.
- [Hochschild cohomology](../13-Ring%20Constructions/09-hochschild-cohomology.md): Ext over A tensor A^op measures an algebra against itself, with HH^0 the centre, HH^1 the outer derivations and HH^2 the first-order deformations.
- [Hopf algebras](../14-Representations%20of%20Algebras%20and%20Hopf%20Algebras/07-hopf-algebras-from-groups.md): algebras with a coproduct, a counit and an antipode, so that their modules can be tensored and dualised, as for a group algebra k[G] and the functions on a finite group.

The question this card leaves open: rows tensored with columns turned $`M_2(\mathbb{Q})`$-modules into $`\mathbb{Q}`$-modules with nothing lost, so when do two different rings have the same modules?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Anderson, Frank W., and Kent R. Fuller. *Rings and Categories of Modules*, 2nd ed. Graduate Texts in Mathematics 13. Springer, 1992. [doi:10.1007/978-1-4612-4418-9](https://doi.org/10.1007/978-1-4612-4418-9). Chapter 1 for left and right modules, bimodules and endomorphism rings; chapter 5, "Functors Between Module Categories", for the tensor product over a noncommutative ring and the Hom-tensor adjunction.
- Lam, T. Y. *Lectures on Modules and Rings*. Graduate Texts in Mathematics 189. Springer, 1999. [doi:10.1007/978-1-4612-0525-8](https://doi.org/10.1007/978-1-4612-0525-8). Chapter 2, "Flat Modules and Homological Dimensions", works with tensor products of right and left modules over noncommutative rings throughout.
- Lam, T. Y. *A First Course in Noncommutative Rings*, 2nd ed. Graduate Texts in Mathematics 131. Springer, 2001. [doi:10.1007/978-1-4419-8616-0](https://doi.org/10.1007/978-1-4419-8616-0). Matrix rings, group algebras and the opposite ring as the basic noncommutative examples.

# The Heisenberg group and Stone-von Neumann: for each nonzero value of Planck's constant, position and momentum have exactly one irreducible unitary representation

[Syllabus](../../../SYLLABUS.md) → [Differential geometry and Lie groups](../README.md) → [Lie and Topological Groups in Depth](../README.md#s10) → The Heisenberg group and Stone-von Neumann

---

## General Overview

A qutrit is a quantum system with three levels, labelled 0, 1 and 2. A superconducting circuit can hold one in its three lowest energy states. Two basic gates act on it. The **shift** $`X`$ moves level 0 to 1, 1 to 2, and 2 back to 0. The **clock** $`Z`$ leaves each level in place but turns its complex phase by $`\omega^j`$ on level $`j`$. Here $`\omega = e^{2\pi i/3}`$ = −0.5 + 0.866025i is a third of a full turn.

Apply the two gates in both orders. Clock after shift gives $`ZX`$; shift after clock gives $`XZ`$. They differ by exactly one factor: $`ZX = \omega XZ`$. Order matters, by a fixed phase. Position and momentum behave the same way: swapping their order changes the answer by $`i\hbar`$, a fixed multiple of Planck's constant ([Uncertainty](../../13-Engineering%20mathematics/09-Quantum%20Mechanics%20in%20Outline/05-uncertainty-principle.md)).

All products of $`X`$, $`Z`$ and the phases $`\omega^c`$ give 27 different matrices. They form a group, the **Heisenberg group over the integers mod 3**. A **representation** of a group gives each member a matrix, so that multiplying members matches multiplying matrices. It is **unitary** when every matrix keeps lengths, and **irreducible** when no smaller set of axes is kept by all its matrices. The **centre** is the members that commute with every member: here the 3 pure phases.

A natural question follows. Are there other pairs of matrices, perhaps of other sizes, that obey $`ZX = \omega XZ`$ and, like the clock and shift, return to the identity matrix $`I`$ after three steps, $`X^3 = Z^3 = I`$? The three-step condition matters: the clock times a fixed phase that is not a cube root of 1 still obeys the rule, but its cube is no longer $`I`$.

The answer is no, up to a change of axes. Every such pair is the clock and shift seen in another basis, or several copies of them side by side. The same holds for position and momentum on the real line. That is the **Stone-von Neumann theorem**. It is why Heisenberg's matrix mechanics and Schrödinger's wave mechanics, two quantum theories of 1925 and 1926, turned out to be one theory.

**Once the centre of the Heisenberg group acts by a fixed nontrivial phase (a nonzero Planck's constant), the commutation rule alone fixes the representation: there is exactly one irreducible unitary representation, the clock and shift over the integers mod 3, Schrödinger's position and momentum on the real line, and every other one is copies of it.**

**What kind of fact this is:** for the 27-element group, a theorem proved on this card in Why it works, by two independent roads. For the real Heisenberg group, a theorem stated here with sources, Stone (1930) and von Neumann (1931); its proof uses the spectral theorem for unbounded operators and is not on this card. The rule $`[Q, P] = i\hbar`$ itself is a definition, the physics input.

### The picture: where the 27 elements go

A finite group's irreducible representations have sizes whose squares add up to the group's size. Here is that tally for the 27-element group, one bar per irreducible, its length the size squared.

```
irreducible                         size   size squared
9 one-dimensional ones (each)        1     █                          1
clock and shift, rho                 3     █████████                  9
its complex conjugate                3     █████████                  9
total: 9 x 1 + 2 x 9                                                 27
```

The nine one-dimensional ones ignore the centre; they are the case $`\hbar = 0`$. The two of size 3 are the only ones on which the centre acts by $`\omega`$ or by $`\omega^2`$. One irreducible for each nonzero "Planck's constant": that is Stone-von Neumann in miniature.

---

## The formula

Notation first, in words. A member of the group is a triple $`(a, b, c)`$ of whole numbers mod 3. Read $`a`$ as "how many clock steps", $`b`$ as "how many shift steps" and $`c`$ as "how many extra phases". Members combine by

```math
(a, b, c)\cdot(a', b', c') = (a + a',\; b + b',\; c + c' + a b') \pmod 3 .
```

**Read it aloud:** add the clock counts, add the shift counts, and add the phase counts plus one extra phase for each clock step that had to pass a shift step.

The same rule is the product of upper triangular matrices $`\begin{pmatrix}1&a&c\\0&1&b\\0&0&1\end{pmatrix}`$, which is where the name "Heisenberg group" comes from. The members $`(0, 0, c)`$ form the **centre**: the members that commute with everything.

The **Schrödinger representation** of this group sends each member to a 3 by 3 unitary matrix (one that keeps lengths):

```math
\rho(a, b, c) = \omega^{c}\, X^{b} Z^{a}, \qquad Z X = \omega\, X Z .
```

**Read it aloud:** do $`a`$ clock steps, then $`b`$ shifts, then turn the phase $`c`$ times.

On the real line the same structure has the position operator $`Q`$ (multiply a wave $`f(x)`$ by $`x`$) and the momentum operator $`P`$ ($`-i\hbar`$ times the slope). The **commutator** $`[Q, P] = QP - PQ`$ measures how much order matters:

```math
[Q, P] = i\hbar, \qquad e^{isP}\, e^{itQ} = e^{i\hbar s t}\, e^{itQ}\, e^{isP} .
```

**Read it aloud:** position then momentum differs from momentum then position by $`i\hbar`$; in exponentiated form, shifting by $`s\hbar`$ and modulating by $`t`$ fail to commute by the phase $`e^{i\hbar st}`$.

The second form is the **Weyl relation**. Here $`e^{itQ}`$ multiplies $`f(x)`$ by $`e^{itx}`$, and $`e^{isP}`$ slides it: $`(e^{isP}f)(x) = f(x + s\hbar)`$. It plays the part of $`ZX = \omega XZ`$, with $`e^{i\hbar}`$ in the place of $`\omega`$.

The theorem, in both settings:

```math
\pi(0,0,c) = \omega^{kc}\ (k = 1, 2) \;\Longrightarrow\; \pi \cong \underbrace{\rho_k \oplus \cdots \oplus \rho_k}_{m \text{ copies}}, \qquad \pi(0,0,c) = e^{i\hbar c}\ (\hbar \ne 0) \;\Longrightarrow\; \pi \cong \underbrace{\pi_\hbar \oplus \cdots \oplus \pi_\hbar}_{m \text{ copies}} .
```

**Read it aloud:** if the centre acts by a fixed nontrivial phase, the representation is a stack of copies of the Schrödinger one, up to a unitary change of axes; it is irreducible exactly when there is one copy.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`(a, b, c)`$, $`g`$, $`h`$, $`H_3`$ | group members: clock steps, shift steps, phases; the group of all 27 | $`(1, 0, 0)`$ is one clock step | — |
| $`\omega`$, $`N`$ | a third of a full turn, $`e^{2\pi i/3}`$; on $`N`$ levels, $`e^{2\pi i/N}`$ | −0.5 + 0.866025i | — |
| $`X`$, $`Z`$, $`X'`$, $`Z'`$, $`I`$ | the shift and the clock; another pair obeying the same rule; the identity matrix | $`ZX = \omega XZ`$ | — |
| $`\rho = \rho_1`$, $`\bar\rho = \rho_2`$, $`k`$, $`\pi`$, $`m`$ | the Schrödinger representation and its complex conjugate ($`k`$ picks which); any representation; how many copies of $`\rho`$ it holds | $`\rho \oplus \rho`$ has $`m = 2`$ | more copies, same pieces |
| $`\chi_\pi(g)`$, $`\mathrm{tr}`$, $`\langle\chi, \chi\rangle`$, $`d`$ | the character: the trace (sum of the diagonal) of $`\pi(g)`$; its average squared size; the size of an irreducible | 3 at the identity; $`\langle\chi,\chi\rangle`$ = 1 | $`m^2`$ for $`m`$ copies |
| $`v`$, $`\lambda`$, $`W_j`$, $`P_0`$, $`u_r`$, $`e_j`$ | an eigenvector of the clock and its eigenvalue; the eigenspace for $`\omega^j`$; the projection onto $`W_0`$; a basis of $`W_0`$; level $`j`$ | $`W_0, W_1, W_2`$ have sizes 2, 2, 2 in $`\rho \oplus \rho`$ | — |
| $`A`$, $`\chi`$ | the abelian subgroup of members $`(a, 0, c)`$; its character $`\omega^c`$ | 9 members | — |
| $`U`$ | the unitary change of axes carrying one representation to another | the discrete Fourier transform | — |
| $`Q`$, $`P`$, $`[\,\cdot,\cdot\,]`$, $`i`$ | position and momentum operators; the commutator; the square root of −1 | $`[Q, P] = i\hbar`$ | — |
| $`\hbar`$ | Planck's constant divided by $`2\pi`$; set to 1 in the code | 1 | the phase $`e^{i\hbar st}`$ turns faster |
| $`s`$, $`t`$, $`x`$, $`f`$ | slide size, modulation rate, a point, a wave on the line | 0.5, 2, 0.3, $`e^{-x^2/2}`$ | — |
| $`H(\mathbb{R})`$, $`\pi_\hbar`$, $`L^2(\mathbb{R})`$, $`E_{12}, E_{23}, E_{13}`$, $`M(t)`$, $`T(s)`$ | the real Heisenberg group; its Schrödinger representation; waves of finite energy; its Lie algebra's basis; a general Weyl pair: modulations and translations | $`\pi_\hbar(a,b,c) = e^{i\hbar c}e^{-ibP}e^{iaQ}`$ | — |

### When it holds

- **The centre acts by a nontrivial phase ($`\hbar \neq 0`$).** At $`\hbar = 0`$ the clock and shift commute and uniqueness fails: the code finds 9 different one-dimensional representations.
- **The phase pairing is nondegenerate.** Over the integers mod 3 every nontrivial phase works, since 3 is prime. Over the integers mod 4 with the centre acting by $`(-1)^c`$, the code finds 4 different irreducibles of size 2.
- **Irreducible, or else copies.** The theorem gives a stack of $`m`$ copies; uniqueness of the irreducible needs $`m = 1`$. The stack $`\rho \oplus \rho`$ has $`m = 2`$.
- **On the real line: unitary groups, not just operators.** The theorem is about the Weyl relation between the unitaries $`e^{itQ}`$ and $`e^{isP}`$, continuous in $`s`$ and $`t`$. The bare rule $`[Q, P] = i\hbar`$ on some set of waves is not enough: there are pairs obeying it that are not Schrödinger's (Hall, chapter 14).
- **Infinite dimensions on the real line.** No finite matrices obey $`[Q, P] = i\hbar`$: the trace of $`QP - PQ`$ is always 0, the trace of $`i\hbar`$ times the identity is not. The finite group escapes this by using only the exponentiated, group form.

---

## Why it works

### Step 0: the clock's eigenvalues get carried round by the shift

Take any pair of unitary matrices with $`ZX = \omega XZ`$ and $`X^3 = Z^3 = I`$. Suppose $`v`$ is an eigenvector of $`Z`$ with eigenvalue $`\lambda`$. Then

```math
Z(Xv) = \omega X Z v = \omega\lambda\,(Xv).
```

So $`X`$ carries the $`\lambda`$-eigenspace of $`Z`$ into the $`\omega\lambda`$-eigenspace. Three applications of $`X`$ bring it home. The three eigenspaces, for 1, $`\omega`$ and $`\omega^2`$, are carried round in a ring, one onto the next, so they all have the same size $`m`$.

Pick one unit vector $`v_0`$ with $`Zv_0 = v_0`$. The three vectors $`v_0, Xv_0, X^2v_0`$ then behave exactly like the levels 0, 1, 2 of the qutrit, since $`X^3v_0 = v_0`$. That is the whole theorem: the commutation rule and the two cubes force the eigenvalue structure, and one vector rebuilds the clock and shift. On the real line the same idea reads: $`e^{isP}`$ slides the spectrum of $`Q`$ (its possible positions) by $`s\hbar`$, so that spectrum looks the same everywhere and must be the whole line, with the same multiplicity at every point.

### Step 1: the group, its centre and its commutators

The 27 triples with the product above form a group: the identity is $`(0, 0, 0)`$ and the inverse of $`(a, b, c)`$ is $`(-a, -b, ab - c)`$. The code tests all 729 ordered pairs for commuting and finds the centre is the 3 members $`(0, 0, c)`$.

The **commutator** of two members, $`g h g^{-1} h^{-1}`$, measures how far they fail to commute. For $`(a, b, c)`$ and $`(a', b', c')`$ it is $`(0, 0, ab' - a'b)`$. So every commutator is central, and the commutators are exactly the centre. This is the group form of "$`[Q, P]`$ is a constant", and of the Engel card's bracket chain 3, 1, 0 for the Heisenberg algebra ([Engel's and Lie's theorems](../09-Lie%20and%20Nonassociative%20Algebras/01-engel-and-lie-theorems.md)).

### Step 2: the clock and shift are an irreducible representation

$`\rho(a, b, c) = \omega^c X^b Z^a`$ respects the product: moving $`Z^a`$ past $`X^{b'}`$ costs exactly $`\omega^{ab'}`$, the extra phase in the group law. The code checks all 729 products, for $`\rho`$ and for its conjugate.

Now the trace. If $`g`$ is not central, some $`h`$ has $`h g h^{-1} = g \cdot (0, 0, 1)`$ or $`g \cdot (0, 0, 2)`$. Traces do not change under $`h \cdot h^{-1}`$, so $`\mathrm{tr}\,\rho(g) = \omega^{\pm 1}\,\mathrm{tr}\,\rho(g)`$, which forces $`\mathrm{tr}\,\rho(g) = 0`$. On the centre $`\rho(0,0,c) = \omega^c I`$ has trace $`3\omega^c`$.

So the character is $`3, 3\omega, 3\omega^2`$ on the centre and 0 on the other 24 members. Its average squared size is $`(9 + 9 + 9)/27 = 1`$. By the character test of [Schur's lemma and orthogonality](../../03-Algebra/12-Group%20Representations/02-schurs-lemma-and-character-orthogonality.md), average squared size 1 means irreducible: no smaller subspace is kept by every $`\rho(g)`$. The same test gives 0 between $`\rho`$ and $`\bar\rho`$, so they are different.

### Step 3: any representation is copies of the clock and shift

Let $`\pi`$ be any unitary representation in which the centre acts by $`\omega^c`$. Put $`X' = \pi(0, 1, 0)`$ and $`Z' = \pi(1, 0, 0)`$. They obey $`Z'X' = \omega X'Z'`$ and $`X'^3 = Z'^3 = I`$, because $`(0, 1, 0)`$ and $`(1, 0, 0)`$ cubed give the identity member, so Step 0 applies.

The eigenvalue-1 space of $`Z'`$ has some size $`m`$. Choose an orthonormal basis $`u_1, \dots, u_m`$ of it. For each $`u_r`$, the three vectors $`u_r, X'u_r, X'^2u_r`$ span a copy of $`\rho`$. The copies are at right angles to each other and fill the whole space, so $`\pi`$ is $`m`$ copies of $`\rho`$.

<details>
<summary>Detailed proof: the copies are orthonormal, fill the space and carry rho</summary>

Write $`W_j`$ for the eigenspace of $`Z'`$ with eigenvalue $`\omega^j`$, $`j = 0, 1, 2`$. Since $`Z'`$ is unitary with $`Z'^3 = I`$, the space splits as $`W_0 \oplus W_1 \oplus W_2`$, at right angles. The projection onto $`W_0`$ is

$`\displaystyle P_0 = \tfrac13\,(I + Z' + Z'^2).`$

By Step 0, $`X'`$ maps $`W_j`$ into $`W_{j+1}`$, and $`X'^{-1}`$ maps back, so $`X'`$ is a unitary bijection from $`W_j`$ onto $`W_{j+1}`$. Hence all three have the same dimension $`m`$.

Set $`u_{r,j} = X'^j u_r`$. Unitaries keep inner products, so $`\{u_{r,j}\}`$ is an orthonormal basis of $`W_j`$ for each $`j`$, and all $`3m`$ vectors together are an orthonormal basis of the space.

On this basis $`X' u_{r,j} = u_{r,j+1}`$ and $`Z' u_{r,j} = \omega^j u_{r,j}`$, the latter from $`Z' X'^j = \omega^j X'^j Z'`$. Those are the formulas for $`X`$ and $`Z`$ on the levels $`e_j`$. The centre acts by $`\omega^c`$ on both sides. So the unitary $`U`$ sending $`e_j`$ in copy $`r`$ to $`u_{r,j}`$ satisfies $`U\rho(g) = \pi(g)U`$ for the generators and hence for every $`g`$.

If $`\pi`$ is irreducible, the span of one copy is kept by every $`\pi(g)`$, so it is everything and $`m = 1`$. The same proof with $`\omega^2`$ in place of $`\omega`$ handles $`\bar\rho`$.

</details>

The proof is an algorithm, and the code runs it. Feed it the pair $`X' = Z`$, $`Z' = X^{-1}`$: they obey the same rule. It finds $`m = 1`$ and a unitary $`U`$ with $`UX = X'U`$ and $`UZ = Z'U`$. That $`U`$ is the 3-point **discrete Fourier transform**, with entries $`\omega^{jk}/\sqrt3`$; its middle entry is −0.288675 + 0.5i. Swapping the roles of clock and shift is exactly a Fourier transform, as swapping position and momentum is on the line.

### Step 4: a second road, by counting

The number of irreducible representations of a finite group equals its number of **conjugacy classes**, sets $`\{h g h^{-1}\}`$ of members that look alike, and their sizes squared add to the group's size ([Character tables](../../03-Algebra/12-Group%20Representations/03-character-tables.md)). The code sorts the 27 members and finds 11 classes: the 3 central members alone, and the other 24 in 8 classes of 3.

The one-dimensional representations are the ones that ignore commutators. The commutators are the 3 central members, leaving 27 / 3 = 9 of them, the bars of size 1. That leaves 11 − 9 = 2 more irreducibles.

The sizes squared must add to 27, leaving 27 − 9 = 18 for those two. Step 2's argument applies to any irreducible of size $`d`$ on which the centre acts nontrivially: its character vanishes off the centre, so its average squared size is $`3d^2/27`$, and setting this to 1 gives $`d = 3`$. Two of size 3 make 9 + 9 = 18. The count closes with one irreducible per nontrivial phase.

### Step 5: the representation is induced from a maximal abelian subgroup

The members $`(a, 0, c)`$ form an abelian subgroup $`A`$ of 9 members: no shift steps, so no extra phases. No bigger abelian subgroup exists. The Induced representations card shows Mackey's recipe failing when it starts from the centre, which has no complement. Starting from $`A`$ works: $`A`$ is normal, and the shift steps $`(0, b, 0)`$ are a complement to it. Its character $`\chi(a, 0, c) = \omega^c`$ turns the phase and ignores the clock.

**Inducing** builds a representation of the whole group from $`\chi`$, on functions over the 3 cosets of $`A`$ ([Induced representations](10-induced-representations-and-the-mackey-machine.md)). Frobenius's formula gives its character as an average of $`\chi`$ over conjugates landing in $`A`$. The code computes that formula on all 27 members and it agrees with the trace of $`\rho`$ every time. The levels 0, 1, 2 are the three cosets; the clock is $`\chi`$ read on each; the shift moves between cosets.

On the real line the same recipe induces $`e^{i\hbar c}`$ from the abelian subgroup of members $`(a, 0, c)`$. The cosets form a line, the $`x`$-axis, and the induced space is $`L^2(\mathbb{R})`$. This is Mackey's route to Schrödinger's representation.

Concretely, write $`f(x)`$ for the function's value at the member $`(0, -x/\hbar, 0)`$, one per coset. The member $`(a, b, c)`$ reads it at $`(0, -x/\hbar, 0)\cdot(a, b, c) = (a,\ 0,\ c - ab + ax/\hbar)\cdot(0,\ b - x/\hbar,\ 0)`$. The first factor lies in the subgroup, where the character gives $`e^{i\hbar c}\, e^{ia(x - b\hbar)}`$; the second is the member chosen for the point $`x - b\hbar`$. So $`(\pi(a, b, c)f)(x) = e^{i\hbar c}\, e^{ia(x - b\hbar)}\, f(x - b\hbar)`$, the formula of Step 6. Both groups have modular function 1, so the square-root factor of unitary induction is 1.

### Step 6: the real Heisenberg group

The real Heisenberg group $`H(\mathbb{R})`$ is the same triple product with real $`a, b, c`$. Its Lie algebra is the strictly upper triangular 3 by 3 matrices, with basis $`E_{12}, E_{23}, E_{13}`$ and the one nonzero bracket $`[E_{12}, E_{23}] = E_{13}`$. A representation sends these to $`iQ`$, $`-iP`$ and a multiple of the identity, and the bracket becomes $`[Q, P] = i\hbar`$.

The Schrödinger representation is

```math
(\pi_\hbar(a, b, c) f)(x) = e^{i\hbar c}\, e^{ia(x - b\hbar)}\, f(x - b\hbar) .
```

**Read it aloud:** modulate the wave by $`e^{iax}`$, slide the result right by $`b\hbar`$, and turn the phase by $`\hbar c`$.

The code checks both forms at $`\hbar = 1`$ on the bell-shaped wave $`f(x) = e^{-x^2/2}`$ at $`x = 0.3`$. Applying the two unitaries in both orders with $`s = 0.5`$, $`t = 2`$ gives the ratio 0.540302 + 0.841471i, which is $`e^{i\hbar st} = e^{i}`$. Taking slopes by central differences gives $`([Q, P]f)/f = i`$ to six decimals.

<details>
<summary>The real theorem, stated precisely, and the shape of its proof</summary>

**Stone-von Neumann (Stone 1930, von Neumann 1931).** Let $`s \mapsto T(s)`$ and $`t \mapsto M(t)`$ be continuous one-parameter groups of unitary operators on a separable Hilbert space (a complete space of vectors with lengths and angles, having a countable basis), obeying

$`\displaystyle T(s)\,M(t) = e^{i\hbar st}\, M(t)\, T(s), \qquad \hbar \neq 0 .`$

Then the space splits into a sum of $`m`$ pieces at right angles, $`m`$ finite or countably infinite, and on each piece the pair is unitarily equivalent to $`e^{isP}`$ and $`e^{itQ}`$ on $`L^2(\mathbb{R})`$. In group language: every irreducible unitary representation of $`H(\mathbb{R})`$ with $`\pi(0,0,c) = e^{i\hbar c}`$ is equivalent to $`\pi_\hbar`$.

The proof follows Step 0. By Stone's theorem, $`M(t) = e^{itQ}`$ for one self-adjoint $`Q`$, which has a spectral measure, a way of assigning a projection to every set of positions. The Weyl relation says $`T(s)`$ carries that measure to its translate by $`s\hbar`$. A measure class that is the same under every translation is Lebesgue's, with constant multiplicity $`m`$, which yields $`m`$ copies of $`L^2(\mathbb{R})`$. Von Neumann's own proof averages $`T(s)M(t)`$ against a Gaussian to build the projection onto a "ground state", the analogue of $`P_0`$ above. Full proofs: Hall, chapter 14; Folland, chapter 1.

</details>

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| one third of a turn | $`\omega = \cos 120^\circ + i \sin 120^\circ`$ | −0.5 + 0.866025i |
| group size | 3 choices each for $`a`$, $`b`$, $`c`$ | 27 |
| centre and commutators | $`(0, 0, ab' - a'b)`$ | the 3 members $`(0, 0, c)`$ |
| one-dimensional representations | 27 members / 3 commutators | 9 |
| conjugacy classes | 3 central + 24 in classes of 3 | 11 |
| irreducibles left over | 11 − 9 | 2, of size 3 |
| trace of $`\rho(0,0,1)`$ | $`3\omega`$ | −1.5 + 2.598076i |
| trace of $`\rho(1, 0, 0)`$, $`\rho(0, 1, 0)`$ | Step 2: not central | 0 |
| sizes squared | $`9 \times 1 + 2 \times 9`$ | **27** |
| copies in $`\rho \oplus \rho`$ | eigenspaces of $`Z`$ of sizes 2, 2, 2 | **m = 2** |

The 27 members are fully accounted for: 9 one-dimensional representations for $`\hbar = 0`$, and one irreducible of size 3 for each of the two nonzero "Planck's constants" $`\omega`$ and $`\omega^2`$.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Allow $`\hbar = 0`$, so $`ZX = XZ`$ | 9 different one-dimensional representations | With no phase, nothing links clock to shift |
| Drop irreducibility | $`\rho \oplus \rho`$: $`\langle\chi,\chi\rangle`$ = 4, eigenspaces 2, 2, 2 | Uniqueness holds only up to the number of copies |
| Integers mod 4, centre acting by $`(-1)^c`$ | 4 different irreducibles of size 2; traces +2 and −2 at $`(2, 0, 0)`$ | The phase pairing has a kernel: $`(2, 0, 0)`$ and $`(0, 2, 0)`$ act as central, each free to be +1 or −1 |

The code prints all three.

---

## Code, from first principles, and it actually runs

The scripts build the 27-element group and the 3 by 3 clock and shift with no library maths beyond cos, sin, exp and π. They reach the answer "one irreducible for each nonzero phase" by three independent roads: the character of $`\rho`$ (average squared size 1); a brute-force count of conjugacy classes and commutators (11 classes, 9 + 9 + 9 = 27); and Frobenius's induced character from $`A`$, compared on all 27 members. They then run Step 3's proof as an algorithm on a second pair and on the house matrix, compute every row of What breaks, and check the real-line Weyl relation, by applying the slide and the modulation to a wave in both orders, and $`[Q, P] = i\hbar`$ by finite differences.

### Python

```python
# The Heisenberg group and Stone-von Neumann -- the check behind the card.
# Standard library only: complex numbers are Python's own, every matrix
# product is written out.  The group is triples (a, b, c) of whole numbers
# mod 3 with (a,b,c)(x,y,z) = (a+x, b+y, c+z+a*y); X shifts, Z is the clock.
from math import cos, sin, pi, exp

def mul(A, B):
    return [[sum(A[i][k] * B[k][j] for k in range(len(B))) for j in range(len(B[0]))]
            for i in range(len(A))]

def mpow(A, k):
    out = [[complex(i == j) for j in range(len(A))] for i in range(len(A))]
    for _ in range(k):
        out = mul(out, A)
    return out

def scale(s, A):
    return [[s * x for x in row] for row in A]

def close(A, B):
    return all(abs(x - y) < 1e-12 for ra, rb in zip(A, B) for x, y in zip(ra, rb))

def tr(A):
    return sum(A[i][i] for i in range(len(A)))

def c(z):                                   # one fixed format for a complex number
    return f"{round(z.real, 6) + 0.0:+.6f}{round(z.imag, 6) + 0.0:+.6f}i"

def yn(claim):
    return "yes" if claim else "no"

def group(n):
    els = [(a, b, k) for a in range(n) for b in range(n) for k in range(n)]
    op = lambda g, h: ((g[0] + h[0]) % n, (g[1] + h[1]) % n, (g[2] + h[2] + g[0] * h[1]) % n)
    inv = lambda g: ((-g[0]) % n, (-g[1]) % n, (g[0] * g[1] - g[2]) % n)
    return els, op, inv

def is_rep(rep, els, op):                   # rep(g h) = rep(g) rep(h) for every pair
    return all(close(rep(op(g, h)), mul(rep(g), rep(h))) for g in els for h in els)

def pairing(rep1, rep2, els):               # character inner product (1/|G|) sum tr1 conj(tr2)
    return sum(tr(rep1(g)) * tr(rep2(g)).conjugate() for g in els) / len(els)

w = complex(cos(2 * pi / 3), sin(2 * pi / 3))
X = [[complex(i == (j + 1) % 3) for j in range(3)] for i in range(3)]      # X e_j = e_(j+1)
Z = [[complex(i == j) * w ** j for j in range(3)] for i in range(3)]       # Z e_j = w^j e_j
G, op, inv = group(3)
rho = lambda g, k=1: scale(w ** (k * g[2]), mul(mpow(X, g[1]), mpow(Z, (k * g[0]) % 3)))
rho2 = lambda g: rho(g, 2)                                                 # the complex conjugate
print(f"omega = {c(w)}; group size {len(G)}")
print(f"ZX = omega XZ: {yn(close(mul(Z, X), scale(w, mul(X, Z))))}")
print(f"rho and its conjugate respect all {len(G) ** 2} products: {yn(is_rep(rho, G, op))} {yn(is_rep(rho2, G, op))}")
n11, n12 = pairing(rho, rho, G), pairing(rho, rho2, G)
print(f"<chi,chi> = {n11.real:.6f} (irreducible); <chi,conj chi> = {abs(n12):.6f} (different)")
centre = [g for g in G if all(op(g, h) == op(h, g) for h in G)]
comms = sorted({op(op(g, h), op(inv(g), inv(h))) for g in G for h in G})
classes = {frozenset(op(op(h, g), inv(h)) for h in G) for g in G}
print(f"centre {centre}; commutators {comms}")
print(f"conjugacy classes {len(classes)}; one-dimensional characters {len(G) // len(comms)}")
n1 = len(G) // len(comms)                                                  # sizes from counts, Step 4:
dims = [1] * n1 + [round((len(G) / len(centre)) ** 0.5)] * (len(classes) - n1)  # d^2 = |G| / |centre|
print(f"irreducibles {len(dims)} = classes {len(classes)}; sum of squares {sum(d * d for d in dims)}")
A = [g for g in G if g[1] == 0]                                            # maximal abelian subgroup
chi = lambda g: w ** g[2]
induced = lambda g: sum(chi(op(op(inv(h), g), h)) for h in G if op(op(inv(h), g), h)[1] == 0) / len(A)
print(f"induced from A = (a, 0, c), {len(A)} elements: character agrees on all 27: "
      f"{yn(all(abs(induced(g) - tr(rho(g))) < 1e-12 for g in G))}")
for g in [(0, 0, 0), (0, 0, 1), (0, 0, 2), (1, 0, 0), (0, 1, 0)]:
    print(f"  trace of rho{g} = {c(tr(rho(g)))}")

def intertwiner(Xp, Zp):                    # the proof as an algorithm
    n = len(Xp)
    proj = scale(1 / 3, [[sum(mpow(Zp, k)[i][j] for k in range(3)) for j in range(n)] for i in range(n)])
    m = round(tr(proj).real)                # multiplicity: the eigenvalue-1 space's size
    col = next(j for j in range(n) if any(abs(proj[i][j]) > 1e-9 for i in range(n)))
    v = [proj[i][col] for i in range(n)]
    v = [x / sum(abs(y) ** 2 for y in v) ** 0.5 for x in v]
    cols = [[sum(mpow(Xp, j)[i][k] * v[k] for k in range(n)) for i in range(n)] for j in range(3)]
    return m, [[cols[j][i] for j in range(3)] for i in range(n)]

Xinv = mpow(X, 2)
m, U = intertwiner(Z, Xinv)                 # a second pair: X' = Z, Z' = X^-1
Ustar = [[U[j][i].conjugate() for j in range(3)] for i in range(3)]
F = [[w ** (i * j) / 3 ** 0.5 for j in range(3)] for i in range(3)]
print(f"second pair X' = Z, Z' = X^-1 obeys Z'X' = omega X'Z': {yn(close(mul(Xinv, Z), scale(w, mul(Z, Xinv))))}")
print(f"intertwiner U, multiplicity {m}; U*U = I: {yn(close(mul(Ustar, U), mpow(X, 0)))}")
print(f"U X = X' U: {yn(close(mul(U, X), mul(Z, U)))}; U Z = Z' U: {yn(close(mul(U, Z), mul(Xinv, U)))}")
print(f"U equals the discrete Fourier transform: {yn(close(U, F))}; U[1][1] = {c(U[1][1])}")
Zg, Xg = rho((2, 1, 0)), rho((1, 1, 0))     # house matrix [[2, 1], [1, 1]] moves (1,0), (0,1)
mg, Ug = intertwiner(Xg, Zg)
Ugs = [[Ug[j][i].conjugate() for j in range(3)] for i in range(3)]
okg = close(mul(Zg, Xg), scale(w, mul(Xg, Zg))) and close(mul(Ug, X), mul(Xg, Ug)) and close(mul(Ug, Z), mul(Zg, Ug))
print(f"house matrix [[2, 1], [1, 1]] mod 3, det {(2 * 1 - 1 * 1) % 3}: new pair obeys the rule and "
      f"is intertwined: {yn(okg)}; multiplicity {mg}; unitary: {yn(close(mul(Ugs, Ug), mpow(X, 0)))}")
dsum = lambda A, B: [r + [0j] * 3 for r in A] + [[0j] * 3 + r for r in B]
X6, Z6 = dsum(X, X), dsum(Z, Z)
eig = [round(tr(scale(1 / 3, [[sum(w ** (-e * k) * mpow(Z6, k)[i][j] for k in range(3))
       for j in range(6)] for i in range(6)])).real) for e in range(3)]
print(f"breaks 1, rho + rho: <chi,chi> = {pairing(lambda g: dsum(rho(g), rho(g)), lambda g: dsum(rho(g), rho(g)), G).real:.6f}; "
      f"eigenspaces of Z {eig}; multiplicity {intertwiner(X6, Z6)[0]}")
chars1 = [(lambda e, f: (lambda g: [[w ** (e * g[0] + f * g[1])]]))(e, f) for e in range(3) for f in range(3)]
gram1 = [[pairing(s, t, G) for t in chars1] for s in chars1]               # centre acts trivially
ok1 = all(is_rep(t, G, op) for t in chars1)
print(f"breaks 2, hbar = 0 (ZX = XZ): {len(chars1)} one-dimensional representations: {yn(ok1)}; "
      f"Gram matrix is I: {yn(all(abs(gram1[i][j] - (i == j)) < 1e-12 for i in range(9) for j in range(9)))}")
G4, op4, _ = group(4)
X2, Z2 = [[0j, 1], [1, 0j]], [[1, 0j], [0j, -1]]
base = lambda g: scale((-1) ** g[2], mul(mpow(X2, g[1]), mpow(Z2, g[0])))
twists = [(lambda e, f: (lambda g: scale(1j ** (e * g[0] + f * g[1]), base(g))))(e, f)
          for e in range(2) for f in range(2)]
gram = [[pairing(s, t, G4) for t in twists] for s in twists]
print(f"breaks 3, mod 4, centre acting by (-1)^c: 4 two-dimensional representations: "
      f"{yn(all(is_rep(t, G4, op4) for t in twists))}; Gram matrix is I: "
      f"{yn(all(abs(gram[i][j] - (i == j)) < 1e-12 for i in range(4) for j in range(4)))}")
print(f"  trace at (2,0,0): {c(tr(twists[0]((2, 0, 0))))} vs {c(tr(twists[2]((2, 0, 0))))}")
hb, s, t, x, h = 1.0, 0.5, 2.0, 0.3, 1e-4                                  # the real line, hbar = 1
f = lambda y: complex(exp(-y * y / 2))
slide = lambda g: (lambda y: g(y + s * hb))                                # e^{isP}: slide by s hbar
modulate = lambda g: (lambda y: complex(cos(t * y), sin(t * y)) * g(y))    # e^{itQ}: times e^{ity}
VU, UV = slide(modulate(f))(x), modulate(slide(f))(x)                      # both orders, at x
Pf = lambda g, y: -1j * hb * (g(y + h) - g(y - h)) / (2 * h)
QPf, PQf = x * Pf(f, x), Pf(lambda y: y * f(y), x)
print(f"Weyl: ratio {c(VU / UV)}; e^(i hbar s t) = {c(complex(cos(hb * s * t), sin(hb * s * t)))}")
print(f"[Q,P]f / f at x = 0.3 by differences: {c((QPf - PQf) / f(x))}; i hbar = {c(1j * hb)}")
assert close(mul(Z, X), scale(w, mul(X, Z))) and is_rep(rho, G, op) and is_rep(rho2, G, op)
assert abs(n11 - 1) < 1e-12 and abs(n12) < 1e-12                          # irreducible, inequivalent
assert len(centre) == 3 and comms == centre and len(classes) == 11 == len(dims)
assert sum(d * d for d in dims) == len(G) and dims[-1] == len(X)           # 9 x 1 + 2 x 9 = 27
assert all(abs(induced(g) - tr(rho(g))) < 1e-12 for g in G)                # induced = Schrodinger
assert m == 1 and close(mul(U, X), mul(Z, U)) and close(mul(U, Z), mul(Xinv, U)) and close(U, F)
assert okg and mg == 1 and close(mul(Ugs, Ug), mpow(X, 0))
assert eig == [2, 2, 2] and ok1 and all(abs(gram[i][j] - (i == j)) < 1e-12 for i in range(4) for j in range(4))
assert abs(VU / UV - complex(cos(hb * s * t), sin(hb * s * t))) < 1e-12 and abs((QPf - PQf) / f(x) - 1j * hb) < 1e-6
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
omega = -0.500000+0.866025i; group size 27
ZX = omega XZ: yes
rho and its conjugate respect all 729 products: yes yes
<chi,chi> = 1.000000 (irreducible); <chi,conj chi> = 0.000000 (different)
centre [(0, 0, 0), (0, 0, 1), (0, 0, 2)]; commutators [(0, 0, 0), (0, 0, 1), (0, 0, 2)]
conjugacy classes 11; one-dimensional characters 9
irreducibles 11 = classes 11; sum of squares 27
induced from A = (a, 0, c), 9 elements: character agrees on all 27: yes
  trace of rho(0, 0, 0) = +3.000000+0.000000i
  trace of rho(0, 0, 1) = -1.500000+2.598076i
  trace of rho(0, 0, 2) = -1.500000-2.598076i
  trace of rho(1, 0, 0) = +0.000000+0.000000i
  trace of rho(0, 1, 0) = +0.000000+0.000000i
second pair X' = Z, Z' = X^-1 obeys Z'X' = omega X'Z': yes
intertwiner U, multiplicity 1; U*U = I: yes
U X = X' U: yes; U Z = Z' U: yes
U equals the discrete Fourier transform: yes; U[1][1] = -0.288675+0.500000i
house matrix [[2, 1], [1, 1]] mod 3, det 1: new pair obeys the rule and is intertwined: yes; multiplicity 1; unitary: yes
breaks 1, rho + rho: <chi,chi> = 4.000000; eigenspaces of Z [2, 2, 2]; multiplicity 2
breaks 2, hbar = 0 (ZX = XZ): 9 one-dimensional representations: yes; Gram matrix is I: yes
breaks 3, mod 4, centre acting by (-1)^c: 4 two-dimensional representations: yes; Gram matrix is I: yes
  trace at (2,0,0): +2.000000+0.000000i vs -2.000000+0.000000i
Weyl: ratio +0.540302+0.841471i; e^(i hbar s t) = +0.540302+0.841471i
[Q,P]f / f at x = 0.3 by differences: +0.000000+1.000000i; i hbar = +0.000000+1.000000i
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// The Heisenberg group and Stone-von Neumann -- the same check as the Python,
// in Rust.  No crates: complex numbers are a struct, every matrix product is
// written out.  The group is triples (a, b, c) of whole numbers mod n with
// (a,b,c)(x,y,z) = (a+x, b+y, c+z+a*y); X shifts, Z is the clock.
use std::f64::consts::PI;
use std::ops::{Add, Div, Mul, Sub};

#[derive(Clone, Copy, PartialEq)]
struct C { re: f64, im: f64 }
impl Add for C { type Output = C; fn add(self, o: C) -> C { C { re: self.re + o.re, im: self.im + o.im } } }
impl Sub for C { type Output = C; fn sub(self, o: C) -> C { C { re: self.re - o.re, im: self.im - o.im } } }
impl Mul for C { type Output = C;
    fn mul(self, o: C) -> C { C { re: self.re * o.re - self.im * o.im, im: self.re * o.im + self.im * o.re } } }
impl Div for C { type Output = C;
    fn div(self, o: C) -> C { let d = o.re * o.re + o.im * o.im; self * C { re: o.re / d, im: -o.im / d } } }
fn re(x: f64) -> C { C { re: x, im: 0.0 } }
fn cis(t: f64) -> C { C { re: t.cos(), im: t.sin() } }
impl C {
    fn conj(self) -> C { C { re: self.re, im: -self.im } }
    fn abs(self) -> f64 { (self.re * self.re + self.im * self.im).sqrt() }
    fn pow(self, k: i64) -> C { let mut o = re(1.0); for _ in 0..k { o = o * self } o }
}
type M = Vec<Vec<C>>;
type G = (i64, i64, i64);

fn mul(a: &M, b: &M) -> M {
    (0..a.len()).map(|i| (0..b[0].len()).map(|j| (0..b.len()).fold(re(0.0), |s, k| s + a[i][k] * b[k][j])).collect()).collect()
}
fn eye(n: usize) -> M { (0..n).map(|i| (0..n).map(|j| re((i == j) as i64 as f64)).collect()).collect() }
fn mpow(a: &M, k: i64) -> M { let mut o = eye(a.len()); for _ in 0..k { o = mul(&o, a) } o }
fn scale(s: C, a: &M) -> M { a.iter().map(|r| r.iter().map(|&x| s * x).collect()).collect() }
fn close(a: &M, b: &M) -> bool { a.iter().zip(b).all(|(ra, rb)| ra.iter().zip(rb).all(|(&x, &y)| (x - y).abs() < 1e-12)) }
fn tr(a: &M) -> C { (0..a.len()).fold(re(0.0), |s, i| s + a[i][i]) }
fn r6(x: f64) -> f64 { (x * 1e6).round() / 1e6 + 0.0 }
fn c(z: C) -> String { format!("{:+.6}{:+.6}i", r6(z.re), r6(z.im)) }
fn yn(b: bool) -> &'static str { if b { "yes" } else { "no" } }
fn group(n: i64) -> Vec<G> { let mut v = vec![]; for a in 0..n { for b in 0..n { for k in 0..n { v.push((a, b, k)) } } } v }
fn op(n: i64, g: G, h: G) -> G { ((g.0 + h.0) % n, (g.1 + h.1) % n, (g.2 + h.2 + g.0 * h.1) % n) }
fn inv(n: i64, g: G) -> G { ((n - g.0) % n, (n - g.1) % n, (g.0 * g.1 - g.2).rem_euclid(n)) }
fn is_rep(rep: &dyn Fn(G) -> M, els: &[G], n: i64) -> bool {
    els.iter().all(|&g| els.iter().all(|&h| close(&rep(op(n, g, h)), &mul(&rep(g), &rep(h)))))
}
fn pairing(r1: &dyn Fn(G) -> M, r2: &dyn Fn(G) -> M, els: &[G]) -> C {
    els.iter().fold(re(0.0), |s, &g| s + tr(&r1(g)) * tr(&r2(g)).conj()) / re(els.len() as f64)
}
fn is_identity(gram: &[Vec<C>]) -> bool {
    (0..gram.len()).all(|i| (0..gram.len()).all(|j| (gram[i][j] - re((i == j) as i64 as f64)).abs() < 1e-12))
}
fn intertwiner(xp: &M, zp: &M) -> (i64, M) {                 // the proof as an algorithm
    let n = xp.len();
    let pw: Vec<M> = (0..3).map(|k| mpow(zp, k)).collect();
    let proj: M = (0..n).map(|i| (0..n).map(|j| (pw[0][i][j] + pw[1][i][j] + pw[2][i][j]) / re(3.0)).collect()).collect();
    let m = tr(&proj).re.round() as i64;                     // multiplicity: the eigenvalue-1 space's size
    let col = (0..n).find(|&j| (0..n).any(|i| proj[i][j].abs() > 1e-9)).unwrap();
    let mut v: Vec<C> = (0..n).map(|i| proj[i][col]).collect();
    let norm = v.iter().map(|x| x.abs() * x.abs()).sum::<f64>().sqrt();
    v = v.iter().map(|&x| x / re(norm)).collect();
    let cols: Vec<Vec<C>> = (0..3).map(|j| { let xj = mpow(xp, j);
        (0..n).map(|i| (0..n).fold(re(0.0), |s, k| s + xj[i][k] * v[k])).collect() }).collect();
    (m, (0..n).map(|i| (0..3).map(|j| cols[j][i]).collect()).collect())
}
fn dsum(a: &M, b: &M) -> M {
    let z = vec![re(0.0); 3];
    a.iter().map(|r| [r.clone(), z.clone()].concat()).chain(b.iter().map(|r| [z.clone(), r.clone()].concat())).collect()
}

fn main() {
    let w = cis(2.0 * PI / 3.0);
    let x: M = (0..3).map(|i| (0..3).map(|j| re((i == (j + 1) % 3) as i64 as f64)).collect()).collect();
    let z: M = (0..3).map(|i| (0..3).map(|j| if i == j { w.pow(j as i64) } else { re(0.0) }).collect()).collect();
    let g3 = group(3);
    let rho_k = |g: G, k: i64| scale(w.pow(k * g.2), &mul(&mpow(&x, g.1), &mpow(&z, (k * g.0) % 3)));
    let rho = |g: G| rho_k(g, 1);
    let rho2 = |g: G| rho_k(g, 2);                                // the complex conjugate
    println!("omega = {}; group size {}", c(w), g3.len());
    println!("ZX = omega XZ: {}", yn(close(&mul(&z, &x), &scale(w, &mul(&x, &z)))));
    let (ok_a, ok_b) = (is_rep(&rho, &g3, 3), is_rep(&rho2, &g3, 3));
    println!("rho and its conjugate respect all {} products: {} {}", g3.len() * g3.len(), yn(ok_a), yn(ok_b));
    let (n11, n12) = (pairing(&rho, &rho, &g3), pairing(&rho, &rho2, &g3));
    println!("<chi,chi> = {:.6} (irreducible); <chi,conj chi> = {:.6} (different)", r6(n11.re), r6(n12.abs()));
    let centre: Vec<G> = g3.iter().copied().filter(|&g| g3.iter().all(|&h| op(3, g, h) == op(3, h, g))).collect();
    let mut comms: Vec<G> = vec![];
    for &g in &g3 { for &h in &g3 { let k = op(3, op(3, g, h), op(3, inv(3, g), inv(3, h))); if !comms.contains(&k) { comms.push(k) } } }
    comms.sort();
    let mut classes: Vec<Vec<G>> = vec![];
    for &g in &g3 {
        let mut cl: Vec<G> = g3.iter().map(|&h| op(3, op(3, h, g), inv(3, h))).collect();
        cl.sort(); cl.dedup();
        if !classes.contains(&cl) { classes.push(cl) }
    }
    let fmt_g = |v: &[G]| format!("[{}]", v.iter().map(|g| format!("({}, {}, {})", g.0, g.1, g.2)).collect::<Vec<_>>().join(", "));
    println!("centre {}; commutators {}", fmt_g(&centre), fmt_g(&comms));
    let one_dim = g3.len() / comms.len();
    println!("conjugacy classes {}; one-dimensional characters {}", classes.len(), one_dim);
    let big = ((g3.len() / centre.len()) as f64).sqrt().round() as usize;   // sizes from counts, Step 4: d^2 = |G| / |centre|
    let dims: Vec<usize> = [vec![1; one_dim], vec![big; classes.len() - one_dim]].concat();
    let sq: usize = dims.iter().map(|d| d * d).sum();
    println!("irreducibles {} = classes {}; sum of squares {}", dims.len(), classes.len(), sq);
    let a_len = g3.iter().filter(|g| g.1 == 0).count();          // maximal abelian subgroup
    let induced = |g: G| g3.iter().fold(re(0.0), |s, &h| { let k = op(3, op(3, inv(3, h), g), h);
        if k.1 == 0 { s + w.pow(k.2) } else { s } }) / re(a_len as f64);
    let ind_ok = g3.iter().all(|&g| (induced(g) - tr(&rho(g))).abs() < 1e-12);
    println!("induced from A = (a, 0, c), {} elements: character agrees on all 27: {}", a_len, yn(ind_ok));
    for g in [(0, 0, 0), (0, 0, 1), (0, 0, 2), (1, 0, 0), (0, 1, 0)] {
        println!("  trace of rho({}, {}, {}) = {}", g.0, g.1, g.2, c(tr(&rho(g))));
    }
    let xinv = mpow(&x, 2);
    let (m, u) = intertwiner(&z, &xinv);                          // a second pair: X' = Z, Z' = X^-1
    let ustar: M = (0..3).map(|i| (0..3).map(|j| u[j][i].conj()).collect()).collect();
    let f: M = (0..3).map(|i| (0..3).map(|j| w.pow((i * j) as i64) / re(3f64.sqrt())).collect()).collect();
    println!("second pair X' = Z, Z' = X^-1 obeys Z'X' = omega X'Z': {}", yn(close(&mul(&xinv, &z), &scale(w, &mul(&z, &xinv)))));
    println!("intertwiner U, multiplicity {}; U*U = I: {}", m, yn(close(&mul(&ustar, &u), &eye(3))));
    let (ux, uz) = (close(&mul(&u, &x), &mul(&z, &u)), close(&mul(&u, &z), &mul(&xinv, &u)));
    println!("U X = X' U: {}; U Z = Z' U: {}", yn(ux), yn(uz));
    println!("U equals the discrete Fourier transform: {}; U[1][1] = {}", yn(close(&u, &f)), c(u[1][1]));
    let (zg, xg) = (rho((2, 1, 0)), rho((1, 1, 0)));   // house matrix [[2, 1], [1, 1]] moves (1,0), (0,1)
    let (mg, ug) = intertwiner(&xg, &zg);
    let ugs: M = (0..3).map(|i| (0..3).map(|j| ug[j][i].conj()).collect()).collect();
    let okg = close(&mul(&zg, &xg), &scale(w, &mul(&xg, &zg))) && close(&mul(&ug, &x), &mul(&xg, &ug)) && close(&mul(&ug, &z), &mul(&zg, &ug));
    let unig = close(&mul(&ugs, &ug), &eye(3));
    println!("house matrix [[2, 1], [1, 1]] mod 3, det {}: new pair obeys the rule and is intertwined: {}; multiplicity {}; unitary: {}",
             (2 * 1 - 1 * 1) % 3, yn(okg), mg, yn(unig));
    let (x6, z6) = (dsum(&x, &x), dsum(&z, &z));
    let eig: Vec<i64> = (0..3).map(|e| { let pz: Vec<M> = (0..3).map(|k| scale(w.conj().pow(e * k), &mpow(&z6, k))).collect();
        ((0..6).fold(re(0.0), |s, i| s + pz[0][i][i] + pz[1][i][i] + pz[2][i][i]).re / 3.0).round() as i64 }).collect();
    let rr = |g: G| dsum(&rho(g), &rho(g));
    println!("breaks 1, rho + rho: <chi,chi> = {:.6}; eigenspaces of Z {:?}; multiplicity {}",
             r6(pairing(&rr, &rr, &g3).re), eig, intertwiner(&x6, &z6).0);
    let chars1: Vec<Box<dyn Fn(G) -> M>> = (0..3).flat_map(|e| (0..3).map(move |f2| {
        Box::new(move |g: G| vec![vec![w.pow(e * g.0 + f2 * g.1)]]) as Box<dyn Fn(G) -> M> })).collect();
    let gram1: Vec<Vec<C>> = chars1.iter().map(|s| chars1.iter().map(|t| pairing(&**s, &**t, &g3)).collect()).collect();
    let ok1 = chars1.iter().all(|t| is_rep(&**t, &g3, 3));
    println!("breaks 2, hbar = 0 (ZX = XZ): {} one-dimensional representations: {}; Gram matrix is I: {}",
             chars1.len(), yn(ok1), yn(is_identity(&gram1)));
    let g4 = group(4);
    let (x2, z2): (M, M) = (vec![vec![re(0.0), re(1.0)], vec![re(1.0), re(0.0)]], vec![vec![re(1.0), re(0.0)], vec![re(0.0), re(-1.0)]]);
    let base = |g: G| scale(re(-1.0).pow(g.2), &mul(&mpow(&x2, g.1), &mpow(&z2, g.0)));
    let twists: Vec<Box<dyn Fn(G) -> M + '_>> = (0..2).flat_map(|e| (0..2).map(move |f2| e * 2 + f2)).map(|ef: i64| {
        let base = &base; Box::new(move |g: G| scale(C { re: 0.0, im: 1.0 }.pow((ef / 2) * g.0 + (ef % 2) * g.1), &base(g))) as Box<dyn Fn(G) -> M> }).collect();
    let gram: Vec<Vec<C>> = twists.iter().map(|s| twists.iter().map(|t| pairing(&**s, &**t, &g4)).collect()).collect();
    let ok4 = twists.iter().all(|t| is_rep(&**t, &g4, 4));
    println!("breaks 3, mod 4, centre acting by (-1)^c: 4 two-dimensional representations: {}; Gram matrix is I: {}",
             yn(ok4), yn(is_identity(&gram)));
    println!("  trace at (2,0,0): {} vs {}", c(tr(&twists[0]((2, 0, 0)))), c(tr(&twists[2]((2, 0, 0)))));
    let (hb, s, t, xx, h) = (1.0f64, 0.5f64, 2.0f64, 0.3f64, 1e-4f64);   // the real line, hbar = 1
    let fun = |y: f64| re((-y * y / 2.0).exp());
    type Wave = Box<dyn Fn(f64) -> C>;
    let slide = move |g: Wave| -> Wave { Box::new(move |y: f64| g(y + s * hb)) };          // e^{isP}: slide by s hbar
    let modulate = move |g: Wave| -> Wave { Box::new(move |y: f64| cis(t * y) * g(y)) };   // e^{itQ}: times e^{ity}
    let (vu, uv) = (slide(modulate(Box::new(fun)))(xx), modulate(slide(Box::new(fun)))(xx));   // both orders, at x
    let pf = |g: &dyn Fn(f64) -> C, y: f64| C { re: 0.0, im: -hb } * (g(y + h) - g(y - h)) / re(2.0 * h);
    let (qpf, pqf) = (re(xx) * pf(&fun, xx), pf(&|y: f64| re(y) * fun(y), xx));
    let comm = (qpf - pqf) / fun(xx);
    println!("Weyl: ratio {}; e^(i hbar s t) = {}", c(vu / uv), c(cis(hb * s * t)));
    println!("[Q,P]f / f at x = 0.3 by differences: {}; i hbar = {}", c(comm), c(C { re: 0.0, im: hb }));
    assert!(close(&mul(&z, &x), &scale(w, &mul(&x, &z))) && ok_a && ok_b);
    assert!((n11 - re(1.0)).abs() < 1e-12 && n12.abs() < 1e-12);         // irreducible, inequivalent
    assert!(centre.len() == 3 && comms == centre && classes.len() == 11 && dims.len() == 11);
    assert!(sq == g3.len() && big == x.len());                           // 9 x 1 + 2 x 9 = 27
    assert!(ind_ok);                                                     // induced = Schrodinger
    assert!(m == 1 && ux && uz && close(&u, &f));
    assert!(okg && mg == 1 && unig);
    assert!(eig == vec![2, 2, 2] && ok1 && ok4 && is_identity(&gram));
    assert!((vu / uv - cis(hb * s * t)).abs() < 1e-12 && (comm - C { re: 0.0, im: hb }).abs() < 1e-6);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
omega = -0.500000+0.866025i; group size 27
ZX = omega XZ: yes
rho and its conjugate respect all 729 products: yes yes
<chi,chi> = 1.000000 (irreducible); <chi,conj chi> = 0.000000 (different)
centre [(0, 0, 0), (0, 0, 1), (0, 0, 2)]; commutators [(0, 0, 0), (0, 0, 1), (0, 0, 2)]
conjugacy classes 11; one-dimensional characters 9
irreducibles 11 = classes 11; sum of squares 27
induced from A = (a, 0, c), 9 elements: character agrees on all 27: yes
  trace of rho(0, 0, 0) = +3.000000+0.000000i
  trace of rho(0, 0, 1) = -1.500000+2.598076i
  trace of rho(0, 0, 2) = -1.500000-2.598076i
  trace of rho(1, 0, 0) = +0.000000+0.000000i
  trace of rho(0, 1, 0) = +0.000000+0.000000i
second pair X' = Z, Z' = X^-1 obeys Z'X' = omega X'Z': yes
intertwiner U, multiplicity 1; U*U = I: yes
U X = X' U: yes; U Z = Z' U: yes
U equals the discrete Fourier transform: yes; U[1][1] = -0.288675+0.500000i
house matrix [[2, 1], [1, 1]] mod 3, det 1: new pair obeys the rule and is intertwined: yes; multiplicity 1; unitary: yes
breaks 1, rho + rho: <chi,chi> = 4.000000; eigenspaces of Z [2, 2, 2]; multiplicity 2
breaks 2, hbar = 0 (ZX = XZ): 9 one-dimensional representations: yes; Gram matrix is I: yes
breaks 3, mod 4, centre acting by (-1)^c: 4 two-dimensional representations: yes; Gram matrix is I: yes
  trace at (2,0,0): +2.000000+0.000000i vs -2.000000+0.000000i
Weyl: ratio +0.540302+0.841471i; e^(i hbar s t) = +0.540302+0.841471i
[Q,P]f / f at x = 0.3 by differences: +0.000000+1.000000i; i hbar = +0.000000+1.000000i
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves Steps 2 and 3 for the phase $`\omega`$, and also for $`\omega^2`$, on unitary matrices of any size.

- Take unitary matrices $`X'`$, $`Z'`$ with $`Z'X' = \omega X'Z'`$ and $`X'^3 = Z'^3 = I`$. Then a unitary change of axes $`U`$ turns $`m`$ copies of the clock and shift into them.
- The clock and shift are irreducible: no subspace other than 0 and the whole space is kept by both.
- Suppose also that the space is not zero and the pair $`X'`$, $`Z'`$ is irreducible. Then $`m = 1`$, so the space has exactly 3 dimensions.
- The group has 27 members, and the inverse of $`(a, b, c)`$ is $`(-a, -b, ab - c)`$.
- Take members $`(a, b, c)`$ and $`(a', b', c')`$. Then their commutator is $`(0, 0, ab' - a'b)`$.
- The centre is the 3 members $`(0, 0, c)`$, and there are 11 conjugacy classes.
- The tally's arithmetic holds: $`9 \times 1^2 + 2 \times 3^2 = 27`$.

Characters, inducing, the Fourier example, the What breaks rows and the real line are left to the Python and Rust checks.

```lean
-- The Heisenberg group and Stone-von Neumann: a unitary pair X', Z' with Z'X' = ωX'Z' and X'^3 = Z'^3 = I, for a primitive cube root of unity ω, is copies of the irreducible clock and shift after a unitary change of axes, and exactly one copy when the pair is irreducible.
import Mathlib.LinearAlgebra.UnitaryGroup
import Mathlib.Data.Matrix.Block
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.Basic.Complex.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.IntervalCases

open Matrix

namespace HeisenbergStoneVonNeumann

/-- The shift on three levels: `X e_j = e_(j+1)`, with level 2 going back to level 0. -/
def shift : Matrix (Fin 3) (Fin 3) ℂ := Matrix.of fun i j => if i = j + 1 then 1 else 0

/-- The clock on three levels: `Z e_j = ω^j e_j`. -/
def clock (ω : ℂ) : Matrix (Fin 3) (Fin 3) ℂ := Matrix.diagonal fun j => ω ^ (j : ℕ)

/-- The fixed space of `Z'` inside Euclidean space. -/
noncomputable def fixSpace {ι : Type*} [Fintype ι] (Z' : Matrix ι ι ℂ) :
    Submodule ℂ (EuclideanSpace ℂ ι) where
  carrier := {v | Z' *ᵥ (WithLp.ofLp v) = WithLp.ofLp v}
  add_mem' := by
    intro a b ha hb
    simp only [Set.mem_ofPred_eq, WithLp.ofLp_add, mulVec_add] at *
    rw [ha, hb]
  zero_mem' := by simp
  smul_mem' := by
    intro c a ha
    simp only [Set.mem_ofPred_eq, WithLp.ofLp_smul, mulVec_smul] at *
    rw [ha]

lemma exists_orthonormal_frame {ι : Type*} [Fintype ι] (E : Submodule ℂ (EuclideanSpace ℂ ι)) :
    ∃ (m : ℕ) (v : Fin m → EuclideanSpace ℂ ι), Orthonormal ℂ v ∧ (∀ k, v k ∈ E) ∧
      ∀ x ∈ E, ∑ k, inner ℂ (v k) x • v k = x := by
  let b := stdOrthonormalBasis ℂ E
  refine ⟨_, fun k => (b k : EuclideanSpace ℂ ι), ?_, fun k => (b k).2, ?_⟩
  · exact b.orthonormal.comp_linearIsometry E.subtypeₗᵢ
  · intro x hx
    have := congrArg Subtype.val (b.sum_repr ⟨x, hx⟩)
    simpa [Submodule.coe_sum, b.repr_apply_apply, Submodule.coe_inner] using this

lemma exists_fixed_frame {ι : Type*} [Fintype ι] [DecidableEq ι]
    (Z' : Matrix ι ι ℂ) (hZh : Z'ᴴ = Z' ^ 2) (hZ3 : Z' ^ 3 = 1) :
    ∃ (m : ℕ) (V : Matrix ι (Fin m) ℂ), Vᴴ * V = 1 ∧ Z' * V = V ∧
      V * Vᴴ = (3 : ℂ)⁻¹ • (1 + Z' + Z' ^ 2) := by
  set P : Matrix ι ι ℂ := (3 : ℂ)⁻¹ • (1 + Z' + Z' ^ 2) with hP
  have hZ3' : Z' * Z' ^ 2 = 1 := by rw [← pow_succ']; exact hZ3
  have hZ4 : Z' ^ (2 * 2) = Z' := by
    rw [show 2 * 2 = 3 + 1 from rfl, pow_succ, hZ3, one_mul]
  have hPh : Pᴴ = P := by
    rw [hP, conjTranspose_smul, conjTranspose_add, conjTranspose_add, conjTranspose_one,
      conjTranspose_pow, hZh, ← pow_mul, hZ4]
    simp only [star_inv₀, star_ofNat]
    abel_nf
  have hZP : Z' * P = P := by
    rw [hP, mul_smul_comm]
    congr 1
    rw [mul_add, mul_add, mul_one, hZ3', ← sq]
    abel
  have hPfix : ∀ w : ι → ℂ, Z' *ᵥ w = w → P *ᵥ w = w := by
    intro w hw
    have hw2 : Z' ^ 2 *ᵥ w = w := by rw [sq, ← mulVec_mulVec, hw, hw]
    rw [hP, smul_mulVec, add_mulVec, add_mulVec, one_mulVec, hw, hw2]
    ext i
    simp only [Pi.smul_apply, Pi.add_apply, smul_eq_mul]
    ring
  obtain ⟨m, v, hon, hvE, hsum⟩ := exists_orthonormal_frame (fixSpace Z')
  refine ⟨m, Matrix.of fun i k => WithLp.ofLp (v k) i, ?_, ?_, ?_⟩
  · ext k k'
    have := (orthonormal_iff_ite.1 hon) k k'
    rw [EuclideanSpace.inner_eq_star_dotProduct] at this
    rw [Matrix.mul_apply, Matrix.one_apply, ← this, dotProduct]
    simp only [conjTranspose_apply, of_apply, Pi.star_apply]
    exact Finset.sum_congr rfl fun i _ => mul_comm _ _
  · ext i k
    have := congrFun (hvE k) i
    simpa [Matrix.mul_apply, mulVec, dotProduct] using this
  · ext i i'
    set e : ι → ℂ := Pi.single i' 1
    have hx : WithLp.toLp 2 (P *ᵥ e) ∈ fixSpace Z' := by
      show Z' *ᵥ (P *ᵥ e) = P *ᵥ e
      rw [mulVec_mulVec, hZP]
    have h := congrArg (fun y : EuclideanSpace ℂ ι => WithLp.ofLp y i) (hsum _ hx)
    simp only [WithLp.ofLp_sum, WithLp.ofLp_smul, Finset.sum_apply, Pi.smul_apply,
      smul_eq_mul, EuclideanSpace.inner_eq_star_dotProduct] at h
    have hin : ∀ k, (P *ᵥ e) ⬝ᵥ star (WithLp.ofLp (v k)) = star (WithLp.ofLp (v k) i') := by
      intro k
      rw [dotProduct_comm, dotProduct_mulVec, ← hPh, ← star_mulVec, hPfix _ (hvE k)]
      simp [e]
    simp only [hin] at h
    have hc : (P *ᵥ e) i = P i i' := by simp [e]
    rw [Matrix.mul_apply, ← hc, ← h]
    simp only [conjTranspose_apply, of_apply]
    exact Finset.sum_congr rfl fun k _ => mul_comm _ _

lemma conjTranspose_eq_sq_of_unitary {ι : Type*} [Fintype ι] [DecidableEq ι]
    (A : Matrix ι ι ℂ) (hA : A ∈ unitaryGroup ι ℂ) (hA3 : A ^ 3 = 1) : Aᴴ = A ^ 2 := by
  have hAu : Aᴴ * A = 1 := by
    rw [← star_eq_conjTranspose]; exact (mem_unitaryGroup_iff').1 hA
  calc Aᴴ = Aᴴ * A ^ 3 := by rw [hA3, mul_one]
    _ = (Aᴴ * A) * A ^ 2 := by rw [pow_succ', ← mul_assoc]
    _ = A ^ 2 := by rw [hAu, one_mul]

#print axioms exists_orthonormal_frame
#print axioms exists_fixed_frame
#print axioms conjTranspose_eq_sq_of_unitary

/-- **Stone-von Neumann over the integers mod 3.** Let `ω` be a primitive cube root of unity
(the centre acts by a nontrivial phase). Any pair of unitary matrices `X'`, `Z'` with
`Z'X' = ω X'Z'` and `X'^3 = Z'^3 = I` is the clock and shift seen in another basis, `m` copies
side by side: there is a unitary change of axes `U` (with `UᴴU = I` and `UUᴴ = I`) from `m`
copies of the three levels onto the space, carrying the shift to `X'` and the clock to `Z'`. -/
theorem unitary_clock_shift_pair_is_copies_of_clock_and_shift
    {ι : Type*} [Fintype ι] [DecidableEq ι] {ω : ℂ} (hω : IsPrimitiveRoot ω 3)
    (X' Z' : Matrix ι ι ℂ) (hX : X' ∈ unitaryGroup ι ℂ) (hZ : Z' ∈ unitaryGroup ι ℂ)
    (hrel : Z' * X' = ω • (X' * Z')) (hX3 : X' ^ 3 = 1) (hZ3 : Z' ^ 3 = 1) :
    ∃ (m : ℕ) (U : Matrix ι (Fin 3 × Fin m) ℂ),
      Uᴴ * U = 1 ∧ U * Uᴴ = 1 ∧
      U * blockDiagonal (fun _ : Fin m => shift) = X' * U ∧
      U * blockDiagonal (fun _ : Fin m => clock ω) = Z' * U := by
  have h3 : ω ^ 3 = 1 := hω.pow_eq_one
  have hsum : 1 + ω + ω ^ 2 = 0 := by
    have := hω.geom_sum_eq_zero (by norm_num : 1 < 3)
    simpa [Finset.sum_range_succ, add_assoc] using this
  have hXh := conjTranspose_eq_sq_of_unitary X' hX hX3
  have hZh := conjTranspose_eq_sq_of_unitary Z' hZ hZ3
  -- commuting powers
  have hcommZ : ∀ l : ℕ, Z' * X' ^ l = ω ^ l • (X' ^ l * Z') := by
    intro l
    induction l with
    | zero => simp
    | succ l ih =>
      rw [pow_succ, ← mul_assoc, ih, smul_mul_assoc, mul_assoc, hrel, mul_smul_comm, smul_smul,
        ← mul_assoc, pow_succ]
  have hcomm : ∀ k l : ℕ, Z' ^ k * X' ^ l = ω ^ (k * l) • (X' ^ l * Z' ^ k) := by
    intro k l
    induction k with
    | zero => simp
    | succ k ih =>
      rw [pow_succ', mul_assoc, ih, mul_smul_comm, ← mul_assoc, hcommZ, smul_mul_assoc, smul_smul,
        mul_assoc, ← pow_succ', ← pow_add]
      congr 2
      ring
  have hconj : ∀ a k b : ℕ, a + b = 3 → X' ^ a * Z' ^ k * X' ^ b = ω ^ (k * b) • Z' ^ k := by
    intro a k b hab
    rw [mul_assoc, hcomm, mul_smul_comm, ← mul_assoc, ← pow_add, hab, hX3, one_mul]
  obtain ⟨m, V, hVV, hZV, hVVh⟩ := exists_fixed_frame Z' hZh hZ3
  -- the off-diagonal blocks vanish
  have hAl : ∀ l : ℕ, Vᴴ * X' ^ l * V = ω ^ (2 * l) • (Vᴴ * X' ^ l * V) := by
    intro l
    calc Vᴴ * X' ^ l * V = (Z' * V)ᴴ * X' ^ l * (Z' * V) := by rw [hZV]
      _ = Vᴴ * (Z'ᴴ * X' ^ l * Z') * V := by rw [conjTranspose_mul]; simp only [Matrix.mul_assoc]
      _ = Vᴴ * (ω ^ (2 * l) • X' ^ l) * V := by
        have hZXZ : Z'ᴴ * X' ^ l * Z' = ω ^ (2 * l) • X' ^ l := by
          rw [hZh, hcomm 2 l, smul_mul_assoc, mul_assoc, ← pow_succ, hZ3, mul_one]
        rw [hZXZ]
      _ = ω ^ (2 * l) • (Vᴴ * X' ^ l * V) := by rw [Matrix.mul_smul, Matrix.smul_mul]
  have hA0 : ∀ l : ℕ, ω ^ (2 * l) ≠ 1 → Vᴴ * X' ^ l * V = 0 := by
    intro l hl
    have h := hAl l
    have : (1 - ω ^ (2 * l)) • (Vᴴ * X' ^ l * V) = 0 := by
      rw [sub_smul, one_smul, ← h, sub_self]
    exact (smul_eq_zero.1 this).resolve_left (sub_ne_zero.2 (Ne.symm hl))
  have hred : ∀ n : ℕ, Vᴴ * X' ^ n * V = if n % 3 = 0 then 1 else 0 := by
    intro n
    rw [pow_eq_pow_mod n hX3]
    have hlt : n % 3 < 3 := Nat.mod_lt _ (by norm_num)
    generalize n % 3 = r at hlt ⊢
    interval_cases r
    · simpa using hVV
    · simpa using hA0 1 (hω.pow_ne_one_of_pos_of_lt (by norm_num) (by norm_num))
    · have h4 : ω ^ (2 * 2) ≠ 1 := by
        rw [show 2 * 2 = 3 + 1 from rfl, pow_succ, h3, one_mul]
        exact hω.ne_one (by norm_num)
      simpa using hA0 2 h4
  have key : ∀ j j' : Fin 3, (X' ^ (j : ℕ) * V)ᴴ * (X' ^ (j' : ℕ) * V) = if j = j' then 1 else 0 := by
    intro j j'
    have : (X' ^ (j : ℕ) * V)ᴴ * (X' ^ (j' : ℕ) * V) = Vᴴ * X' ^ (2 * (j : ℕ) + j') * V := by
      rw [conjTranspose_mul, conjTranspose_pow, hXh, ← pow_mul, pow_add]
      simp only [Matrix.mul_assoc]
    rw [this, hred]
    fin_cases j <;> fin_cases j' <;> simp
  let U : Matrix ι (Fin 3 × Fin m) ℂ := Matrix.of fun i jk => (X' ^ (jk.1 : ℕ) * V) i jk.2
  have hUc : ∀ (A : Matrix ι ι ℂ) i j k, (A * U) i (j, k) = (A * (X' ^ (j : ℕ) * V)) i k := by
    intro A i j k
    rfl
  have hUb : ∀ (M : Matrix (Fin 3) (Fin 3) ℂ) i j k,
      (U * blockDiagonal (fun _ : Fin m => M)) i (j, k) = ∑ j' : Fin 3, (X' ^ (j' : ℕ) * V) i k * M j' j := by
    intro M i j k
    simp [U, Matrix.mul_apply, blockDiagonal_apply, Fintype.sum_prod_type]
  refine ⟨m, U, ?_, ?_, ?_, ?_⟩
  · ext ⟨j, k⟩ ⟨j', k'⟩
    have e1 : (Uᴴ * U) (j, k) (j', k') = ((X' ^ (j : ℕ) * V)ᴴ * (X' ^ (j' : ℕ) * V)) k k' := by
      rfl
    rw [e1, key]
    by_cases hj : j = j'
    · subst hj; simp [Matrix.one_apply]
    · simp [hj]
  · have e2 : U * Uᴴ = ∑ j : Fin 3, (X' ^ (j : ℕ) * V) * (X' ^ (j : ℕ) * V)ᴴ := by
      ext i i'
      rw [Matrix.mul_apply, Fintype.sum_prod_type, Matrix.sum_apply]
      rfl
    have hterm : ∀ a b : ℕ, a + b = 3 → (X' ^ a)ᴴ = X' ^ b →
        (X' ^ a * V) * (X' ^ a * V)ᴴ =
          (3 : ℂ)⁻¹ • (ω ^ (0 * b) • Z' ^ 0 + ω ^ (1 * b) • Z' ^ 1 + ω ^ (2 * b) • Z' ^ 2) := by
      intro a b hab hab'
      rw [conjTranspose_mul, hab', Matrix.mul_assoc, ← Matrix.mul_assoc V, hVVh, ← Matrix.mul_assoc,
        mul_smul_comm, smul_mul_assoc,
        show (1 : Matrix ι ι ℂ) + Z' + Z' ^ 2 = Z' ^ 0 + Z' ^ 1 + Z' ^ 2 by simp,
        mul_add, mul_add, add_mul, add_mul, hconj a 0 b hab, hconj a 1 b hab, hconj a 2 b hab]
    rw [e2, Fin.sum_univ_three]
    simp only [Fin.val_zero, Fin.val_one, Fin.val_two]
    rw [hterm 0 3 rfl (by simp [hX3]), hterm 1 2 rfl (by rw [pow_one, hXh]),
      hterm 2 1 rfl (by rw [conjTranspose_pow, hXh, ← pow_mul, show 2 * 2 = 3 + 1 from rfl,
        pow_succ, hX3, one_mul, pow_one])]
    simp only [pow_zero, pow_one, zero_mul, one_mul, mul_one, one_smul]
    linear_combination (norm := module) hsum • ((3 : ℂ)⁻¹ • Z' + (3 : ℂ)⁻¹ • Z' ^ 2) +
      h3 • ((3 : ℂ)⁻¹ • Z' + ((3 : ℂ)⁻¹ * (ω ^ 3 + 1 + ω)) • Z' ^ 2)
  · ext i ⟨j, k⟩
    rw [hUb, hUc, ← Matrix.mul_assoc, ← pow_succ']
    fin_cases j <;> simp [shift, hX3]
  · ext i ⟨j, k⟩
    rw [hUb, hUc, ← Matrix.mul_assoc, hcommZ, Matrix.smul_mul, Matrix.mul_assoc, hZV]
    fin_cases j <;> simp [clock, diagonal, mul_comm]

/-- **The clock and shift are irreducible.** For a primitive cube root of unity `ω`, the only
subspaces of `ℂ³` kept by both the shift and the clock are `0` and the whole space. -/
theorem clock_and_shift_are_irreducible {ω : ℂ} (hω : IsPrimitiveRoot ω 3)
    (W : Submodule ℂ (Fin 3 → ℂ))
    (hXW : ∀ v ∈ W, shift *ᵥ v ∈ W) (hZW : ∀ v ∈ W, clock ω *ᵥ v ∈ W) :
    W = ⊥ ∨ W = ⊤ := by
  have h3 : ω ^ 3 = 1 := hω.pow_eq_one
  have hsum : 1 + ω + ω ^ 2 = 0 := by
    have := hω.geom_sum_eq_zero (by norm_num : 1 < 3)
    simpa [Finset.sum_range_succ, add_assoc] using this
  by_cases hW : W = ⊥
  · exact Or.inl hW
  right
  obtain ⟨v, hvW, hv0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hW
  have hc1 := hZW v hvW
  have hc2 := hZW _ hc1
  have hcomb : ∀ a b : ℂ, v + a • (clock ω *ᵥ v) + b • (clock ω *ᵥ (clock ω *ᵥ v)) ∈ W :=
    fun a b => W.add_mem (W.add_mem hvW (W.smul_mem a hc1)) (W.smul_mem b hc2)
  have hsingle : ∀ j : Fin 3, Pi.single j (v j) ∈ W := by
    intro j
    fin_cases j
    · have h := W.smul_mem (3 : ℂ)⁻¹ (hcomb 1 1)
      convert h using 1
      funext i
      fin_cases i <;> simp [clock, mulVec_diagonal]
      · ring
      · linear_combination v 1 * hsum
      · linear_combination v 2 * hsum + (ω * v 2) * h3
    · have h := W.smul_mem (3 : ℂ)⁻¹ (hcomb (ω ^ 2) ω)
      convert h using 1
      funext i
      fin_cases i <;> simp [clock, mulVec_diagonal]
      · linear_combination v 0 * hsum
      · linear_combination (-2 / 3 * v 1) * h3
      · linear_combination v 2 * hsum + (v 2 * (ω + ω ^ 2)) * h3
    · have h := W.smul_mem (3 : ℂ)⁻¹ (hcomb ω (ω ^ 2))
      convert h using 1
      funext i
      fin_cases i <;> simp [clock, mulVec_diagonal]
      · linear_combination v 0 * hsum
      · linear_combination v 1 * hsum + (ω * v 1) * h3
      · linear_combination (-(1 / 3) * v 2 * (ω ^ 3 + 2)) * h3
  have hstep : ∀ j : Fin 3, Pi.single j (1 : ℂ) ∈ W → Pi.single (j + 1) (1 : ℂ) ∈ W := by
    intro j hj
    have h := hXW _ hj
    convert h using 1
    ext i
    simp [shift, Pi.single_apply]
  obtain ⟨j, hj⟩ : ∃ j, v j ≠ 0 := by
    by_contra h
    exact hv0 (funext fun j => not_not.1 fun hj => h ⟨j, hj⟩)
  have hj1 : Pi.single j (1 : ℂ) ∈ W := by
    have h := W.smul_mem (v j)⁻¹ (hsingle j)
    convert h using 1
    rw [← Pi.single_smul, smul_eq_mul, inv_mul_cancel₀ hj]
  have hall : ∀ i : Fin 3, Pi.single i (1 : ℂ) ∈ W := by
    intro i
    fin_cases j <;> fin_cases i <;>
      first
      | exact hj1
      | simpa using hstep _ hj1
      | simpa using hstep _ (hstep _ hj1)
  rw [eq_top_iff]
  intro x _
  rw [← Finset.univ_sum_single x]
  refine W.sum_mem fun i _ => ?_
  have h := W.smul_mem (x i) (hall i)
  convert h using 1
  rw [← Pi.single_smul, smul_eq_mul, mul_one]

/-- **Exactly one irreducible for each nontrivial phase.** If a unitary pair `X'`, `Z'` with
`Z'X' = ω X'Z'` and `X'^3 = Z'^3 = I` is irreducible (no subspace other than `0` and the whole
space is kept by both), then it is the clock and shift themselves after one unitary change of
axes `U`: one copy, so the space has exactly three dimensions. -/
theorem irreducible_unitary_pair_is_clock_and_shift
    {ι : Type*} [Fintype ι] [DecidableEq ι] [Nonempty ι] {ω : ℂ} (hω : IsPrimitiveRoot ω 3)
    (X' Z' : Matrix ι ι ℂ) (hX : X' ∈ unitaryGroup ι ℂ) (hZ : Z' ∈ unitaryGroup ι ℂ)
    (hrel : Z' * X' = ω • (X' * Z')) (hX3 : X' ^ 3 = 1) (hZ3 : Z' ^ 3 = 1)
    (hirr : ∀ W : Submodule ℂ (ι → ℂ), (∀ v ∈ W, X' *ᵥ v ∈ W) → (∀ v ∈ W, Z' *ᵥ v ∈ W) →
      W = ⊥ ∨ W = ⊤) :
    ∃ U : Matrix ι (Fin 3) ℂ,
      Uᴴ * U = 1 ∧ U * Uᴴ = 1 ∧ U * shift = X' * U ∧ U * clock ω = Z' * U := by
  obtain ⟨m, U, hUU, hUU', hUX, hUZ⟩ :=
    unitary_clock_shift_pair_is_copies_of_clock_and_shift hω X' Z' hX hZ hrel hX3 hZ3
  -- `m ≠ 0`
  have hm0 : m ≠ 0 := by
    rintro rfl
    obtain ⟨i⟩ := ‹Nonempty ι›
    have := congrFun (congrFun hUU' i) i
    simp [Matrix.mul_apply] at this
  -- `m ≤ 1`, by irreducibility
  have hm1 : m ≤ 1 := by
    by_contra hm
    push Not at hm
    let k0 : Fin m := ⟨0, by omega⟩
    let k1 : Fin m := ⟨1, hm⟩
    let S : Submodule ℂ (Fin 3 × Fin m → ℂ) :=
      { carrier := {y | ∀ jk : Fin 3 × Fin m, jk.2 ≠ k0 → y jk = 0}
        add_mem' := fun ha hb jk h => by simp [ha jk h, hb jk h]
        zero_mem' := fun jk _ => rfl
        smul_mem' := fun c y hy jk h => by simp [hy jk h] }
    have hB : ∀ (M : Matrix (Fin 3) (Fin 3) ℂ), ∀ y ∈ S, blockDiagonal (fun _ : Fin m => M) *ᵥ y ∈ S := by
      intro M y hy jk h
      simp only [mulVec, dotProduct, Fintype.sum_prod_type, blockDiagonal_apply]
      refine Finset.sum_eq_zero fun j' _ => Finset.sum_eq_zero fun k' _ => ?_
      by_cases hk : jk.2 = k'
      · subst hk; simp [hy (j', jk.2) h]
      · simp [hk]
    let W : Submodule ℂ (ι → ℂ) := S.map U.mulVecLin
    have hinv : ∀ (A : Matrix ι ι ℂ) (M : Matrix (Fin 3) (Fin 3) ℂ),
        U * blockDiagonal (fun _ : Fin m => M) = A * U → ∀ v ∈ W, A *ᵥ v ∈ W := by
      intro A M hAM v hv
      obtain ⟨y, hy, rfl⟩ := hv
      refine ⟨blockDiagonal (fun _ : Fin m => M) *ᵥ y, hB M y hy, ?_⟩
      simp only [mulVecLin_apply, mulVec_mulVec, hAM]
    have hinj : ∀ y, Uᴴ *ᵥ (U *ᵥ y) = y := by
      intro y; rw [mulVec_mulVec, hUU, one_mulVec]
    rcases hirr W (hinv X' _ hUX) (hinv Z' _ hUZ) with h | h
    · have hmem : U *ᵥ Pi.single (0, k0) 1 ∈ W :=
        ⟨Pi.single (0, k0) 1, fun jk hjk => by simp [Prod.ext_iff, hjk], rfl⟩
      rw [h, Submodule.mem_bot] at hmem
      have := congrFun (hinj (Pi.single (0, k0) 1)) (0, k0)
      rw [hmem, mulVec_zero] at this
      simp at this
    · have hmem : U *ᵥ Pi.single (0, k1) 1 ∈ W := h ▸ Submodule.mem_top
      obtain ⟨y, hy, hyU⟩ := hmem
      have hyy : y = Pi.single (0, k1) 1 := by
        rw [← hinj y, ← hinj (Pi.single (0, k1) 1)]
        exact congrArg _ hyU
      have h01 := hy (0, k1) (by simp [k0, k1, Fin.ext_iff])
      rw [hyy] at h01
      simp at h01
  have hm : m = 1 := by omega
  subst hm
  refine ⟨Matrix.of fun i j => U i (j, 0), ?_, ?_, ?_, ?_⟩
  · ext j j'
    have := congrFun (congrFun hUU (j, 0)) (j', 0)
    simpa [Matrix.mul_apply, Matrix.one_apply] using this
  · ext i i'
    have := congrFun (congrFun hUU' i) i'
    simpa [Matrix.mul_apply, Fintype.sum_prod_type] using this
  · ext i j
    have := congrFun (congrFun hUX i) (j, 0)
    simpa [Matrix.mul_apply, Fintype.sum_prod_type, blockDiagonal_apply] using this
  · ext i j
    have := congrFun (congrFun hUZ i) (j, 0)
    simpa [Matrix.mul_apply, Fintype.sum_prod_type, blockDiagonal_apply] using this

/-- The Heisenberg group over the integers mod 3: triples `(a, b, c)` with
`(a, b, c)(a', b', c') = (a + a', b + b', c + c' + a b')`. -/
def heisMul (g h : ZMod 3 × ZMod 3 × ZMod 3) : ZMod 3 × ZMod 3 × ZMod 3 :=
  (g.1 + h.1, g.2.1 + h.2.1, g.2.2 + h.2.2 + g.1 * h.2.1)

/-- The inverse of `(a, b, c)` is `(-a, -b, ab - c)`. -/
def heisInv (g : ZMod 3 × ZMod 3 × ZMod 3) : ZMod 3 × ZMod 3 × ZMod 3 :=
  (-g.1, -g.2.1, g.1 * g.2.1 - g.2.2)

-- The group has 27 members.
example : Fintype.card (ZMod 3 × ZMod 3 × ZMod 3) = 27 := by decide

-- `heisInv` really is the inverse.
example : ∀ g, heisMul g (heisInv g) = (0, 0, 0) ∧ heisMul (heisInv g) g = (0, 0, 0) := by
  decide

-- The commutator of `(a, b, c)` and `(a', b', c')` is `(0, 0, ab' - a'b)`.
example : ∀ g h, heisMul (heisMul g h) (heisMul (heisInv g) (heisInv h)) =
    (0, 0, g.1 * h.2.1 - h.1 * g.2.1) := by
  decide

-- The centre is the 3 members `(0, 0, c)`.
example : (Finset.univ.filter fun g => ∀ h, heisMul g h = heisMul h g) =
    {(0, 0, 0), (0, 0, 1), (0, 0, 2)} := by
  decide

-- 11 conjugacy classes.
example : (Finset.univ.image fun g : ZMod 3 × ZMod 3 × ZMod 3 =>
    Finset.univ.image fun h => heisMul (heisMul h g) (heisInv h)).card = 11 := by
  decide

-- 27 members / 3 commutators = 9 one-dimensional representations; 11 − 9 = 2 left over.
example : 27 / 3 = 9 ∧ 11 - 9 = 2 := by norm_num

-- Sizes squared: 9 × 1² + 2 × 3² = 27.
example : 9 * 1 ^ 2 + 2 * 3 ^ 2 = 27 := by norm_num

#print axioms unitary_clock_shift_pair_is_copies_of_clock_and_shift
#print axioms clock_and_shift_are_irreducible
#print axioms irreducible_unitary_pair_is_clock_and_shift

end HeisenbergStoneVonNeumann
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'HeisenbergStoneVonNeumann.exists_orthonormal_frame' depends on axioms: [propext, Classical.choice, Quot.sound]
'HeisenbergStoneVonNeumann.exists_fixed_frame' depends on axioms: [propext, Classical.choice, Quot.sound]
'HeisenbergStoneVonNeumann.conjTranspose_eq_sq_of_unitary' depends on axioms: [propext, Classical.choice, Quot.sound]
'HeisenbergStoneVonNeumann.unitary_clock_shift_pair_is_copies_of_clock_and_shift' depends on axioms: [propext, Classical.choice, Quot.sound]
'HeisenbergStoneVonNeumann.clock_and_shift_are_irreducible' depends on axioms: [propext, Classical.choice, Quot.sound]
'HeisenbergStoneVonNeumann.irreducible_unitary_pair_is_clock_and_shift' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - **Guess first:** replace the house matrix by one of determinant 2, writing `rho((2, 0, 0)), rho((0, 1, 0))` for the new pair. Answer: now $`Z'X' = \omega^2 X'Z'`$, the house line prints `no` (its label is unchanged) and an assert stops the run. Only determinant-1 matrices keep the phase.
> - **Guess first:** induce from the other abelian subgroup, the members $`(0, b, c)`$, by testing `[0] == 0` instead of `[1] == 0` in `induced`. Answer: the character still agrees on all 27. A different-looking construction, the same representation: Stone-von Neumann again.
> - **Guess first:** change the clock to $`\omega^{2j}`$ on level $`j`$. Answer: now $`ZX = \omega^2 XZ`$, the product check fails and the first assert stops the run.
> - **Guess first:** in the real-line block, set `s = 1.0`. Answer: both sides of the Weyl line move together to $`e^{2i}`$, and the run still passes, because the relation holds for every $`s`$ and $`t`$.

---

## The usual mistake

> [!warning]
> **Reading "exactly one representation" as "exactly one pair of matrices".** The theorem says unique up to a unitary change of axes. The pair $`X' = Z`$, $`Z' = X^{-1}`$ looks different from the clock and shift, yet the discrete Fourier transform carries one to the other. Position and momentum are related the same way: the Fourier transform turns one into the other ([Plancherel](../../18-Functional%20analysis/03-Bounded%20Operators/04-the-fourier-transform-as-a-unitary-operator.md)).
>
> - **Forgetting the copies.** A reducible pair is several copies, not something new: $`\rho \oplus \rho`$ has eigenspaces of sizes 2, 2, 2 and multiplicity 2.
> - **Including $`\hbar = 0`$.** When the centre acts trivially there are 9 different one-dimensional representations, not one.
> - **Trusting a composite modulus.** Over the integers mod 4 with the centre acting by $`(-1)^c`$, there are 4 different irreducibles of size 2, with traces +2 and −2 at the same member.
> - **Trusting the bare commutator.** $`[Q, P] = i\hbar`$ on a chosen set of waves does not force Schrödinger's operators; the Weyl relation between the unitary groups does.

---

## Where you meet it in real life

- **Qutrit and qudit quantum computing.** The clock and shift are the generalised Pauli gates of a $`d`$-level system. Error-correcting codes for qudits are built from the group they generate. Stone-von Neumann says every hardware realisation of these gates is the textbook one in some basis.
- **The foundations of quantum mechanics.** Heisenberg's matrices and Schrödinger's waves both satisfy the Weyl relation, so von Neumann's 1931 theorem makes them unitarily equivalent: one theory, two pictures.
- **The discrete Fourier transform.** The unitary that swaps clock and shift is the discrete Fourier transform; on $`N`$ points the same argument with $`\omega = e^{2\pi i/N}`$ gives the transform behind every FFT routine.
- **Radar and time-frequency analysis.** Delaying a pulse and shifting its frequency are a translation and a modulation, so together they generate a Heisenberg group. A radar's ambiguity function compares a pulse with its delayed, frequency-shifted copies.

> **Say it back**
> The Heisenberg group is the group of clock steps, shift steps and phases, where a clock step passing a shift step costs one phase. Over the integers mod 3 it has 27 members, and the clock and shift give an irreducible representation of size 3. If the centre acts by a nontrivial phase, the clock's eigenspaces are carried round by the shift, so any representation is copies of the clock and shift. Counting confirms it: 9 one-dimensional representations plus two of size 3 give 9 + 9 + 9 = 27. On the real line the same statement, for unitary groups obeying the Weyl relation with $`\hbar \neq 0`$, is the Stone-von Neumann theorem.

---

## What this builds on

- [Induced representations](10-induced-representations-and-the-mackey-machine.md): inducing a character from a subgroup, used in Step 5 to build the Schrödinger representation from the abelian subgroup $`A`$.
- [Engel's and Lie's theorems](../09-Lie%20and%20Nonassociative%20Algebras/01-engel-and-lie-theorems.md): the Heisenberg algebra, with bracket chain 3, 1, 0, the infinitesimal form of this group.
- [Plancherel](../../18-Functional%20analysis/03-Bounded%20Operators/04-the-fourier-transform-as-a-unitary-operator.md): the Fourier transform as a unitary map, the real-line version of the intertwiner $`U`$.
- [States as vectors](../../13-Engineering%20mathematics/09-Quantum%20Mechanics%20in%20Outline/02-state-vectors-operators-and-measurement.md): states as unit vectors and observables as self-adjoint operators, the setting of $`Q`$ and $`P`$.
- [Uncertainty](../../13-Engineering%20mathematics/09-Quantum%20Mechanics%20in%20Outline/05-uncertainty-principle.md): the rule $`[Q, P] = i\hbar`$, derived there from the product rule.
- [Unitary representations of a locally compact group](08-unitary-representations-and-group-c-star-algebras.md): what a continuous unitary representation of a group like $`H(\mathbb{R})`$ is.
- [Schur's lemma and orthogonality](../../03-Algebra/12-Group%20Representations/02-schurs-lemma-and-character-orthogonality.md) and [Character tables](../../03-Algebra/12-Group%20Representations/03-character-tables.md): the character test for irreducibility and the sum of squares used in Steps 2 and 4.

## Where this goes next

- [Unitary representations of SL(2, R)](12-unitary-representations-of-sl2r.md): the shelf's other noncompact group whose irreducible unitary representations are all listed, by Bargmann; a parallel case. The house matrix links the two. A determinant-1 matrix moves the clock and shift steps but keeps the phase pairing, so uniqueness hands it a unitary $`U_g`$. The code finds one for `[[2, 1], [1, 1]]` mod 3, with multiplicity 1. Over the real line these unitaries make up the oscillator (Weil) representation, named here and not built.
- [Howe-Moore for SL(2, R)](13-howe-moore-and-moores-ergodicity-theorem.md): matrix coefficients of SL(2, ℝ)'s unitary representations with no invariant vectors decay at infinity. Those built here do not: the centre acts by a phase of size 1, so a wave's overlap with its central moves never fades.

The question this card leaves open: the unitaries $`U_g`$ are fixed only up to a phase each, so can those phases be chosen to make them multiply exactly? Over the real line they cannot, and they form a true representation only of a double cover of SL(2, ℝ), the metaplectic group (Folland, chapter 4).

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Folland, Gerald B. *Harmonic Analysis in Phase Space*. Annals of Mathematics Studies 122. Princeton University Press, 1989. [doi:10.1515/9781400882427](https://doi.org/10.1515/9781400882427). Chapter 1: the Heisenberg group, the Schrödinger representation and a proof of Stone-von Neumann; chapter 4: the metaplectic representation.
- Hall, Brian C. *Quantum Theory for Mathematicians*. Graduate Texts in Mathematics 267. Springer, 2013. [doi:10.1007/978-1-4614-7116-5](https://doi.org/10.1007/978-1-4614-7116-5). Chapter 14: the exponentiated commutation relations, the theorem with full proof, and why the bare commutation rule is not enough.
- Stone, M. H. "Linear Transformations in Hilbert Space. III. Operational Methods and Group Theory." *Proceedings of the National Academy of Sciences* 16 (1930): 172–175. [doi:10.1073/pnas.16.2.172](https://doi.org/10.1073/pnas.16.2.172). The announcement of the uniqueness theorem.
- von Neumann, J. "Die Eindeutigkeit der Schrödingerschen Operatoren." *Mathematische Annalen* 104 (1931): 570–578. [doi:10.1007/BF01457956](https://doi.org/10.1007/BF01457956). The first published proof.
- Rosenberg, Jonathan. "A selective history of the Stone-von Neumann theorem." *Contemporary Mathematics* 365 (2004): 331–353. [doi:10.1090/conm/365/06710](https://doi.org/10.1090/conm/365/06710). How the theorem grew into Mackey's induced-representation picture.

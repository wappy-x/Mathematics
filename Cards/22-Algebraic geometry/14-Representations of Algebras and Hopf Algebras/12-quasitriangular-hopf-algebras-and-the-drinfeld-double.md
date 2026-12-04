# Quasitriangular Hopf algebras: a universal R-matrix R with R Delta(h) R^(-1) = Delta^op(h) makes V tensor W and W tensor V isomorphic and solves the Yang-Baxter equation, and Drinfeld's double of a finite group has one

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Representations of Algebras and Hopf Algebras](../README.md#s14) → Quasitriangular Hopf algebras

---

## General Overview

Take the six ways to rearrange three objects, the group $`S_3`$. Its three **transpositions** (swaps of two objects) are $`s_1 = (1\,2)`$, $`s_2 = (1\,3)`$, $`s_3 = (2\,3)`$. Build a 3-dimensional space with one basis vector $`v_s`$ for each transposition $`s`$.

Now put two such vectors side by side, $`v_s \otimes v_t`$, and ask to swap them. The plain swap gives $`v_t \otimes v_s`$. A better swap lets the left vector act on the right one as it passes: $`v_s \otimes v_t \mapsto v_{sts} \otimes v_s`$. Here $`sts`$ is $`t`$ seen from the viewpoint of $`s`$, its conjugate.

For $`s = (1\,2)`$ and $`t = (1\,3)`$, $`sts = (2\,3)`$. Swap three times and the pair comes back: $`(s_1, s_2) \to (s_3, s_1) \to (s_2, s_3) \to (s_1, s_2)`$. This twisted swap is the colouring rule that tells a trefoil knot from a plain ring. The plain swap is the wrong one here: the space is a module over an algebra, and the plain swap does not respect that action.

This card names that structure. A **Hopf algebra** is an algebra whose modules can be tensored together ([Hopf algebras](07-hopf-algebras-from-groups.md)). For a group, $`V \otimes W`$ and $`W \otimes V`$ match by the plain swap. For most Hopf algebras they do not. A **universal R-matrix** $`R`$ repairs the swap, and the repaired swaps automatically obey the Yang-Baxter equation, the rule that makes knot and braid pictures consistent. Drinfeld's double $`D(S_3)`$, a 36-dimensional algebra, carries such an $`R`$, and the twisted swap above is its action.

**A Hopf algebra H is quasitriangular when an invertible R in H ⊗ H conjugates the coproduct into its flip and splits correctly under the coproduct; then flip-after-R is an isomorphism V ⊗ W → W ⊗ V for all modules, R solves the Yang-Baxter equation, and Drinfeld's double D(G) of a finite group is an example of dimension |G|², whose simple modules are labelled by a conjugacy class and a simple module of its centraliser.**

**What kind of fact this is:** a definition with theorems attached. The swap isomorphism, the Yang-Baxter equation, the R-matrix on $`k[\mathbb{Z}/2]`$ and the classification of the simple modules of $`D(G)`$ are proved on this card in Why it works. The general double $`D(H)`$, the Drinfeld element and $`U_h(\mathfrak{sl}_2)`$ are stated with a named source.

### The picture: the 36 dimensions of D(S_3), sorted into 8 simple modules

```mermaid
flowchart TD
    D["D(S_3): 36 dimensions<br/>6 functions on S_3 times 6 group elements"]
    D --> A["class of the identity, size 1<br/>centraliser S_3, order 6"]
    D --> B["3 transpositions, size 3<br/>centraliser Z/2, order 2"]
    D --> C["2 three-cycles, size 2<br/>centraliser Z/3, order 3"]
    A --> A1["dimensions 1, 1, 2"]
    B --> B1["dimensions 3, 3"]
    C --> C1["dimensions 2, 2, 2"]
```

Each simple module contributes its dimension squared. The squares fill the algebra exactly:

```
squared dimensions of the 8 simple modules of D(S_3)
identity, trivial        ####                                   1
identity, sign           ####                                   1
identity, 2-dim          ################                       4
transpositions, trivial  ####################################   9
transpositions, sign     ####################################   9
three-cycles, 1          ################                       4
three-cycles, w          ################                       4
three-cycles, w^2        ################                       4
total                                                          36
```

In the last three rows $`\omega`$ (written `w`) is a cube root of 1 other than 1. The three modules of $`\mathbb{Z}/3`$ send the chosen three-cycle to $`1`$, $`\omega`$ or $`\omega^2`$.

---

## The formula

Notation first, in words. The field is $`k`$, the number system the vector spaces use. A Hopf algebra $`H`$ has a product, a **coproduct** $`\Delta : H \to H \otimes H`$ that says how $`h`$ acts on a tensor product of two modules, a counit $`\varepsilon`$ and an antipode $`S`$ ([Hopf algebras](07-hopf-algebras-from-groups.md)). The **flip** $`\tau(a \otimes b) = b \otimes a`$ swaps tensor factors, and $`\Delta^{\mathrm{op}} = \tau \circ \Delta`$ is the coproduct read backwards.

Write an element of $`H \otimes H`$ as $`R = \sum_i a_i \otimes b_i`$. Its copies in $`H \otimes H \otimes H`$ put the two legs in two of three slots and $`1`$ in the third: $`R_{12} = \sum a_i \otimes b_i \otimes 1`$, $`R_{13} = \sum a_i \otimes 1 \otimes b_i`$, $`R_{23} = \sum 1 \otimes a_i \otimes b_i`$.

$`(H, R)`$ is **quasitriangular**, and $`R`$ is a **universal R-matrix**, when $`R`$ is invertible and

```math
R\,\Delta(h)\,R^{-1} = \Delta^{\mathrm{op}}(h), \qquad (\Delta \otimes \mathrm{id})(R) = R_{13}R_{23}, \qquad (\mathrm{id} \otimes \Delta)(R) = R_{13}R_{12}
```

Call these QT1, QT2 and QT3. They give two results. For modules $`V`$ and $`W`$, the **braiding** is

```math
c_{V,W} = \tau \circ R : V \otimes W \to W \otimes V, \qquad c_{V,W}(v \otimes w) = \sum_i b_i w \otimes a_i v
```

and $`R`$ solves the **quantum Yang-Baxter equation**

```math
R_{12}\,R_{13}\,R_{23} = R_{23}\,R_{13}\,R_{12}
```

**Read it aloud:** conjugating by R turns the coproduct into its mirror image, so "act by R, then swap" is an isomorphism of modules from V ⊗ W to W ⊗ V, and the three ways R can act on three factors compose the same in either order.

The main example is **Drinfeld's double** $`D(G)`$ of a finite group $`G`$. As a space it is $`k^G \otimes k[G]`$: functions on $`G`$ times the group algebra. Its basis is $`\delta_x g`$, where $`\delta_x`$ is the function equal to 1 at $`x`$ and 0 elsewhere, and $`g \in G`$. The rules are

```math
(\delta_x g)(\delta_y h) = [x = gyg^{-1}]\,\delta_x\, gh, \qquad \Delta(\delta_x g) = \sum_{yz = x} \delta_y g \otimes \delta_z g, \qquad R = \sum_{g \in G} \delta_g \otimes g
```

Here $`[x = gyg^{-1}]`$ is 1 when true and 0 when false, and $`g`$ alone means $`\sum_x \delta_x g`$. Its simple modules, over a field like $`\mathbb{C}`$, are

```math
M(C, \rho) = k[G] \otimes_{k[Z(x)]} \rho, \qquad \dim M(C, \rho) = \lvert C\rvert \cdot \dim\rho
```

one for each conjugacy class $`C`$ with chosen member $`x`$ and each simple module $`\rho`$ of the **centraliser** $`Z(x)`$, the elements that commute with $`x`$.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`k`$ | the field of scalars | $`\mathbb{C}`$; the code uses $`\mathbb{F}_7`$ and $`\mathbb{F}_p`$ | need $`2 \ne 0`$ for $`k[\mathbb{Z}/2]`$ |
| $`H`$, $`\Delta`$, $`\varepsilon`$, $`S`$, $`\Delta^{\mathrm{op}}`$ | Hopf algebra, its coproduct, counit, antipode, and the coproduct flipped | $`k[\mathbb{Z}/2]`$ with generator $`g`$, $`\Delta(g) = g \otimes g`$, $`S(g) = g`$; $`D(S_3)`$ | — |
| $`\tau`$, $`\tau_{12}`$ | the flip $`a \otimes b \mapsto b \otimes a`$; the flip of the first two of three slots | the plain swap | — |
| $`R = \sum a_i \otimes b_i`$; $`e_0, e_1`$; $`e_i, e^i`$ | the universal R-matrix; the idempotents $`\tfrac12(1 \pm g)`$; in Step 5, a basis of $`H`$ and its dual basis | $`\tfrac12(1\otimes 1 + 1 \otimes g + g \otimes 1 - g \otimes g) = 1 \otimes 1 - 2\,e_1 \otimes e_1`$ | — |
| $`u`$; $`h`$, $`H`$ in $`U_h(\mathfrak{sl}_2)`$ | the Drinfeld element $`\sum_i S(b_i)\,a_i`$; in Step 7, a formal variable and the Cartan generator of $`\mathfrak{sl}_2`$ | $`g`$ on $`k[\mathbb{Z}/2]`$ | — |
| $`R_{12}, R_{13}, R_{23}`$ | R acting on two of three factors | 8 coefficients each on $`k[\mathbb{Z}/2]^{\otimes 3}`$ | — |
| $`c_{V,W}`$ | the braiding, flip after R | $`-1`$ on sign ⊗ sign; order 3 on $`V \otimes V`$ | — |
| $`G`$, $`\lvert G\rvert`$, $`D(G)`$ | a finite group, its size, and Drinfeld's double of $`G`$ | $`S_3`$, 6; $`D(S_3)`$ of dimension 36 | $`\dim D(G) = \lvert G\rvert^2`$ grows as the square |
| $`\delta_x`$; $`V_x`$, $`\lvert v\rvert`$ | the function on $`G`$ that is 1 at $`x`$; the piece of a $`D(G)`$-module of degree $`x`$, and the degree of a vector $`v`$ | 6 of them for $`S_3`$; $`\lvert v_s\rvert = s`$ | — |
| $`C`$, $`x`$; $`s`$, $`t`$, $`s_1, s_2, s_3`$, $`v_s`$ | a conjugacy class and a chosen member; transpositions of $`S_3`$, and the basis vector for $`s`$ | sizes 1, 3, 2; $`s_1 = (1\,2)`$ | bigger class, bigger modules |
| $`Z(x)`$ | centraliser: elements commuting with $`x`$ | orders 6, 2, 3 | bigger centraliser, more modules |
| $`\rho`$, $`M(C, \rho)`$, $`\omega`$ | simple module of $`Z(x)`$; the module it induces; a cube root of 1 other than 1 | 8 modules, dimensions 1, 1, 2, 3, 3, 2, 2, 2; $`\omega`$ labels two of the three-cycle modules | $`\dim M = \lvert C\rvert \dim \rho`$ |

### When it holds

- **R must be invertible.** Without an inverse, flip-after-R is not an isomorphism. On $`k[\mathbb{Z}/2]`$ the wrong sign $`\tfrac12(1 + g)\otimes(1 + g)`$ has rank 1 of 4 and kills the sign module.
- **QT2 and QT3 are not optional.** QT1 alone makes each $`c_{V,W}`$ a module map. Without QT2 and QT3 the Yang-Baxter proof of Step 3 has no first and third equality.
- **The Z/2 R-matrix needs 2 invertible.** Over $`\mathbb{F}_2`$, $`\tfrac12`$ does not exist, and a search of all $`2^4`$ candidates finds only $`1 \otimes 1`$.
- **The classification of D(G)-modules needs the characteristic of k not to divide |G|, and enough roots of unity.** Then $`k[Z(x)]`$ splits into simple pieces (Maschke). Over $`\mathbb{Q}`$, which lacks the cube roots of 1, the two three-cycle modules for $`\omega`$ and $`\omega^2`$ merge into one simple module.
- **The double D(H) needs H finite-dimensional.** For $`U_q(\mathfrak{sl}_2)`$ the R-matrix is an infinite series and exists only in a completed tensor product.

---

## Why it works

### Step 0: R measures how far the coproduct is from symmetric

A module $`V \otimes W`$ lets $`h`$ act by $`\Delta(h)`$. The swapped module $`W \otimes V`$ lets $`h`$ act by $`\Delta(h)`$ too, which seen from the original order is $`\Delta^{\mathrm{op}}(h)`$. For a group, $`\Delta(g) = g \otimes g`$ is symmetric, so the plain swap works. When $`\Delta \ne \Delta^{\mathrm{op}}`$, an element conjugating one into the other is exactly what a swap needs. QT1 says $`R`$ is that element.

### Step 1: flip after R is a module isomorphism

Let $`h`$ act on $`v \otimes w`$. Then, by QT1 and because $`\tau\, \Delta^{\mathrm{op}}(h) = \Delta(h)\, \tau`$,

```math
c_{V,W}\big(\Delta(h)(v \otimes w)\big) = \tau\big(R\,\Delta(h)(v\otimes w)\big) = \tau\big(\Delta^{\mathrm{op}}(h)\,R(v \otimes w)\big) = \Delta(h)\, c_{V,W}(v \otimes w)
```

So $`c_{V,W}`$ commutes with every $`h`$. Its inverse is $`R^{-1} \circ \tau`$. Hence $`V \otimes W \cong W \otimes V`$ as modules.

### Step 2: QT2 and QT3 make braiding past a pair equal two braidings

Apply QT2 to $`U \otimes V \otimes W`$: the left factor of $`R`$ now acts on $`U \otimes V`$ through $`\Delta`$, which by QT2 is $`R_{13}R_{23}`$. Unpacked, $`c_{U \otimes V, W} = (c_{U,W} \otimes \mathrm{id}_V)(\mathrm{id}_U \otimes c_{V,W})`$: moving $`W`$ past the pair means moving it past $`V`$, then past $`U`$. QT3 gives the mirror rule. These are the **hexagon identities** of a braided category.

### Step 3: the Yang-Baxter equation follows from the axioms

Three equalities, each from one axiom:

```math
R_{12}R_{13}R_{23} = R_{12}\,(\Delta \otimes \mathrm{id})(R) = (\Delta^{\mathrm{op}} \otimes \mathrm{id})(R)\,R_{12} = R_{23}R_{13}R_{12}
```

- The first is QT2.
- The second is QT1 applied to each first leg $`a_i`$: $`R_{12}\,(\Delta(a_i) \otimes b_i) = (\Delta^{\mathrm{op}}(a_i) \otimes b_i)\,R_{12}`$, then summed.
- The third flips the first two slots of QT2: $`(\Delta^{\mathrm{op}} \otimes \mathrm{id})(R) = \tau_{12}(R_{13}R_{23}) = R_{23}R_{13}`$.

On modules, the equation says: crossing strands 1 and 2, then 2 and 3, then 1 and 2 equals crossing 2 and 3, then 1 and 2, then 2 and 3. That is the relation of the braid group.

### Step 4: k[Z/2] has a second R-matrix when 2 is invertible

$`k[\mathbb{Z}/2]`$ has basis $`1, g`$ with $`g^2 = 1`$ and $`\Delta(g) = g \otimes g`$. It is commutative and cocommutative, so QT1 holds for any invertible $`R`$. The content is in QT2 and QT3.

When $`2 \ne 0`$ in $`k`$, the elements $`e_0 = \tfrac12(1 + g)`$ and $`e_1 = \tfrac12(1 - g)`$ are idempotents: $`e_i e_j = [i = j]\, e_i`$, and $`g`$ acts as $`+1`$ on $`e_0`$ and $`-1`$ on $`e_1`$. Their coproduct is $`\Delta(e_i) = \sum_{a + b \equiv i} e_a \otimes e_b`$, with addition mod 2. Try

```math
R = \sum_{i,j \in \{0,1\}} (-1)^{ij}\, e_i \otimes e_j = 1 \otimes 1 - 2\, e_1 \otimes e_1 = \tfrac12\,(1 \otimes 1 + 1 \otimes g + g \otimes 1 - g \otimes g)
```

Then $`(\Delta \otimes \mathrm{id})(R) = \sum (-1)^{(a+b)j} e_a \otimes e_b \otimes e_j`$, and $`(-1)^{(a+b)j} = (-1)^{aj}(-1)^{bj}`$ is exactly $`R_{13}R_{23}`$. QT3 is the same with the legs swapped. $`R^2 = 1`$, because $`(-1)^{ij}`$ squared is 1.

The sign $`(-1)^{ij}`$ is a **bicharacter**: multiplicative in each slot. The only bicharacters of $`\mathbb{Z}/2`$ with values $`\pm 1`$ are this one and the trivial one, so there are exactly two R-matrices. The code confirms 2 over $`\mathbb{F}_3`$, $`\mathbb{F}_5`$, $`\mathbb{F}_7`$ by searching all $`p^4`$ elements of $`H \otimes H`$, and 1 over $`\mathbb{F}_2`$.

### Step 5: the double of a finite group

For any finite-dimensional Hopf algebra $`H`$, Drinfeld built $`D(H) = H^{*} \otimes H`$ as a space, with $`H^{*}`$ the dual Hopf algebra with its coproduct reversed, and a product that lets the two halves pass each other. Its R-matrix is the canonical element $`\sum_i e_i \otimes e^i`$, leg in $`H`$ first, over a basis $`e_i`$ of $`H`$ and its dual basis $`e^i`$. This is stated, not proved, here (Kassel, chapter IX).

For $`H = k[G]`$ the dual basis of $`g`$ is $`\delta_g`$, so this recipe gives $`R = \sum_g g \otimes \delta_g`$ with $`\Delta(\delta_x) = \sum_{yz = x} \delta_z \otimes \delta_y`$. This card uses its mirror image: every coproduct read backwards and the two legs of $`R`$ swapped. The mirror of a quasitriangular Hopf algebra is again one (QT1 stays QT1, QT2 and QT3 trade places). Reading $`\Delta(g) = g \otimes g`$ backwards changes nothing, so the mirror is the $`D(G)`$ above, with $`R = \sum_g \delta_g \otimes g`$. Its inverse is $`\sum_g \delta_g \otimes g^{-1}`$. The dimension is $`\lvert G\rvert \cdot \lvert G\rvert`$: 36 for $`S_3`$.

A $`D(G)`$-module is a vector space split into pieces $`V_x`$, one per $`x \in G`$, with a $`G`$-action that carries $`V_y`$ onto $`V_{gyg^{-1}}`$. The splitting is a comodule over $`k[G]`$ ([Modules, comodules and integrals](09-modules-comodules-and-integrals-of-hopf-algebras.md)); these are the Yetter-Drinfeld modules. The function $`\delta_x`$ acts as the projection onto $`V_x`$. Call $`x`$ the **degree** of a vector in $`V_x`$. In this language

- the tensor product multiplies degrees: $`v \otimes w`$ has degree $`\lvert v\rvert \lvert w\rvert`$;
- the braiding is $`c(v \otimes w) = \lvert v\rvert \cdot w \otimes v`$: the left vector acts on the right one by its degree.

<details>
<summary>Detailed proof: the braiding of D(G) is a module map and satisfies the hexagon rule</summary>

Take $`v`$ of degree $`x`$ and $`w`$ of degree $`y`$. Then $`R(v \otimes w) = \sum_g \delta_g v \otimes g w = v \otimes x w`$, since only $`g = x`$ survives. Flipping gives $`c(v \otimes w) = xw \otimes v`$.

Degree: $`xw`$ has degree $`xyx^{-1}`$, so $`xw \otimes v`$ has degree $`xyx^{-1}\cdot x = xy`$, the degree of $`v \otimes w`$. So $`c`$ commutes with every $`\delta_z`$.

Group action: $`g`$ acts on both factors. $`gv`$ has degree $`gxg^{-1}`$, so

$`\displaystyle c(gv \otimes gw) = (gxg^{-1})\,gw \otimes gv = g\,(xw) \otimes g v = g \cdot c(v \otimes w).`$

So $`c`$ commutes with every $`g`$, hence with every $`\delta_z g`$. Taking $`V = W = D(G)`$ and applying both sides to $`1 \otimes 1`$ turns this into the algebra identity QT1.

Hexagon: for $`u \otimes v \otimes w`$ with degrees $`x, y, z`$, moving $`w`$ past the pair gives $`xy\,w \otimes u \otimes v`$, and moving it past $`v`$ then $`u`$ gives $`x(y w) \otimes u \otimes v`$, the same. That is QT2 on modules; QT3 is the same argument on the other side.

</details>

The plain flip $`v \otimes w \mapsto w \otimes v`$ fails as soon as $`xy \ne yx`$. In $`S_3`$, two different transpositions multiply to a three-cycle in one order and its inverse in the other.

### Step 6: the simple modules of D(G) are pairs (class, centraliser module)

The proof has four short moves. Assume the characteristic of $`k`$ does not divide $`\lvert G\rvert`$ and $`k`$ has the roots of unity the centralisers need.

1. **Support is one class.** For a module $`M`$ and a class $`C`$, the sum $`\bigoplus_{y \in C} M_y`$ is a submodule, because $`g`$ moves degrees only within a class. A simple $`M`$ therefore lives on a single class $`C`$.
2. **One piece determines the rest.** Fix $`x \in C`$. The piece $`M_x`$ is a module for $`Z(x)`$, since those elements keep degree $`x`$. Choose $`t_1, \dots, t_m`$ with $`t_i x t_i^{-1}`$ running once through $`C`$. Then $`M_{t_i x t_i^{-1}} = t_i M_x`$, so $`M = \bigoplus_i t_i M_x = k[G] \otimes_{k[Z(x)]} M_x`$.
3. **Simple matches simple.** A submodule $`N \subseteq M`$ is determined by its piece $`N_x`$, a $`Z(x)`$-submodule, and every $`Z(x)`$-submodule of $`M_x`$ grows back into one. So $`M`$ is simple exactly when $`\rho = M_x`$ is simple.
4. **Different labels, different modules.** Two modules $`M(C, \rho)`$ and $`M(C', \rho')`$ are isomorphic only if the supports agree, $`C = C'`$, and the pieces at $`x`$ agree, $`\rho \cong \rho'`$.

Count dimensions. For each class, the centraliser's simple modules satisfy $`\sum_\rho (\dim\rho)^2 = \lvert Z(x)\rvert`$ ([Character tables](../../03-Algebra/12-Group%20Representations/03-character-tables.md)), and $`\lvert C\rvert \cdot \lvert Z(x)\rvert = \lvert G\rvert`$ ([Conjugacy and the class equation](../../03-Algebra/08-Groups/10-conjugacy-and-the-class-equation.md)). So

```math
\sum_{C,\rho} (\lvert C\rvert \dim\rho)^2 = \sum_C \lvert C\rvert^2\, \lvert Z(x)\rvert = \sum_C \lvert C\rvert\,\lvert G\rvert = \lvert G\rvert^2 = \dim D(G)
```

Now compare with the algebra. In any finite-dimensional algebra, different simple modules whose only self-maps are scalars have squared dimensions adding to at most the algebra's dimension. Equality holds only when nothing is missing and the algebra is semisimple (a direct sum of matrix algebras, by Wedderburn's theorem).

Here the modules $`M(C, \rho)`$ already reach $`\lvert G\rvert^2`$. So the list misses nothing, and $`D(G)`$ is semisimple.

### Step 7: what else a universal R-matrix gives, stated

- **The Drinfeld element.** $`u = \sum_i S(b_i)\, a_i`$ is invertible and $`S^2(h) = u\,h\,u^{-1}`$ for every $`h`$: the antipode squared is inner. On $`k[\mathbb{Z}/2]`$ with the R-matrix above, $`u = g`$, which acts on the sign module as $`-1`$. On $`D(G)`$, $`S^2 = \mathrm{id}`$ and $`u = \sum_g \delta_g g^{-1}`$ is central (Kassel, chapter VIII).
- **The quantum group.** $`U_h(\mathfrak{sl}_2)`$, the version of $`U_q(\mathfrak{sl}_2)`$ with $`q = e^{h/2}`$ (so $`h`$ here is twice the $`h`$ of [The quantum group U_q(sl_2)](11-quantum-group-uq-sl2.md), following Kassel), is quasitriangular only after completing in powers of $`h`$. Here $`h`$ is a formal variable, not an element, and $`H`$ is the Cartan generator, not the Hopf algebra. Its R-matrix is an infinite series in $`E \otimes F`$ times $`e^{h H \otimes H/4}`$ (Kassel, chapter XVII). See [The quantum group U_q(sl_2)](11-quantum-group-uq-sl2.md) for the algebra itself.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| $`2R`$ on sign ⊗ sign ($`g \mapsto -1`$ on both legs) | $`1 + (-1) + (-1) - (-1)(-1)`$ | $`-2`$, so $`R = -1`$ |
| $`2R`$ on trivial ⊗ sign | $`1 + (-1) + 1 - (-1)`$ | 2, so $`R = 1`$ |
| $`R^2`$ | $`(1 - 2e_1\otimes e_1)^2 = 1 - 4e_1\otimes e_1 + 4 e_1 \otimes e_1`$ | 1 |
| Drinfeld element $`u = \sum S(b_i) a_i`$ on $`k[\mathbb{Z}/2]`$ | $`\tfrac12(1 + g + g - g\cdot g)`$ | $`g`$ |
| $`\dim D(S_3)`$ | $`6 \times 6`$ | 36 |
| identity class: $`Z = S_3`$ | modules of $`S_3`$: $`1, 1, 2`$ | dimensions 1, 1, 2 |
| transpositions: $`\lvert C\rvert = 3`$, $`Z = \mathbb{Z}/2`$ | $`3 \times 1`$, twice | dimensions 3, 3 |
| three-cycles: $`\lvert C\rvert = 2`$, $`Z = \mathbb{Z}/3`$ | $`2 \times 1`$, three times | dimensions 2, 2, 2 |
| squares | $`1 + 1 + 4 + 9 + 9 + 4 + 4 + 4`$ | **36** |
| number of simple modules | $`3 + 2 + 3`$ | **8** |
| braiding on $`V = M(\text{transpositions}, \text{trivial})`$ | $`(s_1, s_2) \to (s_3, s_1) \to (s_2, s_3) \to (s_1, s_2)`$ | order **3** |

So $`D(S_3)`$ splits completely into 8 simple modules, and on the 3-dimensional one the braiding has order 3, not 2: it is a braiding, not a symmetry.

The code reaches 8 by two more roads. The centre of $`D(S_3)`$, the elements commuting with everything, has dimension 8. The 18 commuting pairs $`(a, b)`$ in $`S_3`$ fall into 8 classes under simultaneous conjugation. Both counts equal the number of simple modules of a split semisimple algebra.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Use the plain flip on $`V \otimes V`$ for $`D(S_3)`$ | commutes with only 24 of 36 basis elements | the elements $`\delta_x g`$ with $`x`$ a three-cycle see degree $`st`$ before and $`ts`$ after |
| Pair each class with the simple modules of $`G`$, not of the centraliser | squares sum to 84, not 36 | $`(1 + 9 + 4) \times 6`$: the transpositions only commute with $`\mathbb{Z}/2`$ |
| Flip the sign of $`g \otimes g`$ in $`R`$ on $`k[\mathbb{Z}/2]`$ | rank 1 of 4, not invertible | $`\tfrac12(1+g)\otimes(1+g)`$ is $`2e_0 \otimes e_0`$ and kills the sign module |
| Work over $`\mathbb{F}_2`$ | 1 R-matrix, not 2 | $`\tfrac12`$ does not exist, and sign equals trivial |

---

## Code, from first principles, and it actually runs

The code multiplies out every product instead of quoting Steps 1 to 6. It takes four roads:

1. **Axioms directly.** It checks QT2, QT3 and Yang-Baxter in $`H^{\otimes 3}`$, for $`k[\mathbb{Z}/2]`$ over $`\mathbb{F}_3`$, $`\mathbb{F}_5`$, $`\mathbb{F}_7`$, and for $`D(S_3)`$ and $`D(\mathbb{Z}/2)`$ with whole-number structure constants.
2. **Search.** It tries every element of $`k[\mathbb{Z}/2]^{\otimes 2}`$ over four small fields and counts the R-matrices.
3. **Modules as matrices.** It builds each $`M(C, \rho)`$ over $`\mathbb{F}_7`$ as 36 explicit matrices and checks the module rules on all $`36 \times 36`$ products. Then it solves for every module map between them. The table of Hom dimensions (the number of independent module maps) is the identity, so the 8 are different and have only scalar self-maps. With Step 6, or because $`D(S_3)`$ is semisimple as 7 does not divide 6, that makes them the simple modules.
4. **Two more counts.** It counts the simple modules as the dimension of the centre and as orbits of commuting pairs.

$`\mathbb{F}_7`$ is chosen because it holds $`\tfrac12`$ and the cube roots of 1, and 7 does not divide 6.

### Python

```python
# Quasitriangular Hopf algebras and the Drinfeld double -- the check behind the card.
# Standard library only.  k[Z/2] is checked over F_p; D(G) has whole-number structure constants,
# and its modules are built over F_7, which holds 1/2 and the cube roots of 1.
from itertools import permutations, product
def rank(rows, p):                                   # Gaussian elimination mod p
    rows, r = [[v % p for v in row] for row in rows], 0
    for c in range(len(rows[0])):
        piv = next((i for i in range(r, len(rows)) if rows[i][c]), None)
        if piv is None: continue
        rows[r], rows[piv] = rows[piv], rows[r]
        iv = pow(rows[r][c], p - 2, p); rows[r] = [v * iv % p for v in rows[r]]
        for i in range(len(rows)):
            if i != r and rows[i][c]: f = rows[i][c]; rows[i] = [(a - f * b) % p for a, b in zip(rows[i], rows[r])]
        r += 1
    return r
sg = lambda v, p: v - p if v > p // 2 else v                 # a residue as a signed number
# ---- part 1: k[Z/2] = span(1, g); a tensor is a list indexed by the bits of the g-powers ----
def zmul(a, b, p):
    c = [0] * len(a)
    for i, j in product(range(len(a)), repeat=2): c[i ^ j] = (c[i ^ j] + a[i] * b[j]) % p
    return c
def emb(R, legs, n=3):                     # leg 1 of R on slots legs[0], leg 2 on slots legs[1]
    t, m = [0] * 2 ** n, [sum(1 << (n - 1 - s) for s in L) for L in legs]
    for i, j in product(range(2), repeat=2): t[i * m[0] + j * m[1]] = R[2 * i + j]
    return t
def qt(R, p):    # invertible?  (Delta x id)R = R13 R23?  (id x Delta)R = R13 R12?  Yang-Baxter?
    R12, R13, R23 = emb(R, [[0], [1]]), emb(R, [[0], [2]]), emb(R, [[1], [2]])
    return (rank([zmul(R, [int(k == i) for k in range(4)], p) for i in range(4)], p) == 4,
            emb(R, [[0, 1], [2]]) == zmul(R13, R23, p), emb(R, [[0], [1, 2]]) == zmul(R13, R12, p),
            zmul(zmul(R12, R13, p), R23, p) == zmul(zmul(R23, R13, p), R12, p))
print("k[Z/2]: 2R on (1x1, 1xg, gx1, gxg) = (1, 1, 1, -1)")
for p in (3, 5, 7):
    h = pow(2, p - 2, p); R = [h, h, h, p - h]
    print(f"F_{p}: R R = 1 {zmul(R, R, p) == [1, 0, 0, 0]}, invertible/QT2/QT3/Yang-Baxter {qt(R, p)}")
    assert zmul(R, R, p) == [1, 0, 0, 0] and all(qt(R, p))
vals = [sg(sum(R[2 * i + j] * s ** i * t ** j for i in range(2) for j in range(2)) % p, p) for s, t in product((1, -1), repeat=2)]
print("R on triv x triv, triv x sign, sign x triv, sign x sign:", *vals)
u = [sum(R[2 * i + j] for i in range(2) for j in range(2) if i ^ j == t) % p for t in range(2)]  # sum S(b_i) a_i, S(g) = g
print("Drinfeld element u = sum S(b_i) a_i =", "g" if u == [0, 1] else u)
cnt = [sum(all(qt(list(R), q)[:3]) for R in product(range(q), repeat=4)) for q in (2, 3, 5, 7)]
print("R-matrices of k[Z/2] by search over all p^4: F_2 F_3 F_5 F_7 =", *cnt)
bad = rank([zmul([h] * 4, [int(k == i) for k in range(4)], p) for i in range(4)], p)
print("wrong sign 2R' = (1, 1, 1, 1): rank", bad, "of 4, not invertible")
assert vals == [1, 1, 1, -1] and u == [0, 1] and cnt == [1, 2, 2, 2] and bad == 1
# ---- part 2: the Drinfeld double D(G); basis element b = x*n + g stands for delta_x g ----
def double(N):
    G = list(permutations(range(N))); n = len(G); ix = {g: i for i, g in enumerate(G)}
    m = [[ix[tuple(G[a][G[b][k]] for k in range(N))] for b in range(n)] for a in range(n)]
    e = ix[tuple(range(N))]; inv = [m[a].index(e) for a in range(n)]
    return G, n, m, e, inv, lambda g, y: m[m[g][y]][inv[g]]
def bmul(a, b):                            # (delta_x g)(delta_y k) = [x = g y g^-1] delta_x gk
    (x, g), (y, k) = divmod(a, n), divmod(b, n)
    return x * n + m[g][k] if x == cj(g, y) else None
def tmul(A, B):                            # product in D (x) ... (x) D, keys are tuples of basis elements
    C = {}
    for (ka, va), (kb, vb) in product(A.items(), B.items()):
        k = tuple(bmul(a, b) for a, b in zip(ka, kb))
        if None not in k: C[k] = C.get(k, 0) + va * vb
    return C
Dl = lambda b: {(y * n + b % n, z * n + b % n): 1 for y in range(n) for z in range(n) if m[y][z] == b // n}
mat = lambda A, B: [[sum(A[i][k] * B[k][j] for k in range(len(B))) % 7 for j in range(len(B[0]))] for i in range(len(A))]
kron = lambda A, B: [[A[i // len(B)][j // len(B)] * B[i % len(B)][j % len(B)] % 7 for j in range(len(A) * len(B))] for i in range(len(A) * len(B))]
summ = lambda Ms, d: [[sum(M[i][j] for M in Ms) % 7 for j in range(d)] for i in range(d)]
def module(x, rep, d):                     # k[G] (x)_{k[Z(x)]} rho, basis t_i (x) v, degree t_i x t_i^-1
    T = list({cj(g, x): g for g in reversed(range(n))}.values())    # one t per conjugate of x
    def act(b):
        y, g = divmod(b, n); M = [[0] * (len(T) * d) for _ in range(len(T) * d)]
        for i, t in enumerate(T):
            j = next(j for j, s in enumerate(T) if cj(s, x) == cj(m[g][t], x))
            z = rep(m[inv[T[j]]][m[g][t]])          # g t_i = t_j z with z in Z(x)
            for a, c in product(range(d), repeat=2): M[j * d + a][i * d + c] = z[a][c] * (cj(T[j], x) == y)
        return M
    return [act(b) for b in range(n * n)]
def hom(A1, A2):                           # dimension of {X : X A1(b) = A2(b) X for all b}, over F_7
    d1, d2 = len(A1[0]), len(A2[0])          # unknown v = (row v // d1, column v % d1) of X
    rows = [[P[v % d1][c] * (v // d1 == r) - Q[r][v // d1] * (v % d1 == c) for v in range(d1 * d2)]
            for P, Q in zip(A1, A2) for r in range(d2) for c in range(d1)]
    return d1 * d2 - rank(rows, 7)
def simples():                             # one module per (class rep x, simple module of Z(x))
    out = []
    for x in [x for x in range(n) if all(cj(g, y) != x for y in range(x) for g in range(n))]:
        Z = [z for z in range(n) if m[z][x] == m[x][z]]
        if all(m[a][b] == m[b][a] for a in Z for b in Z):        # Z(x) is cyclic here: characters
            for c in Z:                                          # a generator c: P lists its powers
                P = [e]
                while m[P[-1]][c] != e: P.append(m[P[-1]][c])
                if len(P) == len(Z): break
            w = pow(3, 6 // len(Z), 7); reps = [(lambda z, k=k: [[pow(w, k * P.index(z), 7)]], 1) for k in range(len(Z))]
        else:                                                    # Z(x) = S_3: trivial, sign, standard
            sgn = lambda z: [[(-1) ** sum(G[z][i] > G[z][j] for i in range(3) for j in range(i + 1, 3)) % 7]]
            std = lambda z: [[(int(G[z][i] == r) - int(G[z][2] == r)) % 7 for i in range(2)] for r in range(2)]
            reps = [(lambda z: [[1]], 1), (sgn, 1), (std, 2)]
        out += [(x, module(x, r, d)) for r, d in reps]
    return out
def braid(A, B):                           # c = flip . R on A (x) B, and the plain flip
    dA, dB = len(A[0]), len(B[0])
    P = [[int(j == (i % dA) * dB + i // dA) for j in range(dA * dB)] for i in range(dA * dB)]
    return mat(P, summ([kron(A[a], B[b]) for a, b in R], dA * dB)), P
for N, name in ((3, "S_3"), (2, "Z/2")):
    G, n, m, e, inv, cj = double(N); one = [x * n + e for x in range(n)]
    R = {(g * n + e, x * n + g): 1 for g in range(n) for x in range(n)}          # R = sum_g delta_g (x) g
    Ri = {(g * n + e, x * n + inv[g]): 1 for g in range(n) for x in range(n)}
    inv_ok = tmul(R, Ri) == {(a, b): 1 for a in one for b in one}
    qt1 = all(tmul(R, Dl(b)) == tmul({(k[1], k[0]): 1 for k in Dl(b)}, R) for b in range(n * n))
    R12, R13, R23 = ({r[:s] + (u,) + r[s:]: 1 for r in R for u in one} for s in (2, 1, 0))
    qt2 = {(a, c, k[1]): 1 for k in R for a, c in Dl(k[0])} == tmul(R13, R23)
    qt3 = {(k[0], b, c): 1 for k in R for b, c in Dl(k[1])} == tmul(R13, R12)
    ybe = tmul(tmul(R12, R13), R23) == tmul(tmul(R23, R13), R12)
    print(f"D({name}): dimension {n * n} = |G|^2, R R^-1 = 1 {inv_ok}; QT1 on all {n * n} basis elements {qt1}")
    print(f"D({name}): QT2 {qt2}, QT3 {qt3}, Yang-Baxter R12 R13 R23 = R23 R13 R12 {ybe}")
    assert inv_ok and qt1 and qt2 and qt3 and ybe
    S = simples(); dims = [len(M[0]) for _, M in S]
    ok = all(mat(M[a], M[b]) == (M[bmul(a, b)] if bmul(a, b) is not None else [[0] * len(M[0]) for _ in M[0]])
             for _, M in S for a in range(n * n) for b in range(n * n))
    assert ok and [[hom(A, B) for _, B in S] for _, A in S] == [[int(i == j) for j in range(len(S))] for i in range(len(S))]
    sizes = {x: len({cj(g, x) for g in range(n)}) for x, _ in S}
    for x, cl in sizes.items():
        print(f"class size {cl}, centraliser order {n // cl}: simple dimensions", *[len(M[0]) for y, M in S if y == x])
    print(f"{len(S)} simples, modules {ok}, Hom table = identity True; squares", " + ".join(str(d * d) for d in dims), "=", sum(d * d for d in dims))
    gens = [{(y * n + e,): 1} for y in range(n)] + [{(x * n + g,): 1 for x in range(n)} for g in range(n)]
    cols = [[tmul({(b,): 1}, h).get((c,), 0) - tmul(h, {(b,): 1}).get((c,), 0) for h in gens for c in range(n * n)] for b in range(n * n)]
    pairs = [(a, b) for a in range(n) for b in range(n) if m[a][b] == m[b][a]]
    orbits = len({min((cj(g, a), cj(g, b)) for g in range(n)) for a, b in pairs})
    print(f"centre dimension {n * n - rank(cols, 7)}, commuting pairs {len(pairs)}, orbits {orbits}")
    assert sum(d * d for d in dims) == n * n and n * n - rank(cols, 7) == len(S) == orbits
    if N == 2:
        c1, _ = braid(S[1][1], S[2][1]); c2, _ = braid(S[2][1], S[1][1])
        print("toric code e x m: double braid c(m,e) c(e,m) =", sg(mat(c2, c1)[0][0], 7))
        assert mat(c2, c1) == [[6]]; continue
    V = S[3][1]; c, P = braid(V, V); dV = len(c); I = [[int(i == j) for j in range(dV)] for i in range(dV)]
    rT = [summ([kron(V[a], V[d]) for a, d in Dl(b)], dV) for b in range(36)]   # D acts on V (x) V via Delta
    lin = all(mat(c, X) == mat(X, c) for X in rT)
    order, C = 1, c
    while C != I: C, order = mat(C, c), order + 1
    flip = sum(mat(P, X) == mat(X, P) for X in rT)
    print(f"V = (transpositions, trivial), dim {len(V[0])}: c module map {lin}, invertible {rank(c, 7) == dV}, order of c on V x V {order}")
    print(f"plain flip commutes with {flip} of 36 basis elements")
    print("wrong pairing (class with all irreps of G): squares sum to", sum(cl * cl for cl in sizes.values()) * n)
    assert lin and rank(c, 7) == dV and order == 3 and flip == 24
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
k[Z/2]: 2R on (1x1, 1xg, gx1, gxg) = (1, 1, 1, -1)
F_3: R R = 1 True, invertible/QT2/QT3/Yang-Baxter (True, True, True, True)
F_5: R R = 1 True, invertible/QT2/QT3/Yang-Baxter (True, True, True, True)
F_7: R R = 1 True, invertible/QT2/QT3/Yang-Baxter (True, True, True, True)
R on triv x triv, triv x sign, sign x triv, sign x sign: 1 1 1 -1
Drinfeld element u = sum S(b_i) a_i = g
R-matrices of k[Z/2] by search over all p^4: F_2 F_3 F_5 F_7 = 1 2 2 2
wrong sign 2R' = (1, 1, 1, 1): rank 1 of 4, not invertible
D(S_3): dimension 36 = |G|^2, R R^-1 = 1 True; QT1 on all 36 basis elements True
D(S_3): QT2 True, QT3 True, Yang-Baxter R12 R13 R23 = R23 R13 R12 True
class size 1, centraliser order 6: simple dimensions 1 1 2
class size 3, centraliser order 2: simple dimensions 3 3
class size 2, centraliser order 3: simple dimensions 2 2 2
8 simples, modules True, Hom table = identity True; squares 1 + 1 + 4 + 9 + 9 + 4 + 4 + 4 = 36
centre dimension 8, commuting pairs 18, orbits 8
V = (transpositions, trivial), dim 3: c module map True, invertible True, order of c on V x V 3
plain flip commutes with 24 of 36 basis elements
wrong pairing (class with all irreps of G): squares sum to 84
D(Z/2): dimension 4 = |G|^2, R R^-1 = 1 True; QT1 on all 4 basis elements True
D(Z/2): QT2 True, QT3 True, Yang-Baxter R12 R13 R23 = R23 R13 R12 True
class size 1, centraliser order 2: simple dimensions 1 1
class size 1, centraliser order 2: simple dimensions 1 1
4 simples, modules True, Hom table = identity True; squares 1 + 1 + 1 + 1 = 4
centre dimension 4, commuting pairs 4, orbits 4
toric code e x m: double braid c(m,e) c(e,m) = -1
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Quasitriangular Hopf algebras and the Drinfeld double -- the check behind the card.
// std only.  k[Z/2] is checked over F_p; D(G) has whole-number structure constants,
// and its modules are built over F_7, which holds 1/2 and the cube roots of 1.
use std::collections::HashMap;
type T = HashMap<Vec<usize>, i64>;
type Mat = Vec<Vec<i64>>;
fn rank(mut rows: Mat, p: i64) -> usize {                  // Gaussian elimination mod p
    for row in rows.iter_mut() { for v in row.iter_mut() { *v = v.rem_euclid(p); } }
    let mut r = 0;
    for c in 0..rows[0].len() {
        let Some(piv) = (r..rows.len()).find(|&i| rows[i][c] != 0) else { continue };
        rows.swap(r, piv); let iv = pw(rows[r][c], p - 2, p);
        rows[r] = rows[r].iter().map(|v| v * iv % p).collect(); let rr = rows[r].clone();
        for i in (0..rows.len()).filter(|&i| i != r) { let f = rows[i][c]; rows[i] = rows[i].iter().zip(&rr).map(|(a, b)| (a - f * b).rem_euclid(p)).collect(); }
        r += 1;
    } r
}
fn pw(b: i64, e: i64, p: i64) -> i64 { (0..e).fold(1, |r, _| r * b % p) }
fn sg(v: i64, p: i64) -> i64 { if v > p / 2 { v - p } else { v } }            // a residue as a signed number
fn tf(b: bool) -> &'static str { if b { "True" } else { "False" } }
fn join<X: std::fmt::Display>(v: &[X], s: &str) -> String { v.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(s) }
// ---- part 1: k[Z/2] = span(1, g); a tensor is a list indexed by the bits of the g-powers ----
fn zmul(a: &[i64], b: &[i64], p: i64) -> Vec<i64> { let mut c = vec![0; a.len()]; for i in 0..a.len() { for j in 0..a.len() { c[i ^ j] = (c[i ^ j] + a[i] * b[j]) % p; } } c }
fn emb(r: &[i64], l0: &[usize], l1: &[usize]) -> Vec<i64> {      // leg 1 of R on slots l0, leg 2 on slots l1
    let mask = |l: &[usize]| l.iter().map(|s| 1usize << (2 - s)).sum::<usize>(); let mut t = vec![0; 8]; for i in 0..2 { for j in 0..2 { t[i * mask(l0) + j * mask(l1)] = r[2 * i + j]; } } t
}
fn unit(i: usize) -> Vec<i64> { (0..4).map(|k| (k == i) as i64).collect() }
fn qt(r: &[i64], p: i64) -> [bool; 4] {    // invertible?  (Delta x id)R = R13 R23?  (id x Delta)R = R13 R12?  Yang-Baxter?
    let (r12, r13, r23) = (emb(r, &[0], &[1]), emb(r, &[0], &[2]), emb(r, &[1], &[2]));
    [rank((0..4).map(|i| zmul(r, &unit(i), p)).collect(), p) == 4,
     emb(r, &[0, 1], &[2]) == zmul(&r13, &r23, p), emb(r, &[0], &[1, 2]) == zmul(&r13, &r12, p),
     zmul(&zmul(&r12, &r13, p), &r23, p) == zmul(&zmul(&r23, &r13, p), &r12, p)]
}
// ---- part 2: the Drinfeld double D(G); basis element b = x*n + g stands for delta_x g ----
struct D { n: usize, m: Vec<Vec<usize>>, e: usize, inv: Vec<usize>, g: Vec<Vec<usize>> }
fn perms(pool: Vec<usize>) -> Vec<Vec<usize>> {                   // lexicographic order
    if pool.is_empty() { return vec![vec![]]; }
    (0..pool.len()).flat_map(|i| { let mut rest = pool.clone(); let f = rest.remove(i);
        perms(rest).into_iter().map(move |mut q| { q.insert(0, f); q }) }).collect()
}
impl D {
    fn new(nn: usize) -> D {
        let g = perms((0..nn).collect()); let n = g.len();
        let m: Vec<Vec<usize>> = (0..n).map(|a| (0..n).map(|b| { let c: Vec<usize> = (0..nn).map(|k| g[a][g[b][k]]).collect(); g.iter().position(|h| *h == c).unwrap() }).collect()).collect();
        let e = g.iter().position(|h| *h == (0..nn).collect::<Vec<_>>()).unwrap();
        let inv = (0..n).map(|a| m[a].iter().position(|&v| v == e).unwrap()).collect();
        D { n, m, e, inv, g }
    }
    fn cj(&self, g: usize, y: usize) -> usize { self.m[self.m[g][y]][self.inv[g]] }
    // (delta_x g)(delta_y k) = [x = g y g^-1] delta_x gk
    fn bmul(&self, a: usize, b: usize) -> Option<usize> { let n = self.n; if a / n == self.cj(a % n, b / n) { Some(a / n * n + self.m[a % n][b % n]) } else { None } }
    fn tmul(&self, a: &T, b: &T) -> T {
        let mut c = T::new(); for (ka, va) in a { for (kb, vb) in b {
            if let Some(k) = ka.iter().zip(kb).map(|(&x, &y)| self.bmul(x, y)).collect::<Option<Vec<usize>>>() { *c.entry(k).or_insert(0) += va * vb; }
        } } c
    }
    fn dl(&self, b: usize) -> T { let n = self.n;               // Delta(delta_x g) = sum over yz = x of delta_y g (x) delta_z g
        (0..n * n).filter(|&k| self.m[k / n][k % n] == b / n).map(|k| (vec![k / n * n + b % n, k % n * n + b % n], 1)).collect()
    }
    fn module(&self, x: usize, rep: &dyn Fn(usize) -> Mat, d: usize) -> Vec<Mat> {   // k[G] (x)_{k[Z(x)]} rho
        let n = self.n; let mut tk: Vec<(usize, usize)> = vec![];
        for g in (0..n).rev() { let k = self.cj(g, x); match tk.iter().position(|p| p.0 == k) { Some(i) => tk[i].1 = g, None => tk.push((k, g)) } }
        let t: Vec<usize> = tk.iter().map(|p| p.1).collect(); let s = t.len() * d;
        (0..n * n).map(|b| {
            let (y, g) = (b / n, b % n); let mut mm = vec![vec![0; s]; s];
            for (i, &ti) in t.iter().enumerate() {
                let j = (0..t.len()).find(|&j| self.cj(t[j], x) == self.cj(self.m[g][ti], x)).unwrap();
                let z = rep(self.m[self.inv[t[j]]][self.m[g][ti]]);           // g t_i = t_j z with z in Z(x)
                for a in 0..d { for c in 0..d { mm[j * d + a][i * d + c] = z[a][c] * (self.cj(t[j], x) == y) as i64; } }
            }
            mm }).collect()
    }
    fn simples(&self) -> Vec<(usize, Vec<Mat>)> {                  // one module per (class rep x, simple module of Z(x))
        let (n, m, e) = (self.n, &self.m, self.e); let mut out = vec![];
        for x in (0..n).filter(|&x| (0..x).all(|y| (0..n).all(|g| self.cj(g, y) != x))) {
            let z: Vec<usize> = (0..n).filter(|&z| m[z][x] == m[x][z]).collect();
            let mut reps: Vec<(Box<dyn Fn(usize) -> Mat>, usize)> = vec![];
            if z.iter().all(|&a| z.iter().all(|&b| m[a][b] == m[b][a])) {   // Z(x) is cyclic here: characters
                let mut pp = vec![];
                for &c in &z { pp = vec![e]; while m[*pp.last().unwrap()][c] != e { pp.push(m[*pp.last().unwrap()][c]); } if pp.len() == z.len() { break; } }
                let w = pw(3, 6 / z.len() as i64, 7);
                for k in 0..z.len() { let pp = pp.clone(); reps.push((Box::new(move |q| vec![vec![pw(w, (k * pp.iter().position(|&v| v == q).unwrap()) as i64, 7)]]), 1)); }
            } else {                                                        // Z(x) = S_3: trivial, sign, standard
                let (g1, g2) = (self.g.clone(), self.g.clone());
                reps.push((Box::new(|_| vec![vec![1]]), 1));
                reps.push((Box::new(move |q| { let s = (0..3).map(|i| (i + 1..3).filter(|&j| g1[q][i] > g1[q][j]).count()).sum::<usize>(); vec![vec![if s % 2 == 0 { 1 } else { 6 }]] }), 1));
                reps.push((Box::new(move |q| (0..2).map(|r| (0..2).map(|i| ((g2[q][i] == r) as i64 - (g2[q][2] == r) as i64).rem_euclid(7)).collect()).collect()), 2));
            }
            for (r, d) in &reps { out.push((x, self.module(x, r.as_ref(), *d))); }
        } out
    }
}
fn mat(a: &Mat, b: &Mat) -> Mat { (0..a.len()).map(|i| (0..b[0].len()).map(|j| (0..b.len()).map(|k| a[i][k] * b[k][j]).sum::<i64>() % 7).collect()).collect() }
fn kron(a: &Mat, b: &Mat) -> Mat { let l = b.len(); (0..a.len() * l).map(|i| (0..a[0].len() * l).map(|j| a[i / l][j / l] * b[i % l][j % l] % 7).collect()).collect() }
fn summ(ms: &[Mat], d: usize) -> Mat { (0..d).map(|i| (0..d).map(|j| ms.iter().map(|m| m[i][j]).sum::<i64>() % 7).collect()).collect() }
fn hom(a1: &[Mat], a2: &[Mat]) -> usize {                          // dimension of {X : X A1(b) = A2(b) X for all b}
    let (d1, d2) = (a1[0].len(), a2[0].len());
    d1 * d2 - rank(a1.iter().zip(a2).flat_map(|(p, q)| (0..d2 * d1).map(move |rc| { let (r, c) = (rc / d1, rc % d1);
        (0..d1 * d2).map(|v| p[v % d1][c] * (v / d1 == r) as i64 - q[r][v / d1] * (v % d1 == c) as i64).collect() })).collect(), 7)
}
fn braid(a: &[Mat], b: &[Mat], r: &T) -> (Mat, Mat) {              // c = flip . R on A (x) B, and the plain flip
    let (da, db) = (a[0].len(), b[0].len());
    let p: Mat = (0..da * db).map(|i| (0..da * db).map(|j| (j == (i % da) * db + i / da) as i64).collect()).collect();
    (mat(&p, &summ(&r.keys().map(|k| kron(&a[k[0]], &b[k[1]])).collect::<Vec<_>>(), da * db)), p)
}
fn main() {
    println!("k[Z/2]: 2R on (1x1, 1xg, gx1, gxg) = (1, 1, 1, -1)");
    let mut r = vec![];
    for p in [3i64, 5, 7] {
        let h = pw(2, p - 2, p); r = vec![h, h, h, p - h]; let q = qt(&r, p);
        println!("F_{}: R R = 1 {}, invertible/QT2/QT3/Yang-Baxter ({})", p, tf(zmul(&r, &r, p) == vec![1, 0, 0, 0]), join(&q.iter().map(|&b| tf(b)).collect::<Vec<_>>(), ", "));
        assert!(zmul(&r, &r, p) == vec![1, 0, 0, 0] && q.iter().all(|&b| b));
    }
    let (p, h) = (7i64, 4i64);
    let mut vals = vec![]; for s in [1i64, -1] { for t in [1i64, -1] { vals.push(sg((0..2).map(|i| (0..2).map(|j| r[2 * i + j] * s.pow(i as u32) * t.pow(j as u32)).sum::<i64>()).sum::<i64>().rem_euclid(p), p)); } }
    println!("R on triv x triv, triv x sign, sign x triv, sign x sign: {}", join(&vals, " "));
    let u: Vec<i64> = (0..2).map(|t| (0..4).filter(|&k| (k / 2) ^ (k % 2) == t).map(|k| r[k]).sum::<i64>() % p).collect();
    println!("Drinfeld element u = sum S(b_i) a_i = {}", if u == vec![0, 1] { "g".to_string() } else { format!("{:?}", u) });
    let cnt: Vec<usize> = [2i64, 3, 5, 7].iter().map(|&q| (0..q.pow(4)).filter(|k| { let z = qt(&(0..4).map(|i| k / q.pow(3 - i) % q).collect::<Vec<_>>(), q); z[0] && z[1] && z[2] }).count()).collect();
    println!("R-matrices of k[Z/2] by search over all p^4: F_2 F_3 F_5 F_7 = {}", join(&cnt, " "));
    let bad = rank((0..4).map(|i| zmul(&[h; 4], &unit(i), p)).collect(), p);
    println!("wrong sign 2R' = (1, 1, 1, 1): rank {} of 4, not invertible", bad);
    assert!(vals == vec![1, 1, 1, -1] && u == vec![0, 1] && cnt == vec![1, 2, 2, 2] && bad == 1);
    for (nn, name) in [(3usize, "S_3"), (2, "Z/2")] {
        let dd = D::new(nn); let (n, e) = (dd.n, dd.e); let one: Vec<usize> = (0..n).map(|x| x * n + e).collect();
        let mk = |f: &dyn Fn(usize) -> usize| -> T { let mut t = T::new(); for g in 0..n { for x in 0..n { t.insert(vec![g * n + e, x * n + f(g)], 1); } } t };
        let (r, ri) = (mk(&|g| g), mk(&|g| dd.inv[g]));
        let inv_ok = dd.tmul(&r, &ri) == one.iter().flat_map(|&a| one.iter().map(move |&b| (vec![a, b], 1))).collect::<T>();
        let qt1 = (0..n * n).all(|b| { let op: T = dd.dl(b).keys().map(|k| (vec![k[1], k[0]], 1)).collect(); dd.tmul(&r, &dd.dl(b)) == dd.tmul(&op, &r) });
        let leg = |s: usize| -> T { r.keys().flat_map(|k| one.iter().map(move |&u| { let mut v = k.clone(); v.insert(s, u); (v, 1) })).collect() };
        let (r12, r13, r23) = (leg(2), leg(1), leg(0));
        let qt2 = r.keys().flat_map(|k| dd.dl(k[0]).into_keys().map(move |a| (vec![a[0], a[1], k[1]], 1))).collect::<T>() == dd.tmul(&r13, &r23);
        let qt3 = r.keys().flat_map(|k| dd.dl(k[1]).into_keys().map(move |b| (vec![k[0], b[0], b[1]], 1))).collect::<T>() == dd.tmul(&r13, &r12);
        let ybe = dd.tmul(&dd.tmul(&r12, &r13), &r23) == dd.tmul(&dd.tmul(&r23, &r13), &r12);
        println!("D({}): dimension {} = |G|^2, R R^-1 = 1 {}; QT1 on all {} basis elements {}", name, n * n, tf(inv_ok), n * n, tf(qt1));
        println!("D({}): QT2 {}, QT3 {}, Yang-Baxter R12 R13 R23 = R23 R13 R12 {}", name, tf(qt2), tf(qt3), tf(ybe));
        assert!(inv_ok && qt1 && qt2 && qt3 && ybe);
        let s = dd.simples(); let dims: Vec<usize> = s.iter().map(|(_, m)| m[0].len()).collect();
        let ok = s.iter().all(|(_, m)| (0..n * n).all(|a| (0..n * n).all(|b| mat(&m[a], &m[b]) == match dd.bmul(a, b) { Some(c) => m[c].clone(), None => vec![vec![0; m[0].len()]; m[0].len()] })));
        let schur = s.iter().enumerate().all(|(i, (_, a))| s.iter().enumerate().all(|(j, (_, b))| hom(a, b) == (i == j) as usize));
        assert!(ok && schur);
        let mut sizes: Vec<(usize, usize)> = vec![];
        for (x, _) in &s { if !sizes.iter().any(|p| p.0 == *x) { let mut c: Vec<usize> = (0..n).map(|g| dd.cj(g, *x)).collect(); c.sort(); c.dedup(); sizes.push((*x, c.len())); } }
        for &(x, cl) in &sizes { println!("class size {}, centraliser order {}: simple dimensions {}", cl, n / cl, join(&s.iter().filter(|(y, _)| *y == x).map(|(_, m)| m[0].len()).collect::<Vec<_>>(), " ")); }
        let sq: usize = dims.iter().map(|d| d * d).sum();
        println!("{} simples, modules {}, Hom table = identity True; squares {} = {}", s.len(), tf(ok), join(&dims.iter().map(|d| d * d).collect::<Vec<_>>(), " + "), sq);
        let gens: Vec<T> = (0..n).map(|y| [(vec![y * n + e], 1)].into_iter().collect()).chain((0..n).map(|g| (0..n).map(|x| (vec![x * n + g], 1)).collect())).collect();
        let cols: Mat = (0..n * n).map(|b| { let bb: T = [(vec![b], 1)].into_iter().collect(); gens.iter().flat_map(|h| { let (l, rr) = (dd.tmul(&bb, h), dd.tmul(h, &bb)); (0..n * n).map(move |c| l.get(&vec![c]).unwrap_or(&0) - rr.get(&vec![c]).unwrap_or(&0)) }).collect() }).collect();
        let pairs: Vec<(usize, usize)> = (0..n).flat_map(|a| (0..n).map(move |b| (a, b))).filter(|&(a, b)| dd.m[a][b] == dd.m[b][a]).collect();
        let mut orb: Vec<(usize, usize)> = pairs.iter().map(|&(a, b)| (0..n).map(|g| (dd.cj(g, a), dd.cj(g, b))).min().unwrap()).collect(); orb.sort(); orb.dedup();
        let cen = n * n - rank(cols, 7);
        println!("centre dimension {}, commuting pairs {}, orbits {}", cen, pairs.len(), orb.len());
        assert!(sq == n * n && cen == s.len() && cen == orb.len());
        if nn == 2 {
            let (c1, _) = braid(&s[1].1, &s[2].1, &r); let (c2, _) = braid(&s[2].1, &s[1].1, &r);
            println!("toric code e x m: double braid c(m,e) c(e,m) = {}", sg(mat(&c2, &c1)[0][0], 7));
            assert!(mat(&c2, &c1) == vec![vec![6]]); continue;
        }
        let v = &s[3].1; let (c, pf) = braid(v, v, &r); let dv = c.len(); let id: Mat = (0..dv).map(|i| (0..dv).map(|j| (i == j) as i64).collect()).collect();
        let rt: Vec<Mat> = (0..36).map(|b| summ(&dd.dl(b).keys().map(|k| kron(&v[k[0]], &v[k[1]])).collect::<Vec<_>>(), dv)).collect();
        let lin = rt.iter().all(|x| mat(&c, x) == mat(x, &c));
        let (mut order, mut cc) = (1, c.clone()); while cc != id { cc = mat(&cc, &c); order += 1; }
        let flip = rt.iter().filter(|x| mat(&pf, x) == mat(x, &pf)).count();
        println!("V = (transpositions, trivial), dim {}: c module map {}, invertible {}, order of c on V x V {}", v[0].len(), tf(lin), tf(rank(c.clone(), 7) == dv), order);
        println!("plain flip commutes with {} of 36 basis elements", flip);
        println!("wrong pairing (class with all irreps of G): squares sum to {}", sizes.iter().map(|p| p.1 * p.1).sum::<usize>() * n);
        assert!(lin && rank(c, 7) == dv && order == 3 && flip == 24);
    }
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
k[Z/2]: 2R on (1x1, 1xg, gx1, gxg) = (1, 1, 1, -1)
F_3: R R = 1 True, invertible/QT2/QT3/Yang-Baxter (True, True, True, True)
F_5: R R = 1 True, invertible/QT2/QT3/Yang-Baxter (True, True, True, True)
F_7: R R = 1 True, invertible/QT2/QT3/Yang-Baxter (True, True, True, True)
R on triv x triv, triv x sign, sign x triv, sign x sign: 1 1 1 -1
Drinfeld element u = sum S(b_i) a_i = g
R-matrices of k[Z/2] by search over all p^4: F_2 F_3 F_5 F_7 = 1 2 2 2
wrong sign 2R' = (1, 1, 1, 1): rank 1 of 4, not invertible
D(S_3): dimension 36 = |G|^2, R R^-1 = 1 True; QT1 on all 36 basis elements True
D(S_3): QT2 True, QT3 True, Yang-Baxter R12 R13 R23 = R23 R13 R12 True
class size 1, centraliser order 6: simple dimensions 1 1 2
class size 3, centraliser order 2: simple dimensions 3 3
class size 2, centraliser order 3: simple dimensions 2 2 2
8 simples, modules True, Hom table = identity True; squares 1 + 1 + 4 + 9 + 9 + 4 + 4 + 4 = 36
centre dimension 8, commuting pairs 18, orbits 8
V = (transpositions, trivial), dim 3: c module map True, invertible True, order of c on V x V 3
plain flip commutes with 24 of 36 basis elements
wrong pairing (class with all irreps of G): squares sum to 84
D(Z/2): dimension 4 = |G|^2, R R^-1 = 1 True; QT1 on all 4 basis elements True
D(Z/2): QT2 True, QT3 True, Yang-Baxter R12 R13 R23 = R23 R13 R12 True
class size 1, centraliser order 2: simple dimensions 1 1
class size 1, centraliser order 2: simple dimensions 1 1
4 simples, modules True, Hom table = identity True; squares 1 + 1 + 1 + 1 = 4
centre dimension 4, commuting pairs 4, orbits 4
toric code e x m: double braid c(m,e) c(e,m) = -1
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves Yang-Baxter and the braiding for every quasitriangular Hopf algebra, and the second R-matrix of $`k[\mathbb{Z}/2]`$ whenever $`2 \ne 0`$.

- Suppose $`(H, R)`$ is quasitriangular. Then $`R_{12}R_{13}R_{23} = R_{23}R_{13}R_{12}`$, the quantum Yang-Baxter equation.
- Suppose $`(H, R)`$ is quasitriangular, and V and W are modules. Then $`c_{V,W}`$ is bijective and commutes with every h, so $`V \otimes W \cong W \otimes V`$.
- Take a field k with $`2 \ne 0`$. Then R from Step 4 is invertible, satisfies QT1, QT2 and QT3, and is not $`1 \otimes 1`$.
- On sign ⊗ sign, 2R acts by $`1 + (-1) + (-1) - (-1)(-1) = -2`$. On trivial ⊗ sign, it acts by $`1 + (-1) + 1 - (-1) = 2`$.
- $`\lvert S_3\rvert^2 = 36`$, the dimension of $`D(S_3)`$.
- The squared dimensions add up as $`1 + 1 + 4 + 9 + 9 + 4 + 4 + 4 = 36`$, from $`3 + 2 + 3 = 8`$ modules.
- The wrong pairing gives $`(1 + 9 + 4) \times 6 = 84`$.
- $`S_3`$ has 18 commuting pairs.
- Take $`s = (1\,2)`$ and $`t = (1\,3)`$. Then $`sts = (2\,3)`$.

The R-matrix of $`D(G)`$, its simple modules and the count of two R-matrices are left to the Python and Rust checks.

```lean
-- Quasitriangular Hopf algebras: a universal R-matrix solves the Yang-Baxter equation, flip after R is a module isomorphism V ⊗ W → W ⊗ V, and k[Z/2] has a second R-matrix when 2 is invertible.
import Mathlib.RingTheory.HopfAlgebra.MonoidAlgebra
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.LinearAlgebra.TensorProduct.Map
import Mathlib.Algebra.Algebra.Tower
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import Mathlib.Tactic.FieldSimp

open TensorProduct Coalgebra

namespace Quasitriangular

variable {R : Type*} [CommRing R] {H : Type*} [Ring H] [HopfAlgebra R H]

/-- `R₁₂ = Σ aᵢ ⊗ bᵢ ⊗ 1` in `(H ⊗ H) ⊗ H`. -/
noncomputable def r12 (x : H ⊗[R] H) : (H ⊗[R] H) ⊗[R] H := x ⊗ₜ[R] (1 : H)

/-- `R₁₃ = Σ aᵢ ⊗ 1 ⊗ bᵢ` in `(H ⊗ H) ⊗ H`. -/
noncomputable def r13 (x : H ⊗[R] H) : (H ⊗[R] H) ⊗[R] H :=
  TensorProduct.map ((TensorProduct.mk R H H).flip 1) LinearMap.id x

/-- `R₂₃ = Σ 1 ⊗ aᵢ ⊗ bᵢ` in `(H ⊗ H) ⊗ H`. -/
noncomputable def r23 (x : H ⊗[R] H) : (H ⊗[R] H) ⊗[R] H :=
  TensorProduct.map (TensorProduct.mk R H H 1) LinearMap.id x

/-- `(H, Rm)` is quasitriangular: `Rm` is invertible (a unit of `H ⊗ H`) and
QT1 `Rm Δ(h) Rm⁻¹ = Δᵒᵖ(h)`, QT2 `(Δ ⊗ id)(Rm) = R₁₃ R₂₃`, QT3 `(id ⊗ Δ)(Rm) = R₁₃ R₁₂`. -/
def IsUniversalRMatrix (Rm : (H ⊗[R] H)ˣ) : Prop :=
  (∀ h : H, (Rm : H ⊗[R] H) * comul (R := R) h * ((Rm⁻¹ : (H ⊗[R] H)ˣ) : H ⊗[R] H) =
      TensorProduct.comm R H H (comul (R := R) h)) ∧
  LinearMap.rTensor H (comul (R := R) (A := H)) (Rm : H ⊗[R] H) =
      r13 (Rm : H ⊗[R] H) * r23 (Rm : H ⊗[R] H) ∧
  (TensorProduct.assoc R H H H).symm
      (LinearMap.lTensor H (comul (R := R) (A := H)) (Rm : H ⊗[R] H)) =
      r13 (Rm : H ⊗[R] H) * r12 (Rm : H ⊗[R] H)

lemma qt1_mul (Rm : (H ⊗[R] H)ˣ) (hR : IsUniversalRMatrix Rm) (h : H) :
    (Rm : H ⊗[R] H) * comul (R := R) h =
      TensorProduct.comm R H H (comul (R := R) h) * (Rm : H ⊗[R] H) := by
  rw [← hR.1 h, mul_assoc ((Rm : H ⊗[R] H) * comul (R := R) h), Units.inv_mul, mul_one]

lemma swap12_r12_rTensor (Rm : (H ⊗[R] H)ˣ) (hR : IsUniversalRMatrix Rm) (x : H ⊗[R] H) :
    r12 (Rm : H ⊗[R] H) * LinearMap.rTensor H (comul (R := R) (A := H)) x =
      Algebra.TensorProduct.map (Algebra.TensorProduct.comm R H H).toAlgHom (AlgHom.id R H)
        (LinearMap.rTensor H (comul (R := R) (A := H)) x) * r12 (Rm : H ⊗[R] H) := by
  induction x using TensorProduct.inductionOn with
  | tmul a b =>
    simp only [r12, LinearMap.rTensor_tmul, Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul,
      Algebra.TensorProduct.map_tmul, AlgHom.coe_id, id_eq, qt1_mul Rm hR]
    rfl
  | add x y hx hy => simp only [map_add, mul_add, add_mul, hx, hy]

lemma swap12_r13 (x : H ⊗[R] H) :
    Algebra.TensorProduct.map (Algebra.TensorProduct.comm R H H).toAlgHom (AlgHom.id R H)
      (r13 x) = r23 x := by
  induction x using TensorProduct.inductionOn with
  | tmul a b => simp [r13, r23]
  | add x y hx hy => simp only [r13, r23, map_add] at *; rw [hx, hy]

lemma swap12_r23 (x : H ⊗[R] H) :
    Algebra.TensorProduct.map (Algebra.TensorProduct.comm R H H).toAlgHom (AlgHom.id R H)
      (r23 x) = r13 x := by
  induction x using TensorProduct.inductionOn with
  | tmul a b => simp [r13, r23]
  | add x y hx hy => simp only [r13, r23, map_add] at *; rw [hx, hy]

/-- The quantum Yang-Baxter equation: for a quasitriangular Hopf algebra `(H, R)`,
`R₁₂ R₁₃ R₂₃ = R₂₃ R₁₃ R₁₂` in `H ⊗ H ⊗ H`. -/
theorem yang_baxter_of_universal_r_matrix (Rm : (H ⊗[R] H)ˣ) (hR : IsUniversalRMatrix Rm) :
    r12 (Rm : H ⊗[R] H) * r13 (Rm : H ⊗[R] H) * r23 (Rm : H ⊗[R] H) =
      r23 (Rm : H ⊗[R] H) * r13 (Rm : H ⊗[R] H) * r12 (Rm : H ⊗[R] H) := by
  rw [mul_assoc, ← hR.2.1, swap12_r12_rTensor Rm hR, hR.2.1, map_mul, swap12_r13, swap12_r23]

/-- How an element `Σ aᵢ ⊗ bᵢ` of `H ⊗ H` acts on `V ⊗ W`: `v ⊗ w ↦ Σ aᵢ v ⊗ bᵢ w`.
The action of `h ∈ H` on the tensor product module is that of `Δ(h)`. -/
noncomputable def act2 (V W : Type*) [AddCommGroup V] [Module R V] [Module H V]
    [IsScalarTower R H V] [AddCommGroup W] [Module R W] [Module H W] [IsScalarTower R H W] :
    H ⊗[R] H →ₗ[R] (V ⊗[R] W →ₗ[R] V ⊗[R] W) :=
  TensorProduct.homTensorHomMap (RingHom.id R) V W V W ∘ₗ
    TensorProduct.map (Algebra.lsmul R R V).toLinearMap (Algebra.lsmul R R W).toLinearMap

section act
variable (V W : Type*) [AddCommGroup V] [Module R V] [Module H V]
    [IsScalarTower R H V] [AddCommGroup W] [Module R W] [Module H W] [IsScalarTower R H W]

lemma act2_tmul (a b : H) (v : V) (w : W) :
    act2 V W (a ⊗ₜ[R] b) (v ⊗ₜ[R] w) = (a • v) ⊗ₜ[R] (b • w) := by
  simp [act2]

lemma act2_mul (x y : H ⊗[R] H) : act2 V W (x * y) = act2 V W x ∘ₗ act2 V W y := by
  induction x using TensorProduct.inductionOn with
  | tmul a b =>
    induction y using TensorProduct.inductionOn with
    | tmul c d =>
      apply TensorProduct.ext'
      intro v w
      simp [Algebra.TensorProduct.tmul_mul_tmul, act2_tmul, mul_smul]
    | add y z hy hz => simp only [mul_add, map_add, hy, hz, LinearMap.comp_add]
  | add x z hx hz => simp only [add_mul, map_add, hx, hz, LinearMap.add_comp]

lemma act2_one : act2 V W (1 : H ⊗[R] H) = LinearMap.id := by
  apply TensorProduct.ext'
  intro v w
  simp [Algebra.TensorProduct.one_def, act2_tmul]

lemma comm_act2 (y : H ⊗[R] H) (x : V ⊗[R] W) :
    TensorProduct.comm R V W (act2 V W y x) =
      act2 W V (TensorProduct.comm R H H y) (TensorProduct.comm R V W x) := by
  induction y using TensorProduct.inductionOn with
  | tmul a b =>
    induction x using TensorProduct.inductionOn with
    | tmul v w => simp [act2_tmul]
    | add x z hx hz => simp only [map_add, hx, hz]
  | add y z hy hz => simp only [map_add, LinearMap.add_apply, hy, hz]

end act

/-- For a quasitriangular Hopf algebra `(H, R)` and any two `H`-modules `V`, `W`, the braiding
`c = flip ∘ R : V ⊗ W → W ⊗ V`, `v ⊗ w ↦ Σ bᵢ w ⊗ aᵢ v`, is bijective and commutes with the
action of every `h ∈ H`; so `V ⊗ W ≅ W ⊗ V` as `H`-modules. -/
theorem braiding_is_module_isomorphism (Rm : (H ⊗[R] H)ˣ) (hR : IsUniversalRMatrix Rm)
    (V W : Type*) [AddCommGroup V] [Module R V] [Module H V] [IsScalarTower R H V]
    [AddCommGroup W] [Module R W] [Module H W] [IsScalarTower R H W] :
    Function.Bijective (TensorProduct.comm R V W ∘ act2 V W (Rm : H ⊗[R] H)) ∧
      ∀ (h : H) (x : V ⊗[R] W),
        TensorProduct.comm R V W (act2 V W (Rm : H ⊗[R] H) (act2 V W (comul (R := R) h) x)) =
          act2 W V (comul (R := R) h)
            (TensorProduct.comm R V W (act2 V W (Rm : H ⊗[R] H) x)) := by
  refine ⟨?_, ?_⟩
  · refine (TensorProduct.comm R V W).bijective.comp ?_
    refine Function.bijective_iff_has_inverse.mpr
      ⟨act2 V W ((Rm⁻¹ : (H ⊗[R] H)ˣ) : H ⊗[R] H), fun x => ?_, fun x => ?_⟩
    · rw [← LinearMap.comp_apply, ← act2_mul, Units.inv_mul, act2_one, LinearMap.id_apply]
    · rw [← LinearMap.comp_apply, ← act2_mul, Units.mul_inv, act2_one, LinearMap.id_apply]
  · intro h x
    rw [← LinearMap.comp_apply (act2 V W _), ← act2_mul, qt1_mul Rm hR, act2_mul,
      LinearMap.comp_apply, comm_act2, TensorProduct.comm_comm]

section z2
variable {k : Type*} [Field k] {A : Type*} [CommRing A] [HopfAlgebra k A]

lemma z2_sq (g : A) (hg : g * g = 1) (h2 : (2 : k) ≠ 0) :
    ((2 : k)⁻¹ • ((1 : A) ⊗ₜ[k] (1 : A) + (1 : A) ⊗ₜ[k] g + g ⊗ₜ[k] (1 : A) - g ⊗ₜ[k] g)) *
      ((2 : k)⁻¹ • ((1 : A) ⊗ₜ[k] (1 : A) + (1 : A) ⊗ₜ[k] g + g ⊗ₜ[k] (1 : A) - g ⊗ₜ[k] g)) = 1 := by
  have e : g ⊗ₜ[k] g = (g ⊗ₜ[k] (1 : A)) * ((1 : A) ⊗ₜ[k] g) := by
    simp [Algebra.TensorProduct.tmul_mul_tmul]
  have ha : (g ⊗ₜ[k] (1 : A)) * (g ⊗ₜ[k] (1 : A)) = 1 := by
    simp [Algebra.TensorProduct.tmul_mul_tmul, hg, Algebra.TensorProduct.one_def]
  have hb : ((1 : A) ⊗ₜ[k] g) * ((1 : A) ⊗ₜ[k] g) = 1 := by
    simp [Algebra.TensorProduct.tmul_mul_tmul, hg, Algebra.TensorProduct.one_def]
  have hc : algebraMap k (A ⊗[k] A) (2 : k)⁻¹ * 2 = 1 := by
    rw [← map_ofNat (algebraMap k (A ⊗[k] A)) 2, ← map_mul, inv_mul_cancel₀ h2, map_one]
  rw [e, Algebra.smul_def, ← Algebra.TensorProduct.one_def]
  generalize g ⊗ₜ[k] (1 : A) = a at *
  generalize (1 : A) ⊗ₜ[k] g = b at *
  generalize algebraMap k (A ⊗[k] A) (2 : k)⁻¹ = c at *
  linear_combination c ^ 2 * (2 + (b * b - 1) - 2 * b) * ha + c ^ 2 * (2 - 2 * a) * hb +
    (2 * c + 1) * hc

lemma z2_qt2 (g : A) (hg : g * g = 1) (hΔ : comul (R := k) g = g ⊗ₜ[k] g) (h2 : (2 : k) ≠ 0)
    (x : A ⊗[k] A)
    (hx : x = (2 : k)⁻¹ • ((1 : A) ⊗ₜ[k] (1 : A) + (1 : A) ⊗ₜ[k] g + g ⊗ₜ[k] (1 : A) - g ⊗ₜ[k] g)) :
    LinearMap.rTensor A (comul (R := k) (A := A)) x = r13 x * r23 x := by
  subst hx
  simp only [r13, r23, map_smul, map_add, map_sub, LinearMap.rTensor_tmul, hΔ, Bialgebra.comul_one,
    TensorProduct.map_tmul, LinearMap.id_apply, TensorProduct.mk_apply, LinearMap.flip_apply,
    smul_mul_smul_comm, add_mul, mul_add, sub_mul, mul_sub, Algebra.TensorProduct.tmul_mul_tmul,
    mul_one, one_mul, hg, Algebra.TensorProduct.one_def]
  match_scalars
  all_goals (field_simp; try ring)

lemma z2_qt3 (g : A) (hg : g * g = 1) (hΔ : comul (R := k) g = g ⊗ₜ[k] g) (h2 : (2 : k) ≠ 0)
    (x : A ⊗[k] A)
    (hx : x = (2 : k)⁻¹ • ((1 : A) ⊗ₜ[k] (1 : A) + (1 : A) ⊗ₜ[k] g + g ⊗ₜ[k] (1 : A) - g ⊗ₜ[k] g)) :
    (TensorProduct.assoc k A A A).symm (LinearMap.lTensor A (comul (R := k) (A := A)) x) =
      r13 x * r12 x := by
  subst hx
  simp only [r13, r12, map_smul, map_add, map_sub, LinearMap.lTensor_tmul, hΔ, Bialgebra.comul_one,
    TensorProduct.map_tmul, LinearMap.id_apply, TensorProduct.mk_apply, LinearMap.flip_apply,
    TensorProduct.assoc_symm_tmul, TensorProduct.add_tmul, TensorProduct.sub_tmul,
    ← TensorProduct.smul_tmul',
    smul_mul_smul_comm, add_mul, mul_add, sub_mul, mul_sub, Algebra.TensorProduct.tmul_mul_tmul,
    mul_one, one_mul, hg, Algebra.TensorProduct.one_def]
  match_scalars
  all_goals (field_simp; try ring)

lemma z2_universal [IsCocomm k A] (g : A) (hg : g * g = 1) (hΔ : comul (R := k) g = g ⊗ₜ[k] g)
    (h2 : (2 : k) ≠ 0) (Rm : (A ⊗[k] A)ˣ)
    (hx : (Rm : A ⊗[k] A) =
      (2 : k)⁻¹ • ((1 : A) ⊗ₜ[k] (1 : A) + (1 : A) ⊗ₜ[k] g + g ⊗ₜ[k] (1 : A) - g ⊗ₜ[k] g)) :
    IsUniversalRMatrix Rm := by
  refine ⟨fun h => ?_, z2_qt2 g hg hΔ h2 _ hx, z2_qt3 g hg hΔ h2 _ hx⟩
  rw [mul_comm (Rm : A ⊗[k] A), mul_assoc, Units.mul_inv, mul_one, comm_comul]

end z2

/-- On the group algebra `k[Z/2]` with generator `g`, over a field in which `2 ≠ 0`,
`R = ½(1 ⊗ 1 + 1 ⊗ g + g ⊗ 1 − g ⊗ g)` is a universal R-matrix different from `1 ⊗ 1`. -/
theorem z2_r_matrix (k : Type*) [Field k] (h2 : (2 : k) ≠ 0) :
    ∃ Rm : (MonoidAlgebra k (Multiplicative (ZMod 2)) ⊗[k]
        MonoidAlgebra k (Multiplicative (ZMod 2)))ˣ,
      (Rm : MonoidAlgebra k (Multiplicative (ZMod 2)) ⊗[k]
          MonoidAlgebra k (Multiplicative (ZMod 2))) =
        (2 : k)⁻¹ •
          ((1 : MonoidAlgebra k (Multiplicative (ZMod 2))) ⊗ₜ[k]
              (1 : MonoidAlgebra k (Multiplicative (ZMod 2))) +
            (1 : MonoidAlgebra k (Multiplicative (ZMod 2))) ⊗ₜ[k]
              MonoidAlgebra.of k _ (Multiplicative.ofAdd (1 : ZMod 2)) +
            MonoidAlgebra.of k _ (Multiplicative.ofAdd (1 : ZMod 2)) ⊗ₜ[k]
              (1 : MonoidAlgebra k (Multiplicative (ZMod 2))) -
            MonoidAlgebra.of k _ (Multiplicative.ofAdd (1 : ZMod 2)) ⊗ₜ[k]
              MonoidAlgebra.of k _ (Multiplicative.ofAdd (1 : ZMod 2))) ∧
      IsUniversalRMatrix Rm ∧ Rm ≠ 1 := by
  have hg : MonoidAlgebra.of k _ (Multiplicative.ofAdd (1 : ZMod 2)) *
      MonoidAlgebra.of k _ (Multiplicative.ofAdd (1 : ZMod 2)) = 1 := by
    rw [← map_mul, ← ofAdd_add, show (1 + 1 : ZMod 2) = 0 by decide, ofAdd_zero, map_one]
  have hΔ : comul (R := k) (MonoidAlgebra.of k _ (Multiplicative.ofAdd (1 : ZMod 2))) =
      MonoidAlgebra.of k _ (Multiplicative.ofAdd (1 : ZMod 2)) ⊗ₜ[k]
        MonoidAlgebra.of k _ (Multiplicative.ofAdd (1 : ZMod 2)) :=
    (MonoidAlgebra.isGroupLikeElem_of _).comul_eq_tmul_self
  have hne : Multiplicative.ofAdd (1 : ZMod 2) ≠ 1 := by decide
  refine ⟨⟨_, _, z2_sq _ hg h2, z2_sq _ hg h2⟩, rfl, z2_universal _ hg hΔ h2 _ rfl, ?_⟩
  intro h
  have h1 := congrArg Units.val h
  simp only [Units.val_one] at h1
  let φ : MonoidAlgebra k (Multiplicative (ZMod 2)) →ₗ[k] k :=
    Finsupp.lapply 1 ∘ₗ (MonoidAlgebra.coeffLinearEquiv k).toLinearMap
  have hφ1 : φ 1 = 1 := by simp [φ]
  have hφg : φ (MonoidAlgebra.single (Multiplicative.ofAdd (1 : ZMod 2)) 1) = 0 := by
    simp [φ, hne]
  have h3 := congrArg ((TensorProduct.lid k k).toLinearMap ∘ₗ TensorProduct.map φ φ) h1
  simp [Algebra.TensorProduct.one_def, hφ1, hφg] at h3
  exact one_ne_zero (by linear_combination h3 : (1 : k) = 0)

end Quasitriangular

-- 2R on sign ⊗ sign: 1 + (-1) + (-1) - (-1)(-1) = -2, so R acts as -1.
example : (1 : ℤ) + (-1) + (-1) - (-1) * (-1) = -2 := by norm_num
-- 2R on trivial ⊗ sign: 1 + (-1) + 1 - (-1) = 2, so R acts as 1.
example : (1 : ℤ) + (-1) + 1 - (-1) = 2 := by norm_num
-- dim D(S_3) = |S_3|² = 36.
example : Fintype.card (Equiv.Perm (Fin 3)) * Fintype.card (Equiv.Perm (Fin 3)) = 36 := by
  decide
-- The squared dimensions of the 8 simple modules of D(S_3) fill 36.
example : 1 + 1 + 4 + 9 + 9 + 4 + 4 + 4 = 36 ∧ 3 + 2 + 3 = 8 := by norm_num
-- The wrong pairing (each class with all simple modules of S_3) gives 84.
example : (1 + 9 + 4) * 6 = 84 := by norm_num
-- 18 commuting pairs in S_3.
example : (Finset.univ.filter (fun p : Equiv.Perm (Fin 3) × Equiv.Perm (Fin 3) =>
    p.1 * p.2 = p.2 * p.1)).card = 18 := by decide
-- The twisted swap: s t s = (2 3) for s = (1 2), t = (1 3), written on Fin 3 as 0, 1, 2.
example : (Equiv.swap (0 : Fin 3) 1 * Equiv.swap 0 2 * Equiv.swap 0 1 : Equiv.Perm (Fin 3)) =
    Equiv.swap 1 2 := by decide

open Quasitriangular in
#print axioms yang_baxter_of_universal_r_matrix
open Quasitriangular in
#print axioms braiding_is_module_isomorphism
open Quasitriangular in
#print axioms z2_r_matrix
open Quasitriangular in
#print axioms qt1_mul
open Quasitriangular in
#print axioms swap12_r12_rTensor
open Quasitriangular in
#print axioms swap12_r13
open Quasitriangular in
#print axioms swap12_r23
open Quasitriangular in
#print axioms act2_tmul
open Quasitriangular in
#print axioms act2_mul
open Quasitriangular in
#print axioms act2_one
open Quasitriangular in
#print axioms comm_act2
open Quasitriangular in
#print axioms z2_sq
open Quasitriangular in
#print axioms z2_qt2
open Quasitriangular in
#print axioms z2_qt3
open Quasitriangular in
#print axioms z2_universal
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'Quasitriangular.yang_baxter_of_universal_r_matrix' depends on axioms: [propext, Quot.sound]
'Quasitriangular.braiding_is_module_isomorphism' depends on axioms: [propext, Classical.choice, Quot.sound]
'Quasitriangular.z2_r_matrix' depends on axioms: [propext, Classical.choice, Quot.sound]
'Quasitriangular.qt1_mul' depends on axioms: [propext, Quot.sound]
'Quasitriangular.swap12_r12_rTensor' depends on axioms: [propext, Quot.sound]
'Quasitriangular.swap12_r13' depends on axioms: [propext, Quot.sound]
'Quasitriangular.swap12_r23' depends on axioms: [propext, Quot.sound]
'Quasitriangular.act2_tmul' depends on axioms: [propext, Quot.sound]
'Quasitriangular.act2_mul' depends on axioms: [propext, Quot.sound]
'Quasitriangular.act2_one' depends on axioms: [propext, Quot.sound]
'Quasitriangular.comm_act2' depends on axioms: [propext, Quot.sound]
'Quasitriangular.z2_sq' depends on axioms: [propext, Classical.choice, Quot.sound]
'Quasitriangular.z2_qt2' depends on axioms: [propext, Classical.choice, Quot.sound]
'Quasitriangular.z2_qt3' depends on axioms: [propext, Classical.choice, Quot.sound]
'Quasitriangular.z2_universal' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: how many R-matrices has $`k[\mathbb{Z}/2]`$ over $`\mathbb{F}_{11}`$? Change `(2, 3, 5, 7)` to `(11,)` in the search line. It prints 2: every field with $`2 \ne 0`$ has the trivial one and the sign one.
> - Guess first: does the braiding keep order 3 on the other 3-dimensional module? Change `V = S[3][1]` to `V = S[4][1]`, the transpositions with the sign of $`\mathbb{Z}/2`$. The order loop reaches 6: three swaps return the pair with a factor $`-1`$.
> - Guess first: is the plain flip a module map on the three-cycle modules? Use `V = S[5][1]`. The flip count is 36 of 36 and the braiding has order 2, because $`x`$ and $`x^{-1}`$ commute.
> - Guess first: what does the double braiding of the toric code's charge with its flux give? The $`D(\mathbb{Z}/2)`$ line prints $`-1`$: one full loop of $`e`$ around $`m`$ flips the sign.

The first three experiments print their new number and then stop at an assert written for the original numbers, which is the point: the numbers differ.

---

## The usual mistake

> [!warning]
> **Swapping tensor factors with the plain flip.** For a group algebra, $`v \otimes w \mapsto w \otimes v`$ is a module map, because $`\Delta(g) = g \otimes g`$ is symmetric. For $`D(S_3)`$ it is not: on $`V \otimes V`$ it commutes with only 24 of the 36 basis elements. The correct swap is $`\tau \circ R`$, here $`v_s \otimes v_t \mapsto v_{sts} \otimes v_s`$.
>
> - **Pairing a class with the modules of the whole group.** The labels are modules of the centraliser $`Z(x)`$. Using $`S_3`$'s three modules for every class gives squares summing to 84, more than $`\dim D(S_3) = 36`$.
> - **Forgetting the field.** Over $`\mathbb{F}_2`$ the sign R-matrix does not exist: 1 R-matrix, not 2.
> - **Expecting the braiding to square to the identity.** On $`V \otimes V`$ it has order 3. Only when $`R_{21}R = 1`$, as on $`k[\mathbb{Z}/2]`$ where $`c = -1`$ on sign ⊗ sign, is the braiding a symmetry.
> - **Treating QT1 as the whole definition.** On a commutative, cocommutative algebra like $`k[\mathbb{Z}/2]`$, QT1 holds for every invertible element, yet only 2 of the $`7^4`$ candidates over $`\mathbb{F}_7`$ satisfy QT2 and QT3 and are invertible.

---

## Where you meet it in real life

- **Fermions and super vector spaces.** The R-matrix on $`k[\mathbb{Z}/2]`$ is the sign rule of physics and of super linear algebra: swapping two odd (fermionic) vectors costs $`-1`$, and every other swap costs nothing.
- **Colouring knots.** On $`V = M(\text{transpositions}, \text{trivial})`$ the braiding sends the colours $`(s, t)`$ to $`(sts, s)`$. That is the rule at a crossing in [Reidemeister moves and the three-colour test](../../17-Topology/03-Surfaces%20and%20Manifolds/07-reidemeister-moves-and-tricolourability.md), with the three transpositions as the three colours.
- **Topological quantum computing.** Kitaev's quantum double model realises the simple modules of $`D(G)`$ as particle types, called anyons. $`D(\mathbb{Z}/2)`$ is the toric code: 4 anyons, and one charge looped around one flux picks up $`-1`$. $`D(S_3)`$ has 8, including non-abelian ones of dimension 2 and 3.
- **Knot polynomials.** Any quasitriangular Hopf algebra with suitable extra structure gives link invariants. $`U_q(\mathfrak{sl}_2)`$ gives the Jones polynomial of [Knot polynomials in outline](../../17-Topology/03-Surfaces%20and%20Manifolds/08-knot-polynomials-in-outline.md).
- **Orbifold conformal field theory.** Dijkgraaf, Pasquier and Roche found $`D(G)`$, and its twisted versions, as the symmetry of a quantum field theory divided by a finite group.

> **Say it back**
> A quasitriangular Hopf algebra carries an invertible R in H ⊗ H that conjugates the coproduct into its flip and splits under the coproduct by QT2 and QT3. Then flip-after-R is a module isomorphism V ⊗ W → W ⊗ V, and three short equalities give the Yang-Baxter equation. On k[Z/2] with 2 invertible, R = ½(1⊗1 + 1⊗g + g⊗1 − g⊗g) puts a minus sign on two sign vectors. Drinfeld's double D(G) has dimension |G|², braids by letting a vector act on its neighbour by its degree, and its simple modules are labelled by a class and a simple module of the centraliser. For S_3 that is 8 modules whose squared dimensions add to 36.

---

## What this builds on

- [The quantum group U_q(sl_2)](11-quantum-group-uq-sl2.md): the main non-cocommutative Hopf algebra, whose missing swap this card repairs.
- [Modules, comodules and integrals](09-modules-comodules-and-integrals-of-hopf-algebras.md): how $`\Delta`$ makes $`V \otimes W`$ a module, and the dual Hopf algebra used to build the double.
- [Hopf algebras](07-hopf-algebras-from-groups.md): coproduct, counit and antipode, with $`k[G]`$ and $`k^G`$ as the first examples.
- [Conjugacy and the class equation](../../03-Algebra/08-Groups/10-conjugacy-and-the-class-equation.md): classes, centralisers and $`\lvert C\rvert \cdot \lvert Z(x)\rvert = \lvert G\rvert`$, used in the count.
- [Character tables](../../03-Algebra/12-Group%20Representations/03-character-tables.md): the simple modules of $`S_3`$, $`\mathbb{Z}/2`$ and $`\mathbb{Z}/3`$, and why their squared dimensions add to the group's size.
- [Tensor products](../../03-Algebra/11-Duals%2C%20Quotients%20and%20Tensors/03-tensor-products.md): $`V \otimes W`$, the flip, and maps acting on each factor.

## Where this goes next

- [Braided monoidal categories](../../24-Computability%20and%20complexity/08-Categories%20in%20Depth/05-braided-monoidal-categories-and-yang-baxter.md): the swap of this card made into the axioms of a category, with the braid-form R-matrix of $`U_q(\mathfrak{sl}_2)`$ on $`V \otimes V`$.
- [Braid groups](../../23-Differential%20geometry%20and%20Lie%20groups/11-Geometric%20Group%20Theory/12-braid-groups.md): the groups that every braiding represents, with Artin's relation, which Step 3 delivers.

The question this card leaves open: twisting $`D(G)`$ by a 3-cocycle gives the twisted doubles of Dijkgraaf, Pasquier and Roche, whose module categories are modular tensor categories behind topological field theories; which finite groups and twists give anyons rich enough for universal quantum computation?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Drinfeld, [Quantum groups](https://doi.org/10.1007/BF01247086), Journal of Soviet Mathematics 41 (1988) 898–915, the translation of his 1986 Congress address: quasitriangular Hopf algebras, the universal R-matrix and the quantum double.
- Kassel, [*Quantum Groups*](https://doi.org/10.1007/978-1-4612-0783-2), Graduate Texts in Mathematics 155 (Springer, 1995): chapter VIII on the Yang-Baxter equation, braided bialgebras and the Drinfeld element; chapter IX on the double; chapter XVII on $`U_h(\mathfrak{sl}_2)`$ and its R-matrix.
- Majid, [*Foundations of Quantum Group Theory*](https://doi.org/10.1017/CBO9780511613104) (Cambridge, 1995): chapter 2 on quasitriangular Hopf algebras and chapter 7 on the quantum double.
- Dijkgraaf, Pasquier and Roche, [Quasi Hopf algebras, group cohomology and orbifold models](https://doi.org/10.1016/0920-5632(91)90123-V), Nuclear Physics B Proceedings Supplements 18B (1991) 60–72: $`D(G)`$ and its twisted versions, with modules labelled by a class and a centraliser module.
- Kitaev, [Fault-tolerant quantum computation by anyons](https://doi.org/10.1016/S0003-4916(02)00018-0), Annals of Physics 303 (2003) 2–30: the quantum double model, the toric code as $`D(\mathbb{Z}/2)`$, and anyons as $`D(G)`$-modules.

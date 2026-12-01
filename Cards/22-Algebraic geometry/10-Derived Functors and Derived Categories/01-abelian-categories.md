# Abelian categories: where every arrow has a kernel and a cokernel, and the image computed both ways agrees

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Derived Functors and Derived Categories](../README.md#s10) → Abelian categories

---

## General Overview

Multiply the whole numbers by 2. Nothing but 0 goes to 0, so the map kills nothing. It misses every odd number. Among all abelian groups (sets with an addition where order does not matter), that miss is recorded as $`\mathbb{Z}/2`$, a counter that wraps at 2.

Now keep only the **free** abelian groups: $`\mathbb{Z}^n`$, the grids of whole-number points. The leftover $`\mathbb{Z}/2`$ is not a grid. Its nonzero member doubles to 0, and no nonzero grid point does that. So the leftover has nowhere to live.

The result is strange. Inside the grids, "times 2" on ℤ kills nothing and misses nothing that any grid can see. Yet it has no inverse, because half of 1 is not a whole number. A second world, vector spaces over the two-element field $`\mathbb{F}_2`$ with one marked subspace, fails in the same way: the identity map from "nothing marked" to "everything marked" kills nothing, misses nothing, and has no inverse.

An **abelian category** is a world of objects and maps where this cannot happen. Every map has a kernel (what it kills) and a cokernel (what it misses) inside the world, and the image built from the source matches the image built from the target. Modules over any ring pass. On this shelf's ring $`R = \mathbb{F}_2[x]/(x^2)`$, "times x" kills 2 members and reaches 2, and the two builds match member for member.

**An abelian category is an additive category in which every arrow has a kernel and a cokernel and the canonical arrow from the coimage (the source with the kernel blurred out) to the image (the part of the target the cokernel kills) is an isomorphism; modules over a ring and sheaves of abelian groups pass, while free abelian groups and filtered vector spaces are additive but fail the last test.**

**What kind of fact this is:** additive and abelian category are definitions. That modules form an abelian category is a theorem, proved on this card in Why it works. That sheaves of abelian groups do is a theorem stated here, with the key step and a source. The two failures are proved here and checked by the code.

### The picture: one arrow, built two ways

```mermaid
flowchart LR
    K["ker f<br/>what f kills"] --> A["A"]
    A -->|"blur ker f to 0"| CI["coim f<br/>built from the source"]
    CI -->|"comparison arrow"| IM["im f<br/>built from the target"]
    IM --> B["B"]
    B -->|"blur what f reaches to 0"| CK["coker f<br/>what f misses"]
```

Going along the middle row from A to B gives f itself. An abelian category asks that the middle arrow be an isomorphism for every f.

---

## The formula

Category words first, one line each.

- A **category** has **objects** and **arrows** $`f\colon A \to B`$. Arrows $`A \to B`$ and $`B \to C`$ compose to $`g \circ f\colon A \to C`$, composing is associative, and each object has an identity arrow $`1_A`$.
- $`\mathrm{Hom}(A, B)`$ is the set of arrows from A to B.
- An **isomorphism** is an arrow with a two-sided inverse: $`g \circ f = 1_A`$ and $`f \circ g = 1_B`$.
- A **functor** from one category to another sends objects to objects and arrows to arrows, keeping identities and composition.
- A **universal property** defines an object together with an arrow by saying that every other candidate arrow factors through it in exactly one way.

Notation from earlier cards: a **module** over a ring R is a set that adds, with scalars from R ([Modules](../06-Schemes%20and%20Modern%20Language/05-modules-and-the-structure-theorem.md)). The **direct sum** $`\oplus`$ puts two objects side by side ([Direct sums and quotient spaces](../../03-Algebra/11-Duals%2C%20Quotients%20and%20Tensors/01-direct-sums-and-quotient-spaces.md)). Bars count members: $`\lvert M\rvert`$ is how many members M has.

**An additive category** is a category with three extra pieces.

1. Each $`\mathrm{Hom}(A, B)`$ is an abelian group, and composing distributes over its addition: $`g \circ (f + f') = g \circ f + g \circ f'`$, and the same on the other side.
2. A **zero object** 0, with exactly one arrow to and from every object. The **zero arrow** $`A \to 0 \to B`$ is the 0 of $`\mathrm{Hom}(A, B)`$.
3. Every two objects have a **biproduct** $`A \oplus B`$: arrows $`i_1, i_2`$ in and $`p_1, p_2`$ out with $`p_1 i_1 = 1`$, $`p_2 i_2 = 1`$, $`p_1 i_2 = 0`$, $`p_2 i_1 = 0`$ and $`i_1 p_1 + i_2 p_2 = 1`$.

**Kernel and cokernel, by universal property.** A **kernel** of f is an object $`\ker f`$ with an arrow $`\ker f \to A`$ that f sends to 0, such that every arrow t with $`f \circ t = 0`$ factors through it in exactly one way. A **cokernel** is the mirror image: an arrow $`c\colon B \to \mathrm{coker}\, f`$ with $`c \circ f = 0`$, through which every arrow u with $`u \circ f = 0`$ factors in exactly one way.

From these two, the image is built two ways:

- the **coimage** $`\mathrm{coim}\, f`$ is the cokernel of $`\ker f \to A`$: A with what f kills blurred to 0;
- the **image** $`\mathrm{im}\, f`$ is the kernel of $`B \to \mathrm{coker}\, f`$: the part of B that the cokernel kills.

Step 1 shows that f always factors through both, with one arrow $`\bar f`$ between them, the **comparison arrow**:

```math
f \;=\; \Big( A \twoheadrightarrow \mathrm{coim}\, f \xrightarrow{\;\bar f\;} \mathrm{im}\, f \hookrightarrow B \Big)
```

**Read it aloud:** every arrow is "blur out what it kills", then the comparison, then "include the part of the target it reaches".

An additive category is **abelian** when it has two more properties:

4. every arrow has a kernel and a cokernel;
5. for every arrow f, the comparison $`\bar f\colon \mathrm{coim}\, f \to \mathrm{im}\, f`$ is an isomorphism.

On the house ring $`R = \mathbb{F}_2[x]/(x^2)`$, with members 0, 1, x and 1 + x, take f = times x. It kills {0, x}, so $`\mathrm{coim}\, f = R/(x)`$ has 2 members. It reaches {0, x}, so $`\mathrm{im}\, f`$ has 2 members. The comparison sends the class of 1 to x, a match. That f is the two maps of the shelf's non-split row $`0 \to \mathbb{F}_2 \to R \to \mathbb{F}_2 \to 0`$ composed: R onto $`\mathbb{F}_2`$, then $`\mathbb{F}_2`$ into R. The [Yoneda Ext](07-yoneda-ext-and-the-yoneda-product.md) card tells that row's Ext story.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`A, B`$; $`f, g, t, u`$; $`a, h`$ | objects; arrows; members of an object | R and R; f = times x; h would solve 2h = 1 | — |
| $`\mathrm{Hom}(A, B)`$, $`+`$, $`\circ`$, $`1_A`$ | the arrows from A to B and their addition; composing; the identity arrow | 4 R-linear arrows $`R \to R`$ | more arrows to test |
| $`0`$ | the zero object, and the zero arrow through it | the module with one member | — |
| $`\oplus`$; $`i_1, i_2, p_1, p_2`$ | the biproduct; its inclusions and projections | $`R \oplus \mathbb{F}_2`$, 8 members | — |
| $`\ker f`$, $`\mathrm{coker}\, f`$ | what f kills; what f misses, each with its arrow | {0, x}; $`R/(x)`$ | — |
| $`\mathrm{coim}\, f`$, $`\mathrm{im}\, f`$ | the image built from the source; built from the target | 2 members each | — |
| $`q, j, c`$; $`f'`$ | the arrows $`A \to \mathrm{coim}\, f`$, $`\mathrm{im}\, f \to B`$, $`B \to \mathrm{coker}\, f`$; f with its kernel blurred out | q sends 1 + x to the class of 1 | — |
| $`\bar f`$ | the comparison arrow | class of 1 goes to x | an isomorphism, or the category is not abelian |
| $`R`$, $`\mathbb{F}_2`$, $`k`$ | the ring $`\mathbb{F}_2[x]/(x^2)`$; the field {0, 1}; the field of a filtered space | k = $`\mathbb{F}_2`$ throughout | — |
| $`\mathbb{Z}`$, $`\mathbb{Z}^n`$, $`\mathbb{Z}/n`$ | whole numbers; grids; the counter that wraps at n | n = 2 | the missing cokernel has n members |
| $`(V, F)`$, $`(W, F')`$ | filtered spaces: a vector space with a marked subspace | (k, 0) and (k, k) | a bigger mark on the target makes strictness harder |
| $`\lvert M\rvert`$ | how many members M has | $`\lvert R\rvert = 4`$ | — |

### When it holds

- **The arrows add.** Kernels need a zero arrow to aim at. Sets with functions have no addition and no zero arrows, so "what goes to 0" means nothing there.
- **Cokernels are the category's own, not borrowed.** Among grids the cokernel of times 2 exists and is 0, since $`\mathbb{Z}/2`$ is not an object. With it the comparison comes out as times 2, which is no isomorphism, so axiom 5 fails.
- **The comparison must be an isomorphism, not just one-to-one and onto underneath.** In filtered spaces over $`\mathbb{F}_2`$, the identity $`(k, 0) \to (k, k)`$ has comparison the identity of k as a set map, yet no inverse respects the marked subspaces.
- **Sheaves need their cokernel glued.** The cokernel of a map of sheaves is the cokernel taken open set by open set, then made into a sheaf. Without that last step it can fail to glue, and then it is not an object of the category.
- **The field and ring are named.** Every finite check here runs over $`\mathbb{F}_2`$ or ℤ. The theorem for modules holds over any ring.

---

## Why it works

### Step 0: one image, two recipes

The image of a map can be described from either end. From the source: take A and blur out what f kills. From the target: take the part of B that f reaches. For modules both recipes give the set of values f(a), and the first isomorphism theorem says they match. A general category has no "set of values", so both recipes must be written with arrows alone, and the abelian axiom demands the match.

### Step 1: the comparison arrow always exists

Write $`q\colon A \to \mathrm{coim}\, f`$ and $`j\colon \mathrm{im}\, f \to B`$. Since f kills its kernel, f factors through the cokernel of the kernel: $`f = f' \circ q`$. Then $`f'`$ is killed by $`\mathrm{coker}\, f`$, so it factors through the kernel of the cokernel: $`f' = j \circ \bar f`$.

<details>
<summary>Detailed proof: why the second factoring works</summary>

Write c for the arrow $`B \to \mathrm{coker}\, f`$. Then

$`\displaystyle c \circ f' \circ q = c \circ f = 0.`$

A cokernel arrow such as q cancels on the right: if $`u \circ q = 0`$, then u and the zero arrow both factor $`u \circ q = 0`$ through q, and uniqueness forces u = 0. So $`c \circ f' = 0`$, and the universal property of $`j = \ker c`$ gives one $`\bar f`$ with $`j \circ \bar f = f'`$. Each factoring is unique, so $`\bar f`$ is the only arrow with $`f = j \circ \bar f \circ q`$.

</details>

### Step 2: modules over a ring pass every axiom

Fix a ring R and its modules.

- **Additive.** Add arrows value by value: $`(f + f')(a) = f(a) + f'(a)`$. The zero object is {0}. The biproduct is $`A \oplus B`$ with $`i_1(a) = (a, 0)`$, $`p_1(a, b) = a`$ and so on.
- **Kernels and cokernels.** The kernel is the submodule $`\{a : f(a) = 0\}`$ with its inclusion. The cokernel is the quotient $`B / f(A)`$. Both satisfy the universal properties, because an arrow that kills a submodule passes to the quotient.
- **The comparison.** Here $`\mathrm{coim}\, f = A/\ker f`$ and $`\mathrm{im}\, f = f(A)`$, and $`\bar f`$ sends the class of a to f(a). It is well defined, one-to-one and onto. That is the first isomorphism theorem from [Direct sums and quotient spaces](../../03-Algebra/11-Duals%2C%20Quotients%20and%20Tensors/01-direct-sums-and-quotient-spaces.md), now for modules. Its inverse respects scalars, so it is an isomorphism of modules.

The code checks this on R-modules for $`R = \mathbb{F}_2[x]/(x^2)`$. Among $`\mathbb{F}_2`$, R and $`R \oplus \mathbb{F}_2`$ there are 66 R-linear arrows. For all 66, the class-by-class comparison is one-to-one and onto, and the sizes agree with Gaussian elimination.

### Step 3: the test both failures flunk

An arrow f is **mono** when $`f \circ t = f \circ t'`$ forces $`t = t'`$, and **epi** when $`u \circ f = u' \circ f`$ forces $`u = u'`$. When kernels and cokernels exist in an additive category, mono means the kernel is 0 and epi means the cokernel is 0.

In an abelian category, an arrow that is mono and epi is an isomorphism. The kernel is 0, so the coimage is A itself. The cokernel is 0, so the image is B itself. Then $`f = \bar f`$, and $`\bar f`$ is an isomorphism by axiom 5.

So any additive category with an arrow that is mono and epi but has no inverse is not abelian. Both counterexamples are of this kind.

### Step 4: free abelian groups have kernels and cokernels, but times 2 breaks axiom 5

Take the finitely generated free abelian groups $`\mathbb{Z}^n`$, with integer matrices as arrows. The category is additive: matrices add, 0 is $`\mathbb{Z}^0`$, and $`\mathbb{Z}^m \oplus \mathbb{Z}^n = \mathbb{Z}^{m+n}`$.

- **Kernels exist.** The kernel of an integer matrix is a subgroup of a grid, which is again a grid.
- **Cokernels exist, but are not the familiar ones.** Among all abelian groups, the cokernel of a matrix is a grid plus a finite part that wraps. No arrow from it into a grid can see the wrapping part, so the category's cokernel is the familiar one with that part removed.
- **Times 2 on ℤ.** The familiar cokernel is $`\mathbb{Z}/2`$, all wrapping part, so the category's cokernel is 0. No nonzero arrow $`\mathbb{Z} \to \mathbb{Z}^m`$ is killed by times 2, so times 2 is epi. It is mono too, since 2a = 2b forces a = b.
- **The comparison.** Kernel 0 gives coim = ℤ, cokernel 0 gives im = ℤ, and the comparison is times 2 itself. It is not an isomorphism: no whole number h has 2h = 1.

The comparison misses the odd numbers. The missing $`\mathbb{Z}/2`$ records that miss in its 2 members: the even class, which times 2 hits, and the odd class, which it misses.

### Step 5: filtered spaces have kernels and cokernels, but the marked parts disagree

A **filtered vector space** over a field k is a pair (V, F): a vector space V and a marked subspace F. An arrow $`(V, F) \to (W, F')`$ is a linear map f with $`f(F) \subseteq F'`$. The category is additive: such maps add, and $`(V, F) \oplus (W, F') = (V \oplus W, F \oplus F')`$.

Kernels and cokernels exist. The kernel is ker f marked by $`F \cap \ker f`$. The cokernel is $`W / f(V)`$ marked by the image of F′. Follow the two recipes:

- the coimage is $`V / \ker f`$, marked by the image of F: as a subspace of im f, it is f(F);
- the image is f(V), marked by $`F' \cap f(V)`$.

The underlying spaces match. The marks match only when $`f(F) = F' \cap f(V)`$. Maps with this property are called **strict**.

Over $`k = \mathbb{F}_2`$, the identity of k from (k, 0) to (k, k) is not strict. The coimage's mark has 1 member, only 0. The image's mark has 2. The only arrow back, $`(k, k) \to (k, 0)`$, is the zero map, since it must send all of k into 0. So the identity has kernel 0, cokernel 0, and no inverse.

This is not a rare accident. The code lists all 8 filtered spaces over $`\mathbb{F}_2`$ of dimension at most 2 and all 325 arrows between them. The comparison fails for 91. Of the 76 arrows with kernel 0 and cokernel 0, 43 have no inverse.

### Step 6: sheaves of abelian groups, stated

A sheaf of abelian groups on a space X gives an abelian group of sections over each open set, with restrictions and gluing ([Sheaves](../05-Cohomology%20and%20the%20Hodge%20Conjecture/01-sheaves-in-outline.md)). Arrows are compatible families of homomorphisms. These sheaves form an abelian category, as the 1957 paper in Sources proves.

The key steps:

1. Arrows add section by section, and the zero sheaf and direct sums are built open set by open set.
2. The kernel is the kernel on each open set: it already glues.
3. The cokernel is the cokernel on each open set, then made into a sheaf (**sheafified**), because the section-by-section quotients may fail to glue.
4. An arrow of sheaves is an isomorphism when it is one at every **stalk**: the sections near one point, two counted as equal when they agree on some smaller open set around it. At each stalk the comparison is the first isomorphism theorem for abelian groups.

The code does not check this case; the source does.

### Step 7: what an abelian category buys

Every argument made by chasing elements through rows of modules carries over. The snake lemma, the five lemma and long exact sequences from [Exact sequences of modules](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/01-exact-sequences-and-the-snake-lemma.md) hold in any abelian category. [Exact functors](02-exact-functors-limits-and-the-embedding-theorem.md) explains why: a small abelian category embeds in modules over a ring without changing which rows are exact.

An equivalent form of axiom 5 is easier to test: every mono is the kernel of some arrow, and every epi is the cokernel of some arrow. Times 2 on ℤ fails it among grids, since it is epi but is the cokernel of nothing.

---

## Worked numbers, by hand

The house ring $`R = \mathbb{F}_2[x]/(x^2)`$, with $`x^2 = 0`$ and 1 + 1 = 0, and the two failures.

| Step | Arithmetic | Value |
| --- | --- | --- |
| times x on R | 0 ↦ 0, 1 ↦ x, x ↦ x² = 0, 1 + x ↦ x | — |
| $`\ker f`$ | members sent to 0 | {0, x}, 2 members |
| $`\mathrm{coim}\, f`$ | 4 members, blurred in classes of 2 | {0, x} and {1, 1 + x}: 2 members |
| $`\mathrm{im}\, f`$ | values reached | {0, x}: 2 members |
| $`\bar f`$ | class {0, x} ↦ 0, class {1, 1 + x} ↦ x | one-to-one and onto |
| all R-linear arrows among $`\mathbb{F}_2`$, R, $`R \oplus \mathbb{F}_2`$ | 2 + 2 + 4 + 2 + 4 + 8 + 4 + 8 + 32 | 66, all pass |
| times 2 on ℤ, in grids | ker 0, category cokernel 0 | coim = ℤ, im = ℤ |
| its comparison | f = 1 ∘ f̄ ∘ 1 | times 2: misses the odd class |
| identity (k, 0) → (k, k) | marks: f(F) = {0}, $`F' \cap k = k`$ | 1 member against 2 |
| arrows back $`(k, k) \to (k, 0)`$ | must send all of k into 0 | 1 arrow, the zero map: no inverse |

**Modules pass: the image built from the source and from the target match, member for member. The grids fail by a factor of 2, and the filtered spaces fail by a marked subspace of 1 member against 2.**

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Use the familiar cokernel $`\mathbb{Z}/2`$ inside the grids | $`\mathbb{Z}/2`$ has 2 members killed by 2, a grid has 1 | $`\mathbb{Z}/2`$ is not an object of the category |
| Read "kernel 0 and cokernel 0" as isomorphism | identity (k, 0) → (k, k): 1 arrow back, 0 inverses; 43 of 76 such arrows over $`\mathbb{F}_2`$ | that step needs axiom 5 |
| Stop at "additive, with kernels and cokernels" | grids pass, yet times 2 has comparison times 2, missing the odd class | the comparison axiom is a separate test |
| Compare images as spaces and forget the marks | k and k match; the marks have 1 and 2 members | in filtered spaces, the mark is part of the object |

---

## Code, from first principles, and it actually runs

The programs list every arrow in three small categories and build kernels, cokernels and both images from scratch. A vector over $`\mathbb{F}_2`$ is a bitmask, and a linear map is the list of where the basis goes. Independent roads reach each claim:

1. **Modules over R.** The comparison is built class by class for all 66 arrows, and the sizes of kernel and image are checked against Gaussian elimination. Sums and composites of R-linear arrows are tested R-linear, and the 32 arrows $`R \oplus \mathbb{F}_2 \to R \oplus \mathbb{F}_2`$ are counted against the four corners, 4 · 2 · 2 · 2.
2. **Grids.** A search over a window of whole numbers finds every arrow killed by times n and every candidate inverse, checked against the wrap-around argument.
3. **Filtered spaces.** Strictness is tested in the target, as $`f(F) = F' \cap f(V)`$, and in the source, as "everything f sends into F′ lies in F + ker f". For arrows with kernel 0 and cokernel 0, a search for an inverse arrow is checked against both.

### Python

```python
# Abelian categories, checked by brute force: kernels, cokernels, and the image computed two ways.
# Three categories: modules over R = F2[x]/(x^2); free abelian groups; filtered vector spaces over F2.
# A vector over F2 is a bitmask; a linear map is the list of images of the basis vectors.
from itertools import product

def apply(f, v):
    out, i = 0, 0
    while v:
        if v & 1:
            out ^= f[i]
        v, i = v >> 1, i + 1
    return out

def rank(vecs):  # Gaussian elimination over F2: road 2 for every size
    rows, r = list(vecs), 0
    for bit in range(8):
        piv = next((i for i in range(r, len(rows)) if rows[i] >> bit & 1), None)
        if piv is None:
            continue
        rows[r], rows[piv] = rows[piv], rows[r]
        rows = [w ^ rows[r] if i != r and w >> bit & 1 else w for i, w in enumerate(rows)]
        r += 1
    return r

def linear_maps(n, m):
    return [list(c) for c in product(range(2 ** m), repeat=n)]

def compare(f, n):  # road 1: build coim = A/ker, send each class [a] to f(a); count what goes wrong
    ker = [v for v in range(2 ** n) if apply(f, v) == 0]
    classes = {frozenset(v ^ k for k in ker) for v in range(2 ** n)}
    values = [{apply(f, v) for v in c} for c in classes]
    well_defined = all(len(s) == 1 for s in values)
    im = {apply(f, v) for v in range(2 ** n)}
    bijective = well_defined and len({min(s) for s in values}) == len(classes) == len(im)
    return len(ker), len(classes), len(im), bijective

# ---- 1. modules over R = F2[x]/(x^2): a module is (dimension over F2, what x does to each basis vector)
MODS = {"F2": (1, [0]), "R": (2, [2, 0]), "R+F2": (3, [2, 0, 0])}
def r_linear(f, a, b):
    return all(apply(f, a[1][i]) == apply(b[1], f[i]) for i in range(a[0]))
def hom(a, b):
    return [f for f in linear_maps(a[0], b[0]) if r_linear(f, a, b)]
total = good = 0
for (na, a), (nb, b) in product(MODS.items(), repeat=2):
    for f in hom(a, b):
        k, c, i, ok = compare(f, a[0])
        r = rank(f)
        assert (k, i) == (2 ** (a[0] - r), 2 ** r), "brute-force sizes against Gaussian elimination"
        total, good = total + 1, good + ok
print(f"modules: R-linear maps among F2, R, R+F2: {total}; image both ways agrees for {good}")
print("  arrows by pair: " + ", ".join(f"{na}->{nb} {len(hom(a, b))}" for (na, a), (nb, b) in product(MODS.items(), repeat=2)))
print("  members: " + ", ".join(f"|{na}| = {2 ** a[0]}" for na, a in MODS.items()))
assert good == total
R = MODS["R"]
k, c, i, ok = compare([2, 0], 2)  # times x on R: 1 -> x, x -> 0
print(f"times x on R: |ker| = {k}, |coim| = {c}, |im| = {i}, comparison bijective: {ok}")
F, F2 = MODS["R+F2"], MODS["F2"]
comp = [[apply(g, v) for v in f] for f in hom(R, F) for g in hom(F, R)]  # g after f: where the basis of R goes
sums = [[u ^ w for u, w in zip(f, f2)] for f in hom(R, F) for f2 in hom(R, F)]
closed = all(r_linear(h, R, R) for h in comp) and all(r_linear(h, R, F) for h in sums)
corners = [len(hom(s, t)) for s in (R, F2) for t in (R, F2)]  # Hom(R,R), Hom(R,F2), Hom(F2,R), Hom(F2,F2)
i1, i2, p1, p2 = [1, 2], [4], [1, 2, 0], [0, 0, 1]  # biproduct R+F2 with inclusions and projections
idsum = [apply(i1, apply(p1, v)) ^ apply(i2, apply(p2, v)) for v in range(8)]
print(f"additive: {len(comp)} composites and {len(sums)} sums of R-linear maps are R-linear: {closed}")
print(f"  biproduct: |Hom(R+F2, R+F2)| = {len(hom(F, F))} = {' * '.join(map(str, corners))}; "
      f"i1 p1 + i2 p2 = identity: {idsum == list(range(8))}")
assert closed, "composites and sums tested against what x does"
assert len(hom(F, F)) == corners[0] * corners[1] * corners[2] * corners[3], "Hom of a biproduct against its corners"
assert idsum == list(range(8)), "i1 p1 + i2 p2 against the identity"

# ---- 2. finitely generated free abelian groups Z^m, maps = integer matrices; times n on Z
W = 12
def free_story(n):
    win = range(-W, W + 1)  # a map Z -> Z^m is the image of 1, a vector in the window
    killed = [g for m in (1, 2) for g in product(win, repeat=m) if any(g) and all(n * x == 0 for x in g)]
    mono = all(a == b for a in win for b in win if n * a == n * b)
    ab_cok = len({v % n for v in win})  # the Ab cokernel Z/n, counted by residues
    inverses = [h for h in win if n * h == 1]
    return len(killed), mono, ab_cok, len(inverses)
for n in (2, 3):
    killed, mono, ab_cok, inv = free_story(n)
    print(f"free groups, times {n} on Z: nonzero maps out of Z it kills: {killed}, so cokernel 0 and epi; "
          f"mono: {mono}; inverses: {inv}")
    print(f"  coim = Z, im = Z, comparison = times {n}; the cokernel among all abelian groups, Z/{n}, has {ab_cok} members")
    assert (killed, mono, ab_cok, inv) == (0, True, n, 0), "window search against the torsion argument"
print(f"members killed by 2: Z/2 has {sum(2 * v % 2 == 0 for v in range(2))}, "
      f"Z (window) has {sum(2 * v == 0 for v in range(-W, W + 1))}")

# ---- 3. filtered vector spaces over F2: (V, F) with F a subspace; maps send F into F'
def subspaces(n):
    return sorted({frozenset({apply(list(g), v) for v in range(2 ** len(g))})
                   for k in range(n + 1) for g in product(range(2 ** n), repeat=k)}, key=len)
OBJ = [(n, s) for n in (0, 1, 2) for s in subspaces(n)]
def fhom(a, b):
    return [f for f in linear_maps(a[0], b[0]) if all(apply(f, v) in b[1] for v in a[1])]
def dims_ok(f, a, b):  # road 1: comparison is iso exactly when f(F) fills F' meet im f
    im = {apply(f, v) for v in range(2 ** a[0])}
    return len({apply(f, v) for v in a[1]}) == len(b[1] & im)
def preimage_ok(f, a, b):  # road 2, in the source: everything f sends into F' is in F + ker f
    ker = [v for v in range(2 ** a[0]) if apply(f, v) == 0]
    return {v for v in range(2 ** a[0]) if apply(f, v) in b[1]} <= {u ^ k for u in a[1] for k in ker}
nmaps = nbij = nbad_bij = nbad = 0
for a, b in product(OBJ, repeat=2):
    for f in fhom(a, b):
        nmaps += 1
        nbad += not dims_ok(f, a, b)
        assert dims_ok(f, a, b) == preimage_ok(f, a, b), "target test against source test"
        if a[0] == b[0] and rank(f) == a[0]:  # zero kernel and zero cokernel
            nbij += 1
            inv = [g for g in fhom(b, a) if all(apply(g, apply(f, v)) == v for v in range(2 ** a[0]))]
            assert (len(inv) == 1) == dims_ok(f, a, b), "inverse search against the dimension test"
            nbad_bij += not inv
print(f"filtered: {len(OBJ)} objects of dimension <= {max(a[0] for a in OBJ)}, {nmaps} maps, comparison fails for {nbad}")
print(f"  zero kernel and zero cokernel: {nbij} maps; no inverse for {nbad_bij}")
A, B = (1, frozenset({0})), (1, frozenset({0, 1}))
inv = [g for g in fhom(B, A) if apply(g, 1) == 1]
print(f"identity (k, 0) -> (k, k): |ker| = {sum(apply([1], v) == 0 for v in range(2))}, |coker| = {2 ** (1 - rank([1]))}, "
      f"|f(F)| = {len({apply([1], v) for v in A[1]})}, |F' meet im| = {len(B[1])}, "
      f"maps back: {len(fhom(B, A))}, inverses: {len(inv)}")
assert dims_ok([1], A, B) is False and inv == [] and len(OBJ) == 8
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
modules: R-linear maps among F2, R, R+F2: 66; image both ways agrees for 66
  arrows by pair: F2->F2 2, F2->R 2, F2->R+F2 4, R->F2 2, R->R 4, R->R+F2 8, R+F2->F2 4, R+F2->R 8, R+F2->R+F2 32
  members: |F2| = 2, |R| = 4, |R+F2| = 8
times x on R: |ker| = 2, |coim| = 2, |im| = 2, comparison bijective: True
additive: 64 composites and 64 sums of R-linear maps are R-linear: True
  biproduct: |Hom(R+F2, R+F2)| = 32 = 4 * 2 * 2 * 2; i1 p1 + i2 p2 = identity: True
free groups, times 2 on Z: nonzero maps out of Z it kills: 0, so cokernel 0 and epi; mono: True; inverses: 0
  coim = Z, im = Z, comparison = times 2; the cokernel among all abelian groups, Z/2, has 2 members
free groups, times 3 on Z: nonzero maps out of Z it kills: 0, so cokernel 0 and epi; mono: True; inverses: 0
  coim = Z, im = Z, comparison = times 3; the cokernel among all abelian groups, Z/3, has 3 members
members killed by 2: Z/2 has 2, Z (window) has 1
filtered: 8 objects of dimension <= 2, 325 maps, comparison fails for 91
  zero kernel and zero cokernel: 76 maps; no inverse for 43
identity (k, 0) -> (k, k): |ker| = 1, |coker| = 1, |f(F)| = 1, |F' meet im| = 2, maps back: 1, inverses: 0
ALL CHECKS PASS
```

### Rust

The same lists and labels, built with `rustc --edition 2021 -O`.

```rust
// Abelian categories, checked by brute force: kernels, cokernels, and the image computed two ways.
// Three categories: modules over R = F2[x]/(x^2); free abelian groups; filtered vector spaces over F2.
// A vector over F2 is a bitmask; a linear map is the list of images of the basis vectors.
use std::collections::BTreeSet;

fn apply(f: &[u32], mut v: u32) -> u32 {
    let (mut out, mut i) = (0, 0);
    while v != 0 {
        if v & 1 == 1 { out ^= f[i]; }
        v >>= 1;
        i += 1;
    }
    out
}

fn rank(vecs: &[u32]) -> usize { // Gaussian elimination over F2: road 2 for every size
    let (mut rows, mut r) = (vecs.to_vec(), 0);
    for bit in 0..8 {
        let piv = match (r..rows.len()).find(|&i| rows[i] >> bit & 1 == 1) { Some(p) => p, None => continue };
        rows.swap(r, piv);
        for i in 0..rows.len() {
            if i != r && rows[i] >> bit & 1 == 1 { rows[i] ^= rows[r]; }
        }
        r += 1;
    }
    r
}

fn linear_maps(n: usize, m: usize) -> Vec<Vec<u32>> {
    let mut out = vec![vec![]];
    for _ in 0..n {
        out = out.iter().flat_map(|f| (0..1u32 << m).map(move |x| { let mut g = f.clone(); g.push(x); g })).collect();
    }
    out
}

// road 1: build coim = A/ker, send each class [a] to f(a); count what goes wrong
fn compare(f: &[u32], n: usize) -> (usize, usize, usize, bool) {
    let all: Vec<u32> = (0..1u32 << n).collect();
    let ker: Vec<u32> = all.iter().copied().filter(|&v| apply(f, v) == 0).collect();
    let classes: BTreeSet<BTreeSet<u32>> = all.iter().map(|&v| ker.iter().map(|&k| v ^ k).collect()).collect();
    let values: Vec<BTreeSet<u32>> = classes.iter().map(|c| c.iter().map(|&v| apply(f, v)).collect()).collect();
    let well_defined = values.iter().all(|s| s.len() == 1);
    let im: BTreeSet<u32> = all.iter().map(|&v| apply(f, v)).collect();
    let mins: BTreeSet<u32> = values.iter().map(|s| *s.iter().next().unwrap()).collect();
    let bijective = well_defined && mins.len() == classes.len() && classes.len() == im.len();
    (ker.len(), classes.len(), im.len(), bijective)
}

type Module = (usize, Vec<u32>);
fn r_linear(f: &[u32], a: &Module, b: &Module) -> bool { (0..a.0).all(|i| apply(f, a.1[i]) == apply(&b.1, f[i])) }
fn hom(a: &Module, b: &Module) -> Vec<Vec<u32>> { linear_maps(a.0, b.0).into_iter().filter(|f| r_linear(f, a, b)).collect() }

type Obj = (usize, BTreeSet<u32>);
fn subspaces(n: usize) -> Vec<BTreeSet<u32>> {
    let mut set: BTreeSet<BTreeSet<u32>> = BTreeSet::new();
    for k in 0..=n {
        for g in linear_maps(k, n) { set.insert((0..1u32 << k).map(|v| apply(&g, v)).collect()); }
    }
    let mut v: Vec<BTreeSet<u32>> = set.into_iter().collect();
    v.sort_by_key(|s| s.len());
    v
}
fn fhom(a: &Obj, b: &Obj) -> Vec<Vec<u32>> {
    linear_maps(a.0, b.0).into_iter().filter(|f| a.1.iter().all(|&v| b.1.contains(&apply(f, v)))).collect()
}
fn dims_ok(f: &[u32], a: &Obj, b: &Obj) -> bool { // road 1: comparison is iso exactly when f(F) fills F' meet im f
    let im: BTreeSet<u32> = (0..1u32 << a.0).map(|v| apply(f, v)).collect();
    let ff: BTreeSet<u32> = a.1.iter().map(|&v| apply(f, v)).collect();
    ff.len() == b.1.intersection(&im).count()
}
fn preimage_ok(f: &[u32], a: &Obj, b: &Obj) -> bool { // road 2, in the source: everything f sends into F' is in F + ker f
    let ker: Vec<u32> = (0..1u32 << a.0).filter(|&v| apply(f, v) == 0).collect();
    let sum: BTreeSet<u32> = a.1.iter().flat_map(|&u| ker.iter().map(move |&k| u ^ k)).collect();
    (0..1u32 << a.0).filter(|&v| b.1.contains(&apply(f, v))).all(|v| sum.contains(&v))
}

fn main() {
    // ---- 1. modules over R = F2[x]/(x^2): a module is (dimension over F2, what x does to each basis vector)
    let mods: Vec<Module> = vec![(1, vec![0]), (2, vec![2, 0]), (3, vec![2, 0, 0])];
    let (mut total, mut good) = (0, 0);
    for a in &mods {
        for b in &mods {
            for f in hom(a, b) {
                let (k, _c, i, ok) = compare(&f, a.0);
                let r = rank(&f);
                assert_eq!((k, i), (1 << (a.0 - r), 1 << r), "brute-force sizes against Gaussian elimination");
                total += 1;
                good += ok as usize;
            }
        }
    }
    println!("modules: R-linear maps among F2, R, R+F2: {}; image both ways agrees for {}", total, good);
    let names = ["F2", "R", "R+F2"];
    let pairs: Vec<String> = (0..3).flat_map(|x| (0..3).map(move |y| (x, y)))
        .map(|(x, y)| format!("{}->{} {}", names[x], names[y], hom(&mods[x], &mods[y]).len())).collect();
    println!("  arrows by pair: {}", pairs.join(", "));
    println!("  members: {}", (0..3).map(|x| format!("|{}| = {}", names[x], 1 << mods[x].0)).collect::<Vec<_>>().join(", "));
    assert_eq!(good, total);
    let (k, c, i, ok) = compare(&[2, 0], 2); // times x on R: 1 -> x, x -> 0
    let cap = |b: bool| if b { "True" } else { "False" };
    println!("times x on R: |ker| = {}, |coim| = {}, |im| = {}, comparison bijective: {}", k, c, i, cap(ok));
    let (r_mod, f_mod, k_mod) = (&mods[1], &mods[2], &mods[0]);
    let (hrf, hfr) = (hom(r_mod, f_mod), hom(f_mod, r_mod));
    let comp: Vec<Vec<u32>> = hrf.iter().flat_map(|f| hfr.iter().map(move |g| f.iter().map(|&v| apply(g, v)).collect::<Vec<u32>>())).collect();
    let sums: Vec<Vec<u32>> = hrf.iter().flat_map(|f| hrf.iter().map(move |f2| f.iter().zip(f2).map(|(u, w)| u ^ w).collect::<Vec<u32>>())).collect();
    let closed = comp.iter().all(|h| r_linear(h, r_mod, r_mod)) && sums.iter().all(|h| r_linear(h, r_mod, f_mod));
    let corners: Vec<usize> = [r_mod, k_mod].iter().flat_map(|&s| [r_mod, k_mod].map(|t| hom(s, t).len())).collect();
    let (i1, i2, p1, p2) = ([1u32, 2], [4u32], [1u32, 2, 0], [0u32, 0, 1]);
    let idsum = (0..8).all(|v| apply(&i1, apply(&p1, v)) ^ apply(&i2, apply(&p2, v)) == v);
    println!("additive: {} composites and {} sums of R-linear maps are R-linear: {}", comp.len(), sums.len(), cap(closed));
    println!("  biproduct: |Hom(R+F2, R+F2)| = {} = {}; i1 p1 + i2 p2 = identity: {}", hom(f_mod, f_mod).len(),
             corners.iter().map(|c| c.to_string()).collect::<Vec<_>>().join(" * "), cap(idsum));
    assert!(closed, "composites and sums tested against what x does");
    assert_eq!(hom(f_mod, f_mod).len(), corners.iter().product::<usize>(), "Hom of a biproduct against its corners");
    assert!(idsum, "i1 p1 + i2 p2 against the identity");

    // ---- 2. finitely generated free abelian groups Z^m, maps = integer matrices; times n on Z
    const W: i64 = 12;
    for n in [2i64, 3] {
        let win: Vec<i64> = (-W..=W).collect();
        let mut killed = 0;
        for &x in &win { if x != 0 && n * x == 0 { killed += 1; } }
        for &x in &win { for &y in &win { if (x, y) != (0, 0) && n * x == 0 && n * y == 0 { killed += 1; } } }
        let mono = win.iter().all(|&a| win.iter().all(|&b| n * a != n * b || a == b));
        let ab_cok = win.iter().map(|&v| v.rem_euclid(n)).collect::<BTreeSet<i64>>().len() as i64;
        let inv = win.iter().filter(|&&h| n * h == 1).count();
        println!("free groups, times {} on Z: nonzero maps out of Z it kills: {}, so cokernel 0 and epi; mono: {}; inverses: {}",
                 n, killed, cap(mono), inv);
        println!("  coim = Z, im = Z, comparison = times {}; the cokernel among all abelian groups, Z/{}, has {} members", n, n, ab_cok);
        assert!((killed, mono, ab_cok, inv) == (0, true, n, 0), "window search against the torsion argument");
    }
    println!("members killed by 2: Z/2 has {}, Z (window) has {}",
             (0..2).filter(|v| 2 * v % 2 == 0).count(), (-W..=W).filter(|v| 2 * v == 0).count());

    // ---- 3. filtered vector spaces over F2: (V, F) with F a subspace; maps send F into F'
    let mut objs: Vec<Obj> = vec![];
    for n in 0..3 { for s in subspaces(n) { objs.push((n, s)); } }
    let (mut nmaps, mut nbij, mut nbad_bij, mut nbad) = (0, 0, 0, 0);
    for a in &objs {
        for b in &objs {
            for f in fhom(a, b) {
                nmaps += 1;
                if !dims_ok(&f, a, b) { nbad += 1; }
                assert_eq!(dims_ok(&f, a, b), preimage_ok(&f, a, b), "target test against source test");
                if a.0 == b.0 && rank(&f) == a.0 { // zero kernel and zero cokernel
                    nbij += 1;
                    let inv = fhom(b, a).into_iter()
                        .filter(|g| (0..1u32 << a.0).all(|v| apply(g, apply(&f, v)) == v)).count();
                    assert_eq!(inv == 1, dims_ok(&f, a, b), "inverse search against the dimension test");
                    if inv == 0 { nbad_bij += 1; }
                }
            }
        }
    }
    println!("filtered: {} objects of dimension <= {}, {} maps, comparison fails for {}", objs.len(), objs.iter().map(|o| o.0).max().unwrap(), nmaps, nbad);
    println!("  zero kernel and zero cokernel: {} maps; no inverse for {}", nbij, nbad_bij);
    let a: Obj = (1, [0u32].into_iter().collect());
    let b: Obj = (1, [0u32, 1].into_iter().collect());
    let back = fhom(&b, &a);
    let inv = back.iter().filter(|g| apply(g, 1) == 1).count();
    let ff: BTreeSet<u32> = a.1.iter().map(|&v| apply(&[1], v)).collect();
    println!("identity (k, 0) -> (k, k): |ker| = {}, |coker| = {}, |f(F)| = {}, |F' meet im| = {}, maps back: {}, inverses: {}",
             (0..2u32).filter(|&v| apply(&[1], v) == 0).count(), 1 << (1 - rank(&[1])), ff.len(), b.1.len(), back.len(), inv);
    assert!(!dims_ok(&[1], &a, &b) && inv == 0 && objs.len() == 8);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
modules: R-linear maps among F2, R, R+F2: 66; image both ways agrees for 66
  arrows by pair: F2->F2 2, F2->R 2, F2->R+F2 4, R->F2 2, R->R 4, R->R+F2 8, R+F2->F2 4, R+F2->R 8, R+F2->R+F2 32
  members: |F2| = 2, |R| = 4, |R+F2| = 8
times x on R: |ker| = 2, |coim| = 2, |im| = 2, comparison bijective: True
additive: 64 composites and 64 sums of R-linear maps are R-linear: True
  biproduct: |Hom(R+F2, R+F2)| = 32 = 4 * 2 * 2 * 2; i1 p1 + i2 p2 = identity: True
free groups, times 2 on Z: nonzero maps out of Z it kills: 0, so cokernel 0 and epi; mono: True; inverses: 0
  coim = Z, im = Z, comparison = times 2; the cokernel among all abelian groups, Z/2, has 2 members
free groups, times 3 on Z: nonzero maps out of Z it kills: 0, so cokernel 0 and epi; mono: True; inverses: 0
  coim = Z, im = Z, comparison = times 3; the cokernel among all abelian groups, Z/3, has 3 members
members killed by 2: Z/2 has 2, Z (window) has 1
filtered: 8 objects of dimension <= 2, 325 maps, comparison fails for 91
  zero kernel and zero cokernel: 76 maps; no inverse for 43
identity (k, 0) -> (k, k): |ker| = 1, |coker| = 1, |f(F)| = 1, |F' meet im| = 2, maps back: 1, inverses: 0
ALL CHECKS PASS
```

### Lean

Lean proves that modules and sheaves pass for any ring and any space and that the grids fail, and checks the worked numbers.

- Take any ring R. Then its modules have a zero object, biproducts, kernels and cokernels, and every comparison arrow $`\bar f`$ is an isomorphism.
- Take any space X. Then sheaves of abelian groups on X have a zero object, biproducts, kernels and cokernels, and every comparison arrow is an isomorphism.
- Among the grids, with every group map as an arrow, times 2 on ℤ is mono and epi but has no inverse.
- So no way of adding arrows makes the grids an abelian category.
- Times x on R kills 2 members and reaches 2.
- Take R, with 4 members. Then the coimage of times x has 4 / 2 = 2 classes, matching the image.
- The pair-by-pair arrow counts add to 66, and the four corners multiply to 32.
- $`\mathbb{Z}/2`$ has 2 members killed by 2.
- Take the window −12 to 12. Then only 0 there is killed by 2, and no h there has 2h = 1.
- Take $`k = \mathbb{F}_2`$. Then only one map k → k sends all of k into 0: the zero map.

The filtered-space failure, the arrow lists behind 66 and 32, and times 3 are left to the Python and Rust checks.

```lean
-- Abelian categories: modules over any ring and sheaves of abelian groups on any space have a zero object, biproducts, kernels and cokernels, and an isomorphism from coimage to image for every arrow, while the finitely generated free abelian groups admit no abelian structure because times 2 on ℤ is mono and epi with no inverse.
import Mathlib.Algebra.Category.ModuleCat.Abelian
import Mathlib.Algebra.Category.Grp.Abelian
import Mathlib.CategoryTheory.Sites.Abelian
import Mathlib.Topology.Sheaves.Abelian
import Mathlib.Data.Int.Interval
import Mathlib.CategoryTheory.ObjectProperty.FullSubcategory
import Mathlib.LinearAlgebra.FreeModule.Basic
import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
import Mathlib.Data.ZMod.Basic

open CategoryTheory CategoryTheory.Limits

universe u v

/-- Modules over a ring form an abelian category: there is a zero object and every two modules
have a biproduct, every R-linear arrow has a kernel and a cokernel, and for every arrow
f : M → N the comparison arrow from the coimage (M with the kernel blurred out) to the image
(the part of N the cokernel kills) is an isomorphism. -/
theorem moduleCat_coimage_image_comparison_isIso (R : Type u) [Ring R] :
    HasZeroObject (ModuleCat.{v} R) ∧ HasBinaryBiproducts (ModuleCat.{v} R) ∧
      HasKernels (ModuleCat.{v} R) ∧ HasCokernels (ModuleCat.{v} R) ∧
      ∀ {M N : ModuleCat.{v} R} (f : M ⟶ N), IsIso (Abelian.coimageImageComparison f) := by
  exact ⟨inferInstance, inferInstance, inferInstance, inferInstance, fun f => inferInstance⟩

/-- Sheaves of abelian groups on a topological space X form an abelian category: zero object,
biproducts, kernels, cokernels (the sheafified quotient), and for every arrow of sheaves the
comparison arrow from the coimage to the image is an isomorphism. -/
theorem sheaf_addCommGrp_coimage_image_comparison_isIso (X : TopCat.{u}) :
    HasZeroObject (TopCat.Sheaf AddCommGrpCat.{u} X) ∧
      HasBinaryBiproducts (TopCat.Sheaf AddCommGrpCat.{u} X) ∧
      HasKernels (TopCat.Sheaf AddCommGrpCat.{u} X) ∧
      HasCokernels (TopCat.Sheaf AddCommGrpCat.{u} X) ∧
      ∀ {F G : TopCat.Sheaf AddCommGrpCat.{u} X} (f : F ⟶ G),
        IsIso (Abelian.coimageImageComparison f) := by
  exact ⟨inferInstance, inferInstance, inferInstance, inferInstance, fun f => inferInstance⟩

/-- The finitely generated free abelian groups (the grids ℤⁿ), with all group homomorphisms
between them as arrows: a full subcategory of abelian groups. -/
abbrev FreeFGAb : Type 1 :=
  ObjectProperty.FullSubcategory
    (fun A : AddCommGrpCat.{0} => Module.Free ℤ A ∧ Module.Finite ℤ A)

/-- ℤ as an object of the category of finitely generated free abelian groups. -/
def zFree : FreeFGAb :=
  ⟨AddCommGrpCat.of ℤ, inferInstanceAs (Module.Free ℤ ℤ), inferInstanceAs (Module.Finite ℤ ℤ)⟩

/-- The arrow "times 2" from ℤ to ℤ in the category of finitely generated free abelian groups. -/
def timesTwo : zFree ⟶ zFree :=
  ObjectProperty.homMk (AddCommGrpCat.ofHom (AddMonoidHom.mulLeft (2 : ℤ)))

/-- Among finitely generated free abelian groups, times 2 on ℤ is mono (it kills nothing) and
epi (no arrow out of ℤ into a grid is killed by it), yet it is not an isomorphism; so this
category carries no abelian structure at all. -/
theorem free_fg_abelian_groups_not_abelian :
    Mono timesTwo ∧ Epi timesTwo ∧ ¬ IsIso timesTwo ∧ IsEmpty (Abelian FreeFGAb) := by
  have hmono : Mono timesTwo := by
    constructor
    intro W g h hgh
    ext x
    let φ : W.obj →+ ℤ := g.hom.hom
    let ψ : W.obj →+ ℤ := h.hom.hom
    have := congrArg (fun k => k.hom.hom x) hgh
    have h' : (2 : ℤ) * φ x = 2 * ψ x := this
    have h'' : φ x = ψ x := mul_left_cancel₀ two_ne_zero h'
    exact h''
  have hepi : Epi timesTwo := by
    constructor
    intro W g h hgh
    let φ : ℤ →+ W.obj := g.hom.hom
    let ψ : ℤ →+ W.obj := h.hom.hom
    have h1 := congrArg (fun k => k.hom.hom (1 : ℤ)) hgh
    have h1' : φ ((2 : ℤ) * 1) = ψ ((2 : ℤ) * 1) := h1
    have : Module.Free ℤ W.obj := W.property.1
    have h2 : (2 : ℤ) • φ 1 = (2 : ℤ) • ψ 1 := by
      rw [← map_zsmul, ← map_zsmul]
      simpa using h1'
    have h3 : φ 1 = ψ 1 := smul_right_injective _ two_ne_zero h2
    have h4 : φ = ψ := AddMonoidHom.ext_int h3
    ext x
    exact DFunLike.congr_fun h4 x
  have hniso : ¬ IsIso timesTwo := by
    intro hI
    let φ : ℤ →+ ℤ := (inv timesTwo).hom.hom
    have := congrArg (fun k => k.hom.hom (1 : ℤ)) (IsIso.inv_hom_id timesTwo)
    have h' : (2 : ℤ) * φ 1 = 1 := this
    omega
  refine ⟨hmono, hepi, hniso, ⟨fun hA => ?_⟩⟩
  -- The full-subcategory zero morphisms differ syntactically from those of `hA`, so the
  -- balanced structure coming from `hA` is assembled by hand.
  have hB : Balanced FreeFGAb :=
    @balanced_of_strongMonoCategory _ _
      (@strongMonoCategory_of_regularMonoCategory _ _
        (@regularMonoCategoryOfNormalMonoCategory _ _
          (@Preadditive.preadditiveHasZeroMorphisms _ _ hA.toPreadditive)
          hA.toIsNormalMonoCategory))
  exact hniso (@isIso_of_mono_of_epi _ _ hB _ _ _ hmono hepi)

/-! Worked numbers from the card. The house ring R = F₂[x]/(x²) is written in coordinates:
a + b·x is the pair (a, b) over ZMod 2, and times x sends (a, b) to (0, a). -/

-- times x on R kills 2 members, {0, x}
example : (Finset.univ.filter
    (fun v : ZMod 2 × ZMod 2 => ((0 : ZMod 2), v.1) = 0)).card = 2 := by decide

-- times x on R reaches 2 members, {0, x}
example : (Finset.univ.image
    (fun v : ZMod 2 × ZMod 2 => ((0 : ZMod 2), v.1))).card = 2 := by decide

-- R has 4 members, so the coimage R/ker has 4 / 2 = 2 classes, matching the image
example : Fintype.card (ZMod 2 × ZMod 2) / 2 = 2 := by decide

-- the 66 R-linear arrows among F₂, R and R ⊕ F₂, pair by pair
example : 2 + 2 + 4 + 2 + 4 + 8 + 4 + 8 + 32 = 66 := by norm_num

-- the 32 arrows R ⊕ F₂ → R ⊕ F₂ against the four corners
example : 4 * 2 * 2 * 2 = 32 := by norm_num

-- Z/2 has 2 members killed by 2
example : (Finset.univ.filter (fun v : ZMod 2 => 2 * v = 0)).card = 2 := by decide

-- in the window -12 … 12 only 0 is killed by 2, and no whole number h has 2h = 1
example : ((Finset.Icc (-12 : ℤ) 12).filter (fun v => 2 * v = 0)).card = 1 := by decide
example : ∀ h ∈ Finset.Icc (-12 : ℤ) 12, 2 * h ≠ 1 := by decide

-- the only linear map k → k (k = F₂, a map is times c) sending all of k into the mark 0 is zero
example : (Finset.univ.filter (fun c : ZMod 2 => ∀ v : ZMod 2, c * v = 0)).card = 1 := by decide

#print axioms moduleCat_coimage_image_comparison_isIso
#print axioms sheaf_addCommGrp_coimage_image_comparison_isIso
#print axioms free_fg_abelian_groups_not_abelian
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'moduleCat_coimage_image_comparison_isIso' depends on axioms: [propext, Classical.choice, Quot.sound]
'sheaf_addCommGrp_coimage_image_comparison_isIso' depends on axioms: [propext, Classical.choice, Quot.sound]
'free_fg_abelian_groups_not_abelian' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> Guess first, then run the Python.
> - **Widen the window.** Set `W = 30`. Guess whether any count changes. None does: no nonzero whole number doubles to 0, however far the search goes.
> - **A bigger module.** Add `"R+R": (4, [2, 0, 8, 0])` to `MODS`. Guess whether any arrow fails. There are now 490 R-linear arrows, and all 490 pass: modules never fail axiom 5.
> - **Times 6.** Change `for n in (2, 3)` to `for n in (2, 6)`. Guess what the comparison misses. Of the 6 members of $`\mathbb{Z}/6`$ that the run counts, it reaches only the class of 0, and times 6 still has no inverse.
> - **Dimension 3.** Change `(0, 1, 2)` to `(0, 1, 2, 3)` in `OBJ`. Guess the share of failures. There are 24 objects and 49158 arrows, and the comparison fails for 23394, nearly half. The assert pinned to 8 objects then stops the run.

---

## The usual mistake

> [!warning]
> **Taking "kernel 0 and cokernel 0" to mean isomorphism.** That step is true only in an abelian category, and it is axiom 5 doing the work. Times 2 on ℤ among grids, and the identity (k, 0) → (k, k) among filtered spaces, both have kernel 0 and cokernel 0, and neither has an inverse.
>
> - **Carrying the familiar cokernel into a smaller category.** Among grids, the cokernel of times 2 is 0, not $`\mathbb{Z}/2`$: the 2 members of $`\mathbb{Z}/2`$ killed by 2 cannot sit in a grid, which has 1.
> - **Assuming a full piece of an abelian category is abelian.** Grids sit inside abelian groups with all the same arrows, yet the comparison for times 2 misses the odd class.
> - **Forgetting to sheafify.** The section-by-section cokernel of a map of sheaves can fail to glue, so it is not yet the cokernel.

---

## Where you meet it in real life

- **Sheaf cohomology.** The cohomology of a sheaf is computed by derived functors, which need an abelian category with enough injectives: [Sheaf cohomology](../08-Sheaf%20Cohomology%20and%20Differentials/05-sheaf-cohomology-as-a-derived-functor.md).
- **Persistent homology.** Data analysis tracks a vector space at each scale, with maps between scales. These persistence modules form an abelian category, so their kernels and cokernels behave. A separate structure theorem splits each one into intervals, and that list is the barcode of the data set (its features, each with the scale where it appears and the scale where it dies).
- **Hodge theory.** Mixed Hodge structures are vector spaces with filtrations, so they risk the failure of Step 5. A theorem of Hodge theory says their arrows are always strict, which makes them an abelian category after all.
- **Integer matrices.** A crystal lattice or a lattice code is a grid. The [Smith normal form](../06-Schemes%20and%20Modern%20Language/06-smith-normal-form-and-canonical-forms.md) of an integer matrix shows the wrapping part of its cokernel, the part that has no place among grids.

> **Say it back**
> An additive category has arrows that add, a zero object and direct sums. It is abelian when every arrow also has a kernel and a cokernel, and the image built from the source matches the image built from the target. Modules over a ring pass, by the first isomorphism theorem, and so do sheaves of abelian groups. Free abelian groups fail, because times 2 on ℤ has comparison times 2. Filtered spaces fail, because the identity (k, 0) → (k, k) kills nothing and misses nothing yet has no inverse.

---

## What this builds on

- [Exact sequences of modules](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/01-exact-sequences-and-the-snake-lemma.md): kernels, cokernels and the snake lemma for modules, which this card shows hold in any abelian category.
- [Modules](../06-Schemes%20and%20Modern%20Language/05-modules-and-the-structure-theorem.md): modules, submodules and quotients, the first example of an abelian category.
- [Sheaves](../05-Cohomology%20and%20the%20Hodge%20Conjecture/01-sheaves-in-outline.md): sections, restriction and gluing, the second example.
- [Direct sums and quotient spaces](../../03-Algebra/11-Duals%2C%20Quotients%20and%20Tensors/01-direct-sums-and-quotient-spaces.md): the direct sum behind biproducts, and the first isomorphism theorem behind axiom 5.

## Where this goes next

- [Exact functors](02-exact-functors-limits-and-the-embedding-theorem.md): the next card: functors that keep rows exact, and the embedding theorem that lets element chases work in any abelian category.
- [Injective envelopes](03-injective-envelopes-and-enough-injectives.md): objects into which every map extends along a one-to-one map, and why modules and sheaves have enough of them.
- [Serre quotients](04-serre-subcategories-and-quotient-categories.md): blurring a whole family of objects to 0 and getting a new abelian category.
- [Complexes in an abelian category](05-complexes-chain-homotopy-and-mapping-cones.md): chains of arrows that compose to zero, and their homology.
- [Derived functors](06-derived-functors-and-delta-functors.md): measuring how far a functor is from exact.
- [Yoneda Ext](07-yoneda-ext-and-the-yoneda-product.md): Ext built from exact rows alone, with the house module $`\mathbb{F}_2`$ over R.
- [The spectral sequence of a double complex](08-spectral-sequence-of-a-double-complex.md): computing homology of a grid of arrows, one direction at a time.
- [Derived categories](09-derived-categories.md): complexes up to the maps that change no homology.
- [Triangulated categories](10-triangulated-categories.md): the structure that remains when kernels and cokernels are replaced by cones.
- [Group cohomology](11-group-cohomology-and-the-bar-resolution.md), [Group extensions](12-group-extensions-and-second-cohomology.md), [Group homology and the Schur multiplier](13-group-homology-and-the-schur-multiplier.md) and [The Grothendieck spectral sequence](14-grothendieck-spectral-sequence-and-lyndon-hochschild-serre.md): derived functors on modules over a group ring.
- [Categories and functors](../../24-Computability%20and%20complexity/07-Category%20Theory%20in%20Outline/01-categories-and-functors.md), [Universal properties](../../24-Computability%20and%20complexity/07-Category%20Theory%20in%20Outline/04-universal-properties-limits-and-colimits.md) and [Adjunctions](../../24-Computability%20and%20complexity/07-Category%20Theory%20in%20Outline/06-adjunctions.md): the category language this card defines in one line each, developed in full.
- [Enriched categories](../../24-Computability%20and%20complexity/08-Categories%20in%20Depth/08-enriched-categories.md): this card's axiom 1, Hom sets that are abelian groups with composing distributing over addition, says that an additive category is enriched in abelian groups.

The question this card leaves open: kernels and cokernels exist, but which functors keep them, and can every element chase be trusted in a category whose objects have no elements?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page, and every DOI was checked against Crossref.

- Freyd, Peter. *Abelian Categories*. Harper and Row, 1964; reprinted in Reprints in Theory and Applications of Categories, no. 3, 2003. [Publisher page](http://www.tac.mta.ca/tac/reprints/articles/3/tr3abs.html). Chapter 2: additive and abelian categories, kernels, cokernels, and the equivalence of the axioms.
- Weibel, Charles A. *An Introduction to Homological Algebra*. Cambridge University Press, 1994. [doi:10.1017/CBO9781139644136](https://doi.org/10.1017/CBO9781139644136). Appendix A.4: the axioms of additive and abelian categories; Section 1.6: the embedding theorem that lets element chases run in any abelian category.
- Grothendieck, Alexander. "Sur quelques points d'algèbre homologique, I". *Tohoku Mathematical Journal* 9 (1957), 119–221. [doi:10.2748/tmj/1178244839](https://doi.org/10.2748/tmj/1178244839). Chapter 1: the axioms of an abelian category; Chapter 3: sheaves of abelian groups as an abelian category.

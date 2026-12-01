# Fibrations: categories that vary over a base, and the Grothendieck construction that packs them into one

[Syllabus](../../../SYLLABUS.md) → [Computability and complexity](../README.md) → [Categories in Depth](../README.md#s08) → Fibrations

---

## General Overview

A small company database has two tables. The staff table has three rows, a, b and c. The teams table has two rows, x and y. A foreign key (a column that names a row of another table) gives each staff member's team: a and b are in team x, c is in team y.

Draw every row as a dot and every key link as an arrow from the team to the staff member. That gives 5 dots and 3 arrows: x to a, x to b, y to c. Each staff row has exactly one arrow arriving from the team table. That one fact makes the drawing a **fibration**: every arrow of the schema below lifts, in exactly one way, to an arrow ending at any chosen row above.

The same shape appears where nothing is finite. Each ring R (a number system that adds and multiplies) has its own category of modules, and those categories change with R. A module over R is a set whose members can be added and scaled by the numbers of R. A ring map from ℤ to ℤ/6 (whole numbers to "wrap at 6") lets any ℤ/6-module be read as a ℤ-module: an integer n acts as n mod 6. Pack all rings and all their modules into one category, and this reading-back becomes the lift of the arrow ℤ → ℤ/6.

**A fibration is a functor down to a base in which every base arrow lifts, at every object above its target, to a best arrow called cartesian; the Grothendieck construction packs a family of categories indexed by the base into one fibration, and every fibration arises this way, up to equivalence.**

**What kind of fact this is:** cartesian arrow, fibration, category of elements and Grothendieck construction are definitions. Three theorems are proved on this card in Why it works: the category of elements is a fibration, the Grothendieck construction is a fibration with the cartesian arrows found here, and modules over rings form a fibration whose lifts are restriction of scalars. The equivalence between fibrations and pseudofunctors is a theorem stated with its key steps and its sources, SGA 1, Exposé VI, and Johnson and Yau, Chapter 10, where it is proved in full.

### The picture: the rows over the schema

```mermaid
flowchart BT
    x["team x"] -->|"key of a"| a["staff a"]
    x -->|"key of b"| b["staff b"]
    y["team y"] -->|"key of c"| c["staff c"]
    B0["base object 0: the teams table"] -->|"base arrow u: the foreign key"| B1["base object 1: the staff table"]
```

Schematic. The top row is the category of elements: one dot per row, one arrow per key link. The bottom arrow is the base: two objects and the one arrow u between them. Each top arrow sits over u, and each staff dot receives exactly one of them.

---

## The formula

Notation from earlier cards, one line each. A **category** has objects and arrows that compose; a **functor** sends objects to objects and arrows to arrows ([Categories and functors](../07-Category%20Theory%20in%20Outline/01-categories-and-functors.md)). A **presheaf** on a category $`\mathcal{B}`$ is a functor $`D: \mathcal{B}^{op} \to \mathbf{Set}`$: a set for each object, and a function running backwards along each arrow ([Natural transformations and Yoneda](../07-Category%20Theory%20in%20Outline/03-natural-transformations-and-yoneda.md)). $`\mathbf{Cat}`$ is the 2-category of small categories, and a **pseudofunctor** into it sends each object to a category and each arrow to a functor, keeping composition and identities only up to chosen isomorphisms that obey one associativity law and two unit laws ([2-categories](09-two-categories-and-bicategories.md)).

New words on this card:

- $`\pi: \mathcal{E} \to \mathcal{B}`$ is a functor from a **total category** $`\mathcal{E}`$ down to a **base** $`\mathcal{B}`$.
- An arrow of $`\mathcal{E}`$ lies **over** f when $`\pi`$ sends it to f.
- The **fibre** $`\mathcal{E}_i`$ is the objects over i, with the arrows over the identity $`\mathrm{id}_i`$.

The base here is $`0 \xrightarrow{u} 1`$. The presheaf D has $`D(1) = \{a, b, c\}`$, $`D(0) = \{x, y\}`$, and $`D(u)`$ sends a and b to x and c to y: the foreign key, which runs backwards along u.

The **category of elements** $`\textstyle\int D`$ has one object per row and one arrow per key link:

```math
\mathrm{Ob}\textstyle\int D = \{\,(i, p) : p \in D(i)\,\}, \qquad (j, q) \xrightarrow{\;f\;} (i, p) \ \text{ exactly when } \ D(f)(p) = q
```

**Read it aloud:** an object is a table and one of its rows; there is an arrow over f from row q to row p exactly when following f's key from p lands on q.

An arrow $`\varphi: e' \to e`$ over $`f: j \to i`$ is **cartesian** when it is the best arrow over f into e:

```math
\text{for every } \psi: e'' \to e \text{ and every } h: \pi e'' \to j \text{ with } f \circ h = \pi\psi, \ \text{there is exactly one } \chi: e'' \to e' \text{ over } h \text{ with } \varphi \circ \chi = \psi
```

**Read it aloud:** any arrow into e whose base part runs through f factors through $`\varphi`$, in exactly one way, along the given base arrow.

$`\pi`$ is a **fibration** when every base arrow $`f: j \to i`$ and every object e over i have a cartesian arrow over f ending at e, a **cartesian lift**.

The **Grothendieck construction** packs a functor $`F: \mathcal{B}^{op} \to \mathbf{Cat}`$, a category $`F(i)`$ for each base object, into one category $`\textstyle\int F`$:

```math
\mathrm{Hom}_{\int F}\big((j, Y), (i, X)\big) = \{\,(f, g) \;:\; f: j \to i \text{ in } \mathcal{B},\ \ g: Y \to F(f)(X) \text{ in } F(j)\,\}
```

**Read it aloud:** an arrow from Y over j to X over i is a base arrow f together with an arrow, inside the fibre over j, from Y to X pulled back along f.

The theorem this card builds to says the two sides carry the same information:

```math
\mathbf{Fib}(\mathcal{B}) \;\simeq\; \mathbf{PsFun}(\mathcal{B}^{op}, \mathbf{Cat})
```

**Read it aloud:** fibrations over $`\mathcal{B}`$ and pseudofunctors from $`\mathcal{B}^{op}`$ into categories are equivalent: each kind can be rebuilt from the other, up to equivalence.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`\mathcal{B}`$, $`0`$, $`1`$, $`u`$ | the base category, its objects, its one non-identity arrow | the schema: teams, staff, the foreign key | more base arrows, more lifts to find |
| $`\mathcal{E}`$, $`\pi`$ | the total category and the functor down to the base | all rows; "which table" | — |
| $`\mathcal{E}_i`$ | the fibre over i | the 3 staff rows over 1 | — |
| $`D`$, $`D(u)`$, $`p, q, q'`$ | a presheaf; its function backwards along u; rows | the tables; a, b to x, c to y; staff a | more rows, more objects |
| $`\textstyle\int D`$ | the category of elements | 5 objects, 3 non-identity arrows | one arrow per row of table 1 |
| $`e, e', e''`$, $`i, j, j'`$ | objects of $`\mathcal{E}`$; objects of $`\mathcal{B}`$ | staff c; tables 1 and 0 | — |
| $`f`$, $`f'`$, $`h`$; $`\varphi`$, $`\psi`$, $`\chi`$ | base arrows; a candidate lift, a test arrow into its end, the factor through it | u, the identity of 0; y to c, any arrow into c, its unique factor | — |
| $`\mathbf{Set}`$, $`\mathbf{Cat}`$, $`\mathrm{Ob}`$, $`\mathrm{Hom}`$, $`E \to C`$ | sets and functions; small categories and functors; the objects of; the arrows between; a set over a set | staff over teams | — |
| $`F`$, $`F(f)`$ or $`f^*`$; $`X, Y, Z`$; $`(f, g)`$, $`(f', g')`$; $`\gamma`$, $`g''`$ | a functor into categories, its reindexing; objects of its fibres; arrows of $`\textstyle\int F`$; fibre parts in the proof | teams and staff with reporting lines; 11 arrows | more fibre arrows, more arrows over u |
| $`R`$, $`R'`$, $`S`$, $`\sigma`$, $`\rho`$, $`\sigma^* N`$, $`\mathbf{Mod}`$ | rings, ring maps, an S-module read as an R-module, all modules over all rings | ℤ, ℤ/6, n to n mod 6, ℤ/6 read over ℤ | — |
| $`M`$, $`N`$, $`\theta`$, $`r`$, $`m`$, $`k`$ | modules; an additive map between them; a scalar; a module member; the size of the test module ℤ/k | ℤ/4; ℤ/6; 4 | maps ℤ/k to N: gcd(k, 6) |
| $`\mathbf{Fib}`$, $`\mathbf{PsFun}`$, $`\simeq`$ | fibrations over the base; pseudofunctors; equivalence of categories | — | — |

### When it holds

- **Every key points at an existing row.** Delete team y and staff c has 0 lifts of u: a dangling foreign key is a missing lift, and the projection is no fibration.
- **Lifts end at the chosen object.** From team x, two arrows over u start: x to a and x to b. Unique lifts that *start* at each object would define a **discrete opfibration**, the mirror notion. Neither arrow is the best arrow over u out of x (opcartesian), since the staff fibre has no arrow between a and b, so this is no opfibration either.
- **Lying over f is not enough.** In Step 2, the arrow x to c lies over u but is not cartesian: a test arrow into c has 0 factorisations through it, not 1.
- **Lifts are unique only up to isomorphism.** So chosen reindexings compose only up to isomorphism, and the indexed side is a pseudofunctor, not a functor.

---

## Why it works

### Step 0: a lift is a way to pull an object back, with a guarantee

A base arrow $`f: j \to i`$ links table j to table i. Over an object e above i, a lift picks an object above j, "e pulled back along f", and an arrow to e. Cartesian is the guarantee that this pull-back is the best one: everything else that reaches e through f passes through it, in one way only.

So a fibration is a functor with a reliable "pull back along f" at every object. The fibres are the categories that vary; the lifts are how they are linked.

### Step 1: the category of elements is a fibration

Take a row p of table i and a base arrow $`f: j \to i`$. The definition of $`\textstyle\int D`$ allows an arrow over f ending at $`(i, p)`$ only from $`(j, D(f)(p))`$. So there is exactly one candidate: the key link from $`D(f)(p)`$ to p.

It is cartesian. Take a test arrow $`\psi: (j', q') \to (i, p)`$ over $`f \circ h`$. Then $`q' = D(f \circ h)(p) = D(h)(D(f)(p))`$, because D is a functor. That equation says there is an arrow over h from $`(j', q')`$ to $`(j, D(f)(p))`$, and it is the only arrow over h between those objects. Its composite with the lift lies over $`f \circ h`$ and joins the same two objects, so it equals $`\psi`$.

In the example the lifts of u ending at a, b and c are x to a, x to b and y to c. The code finds them twice: by testing the universal property on every arrow, and by the formula $`(j, D(f)(p))`$. Because each lift is unique, not just unique up to isomorphism, $`\textstyle\int D \to \mathcal{B}`$ is called a **discrete fibration**.

The same build on a group acting on a set gives the action groupoid ([Action groupoids](02-action-groupoids-and-groupoid-cardinality.md)): it is the category of elements of the action, read as a functor on the one-object category.

### Step 2: the Grothendieck construction allows arrows inside the fibres

Let each table carry its own arrows. In the staff table, a reports to b. In the teams table, team x reports into team y. Reindexing $`F(u)`$ sends a and b to x and c to y, and sends "a reports to b" to the identity of x, since both work in team x.

Composition in $`\textstyle\int F`$ pulls the later fibre arrow back, then composes inside one fibre:

```math
(f, g) \circ (f', g') = \big(f \circ f',\ F(f')(g) \circ g'\big)
```

**Read it aloud:** to compose, compose the base arrows, and pull the first fibre arrow back along the second base arrow before composing it with the second fibre arrow.

This counts 11 arrows on 5 objects: 4 over the identity of 1 (three identities and a to b), 3 over the identity of 0, and 4 over u. The four over u are x to a, x to b, y to c, and x to c, which uses "x reports into y".

The cartesian arrows over u are exactly the three whose fibre part g is an isomorphism. The code finds the same three by the universal property. The fourth, x to c, fails: the test arrow y to c would need an arrow from y to x inside the teams fibre, and there is none.

<details>
<summary>Detailed proof: in the Grothendieck construction, (f, g) is cartesian exactly when g is an isomorphism</summary>

Take F a functor into $`\mathbf{Cat}`$, so $`F(f \circ h) = F(h) \circ F(f)`$ on the nose.

Suppose g is an isomorphism $`Y \to F(f)(X)`$. Take a test arrow $`(f \circ h, g'') : (j', Z) \to (i, X)`$, so $`g'' : Z \to F(h)(F(f)(X))`$. A factorisation over h is an arrow $`(h, \gamma)`$ with $`\gamma: Z \to F(h)(Y)`$ and, by the composition rule, $`F(h)(g) \circ \gamma = g''`$. Since $`F(h)(g)`$ is an isomorphism, the only solution is

$`\displaystyle \gamma = F(h)(g)^{-1} \circ g''.`$

Conversely, if $`(f, g)`$ is cartesian, test it against $`(f, \mathrm{id}) : (j, F(f)(X)) \to (i, X)`$ with h the identity of j. The factorisation gives $`\gamma`$ with $`g \circ \gamma = \mathrm{id}`$. The arrow $`(f, g) \circ (\mathrm{id}_j, \gamma \circ g)`$ equals $`(f, g)`$, and so does $`(f, g) \circ (\mathrm{id}_j, \mathrm{id})`$; uniqueness gives $`\gamma \circ g = \mathrm{id}`$. So g is an isomorphism.

Every object X over i has the lift $`(f, \mathrm{id}) : (j, F(f)(X)) \to (i, X)`$, so $`\textstyle\int F \to \mathcal{B}`$ is a fibration. With every fibre discrete (identities only), $`\textstyle\int F`$ is $`\textstyle\int D`$ again.

</details>

### Step 3: from a fibration back to a family of categories

Run the construction backwards. Given a fibration, take the fibre over each base object. For each base arrow f, choose one cartesian lift at each object; this choice is a **cleavage**. The sources of the chosen lifts give reindexing on objects, written $`f^*`$.

On arrows, $`f^*`$ comes from the universal property: an arrow $`X \to X'`$ in the fibre over i, composed with the lift at X, factors uniquely through the lift at $`X'`$. The code reads the cleavage of $`\textstyle\int F`$ back and recovers F(u) on objects: a and b go to x, c to y. On arrows nothing is left to compute here, because each fibre is a preorder: "a reports to b" must go to the one arrow from x to x, the identity, and the code confirms that arrow is in the teams fibre.

Cartesian lifts are unique only up to a unique isomorphism. So $`(f \circ h)^*`$ and $`h^* f^*`$ are isomorphic, and need not be equal. Those isomorphisms satisfy the coherence laws of a pseudofunctor ([2-categories](09-two-categories-and-bicategories.md)).

The first fibration of this kind is pullback of sets ([Pullbacks and pushouts](../07-Category%20Theory%20in%20Outline/05-pullbacks-pushouts-and-gluing.md)). Its objects are maps $`E \to C`$, and it projects each to C. A cartesian arrow is a pullback square, and the fibre over C is the sets over C.

- The staff table with its key is one object: a map from {a, b, c} to {x, y}.
- Pulling back along the point x gives the fibre over x: {a, b}.
- Projects 1, 2 and 3 are run by teams x, x and y. Pulling back along "team of the project" gives 5 pairs (project, staff on its team).
- Milestones s and t belong to projects 1 and 3. Pulling back again gives 3 nested pairs, such as (s, (1, a)).
- Pulling back once along the composite gives 3 flat pairs, such as (s, a).

The nested and flat sets are not equal; they match once the project is forgotten. That mismatch is the pseudo in pseudofunctor.

<details>
<summary>The equivalence, stated with its key steps</summary>

**Theorem** (Grothendieck, SGA 1, Exposé VI; proved in full in Johnson and Yau, Chapter 10). For any category $`\mathcal{B}`$, the 2-category of fibrations over $`\mathcal{B}`$, with functors that preserve cartesian arrows, is equivalent to the 2-category of pseudofunctors $`\mathcal{B}^{op} \to \mathbf{Cat}`$.

Key steps, not proved in full here:

- Pseudofunctor to fibration: the Grothendieck construction, with the coherence isomorphisms inserted into the composition rule of Step 2.
- Fibration to pseudofunctor: a cleavage, as in Step 3, with the comparison isomorphisms $`(f \circ h)^* \cong h^* f^*`$ from uniqueness of factorisations.
- Round trips: rebuilding a fibration from its cleavage gives an equivalent fibration; rebuilding a pseudofunctor gives an equivalent one. Changing the cleavage changes the pseudofunctor only up to isomorphism. Vistoli, Chapter 3, builds both directions for fibrations with a chosen cleavage.

</details>

### Step 4: modules over varying rings form a fibration

Pack every ring and every module into one category $`\mathbf{Mod}`$. An object is a pair (R, M), a ring and a module over it. An arrow $`(R, M) \to (S, N)`$ is a ring map $`\sigma: R \to S`$ with an additive map $`\theta: M \to N`$ such that $`\theta(rm) = \sigma(r)\, \theta(m)`$. The projection to rings forgets the module.

The fibre over R is the R-modules and R-linear maps ([Modules](../../22-Algebraic%20geometry/06-Schemes%20and%20Modern%20Language/05-modules-and-the-structure-theorem.md)). Reindexing along $`\sigma`$ is **restriction of scalars**: $`\sigma^* N`$ is N with r acting as $`\sigma(r)`$.

The lift of $`\sigma`$ at N is the identity function of N, seen as an arrow $`(R, \sigma^* N) \to (S, N)`$. It is cartesian. A map over $`\sigma`$ from M to N satisfies $`\theta(rm) = \sigma(r)\, \theta(m)`$, and that is word for word an R-linear map $`M \to \sigma^* N`$. So every map over $`\sigma`$ factors through the lift, uniquely, since the underlying function cannot change.

The same holds for a test map over a composite $`\sigma \circ \rho`$, with $`\rho: R' \to R`$ and M an R'-module. Its condition $`\theta(rm) = \sigma(\rho(r))\, \theta(m)`$ says that $`\theta`$, with the same underlying function, is a map over $`\rho`$ into $`\sigma^* N`$. That is the one factorisation the definition asks for.

For $`\sigma: ℤ \to ℤ/6`$ and $`N = ℤ/6`$, the code counts maps from the test module ℤ/k three ways: brute force over every function, linear maps into N read over ℤ, and gcd(k, 6) by Euclid's algorithm. For k = 1 to 6 all three give 1, 2, 3, 2, 1, 6.

The quotient arrow from (ℤ, ℤ) to (ℤ/6, ℤ/6) also lies over $`\sigma`$, but it is not the lift. From ℤ/4 there are 2 maps into N over $`\sigma`$ (send 1 to 0 or to 3), but only 1 map into ℤ, so one of the two cannot factor through the quotient.

Extension of scalars, $`S \otimes_R M`$, goes the other way: it gives opcartesian lifts, so $`\mathbf{Mod}`$ over rings is both a fibration and an opfibration.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| objects of $`\textstyle\int D`$ | 3 staff + 2 teams | 5 |
| arrows over u | one per staff row | 3 |
| lifts of u at a, b, c | follow the key: $`D(u)`$ of each | x to a, x to b, y to c |
| arrows of $`\textstyle\int F`$ | 4 over the identity of 1 + 3 over the identity of 0 + 4 over u | 11 |
| cartesian over u | fibre part an identity | 3 of the 4 |
| maps ℤ/k to ℤ/6 over $`\sigma`$, k = 1 to 6 | gcd(k, 6) | 1, 2, 3, 2, 1, 6 |
| pullback along projects, then milestones | 2 + 2 + 1, then 2 + 1 | 5, then **3**, as many as one pullback |

Every staff row has exactly one lift, so the database is a discrete fibration; reading ℤ/6 over ℤ loses no maps, which is what makes it the cartesian lift.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Delete team y, keep staff c | 0 lifts of u at c | A dangling key is a missing lift: no fibration |
| Read the arrows forwards from x | 2 arrows over u start at x | Lifts end at an object; neither arrow out of x is opcartesian, since no fibre arrow joins a and b, so this is no opfibration |
| Take x to c as the lift at c | 0 factorisations of y to c | It lies over u but its fibre part is not an isomorphism |
| Take the quotient ℤ → ℤ/6 as the lift at ℤ/6 | 1 map from ℤ/4, against 2 | Only N itself, read over ℤ, sees every map over $`\sigma`$ |

The code prints all four.

---

## Code, from first principles, and it actually runs

Nothing is imported. One function builds the Grothendieck construction over $`0 \to 1`$ for fibres that are preorders (at most one arrow between two objects); with identity-only fibres it is the category of elements. Cartesian arrows are found by brute force on the universal property and checked against two other roads: the formula $`(j, D(f)(p))`$ and the test "fibre part is an identity". The module counts take three roads, and the pullbacks are built nested and direct.

### Python

```python
# Fibrations and the Grothendieck construction -- the check behind the card.
# Nothing is imported.  The base B is 0 -> 1: two tables and one foreign key.
# Table 1 holds staff a, b, c; table 0 holds teams x, y; the key sends a, b to
# x and c to y.  Every fibre here is a preorder, so an arrow of the total
# category is fixed by its base arrow, its source and its target.
BASE = [(0, 0), (1, 1), (0, 1)]                      # (source, target); (0, 1) is u
KEY = {"a": "x", "b": "x", "c": "y"}

def reindex(f, X):                                   # F(f) on objects of fibre f[1]
    return KEY[X] if f == (0, 1) else X

def build(fibre, rel):                               # the Grothendieck construction
    objs = [(i, X) for i in (0, 1) for X in fibre[i]]
    arrs = [(f, (f[0], Y), (f[1], X)) for f in BASE for X in fibre[f[1]]
            for Y in fibre[f[0]] if (Y, reindex(f, X)) in rel[f[0]]]
    return objs, arrs

def cartesian(arrs, phi):                            # road one: the universal property
    f, e1, e = phi
    for g, e2, t in arrs:
        if t != e:
            continue
        for h in BASE:                               # every h with f o h = g
            if h[0] == e2[0] and h[1] == e1[0] and (h[0], f[1]) == g:
                if sum(1 for a in arrs if a == (h, e2, e1)) != 1:
                    return False
    return True

def show(a):
    f, (j, Y), (i, X) = a
    return f"{Y}->{X}"

refl = lambda S: {(s, s) for s in S}
T = {0: ["x", "y"], 1: ["a", "b", "c"]}
disc = {0: refl(T[0]), 1: refl(T[1])}                # discrete fibres: a presheaf
richer = {0: refl(T[0]) | {("x", "y")}, 1: refl(T[1]) | {("a", "b")}}
u = (0, 1)

objs, arrs = build(T, disc)                          # the category of elements
over_u = [a for a in arrs if a[0] == u]
print(f"category of elements: {len(objs)} objects, {len(over_u)} non-identity arrows: "
      + ", ".join(show(a) for a in over_u))
lifts = {X: [show(a) for a in over_u if a[2] == (1, X) and cartesian(arrs, a)] for X in T[1]}
print("cartesian lifts of u ending at a, b, c: " + "; ".join(f"{X}: {lifts[X]}" for X in T[1]))
print(f"formula lift D(u)(e): {[KEY[X] + '->' + X for X in T[1]]}")
fib = all(any(a[0] == f and a[2] == e and cartesian(arrs, a) for a in arrs)
          for f in BASE for e in objs if e[0] == f[1])
print(f"every base arrow lifts at every object above its target: {'yes' if fib else 'no'}")
starts = [show(a) for a in over_u if a[1] == (0, "x")]
dang = [a for a in arrs if a[1] != (0, "y") and a[2] != (0, "y")]
n_dang = sum(1 for a in dang if a[0] == u and a[2] == (1, "c") and cartesian(dang, a))
print(f"mistake 1, row y deleted: lifts of u ending at c = {n_dang}, not a fibration")
print(f"mistake 2, arrows over u starting at x: {len(starts)} {starts}, so no unique push forward")

objs2, arrs2 = build(T, richer)                      # fibres with one arrow each
counts = [sum(1 for a in arrs2 if a[0] == f) for f in BASE]
print(f"Grothendieck construction: {len(objs2)} objects, {len(arrs2)} arrows "
      f"({counts[1]} over id_1, {counts[0]} over id_0, {counts[2]} over u)")
cart_up = {show(a) for a in arrs2 if a[0] == u and cartesian(arrs2, a)}
cart_iso = {show(a) for a in arrs2 if a[0] == u and a[1][1] == reindex(u, a[2][1])}
print(f"cartesian over u, by universal property: {sorted(cart_up)}; by 'fibre part is an "
      f"identity': {sorted(cart_iso)}")
bad = ((0, 1), (0, "x"), (1, "c"))
print(f"mistake 3, arrow x->c over u is cartesian: {'yes' if cartesian(arrs2, bad) else 'no'}"
      f" (y->c has {sum(1 for a in arrs2 if a == ((0, 0), (0, 'y'), (0, 'x')))} factorisations through it)")
chosen = {X: next(a[1][1] for a in arrs2 if a[0] == u and a[2] == (1, X)
                  and cartesian(arrs2, a)) for X in T[1]}
ok_ab = ((0, 0), (0, chosen["a"]), (0, chosen["b"])) in arrs2
print(f"reindexing read back from chosen lifts: {chosen}; a->b goes to "
      f"{chosen['a']}->{chosen['b']} in fibre 0: {'yes' if ok_ab else 'no'}")

def gcd(a, b):                                       # Euclid's algorithm
    while b:
        a, b = b, a % b
    return a

def linear_maps(k):                                  # brute force: all Z/k -> Z/6, over Z -> Z/6
    total = 0
    for code in range(6 ** k):
        h = [(code // 6 ** m) % 6 for m in range(k)]
        if all(h[(m + n) % k] == (h[m] + h[n]) % 6 for m in range(k) for n in range(k)) and \
           all(h[(r * m) % k] == (r % 6) * h[m] % 6 for r in range(12) for m in range(k)):
            total += 1
    return total

def via_lift(k):                                     # maps Z/k -> phi*N: where does 1 go?
    return sum(1 for v in range(6) if (k % 6) * v % 6 == 0)

ks = list(range(1, 7))
brute, lift, euclid = [linear_maps(k) for k in ks], [via_lift(k) for k in ks], [gcd(k, 6) for k in ks]
print(f"maps Z/k -> N over Z -> Z/6, k = 1..6, by brute force: {brute}")
print(f"the same, as Z-linear maps into N read as a Z-module: {lift}; gcd(k, 6): {euclid}")
into_Z = sum(1 for v in range(-12, 13) if 4 * v == 0)
print(f"mistake 4, through the quotient Z -> Z/6 instead: maps Z/4 -> Z = {into_Z}, against {brute[3]}")

E = {"a": "x", "b": "x", "c": "y"}                   # pullback along a point, and composites
g = {1: "x", 2: "x", 3: "y"}                         # projects 1, 2, 3 run by teams x, x, y
f = {"s": 1, "t": 3}                                 # milestones s, t of projects 1 and 3
fibre_x = sorted(e for e in E if E[e] == "x")
gE = [(p, e) for p in g for e in E if g[p] == E[e]]
fgE = [(m, pe) for m in f for pe in gE if f[m] == pe[0]]
direct = [(m, e) for m in f for e in E if g[f[m]] == E[e]]
flat = sorted((m, pe[1]) for m, pe in fgE)
print(f"fibre over x = pullback along the point x: {fibre_x}")
print(f"pull back along team of project: {len(gE)} pairs; then along project of milestone: "
      f"{len(fgE)}; along the composite at once: {len(direct)}")
print(f"nested and direct pullbacks equal as sets: {'yes' if sorted(fgE) == sorted(direct) else 'no'};"
      f" equal after forgetting the project: {'yes' if flat == sorted(direct) else 'no'}")

assert lifts == {"a": ["x->a"], "b": ["x->b"], "c": ["y->c"]} and fib     # road 1 = formula
assert len(objs) == 5 and len(over_u) == 3 and len(starts) == 2 and n_dang == 0
assert cart_up == cart_iso == {"x->a", "x->b", "y->c"} and len(arrs2) == 11
assert chosen == KEY and ok_ab                                            # F(u) recovered
assert brute == lift == euclid                                            # three roads agree
assert len(gE) == 5 and len(fgE) == len(direct) == 3 and flat == sorted(direct)
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
category of elements: 5 objects, 3 non-identity arrows: x->a, x->b, y->c
cartesian lifts of u ending at a, b, c: a: ['x->a']; b: ['x->b']; c: ['y->c']
formula lift D(u)(e): ['x->a', 'x->b', 'y->c']
every base arrow lifts at every object above its target: yes
mistake 1, row y deleted: lifts of u ending at c = 0, not a fibration
mistake 2, arrows over u starting at x: 2 ['x->a', 'x->b'], so no unique push forward
Grothendieck construction: 5 objects, 11 arrows (4 over id_1, 3 over id_0, 4 over u)
cartesian over u, by universal property: ['x->a', 'x->b', 'y->c']; by 'fibre part is an identity': ['x->a', 'x->b', 'y->c']
mistake 3, arrow x->c over u is cartesian: no (y->c has 0 factorisations through it)
reindexing read back from chosen lifts: {'a': 'x', 'b': 'x', 'c': 'y'}; a->b goes to x->x in fibre 0: yes
maps Z/k -> N over Z -> Z/6, k = 1..6, by brute force: [1, 2, 3, 2, 1, 6]
the same, as Z-linear maps into N read as a Z-module: [1, 2, 3, 2, 1, 6]; gcd(k, 6): [1, 2, 3, 2, 1, 6]
mistake 4, through the quotient Z -> Z/6 instead: maps Z/4 -> Z = 1, against 2
fibre over x = pullback along the point x: ['a', 'b']
pull back along team of project: 5 pairs; then along project of milestone: 3; along the composite at once: 3
nested and direct pullbacks equal as sets: no; equal after forgetting the project: yes
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Fibrations and the Grothendieck construction -- the same check as the Python,
// in Rust.  No crates.  The base B is 0 -> 1: two tables and one foreign key.
// Table 1 holds staff a, b, c; table 0 holds teams x, y; the key sends a, b to
// x and c to y.  Every fibre here is a preorder, so an arrow of the total
// category is fixed by its base arrow, its source and its target.
type Obj = (u8, &'static str);
type Arr = ((u8, u8), Obj, Obj);
const BASE: [(u8, u8); 3] = [(0, 0), (1, 1), (0, 1)];      // (source, target); (0, 1) is u
const U: (u8, u8) = (0, 1);

fn key(x: &str) -> &'static str { if x == "c" { "y" } else { "x" } }
fn reindex(f: (u8, u8), x: &'static str) -> &'static str { if f == U { key(x) } else { x } }

fn build(fib: &[Vec<&'static str>; 2], rel: &[Vec<(&str, &str)>; 2]) -> (Vec<Obj>, Vec<Arr>) {
    let objs: Vec<Obj> = (0..2u8).flat_map(|i| fib[i as usize].iter().map(move |&x| (i, x))).collect();
    let mut arrs = Vec::new();                               // the Grothendieck construction
    for f in BASE {
        for &x in &fib[f.1 as usize] {
            for &y in &fib[f.0 as usize] {
                if rel[f.0 as usize].contains(&(y, reindex(f, x))) { arrs.push((f, (f.0, y), (f.1, x))) }
            }
        }
    }
    (objs, arrs)
}

fn cartesian(arrs: &[Arr], phi: &Arr) -> bool {             // road one: the universal property
    let (f, e1, e) = *phi;
    for &(g, e2, t) in arrs {
        if t != e { continue }
        for h in BASE {                                      // every h with f o h = g
            if h.0 == e2.0 && h.1 == e1.0 && (h.0, f.1) == g
                && arrs.iter().filter(|&&a| a == (h, e2, e1)).count() != 1 { return false }
        }
    }
    true
}

fn show(a: &Arr) -> String { format!("{}->{}", (a.1).1, (a.2).1) }
fn pyl(v: &[String]) -> String {
    format!("[{}]", v.iter().map(|s| format!("'{}'", s)).collect::<Vec<_>>().join(", "))
}
fn yn(b: bool) -> &'static str { if b { "yes" } else { "no" } }
fn refl(s: &[&'static str]) -> Vec<(&'static str, &'static str)> { s.iter().map(|&x| (x, x)).collect() }

fn gcd(mut a: u64, mut b: u64) -> u64 { while b != 0 { (a, b) = (b, a % b) } a }   // Euclid

fn linear_maps(k: usize) -> usize {                          // brute force: all Z/k -> Z/6, over Z -> Z/6
    let mut total = 0;
    for code in 0..6usize.pow(k as u32) {
        let h: Vec<usize> = (0..k).map(|m| (code / 6usize.pow(m as u32)) % 6).collect();
        let add = (0..k).all(|m| (0..k).all(|n| h[(m + n) % k] == (h[m] + h[n]) % 6));
        let sca = (0..12).all(|r| (0..k).all(|m| h[(r * m) % k] == (r % 6) * h[m] % 6));
        if add && sca { total += 1 }
    }
    total
}

fn via_lift(k: usize) -> usize { (0..6).filter(|v| (k % 6) * v % 6 == 0).count() }  // where does 1 go?

fn main() {
    let t: [Vec<&'static str>; 2] = [vec!["x", "y"], vec!["a", "b", "c"]];
    let disc = [refl(&t[0]), refl(&t[1])];                   // discrete fibres: a presheaf
    let mut richer = [refl(&t[0]), refl(&t[1])];
    richer[0].push(("x", "y"));
    richer[1].push(("a", "b"));

    let (objs, arrs) = build(&t, &disc);                     // the category of elements
    let over_u: Vec<Arr> = arrs.iter().copied().filter(|a| a.0 == U).collect();
    let names: Vec<String> = over_u.iter().map(show).collect();
    println!("category of elements: {} objects, {} non-identity arrows: {}", objs.len(), over_u.len(), names.join(", "));
    let lifts: Vec<Vec<String>> = t[1].iter().map(|&x| over_u.iter()
        .filter(|a| a.2 == (1, x) && cartesian(&arrs, a)).map(show).collect()).collect();
    let parts: Vec<String> = t[1].iter().zip(&lifts).map(|(x, l)| format!("{}: {}", x, pyl(l))).collect();
    println!("cartesian lifts of u ending at a, b, c: {}", parts.join("; "));
    let formula: Vec<String> = t[1].iter().map(|x| format!("{}->{}", key(x), x)).collect();
    println!("formula lift D(u)(e): {}", pyl(&formula));
    let fib = BASE.iter().all(|&f| objs.iter().filter(|e| e.0 == f.1)
        .all(|&e| arrs.iter().any(|a| a.0 == f && a.2 == e && cartesian(&arrs, a))));
    println!("every base arrow lifts at every object above its target: {}", yn(fib));
    let starts: Vec<String> = over_u.iter().filter(|a| a.1 == (0, "x")).map(show).collect();
    let dang: Vec<Arr> = arrs.iter().copied().filter(|a| a.1 != (0, "y") && a.2 != (0, "y")).collect();
    let n_dang = dang.iter().filter(|a| a.0 == U && a.2 == (1, "c") && cartesian(&dang, a)).count();
    println!("mistake 1, row y deleted: lifts of u ending at c = {}, not a fibration", n_dang);
    println!("mistake 2, arrows over u starting at x: {} {}, so no unique push forward", starts.len(), pyl(&starts));

    let (objs2, arrs2) = build(&t, &richer);                 // fibres with one arrow each
    let counts: Vec<usize> = BASE.iter().map(|&f| arrs2.iter().filter(|a| a.0 == f).count()).collect();
    println!("Grothendieck construction: {} objects, {} arrows ({} over id_1, {} over id_0, {} over u)",
             objs2.len(), arrs2.len(), counts[1], counts[0], counts[2]);
    let mut cart_up: Vec<String> = arrs2.iter().filter(|a| a.0 == U && cartesian(&arrs2, a)).map(show).collect();
    let mut cart_iso: Vec<String> = arrs2.iter().filter(|a| a.0 == U && (a.1).1 == reindex(U, (a.2).1)).map(show).collect();
    cart_up.sort();
    cart_iso.sort();
    println!("cartesian over u, by universal property: {}; by 'fibre part is an identity': {}", pyl(&cart_up), pyl(&cart_iso));
    let bad: Arr = ((0, 1), (0, "x"), (1, "c"));
    let fact = arrs2.iter().filter(|&&a| a == ((0, 0), (0, "y"), (0, "x"))).count();
    println!("mistake 3, arrow x->c over u is cartesian: {} (y->c has {} factorisations through it)", yn(cartesian(&arrs2, &bad)), fact);
    let chosen: Vec<&str> = t[1].iter().map(|&x| arrs2.iter()
        .find(|a| a.0 == U && a.2 == (1, x) && cartesian(&arrs2, a)).unwrap().1 .1).collect();
    let ok_ab = arrs2.contains(&((0, 0), (0, chosen[0]), (0, chosen[1])));
    println!("reindexing read back from chosen lifts: {{'a': '{}', 'b': '{}', 'c': '{}'}}; a->b goes to {}->{} in fibre 0: {}",
             chosen[0], chosen[1], chosen[2], chosen[0], chosen[1], yn(ok_ab));

    let ks: Vec<usize> = (1..7).collect();
    let brute: Vec<usize> = ks.iter().map(|&k| linear_maps(k)).collect();
    let lift: Vec<usize> = ks.iter().map(|&k| via_lift(k)).collect();
    let euclid: Vec<usize> = ks.iter().map(|&k| gcd(k as u64, 6) as usize).collect();
    println!("maps Z/k -> N over Z -> Z/6, k = 1..6, by brute force: {:?}", brute);
    println!("the same, as Z-linear maps into N read as a Z-module: {:?}; gcd(k, 6): {:?}", lift, euclid);
    let into_z = (-12..13i64).filter(|v| 4 * v == 0).count();
    println!("mistake 4, through the quotient Z -> Z/6 instead: maps Z/4 -> Z = {}, against {}", into_z, brute[3]);

    let e: [(&str, &str); 3] = [("a", "x"), ("b", "x"), ("c", "y")];      // pullback along a point
    let g: [(u8, &str); 3] = [(1, "x"), (2, "x"), (3, "y")];              // projects run by teams
    let f: [(&str, u8); 2] = [("s", 1), ("t", 3)];                        // milestones of projects
    let fibre_x: Vec<String> = e.iter().filter(|p| p.1 == "x").map(|p| p.0.to_string()).collect();
    let ge: Vec<(u8, &str)> = g.iter().flat_map(|&(p, tp)| e.iter().filter(move |q| q.1 == tp).map(move |q| (p, q.0))).collect();
    let fge: Vec<(&str, (u8, &str))> = f.iter().flat_map(|&(m, p)| ge.iter().filter(move |pe| pe.0 == p).map(move |&pe| (m, pe))).collect();
    let team = |p: u8| g.iter().find(|q| q.0 == p).unwrap().1;
    let mut direct: Vec<(&str, &str)> = f.iter().flat_map(|&(m, p)| e.iter().filter(move |q| q.1 == team(p)).map(move |q| (m, q.0))).collect();
    let mut flat: Vec<(&str, &str)> = fge.iter().map(|&(m, pe)| (m, pe.1)).collect();
    direct.sort();
    flat.sort();
    let mut nested_s: Vec<String> = fge.iter().map(|&(m, pe)| format!("{}/{}/{}", m, pe.0, pe.1)).collect();
    let mut direct_s: Vec<String> = direct.iter().map(|&(m, x)| format!("{}/{}", m, x)).collect();
    nested_s.sort();
    direct_s.sort();
    println!("fibre over x = pullback along the point x: {}", pyl(&fibre_x));
    println!("pull back along team of project: {} pairs; then along project of milestone: {}; along the composite at once: {}",
             ge.len(), fge.len(), direct.len());
    println!("nested and direct pullbacks equal as sets: {}; equal after forgetting the project: {}", yn(nested_s == direct_s), yn(flat == direct));

    assert!(lifts == vec![vec!["x->a".to_string()], vec!["x->b".to_string()], vec!["y->c".to_string()]] && fib);
    assert!(objs.len() == 5 && over_u.len() == 3 && starts.len() == 2 && n_dang == 0);
    assert!(cart_up == cart_iso && cart_up == vec!["x->a", "x->b", "y->c"] && arrs2.len() == 11);
    assert!(chosen == vec!["x", "x", "y"] && ok_ab);                       // F(u) recovered
    assert!(brute == lift && lift == euclid);                              // three roads agree
    assert!(ge.len() == 5 && fge.len() == 3 && direct.len() == 3 && flat == direct);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
category of elements: 5 objects, 3 non-identity arrows: x->a, x->b, y->c
cartesian lifts of u ending at a, b, c: a: ['x->a']; b: ['x->b']; c: ['y->c']
formula lift D(u)(e): ['x->a', 'x->b', 'y->c']
every base arrow lifts at every object above its target: yes
mistake 1, row y deleted: lifts of u ending at c = 0, not a fibration
mistake 2, arrows over u starting at x: 2 ['x->a', 'x->b'], so no unique push forward
Grothendieck construction: 5 objects, 11 arrows (4 over id_1, 3 over id_0, 4 over u)
cartesian over u, by universal property: ['x->a', 'x->b', 'y->c']; by 'fibre part is an identity': ['x->a', 'x->b', 'y->c']
mistake 3, arrow x->c over u is cartesian: no (y->c has 0 factorisations through it)
reindexing read back from chosen lifts: {'a': 'x', 'b': 'x', 'c': 'y'}; a->b goes to x->x in fibre 0: yes
maps Z/k -> N over Z -> Z/6, k = 1..6, by brute force: [1, 2, 3, 2, 1, 6]
the same, as Z-linear maps into N read as a Z-module: [1, 2, 3, 2, 1, 6]; gcd(k, 6): [1, 2, 3, 2, 1, 6]
mistake 4, through the quotient Z -> Z/6 instead: maps Z/4 -> Z = 1, against 2
fibre over x = pullback along the point x: ['a', 'b']
pull back along team of project: 5 pairs; then along project of milestone: 3; along the composite at once: 3
nested and direct pullbacks equal as sets: no; equal after forgetting the project: yes
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves Steps 1, 2 and 4 for every presheaf, functor into categories and ring map, and checks the module counts.

- Take any presheaf D and base arrow f. Then exactly one arrow over f ends at each object over the target of f, and it is cartesian. So the category of elements of D is a fibration.
- Take any functor $`F: \mathcal{B}^{op} \to \mathbf{Cat}`$. Then its Grothendieck construction is a fibration, and an arrow $`(f, g)`$ is cartesian exactly when $`g`$ is an isomorphism.
- Modules over all rings form a fibration over rings. Take a ring map $`\sigma: R \to S`$ and an S-module N. Then the identity of N, from $`(R, \sigma^* N)`$ to $`(S, N)`$, is a cartesian lift of $`\sigma`$.
- Take k = 1 to 6. Then the members m of ℤ/6 with $`k m = 0`$ number 1, 2, 3, 2, 1, 6, which is gcd(k, 6) each time.

The database example, its 11 arrows, the four mistakes, the pullbacks and the brute-force module counts are left to the Python and Rust checks.

```lean
-- Fibrations: the category of elements and the Grothendieck construction are fibrations, whose cartesian arrows are those with invertible fibre part, and restriction of scalars gives the cartesian lifts of modules over rings.
import Mathlib.CategoryTheory.FiberedCategory.Fibered
import Mathlib.CategoryTheory.FiberedCategory.Grothendieck
import Mathlib.CategoryTheory.Elements
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.Algebra.Category.ModuleCat.Pseudofunctor
import Mathlib.Data.ZMod.Basic

open CategoryTheory Opposite Functor

universe v u w v₂ u₂

namespace GrothendieckFibrations

variable {𝒮 : Type u} [Category.{v} 𝒮]

instance fiberInclusion_reflectsIsomorphisms {𝒳 : Type*} [Category 𝒳] (p : 𝒳 ⥤ 𝒮) (S : 𝒮) :
    (Fiber.fiberInclusion : Fiber p S ⥤ 𝒳).ReflectsIsomorphisms where
  reflects {a b} k hk := by
    obtain ⟨i, h1, h2⟩ := hk
    have : IsHomLift p (𝟙 S) i := by
      have : IsIso (Fiber.fiberInclusion.map k) := ⟨i, h1, h2⟩
      have := IsHomLift.lift_id_inv_isIso p S (Fiber.fiberInclusion.map k)
      convert this
      exact (IsIso.inv_eq_of_hom_inv_id h1).symm
    refine ⟨⟨⟨i, this⟩, ?_, ?_⟩⟩
    · apply Fiber.hom_ext
      exact h1
    · apply Fiber.hom_ext
      exact h2

set_option backward.isDefEq.respectTransparency false in
lemma coGrothendieck_isIso_mk_iff {F : Pseudofunctor (LocallyDiscrete 𝒮ᵒᵖ) Cat.{v₂, u₂}} {S : 𝒮}
    {u v : F.obj ⟨op S⟩} (g : u ⟶ (F.map (𝟙 S).op.toLoc).toFunctor.obj v) :
    IsIso (show (⟨S, u⟩ : Pseudofunctor.CoGrothendieck F) ⟶ ⟨S, v⟩ from ⟨𝟙 S, g⟩) ↔ IsIso g := by
  have h : (show (⟨S, u⟩ : Pseudofunctor.CoGrothendieck F) ⟶ ⟨S, v⟩ from ⟨𝟙 S, g⟩) =
      (Pseudofunctor.CoGrothendieck.ι F S).map (g ≫ (F.mapId ⟨op S⟩).hom.toNatTrans.app v) := by
    ext
    · rfl
    · simp
  have hI : IsIso ((F.mapId ⟨op S⟩).hom.toNatTrans.app v) :=
    ((Cat.Hom.toNatIso (F.mapId ⟨op S⟩)).app v).isIso_hom
  rw [h]
  constructor
  · intro hi
    have : (Pseudofunctor.CoGrothendieck.ι F S).ReflectsIsomorphisms := by
      change (Fiber.inducedFunctor (Pseudofunctor.CoGrothendieck.comp_const F S) ⋙
        Fiber.fiberInclusion).ReflectsIsomorphisms
      infer_instance
    have := isIso_of_reflects_iso (g ≫ (F.mapId ⟨op S⟩).hom.toNatTrans.app v)
      (Pseudofunctor.CoGrothendieck.ι F S)
    exact IsIso.of_isIso_comp_right g ((F.mapId ⟨op S⟩).hom.toNatTrans.app v)
  · intro hi
    infer_instance

set_option backward.isDefEq.respectTransparency false in
lemma coGrothendieck_isStronglyCartesian_iff {F : Pseudofunctor (LocallyDiscrete 𝒮ᵒᵖ) Cat.{v₂, u₂}}
    {a b : Pseudofunctor.CoGrothendieck F} (φ : a ⟶ b) :
    (Pseudofunctor.CoGrothendieck.forget F).IsStronglyCartesian φ.base φ ↔ IsIso φ.fiber := by
  have hφ : (Pseudofunctor.CoGrothendieck.forget F).IsHomLift φ.base φ :=
    Functor.IsHomLift.map (p := Pseudofunctor.CoGrothendieck.forget F) φ
  have hφ' : (Pseudofunctor.CoGrothendieck.forget F).IsHomLift (𝟙 a.base ≫ φ.base) φ := by
    simpa using hφ
  have hψ := Pseudofunctor.CoGrothendieck.isStronglyCartesian_homCartesianLift b.fiber φ.base
  let χ := Pseudofunctor.CoGrothendieck.homCartesianLift φ.base (𝟙 a.base) φ
  have hcomp : χ ≫ Pseudofunctor.CoGrothendieck.cartesianLift b.fiber φ.base = φ := by
    exact Pseudofunctor.CoGrothendieck.Hom.ext _ _ (by simp [χ])
      (by simp [χ, ← Cat.Hom₂.comp_app])
  have hχ : IsIso χ ↔ IsIso φ.fiber := by
    rw [coGrothendieck_isIso_mk_iff]
    simp
  constructor
  · intro h
    have h2 : (Pseudofunctor.CoGrothendieck.forget F).IsStronglyCartesian (𝟙 a.base ≫ φ.base)
        (χ ≫ Pseudofunctor.CoGrothendieck.cartesianLift b.fiber φ.base) := by
      rw [hcomp, Category.id_comp]; exact h
    have : (Pseudofunctor.CoGrothendieck.forget F).IsHomLift (𝟙 a.base) χ := inferInstance
    have h3 := IsStronglyCartesian.of_comp (Pseudofunctor.CoGrothendieck.forget F)
      (f := 𝟙 a.base) (φ := χ) (g := φ.base)
      (ψ := Pseudofunctor.CoGrothendieck.cartesianLift b.fiber φ.base)
    have := IsStronglyCartesian.isIso_of_base_isIso (Pseudofunctor.CoGrothendieck.forget F)
      (𝟙 a.base) χ
    exact hχ.1 this
  · intro h
    have : IsIso χ := hχ.2 h
    have : (Pseudofunctor.CoGrothendieck.forget F).IsStronglyCartesian (𝟙 a.base) χ :=
      IsStronglyCartesian.of_isIso _ _ _
    have h2 : (Pseudofunctor.CoGrothendieck.forget F).IsStronglyCartesian (𝟙 a.base ≫ φ.base)
        (χ ≫ Pseudofunctor.CoGrothendieck.cartesianLift b.fiber φ.base) := inferInstance
    rw [hcomp, Category.id_comp] at h2
    exact h2

lemma elements_isStronglyCartesian (D : 𝒮ᵒᵖ ⥤ Type w) {e e' : (D.Elements)ᵒᵖ} (φ : e' ⟶ e) :
    (Functor.Elements.π D).leftOp.IsStronglyCartesian ((Functor.Elements.π D).leftOp.map φ) φ where
  universal_property' {a'} g φ' hφ' := by
    have hg : g ≫ (Functor.Elements.π D).leftOp.map φ = (Functor.Elements.π D).leftOp.map φ' :=
      IsHomLift.eq_of_isHomLift _ _ _
    let χ : a' ⟶ e' := Quiver.Hom.op
      { hom := g.op
        map_val := by
          have h1 := φ.unop.map_val
          have h2 := φ'.unop.map_val
          have h3 : φ'.unop.hom = φ.unop.hom ≫ g.op := by
            have := congrArg Quiver.Hom.op hg
            simpa using this.symm
          rw [← h1, ← h2, h3]
          simp }
    have hχ : (Functor.Elements.π D).leftOp.map χ = g := rfl
    refine ⟨χ, ⟨hχ ▸ inferInstance, ?_⟩, ?_⟩
    · apply Quiver.Hom.unop_inj
      ext
      simpa [χ] using hg
    · rintro ψ ⟨hψ, -⟩
      have := IsHomLift.eq_of_isHomLift (p := (Functor.Elements.π D).leftOp) g ψ
      apply Quiver.Hom.unop_inj
      ext
      simpa [χ] using this.symm

#print axioms fiberInclusion_reflectsIsomorphisms
#print axioms coGrothendieck_isIso_mk_iff
#print axioms coGrothendieck_isStronglyCartesian_iff
#print axioms elements_isStronglyCartesian

/-- The Grothendieck construction of a functor `F : 𝒮ᵒᵖ ⥤ Cat` (a category `F(i)` for each base
object, with reindexing `F(f)` running backwards along each base arrow) is a fibration over `𝒮`,
and an arrow `(f, g)` of it, with `g : Y ⟶ F(f)(X)` in the fibre, is cartesian exactly when its
fibre part `g` is an isomorphism. -/
theorem grothendieck_construction_is_fibration_and_cartesian_iff_iso
    (F : 𝒮ᵒᵖ ⥤ Cat.{v₂, u₂}) :
    (Pseudofunctor.CoGrothendieck.forget F.toPseudofunctor').IsFibered ∧
      ∀ {a b : Pseudofunctor.CoGrothendieck F.toPseudofunctor'} (φ : a ⟶ b),
        (Pseudofunctor.CoGrothendieck.forget F.toPseudofunctor').IsStronglyCartesian
            φ.base φ ↔ IsIso φ.fiber := by
  exact ⟨inferInstance, fun φ => coGrothendieck_isStronglyCartesian_iff φ⟩

/-- The category of elements of a presheaf `D : 𝒮ᵒᵖ ⥤ Type` (objects: a base object `i` with an
element `p ∈ D(i)`; an arrow `(j, q) ⟶ (i, p)` over `f : j ⟶ i` exactly when `D(f)(p) = q`) is a
fibration over `𝒮`, and it is discrete: over each base arrow `f` and at each object `e` above its
target there is exactly one arrow over `f` ending at `e`, and every arrow over `f` is cartesian. -/
theorem category_of_elements_is_discrete_fibration (D : 𝒮ᵒᵖ ⥤ Type w) :
    (Functor.Elements.π D).leftOp.IsFibered ∧
      ∀ (e : (D.Elements)ᵒᵖ) {j : 𝒮} (f : j ⟶ (Functor.Elements.π D).leftOp.obj e),
        (∃! x : Σ e' : (D.Elements)ᵒᵖ, e' ⟶ e,
            (Functor.Elements.π D).leftOp.IsHomLift f x.2) ∧
        ∀ (e' : (D.Elements)ᵒᵖ) (φ : e' ⟶ e), (Functor.Elements.π D).leftOp.IsHomLift f φ →
          (Functor.Elements.π D).leftOp.IsStronglyCartesian f φ := by
  have hall : ∀ (e : (D.Elements)ᵒᵖ) {j : 𝒮} (f : j ⟶ (Functor.Elements.π D).leftOp.obj e)
      (e' : (D.Elements)ᵒᵖ) (φ : e' ⟶ e), (Functor.Elements.π D).leftOp.IsHomLift f φ →
        (Functor.Elements.π D).leftOp.IsStronglyCartesian f φ := by
    intro e j f e' φ h
    obtain rfl := IsHomLift.domain_eq (Functor.Elements.π D).leftOp f φ
    obtain rfl := IsHomLift.eq_of_isHomLift (Functor.Elements.π D).leftOp f φ
    exact elements_isStronglyCartesian D φ
  let lift : ∀ (e : (D.Elements)ᵒᵖ) {j : 𝒮} (f : j ⟶ (Functor.Elements.π D).leftOp.obj e),
      Σ e' : (D.Elements)ᵒᵖ, e' ⟶ e := fun e j f =>
    ⟨op (D.elementsMk (op j) (D.map f.op e.unop.val)), Quiver.Hom.op { hom := f.op }⟩
  have hlift : ∀ (e : (D.Elements)ᵒᵖ) {j : 𝒮} (f : j ⟶ (Functor.Elements.π D).leftOp.obj e),
      (Functor.Elements.π D).leftOp.IsHomLift f (lift e f).2 := fun e j f =>
    Functor.IsHomLift.map (p := (Functor.Elements.π D).leftOp) (lift e f).2
  refine ⟨IsFibered.of_exists_isStronglyCartesian (fun e j f =>
    ⟨(lift e f).1, (lift e f).2, hall e f _ _ (hlift e f)⟩), fun e j f => ⟨?_, hall e f⟩⟩
  refine ⟨lift e f, hlift e f, ?_⟩
  rintro ⟨e', φ⟩ h
  dsimp only at h
  obtain rfl := IsHomLift.domain_eq (Functor.Elements.π D).leftOp f φ
  obtain rfl := IsHomLift.eq_of_isHomLift (Functor.Elements.π D).leftOp f φ
  obtain ⟨⟨x⟩⟩ := e'
  rename_i X
  obtain ⟨⟨g, hgx⟩⟩ := φ
  clear h
  change (unop e).obj ⟶ X at g
  dsimp at hgx
  have hgx' : x = (D.map g (unop e).val : D.obj X) := hgx.symm
  subst hgx'
  rfl

/-- Modules over varying rings form a fibration over rings, and the cartesian lift of a ring map
`σ : R ⟶ S` at an `S`-module `N` is restriction of scalars: the identity of `N`, seen as an arrow
from `(R, σ^* N)` to `(S, N)` over `σ`. -/
theorem restriction_of_scalars_is_cartesian_lift {R S : RingCat.{u}} (σ : R ⟶ S)
    (N : ModuleCat.{u} S) :
    (Pseudofunctor.CoGrothendieck.forget
        RingCat.moduleCatRestrictScalarsPseudofunctor.{u}).IsFibered ∧
      (Pseudofunctor.CoGrothendieck.forget
        RingCat.moduleCatRestrictScalarsPseudofunctor.{u}).IsStronglyCartesian σ
        (show (⟨R, (ModuleCat.restrictScalars σ.hom).obj N⟩ : Pseudofunctor.CoGrothendieck
            RingCat.moduleCatRestrictScalarsPseudofunctor.{u}) ⟶ ⟨S, N⟩ from ⟨σ, 𝟙 _⟩) := by
  exact ⟨inferInstance,
    Pseudofunctor.CoGrothendieck.isStronglyCartesian_homCartesianLift
      (F := RingCat.moduleCatRestrictScalarsPseudofunctor.{u}) N σ⟩

/-- The card's count: maps `ℤ/k → ℤ/6` over `ℤ → ℤ/6`, for `k = 1, …, 6`, number `gcd(k, 6)`. -/
example : (List.range 6).map (fun k => Nat.gcd (k + 1) 6) = [1, 2, 3, 2, 1, 6] := by decide

/-- A map from `ℤ/4` into `ℤ/6` read over `ℤ` is fixed by where `1` goes, a `v` with `4 v = 0`:
there are 2 such `v` (namely 0 and 3). -/
example : ((Finset.univ : Finset (ZMod 6)).filter (fun v => 4 * v = 0)).card = 2 := by decide

/-- The same count for every `k = 1, …, 6`: the `v ∈ ℤ/6` with `k v = 0` number `1, 2, 3, 2, 1, 6`. -/
example : (List.range 6).map (fun k =>
    ((Finset.univ : Finset (ZMod 6)).filter (fun v => ((k + 1 : ℕ) : ZMod 6) * v = 0)).card) =
    [1, 2, 3, 2, 1, 6] := by decide

#print axioms grothendieck_construction_is_fibration_and_cartesian_iff_iso
#print axioms category_of_elements_is_discrete_fibration
#print axioms restriction_of_scalars_is_cartesian_lift

end GrothendieckFibrations
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'GrothendieckFibrations.fiberInclusion_reflectsIsomorphisms' depends on axioms: [propext, Classical.choice, Quot.sound]
'GrothendieckFibrations.coGrothendieck_isIso_mk_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'GrothendieckFibrations.coGrothendieck_isStronglyCartesian_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'GrothendieckFibrations.elements_isStronglyCartesian' depends on axioms: [propext, Quot.sound]
'GrothendieckFibrations.grothendieck_construction_is_fibration_and_cartesian_iff_iso' depends on axioms: [propext, Classical.choice, Quot.sound]
'GrothendieckFibrations.category_of_elements_is_discrete_fibration' depends on axioms: [propext, Classical.choice, Quot.sound]
'GrothendieckFibrations.restriction_of_scalars_is_cartesian_lift' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - **Guess first: hire staff d into team y.** In the Python, add `"d": "y"` to `KEY` and `"d"` to table 1. The category of elements grows to 6 objects and 4 arrows over u, with the lift y to d, and the first assert stops the run.
> - **Guess first: let team y also report into team x.** Add `("y", "x")` to the teams fibre in `richer`. Now x and y are isomorphic in the fibre, so the universal property finds all 6 arrows over u cartesian, while the "identity" test still finds 3. In a preorder, isomorphic does not mean equal, and the third assert stops the run.
> - **Guess first: test the module ℤ/7.** Change `range(1, 7)` to `range(1, 8)`. All three roads give 1 for k = 7, since 7 and 6 share no factor, and every assert still passes.

---

## The usual mistake

> [!warning]
> **The biggest trap is pushing forward along the base arrow.** A cartesian lift of $`f: j \to i`$ ends at a chosen object over i. Restriction of scalars turns a ℤ/6-module into a ℤ-module, against the direction of ℤ → ℤ/6. Following u forwards from team x meets 2 staff rows, so there is no single answer.
>
> - **Any arrow over f is a lift.** The arrow x to c lies over u, yet the test arrow y to c has 0 factorisations through it. Cartesian is a universal property, not a position.
> - **Reindexing composes on the nose.** Pulling back along projects and then milestones gives 3 nested pairs; one pullback along the composite gives 3 flat pairs. The sets differ and only match up to a bijection.
> - **A dangling key is harmless.** Delete team y and c has 0 lifts of u, so the projection stops being a fibration.
> - **The quotient ℤ → ℤ/6 is the lift.** From ℤ/4 it sees 1 map, where the true lift sees 2.

---

## Where you meet it in real life

- **Relational databases.** A schema is a category and an instance is a set-valued functor on it. The category of elements is the instance as one graph of rows. Spivak draws the key from staff to teams, so his instances are covariant and the graph is a discrete opfibration; this card draws u the other way, which makes it a discrete fibration.
- **Algebraic geometry.** Modules over rings, and sheaves of modules over schemes, form fibred categories. Grothendieck introduced fibrations to state descent: when local data over a cover glue to global data.
- **Logic and type theory.** Substituting a term into a predicate is reindexing along an arrow of contexts. Categorical logic models predicates over types as a fibration.
- **Homotopy theory.** Thomason's theorem: the classifying space of a Grothendieck construction is homotopy equivalent to the homotopy colimit of the pieces' classifying spaces.

> **Say it back**
>
> A fibration is a functor down to a base where every base arrow can be pulled back, at every object above its target, along a cartesian arrow: the best arrow over it. The category of elements of a presheaf is the simplest case: rows as objects, key links as arrows, one lift per row. The Grothendieck construction packs a family of categories indexed by the base into one total category, and its cartesian arrows are those whose fibre part is an isomorphism. Choosing lifts runs the construction backwards, so fibrations and pseudofunctors carry the same information. Modules over varying rings form a fibration, and the lift of ℤ → ℤ/6 at a ℤ/6-module is that module read over ℤ.

---

## What this builds on

- [2-categories](09-two-categories-and-bicategories.md): pseudofunctors into $`\mathbf{Cat}`$, the indexed side of the equivalence, and the coherence laws the reindexing isomorphisms satisfy.
- [Pullbacks and pushouts](../07-Category%20Theory%20in%20Outline/05-pullbacks-pushouts-and-gluing.md): pullback of sets over a base, the first fibration, whose cartesian arrows are pullback squares.
- [Natural transformations and Yoneda](../07-Category%20Theory%20in%20Outline/03-natural-transformations-and-yoneda.md): presheaves, the functors out of $`\mathcal{B}^{op}`$ whose category of elements this card builds.
- [Modules](../../22-Algebraic%20geometry/06-Schemes%20and%20Modern%20Language/05-modules-and-the-structure-theorem.md): modules over a ring and linear maps, the fibres of the fibration over rings.

---

## Where this goes next

- [Descent and stacks](../09-Toposes%20and%20Higher%20Categories/06-descent-and-stacks.md): which families of objects over a cover glue to one object, the question fibrations were made to state.
- [Quasi-categories](../09-Toposes%20and%20Higher%20Categories/11-quasi-categories.md): higher category theory, where cartesian arrows are defined the same way and lifts are unique only up to a contractible space of choices.

This card leaves open when an object over a base can be rebuilt from its pull-backs to the pieces of a cover, which is the question of descent.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Grothendieck, Alexander, and Michèle Raynaud. *Revêtements Étales et Groupe Fondamental (SGA 1)*. Springer, Lecture Notes in Mathematics 224, 1971. [doi:10.1007/BFb0058656](https://doi.org/10.1007/BFb0058656). Exposé VI, "Catégories fibrées et descente", introduces fibred categories, cartesian arrows and cleavages.
- Vistoli, Angelo. "Notes on Grothendieck topologies, fibered categories and descent theory." [arXiv:math/0412512](https://arxiv.org/abs/math/0412512); published in Fantechi et al., *Fundamental Algebraic Geometry: Grothendieck's FGA Explained*, American Mathematical Society, 2005, [doi:10.1090/surv/123](https://doi.org/10.1090/surv/123). Chapter 3 defines cartesian arrows and fibered categories, and builds both directions between fibered categories with a cleavage and pseudofunctors.
- Johnson, Niles, and Donald Yau. *2-Dimensional Categories*. Oxford University Press, 2021. [arXiv:2002.06055](https://arxiv.org/abs/2002.06055); [doi:10.1093/oso/9780198871378.001.0001](https://doi.org/10.1093/oso/9780198871378.001.0001). Chapters 9 and 10: Grothendieck fibrations, and a full proof that the Grothendieck construction is a 2-equivalence between pseudofunctors into $`\mathbf{Cat}`$ and fibrations.
- Borceux, Francis. *Handbook of Categorical Algebra 2: Categories and Structures*. Cambridge University Press, 1994. [doi:10.1017/CBO9780511525865](https://doi.org/10.1017/CBO9780511525865). Chapter 8, on fibred categories, gives the Grothendieck construction and cartesian morphisms in general.
- Spivak, David I. "Functorial Data Migration." *Information and Computation* 217 (2012): 31–51. [doi:10.1016/j.ic.2012.05.001](https://doi.org/10.1016/j.ic.2012.05.001). Database schemas as categories and instances as set-valued functors.

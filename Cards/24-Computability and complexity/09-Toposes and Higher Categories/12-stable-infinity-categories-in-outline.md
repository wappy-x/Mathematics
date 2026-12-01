# Stable infinity-categories in outline: where pushout squares and pullback squares coincide, and the triangulated category is the shadow

[Syllabus](../../../SYLLABUS.md) → [Computability and complexity](../README.md) → [Toposes and Higher Categories](../README.md#s09) → Stable infinity-categories in outline

---

## General Overview

Take the field $`\mathbb{F}_7`$: the numbers 0 to 6, added and multiplied with wrap-round at 7. Let $`f`$ send a pair $`(x, y)`$ to the triple $`(x+y,\ 2(x+y),\ 3(x+y))`$. So f is a linear map from $`X = \mathbb{F}_7^2`$, with 49 vectors, to $`Y = \mathbb{F}_7^3`$, with 343 vectors. It sees only the sum $`x + y`$, so its rank (the dimension of what it reaches) is 1.

The **kernel** is what f forgets: the 7 pairs with $`x + y = 0`$. The **cokernel** is what f misses: Y modulo the 7 vectors f reaches, 49 classes. In plain linear algebra these are two separate answers, and each forgets what the other keeps.

A **chain complex** keeps both in one object. It is a row of vector spaces in numbered places called degrees, joined by maps (the differential) such that two steps in a row give zero. Its **homology** in a degree is what the outgoing map kills, modulo what the incoming map hits.

The **cofibre** of f, also called its mapping cone, is the complex with X in degree 1, Y in degree 0 and f between them. Its homology is the kernel (dimension 1) in degree 1 and the cokernel (dimension 2) in degree 0. The **fibre** of f holds the same two groups, one degree lower. Fibre and cofibre are one object, shifted by one place.

An **∞-category** keeps arrows and also homotopies between them: recorded reasons why two routes count as the same. A pushout square glues two objects along a third; a pullback square matches two objects over a third. A **stable ∞-category** is one where these are the same squares, and that forces the shift above.

Its homotopy category (the same objects, arrows taken only up to homotopy) is triangulated, as on [Triangulated categories](../../22-Algebraic%20geometry/10-Derived%20Functors%20and%20Derived%20Categories/10-triangulated-categories.md). Up in the ∞-category the cone is a function of the arrow. In the triangulated shadow, a fill-in (the arrow between cones that completes a map of triangles) is not unique: one square over $`\mathbb{F}_7`$ has 7 of them.

**A stable ∞-category has a zero object, a fibre and a cofibre for every arrow, and pushout squares that are exactly its pullback squares; so fibre and cofibre differ only by a shift, the cone is defined up to a contractible choice, and the homotopy category is triangulated as its shadow.**

**What kind of fact this is:** a definition, and three theorems. "Fibre is the cofibre shifted down" is proved on this card in Why it works. That the homotopy category is triangulated, and that chain complexes over a field form a stable ∞-category, are stated with their key steps and a named source (Lurie, *Higher Algebra*). The counts are checked by the code.

### The picture: two squares pasted side by side

```mermaid
flowchart LR
    F["fib f<br/>H_0 = ker f, dim 1<br/>H_-1 = coker f, dim 2"] --> X["X = F_7^2<br/>dim 2"]
    F --> Z1["0"]
    X --> Z2["0"]
    X -->|"f, rank 1"| Y["Y = F_7^3<br/>dim 3"]
    Z1 --> Y
    Z2 --> C["cofib f<br/>H_1 = ker f, dim 1<br/>H_0 = coker f, dim 2"]
    Y -->|"g"| C
```

Schematic. The left square is a pullback and the right square a pushout, by definition. In a stable ∞-category each is both, and the outer rectangle says that cofib f is fib f moved up one degree.

---

## The formula

Carried over, one line each:

- An **∞-category** has objects, arrows, homotopies between arrows, homotopies between those, and so on. Composites exist, and the space of all choices of a composite is contractible ([Quasi-categories](11-quasi-categories.md)).
- A space of choices is **contractible** when any two choices are joined by a path, any two paths by a surface, and so on: unique in every sense that matters.
- A **pushout** of $`B \leftarrow A \to C`$ glues B and C along A, and a **pullback** of $`B \to D \leftarrow C`$ is the universal matching square. In an ∞-category the square carries the homotopy that makes it commute, and pushouts are homotopy pushouts ([Homotopy pushouts](10-homotopy-colimits-and-quillen-adjunctions.md)).
- A **zero object** $`0`$ has a contractible space of arrows to and from every object.

New on this card:

- The **cofibre** $`\mathrm{cofib}(f)`$ of $`f\colon X \to Y`$ is the pushout of $`0 \leftarrow X \xrightarrow{f} Y`$: "Y with X glued to zero".
- The **fibre** $`\mathrm{fib}(f)`$ is the pullback of $`X \xrightarrow{f} Y \leftarrow 0`$: "the part of X sent to zero, with the homotopy saying so".
- The **suspension** is $`\Sigma X = \mathrm{cofib}(X \to 0)`$ and the **loop object** is $`\Omega X = \mathrm{fib}(0 \to X)`$. On complexes they move everything up or down one degree.

The definition (Lurie, *Higher Algebra*, Definition 1.1.1.9 and Proposition 1.1.3.4):

```math
\mathcal{C}\ \text{is stable} \iff \mathcal{C}\ \text{has a zero object, finite limits and colimits, and a square is a pushout exactly when it is a pullback}
```

The consequence proved below:

```math
\mathrm{cofib}(f) \simeq \Sigma\, \mathrm{fib}(f), \qquad \mathrm{fib}(f) \simeq \Omega\, \mathrm{cofib}(f), \qquad \Omega\Sigma \simeq \mathrm{id} \simeq \Sigma\Omega
```

**Read it aloud:** the cofibre of f is its fibre moved up one degree, and moving up and moving down undo each other.

On chain complexes over a field k, with X and Y sitting in degree 0, this reads:

```math
H_1(\mathrm{cofib} f) = \ker f, \quad H_0(\mathrm{cofib} f) = \mathrm{coker}\, f, \qquad H_n(\mathrm{fib} f) = H_{n+1}(\mathrm{cofib} f)
```

Here $`H_n`$ is homology in degree n: the vectors the differential kills, modulo those it hits. This card counts degrees downward: the differential goes from degree n to degree n − 1. The Triangulated categories card counts upward, so its degree −1 is degree 1 here, and its $`X[1]`$ is $`\Sigma X`$. The Euler characteristic $`\chi`$ (the alternating sum of dimensions) can be taken before or after homology:

```math
\chi(\mathrm{cofib} f) = \dim Y - \dim X = \dim \mathrm{coker}\, f - \dim \ker f, \qquad 3 - 2 = 1 = 2 - 1
```

The fibre has $`\chi = 2 - 3 = 1 - 2 = -1`$: one shift flips the sign.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`\mathcal{C}`$, $`\mathrm{Fun}(\Delta^1, \mathcal{C})`$ | a stable ∞-category; its arrows, as objects of their own | $`D(\mathbb{F}_7)`$: chain complexes over $`\mathbb{F}_7`$, quasi-isomorphisms inverted | — |
| $`k`$, $`\mathbb{F}_p`$, $`p`$ | a field; the field of the numbers 0 to p − 1, mod p | $`k = \mathbb{F}_7`$, $`p = 7`$ | $`p = 2`$: same dimensions, sizes $`2^d`$ |
| $`0`$ | the zero object | the zero complex | — |
| $`X, Y, f`$ | an arrow and its two ends | $`f\colon \mathbb{F}_7^2 \to \mathbb{F}_7^3`$, rank 1 | rank 2: kernel 0, cokernel 1 |
| $`\ker f`$, $`\mathrm{coker}\, f`$ | what f forgets; what f misses | 7 vectors (dim 1); 49 classes (dim 2) | both shrink as the rank grows |
| $`\mathrm{fib}(f)`$, $`\mathrm{cofib}(f)`$ | fibre, cofibre (the cone) | dims 1, 2 in degrees 0, −1; in degrees 1, 0 | — |
| $`\Sigma`$, $`\Omega`$ | suspension, loop: up or down one degree; $`\Sigma`$ is the shift $`[1]`$ of the triangulated card | $`\Sigma X`$ is $`\mathbb{F}_7^2`$ in degree 1 | — |
| $`\simeq`$ | an equivalence: an arrow with an inverse up to homotopy; on complexes, a quasi-isomorphism | $`\mathrm{fib}(Y \to \mathrm{cofib} f) \simeq X`$ | — |
| $`H_n`$ | homology in degree n | $`H_1(\mathrm{cofib} f)`$ has 7 vectors | — |
| $`\chi`$ | Euler characteristic, the alternating sum of dimensions | 1 for the cofibre, −1 for the fibre | stays 1 whatever the rank |
| $`h\mathcal{C}`$ | the homotopy category: same objects, arrows up to homotopy (written ho on the Quasi-categories card) | the derived category of $`\mathbb{F}_7`$ | — |
| $`g, \delta, c, \varphi`$ | the triangle's arrows $`Y \to \mathrm{cofib} f \to \Sigma X`$; a fill-in; its matrix | 7 fill-in classes $`c`$, among them $`\delta`$ and 0 | rank 0 gives 2,401 |

### When it holds

- **Pushouts are pullbacks.** In plain vector spaces, a 1-category (arrows, no homotopies), the cokernel square is a pushout, but the pullback of $`Y \to \mathrm{coker}\, f \leftarrow 0`$ is the image of f: 7 vectors, not the 49 of X.
- **Negative degrees are allowed.** Keep only complexes in degrees 0 and up, and the fibre shrinks to $`\ker f`$ (7 vectors). Its cofibre in X is $`X / \ker f`$, with 7 vectors, not Y's 343. Pointed spaces fail the same way: suspension there has no inverse.
- **The homotopies are kept.** In the homotopy category the square of Step 5 has 7 fill-ins. In the ∞-category, once the square's homotopy is fixed, it has one, up to a contractible choice.
- **A field makes the count clean.** The fill-in count $`7^{(\dim \ker f)^2}`$ uses that over a field every complex is equivalent to its homology.

---

## Why it works

### Step 0: one operation, read two ways

In an ∞-category a square includes a homotopy that says the two routes agree. A pushout's solutions then form a contractible space. So the cofibre is not "some object, unique up to some isomorphism". It is a functor: a rule on arrows and on squares between them.

Stability adds one demand: the gluing square and the matching square are the same squares. "Glue X to zero inside Y" and "take what dies in Y" become one operation, read from two ends, one degree apart.

### Step 1: the cofibre is a functor

Consider all cofibre squares, with their homotopies, that extend a given arrow f. Lurie (*Higher Algebra*, Remark 1.1.1.7) shows that forgetting the square, keeping only f, is a trivial fibration: every f has an extension, and the extensions form a contractible space. Choosing one extension for all f at once gives a functor

```math
\mathrm{cofib}\colon \mathrm{Fun}(\Delta^1, \mathcal{C}) \to \mathcal{C}
```

from arrows of $`\mathcal{C}`$ to objects. Here $`\mathrm{Fun}(\Delta^1, \mathcal{C})`$ is the ∞-category whose objects are arrows and whose arrows are squares with their homotopies. The same holds for fib.

### Step 2: suspension and loops undo each other

$`\Sigma X`$ is the pushout of $`0 \leftarrow X \to 0`$. In a stable ∞-category that square is also a pullback. Read as a pullback, it says $`X \simeq \mathrm{fib}(0 \to \Sigma X) = \Omega \Sigma X`$. The same argument with the roles swapped gives $`\Sigma \Omega Y \simeq Y`$.

### Step 3: the fibre is the cofibre, shifted

Paste two squares side by side, as in the picture:

```math
\begin{array}{ccccc} \mathrm{fib} f & \to & X & \to & 0 \\ \downarrow & & \downarrow & & \downarrow \\ 0 & \to & Y & \to & \mathrm{cofib} f \end{array}
```

- The left square is a pullback by the definition of fib f. Stability makes it a pushout.
- The right square is a pushout by the definition of cofib f.
- Two pushout squares pasted side by side give a pushout rectangle (Lurie, *Higher Topos Theory*, Lemma 4.4.2.1).

The outer rectangle is the square $`0 \leftarrow \mathrm{fib} f \to 0`$ with corner cofib f. By definition its corner is $`\Sigma\, \mathrm{fib} f`$. So $`\mathrm{cofib} f \simeq \Sigma\, \mathrm{fib} f`$, and Step 2 gives $`\mathrm{fib} f \simeq \Omega\, \mathrm{cofib} f`$.

### Step 4: the homotopy category is triangulated

Lurie proves (*Higher Algebra*, Theorem 1.1.2.14) that $`h\mathcal{C}`$ is triangulated. The shift is $`\Sigma`$. The distinguished triangles are the images of rectangles like Step 3's, extended one square further:

```math
X \xrightarrow{\ f\ } Y \xrightarrow{\ g\ } \mathrm{cofib} f \xrightarrow{\ \delta\ } \Sigma X
```

<details>
<summary>Key steps: where each triangulated axiom comes from</summary>

- **Cones exist (TR1).** Every arrow has a cofibre square, by Step 1.
- **Rotation (TR2).** Paste a third pushout square to the right. Its corner is $`\Sigma Y`$, and the next arrow is $`\Sigma f`$ up to a sign. The sign appears because the rectangle is read with its two zero corners swapped, and that swap acts as −1 on $`\Sigma X`$.
- **Fill-ins (TR3).** A square from f to f′ in $`\mathcal{C}`$, with its homotopy, is an arrow in $`\mathrm{Fun}(\Delta^1, \mathcal{C})`$. The functor cofib sends it to an arrow of cofibres. That arrow is the fill-in.
- **Octahedral axiom (TR4).** For $`X \to Y \to Z`$, build a grid of pushout squares. Pasting shows that the cofibre of $`\mathrm{cofib}(X \to Y) \to \mathrm{cofib}(X \to Z)`$ is $`\mathrm{cofib}(Y \to Z)`$.

The full proof, with the signs, is in Lurie, *Higher Algebra*, section 1.1.2.

</details>

### Step 5: the shadow forgets the homotopy

Map the triangle of Step 4 to its rotation $`Y \to \mathrm{cofib} f \to \Sigma X \to \Sigma Y`$, using f on the first corner and g on the second. The square $`g \circ f = g \circ f`$ commutes. TR3 asks for a fill-in $`c\colon \mathrm{cofib} f \to \Sigma X`$.

In the ∞-category the square comes with a chosen homotopy, and cofib turns it into one fill-in, up to a contractible choice. In $`h\mathcal{C}`$ only "the square commutes" survives, so every compatible c is allowed. Both sides of the middle square, $`c \circ g`$ and $`\delta \circ g`$, are 0, since g lands in degree 0 and c and δ live in degree 1. And $`\Sigma f \circ \delta`$ is homotopic to zero, being two steps of a triangle. So the third square asks only that $`\Sigma f \circ c`$ be homotopic to zero. Over $`\mathbb{F}_7`$:

- c is a 2 × 2 matrix $`\varphi`$ in degree 1, so 2,401 chain maps;
- 343 of them make the third square commute up to homotopy;
- 49 of them are homotopic to zero;
- so the fill-ins form $`343 / 49 = 7`$ classes, among them $`\delta`$ (the identity matrix) and 0.

The count is $`7^{(\dim \ker f)^2} = 7^1`$: a fill-in can add any map from $`\ker f`$ to itself. This is the non-uniqueness of the triangulated card, met again in a field. The ∞-category does not remove the 7 choices. It records which homotopy picks which one.

### Step 6: the chain-complex model

The derived ∞-category $`D(k)`$ has chain complexes as objects, with quasi-isomorphisms (maps that match homology) made invertible. It is stable (Lurie, *Higher Algebra*, Proposition 1.3.5.9). Its homotopy category is the derived category of [Derived categories](../../22-Algebraic%20geometry/10-Derived%20Functors%20and%20Derived%20Categories/09-derived-categories.md).

To compute a pushout or pullback there, first swap one arrow for a "nice" one, then glue or match as usual:

- **Cofibre.** Swap $`X \to 0`$ for X inside its cone CX, which has no homology. The plain pushout of $`CX \leftarrow X \to Y`$ is X in degree 1 and Y in degree 0, with differential f. Its homology is $`\ker f`$, then $`\mathrm{coker}\, f`$.
- **Fibre.** Swap $`0 \to Y`$ for the path complex PY, which has no homology and maps onto Y. The plain pullback is X in degree 0 and Y in degree −1, with differential −f: the same groups, one degree lower.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| rank of f | rows (1, 1), (2, 2), (3, 3) are multiples of (1, 1) | 1 |
| kernel | pairs with $`x + y = 0`$: (0, 0), (1, 6), …, (6, 1) | 7 vectors, dimension 1 |
| image | multiples of (1, 2, 3) | 7 vectors |
| cokernel | 343 / 7 | 49 classes, dimension 2 |
| cofibre $`H_1, H_0`$ | kernel, cokernel | dimensions 1, 2 |
| fibre $`H_0, H_{-1}`$ | same groups, one degree lower | dimensions 1, 2 |
| Euler characteristic, cofibre | 3 − 2, and 2 − 1 | 1 |
| Euler characteristic, fibre | 2 − 3, and 1 − 2 | −1 |
| fibre of $`g\colon Y \to \mathrm{cofib} f`$ | degree 0: $`(y, x)`$ with $`y = f x`$, 49 of them; degree −1: all 343 hit | **$`H_0`$ has 49 vectors, $`H_{-1}`$ is 0: X recovered** |
| fill-in classes | 343 / 49 | **7** |

So the pushout square with corners X, Y, 0 and cofib f is also a pullback.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Plain vector spaces: pull back $`Y \to \mathrm{coker}\, f \leftarrow 0`$ | 7 vectors, not X's 49 | The cokernel threw the kernel away; a 1-category has no degree 1 to keep it |
| Degrees 0 and up only: fibre, then its cofibre in X | fibre 7, cofibre $`X / \ker f`$ 7, not Y's 343 | Truncation dropped the cokernel in degree −1; this setting is not stable |
| Fibre read as the cofibre, no shift | Euler characteristic −1 against 1 | Same groups, one degree apart; a shift flips the sign |
| Homotopy forgotten in the square of Step 5 | 7 fill-ins, not one | $`h\mathcal{C}`$ keeps "it commutes", not "how" |

The code prints all four.

---

## Code, from first principles, and it actually runs

The code works over $`\mathbb{F}_7`$ and takes three independent roads to the homology of fibre and cofibre: dimensions from ranks by row reduction; the cofibre built as a pushout and the fibre as a pullback, every vector listed and counted; and the Euler characteristic of the chain groups, 3 − 2, against that of the homology counted on road 2, 2 − 1, which uses no ranks. It then checks that the pushout square is a pullback, computes the broken settings, and counts the fill-ins by brute force against $`7^{(\dim \ker f)^2}`$.

### Python

```python
# Stable infinity-categories in outline -- the check behind the card.  Standard library only.
# Chain complexes over the field F_p (p = 7) model the stable infinity-category D(k).
# f : F_7^2 -> F_7^3 sends (x, y) to (x+y, 2(x+y), 3(x+y)), so it has rank 1.
# Road 1: homology dimensions from ranks (row reduction).  Road 2: the cofibre built as a
# pushout and the fibre built as a pullback, every vector listed and counted.  Road 3: Euler.
from itertools import product

def vecs(n, p):
    return list(product(range(p), repeat=n))

def apply(m, v, p):
    return tuple(sum(a * b for a, b in zip(row, v)) % p for row in m)

def add(u, v, p):
    return tuple((a + b) % p for a, b in zip(u, v))

def rank(m, p):
    m, r = [list(row) for row in m], 0
    for c in range(len(m[0])):
        piv = next((i for i in range(r, len(m)) if m[i][c] % p), None)
        if piv is None:
            continue
        m[r], m[piv] = m[piv], m[r]
        inv = next(a for a in range(1, p) if a * m[r][c] % p == 1)
        m[r] = [a * inv % p for a in m[r]]
        for i in range(len(m)):
            t = m[i][c]
            if i != r and t % p:
                m[i] = [(a - t * b) % p for a, b in zip(m[i], m[r])]
        r += 1
    return r

def logp(n, p):  # n = p^k exactly; return k
    k = 0
    while n > 1:
        assert n % p == 0
        n, k = n // p, k + 1
    return k

def study(F, p):
    X, Y, z = vecs(2, p), vecs(3, p), (0, 0, 0)
    fx = {x: apply(F, x, p) for x in X}
    r = rank(F, p)
    # road 1. cofibre (cone): F_p^2 in degree 1 -> F_p^3 in degree 0 by f.
    # fibre (cocone): F_p^2 in degree 0 -> F_p^3 in degree -1 by -f.  H_n = dim - rank out - rank in.
    cof = (2 - r, 3 - r)
    fib = (2 - rank([[-a % p for a in row] for row in F], p), 3 - r)
    # road 2a. pushout of 0 <- X -> Y, with X -> 0 swapped for X -> CX (X in degrees 1 and 0).
    # Degree 0 is (X + Y) / {(x, -f x)}: the class of (x, y) is y + f x.  d(x) = class of (x, 0).
    P0 = {add(y, fx[x], p) for x in X for y in Y}
    Z1 = [x for x in X if fx[x] == z]
    B0 = {fx[x] for x in X}
    po = (len(Z1), len(P0) // len(B0))
    # road 2b. pullback of X -> Y <- 0, with 0 -> Y swapped for PY -> Y (Y in degrees 0 and -1).
    # Degree 0 is {(x, a) : f x + a = 0}, degree -1 is Y, and d(x, a) = a.
    K0 = [(x, a) for x in X for a in Y if add(fx[x], a, p) == z]
    pb = (len([k for k in K0 if k[1] == z]), len(Y) // len({a for _, a in K0}))
    # fill-ins c : cone(f) -> X[1] for the map of triangles (f, g, c) into the rotated triangle.
    # c is a 2 x 2 matrix phi in degree 1.  (Sigma f) c is null-homotopic iff every row of F phi
    # lies in the row space of F; c itself is null-homotopic iff every row of phi does.
    rows = {tuple(sum(v[i] * F[i][j] for i in range(3)) % p for j in range(2)) for v in Y}
    mats = list(product(X, repeat=2))
    Fphi = lambda ph: [tuple(sum(F[i][k] * ph[k][j] for k in range(2)) % p for j in range(2)) for i in range(3)]
    valid = [ph for ph in mats if all(w in rows for w in Fphi(ph))]
    null = [ph for ph in mats if all(w in rows for w in ph)]
    assert all(ph in set(valid) for ph in null) and len(valid) % len(null) == 0
    return dict(all=len(mats), r=r, cof=cof, fib=fib, po=po, pb=pb, valid=len(valid), null=len(null),
                fills=len(valid) // len(null), X=X, Y=Y, fx=fx,
                delta_null=((1, 0), (0, 1)) in null)

def show(label, *vals):
    print(f"{label:<48}" + " ".join(str(v) for v in vals))

P = 7
F = [[1, 1], [2, 2], [3, 3]]
s = study(F, P)
X, Y, fx = s["X"], s["Y"], s["fx"]
show("rank of f over F_7", s["r"])
show("vectors in X = F_7^2, in Y = F_7^3", len(X), len(Y))
show("road 1 cofibre dims H_1 H_0 (ranks)", *s["cof"])
show("road 2 cofibre sizes H_1 H_0 (pushout)", *s["po"])
show("road 1 fibre dims H_0 H_-1 (ranks)", *s["fib"])
show("road 2 fibre sizes H_0 H_-1 (pullback)", *s["pb"])
assert tuple(logp(n, P) for n in s["po"]) == s["cof"] == (1, 2)
assert tuple(logp(n, P) for n in s["pb"]) == s["fib"] == s["cof"]  # same groups, one degree lower
# road 3: Euler of the chain groups against Euler of the homology counted in road 2
chain, hom = logp(len(Y), P) - logp(len(X), P), logp(s["po"][1], P) - logp(s["po"][0], P)
fchain, fhom = logp(len(X), P) - logp(len(Y), P), logp(s["pb"][0], P) - logp(s["pb"][1], P)
show("Euler cofibre: chain 3-2, homology 2-1", chain, hom)
show("Euler fibre: chain 2-3, homology 1-2", fchain, fhom)
assert chain == hom == 1 and fchain == fhom == -hom
# the pushout square X -> Y, 0 -> C is also a pullback: fib(g : Y -> C) recovers X.
# fib(g) has (y, x) in degree 0 (dimension 5), C_0 = F_7^3 in degree -1, and d(y, x) = y - f x.
neg = lambda v: tuple(-a % P for a in v)
cyc = [(y, x) for y in Y for x in X if add(y, neg(fx[x]), P) == (0, 0, 0)]
img = {add(y, neg(fx[x]), P) for y in Y for x in X}
G = [[int(i == j) for j in range(3)] + [-a % P for a in F[i]] for i in range(3)]
show("fib(Y -> C) dims H_0 H_-1 (ranks)", 5 - rank(G, P), 3 - rank(G, P))
show("fib(Y -> C) sizes H_0 H_-1 (counted)", len(cyc), len(Y) // len(img))
assert len(cyc) == len(X) and {(fx[x], x) for x in X} == set(cyc)
# what breaks
strict = len({fx[x] for x in X})          # plain vector spaces: pullback of Y -> coker <- 0 is im f
show("strict pullback |im f| against |X|", strict, len(X))
ker = [x for x in X if fx[x] == (0, 0, 0)]  # keep degrees >= 0: the fibre shrinks to ker f
quot = len(X) // len(ker)                  # and its cofibre in X is X / ker f
show("degrees >= 0: |fibre|, |X/ker f| against |Y|", len(ker), quot, len(Y))
assert strict != len(X) and quot != len(Y)
show("fill-in maps phi: all, allowed, null, classes", s["all"], s["valid"], s["null"], s["fills"])
show("fill-in classes, formula 7^(dim ker f)^2", P ** (s["cof"][0] ** 2))
assert s["fills"] == P ** (s["cof"][0] ** 2) == 7 and not s["delta_null"]
# try changing
for name, F2, p2 in [("rank 0, f = 0", [[0, 0]] * 3, 7), ("rank 2", [[1, 0], [0, 1], [1, 1]], 7),
                     ("p = 2", F, 2)]:
    t = study(F2, p2)
    eu = logp(t["po"][1], p2) - logp(t["po"][0], p2)   # Euler of the counted homology; chain 3 - 2 = 1
    show(f"try {name}: cofibre dims, Euler", *t["cof"], eu)
    show(f"try {name}: sizes H_1 H_0, fill-ins", *t["po"], t["fills"])
    assert t["fills"] == p2 ** (t["cof"][0] ** 2) and eu == 1
    assert tuple(logp(n, p2) for n in t["pb"]) == t["fib"] == t["cof"]
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
rank of f over F_7                              1
vectors in X = F_7^2, in Y = F_7^3              49 343
road 1 cofibre dims H_1 H_0 (ranks)             1 2
road 2 cofibre sizes H_1 H_0 (pushout)          7 49
road 1 fibre dims H_0 H_-1 (ranks)              1 2
road 2 fibre sizes H_0 H_-1 (pullback)          7 49
Euler cofibre: chain 3-2, homology 2-1          1 1
Euler fibre: chain 2-3, homology 1-2            -1 -1
fib(Y -> C) dims H_0 H_-1 (ranks)               2 0
fib(Y -> C) sizes H_0 H_-1 (counted)            49 1
strict pullback |im f| against |X|              7 49
degrees >= 0: |fibre|, |X/ker f| against |Y|    7 7 343
fill-in maps phi: all, allowed, null, classes   2401 343 49 7
fill-in classes, formula 7^(dim ker f)^2        7
try rank 0, f = 0: cofibre dims, Euler          2 3 1
try rank 0, f = 0: sizes H_1 H_0, fill-ins      49 343 2401
try rank 2: cofibre dims, Euler                 0 1 1
try rank 2: sizes H_1 H_0, fill-ins             1 7 1
try p = 2: cofibre dims, Euler                  1 2 1
try p = 2: sizes H_1 H_0, fill-ins              2 4 2
ALL CHECKS PASS
```

### Rust

```rust
// Stable infinity-categories in outline -- the check behind the card.  std only, no crates.
// Chain complexes over the field F_p (p = 7) model the stable infinity-category D(k).
// f : F_7^2 -> F_7^3 sends (x, y) to (x+y, 2(x+y), 3(x+y)), so it has rank 1.
// Road 1: homology dimensions from ranks (row reduction).  Road 2: the cofibre built as a
// pushout and the fibre built as a pullback, every vector listed and counted.  Road 3: Euler.
use std::collections::HashSet;

type V = Vec<i64>;

fn vecs(n: usize, p: i64) -> Vec<V> {
    let mut out: Vec<V> = vec![vec![]];
    for _ in 0..n {
        let mut next = vec![];
        for v in &out {
            for a in 0..p { let mut w = v.clone(); w.push(a); next.push(w); }
        }
        out = next;
    }
    out
}
fn apply(m: &[V], v: &V, p: i64) -> V {
    m.iter().map(|row| row.iter().zip(v).map(|(a, b)| a * b).sum::<i64>().rem_euclid(p)).collect()
}
fn add(u: &V, v: &V, p: i64) -> V { u.iter().zip(v).map(|(a, b)| (a + b).rem_euclid(p)).collect() }
fn neg(v: &V, p: i64) -> V { v.iter().map(|a| (-a).rem_euclid(p)).collect() }

fn rank(m0: &[V], p: i64) -> i64 {
    let mut m: Vec<V> = m0.iter().map(|r| r.iter().map(|a| a.rem_euclid(p)).collect()).collect();
    let mut r = 0;
    for c in 0..m[0].len() {
        let piv = (r..m.len()).find(|&i| m[i][c] % p != 0);
        let Some(piv) = piv else { continue };
        m.swap(r, piv);
        let inv = (1..p).find(|a| a * m[r][c] % p == 1).unwrap();
        m[r] = m[r].iter().map(|a| a * inv % p).collect();
        for i in 0..m.len() {
            let t = m[i][c];
            if i != r && t % p != 0 {
                let mr = m[r].clone();
                m[i] = m[i].iter().zip(&mr).map(|(a, b)| (a - t * b).rem_euclid(p)).collect();
            }
        }
        r += 1;
    }
    r as i64
}
fn logp(mut n: usize, p: i64) -> i64 {
    let mut k = 0;
    while n > 1 { assert!(n % p as usize == 0); n /= p as usize; k += 1; }
    k
}

struct Study { all: usize, r: i64, cof: (i64, i64), fib: (i64, i64), po: (usize, usize), pb: (usize, usize),
               valid: usize, null: usize, fills: usize, delta_null: bool }

fn study(f: &[V], p: i64) -> Study {
    let (xs, ys, z) = (vecs(2, p), vecs(3, p), vec![0i64; 3]);
    let fx = |x: &V| apply(f, x, p);
    let r = rank(f, p);
    // road 1: cone F_p^2 (degree 1) -> F_p^3 (degree 0) by f; cocone F_p^2 (0) -> F_p^3 (-1) by -f
    let cof = (2 - r, 3 - r);
    let negf: Vec<V> = f.iter().map(|row| neg(row, p)).collect();
    let fib = (2 - rank(&negf, p), 3 - r);
    // road 2a: pushout; the class of (x, y) is y + f x, and d(x) = class of (x, 0)
    let mut p0 = HashSet::new();
    for x in &xs { for y in &ys { p0.insert(add(y, &fx(x), p)); } }
    let z1 = xs.iter().filter(|x| fx(x) == z).count();
    let b0: HashSet<V> = xs.iter().map(|x| fx(x)).collect();
    let po = (z1, p0.len() / b0.len());
    // road 2b: pullback; degree 0 is {(x, a) : f x + a = 0}, and d(x, a) = a
    let mut k0 = vec![];
    for x in &xs { for a in &ys { if add(&fx(x), a, p) == z { k0.push((x.clone(), a.clone())); } } }
    let bk: HashSet<V> = k0.iter().map(|(_, a)| a.clone()).collect();
    let pb = (k0.iter().filter(|(_, a)| *a == z).count(), ys.len() / bk.len());
    // fill-ins: phi (2 x 2) with every row of F phi in the row space of F, modulo phi with
    // every row of phi in that row space
    let rows: HashSet<V> = ys.iter()
        .map(|v| (0..2).map(|j| (0..3).map(|i| v[i] * f[i][j]).sum::<i64>().rem_euclid(p)).collect())
        .collect();
    let (mut valid, mut null, mut delta_null) = (vec![], vec![], false);
    for r0 in &xs { for r1 in &xs {
        let ph = [r0.clone(), r1.clone()];
        let fphi: Vec<V> = (0..3).map(|i| (0..2)
            .map(|j| (0..2).map(|k| f[i][k] * ph[k][j]).sum::<i64>().rem_euclid(p)).collect()).collect();
        if fphi.iter().all(|w| rows.contains(w)) { valid.push(ph.clone()); }
        if ph.iter().all(|w| rows.contains(w)) {
            if ph[0] == vec![1, 0] && ph[1] == vec![0, 1] { delta_null = true; }
            null.push(ph);
        }
    } }
    let vs: HashSet<[V; 2]> = valid.iter().cloned().collect();
    assert!(null.iter().all(|ph| vs.contains(ph)) && valid.len() % null.len() == 0);
    Study { all: xs.len() * xs.len(), r, cof, fib, po, pb, valid: valid.len(), null: null.len(), fills: valid.len() / null.len(), delta_null }
}

fn show(label: &str, vals: &[String]) { println!("{:<48}{}", label, vals.join(" ")); }
macro_rules! s { ($($v:expr),*) => { vec![$($v.to_string()),*] }; }

fn main() {
    let p = 7i64;
    let f: Vec<V> = vec![vec![1, 1], vec![2, 2], vec![3, 3]];
    let st = study(&f, p);
    let (xs, ys) = (vecs(2, p), vecs(3, p));
    let fx = |x: &V| apply(&f, x, p);
    show("rank of f over F_7", &s![st.r]);
    show("vectors in X = F_7^2, in Y = F_7^3", &s![xs.len(), ys.len()]);
    show("road 1 cofibre dims H_1 H_0 (ranks)", &s![st.cof.0, st.cof.1]);
    show("road 2 cofibre sizes H_1 H_0 (pushout)", &s![st.po.0, st.po.1]);
    show("road 1 fibre dims H_0 H_-1 (ranks)", &s![st.fib.0, st.fib.1]);
    show("road 2 fibre sizes H_0 H_-1 (pullback)", &s![st.pb.0, st.pb.1]);
    assert!((logp(st.po.0, p), logp(st.po.1, p)) == st.cof && st.cof == (1, 2));
    assert!((logp(st.pb.0, p), logp(st.pb.1, p)) == st.fib && st.fib == st.cof);
    // road 3: Euler of the chain groups against Euler of the homology counted in road 2
    let (chain, hom) = (logp(ys.len(), p) - logp(xs.len(), p), logp(st.po.1, p) - logp(st.po.0, p));
    let (fchain, fhom) = (logp(xs.len(), p) - logp(ys.len(), p), logp(st.pb.0, p) - logp(st.pb.1, p));
    show("Euler cofibre: chain 3-2, homology 2-1", &s![chain, hom]);
    show("Euler fibre: chain 2-3, homology 1-2", &s![fchain, fhom]);
    assert!(chain == hom && hom == 1 && fchain == fhom && fhom == -hom);
    // the pushout square is also a pullback: fib(g : Y -> C), d(y, x) = y - f x, recovers X
    let z = vec![0i64; 3];
    let (mut cyc, mut img) = (HashSet::new(), HashSet::new());
    for y in &ys { for x in &xs {
        let d = add(y, &neg(&fx(x), p), p);
        if d == z { cyc.insert((y.clone(), x.clone())); }
        img.insert(d);
    } }
    let g: Vec<V> = (0..3).map(|i| {
        let mut row: V = (0..3).map(|j| (i == j) as i64).collect();
        row.extend(neg(&f[i], p)); row }).collect();
    show("fib(Y -> C) dims H_0 H_-1 (ranks)", &s![5 - rank(&g, p), 3 - rank(&g, p)]);
    show("fib(Y -> C) sizes H_0 H_-1 (counted)", &s![cyc.len(), ys.len() / img.len()]);
    let comp: HashSet<(V, V)> = xs.iter().map(|x| (fx(x), x.clone())).collect();
    assert!(cyc.len() == xs.len() && comp == cyc);
    // what breaks
    let strict = xs.iter().map(|x| fx(x)).collect::<HashSet<V>>().len();
    show("strict pullback |im f| against |X|", &s![strict, xs.len()]);
    let ker = xs.iter().filter(|x| fx(x) == z).count();
    let quot = xs.len() / ker;
    show("degrees >= 0: |fibre|, |X/ker f| against |Y|", &s![ker, quot, ys.len()]);
    assert!(strict != xs.len() && quot != ys.len());
    show("fill-in maps phi: all, allowed, null, classes", &s![st.all, st.valid, st.null, st.fills]);
    let formula = p.pow((st.cof.0 * st.cof.0) as u32);
    show("fill-in classes, formula 7^(dim ker f)^2", &s![formula]);
    assert!(st.fills as i64 == formula && formula == 7 && !st.delta_null);
    // try changing
    let tries: Vec<(&str, Vec<V>, i64)> = vec![
        ("rank 0, f = 0", vec![vec![0, 0]; 3], 7),
        ("rank 2", vec![vec![1, 0], vec![0, 1], vec![1, 1]], 7),
        ("p = 2", f.clone(), 2)];
    for (name, f2, p2) in &tries {
        let t = study(f2, *p2);
        let eu = logp(t.po.1, *p2) - logp(t.po.0, *p2); // Euler of the counted homology; chain 3 - 2 = 1
        show(&format!("try {}: cofibre dims, Euler", name), &s![t.cof.0, t.cof.1, eu]);
        show(&format!("try {}: sizes H_1 H_0, fill-ins", name), &s![t.po.0, t.po.1, t.fills]);
        assert!(t.fills as i64 == p2.pow((t.cof.0 * t.cof.0) as u32) && eu == 1);
        assert!((logp(t.pb.0, *p2), logp(t.pb.1, *p2)) == t.fib && t.fib == t.cof);
    }
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
rank of f over F_7                              1
vectors in X = F_7^2, in Y = F_7^3              49 343
road 1 cofibre dims H_1 H_0 (ranks)             1 2
road 2 cofibre sizes H_1 H_0 (pushout)          7 49
road 1 fibre dims H_0 H_-1 (ranks)              1 2
road 2 fibre sizes H_0 H_-1 (pullback)          7 49
Euler cofibre: chain 3-2, homology 2-1          1 1
Euler fibre: chain 2-3, homology 1-2            -1 -1
fib(Y -> C) dims H_0 H_-1 (ranks)               2 0
fib(Y -> C) sizes H_0 H_-1 (counted)            49 1
strict pullback |im f| against |X|              7 49
degrees >= 0: |fibre|, |X/ker f| against |Y|    7 7 343
fill-in maps phi: all, allowed, null, classes   2401 343 49 7
fill-in classes, formula 7^(dim ker f)^2        7
try rank 0, f = 0: cofibre dims, Euler          2 3 1
try rank 0, f = 0: sizes H_1 H_0, fill-ins      49 343 2401
try rank 2: cofibre dims, Euler                 0 1 1
try rank 2: sizes H_1 H_0, fill-ins             1 7 1
try p = 2: cofibre dims, Euler                  1 2 1
try p = 2: sizes H_1 H_0, fill-ins              2 4 2
ALL CHECKS PASS
```

### Lean

Lean proves the fibre-cofibre shift in any triangulated category, and the Euler and fill-in counts over any field.

- Take a distinguished triangle $`X \xrightarrow{f} Y \to \mathrm{cofib} f \to \Sigma X`$. Then f also has a fibre: a triangle $`W \to X \xrightarrow{f} Y \to \Sigma W`$.
- Take any such fibre W. Then $`W \simeq \Omega\, \mathrm{cofib} f`$: the fibre is the cofibre shifted down one degree.
- Take a linear map $`f\colon X \to Y`$ of finite-dimensional spaces over a field. Then the cofibre has $`\chi = \dim Y - \dim X = \dim \mathrm{coker}\, f - \dim \ker f`$.
- Take the fibre instead, with differential −f. Then both counts give $`\dim X - \dim Y`$: one shift flips the sign.
- Take the square of Step 5 for any such f. Then fill-ins homotopic to zero are among the allowed ones, and the classes have dimension $`(\dim \ker f)^2`$.
- Lean counts the worked example over $`\mathbb{F}_7`$: 49 and 343 vectors, a kernel of 7 and an image of 7.

The brute-force fill-in counts, the fibre of g and the What breaks cases are left to the Python and Rust checks.

```lean
-- Stable infinity-categories in outline: in the triangulated shadow the fibre of an arrow is its cofibre shifted down one place, and over a field the cofibre and fibre of a linear map have Euler characteristics 1 and -1 times (dim Y - dim X) while the fill-ins of the card's map of triangles form a space of dimension (dim ker f)^2.
import Mathlib.CategoryTheory.Triangulated.Pretriangulated
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
import Mathlib.Data.ZMod.Basic

open CategoryTheory CategoryTheory.Limits CategoryTheory.Pretriangulated

/-- Over a field, a linear map whose kernel contains `ker f` factors through `f`. -/
theorem exists_comp_eq_of_ker_le_ker {K X Y Z : Type*} [Field K] [AddCommGroup X] [Module K X]
    [AddCommGroup Y] [Module K Y] [AddCommGroup Z] [Module K Z]
    (f : X →ₗ[K] Y) (g : X →ₗ[K] Z) (h : LinearMap.ker f ≤ LinearMap.ker g) :
    ∃ h' : Y →ₗ[K] Z, h' ∘ₗ f = g := by
  obtain ⟨G, hG⟩ := LinearMap.exists_extend
    (((LinearMap.ker f).liftQ g h) ∘ₗ f.quotKerEquivRange.symm.toLinearMap)
  refine ⟨G, ?_⟩
  ext x
  have := LinearMap.congr_fun hG ⟨f x, LinearMap.mem_range_self f x⟩
  simp only [LinearMap.comp_apply, Submodule.subtype_apply, LinearEquiv.coe_coe] at this
  rw [LinearMap.comp_apply, this, LinearMap.quotKerEquivRange_symm_apply_image]
  rfl

#print axioms exists_comp_eq_of_ker_le_ker

section Shadow

variable {C : Type*} [Category C] [Preadditive C] [HasZeroObject C] [HasShift C ℤ]
  [∀ n : ℤ, (shiftFunctor C n).Additive] [Pretriangulated C]

/-- The fibre is the cofibre shifted down, read in the triangulated shadow. Let
`X --f--> Y --g--> Z --δ--> X[1]` be a distinguished triangle, so `Z` is the cofibre (cone) of
`f`. Then `f` also has a fibre: a distinguished triangle `W --u--> X --f--> Y --v--> W[1]` with `f`
in the middle. And every such fibre `W` is isomorphic to `Z[-1]`, the cofibre moved down one
degree: `fib f ≃ Ω cofib f`. -/
theorem fibre_iso_shift_cofibre {X Y Z : C} (f : X ⟶ Y) (g : Y ⟶ Z) (δ : Z ⟶ X⟦(1 : ℤ)⟧)
    (hcof : Triangle.mk f g δ ∈ distTriang C) :
    (∃ (W : C) (u : W ⟶ X) (v : Y ⟶ W⟦(1 : ℤ)⟧), Triangle.mk u f v ∈ distTriang C) ∧
    ∀ (W : C) (u : W ⟶ X) (v : Y ⟶ W⟦(1 : ℤ)⟧), Triangle.mk u f v ∈ distTriang C →
      Nonempty (W ≅ Z⟦(-1 : ℤ)⟧) := by
  refine ⟨⟨_, _, _, inv_rot_of_distTriang _ hcof⟩, ?_⟩
  intro W u v hW
  obtain ⟨e, -, -⟩ := exists_iso_of_arrow_iso _ _ (rot_of_distTriang _ hW) hcof (Iso.refl _)
  exact ⟨(shiftShiftNeg W (1 : ℤ)).symm ≪≫
    (shiftFunctor C (-1 : ℤ)).mapIso (Triangle.π₃.mapIso e)⟩

end Shadow

section Field

variable {K X Y : Type*} [Field K] [AddCommGroup X] [Module K X] [AddCommGroup Y] [Module K Y]
  [FiniteDimensional K X] [FiniteDimensional K Y]

/-- Euler characteristics over a field. Let `f : X → Y` be a linear map of finite-dimensional
vector spaces over a field `K`. The cofibre (X in degree 1, Y in degree 0, differential `f`) has
homology `ker f` in degree 1 and `coker f = Y / im f` in degree 0, and its Euler characteristic is
the same before and after homology: `dim Y - dim X = dim coker f - dim ker f`. The fibre
(X in degree 0, Y in degree -1, differential `-f`) has homology `ker (-f)` and `coker (-f)`, and its
Euler characteristic is the negative: `dim X - dim Y = dim ker (-f) - dim coker (-f)`. -/
theorem cofibre_fibre_euler_characteristic (f : X →ₗ[K] Y) :
    ((Module.finrank K Y : ℤ) - Module.finrank K X =
        Module.finrank K (Y ⧸ LinearMap.range f) - Module.finrank K (LinearMap.ker f)) ∧
    ((Module.finrank K X : ℤ) - Module.finrank K Y =
        Module.finrank K (LinearMap.ker (-f)) - Module.finrank K (Y ⧸ LinearMap.range (-f))) := by
  have h1 := Submodule.finrank_quotient_add_finrank (LinearMap.range f)
  have h2 := LinearMap.finrank_range_add_finrank_ker f
  rw [LinearMap.ker_neg, LinearMap.range_neg]
  constructor <;> omega

/-- Fill-ins in the homotopy category. A fill-in `c : cofib f → ΣX` for the card's map of
triangles is a linear map `φ : X → X` in degree 1. It is allowed when `Σf ∘ c` is homotopic to
zero, which means `f ∘ φ = h ∘ f` for some `h : Y → Y`; it is homotopic to zero itself when
`φ = h' ∘ f` for some `h' : Y → X`. Both sets are subspaces of `End X`, the second inside the
first, and the classes of fill-ins (allowed maps modulo null-homotopic ones) form a space of
dimension `(dim ker f)^2`: a fill-in can add any map from `ker f` to itself. -/
theorem fill_in_classes_finrank (f : X →ₗ[K] Y) :
    let allowed : Submodule K (Module.End K X) :=
      Submodule.span K {φ | ∃ h : Module.End K Y, f ∘ₗ φ = h ∘ₗ f}
    let null : Submodule K (Module.End K X) :=
      Submodule.span K {φ | ∃ h' : Y →ₗ[K] X, φ = h' ∘ₗ f}
    null ≤ allowed ∧
      Module.finrank K (allowed ⧸ null.comap allowed.subtype) =
        Module.finrank K (LinearMap.ker f) ^ 2 := by
  intro allowed null
  -- the submodule of endomorphisms preserving `ker f`
  let P : Submodule K (Module.End K X) :=
    { carrier := {φ | ∀ x ∈ LinearMap.ker f, φ x ∈ LinearMap.ker f}
      add_mem' := fun ha hb x hx => Submodule.add_mem _ (ha x hx) (hb x hx)
      zero_mem' := fun x _ => Submodule.zero_mem _
      smul_mem' := fun c φ hφ x hx => Submodule.smul_mem _ c (hφ x hx) }
  have hallowed : allowed = P := by
    apply le_antisymm
    · rw [Submodule.span_le]
      rintro φ ⟨h, hh⟩ x hx
      rw [LinearMap.mem_ker] at hx ⊢
      have := LinearMap.congr_fun hh x
      simp only [LinearMap.comp_apply] at this
      rw [this, hx, map_zero]
    · intro φ hφ
      apply Submodule.subset_span
      obtain ⟨h, hh⟩ := exists_comp_eq_of_ker_le_ker f (f ∘ₗ φ) (fun x hx => by
        simpa using hφ x hx)
      exact ⟨h, hh.symm⟩
  have hnull : ∀ φ : Module.End K X, φ ∈ null ↔ ∀ x ∈ LinearMap.ker f, φ x = 0 := by
    intro φ
    constructor
    · intro hφ
      induction hφ using Submodule.span_induction with
      | mem φ hφ =>
        obtain ⟨h', rfl⟩ := hφ
        intro x hx
        rw [LinearMap.mem_ker] at hx
        simp [hx]
      | zero => intro x _; rfl
      | add a b _ _ ha hb => intro x hx; simp [ha x hx, hb x hx]
      | smul c a _ ha => intro x hx; simp [ha x hx]
    · intro hφ
      apply Submodule.subset_span
      obtain ⟨h, hh⟩ := exists_comp_eq_of_ker_le_ker f φ (fun x hx => hφ x hx)
      exact ⟨h, hh.symm⟩
  have hle : null ≤ allowed := by
    rw [hallowed]
    intro φ hφ x hx
    rw [(hnull φ).1 hφ x hx]
    exact Submodule.zero_mem _
  refine ⟨hle, ?_⟩
  -- restriction to `ker f`
  let ψ : allowed →ₗ[K] Module.End K (LinearMap.ker f) :=
    { toFun := fun φ => (φ : Module.End K X).restrict
        (show ∀ x ∈ LinearMap.ker f, (φ : Module.End K X) x ∈ LinearMap.ker f from by
          exact hallowed.le φ.2)
      map_add' := fun a b => by ext; rfl
      map_smul' := fun c a => by ext; rfl }
  have hker : LinearMap.ker ψ = null.comap allowed.subtype := by
    ext φ
    rw [LinearMap.mem_ker, Submodule.mem_comap, Submodule.subtype_apply, hnull]
    constructor
    · intro h x hx
      have := LinearMap.congr_fun h ⟨x, hx⟩
      exact congrArg Subtype.val this
    · intro h
      ext ⟨x, hx⟩
      exact h x hx
  have hsurj : Function.Surjective ψ := by
    intro e
    obtain ⟨p, hp⟩ := (LinearMap.ker f).subtype.exists_leftInverse_of_injective
      (LinearMap.ker f).ker_subtype
    have hmem : (LinearMap.ker f).subtype ∘ₗ e ∘ₗ p ∈ allowed := by
      apply Submodule.subset_span
      refine ⟨0, ?_⟩
      ext x
      simp
    refine ⟨⟨_, hmem⟩, ?_⟩
    ext x
    simp [ψ, LinearMap.restrict_apply]
    have := LinearMap.congr_fun hp x
    simp at this
    rw [this]
  rw [← hker, (ψ.quotKerEquivOfSurjective hsurj).finrank_eq, Module.finrank_linearMap, sq]

end Field

-- f : F_7^2 → F_7^3, (x, y) ↦ (x+y, 2(x+y), 3(x+y)): X has 49 vectors, Y has 343.
example : Fintype.card (ZMod 7 × ZMod 7) = 49 := by simp [ZMod.card]
example : Fintype.card (ZMod 7 × ZMod 7 × ZMod 7) = 343 := by simp [ZMod.card]

-- The kernel: the 7 pairs with x + y = 0.
example : (Finset.univ.filter (fun p : ZMod 7 × ZMod 7 => p.1 + p.2 = 0)).card = 7 := by decide

-- The image: the 7 multiples of (1, 2, 3); so the cokernel has 343 / 7 = 49 classes.
example : (Finset.univ.image (fun p : ZMod 7 × ZMod 7 =>
    (p.1 + p.2, 2 * (p.1 + p.2), 3 * (p.1 + p.2)))).card = 7 := by decide +kernel
example : 343 / 7 = 49 := by norm_num

-- Euler characteristics: cofibre 3 - 2 = 1 = 2 - 1; fibre 2 - 3 = -1 = 1 - 2.
example : (3 : ℤ) - 2 = 1 ∧ (2 : ℤ) - 1 = 1 := by norm_num
example : (2 : ℤ) - 3 = -1 ∧ (1 : ℤ) - 2 = -1 := by norm_num

-- Fill-ins: 2,401 = 7^4 matrices φ, 343 allowed, 49 null-homotopic, 343 / 49 = 7 = 7^(1^2) classes.
example : 7 ^ 4 = 2401 ∧ 343 / 49 = 7 ∧ 7 ^ (1 ^ 2) = 7 := by norm_num

-- Try changing: rank 0 gives 7^(2^2) = 2,401 classes; rank 2 gives 7^0 = 1; p = 2 gives 2^1 = 2.
example : 7 ^ (2 ^ 2) = 2401 ∧ 7 ^ (0 ^ 2) = 1 ∧ 2 ^ (1 ^ 2) = 2 := by norm_num

#print axioms fibre_iso_shift_cofibre
#print axioms cofibre_fibre_euler_characteristic
#print axioms fill_in_classes_finrank
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'exists_comp_eq_of_ker_le_ker' depends on axioms: [propext, Classical.choice, Quot.sound]
'fibre_iso_shift_cofibre' depends on axioms: [propext, Classical.choice, Quot.sound]
'cofibre_fibre_euler_characteristic' depends on axioms: [propext, Classical.choice, Quot.sound]
'fill_in_classes_finrank' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: if f is the zero map, what are the cofibre's dimensions? Set `F = [[0, 0]] * 3`. The cofibre has dimensions 2 and 3, with sizes 49 and 343. The Euler characteristic stays 1. The fill-ins grow to 2,401 classes.
> - Guess first: with rank 2, does any fill-in freedom remain? Set `F = [[1, 0], [0, 1], [1, 1]]`. The kernel is 0, so the cofibre has dimensions 0 and 1, and the fill-in is unique: 1 class.
> - Guess first: does the field matter? Set `p = 2`. The dimensions stay 1 and 2. The sizes become 2 and 4, and the fill-ins 2.

---

## The usual mistake

> [!warning]
> **Treating a triangulated category as the whole story.** The homotopy category keeps the triangles but forgets the homotopies inside each square. So its cones are unique only up to a non-unique isomorphism, and one square over $`\mathbb{F}_7`$ has 7 fill-ins. Constructions that need a cone of a whole diagram, such as gluing along an open cover, must be done in the stable ∞-category and then passed to the shadow.
>
> Smaller traps:
> - **A kernel is a fibre.** In plain vector spaces the pullback of the cokernel square gives 7 vectors, not 49.
> - **Any setting with fibres and cofibres is stable.** Complexes in degrees 0 and up have both, yet $`X / \ker f`$ has 7 vectors where Y has 343.
> - **Fibre and cofibre are equal.** They differ by one degree, so their Euler characteristics are −1 and 1.

---

## Where you meet it in real life

- **Stable homotopy theory.** Spectra, the objects behind cohomology theories such as K-theory, are the main example of a stable ∞-category. Their triangles are the cofibre sequences of spaces, made stable.
- **Algebraic geometry.** The derived category of a variety cannot be glued from an open cover by triangulated means alone. Its stable ∞-category can, by the descent of [Descent and stacks](06-descent-and-stacks.md).
- **Algebraic K-theory.** The K-theory of a ring is built from the stable ∞-category of perfect complexes over it. The triangulated shadow is not enough: two settings with the same triangulated category can have different higher K-groups.
- **Higher algebra.** Ring objects that commute "up to coherent homotopy" live in stable ∞-categories, described by [Operads](../08-Categories%20in%20Depth/07-operads.md).

> **Say it back**
> A stable ∞-category has a zero object, fibres and cofibres, and pushout squares that are exactly its pullback squares. Pasting two squares shows that the cofibre is the fibre moved up one degree. Over $`\mathbb{F}_7`$, a rank 1 map from dimension 2 to dimension 3 has cofibre homology 1 and 2 in degrees 1 and 0, and its fibre has the same groups one degree lower, with Euler characteristics 1 and −1. The homotopy category is triangulated, but it forgets homotopies, so one square there has 7 fill-ins.

---

## What this builds on

- [Quasi-categories](11-quasi-categories.md): the ∞-categories this card restricts, where composites are unique up to a contractible choice.
- [Homotopy pushouts](10-homotopy-colimits-and-quillen-adjunctions.md): the gluing squares that define cofibres, computed after swapping one arrow for a nice one.
- [Triangulated categories](../../22-Algebraic%20geometry/10-Derived%20Functors%20and%20Derived%20Categories/10-triangulated-categories.md): the axioms TR1 to TR4, and the non-unique fill-ins this card explains.
- [Derived categories](../../22-Algebraic%20geometry/10-Derived%20Functors%20and%20Derived%20Categories/09-derived-categories.md): chain complexes with quasi-isomorphisms inverted, the homotopy category of the model used here.

## Where this goes next

- Spectra (planned, on wing 17's Homotopy Theory in Depth shelf): the main stable ∞-category, built from spaces by inverting suspension.

The question this card leaves open: which stable ∞-categories are the ∞-categories of modules over a ring, and how much of a stable ∞-category does its triangulated shadow determine?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Lurie, Jacob. *Higher Algebra*. Published on the author's website, version of 18 September 2017. [HA.pdf](https://www.math.ias.edu/~lurie/papers/HA.pdf). Chapter 1: Definition 1.1.1.9, Remark 1.1.1.7, Theorem 1.1.2.14, Proposition 1.1.3.4 and Proposition 1.3.5.9, as cited above.
- Lurie, Jacob. *Higher Topos Theory*. Annals of Mathematics Studies 170, Princeton University Press, 2009. [doi:10.1515/9781400830558](https://doi.org/10.1515/9781400830558). Colimits unique up to a contractible choice, and the pasting lemma for pushout squares.
- Groth, Moritz. "A short course on ∞-categories." In *Handbook of Homotopy Theory*, CRC Press, 2020. [doi:10.1201/9781351251624-14](https://doi.org/10.1201/9781351251624-14). A short route from quasi-categories to stable ∞-categories and their triangulated homotopy categories.
- Joyal, André. "Quasi-categories and Kan complexes." *Journal of Pure and Applied Algebra* 175 (2002): 207–222. [doi:10.1016/S0022-4049(02)00135-4](https://doi.org/10.1016/S0022-4049(02)00135-4). The quasi-category model of ∞-categories used on this shelf.
- Neeman, Amnon. *Triangulated Categories*. Annals of Mathematics Studies 148, Princeton University Press, 2001. [doi:10.1515/9781400837212](https://doi.org/10.1515/9781400837212). The axioms TR1 to TR4 and the non-uniqueness of cones.

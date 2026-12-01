# Simplicial sets: shapes built from ordered triangles, and the nerve that turns a category into one

[Syllabus](../../../SYLLABUS.md) → [Computability and complexity](../README.md) → [Toposes and Higher Categories](../README.md#s09) → Simplicial sets

---

## General Overview

A railway line runs east through three stops: Leeds (stop 0), York (stop 1) and Hull (stop 2). Trains never run west. A train's log lists the stops where it was seen, in time order, and a train may be seen twice at the same stop while it waits. The log 0, 1, 1, 2 reads "Leeds, York, York again, Hull".

Count the logs. With two sightings there are 6: three runs (0 to 1, 1 to 2, 0 to 2) and three waits. With three sightings there are 10, and only one, the log 0, 1, 2, visits three different stops.

Those logs are the pieces of a **simplicial set**: points, arrows, triangles and higher pieces, each named by an ordered list of corners in which a corner may repeat. A piece whose list repeats a corner is **degenerate**: a triangle squashed flat onto an edge or a point. Keeping the squashed pieces looks wasteful, but it is what makes maps, products and the link to categories work.

The stops with "can be reached going east" form a small category: one arrow from a to b whenever a ≤ b. Its **nerve** is exactly the set of logs above. Any category has a nerve: its pieces are strings of arrows that follow on from each other.

A light switch gives a second example. It has two actions, "leave" and "flip", and flipping twice is the same as leaving: this is the two-element group. Its nerve has 2 strings of one action and 4 of two. In every length just one string is not squashed: flip after flip after flip.

**A simplicial set is a stack of sets of ordered pieces, with rules for dropping a corner and for repeating one; the nerve turns any category into one and loses nothing, because the functors between two categories are exactly the maps between their nerves.**

**What kind of fact this is:** simplicial set, degenerate simplex and nerve are definitions. Two theorems follow. The nerve loses nothing: proved on this card in Why it works. Every piece is a squashed copy of exactly one unsquashed piece (the Eilenberg–Zilber lemma): stated with its key step, and proved in the Kerodon source below. The code checks both on the examples.

### The picture: the nerve of the railway line

```mermaid
flowchart LR
    L["0<br/>Leeds"] -->|"run 0 → 1"| Y["1<br/>York"]
    Y -->|"run 1 → 2"| H["2<br/>Hull"]
    L -->|"run 0 → 2, the composite"| H
```

Schematic. The three stops and three runs are the unsquashed pieces of dimensions 0 and 1. The triangle they enclose is the one unsquashed piece of dimension 2, the log 0, 1, 2. The squashed pieces are not drawn: a wait at Leeds is an arrow squashed onto the point 0.

---

## The formula

Notation first, in words.

- $`[n]`$ is the list $`0 < 1 < \dots < n`$, read as a category with one arrow from $`a`$ to $`b`$ whenever $`a \le b`$. The railway line is $`[2]`$.
- $`\Delta`$ (capital delta) is the category whose objects are $`[0], [1], [2], \dots`$ and whose arrows $`\theta: [m] \to [n]`$ are the maps that never go down: $`a \le b`$ gives $`\theta(a) \le \theta(b)`$. Such maps are called **weakly increasing**.
- $`\mathrm{Set}`$ is the category of sets and functions, and $`\Delta^{op}`$ is $`\Delta`$ with every arrow reversed, as on [Commutative diagrams](../07-Category%20Theory%20in%20Outline/02-commutative-diagrams-and-duality.md).

On [Presheaf categories](01-presheaf-toposes-and-the-subobject-classifier.md), a directed graph is a presheaf on a category with two objects: a set of vertices, a set of edges, and two ways to get from an edge to a vertex. A simplicial set is the same idea with $`\Delta`$ in place of that two-object category:

```math
X : \Delta^{op} \to \mathrm{Set}, \qquad X_n = X([n])
```

**Read it aloud:** a simplicial set hands each $`[n]`$ a set $`X_n`$ of **n-simplices** (pieces with $`n + 1`$ ordered corners), and each weakly increasing map $`[m] \to [n]`$ a rule that turns an n-simplex into an m-simplex.

Two families of operations are enough (Step 1 shows why), for $`0 \le i \le n`$:

```math
d_i : X_n \to X_{n-1} \ \text{(leave out corner } i\text{)}, \qquad s_i : X_n \to X_{n+1} \ \text{(repeat corner } i\text{)}
```

**Read it aloud:** the face $`d_i`$ drops corner $`i`$; the degeneracy $`s_i`$ repeats corner $`i`$. On the railway, $`d_1`$ sends the log 0, 1, 2 to 0, 2, and $`s_0`$ sends the run 0, 1 to the log 0, 0, 1.

A simplex is **degenerate** when it is $`s_i`$ of some simplex, and **nondegenerate** otherwise. A **simplicial map** $`h: X \to Y`$ is a function from $`X_n`$ to $`Y_n`$ in each dimension that commutes with every $`d_i`$ and every $`s_i`$.

The **nerve** $`N(\mathcal{C})`$ of a category $`\mathcal{C}`$ has as n-simplices the strings of $`n`$ arrows in a row:

```math
N(\mathcal{C})_n = \{\, c_0 \xrightarrow{f_1} c_1 \xrightarrow{f_2} \cdots \xrightarrow{f_n} c_n \,\}
```

**Read it aloud:** an n-simplex of the nerve is $`n`$ arrows, each starting where the one before it ended; a 0-simplex is a single object.

The faces and degeneracies of a nerve are:

```math
d_0 \text{ drops } f_1, \qquad d_n \text{ drops } f_n, \qquad d_i \text{ replaces } f_i, f_{i+1} \text{ by } f_{i+1} \circ f_i \ (0 < i < n), \qquad s_i \text{ inserts } \mathrm{id}_{c_i} \text{ after } f_i
```

**Read it aloud:** leaving out an end object drops the end arrow; leaving out a middle object composes the two arrows through it; repeating object $`i`$ inserts its do-nothing arrow.

The main theorem says the nerve loses nothing:

```math
\{\text{functors } \mathcal{C} \to \mathcal{D}\} \;\longleftrightarrow\; \{\text{simplicial maps } N(\mathcal{C}) \to N(\mathcal{D})\}
```

**Read it aloud:** sending a functor to the map that applies it arrow by arrow is a one-to-one match between functors and simplicial maps.

The counting rule behind the degenerate simplices, with $`X_m^{nd}`$ the nondegenerate m-simplices:

```math
\lvert X_n \rvert = \sum_{m=0}^{n} \binom{n}{m} \lvert X_m^{nd} \rvert
```

**Read it aloud:** every n-simplex is one nondegenerate m-simplex squashed up to dimension $`n`$, in one of $`\binom{n}{m}`$ ways. On the railway, $`\lvert N([2])_2 \rvert = 1 \times 3 + 2 \times 3 + 1 \times 1 = 10`$.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`[n]`$; $`n`$, $`m`$ | the list 0 < 1 < … < n, as a category; dimensions | $`[2]`$: Leeds, York, Hull | more simplices in every dimension |
| $`\Delta`$, $`\Delta^{op}`$, $`\mathrm{Set}`$ | all the $`[n]`$ with the weakly increasing maps; the same with arrows reversed; sets and functions | — | — |
| $`\theta`$, $`\phi`$, $`\psi`$, $`\sigma`$; $`\theta^{*}`$ | weakly increasing maps between lists; pulling a simplex back along $`\theta`$ | $`\theta`$ sends 0, 1, 2 to 0, 0, 2 | — |
| $`X`$, $`Y`$; $`X_n`$, $`\lvert X_n \rvert`$ | simplicial sets; the n-simplices of $`X`$, and how many | $`N([2])_2`$: 10 logs | — |
| $`x`$, $`y`$, $`z`$ | single simplices | the log 0, 1, 2 | — |
| $`d_i`$; $`i`$, $`j`$, $`k`$ | face: leave out corner $`i`$; corner positions, counted from 0 | $`d_1`$ of 0, 1, 2 is 0, 2 | — |
| $`s_i`$ | degeneracy: repeat corner $`i`$ | $`s_0`$ of 0, 1 is 0, 0, 1 | — |
| $`X_n^{nd}`$ | the nondegenerate n-simplices | 3, 3, 1 in dimensions 0, 1, 2 | — |
| $`\mathcal{C}`$, $`\mathcal{D}`$, $`N(\mathcal{C})`$; $`F`$, $`h`$ | categories; the nerve of $`\mathcal{C}`$; a functor; a simplicial map | $`[2]`$ and $`C_2`$; 4 functors $`[2] \to C_2`$ | more objects or arrows, more simplices |
| $`c_i`$, $`a`$, $`b`$; $`f_i`$, $`g_i`$; $`\mathrm{id}_c`$ | objects; arrows of a string; the do-nothing arrow on $`c`$ | 0 → 1 → 2 | — |
| $`C_2`$, $`e`$, $`g`$ | the two-element group as a one-object category: leave, flip | $`g \circ g = e`$ | a bigger group: more strings in every dimension |
| $`\Delta[n]`$; $`\binom{n}{m}`$ | the standard n-simplex, the nerve of $`[n]`$; n choose m | $`\Delta[1]`$, the run 0 → 1; $`\binom{2}{1} = 2`$ | — |

### When it holds

- **Corners may repeat.** Keep only strictly increasing lists, as [Simplicial complexes and chains](../../17-Topology/05-Homology/01-simplicial-complexes-and-chains.md) does, and the $`s_i`$ have nowhere to land. Products then fail: the square $`\Delta[1] \times \Delta[1]`$ gets its two triangles only from pairs of squashed triangles.
- **The operations obey the simplicial identities.** In a nerve the middle face must compose. Let it drop an arrow instead and 17 of the 393 identity tests on the nerve of $`C_2`$ fail, up to dimension 3.
- **A map respects every level.** Checking faces and degeneracies on points and arrows alone allows 8 maps from $`N([2])`$ to $`N(C_2)`$. Only 4 are functors: the 2-simplices are what force composites to go to composites.
- **Not every simplicial set is a nerve.** In a nerve, two arrows in a row sit in exactly one triangle, whose third side is their composite. A simplicial set with this unique filling in every dimension is a nerve (Kerodon, Proposition 1.3.4.1; stated, not proved here). [Quasi-categories](11-quasi-categories.md) drop "unique".

---

## Why it works

### Step 0: name a piece by a list that never goes down

[Simplicial complexes and chains](../../17-Topology/05-Homology/01-simplicial-complexes-and-chains.md) names a simplex by its vertices in increasing order, and its one operation leaves a vertex out. Allowing repeats adds a second operation: repeat a corner.

Both operations are special cases of one move. Take an n-simplex with corners $`x_0, \dots, x_n`$ and a weakly increasing $`\theta: [m] \to [n]`$. The new m-simplex has corner $`j`$ equal to old corner $`\theta(j)`$. With $`\theta`$ sending 0, 1, 2 to 0, 0, 2, the log 0, 1, 2 becomes 0, 0, 2.

Doing this along $`\theta`$, then along $`\phi: [k] \to [m]`$, is doing it once along $`\theta \circ \phi`$. The order flips, so a simplicial set is a functor on $`\Delta^{op}`$.

### Step 1: two kinds of map build all of Δ

Every weakly increasing map is a chain of two simple kinds.

1. **Skip i**: the map $`[n-1] \to [n]`$ that misses the value $`i`$. Along it, a simplex loses corner $`i`$: that is $`d_i`$.
2. **Hit i twice**: the map $`[n+1] \to [n]`$ that sends both $`i`$ and $`i + 1`$ to $`i`$. Along it, a simplex repeats corner $`i`$: that is $`s_i`$.

The reason: any weakly increasing map first merges neighbouring values, one pair at a time, onto its image, then includes the image, adding missed values one at a time. So a simplicial set is the same as sets $`X_n`$ with faces and degeneracies, obeying the equations those simple maps obey among themselves: the **simplicial identities**.

<details>
<summary>The five simplicial identities</summary>

Each identity says that two routes through the simple maps of Step 1 give the same weakly increasing map, so the operations they induce must agree too.

$`\displaystyle d_i d_j = d_{j-1} d_i \quad (i < j)`$

$`\displaystyle s_i s_j = s_{j+1} s_i \quad (i \le j)`$

$`\displaystyle d_i s_j = s_{j-1} d_i \quad (i < j)`$

$`\displaystyle d_j s_j = d_{j+1} s_j = \text{the identity}`$

$`\displaystyle d_i s_j = s_j d_{i-1} \quad (i > j + 1)`$

The first reads: leave out corner $`j`$, then corner $`i`$ below it, and the same two corners are gone as when $`i`$ goes first, once the later position is renumbered. The fourth reads: repeat corner $`j`$, then leave out either copy, and the simplex is back as it was.

</details>

### Step 2: the nerve is a simplicial set

A string of $`n`$ arrows in $`\mathcal{C}`$ is the same thing as a functor $`[n] \to \mathcal{C}`$. The string says where each object $`0, \dots, n`$ goes, and where each step $`i - 1 \to i`$ goes. Every longer arrow $`a \to b`$ of $`[n]`$ is a chain of steps, so its image is forced: the composite.

Pulling a simplex back along $`\theta`$ is then composing the functor with $`\theta`$. Composition is associative, so the rule of Step 0 holds and the simplicial identities hold with it. This is the Yoneda picture from [Natural transformations and Yoneda](../07-Category%20Theory%20in%20Outline/03-natural-transformations-and-yoneda.md): $`N(\mathcal{C})_n`$ is the set of functors $`[n] \to \mathcal{C}`$.

It also explains the middle face. Leave out object $`i`$ of $`c_{i-1} \to c_i \to c_{i+1}`$ and the shorter string needs an arrow $`c_{i-1} \to c_{i+1}`$: the composite.

The code tests all five identities on every simplex up to dimension 3: 813 tests on $`N([2])`$ and 393 on $`N(C_2)`$, with no failure.

### Step 3: degenerate simplices, and the count they obey

If $`x = s_i y`$, then $`d_i x = d_i s_i y = y`$, by the fourth identity. So a simplex $`x`$ is degenerate exactly when $`s_i d_i x = x`$ for some $`i`$: a test the code runs on every simplex. In a nerve the test says the string contains a do-nothing arrow.

**The railway line.** The n-simplices of $`N([2])`$ are the weakly increasing lists of length $`n + 1`$ from 0, 1, 2. [Stars and bars](../../04-Combinatorics%20and%20graphs/02-Repeats%2C%20Groups%20and%20Double%20Counting/02-stars-and-bars.md) counts them as $`\binom{n+3}{2}`$: 3, 6, 10, 15, 21 in dimensions 0 to 4. The nondegenerate ones are the strictly increasing lists, $`\binom{3}{n+1}`$ of them: 3, 3, 1, 0, 0.

```
N([2]), every simplex                 N([2]), nondegenerate only
dim 0  ███                     3      dim 0  ███   3
dim 1  ██████                  6      dim 1  ███   3
dim 2  ██████████             10      dim 2  █     1
dim 3  ███████████████        15      dim 3        0
dim 4  █████████████████████  21      dim 4        0
```

The left column grows without end; the right stops at the one solid triangle.

**The switch.** The n-simplices of $`N(C_2)`$ are the strings of $`n`$ actions, each $`e`$ (leave) or $`g`$ (flip): $`2^n`$ of them. A string is degenerate when it contains an $`e`$. So in each dimension exactly one simplex is nondegenerate: $`g, g, \dots, g`$. The string $`g, g`$ is not squashed, even though the two flips cancel: the nerve records each arrow, not their total.

**The Eilenberg–Zilber lemma.** Every n-simplex $`x`$ is $`\theta^{*} y`$ for exactly one nondegenerate m-simplex $`y`$ and exactly one weakly increasing map $`\theta: [n] \to [m]`$ onto $`[m]`$. Here $`\theta^{*}`$ means "pull back along $`\theta`$".

Such an onto map is fixed by which of the $`n`$ steps $`0 \to 1, \dots, n - 1 \to n`$ go up. Exactly $`m`$ must go up, so there are $`\binom{n}{m}`$ of them. That gives the counting formula. The code rebuilds 3, 6, 10, 15, 21 and 1, 2, 4, 8, 16 from the nondegenerate counts alone.

<details>
<summary>Detailed proof: why the squashed form is unique</summary>

Existence: if $`x`$ is degenerate, write $`x = s_i x'`$ and repeat on $`x'`$. The dimension drops each time, so this stops at a nondegenerate $`y`$, and the chain of $`s_i`$ is one onto map $`\theta`$.

Uniqueness, key step: suppose $`x = \theta^{*} y = \psi^{*} z`$ with $`y`$, $`z`$ nondegenerate and $`\theta`$, $`\psi`$ onto. An onto weakly increasing map has a one-sided inverse $`\sigma`$ with $`\theta \circ \sigma = \mathrm{id}`$: pick, for each value, the first place that reaches it. Then

$`\displaystyle y = \sigma^{*} \theta^{*} y = \sigma^{*} \psi^{*} z = (\psi \circ \sigma)^{*} z`$

so $`y`$ is pulled back from $`z`$. Since $`y`$ is nondegenerate, $`\psi \circ \sigma`$ cannot merge two values, so the dimension of $`y`$ is at most that of $`z`$. The same argument the other way makes the dimensions equal.

A weakly increasing map from a list to itself that merges nothing is the identity, so $`\psi \circ \sigma`$ is the identity and $`y = z`$.

This holds for every one-sided inverse $`\sigma`$, so $`\psi`$ sends every place that $`\theta`$ sends to a value to that same value: $`\psi = \theta`$. The full bookkeeping is in Kerodon, Proposition 1.1.3.8.

</details>

### Step 4: products are taken level by level

The product $`X \times Y`$ has as n-simplices the pairs $`(x, y)`$ with $`x`$ in $`X_n`$ and $`y`$ in $`Y_n`$, with faces and degeneracies applied to both at once. A pair is degenerate only when both parts repeat a corner at the same position.

The square $`\Delta[1] \times \Delta[1]`$ has 4, 9 and 16 simplices in dimensions 0, 1, 2. Of these, 4, 5 and 2 are nondegenerate: four corners, four sides and a diagonal, and two triangles. The triangles are 001 x 011 and 011 x 001. Each part is a squashed triangle of $`\Delta[1]`$, but they repeat at different positions, so the pair is not squashed.

The nerve of the product order on pairs gives 4, 9, 16 and 4, 5, 2 again: the nerve keeps products. A simplicial complex has no such product; its square must be cut into triangles by hand.

### Step 5: the nerve loses nothing

Take any simplicial map $`h: N(\mathcal{C}) \to N(\mathcal{D})`$. Read a functor $`F`$ off it in four moves.

1. **Objects.** The 0-simplices are objects, so $`h`$ sends objects to objects.
2. **Arrows.** The 1-simplices are arrows, so $`h`$ sends arrows to arrows; call both parts $`F`$. It commutes with $`d_0`$ and $`d_1`$, so an arrow $`a \to b`$ goes to an arrow $`F(a) \to F(b)`$.
3. **Do-nothing arrows.** It commutes with $`s_0`$, so $`\mathrm{id}_a`$ goes to $`\mathrm{id}_{F(a)}`$.
4. **Composites.** The 2-simplex $`(f_1, f_2)`$ has faces $`f_2`$, $`f_2 \circ f_1`$ and $`f_1`$. Its image is a 2-simplex $`(g_1, g_2)`$ of $`N(\mathcal{D})`$, whose middle face is $`g_2 \circ g_1`$. Commuting with $`d_1`$ gives $`F(f_2 \circ f_1) = F(f_2) \circ F(f_1)`$.

So $`F`$ is a functor. In the other direction, a functor gives a simplicial map by applying it to each arrow of a string. The two constructions undo each other, because an n-simplex of a nerve is fixed by its $`n`$ arrows, and each arrow is a face of the simplex.

<details>
<summary>Detailed proof: the map is fixed by its points and arrows</summary>

Let $`h`$ and $`h'`$ be simplicial maps that agree on 0-simplices and 1-simplices. Take an n-simplex $`x = (f_1, \dots, f_n)`$ with $`n \ge 2`$. Its arrow $`f_k`$ is the 1-simplex reached by leaving out every corner except $`k - 1`$ and $`k`$: a chain of faces.

Faces commute with both maps, so the $`k`$-th arrow of $`h(x)`$ is $`h(f_k)`$ and the $`k`$-th arrow of $`h'(x)`$ is $`h'(f_k)`$, which are equal. A simplex of $`N(\mathcal{D})`$ is its list of arrows, so $`h(x) = h'(x)`$.

So a simplicial map is fixed by $`F`$, and the map built from $`F`$ arrow by arrow is one simplicial map with that $`F`$. The match is one to one.

</details>

The code counts both sides. For $`[2] \to C_2`$, simplicial maps through dimensions 1, 2, 3 number 8, 4, 4: dimension 2 cuts the 8 down to the 4 functors, and dimension 3 removes nothing. By Step 2, functors out of $`[2]`$ are also the 2-simplices of the target's nerve: 10 for $`[2]`$, 4 for $`C_2`$.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| 2-simplices of $`N([2])`$ | weakly increasing lists of 3 from 0, 1, 2: $`\binom{5}{2}`$ | 10 |
| the nondegenerate one | strictly increasing: $`\binom{3}{3}`$ | 1, the log 0, 1, 2 |
| rebuilt from 3, 3, 1 | $`1 \times 3 + 2 \times 3 + 1 \times 1`$ | 10 |
| 2-simplices of $`N(C_2)`$ | two actions, each $`e`$ or $`g`$: $`2^2`$ | 4 |
| rebuilt from 1, 1, 1 | $`1 + 2 + 1`$ | 4 |
| functors $`[2] \to C_2`$ | choose the images of 0 → 1 and 1 → 2; 0 → 2 is forced | 4 |
| simplicial maps through dimension 1 | three non-identity arrows, each to $`e`$ or $`g`$: $`2^3`$ | 8 |
| simplicial maps through dimension 2 | 0 → 2 must go to the composite | **4** |

The 4 maps between the nerves are the 4 functors: the nerve has kept every functor and invented none.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Only strictly increasing lists kept | 1 two-simplex in $`N([2])`$, not 10 | The squashed logs are real simplices; the counting rule needs them |
| $`(g, g)`$ called degenerate, since it "repeats" | rebuilt count 3, not 4 | Degenerate means a do-nothing arrow, not a repeated arrow |
| Middle face drops an arrow instead of composing | 17 of 393 identity tests fail | The faces no longer fit together |
| Maps checked through dimension 1 only | 8 maps $`[2] \to C_2`$, not 4 | Composites are carried by 2-simplices |

The code prints all four.

---

## Code, from first principles, and it actually runs

Nothing is imported. A category is a table; a simplicial set is a list of nerves, two for a product. The counts take three roads: listing, the closed forms $`\binom{n+3}{2}`$, $`\binom{3}{n+1}`$ and $`2^n`$, and the Eilenberg–Zilber rebuild. Degeneracy is tested by $`s_i d_i x = x`$ and by spotting a do-nothing arrow. The theorem takes three roads: simplicial maps built dimension by dimension, functors found by testing every object and arrow map, and the 2-simplices of the target's nerve. The five identities are tested on every simplex up to dimension 3.

### Python

```python
# Simplicial sets and nerves -- the check behind the card.  Nothing is imported.
# A category is a table: objects 0..n-1, arrows as (source, target), composites
# and identities.  An n-simplex of its nerve is a start object and n arrows in
# a row.  A simplicial set here is a list of nerves; with two, it is their
# product.  Counts, the simplicial identities and maps are all tested.

def lists(ls):                  # every tuple with one entry from each list
    out = [()]
    for l in ls:
        out = [t + (c,) for t in out for c in l]
    return out

def poset(elems, leq):          # one arrow a -> b whenever a <= b
    arr = [(a, b) for a in range(len(elems)) for b in range(len(elems)) if leq(elems[a], elems[b])]
    comp = {(g, f): arr.index((arr[f][0], arr[g][1])) for f in range(len(arr))
            for g in range(len(arr)) if arr[f][1] == arr[g][0]}
    return dict(n=len(elems), arr=arr, comp=comp, id=[arr.index((c, c)) for c in range(len(elems))])

P = poset([0, 1, 2], lambda a, b: a <= b)
Z2 = dict(n=1, arr=[(0, 0), (0, 0)], comp={(g, f): g ^ f for f in (0, 1) for g in (0, 1)}, id=[0])
SQ = poset([(a, b) for a in (0, 1) for b in (0, 1)], lambda u, v: u[0] <= v[0] and u[1] <= v[1])

def simp1(C, n):                # strings of n arrows in a row
    out = [(c, ()) for c in range(C["n"])]
    for _ in range(n):
        out = [(c, fs + (f,)) for c, fs in out for f in range(len(C["arr"]))
               if C["arr"][f][0] == (C["arr"][fs[-1]][1] if fs else c)]
    return out

def face1(C, drop, i, x):       # d_i: drop an end, or compose at object i
    c, fs = x
    if i == 0:
        return (C["arr"][fs[0]][1], fs[1:])
    if i == len(fs):
        return (c, fs[:-1])
    mid = fs[i] if drop else C["comp"][(fs[i], fs[i - 1])]
    return (c, fs[:i - 1] + (mid,) + fs[i + 1:])

def degen1(C, i, x):            # s_i: put an identity at object i
    c, fs = x
    return (c, fs[:i] + (C["id"][C["arr"][fs[i - 1]][1] if i else c],) + fs[i:])

simp = lambda X, n: lists([simp1(C, n) for C, _ in X])
d = lambda X, i, x: tuple(face1(C, dr, i, y) for (C, dr), y in zip(X, x))
s = lambda X, i, x: tuple(degen1(C, i, y) for (C, _), y in zip(X, x))
nerve = lambda C, drop=False: [(C, drop)]

def nondeg(X, n):               # x = s_i y forces y = d_i x, so test s_i d_i x = x
    return [x for x in simp(X, n) if all(s(X, i, d(X, i, x)) != x for i in range(n))]

def choose(n, k):
    out = 1
    for j in range(k):
        out = out * (n - j) // (j + 1)
    return out

def identity_failures(X, top=3):  # all five simplicial identities, every simplex up to dim top
    tests = []
    for n in range(top + 1):
        for x in simp(X, n):
            for j in range(n + 1):
                y = s(X, j, x)
                for i in range(j):
                    tests.append(d(X, i, y) == s(X, j - 1, d(X, i, x)))
                tests += [d(X, j, y) == x, d(X, j + 1, y) == x]
                for i in range(j + 2, n + 2):
                    tests.append(d(X, i, y) == s(X, j, d(X, i - 1, x)))
                for i in range(j + 1):
                    tests.append(s(X, i, y) == s(X, j + 1, s(X, i, x)))
                for i in range(j if n >= 2 else 0):
                    tests.append(d(X, i, d(X, j, x)) == d(X, j - 1, d(X, i, x)))
    return tests.count(False), len(tests)

def simplicial_maps(X, Y, top):   # road one: maps on simplices up to dim top, level by level
    maps = [dict(zip(simp(X, 0), ys)) for ys in lists([simp(Y, 0)] * len(simp(X, 0)))]
    for n in range(1, top + 1):
        grown = []
        for f in maps:
            options = []
            for x in simp(X, n):
                faces = [f[d(X, i, x)] for i in range(n + 1)]
                forced = [s(Y, i, f[d(X, i, x)]) for i in range(n) if s(X, i, d(X, i, x)) == x]
                options.append([y for y in simp(Y, n) if [d(Y, i, y) for i in range(n + 1)] == faces
                                and all(y == z for z in forced)])
            grown += [{**f, **dict(zip(simp(X, n), ys))} for ys in lists(options)]
        maps = grown
    return len(maps)

def functors(C, D):             # road two: every object map and arrow map, both laws tested
    count = 0
    for ob in lists([range(D["n"])] * C["n"]):
        opts = [[g for g in range(len(D["arr"])) if D["arr"][g] == (ob[a], ob[b])] for a, b in C["arr"]]
        for A in lists(opts):
            count += all(A[C["id"][c]] == D["id"][ob[c]] for c in range(C["n"])) and \
                all(A[h] == D["comp"][(A[g], A[f])] for (g, f), h in C["comp"].items())
    return count

NP, NZ, dims = nerve(P), nerve(Z2), range(5)
allP, ndP = [len(simp(NP, n)) for n in dims], [len(nondeg(NP, n)) for n in dims]
allZ, ndZ = [len(simp(NZ, n)) for n in dims], [len(nondeg(NZ, n)) for n in dims]
word = lambda C, y: str(y[0]) + "".join(str(C["arr"][f][1]) for f in y[1])
print("nerve of 0 < 1 < 2, 2-simplices:", " ".join(word(P, x[0]) + "*" * (x in nondeg(NP, 2)) for x in simp(NP, 2)))
print(f"  all simplices, dims 0-4: {allP}; by C(n+3, 2): {[choose(n + 3, 2) for n in dims]}")
print(f"  nondegenerate:           {ndP}; by C(3, n+1): {[choose(3, n + 1) for n in dims]}")
ezP = [sum(choose(n, m) * ndP[m] for m in range(n + 1)) for n in dims]
print(f"  rebuilt from nondegenerate ones, sum of C(n, m) x nd_m: {ezP}")
has_id = lambda x: any(f in P["id"] for f in x[0][1])
same = all((x in nondeg(NP, n)) != has_id(x) for n in dims for x in simp(NP, n))
print(f"  degenerate exactly when some arrow is an identity: {'yes' if same else 'no'}")
print(f"nerve of the two-element group: all {allZ}, nondegenerate {ndZ}")
ezZ = [sum(choose(n, m) * ndZ[m] for m in range(n + 1)) for n in dims]
print(f"  rebuilt from nondegenerate ones: {ezZ}; 2^n: {[2 ** n for n in dims]}")
rep = lambda fs: 0 in fs or any(fs[k] == fs[k + 1] for k in range(len(fs) - 1))
wrongZ = [sum(1 for x in simp(NZ, n) if not rep(x[0][1])) for n in range(3)]
print(f"mistake, (g, g) called degenerate: nondegenerate {wrongZ}, rebuilt 2-simplices "
      f"{sum(choose(2, m) * wrongZ[m] for m in range(3))}, not {allZ[2]}")
print(f"mistake, only strictly increasing lists: {ndP[2]} two-simplex, not {allP[2]}")
fails = []
for name, X in (("0 < 1 < 2", NP), ("the group", NZ), ("the group, inner face drops", nerve(Z2, True))):
    fails.append(identity_failures(X))
    print(f"simplicial identities, nerve of {name}: {fails[-1][1]} tested up to dim 3, {fails[-1][0]} fail")
ONE = poset([0, 1], lambda a, b: a <= b)
N1 = nerve(ONE)
cnt = [[len(simp(X, n)) for n in range(3)] for X in (N1 + N1, nerve(SQ))]
ndp = [[len(nondeg(X, n)) for n in range(3)] for X in (N1 + N1, nerve(SQ))]
print(f"square: N[1] x N[1] all {cnt[0]}, nondegenerate {ndp[0]}; nerve of the product order {cnt[1]}, {ndp[1]}")
print("  its two triangles:", ", ".join(" x ".join(word(ONE, y) for y in x) for x in nondeg(N1 + N1, 2)))
print("maps C -> D  | functors | simplicial maps through dim 1, 2, 3 | 2-simplices of N(D)")
for cn, C in (("0<1<2", P), ("group", Z2)):
    for dn, D in (("0<1<2", P), ("group", Z2)):
        fun, thr = functors(C, D), [simplicial_maps(nerve(C), nerve(D), t) for t in (1, 2, 3)]
        extra = len(simp(nerve(D), 2)) if C is P else "-"
        print(f"  {cn} -> {dn} | {fun:2} | {thr[0]:2} {thr[1]:2} {thr[2]:2} | {extra}")
        assert fun == thr[1] == thr[2]                       # the nerve loses nothing
        assert C is not P or fun == len(simp(nerve(D), 2))   # functors out of 0<1<2 are 2-simplices
assert allP == [choose(n + 3, 2) for n in dims] and ndP == [choose(3, n + 1) for n in dims]
assert ezP == allP and ezZ == allZ == [2 ** n for n in dims] and ndZ == [1] * 5 and same
assert fails[0][0] == fails[1][0] == 0 < fails[2][0]
assert cnt[0] == cnt[1] and ndp[0] == ndp[1] == [4, 5, 2]
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
nerve of 0 < 1 < 2, 2-simplices: 000 001 002 011 012* 022 111 112 122 222
  all simplices, dims 0-4: [3, 6, 10, 15, 21]; by C(n+3, 2): [3, 6, 10, 15, 21]
  nondegenerate:           [3, 3, 1, 0, 0]; by C(3, n+1): [3, 3, 1, 0, 0]
  rebuilt from nondegenerate ones, sum of C(n, m) x nd_m: [3, 6, 10, 15, 21]
  degenerate exactly when some arrow is an identity: yes
nerve of the two-element group: all [1, 2, 4, 8, 16], nondegenerate [1, 1, 1, 1, 1]
  rebuilt from nondegenerate ones: [1, 2, 4, 8, 16]; 2^n: [1, 2, 4, 8, 16]
mistake, (g, g) called degenerate: nondegenerate [1, 1, 0], rebuilt 2-simplices 3, not 4
mistake, only strictly increasing lists: 1 two-simplex, not 10
simplicial identities, nerve of 0 < 1 < 2: 813 tested up to dim 3, 0 fail
simplicial identities, nerve of the group: 393 tested up to dim 3, 0 fail
simplicial identities, nerve of the group, inner face drops: 393 tested up to dim 3, 17 fail
square: N[1] x N[1] all [4, 9, 16], nondegenerate [4, 5, 2]; nerve of the product order [4, 9, 16], [4, 5, 2]
  its two triangles: 001 x 011, 011 x 001
maps C -> D  | functors | simplicial maps through dim 1, 2, 3 | 2-simplices of N(D)
  0<1<2 -> 0<1<2 | 10 | 10 10 10 | 10
  0<1<2 -> group |  4 |  8  4  4 | 4
  group -> 0<1<2 |  3 |  3  3  3 | -
  group -> group |  2 |  2  2  2 | -
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Simplicial sets and nerves -- the same check as the Python, in Rust.  No
// crates.  A category is a table: objects 0..n-1, arrows as (source, target),
// composites and identities.  An n-simplex of its nerve is a start object and
// n arrows in a row.  A simplicial set here is a list of nerves; with two, it is
// their product.  Counts, the simplicial identities and maps are all tested.
use std::collections::HashMap;
type S1 = (usize, Vec<usize>);
type S = Vec<S1>;
struct Cat { n: usize, arr: Vec<(usize, usize)>, comp: HashMap<(usize, usize), usize>, id: Vec<usize> }

fn lists<T: Clone>(ls: &[Vec<T>]) -> Vec<Vec<T>> {   // every tuple with one entry from each list
    let mut out: Vec<Vec<T>> = vec![vec![]];
    for l in ls {
        out = out.iter().flat_map(|t| l.iter().map(move |c| { let mut u = t.clone(); u.push(c.clone()); u })).collect();
    }
    out
}

fn poset<E>(el: &[E], leq: impl Fn(&E, &E) -> bool) -> Cat {   // one arrow a -> b whenever a <= b
    let k = el.len();
    let arr: Vec<(usize, usize)> = (0..k).flat_map(|a| (0..k).map(move |b| (a, b))).filter(|&(a, b)| leq(&el[a], &el[b])).collect();
    let pos = |p: (usize, usize)| arr.iter().position(|&q| q == p).unwrap();
    let mut comp = HashMap::new();
    for f in 0..arr.len() { for g in 0..arr.len() { if arr[f].1 == arr[g].0 { comp.insert((g, f), pos((arr[f].0, arr[g].1))); } } }
    let id = (0..k).map(|c| pos((c, c))).collect();
    Cat { n: k, arr: arr.clone(), comp, id }
}

fn simp1(c: &Cat, n: usize) -> Vec<S1> {                  // strings of n arrows in a row
    let mut out: Vec<S1> = (0..c.n).map(|o| (o, vec![])).collect();
    for _ in 0..n {
        let mut next = vec![];
        for (o, fs) in &out { for f in 0..c.arr.len() {
            let end = if let Some(&l) = fs.last() { c.arr[l].1 } else { *o };
            if c.arr[f].0 == end { let mut g = fs.clone(); g.push(f); next.push((*o, g)); }
        } }
        out = next;
    }
    out
}

fn face1(c: &Cat, drop: bool, i: usize, x: &S1) -> S1 {   // d_i: drop an end, or compose at object i
    let (o, fs) = x;
    if i == 0 { return (c.arr[fs[0]].1, fs[1..].to_vec()); }
    if i == fs.len() { return (*o, fs[..fs.len() - 1].to_vec()); }
    let mid = if drop { fs[i] } else { c.comp[&(fs[i], fs[i - 1])] };
    let mut g = fs[..i - 1].to_vec(); g.push(mid); g.extend_from_slice(&fs[i + 1..]);
    (*o, g)
}

fn degen1(c: &Cat, i: usize, x: &S1) -> S1 {              // s_i: put an identity at object i
    let (o, fs) = x;
    let at = if i > 0 { c.arr[fs[i - 1]].1 } else { *o };
    let mut g = fs[..i].to_vec(); g.push(c.id[at]); g.extend_from_slice(&fs[i..]);
    (*o, g)
}

type X<'a> = Vec<(&'a Cat, bool)>;
fn simp(x: &X, n: usize) -> Vec<S> { lists(&x.iter().map(|(c, _)| simp1(c, n)).collect::<Vec<_>>()) }
fn d(x: &X, i: usize, y: &S) -> S { x.iter().zip(y).map(|((c, dr), z)| face1(c, *dr, i, z)).collect() }
fn s(x: &X, i: usize, y: &S) -> S { x.iter().zip(y).map(|((c, _), z)| degen1(c, i, z)).collect() }

fn nondeg(x: &X, n: usize) -> Vec<S> {                     // x = s_i y forces y = d_i x
    simp(x, n).into_iter().filter(|y| (0..n).all(|i| s(x, i, &d(x, i, y)) != *y)).collect()
}

fn word(c: &Cat, y: &S1) -> String { let mut w = y.0.to_string(); for &f in &y.1 { w += &c.arr[f].1.to_string() } w }
fn choose(n: usize, k: usize) -> usize { let mut out = 1; for j in 0..k { out = out * (n - j) / (j + 1) } out }

fn identity_failures(x: &X, top: usize) -> (usize, usize) {   // all five simplicial identities
    let mut tests: Vec<bool> = vec![];
    for n in 0..=top { for y in simp(x, n) { for j in 0..=n {
        let z = s(x, j, &y);
        for i in 0..j { tests.push(d(x, i, &z) == s(x, j - 1, &d(x, i, &y))); }
        tests.push(d(x, j, &z) == y); tests.push(d(x, j + 1, &z) == y);
        for i in j + 2..n + 2 { tests.push(d(x, i, &z) == s(x, j, &d(x, i - 1, &y))); }
        for i in 0..=j { tests.push(s(x, i, &z) == s(x, j + 1, &s(x, i, &y))); }
        for i in 0..(if n >= 2 { j } else { 0 }) { tests.push(d(x, i, &d(x, j, &y)) == d(x, j - 1, &d(x, i, &y))); }
    } } }
    (tests.iter().filter(|t| !**t).count(), tests.len())
}

fn simplicial_maps(a: &X, b: &X, top: usize) -> usize {      // road one: maps up to dim top, level by level
    let a0 = simp(a, 0);
    let mut maps: Vec<HashMap<S, S>> = lists(&vec![simp(b, 0); a0.len()]).into_iter()
        .map(|ys| a0.iter().cloned().zip(ys).collect()).collect();
    for n in 1..=top {
        let (an, bn) = (simp(a, n), simp(b, n));
        let mut grown = vec![];
        for f in &maps {
            let options: Vec<Vec<S>> = an.iter().map(|x| {
                let faces: Vec<S> = (0..=n).map(|i| f[&d(a, i, x)].clone()).collect();
                let forced: Vec<S> = (0..n).filter(|&i| s(a, i, &d(a, i, x)) == *x).map(|i| s(b, i, &f[&d(a, i, x)])).collect();
                bn.iter().filter(|y| (0..=n).map(|i| d(b, i, y)).collect::<Vec<S>>() == faces && forced.iter().all(|z| z == *y)).cloned().collect()
            }).collect();
            for ys in lists(&options) { let mut g = f.clone(); g.extend(an.iter().cloned().zip(ys)); grown.push(g); }
        }
        maps = grown;
    }
    maps.len()
}

fn functors(c: &Cat, dd: &Cat) -> usize {                   // road two: every object and arrow map
    let mut count = 0;
    for ob in lists(&vec![(0..dd.n).collect::<Vec<usize>>(); c.n]) {
        let opts: Vec<Vec<usize>> = c.arr.iter().map(|&(p, q)| (0..dd.arr.len()).filter(|&g| dd.arr[g] == (ob[p], ob[q])).collect()).collect();
        for m in lists(&opts) {
            if (0..c.n).all(|o| m[c.id[o]] == dd.id[ob[o]]) && c.comp.iter().all(|(&(g, f), &h)| m[h] == dd.comp[&(m[g], m[f])]) { count += 1; }
        }
    }
    count
}

fn main() {
    let p = poset(&[0, 1, 2], |a, b| a <= b);
    let mut zc = HashMap::new();
    for f in 0..2 { for g in 0..2 { zc.insert((g, f), g ^ f); } }
    let z2 = Cat { n: 1, arr: vec![(0, 0), (0, 0)], comp: zc, id: vec![0] };
    let sq = poset(&[(0, 0), (0, 1), (1, 0), (1, 1)], |u: &(i32, i32), v: &(i32, i32)| u.0 <= v.0 && u.1 <= v.1);
    let one = poset(&[0, 1], |a, b| a <= b);
    let (np, nz): (X, X) = (vec![(&p, false)], vec![(&z2, false)]);
    let count = |x: &X, k: usize| -> Vec<usize> { (0..k).map(|n| simp(x, n).len()).collect() };
    let ndc = |x: &X, k: usize| -> Vec<usize> { (0..k).map(|n| nondeg(x, n).len()).collect() };
    let (all_p, nd_p, all_z, nd_z) = (count(&np, 5), ndc(&np, 5), count(&nz, 5), ndc(&nz, 5));
    let nd2 = nondeg(&np, 2);
    let words: Vec<String> = simp(&np, 2).iter().map(|x| word(&p, &x[0]) + if nd2.contains(x) { "*" } else { "" }).collect();
    println!("nerve of 0 < 1 < 2, 2-simplices: {}", words.join(" "));
    println!("  all simplices, dims 0-4: {:?}; by C(n+3, 2): {:?}", all_p, (0..5).map(|n| choose(n + 3, 2)).collect::<Vec<_>>());
    println!("  nondegenerate:           {:?}; by C(3, n+1): {:?}", nd_p, (0..5).map(|n| choose(3, n + 1)).collect::<Vec<_>>());
    let ez = |nd: &Vec<usize>| -> Vec<usize> { (0..5).map(|n| (0..=n).map(|m| choose(n, m) * nd[m]).sum()).collect() };
    let (ez_p, ez_z) = (ez(&nd_p), ez(&nd_z));
    println!("  rebuilt from nondegenerate ones, sum of C(n, m) x nd_m: {:?}", ez_p);
    let same = (0..5).all(|n| { let nd = nondeg(&np, n); simp(&np, n).iter().all(|x| nd.contains(x) != x[0].1.iter().any(|f| p.id.contains(f))) });
    println!("  degenerate exactly when some arrow is an identity: {}", if same { "yes" } else { "no" });
    println!("nerve of the two-element group: all {:?}, nondegenerate {:?}", all_z, nd_z);
    println!("  rebuilt from nondegenerate ones: {:?}; 2^n: {:?}", ez_z, (0..5).map(|n| 1usize << n).collect::<Vec<_>>());
    let rep = |fs: &Vec<usize>| fs.contains(&0) || (1..fs.len()).any(|k| fs[k - 1] == fs[k]);
    let wrong: Vec<usize> = (0..3).map(|n| simp(&nz, n).iter().filter(|x| !rep(&x[0].1)).count()).collect();
    println!("mistake, (g, g) called degenerate: nondegenerate {:?}, rebuilt 2-simplices {}, not {}",
             wrong, (0..3).map(|m| choose(2, m) * wrong[m]).sum::<usize>(), all_z[2]);
    println!("mistake, only strictly increasing lists: {} two-simplex, not {}", nd_p[2], all_p[2]);
    let drop: X = vec![(&z2, true)];
    let mut fails = vec![];
    for (name, x) in [("0 < 1 < 2", &np), ("the group", &nz), ("the group, inner face drops", &drop)] {
        let (bad, total) = identity_failures(x, 3);
        println!("simplicial identities, nerve of {}: {} tested up to dim 3, {} fail", name, total, bad);
        fails.push(bad);
    }
    let (pr, nsq): (X, X) = (vec![(&one, false), (&one, false)], vec![(&sq, false)]); let (cnt0, cnt1, nd0, nd1) = (count(&pr, 3), count(&nsq, 3), ndc(&pr, 3), ndc(&nsq, 3));
    println!("square: N[1] x N[1] all {:?}, nondegenerate {:?}; nerve of the product order {:?}, {:?}", cnt0, nd0, cnt1, nd1);
    let tri: Vec<String> = nondeg(&pr, 2).iter().map(|x| x.iter().map(|y| word(&one, y)).collect::<Vec<_>>().join(" x ")).collect();
    println!("  its two triangles: {}", tri.join(", "));
    println!("maps C -> D  | functors | simplicial maps through dim 1, 2, 3 | 2-simplices of N(D)");
    for (cn, c, is_p) in [("0<1<2", &p, true), ("group", &z2, false)] {
        for (dn, dd) in [("0<1<2", &p), ("group", &z2)] {
            let (xc, xd): (X, X) = (vec![(c, false)], vec![(dd, false)]);
            let fun = functors(c, dd);
            let thr: Vec<usize> = (1..4).map(|t| simplicial_maps(&xc, &xd, t)).collect();
            let n2 = simp(&xd, 2).len(); let extra = if is_p { n2.to_string() } else { "-".to_string() };
            println!("  {} -> {} | {:2} | {:2} {:2} {:2} | {}", cn, dn, fun, thr[0], thr[1], thr[2], extra);
            assert!(fun == thr[1] && fun == thr[2]);              // the nerve loses nothing
            assert!(!is_p || fun == n2);                          // functors out of 0<1<2 are 2-simplices
        }
    }
    assert!(all_p == (0..5).map(|n| choose(n + 3, 2)).collect::<Vec<_>>() && nd_p == (0..5).map(|n| choose(3, n + 1)).collect::<Vec<_>>());
    assert!(ez_p == all_p && ez_z == all_z && all_z == (0..5).map(|n| 1usize << n).collect::<Vec<_>>() && nd_z == vec![1; 5] && same);
    assert!(fails[0] == 0 && fails[1] == 0 && fails[2] > 0);
    assert!(cnt0 == cnt1 && nd0 == nd1 && nd0 == vec![4, 5, 2]);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
nerve of 0 < 1 < 2, 2-simplices: 000 001 002 011 012* 022 111 112 122 222
  all simplices, dims 0-4: [3, 6, 10, 15, 21]; by C(n+3, 2): [3, 6, 10, 15, 21]
  nondegenerate:           [3, 3, 1, 0, 0]; by C(3, n+1): [3, 3, 1, 0, 0]
  rebuilt from nondegenerate ones, sum of C(n, m) x nd_m: [3, 6, 10, 15, 21]
  degenerate exactly when some arrow is an identity: yes
nerve of the two-element group: all [1, 2, 4, 8, 16], nondegenerate [1, 1, 1, 1, 1]
  rebuilt from nondegenerate ones: [1, 2, 4, 8, 16]; 2^n: [1, 2, 4, 8, 16]
mistake, (g, g) called degenerate: nondegenerate [1, 1, 0], rebuilt 2-simplices 3, not 4
mistake, only strictly increasing lists: 1 two-simplex, not 10
simplicial identities, nerve of 0 < 1 < 2: 813 tested up to dim 3, 0 fail
simplicial identities, nerve of the group: 393 tested up to dim 3, 0 fail
simplicial identities, nerve of the group, inner face drops: 393 tested up to dim 3, 17 fail
square: N[1] x N[1] all [4, 9, 16], nondegenerate [4, 5, 2]; nerve of the product order [4, 9, 16], [4, 5, 2]
  its two triangles: 001 x 011, 011 x 001
maps C -> D  | functors | simplicial maps through dim 1, 2, 3 | 2-simplices of N(D)
  0<1<2 -> 0<1<2 | 10 | 10 10 10 | 10
  0<1<2 -> group |  4 |  8  4  4 | 4
  group -> 0<1<2 |  3 |  3  3  3 | -
  group -> group |  2 |  2  2  2 | -
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves the card's three theorems for every category, simplicial set and order, and checks its worked counts.

- Take any two categories $`\mathcal{C}`$ and $`\mathcal{D}`$. Then applying a functor arrow by arrow matches functors one to one with simplicial maps $`N(\mathcal{C}) \to N(\mathcal{D})`$.
- Take any simplicial set $`X`$ and any n-simplex $`x`$ of it. Then $`x = \theta^{*} y`$ for exactly one nondegenerate $`y`$ and one weakly increasing onto map $`\theta`$.
- Take any order, read as a category with one arrow from $`a`$ to $`b`$ whenever $`a \le b`$. Then its n-simplices match one to one the weakly increasing lists of length $`n + 1`$.
- Take the same order. Then a simplex is nondegenerate exactly when its list is strictly increasing.
- On the railway line, weakly increasing lists of lengths 1, 2 and 3 number 3, 6 and 10.
- The strictly increasing ones, the nondegenerate simplices, number 3, 3 and 1.
- Take $`n`$ from 0 to 4. Then $`\binom{n+3}{2}`$ gives 3, 6, 10, 15, 21, and $`\binom{3}{n+1}`$ gives 3, 3, 1, 0, 0.
- The counting rule rebuilds the 10 two-simplices of $`N([2])`$ as $`1 \times 3 + 2 \times 3 + 1 \times 1`$.
- It rebuilds the 4 two-simplices of $`N(C_2)`$ as $`1 + 2 + 1`$.
- Of the 8 ways to send the three runs of $`[2]`$ to $`e`$ or $`g`$, 4 send composites to composites: the 4 functors.
- Pairs of weakly increasing lists from 0, 1 number 4, 9 and 16 in dimensions 0, 1 and 2: the square $`\Delta[1] \times \Delta[1]`$.

The identity tests, the mistakes, the square's nondegenerate counts and the map counts by dimension are left to the Python and Rust checks.

```lean
-- Simplicial sets: the nerve loses nothing, since sending a functor to its nerve map is a one-to-one match between functors and simplicial maps, every simplex is one nondegenerate simplex squashed in exactly one way, and the nerve of an order has the weakly increasing lists as simplices and the strictly increasing ones as nondegenerate simplices.
import Mathlib.AlgebraicTopology.SimplicialSet.NerveAdjunction
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Prod

open CategoryTheory SSet
open scoped Simplicial

universe u

/-- **The nerve loses nothing.** For categories `C` and `D`, sending a functor `F : C ⥤ D`
to the simplicial map `N(C) ⟶ N(D)` that applies `F` arrow by arrow is a one-to-one match:
every simplicial map between the nerves comes from exactly one functor. -/
theorem nerve_map_bijective (C D : Type u) [Category.{u} C] [Category.{u} D] :
    Function.Bijective (fun F : C ⥤ D => nerveMap F) := by
  constructor
  · intro F G h
    have h' : nerveFunctor.map F.toCatHom = nerveFunctor.map G.toCatHom := h
    have := nerveFunctor.map_injective h'
    exact congrArg Cat.Hom.toFunctor this
  · intro f
    obtain ⟨F, hF⟩ := nerveFunctor.map_surjective (X := Cat.of C) (Y := Cat.of D) f
    exact ⟨F.toFunctor, hF⟩

/-- **Eilenberg–Zilber lemma.** In any simplicial set `X`, every `n`-simplex `x` is a
nondegenerate `m`-simplex `y` pulled back along a weakly increasing map `θ : [n] → [m]`
onto `[m]`, and the triple `(m, θ, y)` is unique. -/
theorem eilenberg_zilber (X : SSet.{u}) {n : ℕ} (x : X _⦋n⦌) :
    ∃! p : Σ m : ℕ, {θ : ⦋n⦌ ⟶ ⦋m⦌ // Epi θ} × X.nonDegenerate m,
      x = X.map p.2.1.1.op p.2.2.1 := by
  obtain ⟨m, f, hf, y, hy⟩ := X.exists_nonDegenerate x
  refine ⟨⟨m, ⟨f, hf⟩, y⟩, hy, ?_⟩
  rintro ⟨m', ⟨f', hf'⟩, y'⟩ hy'
  dsimp only at hy'
  obtain rfl := X.unique_nonDegenerate_dim x f' y' hy' f y hy
  obtain rfl := X.unique_nonDegenerate_map x f' y' hy' f y hy
  obtain rfl := X.unique_nonDegenerate_simplex x f' y' hy' f' y hy
  rfl

/-- **The nerve of an order.** For a partially ordered set `P`, reading off the corners of an
`n`-simplex of `N(P)` matches the `n`-simplices one to one with the weakly increasing lists
of length `n + 1` in `P`, and a simplex is nondegenerate exactly when its list is strictly
increasing. -/
theorem nerve_of_order_simplices (P : Type u) [PartialOrder P] (n : ℕ) :
    Function.Bijective
      (fun s : (nerve P) _⦋n⦌ => (⟨s.obj, s.monotone⟩ : Fin (n + 1) →o P)) ∧
    ∀ s : (nerve P) _⦋n⦌, s ∈ (nerve P).nonDegenerate n ↔ StrictMono s.obj := by
  refine ⟨⟨?_, ?_⟩, fun s => PartialOrder.mem_nerve_nonDegenerate_iff_strictMono s⟩
  · intro s t h
    have h' : s.obj = t.obj := congrArg (fun g : Fin (n + 1) →o P => (g : Fin (n + 1) → P)) h
    exact ComposableArrows.ext (fun i => congrFun h' i) (fun _ _ => Subsingleton.elim _ _)
  · intro f
    refine ⟨f.monotone.functor, ?_⟩
    rfl

/-! Worked numbers from the card. -/

-- The railway line 0 < 1 < 2: weakly increasing lists of length 1, 2, 3 number 3, 6, 10.
example : (Finset.univ.filter (fun f : Fin 1 → Fin 3 => ∀ i j, i ≤ j → f i ≤ f j)).card = 3 := by
  decide
example : (Finset.univ.filter (fun f : Fin 2 → Fin 3 => ∀ i j, i ≤ j → f i ≤ f j)).card = 6 := by
  decide
example : (Finset.univ.filter (fun f : Fin 3 → Fin 3 => ∀ i j, i ≤ j → f i ≤ f j)).card = 10 := by
  decide

-- Strictly increasing lists (the nondegenerate simplices) number 3, 3, 1.
example : (Finset.univ.filter (fun f : Fin 1 → Fin 3 => ∀ i j, i < j → f i < f j)).card = 3 := by
  decide
example : (Finset.univ.filter (fun f : Fin 2 → Fin 3 => ∀ i j, i < j → f i < f j)).card = 3 := by
  decide
example : (Finset.univ.filter (fun f : Fin 3 → Fin 3 => ∀ i j, i < j → f i < f j)).card = 1 := by
  decide

-- Stars and bars: C(n + 3, 2) gives 3, 6, 10, 15, 21; C(3, n + 1) gives 3, 3, 1, 0, 0.
example : (List.range 5).map (fun n => Nat.choose (n + 3) 2) = [3, 6, 10, 15, 21] := by decide
example : (List.range 5).map (fun n => Nat.choose 3 (n + 1)) = [3, 3, 1, 0, 0] := by decide

-- Rebuilt from the nondegenerate counts: 1 × 3 + 2 × 3 + 1 × 1 = 10 for N([2]),
-- and 1 + 2 + 1 = 4 = 2^2 for the two-element group.
example : Nat.choose 2 0 * 3 + Nat.choose 2 1 * 3 + Nat.choose 2 2 * 1 = 10 := by decide
example : Nat.choose 2 0 * 1 + Nat.choose 2 1 * 1 + Nat.choose 2 2 * 1 = 2 ^ 2 := by decide

-- Maps [2] → C₂ on the three runs 0 → 1, 1 → 2, 0 → 2: 8 in all, and 4 send the composite
-- run 0 → 2 to the composite of the images (two flips cancel, so compose by xor): the 4 functors.
example : Fintype.card (Bool × Bool × Bool) = 8 := by decide
example : (Finset.univ.filter
    (fun h : Bool × Bool × Bool => h.2.2 = xor h.1 h.2.1)).card = 4 := by
  decide

-- The square Δ[1] × Δ[1]: pairs of weakly increasing lists from {0, 1} number 4, 9, 16.
example : (Finset.univ.filter (fun f : Fin 1 → Fin 2 => ∀ i j, i ≤ j → f i ≤ f j)).card ^ 2
    = 4 := by decide
example : (Finset.univ.filter (fun f : Fin 2 → Fin 2 => ∀ i j, i ≤ j → f i ≤ f j)).card ^ 2
    = 9 := by decide
example : (Finset.univ.filter (fun f : Fin 3 → Fin 2 => ∀ i j, i ≤ j → f i ≤ f j)).card ^ 2
    = 16 := by decide

#print axioms nerve_map_bijective
#print axioms eilenberg_zilber
#print axioms nerve_of_order_simplices
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'nerve_map_bijective' depends on axioms: [propext, Classical.choice, Quot.sound]
'eilenberg_zilber' depends on axioms: [propext, Classical.choice, Quot.sound]
'nerve_of_order_simplices' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> Guess first, then run it. The asserts are pinned to the examples, so expect some to stop the program.
> - **A fourth stop.** Make `P` the order on `[0, 1, 2, 3]`. Guess first: all simplices become 4, 10, 20, 35, 56 and nondegenerate ones 4, 6, 4, 1, 0, a solid tetrahedron. The assert that functors out of `P` are 2-simplices stops it first: out of a four-stop line, functors are 3-simplices.
> - **A three-way switch.** Make `Z2` the 3-hour clock: three arrows on one object, composed by adding and wrapping at 3. Guess first: strings number 1, 3, 9, 27, 81, nondegenerate ones 1, 2, 4, 8, 16. The assert on $`2^n`$ stops it.
> - **Forget degeneracies in maps.** Delete the test `all(y == z for z in forced)` in `simplicial_maps`. Guess first: through dimension 1, maps $`[2] \to C_2`$ jump from 8 to 64 and $`C_2 \to C_2`$ from 2 to 4, as identities may now go to $`g`$. Through dimension 2 they fall back to 4 and 2: the 2-simplices force identities too.

---

## The usual mistake

> [!warning]
> **Throwing the degenerate simplices away.** They look like copies of smaller pieces, so it is tempting to keep only strictly increasing lists. Then the degeneracies have nowhere to land, the square $`\Delta[1] \times \Delta[1]`$ loses its two triangles, and $`N([2])`$ shows 1 two-simplex instead of 10. The nondegenerate simplices describe the shape; the degenerate ones are what let maps and products work.
>
> - **A repeated arrow is not a squashed simplex.** In $`N(C_2)`$ the string $`(g, g)`$ is nondegenerate: it flips twice. Calling it degenerate leaves the rebuilt count at 3, not 4.
> - **The middle face composes.** Dropping the arrow instead breaks 17 of 393 simplicial identity tests.
> - **Stopping at arrows.** A map that respects only points and arrows is a map of graphs, not a functor: 8 such maps $`[2] \to C_2`$, against 4 functors.

---

## Where you meet it in real life

- **Singular homology.** Every space has a simplicial set whose n-simplices are all continuous maps from the solid n-simplex into it. [Singular homology](../../17-Topology/05-Homology/09-singular-homology-and-excision.md) is built from that simplicial set, with no triangulation chosen.
- **Classifying spaces of groups.** Gluing the nerve of a group into a space gives its classifying space, which group cohomology studies. For $`C_2`$, one nondegenerate simplex in each dimension gives one cell in each dimension: infinite-dimensional real projective space. The gluing is geometric realisation, on [Kan complexes](08-kan-complexes-and-geometric-realisation.md).
- **Higher categories.** [Quasi-categories](11-quasi-categories.md) are simplicial sets in which composites exist but need not be unique. They are a working language of higher category theory, used throughout the online textbook Kerodon cited below.
- **Proof assistants.** Mathlib, the Lean mathematics library, defines simplicial sets as functors on $`\Delta^{op}`$, builds nerves, and proves the nerve functor fully faithful, which is the theorem of Step 5 checked by machine. This card's Lean check, above, rests on that result.
- **Homotopy type theory.** The univalence axiom of homotopy type theory was first shown consistent with a model built from Kan simplicial sets.

> **Say it back**
> A simplicial set gives a set of n-simplices for each n, with faces that drop a corner and degeneracies that repeat one. A simplex that repeats a corner is degenerate, and every simplex is a squashed copy of exactly one nondegenerate one. The nerve of a category has strings of n arrows as its n-simplices; its middle faces compose. The nerve of 0 < 1 < 2 has 3, 6 and 10 simplices in dimensions 0, 1 and 2, of which 3, 3 and 1 are nondegenerate. Maps between nerves are exactly functors: 4 from 0 < 1 < 2 to the two-element group, cut down from 8 by the 2-simplices.

---

## What this builds on

- [Presheaf categories](01-presheaf-toposes-and-the-subobject-classifier.md): a presheaf as sets with restriction maps; a simplicial set is a presheaf on $`\Delta`$.
- [Categories and functors](../07-Category%20Theory%20in%20Outline/01-categories-and-functors.md): the categories and functors the nerve turns into simplicial sets and maps.
- [Natural transformations and Yoneda](../07-Category%20Theory%20in%20Outline/03-natural-transformations-and-yoneda.md): why n-simplices of a nerve are functors out of $`[n]`$.
- [Simplicial complexes and chains](../../17-Topology/05-Homology/01-simplicial-complexes-and-chains.md): simplices as ordered vertex lists with faces and signed boundaries, which this card extends with repeats.
- [Homology groups](../../17-Topology/05-Homology/02-homology-groups.md): the hole counts that the chains of a simplicial set also compute.
- [Stars and bars](../../04-Combinatorics%20and%20graphs/02-Repeats%2C%20Groups%20and%20Double%20Counting/02-stars-and-bars.md): the count $`\binom{n+3}{2}`$ of weakly increasing lists.

## Where this goes next

- [Kan complexes](08-kan-complexes-and-geometric-realisation.md): simplicial sets in which every horn fills, which behave like spaces, and the gluing that turns a simplicial set into a space.
- [Model categories](09-model-categories.md): simplicial sets as one of the settings where "the same up to homotopy" is made precise.
- [Homotopy pushouts](10-homotopy-colimits-and-quillen-adjunctions.md): gluing simplicial sets in a way that respects homotopy.
- [Quasi-categories](11-quasi-categories.md): simplicial sets in which inner horns fill without a unique choice, the first model of infinity-categories.
- [Stable infinity-categories in outline](12-stable-infinity-categories-in-outline.md): quasi-categories in which every map has a kernel and a cokernel.
- The Dold–Kan correspondence, planned for the topology wing's Homotopy Theory in Depth shelf: simplicial abelian groups are the same as chain complexes.

A nerve fills every inner horn in exactly one way. What can a simplicial set be when the fillers exist but are not unique, or when outer horns fill too?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Friedman, Greg. "Survey article: An elementary illustrated introduction to simplicial sets." *Rocky Mountain Journal of Mathematics* 42 (2012), 353–423. [doi:10.1216/RMJ-2012-42-2-353](https://doi.org/10.1216/RMJ-2012-42-2-353). Faces, degeneracies, degenerate simplices and products, drawn picture by picture.
- Goerss, Paul G., and John F. Jardine. *Simplicial Homotopy Theory*. Progress in Mathematics 174, Birkhäuser, 1999. [doi:10.1007/978-3-0348-8707-6](https://doi.org/10.1007/978-3-0348-8707-6). Chapter I: simplicial sets as functors on $`\Delta^{op}`$, the simplicial identities, and the nerve of a category.
- Segal, Graeme. "Classifying spaces and spectral sequences." *Publications Mathématiques de l'IHÉS* 34 (1968), 105–112. [doi:10.1007/BF02684591](https://doi.org/10.1007/BF02684591). The classifying space of a category as the gluing of its nerve.
- Lurie, Jacob. *Kerodon*, Sections 1.1 and 1.3. [Section 1.3.3](https://kerodon.net/tag/002Y). The unique squashed form (Proposition 1.1.3.8), the nerve fully faithful (Proposition 1.3.3.1) and nerves recognised by unique inner-horn filling (Proposition 1.3.4.1).

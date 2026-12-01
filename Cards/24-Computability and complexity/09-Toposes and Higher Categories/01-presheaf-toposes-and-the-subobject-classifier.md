# Presheaf categories: graphs and other set-valued functors, with an object of truth values that classifies every subobject

[Syllabus](../../../SYLLABUS.md) → [Computability and complexity](../README.md) → [Toposes and Higher Categories](../README.md#s09) → Presheaf categories

---

## General Overview

A small rail network has three stations, Leeds, York and Hull, and four services: Leeds to York, York to Leeds, York to Hull and Hull to Leeds. It is a directed graph ([Directed graphs](../../04-Combinatorics%20and%20graphs/09-Graphs%20-%20Dots%20and%20Lines/06-directed-graphs-and-topological-order.md)).

On an engineering day, Hull station closes and the York to Leeds service is cancelled. What still runs is Leeds, York and the Leeds to York service. That is a **subgraph**: some stations and some services, where every kept service has both its stations kept.

Now ask of each service, "is it running today?" Yes or no loses information. York to Leeds is cancelled although both its stations are open. York to Hull is cancelled because Hull is shut. A service has five possible states, a station only two.

Those five states are the edges of one fixed graph, $`\Omega`$ (the Greek letter omega), with 2 vertices and 5 edges. Every subgraph of every directed graph is exactly one graph map into $`\Omega`$, and every graph map into $`\Omega`$ is exactly one subgraph. The rail network has 28 subgraphs and 28 maps into $`\Omega`$.

The reason is that a directed graph is a **presheaf**: a functor from a small category (one whose objects and arrows form sets) into sets, with its arrows turned round. Every category of presheaves has its own $`\Omega`$, and this card builds it from pieces called **sieves**. The same recipe gives the three truth values of the two-stage models on [Cartesian closed categories](../07-Category%20Theory%20in%20Outline/11-cartesian-closed-categories-and-curry-howard.md).

**In a category of presheaves, the truth values at an object are the sieves on it, and each subobject is the part sent to "true" by exactly one map into the object of truth values.**

**What kind of fact this is:** presheaf, sieve and subobject classifier are definitions. That the sieves form a subobject classifier is a theorem, proved on this card in Why it works. That presheaf categories are cartesian closed is a theorem stated with its formula and source (Mac Lane and Moerdijk, Chapter I), and the code checks it on one instance.

### The picture: the truth-value graph

```mermaid
flowchart LR
    F(("false"))
    T(("true"))
    F -->|"none"| F
    T -->|"{s}"| F
    F -->|"{t}"| T
    T -->|"{s,t}"| T
    T -->|"all"| T
```

Schematic. The two vertices are a station's truth values: open or shut. The five edges are a service's: "all" is running, "{s,t}" is cancelled between open stations, "{s}" has only its departure station (its source) open, "{t}" only its arrival station (its target), and "none" neither.

---

## The formula

Notation from earlier in this wing, in one line each. A category $`\mathcal{C}`$ has objects and arrows $`f: d \to c`$ that compose, with $`g \circ f`$ meaning "f, then g" and $`\mathrm{id}_c`$ the arrow that does nothing ([Natural transformations and Yoneda](../07-Category%20Theory%20in%20Outline/03-natural-transformations-and-yoneda.md)). $`\mathcal{C}^{op}`$ is the same category with every arrow turned round. $`\mathrm{Hom}(X, Y)`$ is the set of arrows from $`X`$ to $`Y`$.

New on this card, in words first:

- A category is **small** when its objects and arrows form sets.
- A **presheaf** on a small category $`\mathcal{C}`$ is a functor $`X: \mathcal{C}^{op} \to \mathbf{Set}`$. It gives a set $`X(c)`$ for each object $`c`$, and for each arrow $`f: d \to c`$ a function $`X(f): X(c) \to X(d)`$, running backwards. An arrow between presheaves is a natural transformation.
- The **graph category** $`\mathcal{G}`$ has two objects, $`V`$ and $`E`$, two arrows $`s, t: V \to E`$, and the identities. A presheaf $`X`$ on it is a directed graph: $`X(V)`$ is the vertices, $`X(E)`$ the edges, $`X(s)`$ sends each edge to its source and $`X(t)`$ to its target. A natural transformation is a graph map: vertices to vertices and edges to edges, keeping sources and targets.
- A **subobject** $`A`$ of $`X`$ is a choice of subsets $`A(c) \subseteq X(c)`$ that every $`X(f)`$ keeps inside. For graphs it is a subgraph. $`\mathrm{Sub}(X)`$ is the set of all of them.
- A **sieve** on $`c`$ is a set $`S`$ of arrows into $`c`$ that is closed under precomposing: if $`f: d \to c`$ is in $`S`$, so is $`f \circ g`$ for every arrow $`g`$ into $`d`$.
- The **representable** presheaf $`y(c) = \mathrm{Hom}(-, c)`$ sends each object $`d`$ to the arrows from $`d`$ into $`c`$. In graphs, $`y(V)`$ is one vertex and $`y(E)`$ is one edge between two different vertices, named $`s`$ and $`t`$.

The object of truth values and the classifying map:

```math
\Omega(c) = \{\, S : S \text{ is a sieve on } c \,\}, \qquad \Omega(f)(S) = \{\, g : f \circ g \in S \,\}
```

**Read it aloud:** the truth values at c are the sieves on c, and moving a truth value back along an arrow f keeps the arrows g that land in the sieve once f is put after them.

```math
\chi_A(x) = \{\, f: d \to c \;:\; X(f)(x) \in A(d) \,\} \quad \text{for each } x \in X(c), \qquad A = \chi_A^{-1}(\mathrm{true})
```

**Read it aloud:** the truth value of an element x is the set of arrows that carry x into the subobject A, and A is exactly the part of X whose truth value is "true", the sieve of all arrows.

The theorem is the one-for-one match these two formulas make, natural in $`X`$:

```math
\mathrm{Sub}(X) \cong \mathrm{Hom}(X, \Omega)
```

**Read it aloud:** subobjects of X and maps from X into Omega match one for one.

The same reasoning gives function objects, the exponentials of [Cartesian closed categories](../07-Category%20Theory%20in%20Outline/11-cartesian-closed-categories-and-curry-howard.md):

```math
Y^X(c) = \mathrm{Hom}\big(y(c) \times X,\ Y\big)
```

**Read it aloud:** the members of the function object at c are the maps into Y from the representable at c paired with X.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`\mathcal{C}`$, $`\mathcal{G}`$ | a small category; the graph category | $`V`$, $`E`$ and $`s, t: V \to E`$ | more arrows into an object: more sieves on it |
| $`X`$, $`Y`$, $`Z`$; $`\mathbf{Set}`$ | presheaves; the category of sets and functions | the rail network | — |
| $`c`$, $`d`$; $`f`$, $`g`$, $`r`$; $`x`$; $`\varphi`$ | objects; arrows ($`r`$: later to now, Step 6); a member of $`X(c)`$; any map into $`\Omega`$ | $`V`$, $`E`$; $`s`$, $`t`$; a station or a service | — |
| $`X(c)`$, $`X(f)`$ | the set at object c; the backwards function along f | 3 stations, 4 services; source and target | — |
| $`I`$ | the one-service graph: edge e from station 1 to station 2 | isomorphic to $`y(E)`$: the same graph, renamed | — |
| $`y(c)`$ | the representable at c: arrows into c | $`y(V)`$ one vertex; $`y(E)`$ one edge | — |
| $`A`$, $`\mathrm{Sub}(X)`$ | a subobject; all subobjects of X | the engineering-day subgraph; 28 subgraphs | more edges: many more subgraphs |
| $`\Omega`$; $`S`$; $`1`$, $`\mathrm{true}`$ | the truth-value presheaf; a sieve; the one-point presheaf and its map onto the top sieve, every arrow into c | 2 vertices, 5 edges; $`\{s\}`$; "true" at $`V`$, "all" at $`E`$ | fixed for every graph |
| $`\chi_A`$ | the classifying map of $`A`$ | York to Leeds goes to $`\{s, t\}`$ | — |
| $`\mathrm{Hom}(X, Y)`$ | maps of presheaves; for graphs, graph maps | 28 maps from the rail network into $`\Omega`$ | — |
| $`Y^X`$, $`\times`$ | the function object; the product, taken object by object | $`\Omega^I`$: 4 vertices, 20 edges | — |

### When it holds

- **The category is small.** The sieves on each object must form a set. Over a category too big for its arrows to form sets, the sieves on an object can be too many to form a set, and the construction breaks.
- **The functions run backwards.** A presheaf turns $`s: V \to E`$ into "edge to its source". Read the arrows forwards (a functor $`\mathcal{G} \to \mathbf{Set}`$) and the truth values become cosieves: sets of arrows out of an object, closed under composing after. Then $`V`$ gets 5 values and $`E`$ only 2, and the objects are no longer graphs.
- **A subobject is closed under every $`X(f)`$.** A service kept without its station is no subgraph. Any set of stations and services gives 8 choices on the one-service graph, but only 5 are subgraphs.
- **Truth values are sieves, not just true and false.** When the only arrows are identities, every sieve is "none" or "all" and presheaves are families of plain sets. On graphs the two values of sets give 2 maps from the rail network, against 28 subgraphs.
- **$`\Omega`$ is fixed only up to a unique renaming.** Any other presheaf with the same property is isomorphic to it, by a universal property of the kind in [Universal properties](../07-Category%20Theory%20in%20Outline/04-universal-properties-limits-and-colimits.md).

---

## Why it works

### Step 0: Yoneda leaves no choice

Suppose some presheaf $`\Omega`$ classifies subobjects. Its members at $`c`$ are, by the Yoneda lemma, the maps $`y(c) \to \Omega`$. Those maps are, by the classifying property, the subobjects of $`y(c)`$. And a subobject of $`y(c)`$ is a set of arrows into $`c`$ that stays closed under precomposing: a sieve.

So the truth values at $`c`$ must be the sieves on $`c`$. For graphs, the truth values at $`V`$ are the subgraphs of one vertex, 2 of them. The truth values at $`E`$ are the subgraphs of one edge, 5 of them. The code counts both ways: sieves by the closure rule, and subgraphs of $`y(V)`$ and $`y(E)`$ by brute force.

### Step 1: list the sieves

Arrows into $`V`$: only $`\mathrm{id}_V`$. Both subsets are sieves, so there are 2 truth values, "false" (empty) and "true".

Arrows into $`E`$: $`\mathrm{id}_E`$, $`s`$ and $`t`$, so 8 subsets. A sieve holding $`\mathrm{id}_E`$ also holds $`\mathrm{id}_E \circ s = s`$ and $`\mathrm{id}_E \circ t = t`$. That rules out $`\{\mathrm{id}_E\}`$, $`\{\mathrm{id}_E, s\}`$ and $`\{\mathrm{id}_E, t\}`$. The 5 sieves are none, $`\{s\}`$, $`\{t\}`$, $`\{s, t\}`$ and all.

### Step 2: give the five edges their ends

The source of the edge $`S`$ is $`\Omega(s)(S)`$: the arrows $`g`$ into $`V`$ with $`s \circ g`$ in $`S`$. The only $`g`$ is $`\mathrm{id}_V`$, so the source is "true" exactly when $`s`$ is in $`S`$. The target is "true" exactly when $`t`$ is in $`S`$.

| Edge of $`\Omega`$ | Source | Target | A service with this value |
| --- | --- | --- | --- |
| none | false | false | both stations shut |
| $`\{s\}`$ | true | false | only the departure station open |
| $`\{t\}`$ | false | true | only the arrival station open |
| $`\{s, t\}`$ | true | true | both stations open, service cancelled |
| all | true | true | running |

### Step 3: the classifying map asks which arrows bring an element into A

For a service $`e`$ and the subgraph $`A`$, the arrows that carry $`e`$ into $`A`$ are: $`\mathrm{id}_E`$ if $`e`$ itself is kept, $`s`$ if its source is kept, $`t`$ if its target is kept. For a station, $`\mathrm{id}_V`$ if it is kept.

On the engineering day:

| Element | Kept? | Source kept? | Target kept? | $`\chi_A`$ |
| --- | --- | --- | --- | --- |
| Leeds, York | yes | — | — | true |
| Hull | no | — | — | false |
| Leeds to York | yes | yes | yes | all |
| York to Leeds | no | yes | yes | $`\{s, t\}`$ |
| York to Hull | no | yes | no | $`\{s\}`$ |
| Hull to Leeds | no | no | yes | $`\{t\}`$ |

This is a graph map. York to Hull goes to $`\{s\}`$, which runs from true to false, and York is true while Hull is false.

In the one-service graph $`I`$, the subgraph "station 1, no service" goes to: station 1 true, station 2 false, service e to $`\{s\}`$.

### Step 4: the subobject is a pullback of "true"

Write $`1`$ for the one-point presheaf (one vertex with one loop) and $`\mathrm{true}: 1 \to \Omega`$ for the map onto the vertex "true" and the edge "all". The square below is a pullback: $`A`$ is the part of $`X`$ that $`\chi_A`$ sends to "true". In sets, a pullback along a subset is its preimage ([Pullbacks and pushouts](../07-Category%20Theory%20in%20Outline/05-pullbacks-pushouts-and-gluing.md)), and presheaf pullbacks are computed object by object.

```mermaid
flowchart LR
    A["A: the running part<br/>Leeds, York, Leeds to York"] -->|"the one map"| ONE["1: one vertex, one loop"]
    A -->|"inclusion"| X["X: the rail network"]
    ONE -->|"true"| OM["Omega: 2 vertices, 5 edges"]
    X -->|"chi_A"| OM
```

Schematic. Both routes from $`A`$ to $`\Omega`$ agree, and nothing outside $`A`$ reaches "true".

The map is the only one. For any map $`\varphi`$ into $`\Omega`$ with "true" part $`A`$, naturality puts an arrow $`f`$ in $`\varphi(x)`$ exactly when $`X(f)(x)`$ is in $`A`$: the definition of $`\chi_A`$.

<details>
<summary>Detailed proof: sieves classify subobjects in every presheaf category</summary>

Let $`X`$ be a presheaf on a small category $`\mathcal{C}`$ and $`A`$ a subobject.

**$`\Omega`$ is a presheaf.** If $`S`$ is a sieve on $`c`$ and $`f: d \to c`$, then $`\Omega(f)(S) = \{ g : f \circ g \in S \}`$ is a sieve on $`d`$: if $`f \circ g`$ is in $`S`$, so is $`f \circ g \circ h`$. Also $`\Omega(\mathrm{id}_c)(S) = S`$, and moving back along $`f`$ then $`k`$ equals moving back along $`f \circ k`$.

**$`\chi_A(x)`$ is a sieve.** If $`X(f)(x)`$ is in $`A(d)`$ and $`g: e \to d`$, then $`X(f \circ g)(x) = X(g)(X(f)(x))`$ is in $`A(e)`$, because $`A`$ is closed under $`X(g)`$.

**$`\chi_A`$ is natural.** For $`h: d \to c`$ and $`x`$ in $`X(c)`$:

$`\displaystyle g \in \chi_A(X(h)(x)) \iff X(g)(X(h)(x)) \in A \iff X(h \circ g)(x) \in A \iff h \circ g \in \chi_A(x) \iff g \in \Omega(h)(\chi_A(x)).`$

**The "true" part is $`A`$.** $`\chi_A(x)`$ is the top sieve exactly when it holds $`\mathrm{id}_c`$, which is exactly when $`x`$ is in $`A(c)`$.

**Uniqueness.** Let $`\varphi`$ be natural with "true" part $`A`$. For $`f: d \to c`$, naturality gives $`\Omega(f)(\varphi(x)) = \varphi(X(f)(x))`$. A sieve $`S`$ holds $`f`$ exactly when $`\Omega(f)(S)`$ holds $`\mathrm{id}_d`$, which is exactly when it is the top sieve. So $`f`$ is in $`\varphi(x)`$ exactly when $`\varphi(X(f)(x))`$ is "true", exactly when $`X(f)(x)`$ is in $`A`$. Hence $`\varphi = \chi_A`$.

</details>

The code checks the whole match on both graphs: every subgraph goes to a map and back to itself, and every map into $`\Omega`$ goes to a subgraph and back to itself.

### Step 5: function objects, by the same Yoneda move

A function object $`Y^X`$ must satisfy $`\mathrm{Hom}(Z, Y^X) \cong \mathrm{Hom}(Z \times X, Y)`$ for every $`Z`$. Put $`Z = y(c)`$ and apply Yoneda to the left side: the members of $`Y^X`$ at $`c`$ must be the maps $`y(c) \times X \to Y`$. That fixes the formula. Checking that it works for every $`Z`$, not only representables, is a theorem stated here with its source: Mac Lane and Moerdijk, Chapter I, Section 6.

The code builds $`\Omega^I`$, where $`I`$ is the one-service graph. Its vertices are maps from two isolated vertices into $`\Omega`$: 4, one for each pair of truth values. Its edges are maps $`y(E) \times I \to \Omega`$: 20. Then it counts maps from the rail network into $`\Omega^I`$, maps from the rail network times $`I`$ into $`\Omega`$, and subgraphs of the rail network times $`I`$. All three come to 170. All three also use the same product graph, so the code checks that graph edge by edge against a hand-written list, and checks the 170 against a count by hand.

### Step 6: the same recipe on two stages

Take the category with objects "now" and "later" and one arrow $`r`$ from later to now. A presheaf on it is a set at "now", a set at "later", and a function carrying each member from now on to later: knowledge that only grows. This is the two-stage Kripke model of [Cartesian closed categories](../07-Category%20Theory%20in%20Outline/11-cartesian-closed-categories-and-curry-howard.md).

Arrows into "now" are $`\mathrm{id}_{now}`$ and $`r`$, so there are 3 sieves: none, $`\{r\}`$ and all. They are "never true", "true only later" and "true now": exactly that card's values 0, 1 and 2. At "later" there are 2 sieves. That card's three-valued logic is this subobject classifier.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| arrows into $`V`$; sieves on $`V`$ | only $`\mathrm{id}_V`$; both subsets | 2 vertices of $`\Omega`$ |
| arrows into $`E`$; subsets | $`\mathrm{id}_E`$, $`s`$, $`t`$; 2 × 2 × 2 | 8 |
| sieves on $`E`$ | drop each subset holding $`\mathrm{id}_E`$ without both $`s`$ and $`t`$ | 5 edges of $`\Omega`$ |
| "station 1 only" in $`I`$ | 1 kept, 2 not, e not; only $`s`$ brings e in | 1 true, 2 false, e to $`\{s\}`$ |
| rail subgraphs, by open stations | none 1; Leeds, York, Hull 1 each; Leeds+York 4; Leeds+Hull 2; York+Hull 2; all three 16 | 1 + 1 + 1 + 1 + 4 + 2 + 2 + 16 |
| rail subgraphs | sum of the row above | **28** |
| maps from the rail network into $`\Omega`$ | listed by brute force | **28** |

Each of the 28 ways the network can be partly running is one map into the same 2-vertex, 5-edge graph, and the 2 and 5 never change, whatever the network.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Any set of stations and services counts | 8 on $`I`$, 128 on the rail network, against 5 and 28 | a service kept without its stations is not a subgraph |
| True and false as the only truth values | 2 maps on either graph, against 5 and 28 subgraphs | a connected graph must go wholly to true or wholly to false |
| A service's value read from its stations only | 4 maps on $`I`$, 8 on the rail network | "running" and "cancelled between open stations" both become $`\{s, t\}`$ |

The code prints all three.

---

## Code, from first principles, and it actually runs

Nothing is imported. A category is a list of arrows and a graph is vertices plus edges with their ends. The code takes three roads to each count. Road one builds $`\Omega`$ from sieves by the closure rule, and counts the cosieves of the arrows-forwards mistake. Road two counts the subgraphs of $`y(V)`$ and $`y(E)`$ and matches them to those sieves. Road three lists every subgraph and every graph map into $`\Omega`$, counts the maps a second way, vertex map by vertex map, and checks both round trips. The function object $`\Omega^I`$ is built by the Yoneda formula and checked against the currying match, with the product graph checked against a hand-written edge list.

### Python

```python
# Presheaf categories -- the check behind the card.  Nothing is imported.
# A directed graph is a presheaf on the category with objects V, E and arrows
# s, t : V -> E.  The truth values are built from sieves and, separately, from
# subgraphs; then every subgraph is classified by a map into them, both ways.

def product(choices, repeat):   # every tuple of length repeat drawn from choices
    out = [()]
    for _ in range(repeat):
        out = [t + (c,) for t in out for c in choices]
    return out
def category(arrows):           # arrows: name -> (from, to); identities start "id"
    def comp(g, f):             # g after f; the categories here have no other composites
        return f if g.startswith("id") else g if f.startswith("id") else None
    return arrows, comp
def into(cat, c):
    return [a for a, (_, cod) in cat[0].items() if cod == c]

def sieves(cat, c):             # road one: arrow sets into c, closed under precomposing
    arrows, comp = cat
    out = []
    for bits in product([0, 1], repeat=len(into(cat, c))):
        S = frozenset(a for a, b in zip(into(cat, c), bits) if b)
        if all(comp(f, g) in S for f in S for g in into(cat, arrows[f][0])):
            out.append(S)
    return sorted(out, key=lambda S: (len(S), sorted(S)))
def restrict(cat, S, f):        # pull a sieve on cod f back along f
    return frozenset(g for g in into(cat, cat[0][f][0]) if cat[1](f, g) in S)

def name(S, c):                 # a sieve holding an identity holds every arrow into c
    full = any(a.startswith("id") for a in S)
    if c == "V":
        return "true" if full else "false"
    return "all" if full else "none" if not S else "{" + ",".join(sorted(S)) + "}"

GC = category({"idV": ("V", "V"), "idE": ("E", "E"), "s": ("V", "E"), "t": ("V", "E")})
KC = category({"idN": ("now", "now"), "idL": ("later", "later"), "r": ("later", "now")})
GOP = category({"idV": ("V", "V"), "idE": ("E", "E"), "s": ("E", "V"), "t": ("E", "V")})  # arrows read forwards

# a graph: (vertices, {edge: (source, target)})
OMEGA = (sieves(GC, "V"), {S: (restrict(GC, S, "s"), restrict(GC, S, "t")) for S in sieves(GC, "E")})
BOOL = ([False, True], {"F": (False, False), "T": (True, True)})       # the two truth values of sets
ENDS = (OMEGA[0], {S: st for S, st in OMEGA[1].items() if "idE" not in S})  # edge truth read from ends only
I = ([1, 2], {"e": (1, 2)})                                           # one service, station 1 to 2
RAIL = (["Leeds", "York", "Hull"], {"LY": ("Leeds", "York"), "YL": ("York", "Leeds"),
                                    "YH": ("York", "Hull"), "HL": ("Hull", "Leeds")})

def subgraphs(G):               # every vertex set and edge set, kept if each edge's ends are in
    V, E = G[0], list(G[1])
    out = []
    for bits in product([0, 1], repeat=len(V) + len(E)):
        Av = {v for v, b in zip(V, bits) if b}
        Ae = {e for e, b in zip(E, bits[len(V):]) if b}
        if all(G[1][e][0] in Av and G[1][e][1] in Av for e in Ae):
            out.append((frozenset(Av), frozenset(Ae)))
    return out

def maps(X, Y):                 # every graph map X -> Y, by listing all functions
    XV, XE, YE = X[0], list(X[1]), list(Y[1])
    out = []
    for fv in product(Y[0], repeat=len(XV)):
        m = dict(zip(XV, fv))
        for fe in product(YE, repeat=len(XE)):
            if all(Y[1][y] == (m[X[1][x][0]], m[X[1][x][1]]) for x, y in zip(XE, fe)):
                out.append((m, dict(zip(XE, fe))))
    return out

def chi(X, A):                  # the classifying map of the subgraph A = (Av, Ae)
    Av, Ae = A
    mv = {v: frozenset(["idV"]) if v in Av else frozenset() for v in X[0]}
    me = {e: frozenset((["idE"] if e in Ae else []) + (["s"] if X[1][e][0] in Av else [])
                       + (["t"] if X[1][e][1] in Av else [])) for e in X[1]}
    return mv, me

def true_part(X, phi):          # pull the point "true" back along phi
    return (frozenset(v for v in X[0] if phi[0][v]),
            frozenset(e for e in X[1] if "idE" in phi[1][e]))
def times(X, Y):                # the product graph: pairs of vertices, pairs of edges
    return ([(a, b) for a in X[0] for b in Y[0]],
            {(e, f): ((X[1][e][0], Y[1][f][0]), (X[1][e][1], Y[1][f][1])) for e in X[1] for f in Y[1]})

def power(Y, X):                # Y^X by the Yoneda formula: (Y^X)(c) = maps y(c) x X -> Y
    yV, yE = (["idV"], {}), (["s", "t"], {"idE": ("s", "t")})
    verts = [tuple(m[("idV", v)] for v in X[0]) for m, _ in maps(times(yV, X), Y)]
    edges = {}
    for k, (m, _) in enumerate(maps(times(yE, X), Y)):
        edges[k] = (tuple(m[("s", v)] for v in X[0]), tuple(m[("t", v)] for v in X[0]))
    return verts, edges

def count(X, Y):                # graph maps counted vertex map by vertex map, a separate road
    total = 0
    for fv in product(Y[0], repeat=len(X[0])):
        m, ways = dict(zip(X[0], fv)), 1
        for a, b in X[1].values():
            ways *= sum(1 for st in Y[1].values() if st == (m[a], m[b]))
        total += ways
    return total

print("truth values at V:", [name(S, "V") for S in OMEGA[0]], " at E:", [name(S, "E") for S in OMEGA[1]])
for S, (a, b) in OMEGA[1].items():
    print(f"  edge {name(S, 'E'):6} runs {name(a, 'V'):5} -> {name(b, 'V')}")
yE_subs = subgraphs((["s", "t"], {"idE": ("s", "t")}))
print(f"road two: subgraphs of y(V) {len(subgraphs((['idV'], {})))}, of y(E) {len(yE_subs)}")
print("two-stage sets: sieves at now", [name(S, "now") for S in sieves(KC, "now")],
      "at later", [name(S, "later") for S in sieves(KC, "later")])
print("arrows read forwards (cosieves): values at V", len(sieves(GOP, "V")), "at E", len(sieves(GOP, "E")))
A1 = (frozenset([1]), frozenset())
m1 = chi(I, A1)
print(f"one service, subgraph 'station 1 only': 1 -> {name(m1[0][1], 'V')}, 2 -> {name(m1[0][2], 'V')}, e -> {name(m1[1]['e'], 'E')}")
works = (frozenset(["Leeds", "York"]), frozenset(["LY"]))
mw = chi(RAIL, works)
print("engineering day, stations:", ", ".join(f"{v} {name(mw[0][v], 'V')}" for v in RAIL[0]))
print("engineering day, services:", ", ".join(f"{e} {name(mw[1][e], 'E')}" for e in RAIL[1]))
by_open = []
for bits in product([0, 1], repeat=3):                      # rail subgraphs, grouped by open stations
    open_ = frozenset(v for v, b in zip(RAIL[0], bits) if b)
    n = sum(1 for A in subgraphs(RAIL) if A[0] == open_)
    by_open.append(f"{'+'.join(v for v in RAIL[0] if v in open_) or 'none'} {n}")
print("rail subgraphs by open stations:", ", ".join(by_open))
for label, X in (("one service", I), ("rail", RAIL)):
    subs, phis = subgraphs(X), maps(X, OMEGA)
    back = all(chi(X, true_part(X, p)) == p for p in phis)
    forth = all(true_part(X, chi(X, A)) == A for A in subs)
    print(f"{label}: subgraphs {len(subs)}, maps to Omega {len(phis)}, counted {count(X, OMEGA)}, "
          f"round trips {'yes' if back and forth else 'no'}")
    print(f"  mistake, any vertex and edge sets: {2 ** (len(X[0]) + len(X[1]))}; "
          f"maps to two truth values: {len(maps(X, BOOL))}; to ends-only Omega: {len(maps(X, ENDS))}")
    assert len(subs) == len(phis) == count(X, OMEGA)     # three roads, one count
    assert back and forth                                   # subgraph -> map -> subgraph, and back
P = power(OMEGA, I)
lhs, rhs = count(times(RAIL, I), OMEGA), count(RAIL, P)
print(f"exponential Omega^I: {len(P[0])} vertices, {len(P[1])} edges; maps rail x I -> Omega {lhs}, "
      f"rail -> Omega^I {rhs}, subgraphs of rail x I {len(subgraphs(times(RAIL, I)))}")
yE_as_sieves = sorted(sorted(set(A[0]) | ({"idE"} if A[1] else set())) for A in yE_subs)
assert [len(OMEGA[0]), len(OMEGA[1]), len(P[0]), len(P[1])] == [2, 5, 4, 20]   # by hand: 2 x 2 and 5 x 2 x 2
assert yE_as_sieves == sorted(sorted(S) for S in OMEGA[1])  # sieves on E = subgraphs of y(E)
assert times(RAIL, I)[1] == {(x, "e"): ((a, 1), (b, 2)) for x, (a, b) in RAIL[1].items()}  # rail x I, by hand
assert [name(m1[0][1], "V"), name(m1[0][2], "V"), name(m1[1]["e"], "E")] == ["true", "false", "{s}"]
assert [len(sieves(KC, "now")), len(sieves(GOP, "V")), len(sieves(GOP, "E"))] == [3, 5, 2]
assert lhs == rhs == len(subgraphs(times(RAIL, I))) == 170  # currying, the classifier, and 5 x 34 by hand
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
truth values at V: ['false', 'true']  at E: ['none', '{s}', '{t}', '{s,t}', 'all']
  edge none   runs false -> false
  edge {s}    runs true  -> false
  edge {t}    runs false -> true
  edge {s,t}  runs true  -> true
  edge all    runs true  -> true
road two: subgraphs of y(V) 2, of y(E) 5
two-stage sets: sieves at now ['none', '{r}', 'all'] at later ['none', 'all']
arrows read forwards (cosieves): values at V 5 at E 2
one service, subgraph 'station 1 only': 1 -> true, 2 -> false, e -> {s}
engineering day, stations: Leeds true, York true, Hull false
engineering day, services: LY all, YL {s,t}, YH {s}, HL {t}
rail subgraphs by open stations: none 1, Hull 1, York 1, York+Hull 2, Leeds 1, Leeds+Hull 2, Leeds+York 4, Leeds+York+Hull 16
one service: subgraphs 5, maps to Omega 5, counted 5, round trips yes
  mistake, any vertex and edge sets: 8; maps to two truth values: 2; to ends-only Omega: 4
rail: subgraphs 28, maps to Omega 28, counted 28, round trips yes
  mistake, any vertex and edge sets: 128; maps to two truth values: 2; to ends-only Omega: 8
exponential Omega^I: 4 vertices, 20 edges; maps rail x I -> Omega 170, rail -> Omega^I 170, subgraphs of rail x I 170
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Presheaf categories -- the same check as the Python, in Rust.  No crates.
// A directed graph is a presheaf on the category with objects V, E and arrows
// s, t : V -> E.  The truth values are built from sieves and, separately, from
// subgraphs; then every subgraph is classified by a map into them, both ways.
// A sieve is stored as its arrow names, sorted and joined by commas.
type Cat = Vec<(&'static str, &'static str, &'static str)>; // (arrow, from, to)
#[derive(Clone)]
struct G { v: Vec<String>, e: Vec<(String, String, String)> } // edges: (name, source, target)
type Sub = (Vec<String>, Vec<String>);                         // a subgraph: vertices, edges

fn s(x: &str) -> String { x.to_string() }
fn tuples(k: usize, n: usize) -> Vec<Vec<usize>> {            // every tuple of length n from 0..k
    let mut out: Vec<Vec<usize>> = vec![vec![]];
    for _ in 0..n {
        out = out.iter().flat_map(|t| (0..k).map(move |c| { let mut u = t.clone(); u.push(c); u })).collect();
    }
    out
}
fn comp(g: &str, f: &str) -> Option<String> {                // g after f; no other composites here
    if g.starts_with("id") { Some(s(f)) } else if f.starts_with("id") { Some(s(g)) } else { None }
}
fn into(cat: &Cat, c: &str) -> Vec<String> { cat.iter().filter(|a| a.2 == c).map(|a| s(a.0)).collect() }
fn from(cat: &Cat, f: &str) -> String { s(cat.iter().find(|a| a.0 == f).unwrap().1) }
fn key(mut v: Vec<String>) -> String { v.sort(); v.join(",") }
fn sieves(cat: &Cat, c: &str) -> Vec<String> {                // road one: closed under precomposing
    let arr = into(cat, c);
    let mut out: Vec<Vec<String>> = Vec::new();
    for bits in tuples(2, arr.len()) {
        let sv: Vec<String> = arr.iter().zip(&bits).filter(|p| *p.1 == 1).map(|p| p.0.clone()).collect();
        if sv.iter().all(|f| into(cat, &from(cat, f)).iter().all(|g| comp(f, g).map_or(false, |h| sv.contains(&h)))) {
            let mut w = sv.clone(); w.sort(); out.push(w);
        }
    }
    out.sort_by_key(|w| (w.len(), w.clone()));
    out.into_iter().map(key).collect()
}
fn restrict(cat: &Cat, sv: &str, f: &str) -> String {         // pull a sieve on cod f back along f
    let members: Vec<&str> = sv.split(',').collect();
    key(into(cat, &from(cat, f)).into_iter().filter(|g| comp(f, g).map_or(false, |h| members.contains(&h.as_str()))).collect())
}
fn name(sv: &str, c: &str) -> String {                       // a sieve holding an identity holds all
    let full = sv.split(',').any(|a| a.starts_with("id"));
    if c == "V" { return s(if full { "true" } else { "false" }) }
    if full { s("all") } else if sv.is_empty() { s("none") } else { format!("{{{}}}", sv) }
}
fn graph(v: &[&str], e: &[(&str, &str, &str)]) -> G {
    G { v: v.iter().map(|x| s(x)).collect(), e: e.iter().map(|x| (s(x.0), s(x.1), s(x.2))).collect() }
}
fn subgraphs(g: &G) -> Vec<Sub> {                              // keep a choice if each edge's ends are in
    let mut out = Vec::new();
    for bits in tuples(2, g.v.len() + g.e.len()) {
        let av: Vec<String> = g.v.iter().zip(&bits).filter(|p| *p.1 == 1).map(|p| p.0.clone()).collect();
        let ae: Vec<&(String, String, String)> = g.e.iter().zip(&bits[g.v.len()..]).filter(|p| *p.1 == 1).map(|p| p.0).collect();
        if ae.iter().all(|e| av.contains(&e.1) && av.contains(&e.2)) {
            out.push((av, ae.iter().map(|e| e.0.clone()).collect()));
        }
    }
    out
}
fn maps(x: &G, y: &G) -> Vec<(Vec<String>, Vec<String>)> {   // every graph map, by listing all functions
    let mut out = Vec::new();
    for fv in tuples(y.v.len(), x.v.len()) {
        let at = |v: &str| y.v[fv[x.v.iter().position(|w| w == v).unwrap()]].clone();
        for fe in tuples(y.e.len(), x.e.len()) {
            if x.e.iter().zip(&fe).all(|(xe, &j)| y.e[j].1 == at(&xe.1) && y.e[j].2 == at(&xe.2)) {
                out.push((fv.iter().map(|&i| y.v[i].clone()).collect(), fe.iter().map(|&j| y.e[j].0.clone()).collect()));
            }
        }
    }
    out
}
fn chi(x: &G, a: &Sub) -> (Vec<String>, Vec<String>) {      // the classifying map of a subgraph
    let mv = x.v.iter().map(|v| s(if a.0.contains(v) { "idV" } else { "" })).collect();
    let me = x.e.iter().map(|e| {
        let mut w = Vec::new();
        if a.1.contains(&e.0) { w.push(s("idE")) }
        if a.0.contains(&e.1) { w.push(s("s")) }
        if a.0.contains(&e.2) { w.push(s("t")) }
        key(w)
    }).collect();
    (mv, me)
}
fn true_part(x: &G, phi: &(Vec<String>, Vec<String>)) -> Sub { // pull "true" back along phi
    (x.v.iter().zip(&phi.0).filter(|p| !p.1.is_empty()).map(|p| p.0.clone()).collect(),
     x.e.iter().zip(&phi.1).filter(|p| p.1.contains("idE")).map(|p| p.0 .0.clone()).collect())
}
fn times(x: &G, y: &G) -> G {                                 // pairs of vertices, pairs of edges
    let mut g = G { v: vec![], e: vec![] };
    for a in &x.v { for b in &y.v { g.v.push(format!("{}|{}", a, b)) } }
    for e in &x.e { for f in &y.e {
        g.e.push((format!("{}|{}", e.0, f.0), format!("{}|{}", e.1, f.1), format!("{}|{}", e.2, f.2)));
    } }
    g
}
fn power(y: &G, x: &G) -> G {                                 // Y^X(c) = maps y(c) x X -> Y (Yoneda)
    let (yv, ye) = (graph(&["idV"], &[]), graph(&["s", "t"], &[("idE", "s", "t")]));
    let mv = maps(&times(&yv, x), y);
    let mut g = G { v: mv.iter().map(|m| m.0.join("/")).collect(), e: vec![] };
    let n = x.v.len();
    for (k, m) in maps(&times(&ye, x), y).iter().enumerate() {
        g.e.push((k.to_string(), m.0[..n].join("/"), m.0[n..].join("/")));
    }
    g
}
fn count(x: &G, y: &G) -> usize {                             // vertex map by vertex map, a separate road
    let mut total = 0;
    for fv in tuples(y.v.len(), x.v.len()) {
        let at = |v: &str| &y.v[fv[x.v.iter().position(|w| w == v).unwrap()]];
        total += x.e.iter().map(|e| y.e.iter().filter(|f| &f.1 == at(&e.1) && &f.2 == at(&e.2)).count()).product::<usize>();
    }
    total
}
fn list(v: &[String]) -> String { format!("[{}]", v.iter().map(|x| format!("'{}'", x)).collect::<Vec<_>>().join(", ")) }
fn main() {
    let gc: Cat = vec![("idV", "V", "V"), ("idE", "E", "E"), ("s", "V", "E"), ("t", "V", "E")];
    let kc: Cat = vec![("idN", "now", "now"), ("idL", "later", "later"), ("r", "later", "now")];
    let gop: Cat = vec![("idV", "V", "V"), ("idE", "E", "E"), ("s", "E", "V"), ("t", "E", "V")]; // arrows read forwards
    let mut omega = G { v: sieves(&gc, "V"), e: vec![] };
    for sv in sieves(&gc, "E") { omega.e.push((sv.clone(), restrict(&gc, &sv, "s"), restrict(&gc, &sv, "t"))) }
    let boolg = graph(&["F", "T"], &[("F", "F", "F"), ("T", "T", "T")]);
    let ends = G { v: omega.v.clone(), e: omega.e.iter().filter(|e| !e.0.contains("idE")).cloned().collect() };
    let one = graph(&["1", "2"], &[("e", "1", "2")]);
    let rail = graph(&["Leeds", "York", "Hull"], &[("LY", "Leeds", "York"), ("YL", "York", "Leeds"), ("YH", "York", "Hull"), ("HL", "Hull", "Leeds")]);
    let names = |v: &[String], c: &str| v.iter().map(|x| name(x, c)).collect::<Vec<_>>();
    println!("truth values at V: {}  at E: {}", list(&names(&omega.v, "V")), list(&names(&omega.e.iter().map(|e| e.0.clone()).collect::<Vec<_>>(), "E")));
    for e in &omega.e { println!("  edge {:6} runs {:5} -> {}", name(&e.0, "E"), name(&e.1, "V"), name(&e.2, "V")) }
    let ye_subs = subgraphs(&graph(&["s", "t"], &[("idE", "s", "t")]));
    println!("road two: subgraphs of y(V) {}, of y(E) {}", subgraphs(&graph(&["idV"], &[])).len(), ye_subs.len());
    println!("two-stage sets: sieves at now {} at later {}", list(&names(&sieves(&kc, "now"), "now")), list(&names(&sieves(&kc, "later"), "later")));
    println!("arrows read forwards (cosieves): values at V {} at E {}", sieves(&gop, "V").len(), sieves(&gop, "E").len());
    let m1 = chi(&one, &(vec![s("1")], vec![]));
    println!("one service, subgraph 'station 1 only': 1 -> {}, 2 -> {}, e -> {}", name(&m1.0[0], "V"), name(&m1.0[1], "V"), name(&m1.1[0], "E"));
    let mw = chi(&rail, &(vec![s("Leeds"), s("York")], vec![s("LY")]));
    let st: Vec<String> = rail.v.iter().zip(&mw.0).map(|(v, x)| format!("{} {}", v, name(x, "V"))).collect();
    let se: Vec<String> = rail.e.iter().zip(&mw.1).map(|(e, x)| format!("{} {}", e.0, name(x, "E"))).collect();
    println!("engineering day, stations: {}", st.join(", "));
    println!("engineering day, services: {}", se.join(", "));
    let mut by_open = Vec::new();                                               // rail subgraphs, by open stations
    for bits in tuples(2, 3) {
        let open: Vec<String> = rail.v.iter().zip(&bits).filter(|p| *p.1 == 1).map(|p| p.0.clone()).collect();
        let n = subgraphs(&rail).iter().filter(|a| a.0 == open).count();
        by_open.push(format!("{} {}", if open.is_empty() { s("none") } else { open.join("+") }, n));
    }
    println!("rail subgraphs by open stations: {}", by_open.join(", "));
    for (label, x) in [("one service", &one), ("rail", &rail)] {
        let (subs, phis) = (subgraphs(x), maps(x, &omega));
        let back = phis.iter().all(|p| chi(x, &true_part(x, p)) == *p);
        let forth = subs.iter().all(|a| true_part(x, &chi(x, a)) == *a);
        println!("{}: subgraphs {}, maps to Omega {}, counted {}, round trips {}", label, subs.len(), phis.len(), count(x, &omega), if back && forth { "yes" } else { "no" });
        println!("  mistake, any vertex and edge sets: {}; maps to two truth values: {}; to ends-only Omega: {}",
                 1usize << (x.v.len() + x.e.len()), maps(x, &boolg).len(), maps(x, &ends).len());
        assert!(subs.len() == phis.len() && phis.len() == count(x, &omega)); // three roads, one count
        assert!(back && forth);                                                 // round trips
    }
    let p = power(&omega, &one);
    let (lhs, rhs, direct) = (count(&times(&rail, &one), &omega), count(&rail, &p), subgraphs(&times(&rail, &one)).len());
    println!("exponential Omega^I: {} vertices, {} edges; maps rail x I -> Omega {}, rail -> Omega^I {}, subgraphs of rail x I {}", p.v.len(), p.e.len(), lhs, rhs, direct);
    let mut ye_keys: Vec<String> = ye_subs.iter().map(|a| { let mut w = a.0.clone(); if !a.1.is_empty() { w.push(s("idE")) } key(w) }).collect();
    let mut om_keys: Vec<String> = omega.e.iter().map(|e| e.0.clone()).collect();
    ye_keys.sort(); om_keys.sort();
    assert!([omega.v.len(), omega.e.len(), p.v.len(), p.e.len()] == [2, 5, 4, 20]); // by hand: 2 x 2 and 5 x 2 x 2
    assert!(ye_keys == om_keys);                                                // sieves on E = subgraphs of y(E)
    assert!(times(&rail, &one).e == rail.e.iter().map(|e| (format!("{}|e", e.0), format!("{}|1", e.1), format!("{}|2", e.2))).collect::<Vec<_>>()); // rail x I, by hand
    assert!([name(&m1.0[0], "V"), name(&m1.0[1], "V"), name(&m1.1[0], "E")] == [s("true"), s("false"), s("{s}")]);
    assert!(sieves(&kc, "now").len() == 3 && sieves(&gop, "V").len() == 5 && sieves(&gop, "E").len() == 2);
    assert!(lhs == rhs && rhs == direct && direct == 170);                      // currying, the classifier, and 5 x 34 by hand
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
truth values at V: ['false', 'true']  at E: ['none', '{s}', '{t}', '{s,t}', 'all']
  edge none   runs false -> false
  edge {s}    runs true  -> false
  edge {t}    runs false -> true
  edge {s,t}  runs true  -> true
  edge all    runs true  -> true
road two: subgraphs of y(V) 2, of y(E) 5
two-stage sets: sieves at now ['none', '{r}', 'all'] at later ['none', 'all']
arrows read forwards (cosieves): values at V 5 at E 2
one service, subgraph 'station 1 only': 1 -> true, 2 -> false, e -> {s}
engineering day, stations: Leeds true, York true, Hull false
engineering day, services: LY all, YL {s,t}, YH {s}, HL {t}
rail subgraphs by open stations: none 1, Hull 1, York 1, York+Hull 2, Leeds 1, Leeds+Hull 2, Leeds+York 4, Leeds+York+Hull 16
one service: subgraphs 5, maps to Omega 5, counted 5, round trips yes
  mistake, any vertex and edge sets: 8; maps to two truth values: 2; to ends-only Omega: 4
rail: subgraphs 28, maps to Omega 28, counted 28, round trips yes
  mistake, any vertex and edge sets: 128; maps to two truth values: 2; to ends-only Omega: 8
exponential Omega^I: 4 vertices, 20 edges; maps rail x I -> Omega 170, rail -> Omega^I 170, subgraphs of rail x I 170
ALL CHECKS PASS
```

### Lean

Lean proves that sieves classify subobjects for presheaves on every small category, and checks the graph counts.

- Take a presheaf $`X`$ on any small category. Then its subobjects and its maps into $`\Omega`$ match one for one, and each subobject is its map's "true" part.
- Take a subobject $`A`$ of $`X`$ and any map $`\varphi`$ into $`\Omega`$. Then $`A`$ is the "true" part of $`\varphi`$ exactly when $`\varphi = \chi_A`$.
- In the graph category there are 2 sieves on $`V`$ and 5 on $`E`$: the vertices and edges of $`\Omega`$.
- The one-service graph $`I`$ has 5 subgraphs, and the rail network has 28.
- The by-hand arithmetic for the 28 subgraphs, for the 4 and 20 of $`\Omega^I`$, and for 170 is right.

The map counts, the function object $`\Omega^I`$ and the two-stage and cosieve counts are left to the Python and Rust checks.

```lean
-- Presheaf categories: in every presheaf category on a small category the sieves form an object of truth values whose maps match the subobjects one for one, and for directed graphs it has 2 vertices and 5 edges.
import Mathlib.CategoryTheory.Topos.Sheaf
import Mathlib.CategoryTheory.Subfunctor.Basic
import Mathlib.CategoryTheory.Limits.Shapes.Equalizers
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Powerset

open CategoryTheory Opposite

universe u

/-- Naturality of a map into the sieve presheaf: restricting `x` along `f` pulls its sieve back. -/
theorem sieves_app_map {C : Type u} [SmallCategory C] (X : Cᵒᵖ ⥤ Type u)
    (φ : X ⟶ Functor.sieves C) (c : Cᵒᵖ) (x : X.obj c) (d : C) (f : d ⟶ c.unop) :
    φ.app (op d) (X.map f.op x) = (φ.app c x).pullback f := by
  rw [NatTrans.naturality_apply φ f.op x]
  rfl

/-- An arrow `f` lies in the sieve `φ(x)` exactly when `φ` sends `X(f)(x)` to the top sieve. -/
theorem sieves_app_arrows_iff {C : Type u} [SmallCategory C] (X : Cᵒᵖ ⥤ Type u)
    (φ : X ⟶ Functor.sieves C) (c : Cᵒᵖ) (x : X.obj c) (d : C) (f : d ⟶ c.unop) :
    (φ.app c x).arrows f ↔ φ.app (op d) (X.map f.op x) = (⊤ : Sieve d) := by
  rw [sieves_app_map]
  exact Sieve.mem_iff_pullback_eq_top f

/-- The sieve `φ(x)` is the top sieve exactly when it contains the identity. -/
theorem sieves_app_eq_top_iff {C : Type u} [SmallCategory C] (X : Cᵒᵖ ⥤ Type u)
    (φ : X ⟶ Functor.sieves C) (c : Cᵒᵖ) (x : X.obj c) :
    φ.app c x = (⊤ : Sieve c.unop) ↔ (φ.app c x).arrows (𝟙 c.unop) :=
  (Sieve.id_mem_iff_eq_top (S := φ.app c x)).symm

/-- Restricting along an identity does nothing. -/
theorem presheaf_map_id_op_apply {C : Type u} [SmallCategory C] (X : Cᵒᵖ ⥤ Type u) (c : Cᵒᵖ)
    (x : X.obj c) : X.map (𝟙 c.unop).op x = x := by
  simp

/-- If `φ(x)` is the set of arrows carrying `x` into `A`, then `A` is the "true" part of `φ`. -/
theorem mem_iff_eq_top_of_arrows {C : Type u} [SmallCategory C] (X : Cᵒᵖ ⥤ Type u)
    (A : Subfunctor X) (φ : X ⟶ Functor.sieves C)
    (h : ∀ (c : Cᵒᵖ) (x : X.obj c) (d : C) (f : d ⟶ c.unop),
      (φ.app c x).arrows f ↔ X.map f.op x ∈ A.obj (op d)) (c : Cᵒᵖ) (x : X.obj c) :
    x ∈ A.obj c ↔ φ.app c x = (⊤ : Sieve c.unop) := by
  rw [sieves_app_eq_top_iff, h, presheaf_map_id_op_apply]

/-- Mathlib's characteristic map of the inclusion `A ⟶ X` has `χ_A(x) = {f : X(f)(x) ∈ A}`. -/
theorem presheaf_χ_ι_arrows_iff {C : Type u} [SmallCategory C] (X : Cᵒᵖ ⥤ Type u)
    (A : Subfunctor X) (c : Cᵒᵖ) (x : X.obj c) (d : C) (f : d ⟶ c.unop) :
    ((Presheaf.χ A.ι).app c x).arrows f ↔ X.map f.op x ∈ A.obj (op d) := by
  simp only [Presheaf.χ_app]
  constructor
  · rintro ⟨a, ha⟩
    rw [ha]
    exact a.2
  · intro h
    exact ⟨⟨_, h⟩, rfl⟩

open Limits in
/-- There are 2 sieves on the vertex object `V` of the walking parallel pair. -/
theorem card_sieves_walkingParallelPair_zero :
    Nat.card (Sieve WalkingParallelPair.zero) = 2 := by
  classical
  have e : Sieve WalkingParallelPair.zero ≃ Bool :=
    Equiv.ofBijective (fun S => decide (S.arrows (𝟙 WalkingParallelPair.zero))) (by
      constructor
      · intro S T h
        simp only [decide_eq_decide] at h
        apply Sieve.ext
        intro Y f
        cases f
        exact h
      · intro b
        cases b
        · exact ⟨⊥, by simp⟩
        · exact ⟨⊤, by simp⟩)
  rw [Nat.card_congr e]
  simp

open Limits in
/-- There are 5 sieves on the edge object `E` of the walking parallel pair: a sieve is fixed by
which of `s`, `t`, `id` it contains, and containing `id` forces containing `s` and `t`. -/
theorem card_sieves_walkingParallelPair_one :
    Nat.card (Sieve WalkingParallelPair.one) = 5 := by
  classical
  have e : Sieve WalkingParallelPair.one ≃
      {p : Bool × Bool × Bool // p.2.2 = true → p.1 = true ∧ p.2.1 = true} :=
    Equiv.ofBijective (fun S => ⟨(decide (S.arrows WalkingParallelPairHom.left),
        decide (S.arrows WalkingParallelPairHom.right),
        decide (S.arrows (𝟙 WalkingParallelPair.one))), by
          intro h
          simp only [decide_eq_true_eq] at h ⊢
          exact ⟨S.downward_closed h WalkingParallelPairHom.left,
            S.downward_closed h WalkingParallelPairHom.right⟩⟩) (by
      constructor
      · intro S T h
        simp only [Subtype.mk.injEq, Prod.mk.injEq, decide_eq_decide] at h
        apply Sieve.ext
        intro Y f
        cases f
        · exact h.1
        · exact h.2.1
        · exact h.2.2
      · rintro ⟨⟨a, b, c⟩, hp⟩
        refine ⟨⟨fun Y f => match Y, f with
          | _, .left => a = true
          | _, .right => b = true
          | _, .id _ => c = true, ?_⟩, ?_⟩
        · intro Y Z f hf g
          cases f <;> cases g <;> simp_all
          exact trivial
        · simp
          cases c
          · exact decide_eq_false Bool.false_ne_true
          · exact decide_eq_true rfl)
  rw [Nat.card_congr e, Nat.card_eq_fintype_card]
  decide

/-- Sieves classify subobjects: for a presheaf `X` on a small category `C`, with truth values
`Ω(c)` = the sieves on `c`, the subobjects of `X` and the maps `X ⟶ Ω` match one for one,
`Sub(X) ≅ Hom(X, Ω)`, and each subobject `A` is exactly the part of `X` that its map sends to
"true", the top sieve. -/
theorem sieves_classify_subobjects {C : Type u} [SmallCategory C] (X : Cᵒᵖ ⥤ Type u) :
    ∃ e : Subfunctor X ≃ (X ⟶ Functor.sieves C),
      ∀ (A : Subfunctor X) (c : Cᵒᵖ) (x : X.obj c),
        x ∈ A.obj c ↔ (e A).app c x = (⊤ : Sieve c.unop) := by
  have key : ∀ (A : Subfunctor X) (c : Cᵒᵖ) (x : X.obj c),
      x ∈ A.obj c ↔ (Presheaf.χ A.ι).app c x = (⊤ : Sieve c.unop) :=
    fun A => mem_iff_eq_top_of_arrows X A _ (presheaf_χ_ι_arrows_iff X A)
  refine ⟨{ toFun := fun A => Presheaf.χ A.ι
            invFun := fun φ => ⟨fun c => {x | φ.app c x = (⊤ : Sieve c.unop)}, ?_⟩
            left_inv := ?_
            right_inv := ?_ }, key⟩
  · intro c c' i x hx
    obtain ⟨d⟩ := c'
    have := sieves_app_map X φ c x d i.unop
    simp only [Quiver.Hom.op_unop] at this
    simp only [Set.mem_preimage, Set.mem_ofPred_eq] at hx ⊢
    rw [this, hx, Sieve.pullback_top]
  · intro A
    ext c x
    exact (key A c x).symm
  · intro φ
    ext c x
    apply Sieve.ext
    intro d f
    exact (presheaf_χ_ι_arrows_iff X _ c x d f).trans (sieves_app_arrows_iff X φ c x d f).symm

/-- The classifying map is forced: a map `φ : X ⟶ Ω` has the subobject `A` as its "true" part
exactly when, for every element `x` of `X(c)`, the sieve `φ(x)` is the set of arrows
`f : d ⟶ c` that carry `x` into `A`, that is `χ_A(x) = {f : X(f)(x) ∈ A(d)}`. -/
theorem classifying_map_eq_arrows_into_subobject {C : Type u} [SmallCategory C]
    (X : Cᵒᵖ ⥤ Type u) (A : Subfunctor X) (φ : X ⟶ Functor.sieves C) :
    (∀ (c : Cᵒᵖ) (x : X.obj c), x ∈ A.obj c ↔ φ.app c x = (⊤ : Sieve c.unop)) ↔
      ∀ (c : Cᵒᵖ) (x : X.obj c) (d : C) (f : d ⟶ c.unop),
        (φ.app c x).arrows f ↔ X.map f.op x ∈ A.obj (op d) := by
  constructor
  · intro h c x d f
    rw [sieves_app_arrows_iff, h]
  · exact mem_iff_eq_top_of_arrows X A φ

/-- Directed graphs are presheaves on the category with objects `V`, `E` and two arrows
`s, t : V ⟶ E` (Mathlib's `WalkingParallelPair`, with `V = zero`, `E = one`). Its truth-value
graph `Ω` has 2 vertices (the sieves on `V`) and 5 edges (the sieves on `E`). -/
theorem graph_truth_values_two_vertices_five_edges :
    Nat.card ((Functor.sieves Limits.WalkingParallelPair).obj (op .zero)) = 2 ∧
      Nat.card ((Functor.sieves Limits.WalkingParallelPair).obj (op .one)) = 5 := by
  exact ⟨card_sieves_walkingParallelPair_zero, card_sieves_walkingParallelPair_one⟩

/-- The one-service graph `I` (edge `e` from station 1 to station 2) has 5 subgraphs. -/
example :
    ((Finset.univ : Finset (Finset (Fin 2) × Finset (Fin 1))).filter
      (fun p => ∀ e ∈ p.2, (0 : Fin 2) ∈ p.1 ∧ (1 : Fin 2) ∈ p.1)).card = 5 := by
  decide

/-- The rail network (Leeds 0, York 1, Hull 2; services Leeds→York, York→Leeds, York→Hull,
Hull→Leeds) has 28 subgraphs. -/
example :
    let src : Fin 4 → Fin 3 := ![0, 1, 1, 2]
    let tgt : Fin 4 → Fin 3 := ![1, 0, 2, 0]
    ((Finset.univ : Finset (Finset (Fin 3) × Finset (Fin 4))).filter
      (fun p => ∀ e ∈ p.2, src e ∈ p.1 ∧ tgt e ∈ p.1)).card = 28 := by
  decide

/-- The rail subgraphs grouped by open stations, and the function-object counts. -/
example : 1 + 1 + 1 + 1 + 4 + 2 + 2 + 16 = 28 ∧ 2 * 2 * 2 = 8 ∧ 2 * 2 = 4 ∧ 5 * 2 * 2 = 20 ∧
    5 * 34 = 170 := by
  decide

#print axioms sieves_app_map
#print axioms sieves_app_arrows_iff
#print axioms sieves_app_eq_top_iff
#print axioms presheaf_map_id_op_apply
#print axioms mem_iff_eq_top_of_arrows
#print axioms presheaf_χ_ι_arrows_iff
#print axioms card_sieves_walkingParallelPair_zero
#print axioms card_sieves_walkingParallelPair_one
#print axioms sieves_classify_subobjects
#print axioms classifying_map_eq_arrows_into_subobject
#print axioms graph_truth_values_two_vertices_five_edges
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'sieves_app_map' depends on axioms: [propext, Classical.choice, Quot.sound]
'sieves_app_arrows_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'sieves_app_eq_top_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'presheaf_map_id_op_apply' depends on axioms: [propext, Quot.sound]
'mem_iff_eq_top_of_arrows' depends on axioms: [propext, Classical.choice, Quot.sound]
'presheaf_χ_ι_arrows_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'card_sieves_walkingParallelPair_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'card_sieves_walkingParallelPair_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'sieves_classify_subobjects' depends on axioms: [propext, Classical.choice, Quot.sound]
'classifying_map_eq_arrows_into_subobject' depends on axioms: [propext, Classical.choice, Quot.sound]
'graph_truth_values_two_vertices_five_edges' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: how many edge truth values appear if the closure test in `sieves` is removed? Answer: all 8 subsets of $`\{\mathrm{id}_E, s, t\}`$, and the first count assert fails: maps into the larger graph no longer match subgraphs.
> - Guess first: reopen York to Leeds, so `works` keeps `"LY"` and `"YL"`. Answer: YL changes from $`\{s,t\}`$ to all; the other values stay.
> - Guess first: how many truth values does a category with one object and only its identity have? Answer: 2, as at "later" in the two-stage line. Presheaves on it are plain sets, and the logic is true and false.
> - Guess first: put `I` in place of `RAIL` in the line setting `lhs, rhs` and in the print line after it. Answer: 20 all three ways, the edge count of $`\Omega^I`$, since $`I`$ is a renamed copy of $`y(E)`$ and a map out of it picks out one edge. The last assert then stops the run, since it expects 170.

---

## The usual mistake

> [!warning]
> **Treating truth as yes or no.** A presheaf's truth values are sieves, and a part can be true to a degree. The York to Leeds service on the engineering day is neither in nor out: it has the value $`\{s, t\}`$, "both ends open". Squash that to true or false and only 2 maps remain on the rail network, against 28 subgraphs. The logic of $`\Omega`$ is not the logic of truth tables.
>
> Smaller traps:
> - **Any set of arrows as a sieve.** Without the closure rule, $`E`$ gets 8 values and the classifying map stops being one for one: 8 choices on $`I`$, against 5 subgraphs.
> - **Arrows the wrong way.** In $`\mathcal{G}`$, $`s`$ goes from $`V`$ to $`E`$, but the presheaf's function goes from edges to vertices. Read the arrows forwards and you count cosieves instead: 5 values at $`V`$ and 2 at $`E`$, the wrong way round for graphs.
> - **A subgraph as a set of stations.** With Leeds and York open there are 4 subgraphs, not 1: each of the two services between them can run or not.
> - **Expecting $`\Omega`$ to grow with the graph.** The same 2 vertices and 5 edges classify the 5 subgraphs of $`I`$, the 28 of the rail network and the 170 of the rail network times $`I`$.

---

## Where you meet it in real life

- **Network status.** A link in a rail, power or computer network has five states, not two: running; stopped though both its ends are open; only its source open; only its target open; both ends shut. Those are the five edge values of $`\Omega`$, and a status report for the whole network is one map into it.
- **Database schemas.** Read a schema as a small category: tables are objects, foreign keys are arrows. A filled-in database is a set-valued functor on it.
- **Knowledge over time.** The two-stage model above, and Kripke models in general, are presheaves on an order. Their truth values are "true from this stage on".
- **Topology and geometry.** Presheaves on the open sets of a space record data that can be restricted to smaller regions. [Sheaves on a site](04-sheaves-on-a-site-and-sheafification.md) adds the gluing condition.
- **Shapes built from triangles.** [Simplicial sets](07-simplicial-sets-and-nerves.md) are presheaves on a category of points, segments, triangles and their higher versions, the language of modern homotopy theory.

> **Say it back**
> A directed graph is a presheaf: vertices, edges, and functions running back from each edge to its ends. In any presheaf category, the truth values at an object are its sieves: sets of arrows into it, closed under precomposing. For graphs that gives a truth-value graph with 2 vertices and 5 edges. Each subgraph is the part sent to "true" by exactly one map into it, which records for each edge whether the edge and each end are kept. The Yoneda lemma forces this answer, and the formula for function objects too.

---

## What this builds on

- [Natural transformations and Yoneda](../07-Category%20Theory%20in%20Outline/03-natural-transformations-and-yoneda.md): functors into sets from $`\mathcal{C}^{op}`$, maps between them, and the lemma that turns "maps out of $`y(c)`$" into "members at $`c`$", used in Steps 0 and 5.
- [Universal properties](../07-Category%20Theory%20in%20Outline/04-universal-properties-limits-and-colimits.md): why an object defined by a one-for-one match, like $`\Omega`$, is unique up to a unique renaming.
- [Pullbacks and pushouts](../07-Category%20Theory%20in%20Outline/05-pullbacks-pushouts-and-gluing.md): the classifying square of Step 4 is a pullback, and a pullback along a subset is a preimage.
- [Cartesian closed categories](../07-Category%20Theory%20in%20Outline/11-cartesian-closed-categories-and-curry-howard.md): function objects and the currying match checked in Step 5, and the two-stage model whose three values reappear in Step 6.
- [Directed graphs](../../04-Combinatorics%20and%20graphs/09-Graphs%20-%20Dots%20and%20Lines/06-directed-graphs-and-topological-order.md): vertices, arrows, sources and targets, the presheaf this card works on.

## Where this goes next

- [Elementary toposes](02-elementary-toposes-and-intuitionistic-logic.md): the next card. It takes finite limits, function objects and a subobject classifier as the definition of a topos, and reads the logic of $`\Omega`$.
- [Sites](03-sites-and-grothendieck-topologies.md): chooses which sieves count as covering, the first step from presheaves to sheaves.
- [Sheaves on a site](04-sheaves-on-a-site-and-sheafification.md): presheaves whose local pieces glue, and how to force any presheaf to glue.
- [Grothendieck toposes](05-grothendieck-toposes-and-geometric-morphisms.md): categories of sheaves, which have a subobject classifier built from closed sieves.
- [Simplicial sets](07-simplicial-sets-and-nerves.md): presheaves on the simplex category, and the nerve of an ordered set.

The question this card leaves open: which properties of sets, such as "every statement is true or false", survive in a category with a classifier like $`\Omega`$, and which fail?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Mac Lane, Saunders, and Ieke Moerdijk. *Sheaves in Geometry and Logic: A First Introduction to Topos Theory*. Springer, Universitext, 1992. [doi:10.1007/978-1-4612-0927-0](https://doi.org/10.1007/978-1-4612-0927-0). Chapter I: presheaf categories, sieves, the subobject classifier and the exponential formula of Step 5.
- Awodey, Steve. *Category Theory*. Oxford University Press, Oxford Logic Guides 49, 2006. [doi:10.1093/acprof:oso/9780198568612.001.0001](https://doi.org/10.1093/acprof:oso/9780198568612.001.0001). Chapter 8, "Categories of diagrams": set-valued functor categories, the Yoneda lemma, and function objects of presheaves.
- Johnstone, Peter T. *Sketches of an Elephant: A Topos Theory Compendium*, Volume 1. Oxford University Press, 2002. [doi:10.1093/oso/9780198534259.001.0001](https://doi.org/10.1093/oso/9780198534259.001.0001). Part A, "Toposes as categories", chapters A1 and A2: cartesian closed categories and the basic theory of toposes, with presheaf categories as the basic examples.

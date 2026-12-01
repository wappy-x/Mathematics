# Sites: a category with a rule for which families of arrows count as covers

[Syllabus](../../../SYLLABUS.md) → [Computability and complexity](../README.md) → [Toposes and Higher Categories](../README.md#s09) → Sites

---

## General Overview

Take a space with two points, a and b, that do not touch: every subset is open. Inside U = {a, b} there are four open sets: the empty set {}, {a}, {b} and U itself.

A sheaf asks one question again and again: do pieces of data on smaller open sets glue into one piece on U ([Sheaves](../../22-Algebraic%20geometry/05-Cohomology%20and%20the%20Hodge%20Conjecture/01-sheaves-in-outline.md))? To ask it, the sheaf must know which collections of smaller pieces **cover** U. Here {a} and {b} together cover U. The set {a} alone does not: it misses b.

On a space, "cover" means "the union is everything". Grothendieck needed covers where the pieces are not subsets at all. To count solutions of equations mod p, the useful pieces of a ring's space are maps that wrap round it, like a two-sheeted cover. So he moved the word "cover" into the category itself. A **site** is a category together with a rule, the **Grothendieck topology**, that says which families of arrows into each object cover it.

The rule is stated with **sieves**: families of arrows into U that are closed under shrinking. On U = {a, b} there are 6 sieves. Exactly 2 of them cover: the one built from {a} and {b}, and the one holding everything. Three axioms keep any such rule sane: everything covers itself, covers restrict to covers, and covers of covers are covers.

**A Grothendieck topology picks, for each object, which sieves of arrows into it count as covers, subject to three axioms; on the open sets of {a, b} the open-cover rule picks 2 of the 6 sieves on {a, b}, and the same axioms let a ring's etale maps cover it although they are not open subsets.**

**What kind of fact this is:** sieve, Grothendieck topology, site, pretopology and canonical topology are definitions. That the open-cover rule satisfies the three axioms is a theorem for every space, proved on this card in Why it works. The counts on {a, b} (6 sieves, 2 covering, 16 topologies, the canonical one equal to the open-cover rule) are theorems about this one site, proved by the code's exhaustive search. The facts about etale covers are stated with sources.

### The picture: the six sieves on {a, b}

```mermaid
flowchart BT
    S0["none: the empty sieve"] --> S1["{}"]
    S1 --> S2["{}, {a}"]
    S1 --> S3["{}, {b}"]
    S2 --> S4["{}, {a}, {b}<br/>covers"]
    S3 --> S4
    S4 --> S5["{}, {a}, {b}, {a,b}<br/>covers: the maximal sieve"]
```

Schematic. Each box is one sieve on {a, b}, listed by the open sets it holds. An arrow means "add members". Only the top two boxes reach both points, so only they cover.

---

## The formula

Reminders, one line each.

- **Category.** Objects and arrows $`f: A \to B`$ that compose, written $`g \circ f`$ ([Categories and functors](../07-Category%20Theory%20in%20Outline/01-categories-and-functors.md)).
- **Open sets as a category.** For a space X ([Topological space](../../17-Topology/02-Topological%20Spaces/01-topological-spaces-and-bases.md)), $`\mathcal{O}(X)`$ has the open sets as objects and one arrow $`V \to U`$ exactly when $`V \subseteq U`$.
- **Sieve.** A set S of arrows into U, closed under precomposing: if $`f: V \to U`$ is in S and $`g: W \to V`$ is any arrow, then $`f \circ g`$ is in S ([Presheaf categories](01-presheaf-toposes-and-the-subobject-classifier.md)). In $`\mathcal{O}(X)`$ this says: if V is in S, so is every open W inside V.

Now the new notation. The **maximal sieve** $`t_U`$ holds every arrow into U. For an arrow $`h: V \to U`$, the **pullback** of a sieve S on U is a sieve on V:

```math
h^*S = \{\, g : W \to V \;\text{ such that }\; h \circ g \in S \,\}
```

**Read it aloud:** pulling S back along h keeps the arrows into V that land in S once h is put after them.

In $`\mathcal{O}(X)`$, $`h^*S`$ is the members of S that lie inside V: the cover seen from V.

A **Grothendieck topology** J gives each object U a set $`J(U)`$ of sieves, called the **covering sieves**, with three axioms:

```math
\begin{aligned} &\text{(1) maximal: } t_U \in J(U) \\ &\text{(2) stability: } S \in J(U),\ h: V \to U \implies h^*S \in J(V) \\ &\text{(3) transitivity: } S \in J(U),\ R \text{ a sieve on } U,\ h^*R \in J(V) \text{ for every } h: V \to U \text{ in } S \implies R \in J(U) \end{aligned}
```

**Read it aloud:** everything covers itself; a cover of U, looked at from inside a smaller V, still covers V; and a sieve that covers each piece of some cover covers the whole.

A **site** is a pair $`(\mathcal{C}, J)`$: a small category and a Grothendieck topology on it. On a space, the **open-cover topology** is:

```math
S \in J(U) \iff \bigcup_{(V \to U) \in S} V = U
```

**Read it aloud:** a sieve covers U when the open sets in it, joined together, give all of U.

On U = {a, b} the sieve {}, {a}, {b} has union {a, b}, so it covers. The sieve {}, {a} has union {a}, so it does not.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`\mathcal{C}`$, $`\mathcal{O}(X)`$ | a small category (its objects form a set); the open sets of X as one | $`\mathcal{O}(X)`$, the open sets of {a, b} | more arrows: more sieves on each object |
| $`X`$ | a topological space | the two points a, b, every subset open | more points: more open sets |
| $`U`$, $`V`$, $`W`$ | objects; here open sets | U = {a, b}, V = {b} | bigger U: more sieves on it |
| $`f`$, $`g`$, $`h`$ | arrows; here inclusions | $`h: \{b\} \to \{a, b\}`$ | — |
| $`S`$, $`R`$ | sieves on U | S = {}, {a}, {b} | more members: closer to covering |
| $`t_U`$ | the maximal sieve on U | all four open sets | — |
| $`h^*S`$ | S pulled back along h | {}, {a} pulled back to {b} is {} alone | smaller V: fewer members survive |
| $`J`$, $`J(U)`$ | a topology; the covering sieves on U | $`J(\{a, b\})`$ has 2 sieves | bigger J: more covers, fewer sheaves |
| $`K`$ | a set of objects used to build a topology | {a} and {b} | bigger K: fewer covers |
| $`y(W)`$ | the presheaf of arrows into W | $`y(W)(V)`$ is one point if $`V \subseteq W`$, else empty | — |
| $`D(f)`$ | on a ring's spectrum, the points where the ring element f is not zero | D(2): every prime but 2 | more prime factors: smaller D(f) |
| $`\mathrm{Spec}\, A`$, $`p`$ | a ring A's spectrum, its prime ideals as points; p a prime number | $`\mathrm{Spec}\, \mathbb{Z}[1/2]`$: 0 and the odd primes; $`\mathbb{Z}[i]`$ adds $`i = \sqrt{-1}`$ | p mod 4 decides 1 or 2 points above p |

### When it holds

- **The maximal sieve must cover.** Drop axiom 1 and the rule "nothing covers" is allowed. The code finds it fails at the empty set first: even {} has no cover.
- **Covers must restrict.** A rule "half the points is enough" lets {}, {a} cover {a, b}. Pulled back to {b} it leaves only {}, which covers nothing there. Axiom 2 fails.
- **Covers of covers must cover.** A rule "one point may be missed" lets {}, {a} cover {a, b} and lets the empty sieve cover {a}. Axiom 3 then forces the empty sieve to cover {a, b}, missing 2 points. Small misses add up.
- **The empty sieve covers the empty set.** The union of no sets is {}. Refuse this and the rule is still a topology, with 5 covering sieves instead of 6. But it is no longer the canonical one, and a sheaf could then hold any data over {} instead of exactly one piece ([Sheaves on a site](04-sheaves-on-a-site-and-sheafification.md)).
- **Sieves, not lists.** The lists "{a}, {b}" and "{}, {a}, {b}" give the same sieve. A topology speaks about sieves so that two lists that reach the same pieces are one cover.

---

## Why it works

### Step 0: a cover is whatever reaches the pieces

The gluing question only cares which smaller pieces the data lives on. If data lives on {a}, it also lives on every open set inside {a}. So a cover should be recorded with everything it reaches, not as a list.

That is exactly a sieve: close the family under shrinking. Then the whole notion of "cover" can be said with arrows alone: an arrow into U, and arrows into its source. Nothing needs points, unions or subsets. That is why the same three axioms work for open sets and for ring maps.

### Step 1: list the sieves on {a, b}

The four open sets inside U are {}, {a}, {b} and U. Any choice of them is a family: $`2^4 = 16`$ families.

A sieve must be closed under shrinking. Holding {a} forces {}. Holding U forces everything. Running down the 16 families leaves 6:

| Sieve | Union of its members | Covers {a, b}? |
| --- | --- | --- |
| none | {} | no |
| {} | {} | no |
| {}, {a} | {a} | no |
| {}, {b} | {b} | no |
| {}, {a}, {b} | {a, b} | yes |
| all four | {a, b} | yes |

The same count on the smaller open sets: {} has 2 sieves (none, and {} itself), {a} has 3, {b} has 3. In all there are 2 + 3 + 3 + 6 = 14 sieves.

Covering sieves per open set: 2 on {}, 1 on {a}, 1 on {b}, 2 on {a, b}, so 6 in all. Both sieves on {} cover, because a union of no sets is already {}.

### Step 2: the open-cover rule passes the three axioms

The argument follows points. Axiom 1 holds since U is in its own maximal sieve. For axiom 2, a point of V lies in some member of the cover, and its overlap with V is a smaller member. For axiom 3, a point of U lies in some member V of S, and the pulled-back R covers V, so the point lies in a member of R.

<details>
<summary>Detailed proof: the open-cover rule is a Grothendieck topology on every space</summary>

Let X be any space, and let $`J(U)`$ be the sieves on U whose members' union is U.

**Axiom 1.** The maximal sieve holds U itself, so its union is U.

**Axiom 2.** Let S cover U and let $`V \subseteq U`$ be open. Then $`h^*S`$ is the set of members of S that lie inside V. Take a point x of V. Since S covers U, x lies in some member W of S. The overlap $`W \cap V`$ is open, lies inside W, so it is in S (sieves are closed under shrinking), and it lies inside V. So $`W \cap V`$ is in $`h^*S`$ and contains x. Every point of V is reached, so $`h^*S`$ covers V.

**Axiom 3.** Let S cover U, and let R be a sieve on U with $`h^*R`$ covering V for every member V of S. Take a point x of U. It lies in some member V of S. Since $`h^*R`$ covers V, x lies in some member W of $`h^*R`$, and W is a member of R. So the members of R reach every point of U, and R covers U.

</details>

On {a, b} the code also checks all three axioms by brute force: every sieve, every arrow, every pair of sieves.

### Step 3: pretopologies and coverages

Often a rule is easier to give as covering **families**, not sieves. A **pretopology** hands each object a set of covering families $`\{U_i \to U\}`$. For a space these are the open covers: open sets $`U_i`$ inside U whose union is U.

Its axioms copy the three above. An isomorphism alone is a cover. The pullback of a cover along any arrow is a cover; for open sets that pullback is $`\{U_i \cap V\}`$. Covers of the pieces of a cover together cover.

A pretopology needs pullbacks to exist in the category. A **coverage** asks less: a cover pulled back must only contain some cover. A pretopology generates a topology: a sieve covers when it contains a covering family. A coverage generates the smallest topology that contains those sieves. That may need covers of covers added, because a coverage need not contain them, and without them axiom 3 can fail. Different families can give the same covering sieve. The families {a}, {b} and {}, {a}, {b} both generate the sieve {}, {a}, {b}.

### Step 4: every topology on this site

A topology is a choice of covering sieves on each object. There are 14 sieves, so $`2^{14} = 16{,}384`$ possible choices. The code tries them all against the three axioms. Exactly 16 pass.

Each of the 16 has the same shape. Pick a set K of open sets. Then say that S covers U when S holds every member of K that lies inside U. There are $`2^4 = 16`$ choices of K, and the code checks that they give the same 16 topologies.

- K = {a}, {b} gives the open-cover rule. On {a, b} a cover must reach {a} and {b}. On {} nothing is required, so both sieves cover.
- K = all four open sets gives the smallest topology: only maximal sieves cover.
- K empty gives the largest: every sieve covers, even the empty sieve on {a, b}.

For the open-cover rule, K holds exactly the open sets that no family of smaller open sets can cover: {a} and {b}. The empty set is covered by the empty family, so it is not in K.

### Step 5: the canonical topology

Which of the 16 is the natural one? Ask that every **representable presheaf** be a sheaf. For an open set W, $`y(W)`$ gives one element over V when $`V \subseteq W`$ and nothing otherwise. It records the yes-or-no fact "V lies inside W" ([Presheaf categories](01-presheaf-toposes-and-the-subobject-classifier.md)).

For $`y(W)`$, the sheaf condition on a sieve S on U says: if every member of S lies inside W, then U lies inside W. That is "being inside W can be checked locally". The **canonical topology** is the largest topology where this holds for every W.

The code keeps the topologies that pass and joins their covering sieves. The result is exactly the open-cover rule. So the union rule is not a free choice: it is the most covers a space allows while "inside W" stays local. This holds for the open sets of every space (a standard fact, stated here without proof); the card checks it on this one site.

### Step 6: rings, where a cover is an equation or a map

**Zariski.** For a ring A, the open set $`D(f)`$ of its spectrum is where the ring element f is not zero ([The spectrum of a ring](../../22-Algebraic%20geometry/06-Schemes%20and%20Modern%20Language/02-spectrum-of-a-ring-and-schemes.md)). The family $`D(f_1), \dots, D(f_n)`$ covers when no prime ideal contains all the $`f_i`$. That is the same as one equation: $`1 = a_1 f_1 + \dots + a_n f_n`$ for some ring elements $`a_i`$.

For the whole numbers, D(2) misses only the prime 2 and D(3) misses only 3. Together they cover, and Euclid's algorithm finds the equation $`1 = (-1) \cdot 2 + 1 \cdot 3`$. As a site, the objects are rings like $`\mathbb{Z}[1/2]`$ and $`\mathbb{Z}[1/3]`$, the arrows are ring maps read backwards, and the cover is checked by algebra.

**Etale.** In the etale topology, a family of etale maps covers when together they reach every point ([Flat, smooth and etale](../../22-Algebraic%20geometry/08-Sheaf%20Cohomology%20and%20Differentials/03-flat-smooth-and-etale-morphisms.md)). An etale map looks locally like an isomorphism, but it need not be one-to-one.

Take $`\mathrm{Spec}\, \mathbb{Z}[i, 1/2] \to \mathrm{Spec}\, \mathbb{Z}[1/2]`$: the Gaussian integers over the whole numbers, with 2 inverted. Over a prime p the points above it come from the roots of $`x^2 + 1`$ mod p.

- When $`p \equiv 1 \pmod 4`$ there are two roots, so two points: 5, 13, 17, 29.
- When $`p \equiv 3 \pmod 4`$ there are no roots, so $`x^2 + 1`$ stays whole and gives one point: 3, 7, 11, 19, 23.
- For odd p the two roots never collide, since $`x^2 + 1`$ and its derivative $`2x`$ share no root. So the map is etale.

Every odd prime has a point above it, so this single map is a cover. It is 2-to-1 over some points and 1-to-1 over others. It is not an open subset, and no family of open subsets can do its job. Over this cover −1 has a square root, i. Over no non-empty open piece of $`\mathrm{Spec}\, \mathbb{Z}[1/2]`$ does it, since the functions there are fractions, and no fraction squares to −1.

Over p = 2 the root 1 is shared with $`2x`$: $`x^2 + 1 = (x + 1)^2`$ mod 2. The map is not etale there, which is why 2 was inverted.

The simplest such cover is $`\mathrm{Spec}\, \mathbb{C} \to \mathrm{Spec}\, \mathbb{R}`$: one point over one point. The Zariski topology of a one-point space has no cover but the point itself. The etale topology also sees $`\mathbb{C}`$, and a sheaf on it is a set together with an action of complex conjugation (a standard fact, stated without proof).

### Step 7: the house example

The graph shape has two objects, V and E, and arrows $`s, t: V \to E`$. Its presheaves are directed graphs ([Presheaf categories](01-presheaf-toposes-and-the-subobject-classifier.md)). It has 2 sieves on V and 5 on E: the 2 vertices and 5 edges of the truth-value graph. The code finds 4 topologies on it, one for each set K of objects, by the same two roads.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| open sets inside {a, b} | {}, {a}, {b}, {a, b} | 4 |
| families of them | $`2^4`$ | 16 |
| sieves on {a, b} | families closed under shrinking | 6 |
| sieves on {}, {a}, {b} | none or {}; and one more each | 2, 3, 3 |
| sieves in all | 2 + 3 + 3 + 6 | 14 |
| covering, per open set | union is the whole open set | 2, 1, 1, 2 |
| covering in all | 2 + 1 + 1 + 2 | 6 |
| rules tried | $`2^{14}`$ | 16,384 |
| topologies found | one per set K of open sets, $`2^4`$ | 16 |
| Zariski cover of $`\mathbb{Z}`$ by D(2), D(3) | (−1) × 2 + 1 × 3 | 1 |
| etale points over 3, 5, 7, 11, 13, 17, 19, 23, 29 | 2 if $`x^2 + 1`$ has a root mod p, else 1 | 1, 2, 1, 1, 2, 2, 1, 1, 2 |
| covering sieves on {a, b} | {}, {a}, {b} and all four | **2** |

Of the 6 ways to choose pieces of {a, b} closed under shrinking, exactly 2 can be glued over: the ones that reach both points.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Counting every family as a sieve | 16, not 6 | {a} without {} is not closed under shrinking |
| "Half the points cover" | axiom 2 fails: {}, {a} pulled back to {b} gives {} alone | a cover of {a, b} stops covering {b} |
| "One point may be missed" | axiom 3 fails: the empty sieve misses 2 points of {a, b} | two misses of one point add up |
| "No sieve covers" | axiom 1 fails at {} | not even U covers U |
| Refusing the empty sieve on {} | 5 covering sieves; a topology, not the canonical one | the union of no sets is {} |
| D(2), D(6) as a Zariski cover | 1 × 2 + 0 × 6 = 2, and the prime 2 is missed | 2 and 6 share the factor 2 |
| $`x^2 + 1`$ over p = 2 as etale | root 1 shared with $`2x`$ | a repeated root: not etale at 2 |

The code prints every row.

---

## Code, from first principles, and it actually runs

Nothing is imported. A small category is a list of arrows with a composition table, and a sieve is a bit mask of arrows. Every claim is reached by two independent roads. Sieves come from filtering all families and, separately, from closing every family up. Topologies come from brute force over all $`2^{14}`$ rules and, separately, from the 16 sets K. The open-cover rule is matched against the canonical topology found from the representables. Etale point counts come from searching for roots and from the rule "p mod 4".

### Python

```python
# Sites and Grothendieck topologies -- the check behind the card.  Nothing is imported.
# A small category is a list of arrows (dom, cod) with a table for "f after g"; a sieve
# is a set of arrows into one object, kept as a bit mask.  Every claim is reached twice:
# filter against close up, brute force against a formula, union rule against canonical.

def make_cat(names, arrows, comp):
    return names, arrows, [[comp(f, g) if arrows[f][0] == arrows[g][1] else -1
                            for g in range(len(arrows))] for f in range(len(arrows))]

def bits(m):
    return [i for i in range(m.bit_length()) if m >> i & 1]
def into(cat, c):
    return [f for f, (d, k) in enumerate(cat[1]) if k == c]
def families(cat, c):                      # every set of arrows into c, as masks
    fs = into(cat, c)
    return [sum(1 << fs[i] for i in range(len(fs)) if k >> i & 1) for k in range(1 << len(fs))]

def sieves(cat, c):                        # road one: keep the families closed under shrinking
    t = cat[2]
    return [m for m in families(cat, c)
            if all(t[f][g] < 0 or m >> t[f][g] & 1 for f in bits(m) for g in range(len(t)))]

def generated(cat, c):                     # road two: close every family up, drop repeats
    t = cat[2]
    return sorted({m | sum({1 << t[f][g] for f in bits(m) for g in range(len(t)) if t[f][g] >= 0})
                   for m in families(cat, c)})

def pullback(cat, s, f):                   # the arrows g into dom f with f after g in s
    return sum(1 << g for g in into(cat, cat[1][f][0]) if s >> cat[2][f][g] & 1)

def axioms(cat, J):                        # None if J is a topology, else the first failure
    objs = range(len(cat[0]))
    for c in objs:
        if sum(1 << f for f in into(cat, c)) not in J[c]:
            return ("1", c, 0, 0)
    for c in objs:
        for s in J[c]:
            for f in into(cat, c):
                if pullback(cat, s, f) not in J[cat[1][f][0]]:
                    return ("2", c, s, f)
        for s in J[c]:
            for r in sieves(cat, c):
                if r not in J[c] and all(pullback(cat, r, f) in J[cat[1][f][0]] for f in bits(s)):
                    return ("3", c, s, r)
    return None

def all_topologies(cat):                   # road one: try every choice of covering sieves
    pairs = [(c, s) for c in range(len(cat[0])) for s in sieves(cat, c)]
    found = []
    for k in range(1 << len(pairs)):
        J = [[s for i, (c2, s) in enumerate(pairs) if c2 == c and k >> i & 1] for c in range(len(cat[0]))]
        if axioms(cat, J) is None:
            found.append(J)
    return found

def from_objects(cat, K):                  # road two: S covers c when it holds every arrow from K
    return [[s for s in sieves(cat, c) if all(s >> f & 1 for f in into(cat, c) if K >> cat[1][f][0] & 1)]
            for c in range(len(cat[0]))]

OPEN = [0, 1, 2, 3]                        # open sets of {a, b} as point masks: {}, {a}, {b}, {a,b}
NAME = ["{}", "{a}", "{b}", "{a,b}"]
ARR = [(v, u) for u in OPEN for v in OPEN if v & ~u == 0]
X = make_cat(NAME, ARR, lambda f, g: ARR.index((ARR[g][0], ARR[f][1])))

def union(s):                              # the points lying in some member of a sieve
    return sum({p for f in bits(s) for p in (1, 2) if ARR[f][0] & p})
pts = lambda m: bin(m).count("1")          # how many points an open set holds
def rule(test):                            # covering sieves on each open set, by a test on (S, U)
    return [[s for s in sieves(X, c) if test(s, OPEN[c])] for c in range(4)]
def show(s):
    return "[" + ", ".join(NAME[ARR[f][0]] for f in bits(s)) + "]"
def canonical_ok(J):                       # y(W) a sheaf: members all inside W force U inside W
    return all((OPEN[c] | w) == w for c in range(4) for s in J[c] for w in OPEN
               if all((ARR[f][0] | w) == w for f in bits(s)))

cover = rule(lambda s, u: union(s) == u)
print("sieves on {a,b}: %d of %d families of its open subsets" % (len(sieves(X, 3)), len(families(X, 3))))
for s in sieves(X, 3):
    print("  %-24s covers {a,b}: %s" % (show(s), "yes" if s in cover[3] else "no"))
for c in range(4):
    print("open set %-6s %d sieves, %d covering" % (NAME[c], len(sieves(X, c)), len(cover[c])))
print("sieves in all: %d, covering in all: %d" % (sum(len(sieves(X, c)) for c in range(4)), sum(map(len, cover))))
print("open-cover rule passes the three axioms:", "yes" if axioms(X, cover) is None else "no")
tops = all_topologies(X)
by_d = [from_objects(X, K) for K in range(16)]
print("topologies on the site, by brute force over 2^14 rules: %d" % len(tops))
print("topologies built from a set of open sets K: %d, the same list: %s"
      % (len(by_d), "yes" if sorted(tops) == sorted(by_d) else "no"))
print("the open-cover rule is the one with K = {a}, {b}:", "yes" if by_d[2 | 4] == cover else "no")
good = [J for J in tops if canonical_ok(J)]
canon = [sorted({s for J in good for s in J[c]}) for c in range(4)]
print("canonical topology (largest with every y(W) a sheaf) equals the open-cover rule:",
      "yes" if canon == cover else "no")
no_empty = rule(lambda s, u: union(s) == u and s != 0)
print("refusing the empty sieve on {}: %d covering sieves, topology %s, canonical %s"
      % (sum(len(j) for j in no_empty), "yes" if axioms(X, no_empty) is None else "no",
         "yes" if no_empty == canon else "no"))
half = axioms(X, rule(lambda s, u: 2 * pts(union(s)) >= pts(u)))
print("mistake, half the points cover: axiom %s fails: %s on %s pulled back to %s gives %s"
      % (half[0], show(half[2]), NAME[half[1]], NAME[ARR[half[3]][0]], show(pullback(X, half[2], half[3]))))
most = axioms(X, rule(lambda s, u: pts(u) - pts(union(s)) <= 1))
print("mistake, one point may be missed: axiom %s fails: %s covers %s, locally %s does too, yet misses %d points"
      % (most[0], show(most[2]), NAME[most[1]], show(most[3]), pts(OPEN[most[1]]) - pts(union(most[3]))))
none = axioms(X, [[] for c in range(4)])
print("mistake, no sieve covers: axiom %s fails at %s" % (none[0], NAME[none[1]]))
GA = [(0, 0), (0, 1), (0, 1), (1, 1)]      # the graph shape: idV, s, t : V -> E, idE
G = make_cat(["V", "E"], GA, lambda f, g: g if f in (0, 3) else f)
gt, gd = all_topologies(G), [from_objects(G, K) for K in range(4)]
print("graph shape: sieves on V %d, on E %d; topologies %d by brute force, %d from sets of objects, same: %s"
      % (len(sieves(G, 0)), len(sieves(G, 1)), len(gt), len(gd), "yes" if sorted(gt) == sorted(gd) else "no"))
def euclid(a, b):                          # (x, y, g) with x*a + y*b = g = gcd(a, b)
    if b == 0:
        return (1, 0, a)
    x, y, g = euclid(b, a % b)
    return (y, x - (a // b) * y, g)

primes = [p for p in range(2, 50) if all(p % q for q in range(2, p))]
for f, g in [(2, 3), (2, 6)]:
    x, y, d = euclid(f, g)
    miss = [p for p in primes if f % p == 0 and g % p == 0]
    print("Zariski: D(%d), D(%d): %d*%d + %d*%d = %d; primes below 50 dividing both: %s"
          % (f, g, x, f, y, g, d, miss))
pts_brute = {p: 2 if any((x * x + 1) % p == 0 for x in range(p)) else 1 for p in primes[1:10]}
pts_mod4 = {p: 2 if p % 4 == 1 else 1 for p in primes[1:10]}
shared = {p: [x for x in range(p) if (x * x + 1) % p == 0 and 2 * x % p == 0] for p in primes[:10]}
print("etale: points of Spec Z[i] over p:", " ".join("%d:%d" % (p, pts_brute[p]) for p in primes[1:10]))
print("  roots of x^2 + 1 shared with its derivative 2x: p = 2 %s, odd p up to 29 %s"
      % (shared[2], sorted({x for p in primes[1:10] for x in shared[p]})))

assert all(sieves(X, c) == generated(X, c) for c in range(4)) and sieves(G, 1) == generated(G, 1)
assert [len(sieves(X, c)) for c in range(4)] == [2, 3, 3, 6] and [len(j) for j in cover] == [2, 1, 1, 2]
assert axioms(X, cover) is None and sorted(tops) == sorted(by_d) and len(tops) == 16
assert canon == cover and no_empty != canon and axioms(X, no_empty) is None
assert half[0] == "2" and most[0] == "3" and none[0] == "1"
assert [len(sieves(G, 0)), len(sieves(G, 1)), len(gt)] == [2, 5, 4]
assert euclid(2, 3) == (-1, 1, 1) and pts_brute == pts_mod4 and shared[2] == [1]
assert sorted(gt) == sorted(gd) and all(shared[p] == [] for p in primes[1:10])
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
sieves on {a,b}: 6 of 16 families of its open subsets
  []                       covers {a,b}: no
  [{}]                     covers {a,b}: no
  [{}, {a}]                covers {a,b}: no
  [{}, {b}]                covers {a,b}: no
  [{}, {a}, {b}]           covers {a,b}: yes
  [{}, {a}, {b}, {a,b}]    covers {a,b}: yes
open set {}     2 sieves, 2 covering
open set {a}    3 sieves, 1 covering
open set {b}    3 sieves, 1 covering
open set {a,b}  6 sieves, 2 covering
sieves in all: 14, covering in all: 6
open-cover rule passes the three axioms: yes
topologies on the site, by brute force over 2^14 rules: 16
topologies built from a set of open sets K: 16, the same list: yes
the open-cover rule is the one with K = {a}, {b}: yes
canonical topology (largest with every y(W) a sheaf) equals the open-cover rule: yes
refusing the empty sieve on {}: 5 covering sieves, topology yes, canonical no
mistake, half the points cover: axiom 2 fails: [{}, {a}] on {a,b} pulled back to {b} gives [{}]
mistake, one point may be missed: axiom 3 fails: [{}, {a}] covers {a,b}, locally [] does too, yet misses 2 points
mistake, no sieve covers: axiom 1 fails at {}
graph shape: sieves on V 2, on E 5; topologies 4 by brute force, 4 from sets of objects, same: yes
Zariski: D(2), D(3): -1*2 + 1*3 = 1; primes below 50 dividing both: []
Zariski: D(2), D(6): 1*2 + 0*6 = 2; primes below 50 dividing both: [2]
etale: points of Spec Z[i] over p: 3:1 5:2 7:1 11:1 13:2 17:2 19:1 23:1 29:2
  roots of x^2 + 1 shared with its derivative 2x: p = 2 [1], odd p up to 29 []
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Sites and Grothendieck topologies -- the same check as the Python, in Rust.  No crates.
// A small category is a list of arrows (dom, cod) with a table for "f after g"; a sieve
// is a set of arrows into one object, kept as a bit mask.  Every claim is reached twice:
// filter against close up, brute force against a formula, union rule against canonical.
type Top = Vec<Vec<u64>>;
struct Cat { n_obj: usize, arrows: Vec<(usize, usize)>, t: Vec<Vec<i64>> }

fn make_cat(n_obj: usize, arrows: Vec<(usize, usize)>, comp: &dyn Fn(usize, usize) -> usize) -> Cat {
    let n = arrows.len();
    let t = (0..n).map(|f| (0..n).map(|g| if arrows[f].0 == arrows[g].1 { comp(f, g) as i64 } else { -1 })
        .collect()).collect();
    Cat { n_obj, arrows, t }
}
fn bits(m: u64) -> Vec<usize> { (0..64).filter(|i| m >> i & 1 == 1).collect() }
fn yn(b: bool) -> &'static str { if b { "yes" } else { "no" } }
fn into(cat: &Cat, c: usize) -> Vec<usize> { (0..cat.arrows.len()).filter(|&f| cat.arrows[f].1 == c).collect() }
fn families(cat: &Cat, c: usize) -> Vec<u64> {     // every set of arrows into c, as masks
    let fs = into(cat, c);
    (0..1u64 << fs.len()).map(|k| (0..fs.len()).filter(|i| k >> i & 1 == 1).map(|i| 1u64 << fs[i]).sum()).collect()
}
fn sieves(cat: &Cat, c: usize) -> Vec<u64> {       // road one: keep the families closed under shrinking
    let n = cat.t.len();
    families(cat, c).into_iter().filter(|&m| bits(m).iter().all(|&f| (0..n)
        .all(|g| cat.t[f][g] < 0 || m >> cat.t[f][g] & 1 == 1))).collect()
}
fn generated(cat: &Cat, c: usize) -> Vec<u64> {    // road two: close every family up, drop repeats
    let n = cat.t.len();
    let mut out: Vec<u64> = Vec::new();
    for m in families(cat, c) {
        let mut x = m;
        for f in bits(m) { for g in 0..n { if cat.t[f][g] >= 0 { x |= 1u64 << cat.t[f][g] } } }
        if !out.contains(&x) { out.push(x) }
    }
    out.sort();
    out
}
fn pullback(cat: &Cat, s: u64, f: usize) -> u64 {  // the arrows g into dom f with f after g in s
    into(cat, cat.arrows[f].0).into_iter().filter(|&g| s >> cat.t[f][g] & 1 == 1).map(|g| 1u64 << g).sum()
}
fn axioms(cat: &Cat, j: &Top) -> Option<(&'static str, usize, u64, u64)> {  // None if a topology
    for c in 0..cat.n_obj {
        if !j[c].contains(&into(cat, c).iter().map(|&f| 1u64 << f).sum()) { return Some(("1", c, 0, 0)) }
    }
    for c in 0..cat.n_obj {
        for &s in &j[c] {
            for f in into(cat, c) {
                if !j[cat.arrows[f].0].contains(&pullback(cat, s, f)) { return Some(("2", c, s, f as u64)) }
            }
        }
        for &s in &j[c] {
            for r in sieves(cat, c) {
                if !j[c].contains(&r) && bits(s).iter().all(|&f| j[cat.arrows[f].0].contains(&pullback(cat, r, f))) {
                    return Some(("3", c, s, r));
                }
            }
        }
    }
    None
}
fn all_topologies(cat: &Cat) -> Vec<Top> {          // road one: try every choice of covering sieves
    let pairs: Vec<(usize, u64)> = (0..cat.n_obj).flat_map(|c| sieves(cat, c).into_iter().map(move |s| (c, s))).collect();
    let mut found = Vec::new();
    for k in 0..1u64 << pairs.len() {
        let j: Top = (0..cat.n_obj).map(|c| (0..pairs.len()).filter(|&i| pairs[i].0 == c && k >> i & 1 == 1)
            .map(|i| pairs[i].1).collect()).collect();
        if axioms(cat, &j).is_none() { found.push(j) }
    }
    found
}
fn from_objects(cat: &Cat, k: usize) -> Top {       // road two: S covers c when it holds every arrow from K
    (0..cat.n_obj).map(|c| sieves(cat, c).into_iter().filter(|&s| into(cat, c).iter()
        .all(|&f| k >> cat.arrows[f].0 & 1 == 0 || s >> f & 1 == 1)).collect()).collect()
}
fn euclid(a: i64, b: i64) -> (i64, i64, i64) {     // (x, y, g) with x*a + y*b = g = gcd(a, b)
    if b == 0 { return (1, 0, a) }
    let (x, y, g) = euclid(b, a % b);
    (y, x - (a / b) * y, g)
}

fn main() {
    let open: [u64; 4] = [0, 1, 2, 3];               // open sets of {a, b} as point masks
    let name = ["{}", "{a}", "{b}", "{a,b}"];
    let arr: Vec<(usize, usize)> = (0..4).flat_map(|u| (0..4).filter(move |v| v & !u == 0).map(move |v| (v, u))).collect();
    let a2 = arr.clone();
    let x = make_cat(4, arr.clone(), &move |f, g| a2.iter().position(|&p| p == (a2[g].0, a2[f].1)).unwrap());
    let union = |s: u64| -> u64 { [1u64, 2].iter().filter(|&&p| bits(s).iter().any(|&f| arr[f].0 as u64 & p != 0)).sum() };
    let pts = |m: u64| m.count_ones() as i64;
    let rule = |test: &dyn Fn(u64, u64) -> bool| -> Top {
        (0..4).map(|c| sieves(&x, c).into_iter().filter(|&s| test(s, open[c])).collect()).collect() };
    let show = |s: u64| format!("[{}]", bits(s).iter().map(|&f| name[arr[f].0]).collect::<Vec<_>>().join(", "));
    let canonical_ok = |j: &Top| (0..4).all(|c| j[c].iter().all(|&s| open.iter().all(|&w|
        !bits(s).iter().all(|&f| (arr[f].0 as u64 | w) == w) || (open[c] | w) == w)));

    let cover = rule(&|s, u| union(s) == u);
    println!("sieves on {{a,b}}: {} of {} families of its open subsets", sieves(&x, 3).len(), families(&x, 3).len());
    for s in sieves(&x, 3) { println!("  {:<24} covers {{a,b}}: {}", show(s), yn(cover[3].contains(&s))) }
    for c in 0..4 { println!("open set {:<6} {} sieves, {} covering", name[c], sieves(&x, c).len(), cover[c].len()) }
    println!("sieves in all: {}, covering in all: {}", (0..4).map(|c| sieves(&x, c).len()).sum::<usize>(),
             cover.iter().map(|j| j.len()).sum::<usize>());
    println!("open-cover rule passes the three axioms: {}", yn(axioms(&x, &cover).is_none()));
    let mut tops = all_topologies(&x);
    let mut by_d: Vec<Top> = (0..16).map(|k| from_objects(&x, k)).collect();
    let d_ab = by_d[2 | 4].clone();
    tops.sort(); by_d.sort();
    println!("topologies on the site, by brute force over 2^14 rules: {}", tops.len());
    println!("topologies built from a set of open sets K: {}, the same list: {}", by_d.len(), yn(tops == by_d));
    println!("the open-cover rule is the one with K = {{a}}, {{b}}: {}", yn(d_ab == cover));
    let good: Vec<&Top> = tops.iter().filter(|j| canonical_ok(j)).collect();
    let canon: Top = (0..4).map(|c| { let mut v: Vec<u64> = Vec::new();
        for j in &good { for &s in &j[c] { if !v.contains(&s) { v.push(s) } } } v.sort(); v }).collect();
    println!("canonical topology (largest with every y(W) a sheaf) equals the open-cover rule: {}", yn(canon == cover));
    let no_empty = rule(&|s, u| union(s) == u && s != 0);
    println!("refusing the empty sieve on {{}}: {} covering sieves, topology {}, canonical {}",
             no_empty.iter().map(|j| j.len()).sum::<usize>(), yn(axioms(&x, &no_empty).is_none()), yn(no_empty == canon));
    let half = axioms(&x, &rule(&|s, u| 2 * pts(union(s)) >= pts(u))).unwrap();
    println!("mistake, half the points cover: axiom {} fails: {} on {} pulled back to {} gives {}",
             half.0, show(half.2), name[half.1], name[arr[half.3 as usize].0], show(pullback(&x, half.2, half.3 as usize)));
    let most = axioms(&x, &rule(&|s, u| pts(u) - pts(union(s)) <= 1)).unwrap();
    println!("mistake, one point may be missed: axiom {} fails: {} covers {}, locally {} does too, yet misses {} points",
             most.0, show(most.2), name[most.1], show(most.3), pts(open[most.1]) - pts(union(most.3)));
    let none = axioms(&x, &vec![vec![]; 4]).unwrap();
    println!("mistake, no sieve covers: axiom {} fails at {}", none.0, name[none.1]);
    let ga = vec![(0, 0), (0, 1), (0, 1), (1, 1)];   // the graph shape: idV, s, t : V -> E, idE
    let g = make_cat(2, ga, &|f, g| if f == 0 || f == 3 { g } else { f });
    let mut gt = all_topologies(&g);
    let mut gd: Vec<Top> = (0..4).map(|k| from_objects(&g, k)).collect();
    gt.sort(); gd.sort();
    println!("graph shape: sieves on V {}, on E {}; topologies {} by brute force, {} from sets of objects, same: {}",
             sieves(&g, 0).len(), sieves(&g, 1).len(), gt.len(), gd.len(), yn(gt == gd));
    let primes: Vec<i64> = (2..50).filter(|&p| (2..p).all(|q| p % q != 0)).collect();
    for (f, h) in [(2i64, 3i64), (2, 6)] {
        let (a, b, d) = euclid(f, h);
        let miss: Vec<i64> = primes.iter().copied().filter(|&p| f % p == 0 && h % p == 0).collect();
        println!("Zariski: D({}), D({}): {}*{} + {}*{} = {}; primes below 50 dividing both: {:?}", f, h, a, f, b, h, d, miss);
    }
    let odd = &primes[1..10];
    let pts_brute: Vec<i64> = odd.iter().map(|&p| if (0..p).any(|x| (x * x + 1) % p == 0) { 2 } else { 1 }).collect();
    let pts_mod4: Vec<i64> = odd.iter().map(|&p| if p % 4 == 1 { 2 } else { 1 }).collect();
    let shared = |p: i64| -> Vec<i64> { (0..p).filter(|&x| (x * x + 1) % p == 0 && 2 * x % p == 0).collect() };
    let odd_shared: Vec<i64> = odd.iter().flat_map(|&p| shared(p)).collect();
    println!("etale: points of Spec Z[i] over p: {}",
             odd.iter().zip(&pts_brute).map(|(p, n)| format!("{}:{}", p, n)).collect::<Vec<_>>().join(" "));
    println!("  roots of x^2 + 1 shared with its derivative 2x: p = 2 {:?}, odd p up to 29 {:?}", shared(2), odd_shared);

    assert!((0..4).all(|c| sieves(&x, c) == generated(&x, c)) && sieves(&g, 1) == generated(&g, 1));
    assert!((0..4).map(|c| sieves(&x, c).len()).collect::<Vec<_>>() == vec![2, 3, 3, 6]
            && cover.iter().map(|j| j.len()).collect::<Vec<_>>() == vec![2, 1, 1, 2]);
    assert!(axioms(&x, &cover).is_none() && tops == by_d && tops.len() == 16);
    assert!(canon == cover && no_empty != canon && axioms(&x, &no_empty).is_none());
    assert!(half.0 == "2" && most.0 == "3" && none.0 == "1");
    assert!(sieves(&g, 0).len() == 2 && sieves(&g, 1).len() == 5 && gt.len() == 4);
    assert!(euclid(2, 3) == (-1, 1, 1) && pts_brute == pts_mod4 && shared(2) == vec![1]);
    assert!(gt == gd && odd_shared.is_empty());
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
sieves on {a,b}: 6 of 16 families of its open subsets
  []                       covers {a,b}: no
  [{}]                     covers {a,b}: no
  [{}, {a}]                covers {a,b}: no
  [{}, {b}]                covers {a,b}: no
  [{}, {a}, {b}]           covers {a,b}: yes
  [{}, {a}, {b}, {a,b}]    covers {a,b}: yes
open set {}     2 sieves, 2 covering
open set {a}    3 sieves, 1 covering
open set {b}    3 sieves, 1 covering
open set {a,b}  6 sieves, 2 covering
sieves in all: 14, covering in all: 6
open-cover rule passes the three axioms: yes
topologies on the site, by brute force over 2^14 rules: 16
topologies built from a set of open sets K: 16, the same list: yes
the open-cover rule is the one with K = {a}, {b}: yes
canonical topology (largest with every y(W) a sheaf) equals the open-cover rule: yes
refusing the empty sieve on {}: 5 covering sieves, topology yes, canonical no
mistake, half the points cover: axiom 2 fails: [{}, {a}] on {a,b} pulled back to {b} gives [{}]
mistake, one point may be missed: axiom 3 fails: [{}, {a}] covers {a,b}, locally [] does too, yet misses 2 points
mistake, no sieve covers: axiom 1 fails at {}
graph shape: sieves on V 2, on E 5; topologies 4 by brute force, 4 from sets of objects, same: yes
Zariski: D(2), D(3): -1*2 + 1*3 = 1; primes below 50 dividing both: []
Zariski: D(2), D(6): 1*2 + 0*6 = 2; primes below 50 dividing both: [2]
etale: points of Spec Z[i] over p: 3:1 5:2 7:1 11:1 13:2 17:2 19:1 23:1 29:2
  roots of x^2 + 1 shared with its derivative 2x: p = 2 [1], odd p up to 29 []
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves the three axioms for the open-cover rule on every space, and the sieve count on {a, b}.

- Take any space, where a sieve covers U when its open sets join to give all of U. Then the maximal sieve covers, covers restrict to covers, and covers of covers are covers.
- That rule is exactly the topology that Mathlib, Lean's maths library, already gives the open sets of every space.
- Take {a, b} with every subset open, and U = {a, b}. Then U has exactly 6 sieves, and exactly 2 of them cover.
- It checks the sums behind the worked numbers: 16 families, 14 sieves, 6 covering sieves in all, and $`2^{14} = 16{,}384`$ rules.
- It checks the Zariski equation $`(-1) \cdot 2 + 1 \cdot 3 = 1`$, and that 2 and 6 share the factor 2.
- It counts the roots of $`x^2 + 1`$: 2 mod 5, 13, 17 and 29, and none mod 3, 7, 11, 19 and 23.
- It checks that $`x^2 + 1`$ and $`(x + 1)^2`$ agree at both values of x mod 2.

The 16 topologies, the canonical topology, the broken rules and the graph shape are left to the Python and Rust checks.

```lean
-- Sites: on the open sets of any space, the rule "a sieve covers U when the union of its members is U" satisfies the three axioms of a Grothendieck topology, and on the discrete space {a, b} it picks 2 of the 6 sieves on {a, b}.
import Mathlib.CategoryTheory.Sites.Spaces
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.NormNum

open CategoryTheory TopologicalSpace

universe u

theorem open_cover_rule_iff_helper (X : Type u) [TopologicalSpace X]
    (U : Opens X) (S : Sieve U) :
    S ∈ Opens.grothendieckTopology X U ↔
      (⋃ (V : Opens X) (f : V ⟶ U) (_ : S f), (V : Set X)) = (U : Set X) := by
  rw [Opens.mem_grothendieckTopology]
  constructor
  · intro h
    apply Set.Subset.antisymm
    · simp only [Set.iUnion_subset_iff]
      intro V f _
      exact f.le
    · intro x hx
      obtain ⟨V, f, hf, hxV⟩ := h x hx
      simp only [Set.mem_iUnion]
      exact ⟨V, f, hf, hxV⟩
  · intro h x hx
    have hx' : x ∈ (⋃ (V : Opens X) (f : V ⟶ U) (_ : S f), (V : Set X)) := by
      rw [h]; exact hx
    simp only [Set.mem_iUnion] at hx'
    obtain ⟨V, f, hf, hxV⟩ := hx'
    exact ⟨V, f, hf, hxV⟩

/-- The open set of `Bool` coded by a pair of booleans (membership of `false`, of `true`). -/
def boolOpensOfPair (p : Bool × Bool) : Opens Bool :=
  ⟨{x | (bif x then p.2 else p.1) = true}, isOpen_discrete _⟩

theorem mem_boolOpensOfPair (p : Bool × Bool) (x : Bool) :
    x ∈ boolOpensOfPair p ↔ (bif x then p.2 else p.1) = true := Iff.rfl

theorem boolOpensOfPair_surjective (V : Opens Bool) : ∃ p, boolOpensOfPair p = V := by
  classical
  refine ⟨(decide (false ∈ V), decide (true ∈ V)), ?_⟩
  ext x
  cases x <;> simp [mem_boolOpensOfPair]

theorem boolOpensOfPair_le {p q : Bool × Bool} (h : boolOpensOfPair p ≤ boolOpensOfPair q) :
    (p.1 = true → q.1 = true) ∧ (p.2 = true → q.2 = true) :=
  ⟨fun h1 => h (x := false) h1, fun h2 => h (x := true) h2⟩

theorem boolOpensOfPair_le_of {p q : Bool × Bool}
    (h : (p.1 = true → q.1 = true) ∧ (p.2 = true → q.2 = true)) :
    boolOpensOfPair p ≤ boolOpensOfPair q := by
  intro x hx
  cases x
  · exact h.1 hx
  · exact h.2 hx

/-- Monotone (downward closed) codes for sieves on the top open set of `Bool`. -/
abbrev BoolSieveCode : Type :=
  {g : Bool × Bool → Bool // ∀ p q : Bool × Bool,
    (p.1 = true → q.1 = true) → (p.2 = true → q.2 = true) → g q = true → g p = true}

/-- The code of a sieve on the top open set of `Bool`. -/
noncomputable def boolSieveToCode (S : Sieve (⊤ : Opens Bool)) : BoolSieveCode := by
  classical
  exact ⟨fun p => decide (S (homOfLE (le_top : boolOpensOfPair p ≤ ⊤))), by
    intro p q h1 h2 hq
    simp only [decide_eq_true_eq] at hq ⊢
    have := S.downward_closed hq (homOfLE (boolOpensOfPair_le_of ⟨h1, h2⟩))
    exact this⟩

theorem boolSieveToCode_apply (S : Sieve (⊤ : Opens Bool)) (p : Bool × Bool) :
    (boolSieveToCode S).1 p = true ↔ S (homOfLE (le_top : boolOpensOfPair p ≤ ⊤)) := by
  classical
  unfold boolSieveToCode
  simp

theorem sieve_top_bool_iff (S : Sieve (⊤ : Opens Bool)) {V : Opens Bool} (f : V ⟶ ⊤) :
    S f ↔ ∃ p, boolOpensOfPair p = V ∧ (boolSieveToCode S).1 p = true := by
  constructor
  · intro hf
    obtain ⟨p, rfl⟩ := boolOpensOfPair_surjective V
    exact ⟨p, rfl, (boolSieveToCode_apply S p).2 (by convert hf; exact Subsingleton.elim _ _)⟩
  · rintro ⟨p, rfl, hp⟩
    have := (boolSieveToCode_apply S p).1 hp
    convert this; exact Subsingleton.elim _ _

theorem boolSieveToCode_bijective : Function.Bijective boolSieveToCode := by
  constructor
  · intro S T hST
    ext V f
    rw [sieve_top_bool_iff S f, sieve_top_bool_iff T f, hST]
  · intro g
    let T : Sieve (⊤ : Opens Bool) :=
      { arrows := fun {Y} _ => ∃ p, boolOpensOfPair p = Y ∧ g.1 p = true
        downward_closed := by
          rintro Y Z f ⟨p, rfl, hp⟩ h
          obtain ⟨q, rfl⟩ := boolOpensOfPair_surjective Z
          have hle := boolOpensOfPair_le h.le
          exact ⟨q, rfl, g.2 q p hle.1 hle.2 hp⟩ }
    refine ⟨T, ?_⟩
    apply Subtype.ext
    funext p
    apply Bool.eq_iff_iff.2
    rw [boolSieveToCode_apply]
    constructor
    · rintro ⟨q, hq, hgq⟩
      have h1 := boolOpensOfPair_le (le_of_eq hq)
      have h2 := boolOpensOfPair_le (le_of_eq hq.symm)
      have : q = p := Prod.ext (Bool.eq_iff_iff.2 ⟨h1.1, h2.1⟩) (Bool.eq_iff_iff.2 ⟨h1.2, h2.2⟩)
      subst this
      exact hgq
    · intro hp
      exact ⟨p, rfl, hp⟩

theorem bool_cover_iff (S : Sieve (⊤ : Opens Bool)) :
    (⋃ (V : Opens Bool) (f : V ⟶ ⊤) (_ : S f), (V : Set Bool)) = Set.univ ↔
      ∀ x : Bool, ∃ p : Bool × Bool, (boolSieveToCode S).1 p = true ∧
        (bif x then p.2 else p.1) = true := by
  have key := open_cover_rule_iff_helper Bool ⊤ S
  rw [Opens.coe_top] at key
  rw [← key, Opens.mem_grothendieckTopology]
  constructor
  · intro h x
    obtain ⟨V, f, hf, hx⟩ := h x trivial
    obtain ⟨p, rfl, hp⟩ := (sieve_top_bool_iff S f).1 hf
    exact ⟨p, hp, hx⟩
  · intro h x _
    obtain ⟨p, hp, hx⟩ := h x
    exact ⟨boolOpensOfPair p, homOfLE le_top, (boolSieveToCode_apply S p).1 hp, hx⟩

/-- The open-cover rule is a Grothendieck topology on every space: call a sieve S on an open
set U covering when the open sets in S, joined together, give all of U. Then (1) the maximal
sieve on U covers U; (2) if S covers U and h : V ⟶ U, the pullback h*S covers V; and (3) if S
covers U and R is a sieve on U whose pullback along every arrow h : V ⟶ U in S covers V, then R
covers U. -/
theorem open_cover_rule_is_grothendieck_topology (X : Type u) [TopologicalSpace X] :
    let covers : ∀ U : Opens X, Sieve U → Prop := fun U S =>
      (⋃ (V : Opens X) (f : V ⟶ U) (_ : S f), (V : Set X)) = (U : Set X)
    (∀ U : Opens X, covers U ⊤) ∧
    (∀ (U V : Opens X) (h : V ⟶ U) (S : Sieve U), covers U S → covers V (S.pullback h)) ∧
    (∀ (U : Opens X) (S R : Sieve U), covers U S →
      (∀ (V : Opens X) (h : V ⟶ U), S h → covers V (R.pullback h)) → covers U R) := by
  intro covers
  refine ⟨fun U => ?_, fun U V h S hS => ?_, fun U S R hS hR => ?_⟩
  · exact (open_cover_rule_iff_helper X U ⊤).1
      ((Opens.grothendieckTopology X).top_mem U)
  · exact (open_cover_rule_iff_helper X V _).1
      ((Opens.grothendieckTopology X).pullback_stable h
        ((open_cover_rule_iff_helper X U S).2 hS))
  · exact (open_cover_rule_iff_helper X U R).1
      ((Opens.grothendieckTopology X).transitive ((open_cover_rule_iff_helper X U S).2 hS) R
        (fun V h hh => (open_cover_rule_iff_helper X V _).2 (hR V h hh)))

/-- The open-cover rule is exactly Mathlib's Grothendieck topology of a space: a sieve S on U is
a covering sieve of `Opens.grothendieckTopology X` precisely when the union of its members is U. -/
theorem open_cover_rule_eq_opens_grothendieckTopology (X : Type u) [TopologicalSpace X]
    (U : Opens X) (S : Sieve U) :
    S ∈ Opens.grothendieckTopology X U ↔
      (⋃ (V : Opens X) (f : V ⟶ U) (_ : S f), (V : Set X)) = (U : Set X) := by
  exact open_cover_rule_iff_helper X U S

/-- On the two-point discrete space {a, b} (here `Bool`, every subset open), there are exactly
6 sieves on U = {a, b}, and exactly 2 of them cover U under the open-cover rule. -/
theorem discrete_two_points_six_sieves_two_covering :
    Nat.card (Sieve (⊤ : Opens Bool)) = 6 ∧
    Nat.card {S : Sieve (⊤ : Opens Bool) //
      (⋃ (V : Opens Bool) (f : V ⟶ ⊤) (_ : S f), (V : Set Bool)) = Set.univ} = 2 := by
  let e : Sieve (⊤ : Opens Bool) ≃ BoolSieveCode :=
    Equiv.ofBijective _ boolSieveToCode_bijective
  constructor
  · rw [Nat.card_congr e]
    rw [Nat.card_eq_fintype_card]
    decide
  · rw [Nat.card_congr (Equiv.subtypeEquiv (q := fun g : BoolSieveCode =>
      ∀ x : Bool, ∃ p : Bool × Bool, g.1 p = true ∧ (bif x then p.2 else p.1) = true)
      e (fun S => bool_cover_iff S))]
    rw [Nat.card_eq_fintype_card]
    decide

-- Worked numbers: 4 open sets give 2^4 = 16 families; 2 + 3 + 3 + 6 = 14 sieves; 2 + 1 + 1 + 2 = 6 covering.
example : 2 ^ 4 = 16 := by norm_num
example : 2 + 3 + 3 + 6 = 14 := by norm_num
example : 2 + 1 + 1 + 2 = 6 := by norm_num
example : 2 ^ 14 = 16384 := by norm_num
-- Zariski: D(2), D(3) cover Spec Z since (-1) * 2 + 1 * 3 = 1; D(2), D(6) do not, since gcd(2, 6) = 2.
example : (-1 : ℤ) * 2 + 1 * 3 = 1 := by norm_num
example : Int.gcd 2 6 = 2 := by decide
-- Etale: x^2 + 1 has 2 roots mod p for p = 5, 13, 17, 29 (p mod 4 = 1) and none for p = 3, 7, 11, 19, 23.
example : (Finset.univ.filter (fun x : ZMod 5 => x ^ 2 + 1 = 0)).card = 2 := by decide
example : (Finset.univ.filter (fun x : ZMod 13 => x ^ 2 + 1 = 0)).card = 2 := by decide
example : (Finset.univ.filter (fun x : ZMod 17 => x ^ 2 + 1 = 0)).card = 2 := by decide
example : (Finset.univ.filter (fun x : ZMod 29 => x ^ 2 + 1 = 0)).card = 2 := by decide
example : (Finset.univ.filter (fun x : ZMod 3 => x ^ 2 + 1 = 0)).card = 0 := by decide
example : (Finset.univ.filter (fun x : ZMod 7 => x ^ 2 + 1 = 0)).card = 0 := by decide
example : (Finset.univ.filter (fun x : ZMod 11 => x ^ 2 + 1 = 0)).card = 0 := by decide
example : (Finset.univ.filter (fun x : ZMod 19 => x ^ 2 + 1 = 0)).card = 0 := by decide
example : (Finset.univ.filter (fun x : ZMod 23 => x ^ 2 + 1 = 0)).card = 0 := by decide
-- Over p = 2, x^2 + 1 = (x + 1)^2: the root 1 is repeated, so the map is not etale there.
example : ∀ x : ZMod 2, x ^ 2 + 1 = (x + 1) ^ 2 := by decide

#print axioms open_cover_rule_is_grothendieck_topology
#print axioms open_cover_rule_eq_opens_grothendieckTopology
#print axioms discrete_two_points_six_sieves_two_covering
#print axioms open_cover_rule_iff_helper
#print axioms boolOpensOfPair
#print axioms mem_boolOpensOfPair
#print axioms boolOpensOfPair_surjective
#print axioms boolOpensOfPair_le
#print axioms boolOpensOfPair_le_of
#print axioms BoolSieveCode
#print axioms boolSieveToCode
#print axioms boolSieveToCode_apply
#print axioms sieve_top_bool_iff
#print axioms boolSieveToCode_bijective
#print axioms bool_cover_iff
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'open_cover_rule_is_grothendieck_topology' depends on axioms: [propext, Classical.choice, Quot.sound]
'open_cover_rule_eq_opens_grothendieckTopology' depends on axioms: [propext, Classical.choice, Quot.sound]
'discrete_two_points_six_sieves_two_covering' depends on axioms: [propext, Classical.choice, Quot.sound]
'open_cover_rule_iff_helper' depends on axioms: [propext, Classical.choice, Quot.sound]
'boolOpensOfPair' depends on axioms: [propext, Classical.choice, Quot.sound]
'mem_boolOpensOfPair' depends on axioms: [propext, Classical.choice, Quot.sound]
'boolOpensOfPair_surjective' depends on axioms: [propext, Classical.choice, Quot.sound]
'boolOpensOfPair_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'boolOpensOfPair_le_of' depends on axioms: [propext, Classical.choice, Quot.sound]
'BoolSieveCode' does not depend on any axioms
'boolSieveToCode' depends on axioms: [propext, Classical.choice, Quot.sound]
'boolSieveToCode_apply' depends on axioms: [propext, Classical.choice, Quot.sound]
'sieve_top_bool_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'boolSieveToCode_bijective' depends on axioms: [propext, Classical.choice, Quot.sound]
'bool_cover_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> Guess first, then run it.
> - **Only the maximal sieve covers.** Change the `cover` test to `lambda s, u: s == sum(1 << f for f in into(X, OPEN.index(u)))`. Guess first: is it a topology, and is it canonical? It covers 1 sieve on each open set, 4 in all, and passes the three axioms (it is K = all four open sets). It is not the canonical topology. The second assert stops the run, since it expects 2, 1, 1, 2 covering sieves.
> - **Strictly more than half.** In the `half` rule, change `>=` to `>`. Guess first: which axiom fails now? Axiom 1, at {}: the empty set has 0 points and 0 > 0 is false, so even its maximal sieve stops covering.
> - **A bigger Zariski cover.** Change `(2, 3)` to `(6, 35)`. Guess first: do D(6) and D(35) cover? Yes: Euclid finds 6 × 6 + (−1) × 35 = 1, and no prime below 50 divides both.

---

## The usual mistake

> [!warning]
> **Thinking a cover is a list of open subsets whose union is everything.** That is one topology on one kind of site. In general a cover is a sieve of arrows, chosen by a rule that only has to pass three axioms. On the etale site of $`\mathbb{Z}[1/2]`$, the single map from $`\mathbb{Z}[i, 1/2]`$ is a cover: it is 2-to-1 over 5, 13, 17 and 29 and 1-to-1 over 3, 7, 11, 19 and 23, and it is no open subset at all.
>
> - **Counting families instead of sieves.** The four open sets of {a, b} make 16 families, but only 6 are closed under shrinking.
> - **Forgetting that the empty sieve covers {}.** That gives 5 covering sieves, not 6. It is still a topology, but not the canonical one.
> - **"Most of U is enough."** Half the points breaks stability; missing one point breaks transitivity, since the empty sieve would then cover {a, b}.
> - **Any two basic opens cover.** D(2) and D(6) give 1 × 2 + 0 × 6 = 2, not 1: both miss the prime 2.

---

## Where you meet it in real life

- **Counting solutions mod p.** Grothendieck and his school built sites so that etale covers could carry cohomology for varieties over finite fields. That cohomology proved the Weil conjectures on point counts ([The Weil conjectures](../../22-Algebraic%20geometry/08-Sheaf%20Cohomology%20and%20Differentials/07-weil-conjectures-and-etale-cohomology.md)).
- **Moduli problems.** Families of curves or vector bundles are often defined etale-locally and then glued. The site says which local pieces are allowed; [Descent and stacks](06-descent-and-stacks.md) does the gluing.
- **Logic and set theory.** Cohen's forcing, which shows the continuum hypothesis cannot be proved from the usual axioms, can be read as sheaves on a poset of conditions with a "dense" topology (Mac Lane and Moerdijk, chapter VI).

> **Say it back**
> A sieve on an object is a family of arrows into it, closed under shrinking. A Grothendieck topology says which sieves cover, and it must let every object cover itself, keep covers when restricted, and accept covers of covers. On the open sets of {a, b} there are 6 sieves on {a, b}, and the open-cover rule picks 2. That rule is also the canonical one, the largest where "lies inside W" can be checked locally. On rings the same axioms let equations like 1 = (−1) × 2 + 1 × 3, and etale maps that are not subsets, count as covers.

---

## What this builds on

- [Presheaf categories](01-presheaf-toposes-and-the-subobject-classifier.md): sieves as the truth values of a presheaf category, and the 2 and 5 sieves of the graph shape.
- [Topological space](../../17-Topology/02-Topological%20Spaces/01-topological-spaces-and-bases.md): open sets, and unions of them, which give the first Grothendieck topology.
- [Sheaves](../../22-Algebraic%20geometry/05-Cohomology%20and%20the%20Hodge%20Conjecture/01-sheaves-in-outline.md): the gluing rule on a space, which needs to know what a cover is.
- [The spectrum of a ring](../../22-Algebraic%20geometry/06-Schemes%20and%20Modern%20Language/02-spectrum-of-a-ring-and-schemes.md): the open sets D(f), and why D(2), D(3) cover the whole numbers.
- [Flat, smooth and etale](../../22-Algebraic%20geometry/08-Sheaf%20Cohomology%20and%20Differentials/03-flat-smooth-and-etale-morphisms.md): etale maps, and $`x^2 + 1`$ being etale away from 2.

## Where this goes next

- [Sheaves on a site](04-sheaves-on-a-site-and-sheafification.md): the next card, which asks the gluing question for every covering sieve and repairs presheaves that fail it.
- [Grothendieck toposes](05-grothendieck-toposes-and-geometric-morphisms.md): the categories of sheaves on sites, and the maps between them.
- [Descent and stacks](06-descent-and-stacks.md): gluing whole categories of objects, not only sets of sections, along covers.
- [The Weil conjectures](../../22-Algebraic%20geometry/08-Sheaf%20Cohomology%20and%20Differentials/07-weil-conjectures-and-etale-cohomology.md): cohomology computed on the etale site, which counts points over finite fields.

A topology says which sieves cover, but not what data glues along them: which presheaves on a site are sheaves, and how is any presheaf made into one?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Mac Lane, Saunders, and Ieke Moerdijk. *Sheaves in Geometry and Logic*. Springer Universitext, 1992. [doi:10.1007/978-1-4612-0927-0](https://doi.org/10.1007/978-1-4612-0927-0). Chapter III defines sieves, Grothendieck topologies, bases and sites; chapter VI uses sheaves on a poset for forcing.
- Vistoli, Angelo. "Grothendieck topologies, fibered categories and descent theory", in Fantechi et al., *Fundamental Algebraic Geometry: Grothendieck's FGA Explained*. AMS Mathematical Surveys and Monographs 123, 2005. [doi:10.1090/surv/123](https://doi.org/10.1090/surv/123); free version [arXiv:math/0412512](https://arxiv.org/abs/math/0412512). Pretopologies, the Zariski and etale sites, and the canonical topology.
- Kashiwara, Masaki, and Pierre Schapira. *Categories and Sheaves*. Springer Grundlehren 332, 2006. [doi:10.1007/3-540-27950-4](https://doi.org/10.1007/3-540-27950-4). Chapter 16 treats Grothendieck topologies through local epimorphisms.
- Grothendieck, Alexander, and Jean-Louis Verdier. *Théorie des Topos et Cohomologie Etale des Schémas* (SGA 4), tome 1, with Michael Artin. Springer Lecture Notes in Mathematics 269, 1972. [doi:10.1007/BFb0081551](https://doi.org/10.1007/BFb0081551). The original definitions of sites, topologies and toposes.

# Hall subgroups and Schur-Zassenhaus: a normal subgroup of a finite group whose order is coprime to its index has a complement, and a finite solvable group has subgroups of every such order

[Syllabus](../../../SYLLABUS.md) → [Algebraic and analytic number theory](../README.md) → [Finite and Abelian Groups in Depth](../README.md#s10) → Hall subgroups and Schur-Zassenhaus

---

## General Overview

A regular tetrahedron can be turned onto itself in 12 ways, doing nothing included. As shuffles of its corners 1, 2, 3, 4 they are A4, the 12 even shuffles ([The Sylow theorems](../../03-Algebra/08-Groups/11-sylow-theorems.md)). Three are half turns about an axis through the midpoints of two opposite edges. With doing nothing they form the Klein group V, of size 4. V is normal: relabelling the corners turns a half turn into a half turn.

The other 8 turns are third turns about an axis through a corner. Corner 4's axis gives three turns: e (doing nothing), (123) and (132). Every one of the 12 turns is exactly one turn about corner 4's axis, followed by exactly one member of V: 4 × 3 = 12, nothing missed, nothing twice. So A4 is V glued to a group of size 3: a semidirect product, in the sense of [Semidirect products](../../03-Algebra/08-Groups/12-semidirect-products.md). The group of size 3 is a **complement** to V.

That was no accident. V has 4 members and 3 cosets (slid copies of V), and 4 and 3 share no factor. The **Schur-Zassenhaus theorem** says such coprime sizes always give a complement, and all complements are relabellings of one another. In A4 each corner gives one, so there are four.

**Hall's theorem** turns this into a supply of subgroups. In a solvable group, take any set of primes. Then there is a subgroup whose size is the whole part of the group's size made of those primes. Every group of 30 members is solvable: it has a normal cyclic subgroup of 15 with a quotient of 2, as [Transfer](03-transfer-and-burnsides-normal-complement-theorem.md) proves. So every group of 30 has subgroups of sizes 15, 6 and 10. The 30 symmetries of a regular 15-gon are one such group. A5, the 60 even shuffles of five things, has A4 (size 12) inside it but nothing of size 15 or 20. That fits, because A5 is not solvable.

**When a normal subgroup's size shares no factor with its number of cosets, the group splits as that subgroup glued to a complement, and in a solvable group this gives, for every set of primes, a subgroup holding the full part of the order made of those primes, all such subgroups being conjugate.**

**What kind of fact this is:** theorems. Schur-Zassenhaus existence is proved on this card in full. Conjugacy of complements is proved when N or G/N is solvable; the general case rests on the Feit-Thompson theorem, stated with a source. Hall's existence and conjugacy theorems are proved for solvable groups; Hall's converse is stated with a source. The code checks all of them on four small groups, which is evidence about those groups only.

### The picture: V and its four complements in A4

```mermaid
flowchart TB
    G["A4: 12 turns of a tetrahedron<br/>12 = 4 x 3"]
    G -->|"normal, size 4"| V["V: e and the 3 half turns"]
    G -->|"complement, size 3"| C4["axis through corner 4<br/>&lt;(123)&gt;"]
    G --> C3["corner 3: &lt;(124)&gt;"]
    G --> C2["corner 2: &lt;(134)&gt;"]
    G --> C1["corner 1: &lt;(234)&gt;"]
    C4 -.->|"relabel by (12)(34)"| C3
```

Each complement meets V only in e, and together with V it gives all 12 turns.

---

## The formula

From earlier cards: $`\lvert G\rvert`$ is a group's size, $`[G:N]`$ its number of cosets of N (the **index**), and a **normal** subgroup N is one every relabelling $`g N g^{-1}`$ leaves in place, so that the cosets form the quotient group $`G/N`$ ([The isomorphism theorems](../../03-Algebra/08-Groups/09-isomorphism-theorems-and-correspondence.md)). Shuffles combine right one first. A group is **solvable** when its composition factors are all clocks of prime size, Z mod p for a prime p ([Composition series](../../03-Algebra/08-Groups/14-composition-series-and-jordan-holder.md)). The one-member group is written 1.

A **complement** to N is a subgroup H that meets N only in the identity and fills G with it:

```math
\gcd\big(\lvert N\rvert,\, [G:N]\big) = 1 \;\Longrightarrow\; \text{some subgroup } H \text{ has } H \cap N = 1 \text{ and } NH = G
```

**Read it aloud:** if the size of a normal subgroup shares no factor with its index, then some subgroup meets it only in the identity and, multiplied with it, gives the whole group.

Then $`\lvert H\rvert = [G:N]`$, H picks exactly one member from each coset, and G is the semidirect product $`N \rtimes H`$.

For a set $`\pi`$ (pi) of primes, $`\lvert G\rvert_\pi`$ is the part of $`\lvert G\rvert`$ made of primes in $`\pi`$: for 30 and $`\pi = \{3, 5\}`$ it is 15. A subgroup of exactly that size is a **Hall $`\pi`$-subgroup**. A subgroup whose size and index share no factor is a Hall subgroup for the primes dividing its size.

```math
G \text{ finite and solvable} \;\Longrightarrow\; \text{for every } \pi, \text{ a subgroup } H \text{ has } \lvert H\rvert = \lvert G\rvert_\pi, \text{ and any two such are conjugate}
```

**Read it aloud:** in a finite solvable group, for every set of primes there is a subgroup whose size is the whole part of the group's size made of those primes, and any two of them are relabellings of each other.

The proof's tool is a **transversal**: a choice of one member $`t_c`$ from each coset c of N. The **difference** of two transversals S and T multiplies the gaps coset by coset:

```math
d(S, T) = \prod_{\text{cosets } c} s_c \, t_c^{-1}
```

**Read it aloud:** in each coset, step from T's choice to S's choice; multiply all the steps together.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`G`$, $`\lvert G\rvert`$ | a finite group; its size | A4; 12 | — |
| $`N`$ | a normal subgroup | V, size 4 | — |
| $`[G:N]`$, $`m`$ | the index: how many cosets N has | 3 | more cosets per transversal |
| $`H`$, $`K`$ | complements, or Hall subgroups | $`\langle(123)\rangle`$, the turns about corner 4 | — |
| $`H \cap N`$, $`NH`$ | the shared members; all products $`xh`$ | e alone; all 12 | — |
| $`\langle x \rangle`$ | the subgroup made by repeating $`x`$ | $`\langle(123)\rangle`$ = e, (123), (132) | — |
| $`g H g^{-1}`$ | H relabelled by g: a **conjugate** | (12)(34) sends $`\langle(123)\rangle`$ to $`\langle(124)\rangle`$ | — |
| $`S`$, $`T`$, $`T_0`$; $`s_c`$, $`t_c`$; $`\omega`$ | transversals; their choices in coset c; a class of equivalent transversals | $`4^3 = 64`$ transversals in 4 classes | — |
| $`d(S, T)`$ | the difference, a member of N | the cube of n, for $`S = nT`$ | — |
| $`\pi`$, $`\lvert G\rvert_\pi`$ | a set of primes; the matching part of the size | $`\{3, 5\}`$ and 15 in a group of 30 | more primes, a bigger Hall subgroup |
| $`p`$, $`q`$; $`P`$, $`Q`$, $`A`$; $`N_G(P)`$, $`Z(P)`$; $`M`$, $`L`$ | in the proofs: primes; a Sylow subgroup, a q-subgroup, an abelian normal p-subgroup; the members relabelling P into itself (its **normaliser**), the members commuting with all of P (its **centre**); intermediate subgroups | — | — |
| D15, S4, A5 | the 15-gon's 30 symmetries; all 24 shuffles of 4; the 60 even shuffles of 5 | sizes 30, 24, 60 | — |

### When it holds

- **Coprime sizes.** On the 4-clock, $`N = \{0, 2\}`$ has size 2 and index 2. No complement exists: the only subgroup of size 2 is N itself.
- **Coprime sizes, for conjugacy too.** In V, the subgroup $`\langle(12)(34)\rangle`$ has two complements of size 2. V is abelian, so relabelling moves nothing, and the two are not conjugate.
- **A solvable group, for Hall.** A5 has no subgroup of size 15 or 20, so Hall's theorem fails for $`\pi = \{3, 5\}`$ and $`\{2, 5\}`$.
- **The full part of the size, not any divisor.** A4 is solvable and 6 divides 12, yet A4 has no subgroup of size 6: 6 is not $`\lvert A4\rvert_\pi`$ for any $`\pi`$, since the 2-part of 12 is 4.
- **A finite group.** Every proof below counts members.

---

## Why it works

### Step 0: average all the transversals

A complement is a transversal that happens to be closed under combining. There are many transversals, $`4^3 = 64`$ in A4, and most are not subgroups. The plan is to average them all.

Averaging m things means dividing by m. Inside N, "dividing by m" means taking an m-th root. That is possible exactly because m shares no factor with $`\lvert N\rvert`$. Coprimality is the license to average.

When N is abelian (any two members commute), the average can be made precise. Steps 1 to 3 do that. Step 4 reduces any N to this case.

### Step 1: the difference between two transversals

Let N be abelian. If $`s_c`$ and $`t_c`$ lie in the same coset $`Nt`$, then $`s_c t_c^{-1}`$ lies in N. So $`d(S, T)`$ is a member of N. Since N is abelian the order of the product does not matter, and the steps chain like differences of positions:

```math
d(S, T)\, d(T, U) = d(S, U), \qquad d(T, T) = 1
```

Call S and T **equivalent** when $`d(S, T) = 1`$. This sorts the transversals into classes. In A4 with $`T_0`$ = e, (132), (123), the 64 transversals fall into 4 classes of 16.

### Step 2: G moves the classes, and N moves them freely

A member g sends a transversal T to $`gT`$, every choice multiplied by g. This is again a transversal, because $`g N t = N g t`$ (N is normal), so g permutes the cosets. Differences are relabelled, $`d(gS, gT) = g\, d(S, T)\, g^{-1}`$, so equivalent transversals stay equivalent. G permutes the classes.

For n in N, each of the m cosets contributes $`n t_c t_c^{-1} = n`$:

```math
d(nT, T) = n^m
```

Now coprimality enters. Write $`am + b\lvert N\rvert = 1`$ with integers a and b, which may be negative (Euclid's algorithm). Then $`n = (n^m)^a`$, because $`n^{\lvert N\rvert} = 1`$. So $`n \mapsto n^m`$ is a bijection of N. Hence N moves any class to every class exactly once. There are exactly $`\lvert N\rvert`$ classes, and only the identity of N fixes one. In A4, m = 3 and every member of V is its own cube.

### Step 3: the members that fix a class form a complement

Fix a class $`\omega`$ (omega) and let H be the members of G that keep it in place.

- **H meets N only in 1,** since no other member of N fixes a class.
- **NH is all of G.** For any g, the class $`g\omega`$ equals $`n\omega`$ for some n in N, so $`n^{-1}g`$ fixes $`\omega`$ and $`g = n \cdot n^{-1}g`$.

So H is a complement. In A4 the class of $`T_0`$ is fixed by $`\langle(123)\rangle`$ and the class of $`(12)(34)T_0`$ by $`\langle(124)\rangle`$.

**Conjugacy comes free.** A complement K is itself a transversal, and $`kK = K`$ for k in K, so K fixes the class of K. G moves the $`\lvert N\rvert`$ classes around one orbit, so each class is fixed by exactly $`\lvert G\rvert / \lvert N\rvert = m = \lvert K\rvert`$ members. So K is the whole fixer of its class. That class is $`n\omega`$ for some n in N, whose fixer is $`nHn^{-1}`$. Hence $`K = nHn^{-1}`$. In A4 the four complements are the conjugates of one by the members of V.

### Step 4: any normal N, by induction and the Frattini argument

The general case peels N down to an abelian piece, using Sylow subgroups. Pick a prime p dividing $`\lvert N\rvert`$ and a Sylow p-subgroup P of N. Since p does not divide m, P is a Sylow subgroup of G too.

The **Frattini argument**, proved in [p-groups and nilpotent groups](01-p-groups-nilpotent-groups-and-the-frattini-subgroup.md), gives $`G = N \cdot N_G(P)`$: any relabelling of P lands inside N, and Sylow's conjugacy inside N brings it back. Then either P's normaliser is smaller than G, and induction runs inside it, or P is normal in G. Then its centre is a nontrivial abelian normal subgroup ([p-groups and nilpotent groups](01-p-groups-nilpotent-groups-and-the-frattini-subgroup.md)). Induction above the centre, then Steps 1 to 3 inside it, finish the job.

<details>
<summary>Detailed proof: Schur-Zassenhaus existence for every finite group</summary>

Induct on $`\lvert G\rvert`$. If N = 1, take H = G. Otherwise pick p and P as above.

**Frattini.** $`G = N \cdot N_G(P)`$, as proved on the earlier card.

**Case A: $`M = N_G(P)`$ is smaller than G.** $`N \cap M`$ is normal in M, and by the diamond theorem

$`\displaystyle M/(N \cap M) \cong NM/N = G/N,`$

so $`N \cap M`$ has index m in M, coprime to its size. Induction gives K in M of size m. Then $`K \cap N`$ has size dividing both m and $`\lvert N\rvert`$, so it is 1, and $`\lvert NK\rvert = \lvert N\rvert m = \lvert G\rvert`$.

**Case B: P is normal in G.** Its centre $`Z = Z(P)`$ is not 1, since P is a p-group. Every relabelling of P keeps Z (Z is **characteristic** in P), and every $`g(\,\cdot\,)g^{-1}`$ relabels P, so Z is normal in G. In $`G/Z`$, the normal subgroup $`N/Z`$ has index m, coprime to its size; induction gives $`L/Z`$ of size m. Inside L, the abelian normal subgroup Z has index m, coprime to $`\lvert Z\rvert`$, so Steps 1 to 3 give K in L of size m. As in Case A, $`K \cap N = 1`$ and $`NK = G`$.

</details>

### Step 5: conjugacy of complements in general

Step 3 proved conjugacy when N is abelian. The same induction extends it to a solvable N, peeling off an abelian piece at a time. A separate induction, using a Sylow subgroup of a normal piece of $`G/N`$, covers a solvable $`G/N`$.

That covers every case, by a deep theorem. Two coprime sizes cannot both be even, so N or $`G/N`$ has odd size. The **Feit-Thompson theorem** (1963) says every group of odd size is solvable ([Finite simple groups in outline](06-finite-simple-groups-in-outline.md)). So complements are always conjugate, but the general proof leans on a famously long 1963 paper that this card does not reproduce.

<details>
<summary>Detailed proof: complements are conjugate when N or G/N is solvable</summary>

Let H and K be complements of N in G, both of size m.

**N solvable.** Induct on $`\lvert N\rvert`$. If N is abelian, Step 3 applies. Otherwise the last nontrivial term A of N's commutator chain is abelian, is kept by every relabelling of N, and so is normal in G, with 1 < A < N. In $`G/A`$, both $`HA/A`$ and $`KA/A`$ are complements of $`N/A`$; by induction $`gHAg^{-1} = KA`$ for some g. Now $`gHg^{-1}`$ and K are both complements of the abelian A inside KA, so Step 3 makes them conjugate.

**G/N solvable.** Induct on $`\lvert G\rvert`$. Some prime q gives a nontrivial normal q-subgroup $`M/N`$ of $`G/N`$ (a Sylow subgroup of the last nontrivial term of its commutator chain). As q does not divide $`\lvert N\rvert`$, and H meets each coset of N once, $`M \cap H`$ and $`M \cap K`$ are Sylow q-subgroups of M. Sylow conjugacy lets us replace H by a conjugate with $`M \cap H = M \cap K = Q`$. Q is normal in H and in K, since M is normal in G, so both lie in $`N_G(Q)`$. If $`N_G(Q)`$ is smaller than G, H and K are complements of $`N \cap N_G(Q)`$ there, and induction applies. If Q is normal in G, then $`H/Q`$ and $`K/Q`$ are complements of $`NQ/Q`$ in $`G/Q`$, and induction applies again.

</details>

### Step 6: Hall's theorem, by peeling off one prime

In a solvable group G, the last nontrivial term of the commutator chain is abelian and normal. Its Sylow p-subgroup A, for some prime p, is then a nontrivial abelian normal p-subgroup of G. Divide by A and use induction.

- **p in $`\pi`$.** The Hall subgroup of $`G/A`$ pulls back to one of G.
- **p not in $`\pi`$.** It pulls back to a group K of size $`\lvert G\rvert_\pi \lvert A\rvert`$. There A is normal with coprime index, and Schur-Zassenhaus hands over a complement of size $`\lvert G\rvert_\pi`$.

Conjugacy runs the same induction, with Step 3's conjugacy in the second case.

<details>
<summary>Detailed proof: Hall subgroups exist and are conjugate in a solvable group</summary>

Induct on $`\lvert G\rvert`$, with A as above. The quotient $`G/A`$ is solvable and smaller, so it has a Hall $`\pi`$-subgroup $`K/A`$.

**Existence.** If p is in $`\pi`$, then $`\lvert K\rvert = \lvert K/A\rvert\,\lvert A\rvert = \lvert G\rvert_\pi`$. If not, $`\lvert K\rvert = \lvert G\rvert_\pi \lvert A\rvert`$ with $`\lvert A\rvert`$ coprime to $`\lvert G\rvert_\pi`$, and Schur-Zassenhaus gives a complement of A in K, of size $`\lvert G\rvert_\pi`$.

**Conjugacy.** Let $`H_1`$, $`H_2`$ be Hall $`\pi`$-subgroups. If p is in $`\pi`$, then $`H_iA`$ has a size made of primes in $`\pi`$ and contains $`H_i`$, which is already as large as that allows, so A lies in $`H_i`$. The $`H_i/A`$ are Hall in $`G/A`$, conjugate by induction, so the $`H_i`$ are conjugate. If p is not in $`\pi`$, then $`H_i \cap A = 1`$ and $`H_iA/A`$ is Hall in $`G/A`$. Induction gives g with $`gH_1Ag^{-1} = H_2A`$. Then $`gH_1g^{-1}`$ and $`H_2`$ are complements of the abelian A in $`H_2A`$, conjugate by Step 3.

</details>

### Step 7: Hall's converse, stated

Philip Hall proved the reverse in 1937. If a finite group has a Hall $`p'`$-subgroup (one whose index is the full power of p) for every prime p, it is solvable. The proof needs Burnside's theorem that a group of size $`p^a q^b`$ is solvable, so the card states it with a source.

A5 shows the converse at work. Its size is 60 = 4 × 3 × 5. It has a Hall subgroup for $`\{2, 3\}`$: A4, size 12, index 5. Since A5 is not solvable, the converse says at least one Hall $`p'`$-subgroup must be missing. Two are: none for $`\{3, 5\}`$ (index 4) and none for $`\{2, 5\}`$ (index 3). The checks confirm that by two roads: A5 has no member of order 15, so no cyclic group of 15, and every group of size 15 is cyclic by Sylow; and a group of 20 would need a normal Sylow 5-subgroup, whose normaliser in A5 has only 10 members.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| sizes in A4 | 12 turns; V has 4; index 12 / 4 | 3 |
| coprime? | 4 and 3 share no factor | yes |
| cubing on V | a half turn done 3 times is the half turn | each member is its own cube |
| transversals | one choice from each of 3 cosets of 4 | $`4^3 = 64`$ |
| classes | 64 sorted by difference from $`T_0`$ | 4 classes of 16 |
| fixer of $`T_0`$'s class | turns keeping it | $`\langle(123)\rangle`$ |
| fixer of $`(12)(34)T_0`$'s class | the same, relabelled | $`\langle(124)\rangle`$ |
| all complements | one per class | **4, all conjugate by V** |
| Hall subgroups of D15 | sizes 6, 10, 15 | 5, 3 and 1 of them |
| Hall subgroups of A5 | sizes 12, 20, 15 | 5, **0** and **0** |

The class average picks out a turn group of 3 that meets V only in e, and the four corners give the four answers: A4 = V glued to $`\langle(123)\rangle`$.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Drop coprimality: 4-clock over $`\{0, 2\}`$ | 0 complements | sizes 2 and 2 share the factor 2 |
| Expect conjugacy without coprimality: V over $`\langle(12)(34)\rangle`$ | 2 complements, not conjugate | V is abelian, so relabelling moves nothing |
| Drop solvability: Hall sizes 15 and 20 in A5 | 0 and 0 subgroups | A5 is simple and not solvable |
| Take any divisor for a Hall size: 6 in A4 | 0 subgroups | the 2-part of 12 is 4, not 2 |

The code prints all four.

---

## Code, from first principles, and it actually runs

The scripts build the groups as shuffles and take three roads to the complements of V in A4. Road 1 is the proof itself: sort the 64 transversals into classes by their difference and read off what fixes each class. Road 2 is brute force: close every pair of members into the subgroup they make and keep those of size 3 meeting V in e. Road 3 relabels one complement by every member of V. Every subgroup of these small groups is made by two members, so road 2 sees them all: each is cyclic, dihedral (the Klein group and S3 included), A4, S4 or A5, and each of those has two generators. For the Hall subgroups of D15, S4 and A5, the found count is set beside the number of conjugates of the first one: equal means one conjugacy class. The commutator chain, run to the bottom, tests solvability.

### Python

```python
# Hall subgroups and Schur-Zassenhaus -- the check behind the card.  Standard
# library only.  Shuffles are tuples p, p[i] = where point i goes; p*q does q
# first.  Road 1 builds complements by averaging transversals (the proof);
# road 2 finds every subgroup by brute force over pairs of generators; road 3
# counts the conjugates of one subgroup.  All three must agree.
from itertools import permutations, product

def mul(p, q): return tuple(p[i] for i in q)
def inv(p):
    r = [0] * len(p)
    for i, x in enumerate(p): r[x] = i
    return tuple(r)
def closure(gens):                           # the subgroup a set of shuffles makes
    e = tuple(range(len(gens[0]))); out, todo = {e}, [e]
    while todo:
        x = todo.pop()
        for g in gens:
            y = mul(g, x)
            if y not in out: out.add(y); todo.append(y)
    return frozenset(out)
def even(p): return sum(p[i] > p[j] for i in range(len(p)) for j in range(i + 1, len(p))) % 2 == 0
def cyc(p):                                  # cycle notation, points 1 to n
    seen, s = set(), ""
    for i in range(len(p)):
        if i in seen or p[i] == i: continue
        c, j = [], i
        while j not in seen: seen.add(j); c.append(str(j + 1)); j = p[j]
        s += "(" + "".join(c) + ")"
    return s or "e"
def gen(H): return "<" + cyc(min(x for x in H if x != tuple(range(len(x))))) + ">"
def subgroups(G, k):                         # road 2: every subgroup made by two members
    return sorted({H for a in G for b in G for H in [closure([a, b])] if len(H) == k}, key=sorted)
def conjugates(G, H): return {frozenset(mul(mul(g, h), inv(g)) for h in H) for g in G}
def derived(G):                              # sizes down the commutator chain
    sizes = [len(G)]
    while True:
        D = closure([mul(mul(inv(a), inv(b)), mul(a, b)) for a in G for b in G])
        if len(D) == len(G): return sizes
        G = D; sizes.append(len(G))
def yn(c): return "yes" if c else "no"

S4 = list(permutations(range(4))); A4 = [p for p in S4 if even(p)]
A5 = [p for p in permutations(range(5)) if even(p)]
D15 = sorted(closure([tuple((i + 1) % 15 for i in range(15)), tuple(-i % 15 for i in range(15))]))
e4 = tuple(range(4)); V = closure([(1, 0, 3, 2), (2, 3, 0, 1)])
cosets = sorted({frozenset(mul(n, t) for n in V) for t in A4}, key=min)
print(f"A4 has {len(A4)} members; V = {sorted(cyc(v) for v in V)}; index {len(cosets)}")
cube = {v: mul(v, mul(v, v)) for v in V}
print(f"cubing on V sends each member to itself: {yn(all(cube[v] == v for v in V))}, so it is a bijection")
trans = list(product(*[sorted(c) for c in cosets]))
def diff(S, T):                              # the product of s t^-1 over the cosets, in V
    d = e4
    for s, t in zip(S, T): d = mul(d, mul(s, inv(t)))
    return d
def coset_of(x): return next(i for i, c in enumerate(cosets) if x in c)
def act(g, T):                               # g times every member, re-sorted by coset
    r = [None] * len(T)
    for t in T: r[coset_of(mul(g, t))] = mul(g, t)
    return tuple(r)
C3 = closure([(1, 2, 0, 3)]); T0 = tuple(next(x for x in c if x in C3) for c in cosets)
cls = {}
for T in trans: cls.setdefault(diff(T, T0), []).append(T)
print(f"transversals: {len(cosets[0])}^{len(cosets)} = {len(trans)}; T0 = {[cyc(t) for t in T0]}")
print(f"classes (same difference from T0): {len(cls)}, sizes {[len(c) for c in cls.values()]}")
shift = all(diff(act(n, T0), T0) == cube[n] for n in V)
print(f"n*T0 differs from T0 by n^3, for every n in V: {yn(shift)}")
def fix(T): return frozenset(g for g in A4 if diff(act(g, T), T) == e4)   # who keeps T's class
stab = sorted({fix(c[0]) for c in cls.values()}, key=sorted)
print(f"the class of T0 is fixed by {gen(fix(T0))}; the class of (12)(34)*T0 by {gen(fix(act((1, 0, 3, 2), T0)))}")
print(f"stabilisers of the 4 classes (road 1): {[gen(H) for H in stab]}")
brute = [H for H in subgroups(A4, 3) if len(H & V) == 1]
print(f"complements of V by brute force (road 2): {[gen(H) for H in brute]}")
conjV = sorted(conjugates(V, stab[0]), key=sorted)
print(f"conjugates of {gen(stab[0])} by members of V (road 3): {[gen(H) for H in conjV]}")
print(f"three roads, one list of complements: {yn(stab == brute == conjV)}")
def hall(name, G, primes):
    n = len(G); print(f"{name}: order {n}; derived chain sizes {derived(list(G))}")
    for r in range(1, len(primes)):
        for pi in [c for c in product(primes, repeat=r) if list(c) == sorted(set(c))]:
            k = 1
            for p in pi:
                while n % (k * p) == 0 and (n // k) % p == 0: k *= p
            Hs = subgroups(G, k); nc = len(conjugates(G, Hs[0])) if Hs else 0
            print(f"  pi = {{{", ".join(map(str, pi))}}}: Hall order {k}, found {len(Hs)}, conjugates of the first {nc}")
            out[(name, k)] = (len(Hs), nc)
out = {}
hall("D15", D15, [2, 3, 5]); hall("S4", S4, [2, 3]); hall("A5", A5, [2, 3, 5])
H15 = subgroups(D15, 15)[0]
print(f"D15 is the 30 symmetries of a 15-gon; its group of order 15 is cyclic: {yn(any(len(closure([g])) == 15 for g in H15))}")
orders = {}
for g in A5:
    k, x = 1, g
    while x != tuple(range(5)): x = mul(g, x); k += 1
    orders[k] = orders.get(k, 0) + 1
C5 = closure([(1, 2, 3, 4, 0)])
nC5 = sum(1 for g in A5 if conjugates([g], C5) == {C5})
print(f"A5 element orders {dict(sorted(orders.items()))}: none of order 15, so no cyclic group of 15")
print(f"A5 normaliser of <(12345)> has order {nC5} < 20, so no group of 20 (its Sylow 5 would be normal)")
Z4 = sorted(closure([(1, 2, 3, 0)])); N2 = closure([(2, 3, 0, 1)])
z4c = [H for H in subgroups(Z4, 2) if len(H & N2) == 1]
print(f"mistake 1, 4-clock with N = {{0, 2}}, orders 2 and 2: complements {len(z4c)}")
Nv = closure([(1, 0, 3, 2)]); vc = [H for H in subgroups(sorted(V), 2) if len(H & Nv) == 1]
print(f"mistake 2, V over <(12)(34)>: complements {len(vc)}, conjugate in V: {yn(vc[1] in conjugates(V, vc[0]))}")
print(f"mistake 3, A5 has Hall orders 15 and 20? found {out[('A5', 15)][0]} and {out[('A5', 20)][0]}")
print(f"mistake 4, A4 has order 6 (2-part of 12 is 4)? found {len(subgroups(A4, 6))}")
assert stab == brute == conjV and fix(T0) == C3 and len(stab) == 4 and [len(c) for c in cls.values()] == [16] * 4
assert all(out[("D15", k)][0] > 0 for k in [2, 3, 5, 6, 10, 15]) and out[("D15", 6)] == (5, 5)
assert all(a == b for a, b in out.values() if a) and out[("S4", 8)] == (3, 3)
assert any(len(closure([g])) == 15 for g in H15) and 15 not in orders and nC5 == 10
assert out[("A5", 12)] == (5, 5) and len(z4c) == 0 and len(vc) == 2
assert derived(D15)[-1] == derived(S4)[-1] == 1 and derived(A5) == [60]   # solvable, solvable, not
assert out[("A5", 15)][0] == out[("A5", 20)][0] == 0 and not subgroups(A4, 6)
assert vc[1] not in conjugates(V, vc[0])                     # V's two complements: not conjugate
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
A4 has 12 members; V = ['(12)(34)', '(13)(24)', '(14)(23)', 'e']; index 3
cubing on V sends each member to itself: yes, so it is a bijection
transversals: 4^3 = 64; T0 = ['e', '(132)', '(123)']
classes (same difference from T0): 4, sizes [16, 16, 16, 16]
n*T0 differs from T0 by n^3, for every n in V: yes
the class of T0 is fixed by <(123)>; the class of (12)(34)*T0 by <(124)>
stabilisers of the 4 classes (road 1): ['<(234)>', '<(123)>', '<(124)>', '<(134)>']
complements of V by brute force (road 2): ['<(234)>', '<(123)>', '<(124)>', '<(134)>']
conjugates of <(234)> by members of V (road 3): ['<(234)>', '<(123)>', '<(124)>', '<(134)>']
three roads, one list of complements: yes
D15: order 30; derived chain sizes [30, 15, 1]
  pi = {2}: Hall order 2, found 15, conjugates of the first 15
  pi = {3}: Hall order 3, found 1, conjugates of the first 1
  pi = {5}: Hall order 5, found 1, conjugates of the first 1
  pi = {2, 3}: Hall order 6, found 5, conjugates of the first 5
  pi = {2, 5}: Hall order 10, found 3, conjugates of the first 3
  pi = {3, 5}: Hall order 15, found 1, conjugates of the first 1
S4: order 24; derived chain sizes [24, 12, 4, 1]
  pi = {2}: Hall order 8, found 3, conjugates of the first 3
  pi = {3}: Hall order 3, found 4, conjugates of the first 4
A5: order 60; derived chain sizes [60]
  pi = {2}: Hall order 4, found 5, conjugates of the first 5
  pi = {3}: Hall order 3, found 10, conjugates of the first 10
  pi = {5}: Hall order 5, found 6, conjugates of the first 6
  pi = {2, 3}: Hall order 12, found 5, conjugates of the first 5
  pi = {2, 5}: Hall order 20, found 0, conjugates of the first 0
  pi = {3, 5}: Hall order 15, found 0, conjugates of the first 0
D15 is the 30 symmetries of a 15-gon; its group of order 15 is cyclic: yes
A5 element orders {1: 1, 2: 15, 3: 20, 5: 24}: none of order 15, so no cyclic group of 15
A5 normaliser of <(12345)> has order 10 < 20, so no group of 20 (its Sylow 5 would be normal)
mistake 1, 4-clock with N = {0, 2}, orders 2 and 2: complements 0
mistake 2, V over <(12)(34)>: complements 2, conjugate in V: no
mistake 3, A5 has Hall orders 15 and 20? found 0 and 0
mistake 4, A4 has order 6 (2-part of 12 is 4)? found 0
ALL CHECKS PASS
```

### Rust

The same check, same labels, built with `rustc --edition 2021 -O`.

```rust
// Hall subgroups and Schur-Zassenhaus -- the same check as the Python, in Rust.
// No crates.  Shuffles are vectors p, p[i] = where point i goes; p*q does q
// first.  Road 1 builds complements by averaging transversals (the proof);
// road 2 finds every subgroup by brute force over pairs of generators; road 3
// counts the conjugates of one subgroup.  All three must agree.
use std::collections::BTreeSet;
type P = Vec<usize>;
type Sub = BTreeSet<P>;

fn mul(p: &P, q: &P) -> P { q.iter().map(|&i| p[i]).collect() }
fn inv(p: &P) -> P { let mut r = vec![0; p.len()]; for (i, &x) in p.iter().enumerate() { r[x] = i } r }
fn id(n: usize) -> P { (0..n).collect() }
fn closure(gens: &[P]) -> Sub {                    // the subgroup a set of shuffles makes
    let e = id(gens[0].len());
    let (mut out, mut todo) = (BTreeSet::from([e.clone()]), vec![e]);
    while let Some(x) = todo.pop() {
        for g in gens { let y = mul(g, &x); if out.insert(y.clone()) { todo.push(y) } }
    }
    out
}
fn perms(n: usize) -> Vec<P> {                     // all shuffles, in lexicographic order
    if n == 0 { return vec![vec![]] }
    let mut out = vec![];
    for p in perms(n - 1) { for k in 0..n { let mut q = p.clone(); q.insert(k, n - 1); out.push(q) } }
    out.sort(); out
}
fn even(p: &P) -> bool { (0..p.len()).map(|i| (i + 1..p.len()).filter(|&j| p[i] > p[j]).count()).sum::<usize>() % 2 == 0 }
fn cyc(p: &P) -> String {                          // cycle notation, points 1 to n
    let (mut seen, mut s) = (vec![false; p.len()], String::new());
    for i in 0..p.len() {
        if seen[i] || p[i] == i { continue }
        let mut j = i; s.push('(');
        while !seen[j] { seen[j] = true; s += &(j + 1).to_string(); j = p[j] }
        s.push(')');
    }
    if s.is_empty() { "e".to_string() } else { s }
}
fn gen(h: &Sub) -> String { format!("<{}>", cyc(h.iter().find(|x| **x != id(x.len())).unwrap())) }
fn subgroups(g: &[P], k: usize) -> Vec<Sub> {      // road 2: every subgroup made by two members
    let mut s = BTreeSet::new();
    for a in g { for b in g { let h = closure(&[a.clone(), b.clone()]); if h.len() == k { s.insert(h); } } }
    s.into_iter().collect()
}
fn conjugates(g: &[P], h: &Sub) -> BTreeSet<Sub> {
    g.iter().map(|x| h.iter().map(|y| mul(&mul(x, y), &inv(x))).collect()).collect()
}
fn derived(g: &[P]) -> Vec<usize> {                // sizes down the commutator chain
    let (mut g, mut sizes) = (g.to_vec(), vec![g.len()]);
    loop {
        let gens: Vec<P> = g.iter().flat_map(|a| g.iter().map(move |b| mul(&mul(&inv(a), &inv(b)), &mul(a, b)))).collect();
        let d: Vec<P> = closure(&gens).into_iter().collect();
        if d.len() == g.len() { return sizes }
        g = d; sizes.push(g.len());
    }
}
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn strs(v: &[String]) -> String { format!("[{}]", v.iter().map(|s| format!("'{}'", s)).collect::<Vec<_>>().join(", ")) }
fn join(v: &[usize]) -> String { v.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(", ") }
fn meet(a: &Sub, b: &Sub) -> usize { a.intersection(b).count() }

fn main() {
    let s4 = perms(4); let a4: Vec<P> = s4.iter().filter(|p| even(p)).cloned().collect();
    let a5: Vec<P> = perms(5).into_iter().filter(|p| even(p)).collect();
    let d15: Vec<P> = closure(&[(0..15).map(|i| (i + 1) % 15).collect(), (0..15).map(|i| (15 - i) % 15).collect()]).into_iter().collect();
    let e4 = id(4); let v = closure(&[vec![1, 0, 3, 2], vec![2, 3, 0, 1]]);
    let mut cosets: Vec<Sub> = a4.iter().map(|t| v.iter().map(|n| mul(n, t)).collect::<Sub>()).collect::<BTreeSet<_>>().into_iter().collect();
    cosets.sort_by_key(|c| c.iter().next().unwrap().clone());
    let mut vs: Vec<String> = v.iter().map(cyc).collect(); vs.sort();
    println!("A4 has {} members; V = {}; index {}", a4.len(), strs(&vs), cosets.len());
    let cube = |x: &P| mul(x, &mul(x, x));
    println!("cubing on V sends each member to itself: {}, so it is a bijection", yn(v.iter().all(|x| cube(x) == *x)));
    let cl: Vec<Vec<P>> = cosets.iter().map(|c| c.iter().cloned().collect()).collect();
    let trans: Vec<Vec<P>> = (0..64).map(|i| (0..3).map(|c| cl[c][(i >> (2 * (2 - c))) & 3].clone()).collect()).collect();
    let diff = |s: &Vec<P>, t: &Vec<P>| { let mut d = id(4); for (a, b) in s.iter().zip(t) { d = mul(&d, &mul(a, &inv(b))) } d };
    let act = |g: &P, t: &Vec<P>| { let mut r = vec![vec![]; 3];
        for x in t { let y = mul(g, x); let i = cosets.iter().position(|c| c.contains(&y)).unwrap(); r[i] = y } r };
    let c3 = closure(&[vec![1, 2, 0, 3]]);
    let t0: Vec<P> = cosets.iter().map(|c| c.iter().find(|x| c3.contains(*x)).unwrap().clone()).collect();
    let mut cls: Vec<(P, Vec<Vec<P>>)> = vec![];
    for t in &trans {
        let d = diff(t, &t0);
        match cls.iter_mut().find(|(k, _)| *k == d) { Some((_, l)) => l.push(t.clone()), None => cls.push((d, vec![t.clone()])) }
    }
    let sizes: Vec<usize> = cls.iter().map(|(_, l)| l.len()).collect();
    println!("transversals: {}^{} = {}; T0 = {}", cl[0].len(), cl.len(), trans.len(), strs(&t0.iter().map(cyc).collect::<Vec<_>>()));
    println!("classes (same difference from T0): {}, sizes [{}]", cls.len(), join(&sizes));
    println!("n*T0 differs from T0 by n^3, for every n in V: {}", yn(v.iter().all(|n| diff(&act(n, &t0), &t0) == cube(n))));
    let fix = |t: &Vec<P>| a4.iter().filter(|g| diff(&act(g, t), t) == e4).cloned().collect::<Sub>();   // who keeps t's class
    let stab: Vec<Sub> = cls.iter().map(|(_, l)| fix(&l[0])).collect::<BTreeSet<_>>().into_iter().collect();
    println!("the class of T0 is fixed by {}; the class of (12)(34)*T0 by {}", gen(&fix(&t0)), gen(&fix(&act(&vec![1, 0, 3, 2], &t0))));
    let names = |hs: &[Sub]| strs(&hs.iter().map(gen).collect::<Vec<_>>());
    println!("stabilisers of the 4 classes (road 1): {}", names(&stab));
    let brute: Vec<Sub> = subgroups(&a4, 3).into_iter().filter(|h| meet(h, &v) == 1).collect();
    println!("complements of V by brute force (road 2): {}", names(&brute));
    let vl: Vec<P> = v.iter().cloned().collect();
    let conjv: Vec<Sub> = conjugates(&vl, &stab[0]).into_iter().collect();
    println!("conjugates of {} by members of V (road 3): {}", gen(&stab[0]), names(&conjv));
    println!("three roads, one list of complements: {}", yn(stab == brute && brute == conjv));
    let mut out: Vec<(String, usize, usize, usize)> = vec![];
    for (name, g, primes) in [("D15", &d15, vec![2, 3, 5]), ("S4", &s4, vec![2, 3]), ("A5", &a5, vec![2, 3, 5])] {
        let n = g.len(); println!("{}: order {}; derived chain sizes [{}]", name, n, join(&derived(g)));
        let mut pis: Vec<Vec<usize>> = primes.iter().map(|&p| vec![p]).collect();
        if primes.len() == 3 { for i in 0..3 { for j in i + 1..3 { pis.push(vec![primes[i], primes[j]]) } } }
        for pi in pis {
            let mut k = 1;
            for &p in &pi { while n % (k * p) == 0 && (n / k) % p == 0 { k *= p } }
            let hs = subgroups(g, k); let nc = if hs.is_empty() { 0 } else { conjugates(g, &hs[0]).len() };
            println!("  pi = {{{}}}: Hall order {}, found {}, conjugates of the first {}", join(&pi), k, hs.len(), nc);
            out.push((name.to_string(), k, hs.len(), nc));
        }
    }
    let get = |nm: &str, k: usize| out.iter().find(|o| o.0 == nm && o.1 == k).map(|o| (o.2, o.3)).unwrap();
    let h15 = subgroups(&d15, 15).remove(0);
    let cyclic = h15.iter().any(|g| closure(&[g.clone()]).len() == 15);
    println!("D15 is the 30 symmetries of a 15-gon; its group of order 15 is cyclic: {}", yn(cyclic));
    let mut orders = [0usize; 61];
    for g in &a5 { let (mut k, mut x) = (1, g.clone()); while x != id(5) { x = mul(g, &x); k += 1 } orders[k] += 1 }
    let ol: Vec<String> = (1..61).filter(|&k| orders[k] > 0).map(|k| format!("{}: {}", k, orders[k])).collect();
    let c5 = closure(&[vec![1, 2, 3, 4, 0]]);
    let nc5 = a5.iter().filter(|g| conjugates(&[(*g).clone()], &c5) == BTreeSet::from([c5.clone()])).count();
    println!("A5 element orders {{{}}}: none of order 15, so no cyclic group of 15", ol.join(", "));
    println!("A5 normaliser of <(12345)> has order {} < 20, so no group of 20 (its Sylow 5 would be normal)", nc5);
    let z4: Vec<P> = closure(&[vec![1, 2, 3, 0]]).into_iter().collect(); let n2 = closure(&[vec![2, 3, 0, 1]]);
    let z4c: Vec<Sub> = subgroups(&z4, 2).into_iter().filter(|h| meet(h, &n2) == 1).collect();
    println!("mistake 1, 4-clock with N = {{0, 2}}, orders 2 and 2: complements {}", z4c.len());
    let nv = closure(&[vec![1, 0, 3, 2]]);
    let vc: Vec<Sub> = subgroups(&vl, 2).into_iter().filter(|h| meet(h, &nv) == 1).collect();
    println!("mistake 2, V over <(12)(34)>: complements {}, conjugate in V: {}", vc.len(), yn(conjugates(&vl, &vc[0]).contains(&vc[1])));
    println!("mistake 3, A5 has Hall orders 15 and 20? found {} and {}", get("A5", 15).0, get("A5", 20).0);
    println!("mistake 4, A4 has order 6 (2-part of 12 is 4)? found {}", subgroups(&a4, 6).len());
    assert!(stab == brute && brute == conjv && fix(&t0) == c3 && stab.len() == 4 && sizes == vec![16; 4]);
    assert!([2, 3, 5, 6, 10, 15].iter().all(|&k| get("D15", k).0 > 0) && get("D15", 6) == (5, 5));
    assert!(out.iter().all(|o| o.2 == 0 || o.2 == o.3) && get("S4", 8) == (3, 3));
    assert!(cyclic && orders[15] == 0 && nc5 == 10);
    assert!(get("A5", 12) == (5, 5) && z4c.is_empty() && vc.len() == 2);
    assert!(*derived(&d15).last().unwrap() == 1 && *derived(&s4).last().unwrap() == 1 && derived(&a5) == vec![60]);
    assert!(get("A5", 15).0 == 0 && get("A5", 20).0 == 0 && subgroups(&a4, 6).is_empty());
    assert!(!conjugates(&vl, &vc[0]).contains(&vc[1]));          // V's two complements: not conjugate
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
A4 has 12 members; V = ['(12)(34)', '(13)(24)', '(14)(23)', 'e']; index 3
cubing on V sends each member to itself: yes, so it is a bijection
transversals: 4^3 = 64; T0 = ['e', '(132)', '(123)']
classes (same difference from T0): 4, sizes [16, 16, 16, 16]
n*T0 differs from T0 by n^3, for every n in V: yes
the class of T0 is fixed by <(123)>; the class of (12)(34)*T0 by <(124)>
stabilisers of the 4 classes (road 1): ['<(234)>', '<(123)>', '<(124)>', '<(134)>']
complements of V by brute force (road 2): ['<(234)>', '<(123)>', '<(124)>', '<(134)>']
conjugates of <(234)> by members of V (road 3): ['<(234)>', '<(123)>', '<(124)>', '<(134)>']
three roads, one list of complements: yes
D15: order 30; derived chain sizes [30, 15, 1]
  pi = {2}: Hall order 2, found 15, conjugates of the first 15
  pi = {3}: Hall order 3, found 1, conjugates of the first 1
  pi = {5}: Hall order 5, found 1, conjugates of the first 1
  pi = {2, 3}: Hall order 6, found 5, conjugates of the first 5
  pi = {2, 5}: Hall order 10, found 3, conjugates of the first 3
  pi = {3, 5}: Hall order 15, found 1, conjugates of the first 1
S4: order 24; derived chain sizes [24, 12, 4, 1]
  pi = {2}: Hall order 8, found 3, conjugates of the first 3
  pi = {3}: Hall order 3, found 4, conjugates of the first 4
A5: order 60; derived chain sizes [60]
  pi = {2}: Hall order 4, found 5, conjugates of the first 5
  pi = {3}: Hall order 3, found 10, conjugates of the first 10
  pi = {5}: Hall order 5, found 6, conjugates of the first 6
  pi = {2, 3}: Hall order 12, found 5, conjugates of the first 5
  pi = {2, 5}: Hall order 20, found 0, conjugates of the first 0
  pi = {3, 5}: Hall order 15, found 0, conjugates of the first 0
D15 is the 30 symmetries of a 15-gon; its group of order 15 is cyclic: yes
A5 element orders {1: 1, 2: 15, 3: 20, 5: 24}: none of order 15, so no cyclic group of 15
A5 normaliser of <(12345)> has order 10 < 20, so no group of 20 (its Sylow 5 would be normal)
mistake 1, 4-clock with N = {0, 2}, orders 2 and 2: complements 0
mistake 2, V over <(12)(34)>: complements 2, conjugate in V: no
mistake 3, A5 has Hall orders 15 and 20? found 0 and 0
mistake 4, A4 has order 6 (2-part of 12 is 4)? found 0
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves Schur-Zassenhaus existence, conjugacy of complements when N or $`G/N`$ is solvable, and Hall's theorem for solvable groups, in full.

- Take a finite group G and a normal subgroup N whose size shares no factor with its index. Then some subgroup H has $`H \cap N = 1`$ and $`NH = G`$.
- Suppose also that N or $`G/N`$ is solvable. Then any two complements of N are conjugate.
- Take a finite solvable group G and any set $`\pi`$ of primes. Then some subgroup has size $`\lvert G\rvert_\pi`$, and any two such subgroups are conjugate.
- In A4, V has size 4 and index 3, which share no factor, and 4 × 3 = 12.
- The sizes 3 and 4 share no factor, since $`(-1) \times 3 + 1 \times 4 = 1`$.
- There are $`4^3 = 64`$ transversals, and 4 classes of 16 make up all 64.
- On the 4-clock, $`\{0, 2\}`$ has size 2 and index 2, which share the factor 2.
- For size 30, the Hall sizes for $`\{3, 5\}`$, $`\{2, 3\}`$ and $`\{2, 5\}`$ are 15, 6 and 10.
- For A5, of size 60, the Hall sizes for $`\{2, 3\}`$, $`\{3, 5\}`$ and $`\{2, 5\}`$ are 12, 15 and 20.
- The 2-part of 12 is 4; for S4, of size 24, the 2-part is 8 and the 3-part is 3.

Finding and counting the actual subgroups of A4, D15, S4 and A5 is left to the Python and Rust checks.

```lean
-- Hall subgroups and Schur-Zassenhaus: a normal subgroup whose size is coprime to its index has a complement, complements are conjugate when N or G/N is solvable, and a finite solvable group has a conjugacy class of subgroups of size |G|_π for every set of primes π.
import Mathlib.GroupTheory.SchurZassenhaus
import Mathlib.GroupTheory.Solvable
import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Tactic.Simproc.Factors

open Pointwise

namespace HSZ

open Subgroup

theorem mem_conj {G : Type*} [Group G] (g x : G) (H : Subgroup G) :
    x ∈ MulAut.conj g • H ↔ g⁻¹ * x * g ∈ H := by
  rw [Subgroup.mem_pointwise_smul_iff_inv_smul_mem]
  simp [MulAut.smul_def]

theorem conj_mul {G : Type*} [Group G] (g h : G) (H : Subgroup G) :
    MulAut.conj (g * h) • H = MulAut.conj g • (MulAut.conj h • H) := by
  rw [map_mul, mul_smul]

theorem conj_normal {G : Type*} [Group G] (g : G) (N : Subgroup G) [hN : N.Normal] :
    MulAut.conj g • N = N := by
  ext x
  rw [mem_conj]
  constructor
  · intro h
    have := hN.conj_mem _ h g
    simpa [mul_assoc] using this
  · intro h
    have := hN.conj_mem _ h g⁻¹
    simpa [mul_assoc] using this

theorem conj_inf {G : Type*} [Group G] (g : G) (A B : Subgroup G) :
    MulAut.conj g • (A ⊓ B) = MulAut.conj g • A ⊓ MulAut.conj g • B := by
  ext x; simp only [mem_conj, mem_inf]

theorem conj_le {G : Type*} [Group G] (g : G) {A B : Subgroup G} (h : A ≤ B) :
    MulAut.conj g • A ≤ MulAut.conj g • B := by
  intro x; simp only [mem_conj]; exact fun hx => h hx

theorem card_conj {G : Type*} [Group G] (g : G) (H : Subgroup G) :
    Nat.card (MulAut.conj g • H : Subgroup G) = Nat.card H :=
  (Nat.card_congr (Subgroup.equivSMul (MulAut.conj g) H).toEquiv).symm

theorem map_conj {G G' : Type*} [Group G] [Group G'] (f : G →* G') (g : G) (H : Subgroup G) :
    (MulAut.conj g • H).map f = MulAut.conj (f g) • H.map f := by
  ext x
  simp only [mem_map, mem_conj]
  constructor
  · rintro ⟨y, hy, rfl⟩
    exact ⟨_, hy, by simp [map_mul, map_inv]⟩
  · rintro ⟨z, hz, hzx⟩
    refine ⟨g * z * g⁻¹, by simpa [mul_assoc] using hz, ?_⟩
    simp [map_mul, map_inv, hzx, mul_assoc]

theorem card_sup_normal {G : Type*} [Group G] [Finite G] (N X : Subgroup G) [N.Normal] :
    Nat.card (N ⊔ X : Subgroup G) * Nat.card (N ⊓ X : Subgroup G) = Nat.card N * Nat.card X := by
  have h1 := relIndex_mul_card N (N ⊔ X)
  have h2 := relIndex_mul_card N X
  rw [relIndex_sup_left, inf_of_le_left le_sup_left] at h1
  rw [← h1, ← h2]; ring

/-- cards in a quotient -/
theorem card_map_mk {G : Type*} [Group G] [Finite G] (B X : Subgroup G) [B.Normal] :
    Nat.card (X.map (QuotientGroup.mk' B)) * Nat.card B = Nat.card (X ⊔ B : Subgroup G) := by
  have hX : X.map (QuotientGroup.mk' B) = (X ⊔ B).map (QuotientGroup.mk' B) := by
    rw [Subgroup.map_sup, QuotientGroup.map_mk'_self, sup_bot_eq]
  rw [hX]
  have h1 := index_map_eq (H := X ⊔ B) (QuotientGroup.mk'_surjective B)
    (by rw [QuotientGroup.ker_mk']; exact le_sup_right)
  have h2 := card_mul_index ((X ⊔ B).map (QuotientGroup.mk' B))
  have h3 := card_mul_index (X ⊔ B)
  have h4 := card_eq_card_quotient_mul_card_subgroup B
  rw [h1] at h2
  have hpos : 0 < (X ⊔ B).index := Nat.pos_of_ne_zero index_ne_zero_of_finite
  have : Nat.card ((X ⊔ B).map (QuotientGroup.mk' B)) * Nat.card B * (X ⊔ B).index =
      Nat.card (X ⊔ B : Subgroup G) * (X ⊔ B).index := by
    rw [h3, h4, ← h2]; ring
  exact Nat.eq_of_mul_eq_mul_right hpos this

/-- pull back an equality of images in a quotient -/
theorem sup_eq_of_map_eq {G : Type*} [Group G] (B X Y : Subgroup G) [B.Normal]
    (h : X.map (QuotientGroup.mk' B) = Y.map (QuotientGroup.mk' B)) : X ⊔ B = Y ⊔ B := by
  have := congrArg (Subgroup.comap (QuotientGroup.mk' B)) h
  rwa [comap_map_eq, comap_map_eq, QuotientGroup.ker_mk'] at this

/-- conjugacy in a quotient lifts -/
theorem conj_sup_of_quot {G : Type*} [Group G] (B X Y : Subgroup G) [B.Normal]
    (q : G ⧸ B) (h : MulAut.conj q • X.map (QuotientGroup.mk' B) = Y.map (QuotientGroup.mk' B)) :
    ∃ g : G, MulAut.conj g • X ⊔ B = Y ⊔ B := by
  obtain ⟨g, rfl⟩ := QuotientGroup.mk'_surjective B q
  refine ⟨g, sup_eq_of_map_eq B _ _ ?_⟩
  rw [map_conj]; exact h

/-- conjugacy in a subgroup lifts -/
theorem conj_of_sub {G : Type*} [Group G] (L : Subgroup G) (X Y : Subgroup G) (hX : X ≤ L)
    (hY : Y ≤ L) (l : L) (h : MulAut.conj l • X.subgroupOf L = Y.subgroupOf L) :
    MulAut.conj (l : G) • X = Y := by
  have := congrArg (Subgroup.map L.subtype) h
  rwa [map_conj, subgroupOf_map_subtype, subgroupOf_map_subtype, inf_of_le_left hX,
    inf_of_le_left hY] at this

theorem card_subgroupOf {G : Type*} [Group G] (L X : Subgroup G) (hX : X ≤ L) :
    Nat.card (X.subgroupOf L) = Nat.card X :=
  Nat.card_congr (subgroupOfEquivOfLe hX).toEquiv

theorem card_subgroupOf_inf {G : Type*} [Group G] (L X : Subgroup G) :
    Nat.card (X.subgroupOf L) = Nat.card (X ⊓ L : Subgroup G) := by
  rw [← subgroupOf_map_subtype, card_map_of_injective L.subtype_injective]

#print axioms mem_conj
#print axioms conj_mul
#print axioms conj_normal
#print axioms conj_inf
#print axioms conj_le
#print axioms card_conj
#print axioms map_conj
#print axioms card_sup_normal
#print axioms card_map_mk
#print axioms sup_eq_of_map_eq
#print axioms conj_sup_of_quot
#print axioms conj_of_sub
#print axioms card_subgroupOf
#print axioms card_subgroupOf_inf

end HSZ

namespace HSZ
open Subgroup

theorem compl_of_card {G : Type*} [Group G] [Finite G] (N H : Subgroup G)
    (hN : Nat.Coprime (Nat.card N) N.index) (hH : Nat.card H = N.index) : IsComplement' N H :=
  isComplement'_of_coprime (by rw [hH, card_mul_index]) (by rwa [hH])

theorem abelian_case {G : Type*} [Group G] [Finite G] (N : Subgroup G) [N.Normal]
    (hcomm : ⁅N, N⁆ = ⊥) (hN : Nat.Coprime (Nat.card N) N.index) (H K : Subgroup G)
    (hH : Nat.card H = N.index) (hK : Nat.card K = N.index) :
    ∃ g : G, MulAut.conj g • H = K := by
  have hc : N ≤ centralizer N := commutator_eq_bot_iff_le_centralizer.mp hcomm
  have : IsMulCommutative N :=
    ⟨⟨fun a b => Subtype.ext ((mem_centralizer_iff.mp (hc a.2)) b b.2).symm⟩⟩
  have key : ∀ X : Subgroup G, ∀ hX : Nat.card X = N.index, ∀ a : N.QuotientDiff,
      a = Quotient.mk'' (⟨(X : Set G), (compl_of_card N X hN hX).symm⟩ : N.LeftTransversal) →
      MulAction.stabilizer G a = X := by
    intro X hX a ha
    symm
    apply eq_of_le_of_card_ge
    · intro x hx
      rw [MulAction.mem_stabilizer_iff, ha]
      show Quotient.mk'' _ = _
      congr 1
      apply Subtype.ext
      ext y
      constructor
      · rintro ⟨z, hz, rfl⟩; exact X.mul_mem hz (X.inv_mem hx)
      · intro hy; exact ⟨y * x, X.mul_mem hy hx, by simp⟩
    · rw [hX]; exact ((isComplement'_stabilizer_of_coprime (α := a) hN).symm.index_eq_card).ge
  obtain ⟨a, ha⟩ : ∃ a : N.QuotientDiff,
      a = Quotient.mk'' (⟨(H : Set G), (compl_of_card N H hN hH).symm⟩ : N.LeftTransversal) :=
    ⟨_, rfl⟩
  obtain ⟨b, hb⟩ : ∃ b : N.QuotientDiff,
      b = Quotient.mk'' (⟨(K : Set G), (compl_of_card N K hN hK).symm⟩ : N.LeftTransversal) :=
    ⟨_, rfl⟩
  obtain ⟨n, hn⟩ := exists_smul_eq hN a b
  refine ⟨n, ?_⟩
  have h1 := MulAction.stabilizer_smul_eq_stabilizer_map_conj (n : G) a
  rw [← Subgroup.smul_def, hn, key K hK b hb, key H hH a ha] at h1
  rw [h1]
  ext x
  rw [mem_conj, mem_map]
  constructor
  · intro hx; exact ⟨_, hx, by simp [mul_assoc]⟩
  · rintro ⟨y, hy, rfl⟩; simpa [mul_assoc] using hy
#print axioms compl_of_card
#print axioms abelian_case

end HSZ

namespace HSZ
open Subgroup

theorem commutator_lt_of_solvable {G : Type*} [Group G] (N : Subgroup G) [Group.IsSolvable N]
    (h : N ≠ ⊥) : ⁅N, N⁆ < N := by
  rw [← nontrivial_iff_ne_bot] at h
  rw [← N.range_subtype, MonoidHom.range_eq_map, ← map_commutator, map_subtype_lt_map_subtype]
  exact Group.IsSolvable.commutator_lt_top_of_nontrivial N

/-- a normal subgroup N meeting X trivially: |N ⊔ X| = |N| |X| -/
theorem card_sup_of_coprime {G : Type*} [Group G] [Finite G] (N X : Subgroup G) [N.Normal]
    (h : Nat.Coprime (Nat.card N) (Nat.card X)) :
    Nat.card (N ⊔ X : Subgroup G) = Nat.card N * Nat.card X := by
  have := card_sup_normal N X
  rwa [disjoint_iff.mp (disjoint_of_coprime_natCard h), card_bot, mul_one] at this

universe u

theorem solvN_aux (n : ℕ) : ∀ {G : Type u} [Group G] [Finite G], Nat.card G = n →
    ∀ (N : Subgroup G) [N.Normal], Group.IsSolvable N → Nat.Coprime (Nat.card N) N.index →
    ∀ H K : Subgroup G, Nat.card H = N.index → Nat.card K = N.index →
    ∃ g : G, MulAut.conj g • H = K := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro G _ _ hG N _ hsol hN H K hH hK
  by_cases hA : ⁅N, N⁆ = ⊥
  · exact abelian_case N hA hN H K hH hK
  set A := ⁅N, N⁆ with hAdef
  have hN0 : N ≠ ⊥ := by rintro rfl; exact hA (commutator_bot_left ⊥)
  have hAN : A < N := commutator_lt_of_solvable N hN0
  have hcardA : 1 < Nat.card A := A.one_lt_card_iff_ne_bot.mpr hA
  have hAdvd : Nat.card A ∣ Nat.card N := card_dvd_of_le hAN.le
  have hAN' : Nat.card A < Nat.card N := card_lt_of_lt hAN
  have hcopA : Nat.Coprime (Nat.card A) N.index := hN.coprime_dvd_left hAdvd
  have hsupH : ∀ X : Subgroup G, Nat.card X = N.index → Nat.card (X ⊔ A : Subgroup G) =
      Nat.card A * Nat.card X := by
    intro X hX
    rw [sup_comm]; exact card_sup_of_coprime A X (by rwa [hX])
  -- the quotient G / A
  have hQ : Nat.card (G ⧸ A) < n := by
    have := card_eq_card_quotient_mul_card_subgroup A
    rw [← hG, this]
    exact lt_mul_of_one_lt_right Nat.card_pos hcardA
  have hN'' : Nat.card (N.map (QuotientGroup.mk' A)) * Nat.card A = Nat.card N := by
    rw [card_map_mk, sup_of_le_left hAN.le]
  have hidx : (N.map (QuotientGroup.mk' A)).index = N.index :=
    N.index_map_eq (QuotientGroup.mk'_surjective A) (by rw [QuotientGroup.ker_mk']; exact hAN.le)
  have hX'' : ∀ X : Subgroup G, Nat.card X = N.index →
      Nat.card (X.map (QuotientGroup.mk' A)) = (N.map (QuotientGroup.mk' A)).index := by
    intro X hX
    have h1 := card_map_mk A X
    rw [hsupH X hX, mul_comm] at h1
    rw [hidx, ← hX]
    exact Nat.eq_of_mul_eq_mul_left (by omega) h1
  have : (N.map (QuotientGroup.mk' A)).Normal := Normal.map inferInstance _
    (QuotientGroup.mk'_surjective A)
  have : Group.IsSolvable (N.map (QuotientGroup.mk' A)) :=
    Group.isSolvable_of_surjective ((QuotientGroup.mk' A).subgroupMap_surjective N)
  obtain ⟨q, hq⟩ := ih _ hQ rfl (N.map (QuotientGroup.mk' A)) this
    (by rw [hidx]; exact hN.coprime_dvd_left ⟨Nat.card A, hN''.symm⟩)
    (H.map (QuotientGroup.mk' A)) (K.map (QuotientGroup.mk' A)) (hX'' H hH) (hX'' K hK)
  obtain ⟨g, hg⟩ := conj_sup_of_quot A H K q hq
  -- the subgroup L = K ⊔ A
  set L := K ⊔ A with hL
  have hH1 : MulAut.conj g • H ≤ L := hg ▸ le_sup_left
  have hAL : A ≤ L := le_sup_right
  have hcardL : Nat.card L = Nat.card A * Nat.card K := hsupH K hK
  have hLn : Nat.card L < n := by
    rw [hcardL, ← hG, ← card_mul_index N, ← hK]
    exact Nat.mul_lt_mul_of_pos_right hAN' Nat.card_pos
  have hA' : Nat.card (A.subgroupOf L) = Nat.card A := card_subgroupOf L A hAL
  have hidxA' : (A.subgroupOf L).index = Nat.card K := by
    have h1 := card_mul_index (A.subgroupOf L)
    rw [hA', hcardL] at h1
    exact Nat.eq_of_mul_eq_mul_left (by omega) h1
  have : Group.IsSolvable A := Group.isSolvable_of_isSolvable_injective
    (Subgroup.inclusion_injective hAN.le)
  have : Group.IsSolvable (A.subgroupOf L) := Group.isSolvable_of_isSolvable_injective
    (f := (subgroupOfEquivOfLe hAL).toMonoidHom) (subgroupOfEquivOfLe hAL).injective
  obtain ⟨l, hl⟩ := ih _ hLn rfl (A.subgroupOf L) this
    (by rw [hA', hidxA', hK]; exact hcopA)
    ((MulAut.conj g • H).subgroupOf L) (K.subgroupOf L)
    (by rw [card_subgroupOf L _ hH1, card_conj, hidxA', hH, hK])
    (by rw [card_subgroupOf L _ le_sup_left, hidxA'])
  refine ⟨l * g, ?_⟩
  rw [conj_mul]
  exact conj_of_sub L _ K hH1 le_sup_left l hl

#print axioms commutator_lt_of_solvable
#print axioms card_sup_of_coprime
#print axioms solvN_aux

end HSZ

namespace HSZ
open Subgroup

theorem exists_normal_pgroup {G : Type*} [Group G] [Finite G] [hs : Group.IsSolvable G]
    (hG : 1 < Nat.card G) :
    ∃ p : ℕ, p.Prime ∧ ∃ P : Subgroup G, P.Normal ∧ P ≠ ⊥ ∧ IsPGroup p P := by
  classical
  have hex : ∃ n, Subgroup.derivedSeries G n = ⊥ := hs.solvable
  have hn0 : Nat.find hex ≠ 0 := by
    intro h
    have := Nat.find_spec hex
    rw [h, Subgroup.derivedSeries_zero] at this
    have h2 := card_top (G := G)
    rw [this, card_bot] at h2
    omega
  set A := Subgroup.derivedSeries G (Nat.find hex - 1) with hAdef
  have hA : A ≠ ⊥ := Nat.find_min hex (by omega)
  have hcomm : ⁅A, A⁆ = ⊥ := by
    rw [hAdef, ← Subgroup.derivedSeries_succ, Nat.sub_add_cancel (Nat.pos_of_ne_zero hn0)]
    exact Nat.find_spec hex
  have hAn : A.Normal := Subgroup.derivedSeries_normal G _
  have hc : ∀ a ∈ A, ∀ b ∈ A, a * b = b * a := fun a ha b hb =>
    (mem_centralizer_iff.mp (commutator_eq_bot_iff_le_centralizer.mp hcomm ha) b hb).symm
  obtain ⟨p, hp, hpd⟩ := Nat.exists_prime_and_dvd (n := Nat.card A)
    (fun h => hA (card_eq_one.mp h))
  have : Fact p.Prime := ⟨hp⟩
  obtain ⟨x, hx⟩ := exists_prime_orderOf_dvd_card' (G := A) p hpd
  let P : Subgroup G :=
    { carrier := {g | g ∈ A ∧ g ^ p = 1}
      mul_mem' := fun {a b} ha hb => ⟨A.mul_mem ha.1 hb.1, by
        rw [(Commute.mul_pow (hc a ha.1 b hb.1)), ha.2, hb.2, one_mul]⟩
      one_mem' := ⟨A.one_mem, one_pow p⟩
      inv_mem' := fun {a} ha => ⟨A.inv_mem ha.1, by rw [inv_pow, ha.2, inv_one]⟩ }
  refine ⟨p, hp, P, ⟨fun a ha g => ⟨hAn.conj_mem a ha.1 g, by rw [conj_pow, ha.2]; group⟩⟩,
    ?_, ?_⟩
  · intro h
    have hxP : (x : G) ∈ P := ⟨x.2, by
      rw [← Subgroup.coe_pow, ← hx, pow_orderOf_eq_one, Subgroup.coe_one]⟩
    rw [h, mem_bot] at hxP
    have : x = 1 := Subtype.ext hxP
    rw [this, orderOf_one] at hx
    exact hp.one_lt.ne hx
  · intro g
    exact ⟨1, Subtype.ext (by simpa using g.2.2)⟩

#print axioms exists_normal_pgroup

end HSZ

namespace HSZ
open Subgroup

theorem conj_sup {G : Type*} [Group G] (g : G) (A B : Subgroup G) :
    MulAut.conj g • (A ⊔ B) = MulAut.conj g • A ⊔ MulAut.conj g • B := by
  simp only [Subgroup.pointwise_smul_def]
  exact Subgroup.map_sup _ _ _

theorem conj_eq_self {G : Type*} [Group G] (H A : Subgroup G)
    (hA : ∀ h ∈ H, ∀ a ∈ A, h * a * h⁻¹ ∈ A) (h : G) (hh : h ∈ H) : MulAut.conj h • A = A := by
  ext x
  rw [mem_conj]
  constructor
  · intro hx; simpa [mul_assoc] using hA h hh _ hx
  · intro hx; simpa using hA h⁻¹ (H.inv_mem hh) x hx

theorem le_normalizer_of_forall {G : Type*} [Group G] (X B : Subgroup G)
    (h : ∀ x ∈ X, MulAut.conj x • B = B) : X ≤ normalizer (B : Set G) := by
  intro x hx
  rw [mem_normalizer_iff]
  intro y
  conv_rhs => rw [← h x hx, mem_conj]
  simp [mul_assoc]

theorem le_normalizer_inf {G : Type*} [Group G] (X M : Subgroup G) [M.Normal] :
    X ≤ normalizer ((X ⊓ M : Subgroup G) : Set G) := by
  apply le_normalizer_of_forall
  intro x hx
  rw [conj_inf, conj_normal x M, conj_eq_self X X (fun h hh a ha => X.mul_mem (X.mul_mem hh ha)
    (X.inv_mem hh)) x hx]

#print axioms conj_sup
#print axioms conj_eq_self
#print axioms le_normalizer_of_forall
#print axioms le_normalizer_inf

end HSZ

namespace HSZ
open Subgroup

universe u

theorem solvable_conj {G : Type*} [Group G] (g : G) (H : Subgroup G) [Group.IsSolvable H] :
    Group.IsSolvable (MulAut.conj g • H : Subgroup G) :=
  Group.isSolvable_of_isSolvable_injective
    (f := (Subgroup.equivSMul (MulAut.conj g) H).symm.toMonoidHom)
    (Subgroup.equivSMul (MulAut.conj g) H).symm.injective

/-- the reduction step: complements agreeing on a nontrivial B normal in both -/
theorem solvH_step (n : ℕ) (ih : ∀ m < n, ∀ {G : Type u} [Group G] [Finite G], Nat.card G = m →
    ∀ (N : Subgroup G) [N.Normal], Nat.Coprime (Nat.card N) N.index →
    ∀ H K : Subgroup G, Nat.card H = N.index → Nat.card K = N.index → Group.IsSolvable H →
    ∃ g : G, MulAut.conj g • H = K)
    {G : Type u} [Group G] [Finite G] (hG : Nat.card G = n) (N : Subgroup G) [N.Normal]
    (hN : Nat.Coprime (Nat.card N) N.index) (H K B : Subgroup G) (hH : Nat.card H = N.index)
    (hK : Nat.card K = N.index) [Group.IsSolvable H] (hB : B ≠ ⊥) (hBH : B ≤ H) (hBK : B ≤ K)
    (hHL : H ≤ normalizer (B : Set G)) (hKL : K ≤ normalizer (B : Set G)) :
    ∃ g : G, MulAut.conj g • H = K := by
  have hcB : 1 < Nat.card B := B.one_lt_card_iff_ne_bot.mpr hB
  have hBdvd : Nat.card B ∣ N.index := hH ▸ card_dvd_of_le hBH
  have hNB : Nat.Coprime (Nat.card N) (Nat.card B) := hN.coprime_dvd_right hBdvd
  have hpos : 0 < N.index := Nat.pos_of_ne_zero index_ne_zero_of_finite
  have hNpos : 0 < Nat.card N := Nat.card_pos
  have hGN := card_mul_index N
  by_cases hL : normalizer (B : Set G) = ⊤
  · have : B.Normal := normalizer_eq_top_iff.mp hL
    have hQ : Nat.card (G ⧸ B) < n := by
      have := card_eq_card_quotient_mul_card_subgroup B
      rw [← hG, this]
      exact lt_mul_of_one_lt_right Nat.card_pos hcB
    have hQc := card_eq_card_quotient_mul_card_subgroup B
    have hN'' : Nat.card (N.map (QuotientGroup.mk' B)) = Nat.card N := by
      have h1 := card_map_mk B N
      rw [card_sup_of_coprime N B hNB] at h1
      exact Nat.eq_of_mul_eq_mul_right (by omega) h1
    have hidx : (N.map (QuotientGroup.mk' B)).index * Nat.card B = N.index := by
      have h1 := card_mul_index (N.map (QuotientGroup.mk' B))
      rw [hN''] at h1
      apply Nat.eq_of_mul_eq_mul_left hNpos
      rw [hGN, hQc, ← h1]; ring
    have hX : ∀ X : Subgroup G, B ≤ X → Nat.card X = N.index →
        Nat.card (X.map (QuotientGroup.mk' B)) = (N.map (QuotientGroup.mk' B)).index := by
      intro X hBX hXc
      have h1 := card_map_mk B X
      rw [sup_of_le_left hBX, hXc, ← hidx] at h1
      exact Nat.eq_of_mul_eq_mul_right (by omega) h1
    have : (N.map (QuotientGroup.mk' B)).Normal := Normal.map inferInstance _
      (QuotientGroup.mk'_surjective B)
    have : Group.IsSolvable (H.map (QuotientGroup.mk' B)) :=
      Group.isSolvable_of_surjective ((QuotientGroup.mk' B).subgroupMap_surjective H)
    obtain ⟨q, hq⟩ := ih _ hQ rfl (N.map (QuotientGroup.mk' B))
      (by rw [hN'']; exact hN.coprime_dvd_right ⟨Nat.card B, hidx.symm⟩)
      (H.map (QuotientGroup.mk' B)) (K.map (QuotientGroup.mk' B)) (hX H hBH hH) (hX K hBK hK)
      this
    obtain ⟨g, hg⟩ := conj_sup_of_quot B H K q hq
    rw [sup_of_le_left hBK] at hg
    refine ⟨g, (eq_of_le_of_card_ge (hg ▸ le_sup_left) ?_)⟩
    rw [card_conj, hH, hK]
  · have hLn : Nat.card (normalizer (B : Set G)) < n := by
      rw [← hG, ← card_top (G := G)]
      exact card_lt_of_lt (lt_top_iff_ne_top.mpr hL)
    set L := normalizer (B : Set G) with hLdef
    have hNL := card_sup_normal N L
    have htop : N ⊔ L = ⊤ := eq_top_iff.mpr
      ((compl_of_card N H hN hH).sup_eq_top ▸ sup_le_sup_left hHL N)
    rw [htop, card_top, ← hGN] at hNL
    have hNLpos : 0 < Nat.card (N ⊓ L : Subgroup G) := Nat.card_pos
    have hidx' : (N.subgroupOf L).index = N.index := by
      have h1 := card_mul_index (N.subgroupOf L)
      rw [card_subgroupOf_inf] at h1
      apply Nat.eq_of_mul_eq_mul_left hNLpos
      apply Nat.eq_of_mul_eq_mul_left hNpos
      rw [h1, ← hNL]; ring
    have : Group.IsSolvable (H.subgroupOf L) := Group.isSolvable_of_isSolvable_injective
      (f := (subgroupOfEquivOfLe hHL).toMonoidHom) (subgroupOfEquivOfLe hHL).injective
    obtain ⟨l, hl⟩ := ih _ hLn rfl (N.subgroupOf L)
      (by rw [hidx', card_subgroupOf_inf]; exact hN.coprime_dvd_left (card_dvd_of_le inf_le_left))
      (H.subgroupOf L) (K.subgroupOf L) (by rw [card_subgroupOf L H hHL, hidx', hH])
      (by rw [card_subgroupOf L K hKL, hidx', hK]) this
    exact ⟨l, conj_of_sub L H K hHL hKL l hl⟩

#print axioms solvable_conj
#print axioms solvH_step

end HSZ

namespace HSZ
open Subgroup

universe u

/-- if card X = N.index then |X ⊓ M| = |M| / |N| for N ≤ M normal -/
theorem card_inf_normal {G : Type*} [Group G] [Finite G] (N M X : Subgroup G) [M.Normal]
    (hNM : N ≤ M) (hN : Nat.Coprime (Nat.card N) N.index) (hX : Nat.card X = N.index) :
    Nat.card N * Nat.card (X ⊓ M : Subgroup G) = Nat.card M := by
  have h1 := card_sup_normal M X
  have htop : M ⊔ X = ⊤ := eq_top_iff.mpr
    ((compl_of_card N X hN hX).sup_eq_top ▸ sup_le_sup_right hNM X)
  rw [htop, card_top, ← card_mul_index N, ← hX, inf_comm] at h1
  have hXpos : 0 < Nat.card X := Nat.card_pos
  apply Nat.eq_of_mul_eq_mul_right hXpos
  rw [← h1]; ring

theorem solvH_aux (n : ℕ) : ∀ {G : Type u} [Group G] [Finite G], Nat.card G = n →
    ∀ (N : Subgroup G) [N.Normal], Nat.Coprime (Nat.card N) N.index →
    ∀ H K : Subgroup G, Nat.card H = N.index → Nat.card K = N.index → Group.IsSolvable H →
    ∃ g : G, MulAut.conj g • H = K := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro G _ _ hG N _ hN H K hH hK hsol
  by_cases h1 : Nat.card H = 1
  · have hH1 : H = ⊥ := card_eq_one.mp h1
    have hK1 : K = ⊥ := card_eq_one.mp (hK.trans (hH.symm.trans h1))
    exact ⟨1, by rw [hH1, hK1, map_one, one_smul]⟩
  have h1' : 1 < Nat.card H := by
    have : 0 < Nat.card H := Nat.card_pos
    omega
  obtain ⟨p, hp, P₀, hP₀n, hP₀b, hP₀p⟩ := exists_normal_pgroup (G := H) h1'
  have : Fact p.Prime := ⟨hp⟩
  set A := P₀.map H.subtype with hAdef
  have hAH : A ≤ H := map_subtype_le P₀
  have hAb : A ≠ ⊥ := by
    rw [hAdef, Ne, map_eq_bot_iff_of_injective _ H.subtype_injective]; exact hP₀b
  have hAp : IsPGroup p A := hP₀p.map H.subtype
  have hAnorm : ∀ h ∈ H, ∀ a ∈ A, h * a * h⁻¹ ∈ A := by
    rintro h hh _ ⟨a, ha, rfl⟩
    exact ⟨⟨h, hh⟩ * a * ⟨h, hh⟩⁻¹, hP₀n.conj_mem a ha ⟨h, hh⟩, rfl⟩
  have hAdvd : Nat.card A ∣ N.index := hH ▸ card_dvd_of_le hAH
  have hNA : Nat.Coprime (Nat.card N) (Nat.card A) := hN.coprime_dvd_right hAdvd
  set M := N ⊔ A with hMdef
  have hMn : M.Normal := by
    rw [← normalizer_eq_top_iff, eq_top_iff, ← (compl_of_card N H hN hH).sup_eq_top]
    apply sup_le (le_sup_left.trans le_normalizer)
    apply le_normalizer_of_forall
    intro h hh
    rw [conj_sup, conj_normal, conj_eq_self H A hAnorm h hh]
  have hcardM : Nat.card M = Nat.card N * Nat.card A := card_sup_of_coprime N A hNA
  have hXM : ∀ X : Subgroup G, Nat.card X = N.index →
      Nat.card (X ⊓ M : Subgroup G) = Nat.card A := by
    intro X hX
    have := card_inf_normal N M X le_sup_left hN hX
    rw [hcardM] at this
    exact Nat.eq_of_mul_eq_mul_left Nat.card_pos this
  have hHM : H ⊓ M = A := (eq_of_le_of_card_ge (le_inf hAH le_sup_right)
    (hXM H hH).le).symm
  set B := K ⊓ M with hBdef
  have hBc : Nat.card B = Nat.card A := hXM K hK
  -- p-subgroups of M have order dividing |A|
  have hpM : ∀ X : Subgroup G, X ≤ M → IsPGroup p X → Nat.card X ≤ Nat.card A := by
    intro X hXM hXp
    obtain ⟨k, hk⟩ := IsPGroup.iff_card.mp hXp
    have hd : Nat.card X ∣ Nat.card N * Nat.card A := hcardM ▸ card_dvd_of_le hXM
    have hcop : Nat.Coprime (Nat.card X) (Nat.card N) := by
      rw [hk]
      apply Nat.Coprime.pow_left
      rw [Nat.Prime.coprime_iff_not_dvd hp]
      intro hpN
      obtain ⟨j, hj⟩ := IsPGroup.iff_card.mp hAp
      have hj0 : j ≠ 0 := by
        rintro rfl
        rw [pow_zero] at hj
        exact hAb (card_eq_one.mp hj)
      have hpA : p ∣ Nat.card A := hj ▸ dvd_pow_self p hj0
      exact Nat.not_coprime_of_dvd_of_dvd hp.one_lt hpN hpA hNA
    exact Nat.le_of_dvd Nat.card_pos (hcop.dvd_of_dvd_mul_left hd)
  have hBp : IsPGroup p B := by
    obtain ⟨j, hj⟩ := IsPGroup.iff_card.mp hAp
    exact IsPGroup.of_card (hBc.trans hj)
  obtain ⟨P, hP⟩ := hAp.exists_le_sylow
  obtain ⟨Q, hQ⟩ := hBp.exists_le_sylow
  obtain ⟨g, hg⟩ := MulAction.exists_smul_eq G P Q
  have hgP : MulAut.conj g • (P : Subgroup G) = Q := by rw [← hg]; rfl
  have hQM : IsPGroup p ((Q : Subgroup G) ⊓ M : Subgroup G) := Q.isPGroup.to_inf_left
  have hle := hpM _ inf_le_right hQM
  have h1 : MulAut.conj g • A = (Q : Subgroup G) ⊓ M := by
    apply eq_of_le_of_card_ge
    · rw [← hgP, ← conj_normal g M, ← conj_inf]
      exact conj_le g (le_inf hP le_sup_right)
    · rwa [card_conj]
  have h2 : B = (Q : Subgroup G) ⊓ M := eq_of_le_of_card_ge (le_inf hQ inf_le_right) (hBc ▸ hle)
  have hH1 : MulAut.conj g • H ⊓ M = B := by
    rw [← conj_normal g M, ← conj_inf, hHM, h1, h2]
  have := solvable_conj g H
  obtain ⟨g', hg'⟩ := solvH_step n ih hG N hN (MulAut.conj g • H) K B (by rw [card_conj, hH]) hK
    (B.one_lt_card_iff_ne_bot.mp (hBc ▸ A.one_lt_card_iff_ne_bot.mpr hAb))
    (hH1 ▸ inf_le_left) inf_le_left
    (hH1 ▸ le_normalizer_inf _ M) (le_normalizer_inf K M)
  exact ⟨g' * g, by rw [conj_mul, hg']⟩

#print axioms card_inf_normal
#print axioms solvH_aux

end HSZ

namespace HSZ

theorem fz (n p k m : ℕ) (hp : p.Prime) (hn : n = p ^ k * m) (hm : ¬ p ∣ m) :
    n.factorization p = k := by
  subst hn
  have hm0 : m ≠ 0 := by rintro rfl; exact hm (dvd_zero p)
  rw [Nat.factorization_mul (pow_ne_zero _ hp.ne_zero) hm0, Finsupp.add_apply,
    hp.factorization_pow, Finsupp.single_eq_same, Nat.factorization_eq_zero_of_not_dvd hm, add_zero]

open scoped Classical in
theorem hp_eq_prod (π : Set ℕ) (n : ℕ) :
    ∏ p ∈ n.primeFactors with p ∈ π, p ^ n.factorization p =
      n.factorization.prod (fun p k => if p ∈ π then p ^ k else 1) := by
  rw [Finset.prod_filter, Finsupp.prod, Nat.support_factorization]

open scoped Classical in
theorem hp_mul (π : Set ℕ) {a b : ℕ} (ha : a ≠ 0) (hb : b ≠ 0) :
    ∏ p ∈ (a * b).primeFactors with p ∈ π, p ^ (a * b).factorization p =
      (∏ p ∈ a.primeFactors with p ∈ π, p ^ a.factorization p) *
      (∏ p ∈ b.primeFactors with p ∈ π, p ^ b.factorization p) := by
  rw [hp_eq_prod, hp_eq_prod, hp_eq_prod, Nat.factorization_mul ha hb]
  apply Finsupp.prod_add_index'
  · intro p; split_ifs <;> simp
  · intro p k1 k2; split_ifs <;> simp [pow_add]

open scoped Classical in
theorem hp_prime_pow (π : Set ℕ) {p : ℕ} (hp : p.Prime) (k : ℕ) :
    ∏ q ∈ (p ^ k).primeFactors with q ∈ π, q ^ (p ^ k).factorization q =
      if p ∈ π then p ^ k else 1 := by
  rw [hp_eq_prod, hp.factorization_pow, Finsupp.prod_single_index]
  split_ifs <;> simp

open scoped Classical in
theorem hp_one (π : Set ℕ) :
    ∏ q ∈ (1 : ℕ).primeFactors with q ∈ π, q ^ (1 : ℕ).factorization q = 1 := by
  simp

open scoped Classical in
/-- the π-part times the π'-part is n -/
theorem hp_mul_compl (π : Set ℕ) {n : ℕ} (hn : n ≠ 0) :
    (∏ p ∈ n.primeFactors with p ∈ π, p ^ n.factorization p) *
      (∏ p ∈ n.primeFactors with p ∉ π, p ^ n.factorization p) = n := by
  rw [Finset.prod_filter_mul_prod_filter_not]
  exact (Nat.prod_primeFactors_pow_factorization hn).symm

open scoped Classical in
theorem coprime_hp_compl (π : Set ℕ) {p : ℕ} (hp : p.Prime) (hpi : p ∈ π) (n : ℕ) :
    Nat.Coprime p (∏ q ∈ n.primeFactors with q ∉ π, q ^ n.factorization q) := by
  apply Nat.Coprime.prod_right
  intro q hq
  rw [Finset.mem_filter] at hq
  apply Nat.Coprime.pow_right
  rw [Nat.coprime_primes hp (Nat.prime_of_mem_primeFactors hq.1)]
  rintro rfl; exact hq.2 hpi

open scoped Classical in
theorem coprime_hp (π : Set ℕ) {p : ℕ} (hp : p.Prime) (hpi : p ∉ π) (n : ℕ) :
    Nat.Coprime p (∏ q ∈ n.primeFactors with q ∈ π, q ^ n.factorization q) := by
  apply Nat.Coprime.prod_right
  intro q hq
  rw [Finset.mem_filter] at hq
  apply Nat.Coprime.pow_right
  rw [Nat.coprime_primes hp (Nat.prime_of_mem_primeFactors hq.1)]
  rintro rfl; exact hpi hq.2

#print axioms fz
#print axioms hp_eq_prod
#print axioms hp_mul
#print axioms hp_prime_pow
#print axioms hp_one
#print axioms hp_mul_compl
#print axioms coprime_hp_compl
#print axioms coprime_hp

end HSZ

namespace HSZ
open Subgroup

universe u

open scoped Classical in
/-- the π-part of n -/
noncomputable def hallPart (π : Set ℕ) (n : ℕ) : ℕ :=
  ∏ p ∈ n.primeFactors with p ∈ π, p ^ n.factorization p

open scoped Classical in
theorem hall_aux (π : Set ℕ) (n : ℕ) : ∀ {G : Type u} [Group G] [Finite G] [Group.IsSolvable G],
    Nat.card G = n → (∃ H : Subgroup G, Nat.card H = hallPart π n) ∧
    ∀ H K : Subgroup G, Nat.card H = hallPart π n → Nat.card K = hallPart π n →
      ∃ g : G, MulAut.conj g • H = K := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro G _ _ _ hG
  by_cases h1 : Nat.card G = 1
  · have hn : hallPart π n = 1 := by rw [← hG, h1]; exact hp_one π
    rw [hn]
    refine ⟨⟨⊥, card_bot⟩, fun H K hH hK => ⟨1, ?_⟩⟩
    rw [card_eq_one.mp hH, card_eq_one.mp hK, map_one, one_smul]
  have hG1 : 1 < Nat.card G := by
    have : 0 < Nat.card G := Nat.card_pos
    omega
  obtain ⟨p, hp, P, hPn, hPb, hPp⟩ := exists_normal_pgroup hG1
  have : Fact p.Prime := ⟨hp⟩
  obtain ⟨k, hk⟩ := IsPGroup.iff_card.mp hPp
  have hk0 : k ≠ 0 := by
    rintro rfl
    exact hPb (card_eq_one.mp (by rw [hk, pow_zero]))
  have hpk : 1 < p ^ k := Nat.one_lt_pow hk0 hp.one_lt
  have hQc := card_eq_card_quotient_mul_card_subgroup P
  have hQpos : 0 < Nat.card (G ⧸ P) := Nat.card_pos
  have hQlt : Nat.card (G ⧸ P) < n := by
    rw [← hG, hQc, hk]
    exact lt_mul_of_one_lt_right hQpos hpk
  have ihQ := ih _ hQlt (G := G ⧸ P) rfl
  have hsplit : hallPart π n = hallPart π (Nat.card (G ⧸ P)) * (if p ∈ π then p ^ k else 1) := by
    rw [← hG, hQc, hk]
    unfold hallPart
    rw [hp_mul π hQpos.ne' (pow_ne_zero _ hp.ne_zero), hp_prime_pow π hp]
  have hcompl : hallPart π n * ∏ q ∈ n.primeFactors with q ∉ π, q ^ n.factorization q = n := by
    unfold hallPart
    exact hp_mul_compl π (n := n) (by rw [← hG]; exact Nat.card_pos.ne')
  have hmapge : ∀ X : Subgroup G, P ≤ X →
      Nat.card (X.map (QuotientGroup.mk' P)) * p ^ k = Nat.card X := by
    intro X hX
    rw [← hk, card_map_mk, sup_of_le_left hX]
  constructor
  · -- existence
    obtain ⟨Hq, hHq⟩ := ihQ.1
    set H := Hq.comap (QuotientGroup.mk' P) with hHdef
    have hPH : P ≤ H := by
      intro x hx
      rw [hHdef, mem_comap, QuotientGroup.mk'_apply, (QuotientGroup.eq_one_iff x).mpr hx]
      exact Hq.one_mem
    have hmap : H.map (QuotientGroup.mk' P) = Hq :=
      map_comap_eq_self_of_surjective (QuotientGroup.mk'_surjective P) Hq
    have hcardH := hmapge H hPH
    rw [hmap, hHq] at hcardH
    by_cases hpi : p ∈ π
    · refine ⟨H, ?_⟩
      rw [hsplit, ← hcardH]; simp only [hpi, ↓reduceIte]
    · simp only [hpi, ↓reduceIte, mul_one] at hsplit
      rw [← hsplit] at hcardH
      have hP' : Nat.card (P.subgroupOf H) = p ^ k := by rw [card_subgroupOf H P hPH, hk]
      have hidx : (P.subgroupOf H).index = hallPart π n := by
        have h2 := card_mul_index (P.subgroupOf H)
        rw [hP', ← hcardH, mul_comm] at h2
        exact Nat.eq_of_mul_eq_mul_right (by omega) h2
      have hcop : Nat.Coprime (Nat.card (P.subgroupOf H)) (P.subgroupOf H).index := by
        rw [hP', hidx]
        exact (coprime_hp π hp hpi n).pow_left k
      obtain ⟨C, hC⟩ := exists_right_complement'_of_coprime hcop
      refine ⟨C.map H.subtype, ?_⟩
      rw [card_map_of_injective H.subtype_injective, ← hC.symm.index_eq_card, hidx]
  · -- conjugacy
    intro H K hH hK
    by_cases hpi : p ∈ π
    · simp only [hpi, ↓reduceIte] at hsplit
      have hcop : Nat.Coprime (p ^ k) (∏ q ∈ n.primeFactors with q ∉ π, q ^ n.factorization q) :=
        (coprime_hp_compl π hp hpi n).pow_left k
      have hPle : ∀ X : Subgroup G, Nat.card X = hallPart π n → P ≤ X := by
        intro X hX
        have h2 := card_sup_normal P X
        obtain ⟨t, ht⟩ := card_dvd_of_le (le_sup_right : X ≤ P ⊔ X)
        have hdvdG : Nat.card (P ⊔ X : Subgroup G) ∣ n := hG ▸ card_subgroup_dvd_card _
        have hXpos : 0 < Nat.card X := Nat.card_pos
        have htc : t ∣ ∏ q ∈ n.primeFactors with q ∉ π, q ^ n.factorization q := by
          rw [ht, ← hcompl, ← hX] at hdvdG
          exact Nat.dvd_of_mul_dvd_mul_left hXpos hdvdG
        have htp : t ∣ p ^ k := by
          rw [ht, hk, mul_assoc, mul_comm (p ^ k)] at h2
          exact Dvd.intro _ (Nat.eq_of_mul_eq_mul_left hXpos h2)
        have ht1 : t = 1 := Nat.Coprime.eq_one_of_dvd (hcop.coprime_dvd_left htp) htc
        rw [ht1, mul_one] at ht
        exact le_sup_left.trans (eq_of_le_of_card_ge le_sup_right ht.le).ge
      have hX'' : ∀ X : Subgroup G, Nat.card X = hallPart π n →
          Nat.card (X.map (QuotientGroup.mk' P)) = hallPart π (Nat.card (G ⧸ P)) := by
        intro X hX
        have h2 := hmapge X (hPle X hX)
        rw [hX, hsplit] at h2
        exact Nat.eq_of_mul_eq_mul_right (by omega) h2
      obtain ⟨q, hq⟩ := ihQ.2 _ _ (hX'' H hH) (hX'' K hK)
      obtain ⟨g, hg⟩ := conj_sup_of_quot P H K q hq
      rw [sup_of_le_left (hPle K hK)] at hg
      exact ⟨g, eq_of_le_of_card_ge (hg ▸ le_sup_left) (by rw [card_conj, hH, hK])⟩
    · simp only [hpi, ↓reduceIte, mul_one] at hsplit
      have hcop : ∀ X : Subgroup G, Nat.card X = hallPart π n →
          Nat.Coprime (Nat.card P) (Nat.card X) := by
        intro X hX
        rw [hk, hX]
        exact (coprime_hp π hp hpi n).pow_left k
      have hX'' : ∀ X : Subgroup G, Nat.card X = hallPart π n →
          Nat.card (X.map (QuotientGroup.mk' P)) = hallPart π (Nat.card (G ⧸ P)) := by
        intro X hX
        have h2 := card_map_mk P X
        rw [sup_comm, card_sup_of_coprime P X (hcop X hX), mul_comm] at h2
        rw [← hsplit, ← hX]
        exact Nat.eq_of_mul_eq_mul_left Nat.card_pos h2
      obtain ⟨q, hq⟩ := ihQ.2 _ _ (hX'' H hH) (hX'' K hK)
      obtain ⟨g, hg⟩ := conj_sup_of_quot P H K q hq
      set L := K ⊔ P with hL
      have hH1 : MulAut.conj g • H ≤ L := hg ▸ le_sup_left
      have hPL : P ≤ L := le_sup_right
      have hcardL : Nat.card L = Nat.card P * Nat.card K := by
        rw [hL, sup_comm]; exact card_sup_of_coprime P K (hcop K hK)
      have hP' : Nat.card (P.subgroupOf L) = Nat.card P := card_subgroupOf L P hPL
      have hidx : (P.subgroupOf L).index = Nat.card K := by
        have h2 := card_mul_index (P.subgroupOf L)
        rw [hP', hcardL] at h2
        exact Nat.eq_of_mul_eq_mul_left Nat.card_pos h2
      obtain ⟨l, hl⟩ := solvN_aux (Nat.card L) rfl (P.subgroupOf L) inferInstance
        (by rw [hP', hidx]; exact hcop K hK)
        ((MulAut.conj g • H).subgroupOf L) (K.subgroupOf L)
        (by rw [card_subgroupOf L _ hH1, card_conj, hidx, hH, hK])
        (by rw [card_subgroupOf L K le_sup_left, hidx])
      refine ⟨l * g, ?_⟩
      rw [conj_mul]
      exact conj_of_sub L _ K hH1 le_sup_left l hl

#print axioms hall_aux

end HSZ

/-- **Schur-Zassenhaus.** If N is a normal subgroup of a finite group G and the size of N
shares no factor with its index, then some subgroup H meets N only in the identity and,
multiplied with it, gives the whole group: H ∩ N = 1 and NH = G. -/
theorem schur_zassenhaus_exists_complement {G : Type*} [Group G] [Finite G]
    (N : Subgroup G) [N.Normal] (hN : Nat.Coprime (Nat.card N) N.index) :
    ∃ H : Subgroup G, H ⊓ N = ⊥ ∧ (N : Set G) * (H : Set G) = Set.univ := by
  obtain ⟨H, hH⟩ := Subgroup.exists_right_complement'_of_coprime hN
  refine ⟨H, ?_, ?_⟩
  · rw [inf_comm]; exact disjoint_iff.mp hH.disjoint
  · exact (Subgroup.isComplement'_def.mp hH).mul_eq

/-- **Complements are conjugate.** If N is a normal subgroup of a finite group G whose size
is coprime to its index, and N or G/N is solvable, then any two complements H and K of N
(each meeting N only in the identity, with NH = NK = G) are conjugate: K = gHg⁻¹. -/
theorem complements_conjugate_of_solvable {G : Type*} [Group G] [Finite G]
    (N : Subgroup G) [N.Normal] (hN : Nat.Coprime (Nat.card N) N.index)
    (hsolv : Group.IsSolvable N ∨ Group.IsSolvable (G ⧸ N)) (H K : Subgroup G)
    (hH : H ⊓ N = ⊥ ∧ (N : Set G) * (H : Set G) = Set.univ)
    (hK : K ⊓ N = ⊥ ∧ (N : Set G) * (K : Set G) = Set.univ) :
    ∃ g : G, MulAut.conj g • H = K := by
  have hc : ∀ X : Subgroup G, X ⊓ N = ⊥ ∧ (N : Set G) * (X : Set G) = Set.univ →
      Nat.card X = N.index := fun X hX =>
    (Subgroup.isComplement'_of_disjoint_and_mul_eq_univ
      (disjoint_iff.mpr (by rw [inf_comm]; exact hX.1)) hX.2).symm.index_eq_card.symm
  rcases hsolv with h | h
  · exact HSZ.solvN_aux _ rfl N h hN H K (hc H hH) (hc K hK)
  · have : Group.IsSolvable H := Group.isSolvable_of_isSolvable_injective
      (f := (QuotientGroup.mk' N).comp H.subtype) (by
        intro a b hab
        have h1 : (a : G)⁻¹ * b ∈ N := QuotientGroup.eq.mp hab
        have h2 : (a : G)⁻¹ * b ∈ H ⊓ N := ⟨H.mul_mem (H.inv_mem a.2) b.2, h1⟩
        rw [hH.1, Subgroup.mem_bot, inv_mul_eq_one] at h2
        exact Subtype.ext h2)
    exact HSZ.solvH_aux _ rfl N hN H K (hc H hH) (hc K hK) this

open scoped Classical in
/-- **Hall's theorem.** In a finite solvable group G, for every set π of primes there is a
subgroup whose size is |G|_π, the full part of |G| made of primes in π, and any two
subgroups of that size are conjugate. -/
theorem hall_subgroups_exist_and_are_conjugate {G : Type*} [Group G] [Finite G] [Group.IsSolvable G]
    (π : Set ℕ) :
    (∃ H : Subgroup G, Nat.card H =
        ∏ p ∈ (Nat.card G).primeFactors with p ∈ π, p ^ (Nat.card G).factorization p) ∧
    ∀ H K : Subgroup G,
      Nat.card H = ∏ p ∈ (Nat.card G).primeFactors with p ∈ π, p ^ (Nat.card G).factorization p →
      Nat.card K = ∏ p ∈ (Nat.card G).primeFactors with p ∈ π, p ^ (Nat.card G).factorization p →
      ∃ g : G, MulAut.conj g • H = K := by
    exact HSZ.hall_aux π (Nat.card G) rfl

-- A4 over the Klein group V: size 4, index 3, coprime, and 4 × 3 = 12.
example : Nat.Coprime 4 3 ∧ 4 * 3 = 12 := by decide
-- Coprimality makes cubing a bijection of V: 3a + 4b = 1 with a = -1, b = 1.
example : (-1 : ℤ) * 3 + 1 * 4 = 1 := by norm_num
-- 4^3 = 64 transversals, falling into 4 classes of 16.
example : 4 ^ 3 = 64 ∧ 4 * 16 = 64 := by norm_num
-- The 4-clock over {0, 2}: sizes 2 and 2 are not coprime.
example : ¬ Nat.Coprime 2 2 := by decide

open scoped Classical in
-- A group of 30: Hall sizes 15 for {3, 5}, 6 for {2, 3} and 10 for {2, 5}.
example :
    ∏ p ∈ (30 : ℕ).primeFactors with p ∈ ({3, 5} : Set ℕ), p ^ (30 : ℕ).factorization p = 15 ∧
    ∏ p ∈ (30 : ℕ).primeFactors with p ∈ ({2, 3} : Set ℕ), p ^ (30 : ℕ).factorization p = 6 ∧
    ∏ p ∈ (30 : ℕ).primeFactors with p ∈ ({2, 5} : Set ℕ), p ^ (30 : ℕ).factorization p = 10 := by
  have h : (30:ℕ).primeFactors = {2, 3, 5} := by
    rw [← Nat.toFinset_factors]; simp [Nat.primeFactorsList_ofNat]
  have h2 : (30:ℕ).factorization 2 = 1 := HSZ.fz 30 2 1 15 Nat.prime_two (by norm_num) (by norm_num)
  have h3 : (30:ℕ).factorization 3 = 1 := HSZ.fz 30 3 1 10 Nat.prime_three (by norm_num) (by norm_num)
  have h5 : (30:ℕ).factorization 5 = 1 := HSZ.fz 30 5 1 6 (by norm_num) (by norm_num) (by norm_num)
  rw [h]
  simp [Finset.filter_insert, Finset.filter_singleton, h2, h3, h5]

open scoped Classical in
-- A5, of size 60: the Hall sizes for {2, 3}, {3, 5} and {2, 5} are 12, 15 and 20.
example :
    ∏ p ∈ (60 : ℕ).primeFactors with p ∈ ({2, 3} : Set ℕ), p ^ (60 : ℕ).factorization p = 12 ∧
    ∏ p ∈ (60 : ℕ).primeFactors with p ∈ ({3, 5} : Set ℕ), p ^ (60 : ℕ).factorization p = 15 ∧
    ∏ p ∈ (60 : ℕ).primeFactors with p ∈ ({2, 5} : Set ℕ), p ^ (60 : ℕ).factorization p = 20 := by
  have h : (60:ℕ).primeFactors = {2, 3, 5} := by
    rw [← Nat.toFinset_factors]; simp [Nat.primeFactorsList_ofNat]
  have h2 : (60:ℕ).factorization 2 = 2 := HSZ.fz 60 2 2 15 Nat.prime_two (by norm_num) (by norm_num)
  have h3 : (60:ℕ).factorization 3 = 1 := HSZ.fz 60 3 1 20 Nat.prime_three (by norm_num) (by norm_num)
  have h5 : (60:ℕ).factorization 5 = 1 := HSZ.fz 60 5 1 12 (by norm_num) (by norm_num) (by norm_num)
  rw [h]
  simp [Finset.filter_insert, Finset.filter_singleton, h2, h3, h5]

open scoped Classical in
-- A4: the 2-part of 12 is 4, so 6 is not a Hall size; S4: Hall sizes 8 and 3 in 24.
example :
    ∏ p ∈ (12 : ℕ).primeFactors with p ∈ ({2} : Set ℕ), p ^ (12 : ℕ).factorization p = 4 ∧
    ∏ p ∈ (24 : ℕ).primeFactors with p ∈ ({2} : Set ℕ), p ^ (24 : ℕ).factorization p = 8 ∧
    ∏ p ∈ (24 : ℕ).primeFactors with p ∈ ({3} : Set ℕ), p ^ (24 : ℕ).factorization p = 3 := by
  have h12 : (12:ℕ).primeFactors = {2, 3} := by
    rw [← Nat.toFinset_factors]; simp [Nat.primeFactorsList_ofNat]
  have h24 : (24:ℕ).primeFactors = {2, 3} := by
    rw [← Nat.toFinset_factors]; simp [Nat.primeFactorsList_ofNat]
  have a2 : (12:ℕ).factorization 2 = 2 := HSZ.fz 12 2 2 3 Nat.prime_two (by norm_num) (by norm_num)
  have b2 : (24:ℕ).factorization 2 = 3 := HSZ.fz 24 2 3 3 Nat.prime_two (by norm_num) (by norm_num)
  have b3 : (24:ℕ).factorization 3 = 1 := HSZ.fz 24 3 1 8 Nat.prime_three (by norm_num) (by norm_num)
  rw [h12, h24]
  simp [Finset.filter_insert, Finset.filter_singleton, a2, b2, b3]

#print axioms schur_zassenhaus_exists_complement
#print axioms complements_conjugate_of_solvable
#print axioms hall_subgroups_exist_and_are_conjugate
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'HSZ.mem_conj' depends on axioms: [propext, Quot.sound]
'HSZ.conj_mul' depends on axioms: [propext, Quot.sound]
'HSZ.conj_normal' depends on axioms: [propext, Quot.sound]
'HSZ.conj_inf' depends on axioms: [propext, Quot.sound]
'HSZ.conj_le' depends on axioms: [propext, Quot.sound]
'HSZ.card_conj' depends on axioms: [propext, Classical.choice, Quot.sound]
'HSZ.map_conj' depends on axioms: [propext, Quot.sound]
'HSZ.card_sup_normal' depends on axioms: [propext, Classical.choice, Quot.sound]
'HSZ.card_map_mk' depends on axioms: [propext, Classical.choice, Quot.sound]
'HSZ.sup_eq_of_map_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'HSZ.conj_sup_of_quot' depends on axioms: [propext, Classical.choice, Quot.sound]
'HSZ.conj_of_sub' depends on axioms: [propext, Classical.choice, Quot.sound]
'HSZ.card_subgroupOf' depends on axioms: [propext, Classical.choice, Quot.sound]
'HSZ.card_subgroupOf_inf' depends on axioms: [propext, Classical.choice, Quot.sound]
'HSZ.compl_of_card' depends on axioms: [propext, Classical.choice, Quot.sound]
'HSZ.abelian_case' depends on axioms: [propext, Classical.choice, Quot.sound]
'HSZ.commutator_lt_of_solvable' depends on axioms: [propext, Classical.choice, Quot.sound]
'HSZ.card_sup_of_coprime' depends on axioms: [propext, Classical.choice, Quot.sound]
'HSZ.solvN_aux' depends on axioms: [propext, Classical.choice, Quot.sound]
'HSZ.exists_normal_pgroup' depends on axioms: [propext, Classical.choice, Quot.sound]
'HSZ.conj_sup' depends on axioms: [propext, Classical.choice, Quot.sound]
'HSZ.conj_eq_self' depends on axioms: [propext, Quot.sound]
'HSZ.le_normalizer_of_forall' depends on axioms: [propext, Quot.sound]
'HSZ.le_normalizer_inf' depends on axioms: [propext, Quot.sound]
'HSZ.solvable_conj' depends on axioms: [propext, Classical.choice, Quot.sound]
'HSZ.solvH_step' depends on axioms: [propext, Classical.choice, Quot.sound]
'HSZ.card_inf_normal' depends on axioms: [propext, Classical.choice, Quot.sound]
'HSZ.solvH_aux' depends on axioms: [propext, Classical.choice, Quot.sound]
'HSZ.fz' depends on axioms: [propext, Classical.choice, Quot.sound]
'HSZ.hp_eq_prod' depends on axioms: [propext, Classical.choice, Quot.sound]
'HSZ.hp_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
'HSZ.hp_prime_pow' depends on axioms: [propext, Classical.choice, Quot.sound]
'HSZ.hp_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'HSZ.hp_mul_compl' depends on axioms: [propext, Classical.choice, Quot.sound]
'HSZ.coprime_hp_compl' depends on axioms: [propext, Classical.choice, Quot.sound]
'HSZ.coprime_hp' depends on axioms: [propext, Classical.choice, Quot.sound]
'HSZ.hall_aux' depends on axioms: [propext, Classical.choice, Quot.sound]
'schur_zassenhaus_exists_complement' depends on axioms: [propext, Classical.choice, Quot.sound]
'complements_conjugate_of_solvable' depends on axioms: [propext, Classical.choice, Quot.sound]
'hall_subgroups_exist_and_are_conjugate' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> Guess first, then run it. Some asserts are pinned to the card's groups, so expect a few to stop the run.
> - **Guess first: a 21-gon.** Change every 15 in the D15 line to 21 and its primes to `[2, 3, 7]`. The chain reads 42, 21, 1, and the Hall sizes 6, 14 and 21 turn up 7, 3 and 1 times, each one class. The run then stops, finding no subgroup of size 15.
> - **Guess first: another starting transversal.** Set `T0 = trans[37]`. The same four complements appear, but the class of $`T_0`$ is now fixed by $`\langle(124)\rangle`$, so the assert pinned to $`\langle(123)\rangle`$ stops it.
> - **Guess first: A4 in place of S4.** Change `hall("S4", S4, [2, 3])` to `hall("A4", A4, [2, 3])`. The chain reads 12, 4, 1; V is the only Hall subgroup of size 4 (it is normal), and size 3 has 4. The S4 assert then stops the run.

---

## The usual mistake

> [!warning]
> **Reading the split as a direct product.** A complement glues on; it does not sit beside N. A4 is not V × (a clock of 3): the turns about corner 4 have 4 conjugates, one per corner, so they are not normal, and the gluing twists V as it goes.
>
> - **Dropping coprimality.** On the 4-clock, $`\{0, 2\}`$ has 0 complements: sizes 2 and 2 share a factor.
> - **Expecting conjugacy anyway.** V over $`\langle(12)(34)\rangle`$ has 2 complements, and they are not conjugate.
> - **Hall in a group that is not solvable.** A5 has 0 subgroups of size 15 and 0 of size 20.
> - **Any divisor as a Hall size.** A4 has 0 subgroups of size 6: Hall sizes are full prime parts, 4 or 3 here.

---

## Where you meet it in real life

- **Molecular symmetry.** Methane's rotations are the tetrahedron's 12 turns, the rotation group T in chemists' point-group tables. Dividing out the three half turns leaves a clock of 3, and T's three one-dimensional symmetry types (A and the two halves of E) are exactly that clock's three characters (rules sending each turn to a cube root of 1 that respect combining). A corner axis, a complement, meets each coset once, so each type is fixed by how it treats that one axis.
- **Galois theory.** For a polynomial solvable by radicals, the Galois group is solvable ([Solvable by radicals](../05-Fields%20and%20Galois%20Theory/07-solvability-by-radicals-and-the-quintic.md)). Each Hall subgroup then fixes a field between the base and the splitting field, whose degree over the base is the full part of the group's size for the primes left out, and conjugate Hall subgroups give conjugate fields.
- **Computer algebra.** Algorithms for finite solvable groups compute Hall subgroups by the induction of Step 6: peel off an abelian normal p-subgroup, solve the quotient, then lift by a complement.

> **Say it back**
> A complement to a normal subgroup N picks one member from each coset and is itself a subgroup. If N's size shares no factor with its index, a complement exists, found by averaging all the one-per-coset choices: coprimality makes the average possible. Complements are then conjugate, fully proved when N or the quotient is solvable, and always by the Feit-Thompson theorem. In a solvable group this gives a subgroup for every set of primes, holding the full part of the size for those primes. A4 has four complements to V, D15 has subgroups of 15, 6 and 10, and A5, not solvable, has none of 15 or 20.

---

## What this builds on

- [p-groups and nilpotent groups](01-p-groups-nilpotent-groups-and-the-frattini-subgroup.md): a p-group's centre is never trivial, the abelian foothold of Step 4, and the Frattini argument that starts its induction.
- [The Sylow theorems](../../03-Algebra/08-Groups/11-sylow-theorems.md): Sylow subgroups exist and are conjugate, which drives the Frattini argument.
- [Semidirect products](../../03-Algebra/08-Groups/12-semidirect-products.md): a normal subgroup plus a complement is exactly a semidirect product.
- [Composition series](../../03-Algebra/08-Groups/14-composition-series-and-jordan-holder.md): what solvable means, and the commutator chain the proofs peel.
- [The isomorphism theorems](../../03-Algebra/08-Groups/09-isomorphism-theorems-and-correspondence.md): the diamond theorem in Case A, and passing to quotients.

## Where this goes next

- [Transfer](03-transfer-and-burnsides-normal-complement-theorem.md): a different route to complements, where a Sylow subgroup gets a *normal* complement.
- [Finite simple groups in outline](06-finite-simple-groups-in-outline.md): the Feit-Thompson theorem that completes conjugacy, and the simple groups, such as A5, that block Hall subgroups.
- [Group extensions](../../22-Algebraic%20geometry/10-Derived%20Functors%20and%20Derived%20Categories/12-group-extensions-and-second-cohomology.md): the averaging of Step 1 recast as cohomology, which counts all the ways to glue N to a quotient.

Schur-Zassenhaus guarantees that a group with coprime sizes splits; it leaves open how many different groups the same N and quotient can glue into, which is what the gluing data counts.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Hall, P. "A Note on Soluble Groups." *Journal of the London Mathematical Society* 3 (1928). [doi:10.1112/jlms/s1-3.2.98](https://doi.org/10.1112/jlms/s1-3.2.98). Hall subgroups exist and are conjugate in a solvable group.
- Hall, P. "A Characteristic Property of Soluble Groups." *Journal of the London Mathematical Society* 12 (1937). [doi:10.1112/jlms/s1-12.2.198](https://doi.org/10.1112/jlms/s1-12.2.198). The converse: Hall subgroups for every set of primes force solvability.
- Feit, W., and J. G. Thompson. "Solvability of groups of odd order." *Pacific Journal of Mathematics* 13 (1963). [Journal page](https://msp.org/pjm/1963/13-3/p01.xhtml). Every group of odd size is solvable, which completes conjugacy of complements.
- Isaacs, I. Martin. *Finite Group Theory*. Graduate Studies in Mathematics 92, American Mathematical Society, 2008. [doi:10.1090/gsm/092](https://doi.org/10.1090/gsm/092). Split extensions and Schur-Zassenhaus by averaging transversals.
- Robinson, Derek J. S. *A Course in the Theory of Groups*, 2nd ed. Graduate Texts in Mathematics 80, Springer, 1996. [doi:10.1007/978-1-4419-8594-1](https://doi.org/10.1007/978-1-4419-8594-1). Hall subgroups and Schur-Zassenhaus with full proofs.

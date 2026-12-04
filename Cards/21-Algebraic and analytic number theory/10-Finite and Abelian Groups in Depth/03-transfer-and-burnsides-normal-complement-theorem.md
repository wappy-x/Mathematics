# Transfer: multiplying coset representatives gives a homomorphism from a finite group to an abelian quotient of a subgroup, and Burnside's test for a normal p-complement

[Syllabus](../../../SYLLABUS.md) → [Algebraic and analytic number theory](../README.md) → [Finite and Abelian Groups in Depth](../README.md#s10) → Transfer

---

## General Overview

A regular pentagon has 10 symmetries: five turns r, r², r³, r⁴ and 1 (no move), and five flips. Together they form the dihedral group D5, a group of order 10. Fix one flip, f, and the two-member subgroup P = {1, f}. P cuts D5 into five cosets of two members each ([Cosets and Lagrange's theorem](../../03-Algebra/08-Groups/04-cosets-and-lagranges-theorem.md)).

Now let a symmetry act on those five cosets by multiplying from the left. The flip f leaves one coset in place and swaps the other four in two pairs. The turn r carries the five cosets round in one cycle of length 5.

The **transfer** turns each such shuffle into one member of P. A coset that f fixes contributes f. A pair that f swaps contributes f twice, which is 1. So the transfer of f is f × 1 × 1 = f. The turn r returns to its start after five steps, so its transfer is r⁵ = 1.

Its target P is **abelian**: the order of multiplying does not matter. That makes the product well defined, and it makes the transfer respect multiplication: it is a **homomorphism**. The members it sends to 1 form its **kernel** K, and like every kernel, K is **normal**: conjugating K by any member g, to get $`gKg^{-1}`$, gives K back. Here the kernel is the five turns.

The five turns share only 1 with P, and together they fill D5. They form a **normal complement** of P.

**Transfer records what a member of a finite group does to the cosets of a subgroup, and returns a homomorphism into an abelian group; when a Sylow p-subgroup (a subgroup of the largest prime-power size) commutes with everything that maps it to itself, the transfer's kernel is a normal subgroup that fills the rest of the group.**

The same argument gives every group of order 30 a normal subgroup of order 15. It also proves that every group whose order has no repeated prime factor is solvable: built from abelian pieces, as Step 7 defines.

**What kind of fact this is:** a construction (the transfer, shown to be well defined and a homomorphism) and a theorem (Burnside's normal complement theorem), both proved on this card in Why it works. The focal subgroup theorem and Frobenius's normal p-complement theorem are stated with sources, not proved. The code checks the claims on the named groups it builds; that is evidence for those groups, and the proofs cover all finite groups.

### The picture: how f and r shuffle the five cosets of P

Each coset is $`r^kP = \{r^k, r^kf\}`$. Multiplying by f sends $`r^kP`$ to $`r^{-k}P`$, because $`f r^k = r^{-k} f`$.

```mermaid
flowchart LR
    subgraph F["the flip f: one fixed coset, two swaps"]
        A0["P = 1, f"] -->|"f"| A0
        A1["rP"] <-->|"f"| A4["r⁴P"]
        A2["r²P"] <-->|"f"| A3["r³P"]
    end
    subgraph R["the turn r: one cycle of length 5"]
        B0["P"] -->|"r"| B1["rP"] -->|"r"| B2["r²P"] -->|"r"| B3["r³P"] -->|"r"| B4["r⁴P"] -->|"r"| B0
    end
```

The fixed coset gives f; each swap gives f² = 1; the long cycle gives r⁵ = 1.

---

## The formula

Notation, in words first. G is a finite group and H a subgroup with n cosets; n is the **index**, written $`[G:H]`$. A **transversal** is a list $`t_1, \dots, t_n`$ that picks one member from each left coset $`t_iH`$.

Take any member g of G. Multiplying $`t_i`$ by g lands in some coset $`t_jH`$, so $`gt_i`$ is $`t_j`$ times a leftover member $`h_i`$ of H. Write $`\sigma(i)`$ for that j: σ is the shuffle that g makes of the cosets.

```math
g\,t_i = t_{\sigma(i)}\,h_i, \qquad V(g) = h_1 h_2 \cdots h_n \ \text{ taken in } H/H'
```

**Read it aloud:** push each chosen representative by g, keep the part that slips into H, and multiply all the slipped parts, ignoring the order of multiplication.

Here $`H'`$ is the **commutator subgroup** of H: the subgroup built from all $`a^{-1}b^{-1}ab`$ with a and b in H. Dividing by it gives $`H/H'`$, the largest abelian quotient of H ([Normal subgroups and quotient groups](../../03-Algebra/08-Groups/06-normal-subgroups-and-quotient-groups.md)). When H is already abelian, $`H'`$ is just 1, and V lands in H itself. Every example on this card except one warning has abelian H.

The **cycle formula** computes the same thing from the cycles of g on the cosets. Suppose a cycle has length k and starts at the coset $`tH`$. Then $`g^k`$ returns $`tH`$ to itself, so $`t^{-1}g^kt`$ lies in H. One such member comes from each cycle:

```math
V(g) = \prod_{\text{cycles of } g \text{ on } G/H} t^{-1}\,g^{k}\,t
```

**Read it aloud:** for each cycle, go round it once, and record where you land inside H.

**Burnside's normal complement theorem.** Let p be a prime and P a Sylow p-subgroup of G ([The Sylow theorems](../../03-Algebra/08-Groups/11-sylow-theorems.md)). Its **normaliser** $`N(P)`$ is the set of members g with $`gPg^{-1} = P`$. Suppose every member of P commutes with every member of $`N(P)`$: P lies in the **centre** of its normaliser. Then the kernel K of the transfer $`V : G \to P`$ satisfies

```math
K \trianglelefteq G, \qquad \lvert K\rvert = \frac{\lvert G\rvert}{\lvert P\rvert}, \qquad K \cap P = \{1\}
```

**Read it aloud:** K is normal, it has exactly the size left over after P, and it shares only 1 with P. Such a K is a **normal p-complement**.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`G`$, $`\lvert G\rvert = 2m`$ | the finite group; its order, written 2m in the order-2m result | D5, order 10, m = 5 | more cosets to shuffle |
| $`H`$, $`P`$, $`p`$ | the subgroup; P when it is a Sylow p-subgroup for the prime p | P = {1, f}, p = 2 | a bigger P leaves a smaller complement |
| $`n = [G:H]`$ | the index: how many cosets | 5 | more pieces multiplied into V |
| $`t_1, \dots, t_n`$ | the transversal: one chosen member per coset | 1, r, r², r³, r⁴ | another choice; V does not change |
| $`g`$, $`x`$; $`r`$, $`f`$ | the member being transferred, called x when it lies in P; in D5, r is the turn by a fifth and f the chosen flip | f, r | — |
| $`\sigma`$ | the shuffle g makes of the cosets | f: one fixed, two swaps | — |
| $`h_i`$ | the leftover part in H: $`gt_i = t_{\sigma(i)}h_i`$ | f, five times over | — |
| $`k`$, $`t`$ | a cycle's length, and the representative it starts at | f: lengths 1, 2, 2 | — |
| $`V(g)`$ | the transfer of g | V(f) = f, V(r) = 1 | — |
| $`H'`$, $`H/H'`$; $`G'`$ | the commutator subgroup; H made abelian; G′ the same subgroup for G | 1; P itself; the five turns | — |
| $`N(P)`$, $`N(Q)`$ | the normaliser: members g with $`gPg^{-1} = P`$ (likewise for any subgroup Q) | P itself, order 2 | a bigger normaliser makes centrality harder |
| $`K`$ | the kernel of V: the normal p-complement | the five turns | — |

### When it holds

- **H has finite index.** The product needs finitely many factors. G itself may be infinite in general, but every group on this card is finite.
- **The target is abelian.** Multiplied inside a non-abelian H, the product depends on the transversal: for S4 (all 24 shuffles of 4 points) into its 8-member subgroup D4 (the symmetries of a square), two transversals disagree on 12 of the 24 members.
- **P lies in the centre of N(P).** In A4 (the 12 even shuffles of 4 points) with p = 2, P has four members and its normaliser is all of A4, where a 3-cycle shuffles P's three non-identity members. The transfer then sends all 12 members to 1, and no normal 2-complement appears.
- **P is a full Sylow subgroup.** The proof needs n prime to p, so that $`x \mapsto x^n`$ loses nothing on P. A smaller p-subgroup can have index divisible by p.
- **For the smallest-prime corollary, p is the smallest prime factor of |G|.** In S3 (the 6 shuffles of 3 points, the symmetries of a triangle) with p = 3, the turn r is sent to 1, not to r², and the kernel is all 6 members.

---

## Why it works

### Step 0: the idea

A homomorphism into an abelian group is easy to find a kernel for, and every kernel is normal. The problem is to build one when G is large and unknown.

Transfer builds it from the cosets. A member g moves each chosen representative into some coset, overshooting by a member of H. Those overshoots, multiplied in an abelian group, form a total that respects multiplication. For a Sylow subgroup lying in the centre of its normaliser, the total on P is the power $`x^n`$. That power loses nothing on P, so the kernel is a normal subgroup that misses P.

### Step 1: the answer does not depend on the transversal

Replace each $`t_i`$ by $`t_ia_i`$ with $`a_i`$ in H; that is the only freedom. Each leftover $`h_i`$ becomes $`a_{\sigma(i)}^{-1}h_ia_i`$. In the abelian group $`H/H'`$ the product of all of them is the old product times $`\prod a_i`$ divided by $`\prod a_{\sigma(i)}`$. Since σ only reorders the indices, those two products are equal and cancel.

On D5, the transversal 1, r, …, r⁴ gives f five times, so V(f) = f⁵ = f. The other transversal in the code, the largest member of each coset, gives the same V on all 10 members.

### Step 2: the transfer respects multiplication

Push by g′ first and then by g. Then $`g'\,t_i = t_{\sigma'(i)}\,h'_i`$ and $`g\,t_{\sigma'(i)} = t_{\sigma\sigma'(i)}\,h_{\sigma'(i)}`$. So the leftover part for $`gg'`$ at position i is $`h_{\sigma'(i)}h'_i`$.

Multiply over all i. In an abelian group the order of factors does not matter. The $`h_{\sigma'(i)}`$ run over all the $`h_j`$ once, because σ′ is a reordering. So $`V(gg') = V(g)\,V(g')`$. The code confirms this on all 100 pairs in D5.

### Step 3: the cycle formula

By Step 1, any transversal will do, so choose a good one. For a cycle of length k starting at $`tH`$, use the representatives $`t, gt, g^2t, \dots, g^{k-1}t`$ for its k cosets.

Pushing each by g gives the next one exactly, with leftover part 1. The last one goes to $`g^kt`$, which lies back in $`tH`$, with leftover part $`t^{-1}g^kt`$. So each cycle gives one factor, and V(g) is their product.

On D5: f fixes P, giving $`1^{-1}f\,1 = f`$. f swaps $`rP`$ and $`r^4P`$, giving $`r^{-1}f^2r = 1`$, and likewise for the other pair. So V(f) = f, agreeing with Step 1.

### Step 4: Burnside's theorem

Now H = P, a Sylow p-subgroup in the centre of its normaliser. Then P is abelian, so V maps into P itself.

Take x in P and a cycle with representative t. Both $`x^k`$ and $`t^{-1}x^kt`$ lie in P, and they are conjugate in G. The fusion lemma below shows they are conjugate by a member of $`N(P)`$. That member commutes with all of P, so $`t^{-1}x^kt = x^k`$. Multiply over the cycles; their lengths add up to n:

```math
V(x) = x^{k_1 + k_2 + \cdots} = x^{n}
```

The index n is prime to p, and the order of x is a power of p. So $`x^n = 1`$ only when x = 1: V is one-to-one on P, so it reaches all of P. The kernel K then has $`\lvert G\rvert / \lvert P\rvert`$ members and meets P only in 1.

<details>
<summary>Detailed proof: the fusion lemma</summary>

Claim: P is an abelian Sylow p-subgroup of G, x and y lie in P, and $`y = t^{-1}xt`$ for some t in G. Then $`y = u^{-1}xu`$ for some u in $`N(P)`$.

Let C be the set of members of G that commute with y, a subgroup. P is abelian, so P lies in C. Since x commutes with all of P, the conjugate $`y = t^{-1}xt`$ commutes with all of $`t^{-1}Pt`$, so $`t^{-1}Pt`$ lies in C too.

Both are Sylow p-subgroups of C, since they have the largest p-power size possible in G. By Sylow's conjugacy theorem inside C, $`c^{-1}(t^{-1}Pt)c = P`$ for some c in C.

Put u = tc. Then $`u^{-1}Pu = P`$, so u lies in $`N(P)`$. And $`u^{-1}xu = c^{-1}(t^{-1}xt)c = c^{-1}yc = y`$, because c commutes with y. (C, c, u and y are local names in this proof only.)

</details>

### Step 5: groups of order 2m with m odd

A group of order 2 is a Sylow 2-subgroup here, and it always lies in the centre of its normaliser: conjugation must fix its one non-identity member. So Burnside gives a normal subgroup of order m.

A second road needs no transfer. Multiplying every member of G on the left by an involution x (a member with $`x^2 = 1`$, x ≠ 1) fixes nothing. It splits the 2m members into m swaps. With m odd, that is an odd permutation ([Permutations](../../03-Algebra/08-Groups/03-permutations-and-the-symmetric-group.md)). The members that act as even permutations form a subgroup of index 2, of order m.

For order 30, either road gives a normal subgroup K of order 15. By the Sylow card, every group of order 15 is cyclic. So G contains a cyclic group of order 15 with a quotient of order 2.

### Step 6: the smallest prime with a cyclic Sylow subgroup

Let p be the smallest prime dividing |G|, and suppose P is cyclic of order $`p^a`$. Each member of $`N(P)`$ acts on P by conjugation. Members commuting with all of P act trivially, and P is one of them. So the distinct actions form a group whose size divides $`[N(P):P]`$, which is prime to p.

That group also sits inside the automorphisms of the cyclic group P (the ways to relabel P that respect multiplication). There are $`\varphi(p^a) = p^{a-1}(p-1)`$ of them, with φ the totient ([Euler's totient](../../02-Number%20theory/04-Powers%20on%20the%20Clock/03-eulers-totient.md)). So the group's size divides p − 1.

A size above 1 would have a prime factor below p. But every prime factor of the size divides |G|, so it is at least p. The size is 1: P lies in the centre of $`N(P)`$, and Burnside gives a normal p-complement.

### Step 7: squarefree order means solvable

A number is **squarefree** when no prime divides it twice, as with 30 = 2 × 3 × 5. A group is **solvable** when a chain of subgroups, each normal in the one before, descends from G to 1 with every step's quotient abelian ([Solvable by radicals](../05-Fields%20and%20Galois%20Theory/07-solvability-by-radicals-and-the-quintic.md)).

Induct on |G|. Every Sylow subgroup has prime order, so it is cyclic. Step 6, at the smallest prime p, gives a normal K of order |G|/p. K again has squarefree order, so it is solvable by induction. The quotient G/K has prime order p, so it is abelian. Add G at the top of K's chain.

### Step 8: two stronger statements, stated without proof

- **The focal subgroup theorem.** For a Sylow p-subgroup P, the part of P inside the commutator subgroup $`G'`$ is generated by all $`x^{-1}y`$ with x, y in P conjugate in G. It is proved with the transfer (Isaacs, chapter 5).
- **Frobenius's normal p-complement theorem.** G has a normal p-complement exactly when, for every p-subgroup Q other than 1, the actions of $`N(Q)`$ on Q by conjugation form a group whose order is a power of p (Robinson, chapter 10).

Burnside's theorem is the case that needs only the Sylow subgroup itself.

---

## Worked numbers, by hand

D5 with P = {1, f}, n = 5, transversal 1, r, r², r³, r⁴. A flip reverses a turn, so $`f r^i = r^{-i} f`$.

| Step | Arithmetic | Value |
| --- | --- | --- |
| index of P | 10 / 2 | 5 cosets |
| leftover parts of f | $`f r^i = r^{5-i}\cdot f`$, so each $`h_i`$ is f | f, f, f, f, f |
| V(f) by the definition | f⁵, and f² = 1 | f |
| cycles of f on the cosets | P fixed; rP ↔ r⁴P; r²P ↔ r³P | lengths 1, 2, 2 |
| V(f) by the cycle formula | $`f \cdot r^{-1}f^2r \cdot r^{-2}f^2r^2`$ | f · 1 · 1 = f |
| leftover parts of r | $`r\cdot r^i = r^{i+1}`$, and $`r\cdot r^4 = 1`$ | 1, 1, 1, 1, 1 |
| V(r) by the cycle formula | one cycle of length 5: r⁵ | 1 |
| V of a general member | $`V(r^kf^s) = V(r)^kV(f)^s = f^s`$ | 1 exactly on turns |
| kernel K | the members sent to 1 | **the five turns, order 5** |
| conjugates of P | $`r^kPr^{-k}`$ | 5 different subgroups |
| order 30, each of four groups | Burnside at p = 2 | kernel of order **15** |

The kernel of the transfer is the subgroup of five turns: normal, of order 10 / 2, and sharing only 1 with P. The flip subgroup P itself is not normal, since it has five conjugates.

The four order-30 groups in the code are D15 (the symmetries of a 15-gon), S3 × Z mod 5, D5 × Z mod 3 and the cyclic group Z mod 30. Each has its normal subgroup of order 15, found by the transfer and again by the sign of a permutation. Their involutions have normalisers of sizes 2, 10, 6 and 30, so the four groups are different.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| S3 with p = 3, where 3 is not the smallest prime of 6 | V(r) = 1, not r²; kernel all 6 | N(P) is all 6 of S3, and a flip inverts r, so P is not central |
| A4 with p = 2 | kernel 12 of 12 | P has 4 members and N(P) is all 12 of A4; a 3-cycle shuffles P |
| A5 (the 60 even shuffles of 5 points), order 60 = 2 × 30 with m = 30 even | involution makes 30 swaps; 0 members act oddly | The sign road needs m odd; A5 has no subgroup of index 2 |
| S4 into D4, multiplied inside D4 | two transversals disagree on 12 of 24 | D4 is not abelian; modulo its 2-member commutator subgroup they agree on 24 of 24 |

The code prints all four.

---

## Code, from first principles, and it actually runs

Nothing is imported. Groups are lists of permutations, built by closing a few generators under multiplication. The transfer is computed by two roads: straight from the definition, and by the cycle formula. Each road runs with two transversals: the smallest and the largest member of each coset. A third road, the parity of left multiplication, checks every order-2m kernel without any transfer. Solvability is checked by taking commutator subgroups until 1 is reached; the number of steps is the **derived length**.

### Python

```python
# Transfer and Burnside's normal complement theorem -- the check behind the card.
# Standard library only.  Groups are permutations of 0..n-1, stored as tuples;
# a*b means "b first, then a".  The transfer is computed two ways (straight
# from the definition, and by the cycle formula), with two transversals, and
# the order-2m result is cross-checked by a third road: the sign of a permutation.
def mul(a, b): return tuple(a[i] for i in b)
def inv(a):
    out = [0] * len(a)
    for i, x in enumerate(a): out[x] = i
    return tuple(out)
def power(a, k):
    out = tuple(range(len(a)))
    for _ in range(k): out = mul(a, out)
    return out
def closure(gens):                               # every product of the generators
    e = tuple(range(len(gens[0]))); seen = {e}; todo = [e]
    while todo:
        x = todo.pop()
        for g in gens:
            y = mul(g, x)
            if y not in seen: seen.add(y); todo.append(y)
    return sorted(seen)
def perm(n, f): return tuple(f(i) % n for i in range(n))
def glue(*parts):                                # permutations of disjoint blocks, side by side
    out, off = [], 0
    for p in parts: out += [x + off for x in p]; off += len(p)
    return tuple(out)
def cosets(G, H, pick):                          # one representative per left coset gH
    blocks = sorted({tuple(sorted(mul(g, h) for h in H)) for g in G})
    return [pick(b) for b in blocks]
def where(T, H, x):                              # the j with x in T[j]H, and the H-part
    for j, t in enumerate(T):
        h = mul(inv(t), x)
        if h in H: return j, h
def transfer_def(T, H, g):                       # road 1: g t_i = t_j h_i, multiply the h_i
    out = tuple(range(len(g)))
    for t in T: out = mul(out, where(T, H, mul(g, t))[1])
    return out
def cycles(T, H, g):                             # how g shuffles the cosets
    seen, out = set(), []
    for i in range(len(T)):
        if i in seen: continue
        c, j = [], i
        while j not in seen: seen.add(j); c.append(j); j = where(T, H, mul(g, T[j]))[0]
        out.append(c)
    return out
def transfer_cyc(T, H, g):                       # road 2: one t^-1 g^k t per cycle
    out = tuple(range(len(g)))
    for c in cycles(T, H, g):
        t = T[c[0]]; out = mul(out, mul(inv(t), mul(power(g, len(c)), t)))
    return out
def sign(G, g):                                  # road 3: g acting on G by left multiplication
    seen, cyc = set(), 0
    for x in G:
        if x in seen: continue
        cyc += 1
        while x not in seen: seen.add(x); x = mul(g, x)
    return len(G) - cyc                          # number of swaps; even means sign +1
def derived(G):
    return closure([mul(mul(inv(a), inv(b)), mul(a, b)) for a in G for b in G])
def yn(c): return "yes" if c else "no"
def nsize(G, H): return sum(sorted(mul(mul(g, h), inv(g)) for h in H) == sorted(H) for g in G)

r5, f5 = perm(5, lambda i: i + 1), perm(5, lambda i: -i)
D5, e5 = closure([r5, f5]), power(r5, 0)
P = [e5, f5]
name = {mul(power(r5, k), power(f5, s)): (["", "r"] + [f"r^{j}" for j in range(2, 5)])[k] + "f" * s or "1"
        for k in range(5) for s in range(2)}
def names(xs): return ", ".join(name[x] for x in xs)
T1 = [power(r5, k) for k in range(5)]
T2 = cosets(D5, P, max)
conj = len({tuple(sorted(mul(mul(g, h), inv(g)) for h in P)) for g in D5})
print(f"D5: order {len(D5)}; P = {{1, f}}; cosets {len(T1)}; conjugates of P: {conj}")
for g, lab in [(f5, "f"), (r5, "r")]:
    parts = names(where(T1, P, mul(g, t))[1] for t in T1)
    print(f"{lab}: P-parts with transversal 1, r, ..., r^4: {parts}; product {name[transfer_def(T1, P, g)]}")
    cyc = cycles(T1, P, g)
    pieces = names(mul(inv(T1[c[0]]), mul(power(g, len(c)), T1[c[0]])) for c in cyc)
    print(f"{lab}: coset cycles {cyc}; cycle formula pieces {pieces} -> {name[transfer_cyc(T1, P, g)]}")
V = {g: transfer_def(T1, P, g) for g in D5}
same = all(V[g] == transfer_cyc(T1, P, g) == transfer_def(T2, P, g) == transfer_cyc(T2, P, g) for g in D5)
hom = all(V[mul(a, b)] == mul(V[a], V[b]) for a in D5 for b in D5)
K = [g for g in D5 if V[g] == e5]
print(f"two roads x two transversals agree on all 10: {yn(same)}; V(ab) = V(a)V(b) for all 100 pairs: {yn(hom)}")
print(f"kernel: {names(K)}; size {len(K)}; meets P only in 1: {yn([g for g in K if g in P] == [e5])}")
print(f"odd swap count under left multiplication: {names(g for g in D5 if sign(D5, g) % 2)}; f makes {sign(D5, f5)} swaps")
assert same and hom and len(K) == 5 and V[f5] == f5 and V[r5] == e5 and conj == 5
assert sorted(K) == sorted(g for g in D5 if sign(D5, g) % 2 == 0)

def test(label, G, P):                           # Burnside's hypothesis, the transfer and the checks
    T, x = cosets(G, P, min), P[1]
    N = [g for g in G if sorted(mul(mul(g, h), inv(g)) for h in P) == sorted(P)]
    central = all(mul(g, y) == mul(y, g) for g in N for y in P)
    Vx = {g: transfer_cyc(T, P, g) for g in G}
    K = [g for g in G if Vx[g] == P[0]]
    agree = all(Vx[g] == transfer_def(T, P, g) == transfer_def(cosets(G, P, max), P, g) for g in G)
    D, steps = G, 0
    while len(D) > 1 and steps < 6: D, steps = derived(D), steps + 1
    solv = len(D) == 1
    print(f"{label}: |G| {len(G)}, |P| {len(P)}, |N(P)| {len(N)}, P central in it: {yn(central)}; kernel size {len(K)}; "
          f"V(x) = x^{len(T)}: {yn(Vx[x] == power(x, len(T)))}; roads agree: {yn(agree)}; solvable: {yn(solv)}, derived length {steps}")
    return central, len(K), agree, solv, K
r15, f15 = perm(15, lambda i: i + 1), perm(15, lambda i: -i)
s3r, s3f, c5, c3 = perm(3, lambda i: i + 1), perm(3, lambda i: -i), perm(5, lambda i: i + 1), perm(3, lambda i: i + 1)
i5, i3 = power(c5, 0), power(c3, 0)
thirty = [("D15", [r15, f15], f15),
          ("S3 x Z mod 5", [glue(s3r, i5), glue(s3f, i5), glue(i3, c5)], glue(s3f, i5)),
          ("D5 x Z mod 3", [glue(r5, i3), glue(f5, i3), glue(e5, c3)], glue(f5, i3)),
          ("Z mod 30", [glue((1, 0), c3, c5)], glue((1, 0), i3, i5))]
for lab, gens, inv2 in thirty:
    G = closure(gens)
    c, k, a, s, K = test(lab, G, [power(inv2, 0), inv2])
    sk = sorted(g for g in G if sign(G, g) % 2 == 0)
    print(f"   members with an even swap count: {len(sk)}, the same set as the kernel: {yn(sk == sorted(K))}")
    assert c and k == 15 and a and s and sk == sorted(K)
a7, b7 = perm(7, lambda i: i + 1), perm(7, lambda i: 2 * i)
c, k, a, s, _ = test("order 21", closure([a7, b7]), [power(b7, 0), b7, power(b7, 2)])
assert c and k == 7 and a and s

S3 = closure([s3r, s3f]); A3 = [power(s3r, k) for k in range(3)]
VS = transfer_cyc(cosets(S3, A3, min), A3, s3r)
print(f"break 1, S3 with p = 3: |N(P)| {nsize(S3, A3)}; V(r) is the identity: {yn(VS == A3[0])}, not r^2; kernel size {sum(transfer_cyc(cosets(S3, A3, min), A3, g) == A3[0] for g in S3)}")
A4 = closure([(1, 2, 0, 3), (1, 0, 3, 2)]); V4 = sorted(closure([(1, 0, 3, 2), (2, 3, 0, 1)]))
TA = cosets(A4, V4, min)
print(f"break 2, A4 with p = 2: |P| {len(V4)}, |N(P)| {nsize(A4, V4)}; kernel size {sum(transfer_cyc(TA, V4, g) == V4[0] for g in A4)} of 12; V((01)(23)) = 1: {yn(transfer_cyc(TA, V4, (1, 0, 3, 2)) == V4[0])}")
A5 = closure([(1, 2, 3, 4, 0), (1, 2, 0, 3, 4)]); t = (1, 0, 3, 2, 4)
print(f"break 3, A5 = 2 x 30: (01)(23) makes {sign(A5, t)} swaps; members with an odd count: {sum(sign(A5, g) % 2 for g in A5)}")
S4 = closure([(1, 2, 3, 0), (1, 0, 2, 3)]); D4 = closure([(1, 2, 3, 0), (0, 3, 2, 1)])
Ta, Tb, Z = cosets(S4, D4, min), cosets(S4, D4, max), [(0, 1, 2, 3), (2, 3, 0, 1)]
diff = sum(transfer_def(Ta, D4, g) != transfer_def(Tb, D4, g) for g in S4)
modz = sum(sorted(mul(transfer_def(Ta, D4, g), z) for z in Z) == sorted(mul(transfer_def(Tb, D4, g), z) for z in Z) for g in S4)
print(f"break 4, S4 into D4 unabelianised: transversals disagree on {diff} of 24; agree modulo D4's commutators on {modz}")
D5c = derived(D5); triv = all(transfer_cyc(cosets(D5, D5c, min), D5c, g) == e5 for g in D5)
print(f"D4's commutator subgroup has size {len(derived(D4))}; D5's has size {len(D5c)}, transfer into it trivial: {yn(triv)}")
assert triv and len(D5c) == 5                    # Furtwangler on D5: the transfer into D5' is trivial
assert VS == A3[0] and transfer_cyc(TA, V4, (1, 0, 3, 2)) == V4[0] and sign(A5, t) == 30 and modz == 24 and diff > 0
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
D5: order 10; P = {1, f}; cosets 5; conjugates of P: 5
f: P-parts with transversal 1, r, ..., r^4: f, f, f, f, f; product f
f: coset cycles [[0], [1, 4], [2, 3]]; cycle formula pieces f, 1, 1 -> f
r: P-parts with transversal 1, r, ..., r^4: 1, 1, 1, 1, 1; product 1
r: coset cycles [[0, 1, 2, 3, 4]]; cycle formula pieces 1 -> 1
two roads x two transversals agree on all 10: yes; V(ab) = V(a)V(b) for all 100 pairs: yes
kernel: 1, r, r^2, r^3, r^4; size 5; meets P only in 1: yes
odd swap count under left multiplication: f, rf, r^2f, r^3f, r^4f; f makes 5 swaps
D15: |G| 30, |P| 2, |N(P)| 2, P central in it: yes; kernel size 15; V(x) = x^15: yes; roads agree: yes; solvable: yes, derived length 2
   members with an even swap count: 15, the same set as the kernel: yes
S3 x Z mod 5: |G| 30, |P| 2, |N(P)| 10, P central in it: yes; kernel size 15; V(x) = x^15: yes; roads agree: yes; solvable: yes, derived length 2
   members with an even swap count: 15, the same set as the kernel: yes
D5 x Z mod 3: |G| 30, |P| 2, |N(P)| 6, P central in it: yes; kernel size 15; V(x) = x^15: yes; roads agree: yes; solvable: yes, derived length 2
   members with an even swap count: 15, the same set as the kernel: yes
Z mod 30: |G| 30, |P| 2, |N(P)| 30, P central in it: yes; kernel size 15; V(x) = x^15: yes; roads agree: yes; solvable: yes, derived length 1
   members with an even swap count: 15, the same set as the kernel: yes
order 21: |G| 21, |P| 3, |N(P)| 3, P central in it: yes; kernel size 7; V(x) = x^7: yes; roads agree: yes; solvable: yes, derived length 2
break 1, S3 with p = 3: |N(P)| 6; V(r) is the identity: yes, not r^2; kernel size 6
break 2, A4 with p = 2: |P| 4, |N(P)| 12; kernel size 12 of 12; V((01)(23)) = 1: yes
break 3, A5 = 2 x 30: (01)(23) makes 30 swaps; members with an odd count: 0
break 4, S4 into D4 unabelianised: transversals disagree on 12 of 24; agree modulo D4's commutators on 24
D4's commutator subgroup has size 2; D5's has size 5, transfer into it trivial: yes
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Transfer and Burnside's normal complement theorem -- the same check as the Python, in Rust.
// No crates.  Permutations of 0..n-1 as vectors; a*b means "b first, then a".  Transfer two
// ways (definition, cycle formula), two transversals, and the sign road for order 2m.
use std::collections::{BTreeMap, BTreeSet};
type P = Vec<usize>;
fn mul(a: &P, b: &P) -> P { b.iter().map(|&i| a[i]).collect() }
fn inv(a: &P) -> P { let mut o = vec![0; a.len()]; for (i, &x) in a.iter().enumerate() { o[x] = i } o }
fn id(n: usize) -> P { (0..n).collect() }
fn power(a: &P, k: usize) -> P { let mut o = id(a.len()); for _ in 0..k { o = mul(a, &o) } o }
fn closure(gens: &[P]) -> Vec<P> {                    // every product of the generators
    let e = id(gens[0].len());
    let mut seen: BTreeSet<P> = BTreeSet::new(); seen.insert(e.clone());
    let mut todo = vec![e];
    while let Some(x) = todo.pop() {
        for g in gens { let y = mul(g, &x); if seen.insert(y.clone()) { todo.push(y) } }
    }
    seen.into_iter().collect()
}
fn perm(n: i64, f: impl Fn(i64) -> i64) -> P { (0..n).map(|i| f(i).rem_euclid(n) as usize).collect() }
fn glue(parts: &[&P]) -> P {                          // permutations of disjoint blocks, side by side
    let (mut o, mut off) = (vec![], 0);
    for p in parts { o.extend(p.iter().map(|x| x + off)); off += p.len() }
    o
}
fn cosets(g: &[P], h: &[P], take_max: bool) -> Vec<P> {   // one representative per left coset gH
    let mut blocks: BTreeSet<Vec<P>> = BTreeSet::new();
    for x in g { let mut b: Vec<P> = h.iter().map(|y| mul(x, y)).collect(); b.sort(); blocks.insert(b); }
    blocks.into_iter().map(|b| if take_max { b[b.len() - 1].clone() } else { b[0].clone() }).collect()
}
fn locate(t: &[P], h: &[P], x: &P) -> (usize, P) {     // the j with x in T[j]H, and the H-part
    for (j, tj) in t.iter().enumerate() { let y = mul(&inv(tj), x); if h.contains(&y) { return (j, y) } }
    panic!("no coset")
}
fn transfer_def(t: &[P], h: &[P], g: &P) -> P {      // road 1: g t_i = t_j h_i, multiply the h_i
    let mut o = id(g.len());
    for ti in t { o = mul(&o, &locate(t, h, &mul(g, ti)).1) }
    o
}
fn cycles(t: &[P], h: &[P], g: &P) -> Vec<Vec<usize>> {   // how g shuffles the cosets
    let (mut seen, mut out) = (BTreeSet::new(), vec![]);
    for i in 0..t.len() {
        if seen.contains(&i) { continue }
        let (mut c, mut j) = (vec![], i);
        while !seen.contains(&j) { seen.insert(j); c.push(j); j = locate(t, h, &mul(g, &t[j])).0 }
        out.push(c);
    }
    out
}
fn piece(t: &[P], g: &P, c: &[usize]) -> P { let s = &t[c[0]]; mul(&inv(s), &mul(&power(g, c.len()), s)) }
fn transfer_cyc(t: &[P], h: &[P], g: &P) -> P {      // road 2: one t^-1 g^k t per cycle
    let mut o = id(g.len());
    for c in cycles(t, h, g) { o = mul(&o, &piece(t, g, &c)) }
    o
}
fn sign(gr: &[P], g: &P) -> usize {                  // road 3: g acting on G by left multiplication
    let (mut seen, mut cyc) = (BTreeSet::new(), 0);
    for x0 in gr {
        if seen.contains(x0) { continue }
        cyc += 1;
        let mut x = x0.clone();
        while !seen.contains(&x) { seen.insert(x.clone()); x = mul(g, &x) }
    }
    gr.len() - cyc                                    // number of swaps; even means sign +1
}
fn derived(g: &[P]) -> Vec<P> {
    let mut c = vec![];
    for a in g { for b in g { c.push(mul(&mul(&inv(a), &inv(b)), &mul(a, b))) } }
    closure(&c)
}
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn sorted(mut v: Vec<P>) -> Vec<P> { v.sort(); v }
fn conjset(g: &P, h: &[P]) -> Vec<P> { sorted(h.iter().map(|y| mul(&mul(g, y), &inv(g))).collect()) }
fn nsize(g: &[P], h: &[P]) -> usize { g.iter().filter(|a| conjset(a, h) == sorted(h.to_vec())).count() }

fn test(label: &str, g: &[P], p: &[P]) -> (bool, usize, bool, bool, Vec<P>) {
    let (t, x) = (cosets(g, p, false), &p[1]);
    let n: Vec<&P> = g.iter().filter(|a| conjset(a, p) == sorted(p.to_vec())).collect();
    let central = n.iter().all(|a| p.iter().all(|y| mul(a, y) == mul(y, a)));
    let vx: BTreeMap<P, P> = g.iter().map(|a| (a.clone(), transfer_cyc(&t, p, a))).collect();
    let k: Vec<P> = g.iter().filter(|a| vx[*a] == p[0]).cloned().collect();
    let tm = cosets(g, p, true);
    let agree = g.iter().all(|a| vx[a] == transfer_def(&t, p, a) && vx[a] == transfer_def(&tm, p, a));
    let (mut d, mut steps) = (g.to_vec(), 0);
    while d.len() > 1 && steps < 6 { d = derived(&d); steps += 1 }
    let solv = d.len() == 1;
    println!("{}: |G| {}, |P| {}, |N(P)| {}, P central in it: {}; kernel size {}; V(x) = x^{}: {}; roads agree: {}; solvable: {}, derived length {}",
        label, g.len(), p.len(), n.len(), yn(central), k.len(), t.len(), yn(vx[x] == power(x, t.len())), yn(agree), yn(solv), steps);
    (central, k.len(), agree, solv, k)
}

fn main() {
    let (r5, f5) = (perm(5, |i| i + 1), perm(5, |i| -i));
    let (d5, e5) = (closure(&[r5.clone(), f5.clone()]), id(5));
    let p = vec![e5.clone(), f5.clone()];
    let mut name: BTreeMap<P, String> = BTreeMap::new();
    for k in 0..5 { for s in 0..2 {
        let base = match k { 0 => String::new(), 1 => "r".to_string(), _ => format!("r^{}", k) };
        let lab = format!("{}{}", base, if s == 1 { "f" } else { "" });
        name.insert(mul(&power(&r5, k), &power(&f5, s)), if lab.is_empty() { "1".to_string() } else { lab });
    } }
    let names = |xs: &[P]| xs.iter().map(|x| name[x].clone()).collect::<Vec<_>>().join(", ");
    let t1: Vec<P> = (0..5).map(|k| power(&r5, k)).collect();
    let t2 = cosets(&d5, &p, true);
    let conj: BTreeSet<Vec<P>> = d5.iter().map(|g| conjset(g, &p)).collect();
    println!("D5: order {}; P = {{1, f}}; cosets {}; conjugates of P: {}", d5.len(), t1.len(), conj.len());
    for (g, lab) in [(&f5, "f"), (&r5, "r")] {
        let parts: Vec<P> = t1.iter().map(|t| locate(&t1, &p, &mul(g, t)).1).collect();
        println!("{}: P-parts with transversal 1, r, ..., r^4: {}; product {}", lab, names(&parts), name[&transfer_def(&t1, &p, g)]);
        let cyc = cycles(&t1, &p, g);
        let pieces: Vec<P> = cyc.iter().map(|c| piece(&t1, g, c)).collect();
        println!("{}: coset cycles {:?}; cycle formula pieces {} -> {}", lab, cyc, names(&pieces), name[&transfer_cyc(&t1, &p, g)]);
    }
    let v: BTreeMap<P, P> = d5.iter().map(|g| (g.clone(), transfer_def(&t1, &p, g))).collect();
    let same = d5.iter().all(|g| v[g] == transfer_cyc(&t1, &p, g) && v[g] == transfer_def(&t2, &p, g) && v[g] == transfer_cyc(&t2, &p, g));
    let hom = d5.iter().all(|a| d5.iter().all(|b| v[&mul(a, b)] == mul(&v[a], &v[b])));
    let k: Vec<P> = d5.iter().filter(|g| v[*g] == e5).cloned().collect();
    let meets: Vec<&P> = k.iter().filter(|g| p.contains(g)).collect();
    println!("two roads x two transversals agree on all 10: {}; V(ab) = V(a)V(b) for all 100 pairs: {}", yn(same), yn(hom));
    println!("kernel: {}; size {}; meets P only in 1: {}", names(&k), k.len(), yn(meets == vec![&e5]));
    let odd: Vec<P> = d5.iter().filter(|g| sign(&d5, g) % 2 == 1).cloned().collect();
    println!("odd swap count under left multiplication: {}; f makes {} swaps", names(&odd), sign(&d5, &f5));
    assert!(same && hom && k.len() == 5 && v[&f5] == f5 && v[&r5] == e5 && conj.len() == 5);
    assert!(k == d5.iter().filter(|g| sign(&d5, g) % 2 == 0).cloned().collect::<Vec<P>>());

    let (r15, f15) = (perm(15, |i| i + 1), perm(15, |i| -i));
    let (s3r, s3f, c5, c3) = (perm(3, |i| i + 1), perm(3, |i| -i), perm(5, |i| i + 1), perm(3, |i| i + 1));
    let (i5, i3, sw) = (id(5), id(3), vec![1, 0]);
    let thirty: Vec<(&str, Vec<P>, P)> = vec![
        ("D15", vec![r15.clone(), f15.clone()], f15.clone()),
        ("S3 x Z mod 5", vec![glue(&[&s3r, &i5]), glue(&[&s3f, &i5]), glue(&[&i3, &c5])], glue(&[&s3f, &i5])),
        ("D5 x Z mod 3", vec![glue(&[&r5, &i3]), glue(&[&f5, &i3]), glue(&[&e5, &c3])], glue(&[&f5, &i3])),
        ("Z mod 30", vec![glue(&[&sw, &c3, &c5])], glue(&[&sw, &i3, &i5]))];
    for (lab, gens, inv2) in thirty {
        let g = closure(&gens);
        let (c, k, a, s, kk) = test(lab, &g, &[id(inv2.len()), inv2.clone()]);
        let sk: Vec<P> = g.iter().filter(|x| sign(&g, x) % 2 == 0).cloned().collect();
        println!("   members with an even swap count: {}, the same set as the kernel: {}", sk.len(), yn(sk == kk));
        assert!(c && k == 15 && a && s && sk == kk);
    }
    let (a7, b7) = (perm(7, |i| i + 1), perm(7, |i| 2 * i));
    let (c, k7, a, s, _) = test("order 21", &closure(&[a7, b7.clone()]), &[id(7), b7.clone(), power(&b7, 2)]);
    assert!(c && k7 == 7 && a && s);

    let s3 = closure(&[s3r.clone(), s3f]);
    let a3: Vec<P> = (0..3).map(|k| power(&s3r, k)).collect();
    let ts = cosets(&s3, &a3, false);
    let vs = transfer_cyc(&ts, &a3, &s3r);
    println!("break 1, S3 with p = 3: |N(P)| {}; V(r) is the identity: {}, not r^2; kernel size {}", nsize(&s3, &a3), yn(vs == a3[0]),
        s3.iter().filter(|g| transfer_cyc(&ts, &a3, g) == a3[0]).count());
    let (a4, v4) = (closure(&[vec![1, 2, 0, 3], vec![1, 0, 3, 2]]), closure(&[vec![1, 0, 3, 2], vec![2, 3, 0, 1]]));
    let (ta, dbl) = (cosets(&a4, &v4, false), vec![1, 0, 3, 2]);
    println!("break 2, A4 with p = 2: |P| {}, |N(P)| {}; kernel size {} of 12; V((01)(23)) = 1: {}", v4.len(), nsize(&a4, &v4),
        a4.iter().filter(|g| transfer_cyc(&ta, &v4, g) == v4[0]).count(), yn(transfer_cyc(&ta, &v4, &dbl) == v4[0]));
    let (a5, t) = (closure(&[vec![1, 2, 3, 4, 0], vec![1, 2, 0, 3, 4]]), vec![1, 0, 3, 2, 4]);
    println!("break 3, A5 = 2 x 30: (01)(23) makes {} swaps; members with an odd count: {}",
        sign(&a5, &t), a5.iter().map(|g| sign(&a5, g) % 2).sum::<usize>());
    let (s4, d4) = (closure(&[vec![1, 2, 3, 0], vec![1, 0, 2, 3]]), closure(&[vec![1, 2, 3, 0], vec![0, 3, 2, 1]]));
    let (ta4, tb4, z) = (cosets(&s4, &d4, false), cosets(&s4, &d4, true), vec![id(4), vec![2, 3, 0, 1]]);
    let diff = s4.iter().filter(|g| transfer_def(&ta4, &d4, g) != transfer_def(&tb4, &d4, g)).count();
    let modz = s4.iter().filter(|g| {
        let (x, y) = (transfer_def(&ta4, &d4, g), transfer_def(&tb4, &d4, g));
        sorted(z.iter().map(|w| mul(&x, w)).collect()) == sorted(z.iter().map(|w| mul(&y, w)).collect())
    }).count();
    println!("break 4, S4 into D4 unabelianised: transversals disagree on {} of 24; agree modulo D4's commutators on {}", diff, modz);
    let dd5 = derived(&d5); let td = cosets(&d5, &dd5, false); let triv = d5.iter().all(|g| transfer_cyc(&td, &dd5, g) == e5);
    println!("D4's commutator subgroup has size {}; D5's has size {}, transfer into it trivial: {}", derived(&d4).len(), dd5.len(), yn(triv));
    assert!(triv && dd5.len() == 5);                     // Furtwangler on D5: the transfer into D5' is trivial
    assert!(vs == a3[0] && transfer_cyc(&ta, &v4, &dbl) == v4[0] && sign(&a5, &t) == 30 && modz == 24 && diff > 0);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
D5: order 10; P = {1, f}; cosets 5; conjugates of P: 5
f: P-parts with transversal 1, r, ..., r^4: f, f, f, f, f; product f
f: coset cycles [[0], [1, 4], [2, 3]]; cycle formula pieces f, 1, 1 -> f
r: P-parts with transversal 1, r, ..., r^4: 1, 1, 1, 1, 1; product 1
r: coset cycles [[0, 1, 2, 3, 4]]; cycle formula pieces 1 -> 1
two roads x two transversals agree on all 10: yes; V(ab) = V(a)V(b) for all 100 pairs: yes
kernel: 1, r, r^2, r^3, r^4; size 5; meets P only in 1: yes
odd swap count under left multiplication: f, rf, r^2f, r^3f, r^4f; f makes 5 swaps
D15: |G| 30, |P| 2, |N(P)| 2, P central in it: yes; kernel size 15; V(x) = x^15: yes; roads agree: yes; solvable: yes, derived length 2
   members with an even swap count: 15, the same set as the kernel: yes
S3 x Z mod 5: |G| 30, |P| 2, |N(P)| 10, P central in it: yes; kernel size 15; V(x) = x^15: yes; roads agree: yes; solvable: yes, derived length 2
   members with an even swap count: 15, the same set as the kernel: yes
D5 x Z mod 3: |G| 30, |P| 2, |N(P)| 6, P central in it: yes; kernel size 15; V(x) = x^15: yes; roads agree: yes; solvable: yes, derived length 2
   members with an even swap count: 15, the same set as the kernel: yes
Z mod 30: |G| 30, |P| 2, |N(P)| 30, P central in it: yes; kernel size 15; V(x) = x^15: yes; roads agree: yes; solvable: yes, derived length 1
   members with an even swap count: 15, the same set as the kernel: yes
order 21: |G| 21, |P| 3, |N(P)| 3, P central in it: yes; kernel size 7; V(x) = x^7: yes; roads agree: yes; solvable: yes, derived length 2
break 1, S3 with p = 3: |N(P)| 6; V(r) is the identity: yes, not r^2; kernel size 6
break 2, A4 with p = 2: |P| 4, |N(P)| 12; kernel size 12 of 12; V((01)(23)) = 1: yes
break 3, A5 = 2 x 30: (01)(23) makes 30 swaps; members with an odd count: 0
break 4, S4 into D4 unabelianised: transversals disagree on 12 of 24; agree modulo D4's commutators on 24
D4's commutator subgroup has size 2; D5's has size 5, transfer into it trivial: yes
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves Burnside's theorem and its two consequences for every finite group, using Mathlib's transfer.

- Take a Sylow p-subgroup P that lies in the centre of N(P). Then the transfer's kernel K is normal, has |G| / |P| members, and meets P only in 1.
- Suppose m is odd and G has order 2m. Then G has a normal subgroup of order m.
- Every group of squarefree order is solvable.
- In D5, Lean computes f² = 1, f⁵ = f and r⁵ = 1, and counts the five turns.
- It also checks that 30 = 2 × 15 with 15 odd, and that 30 is squarefree.

The transversal's freedom, the cycle formula, the transfer values in D5 and the four broken cases are left to the Python and Rust checks.

```lean
-- Transfer: when a Sylow p-subgroup P lies in the centre of its normaliser, the kernel of the transfer from G to P is a normal subgroup of order |G|/|P| meeting P only in 1, so groups of order 2m with m odd have a normal subgroup of order m and groups of squarefree order are solvable.
import Mathlib.GroupTheory.Transfer
import Mathlib.GroupTheory.Solvable
import Mathlib.GroupTheory.SpecificGroups.Dihedral
import Mathlib.Data.Nat.Squarefree
import Mathlib.GroupTheory.SpecificGroups.ZGroup

open Subgroup

/-- **Burnside's normal complement theorem.** Let G be a finite group, p a prime and P a
Sylow p-subgroup of G that lies in the centre of its normaliser: every member of the
normaliser N(P) commutes with every member of P. Then the kernel K of the transfer
V : G → P is normal in G, has |G| / |P| members, and shares only 1 with P. -/
theorem burnside_normal_complement {G : Type*} [Group G] [Finite G] {p : ℕ} [Fact p.Prime]
    (P : Sylow p G) (hP : normalizer (P : Subgroup G) ≤ centralizer (P : Set G)) :
    (MonoidHom.transferSylow P hP).ker.Normal ∧
      Nat.card (MonoidHom.transferSylow P hP).ker = Nat.card G / Nat.card P ∧
      (MonoidHom.transferSylow P hP).ker ⊓ (P : Subgroup G) = ⊥ := by
  have h := MonoidHom.ker_transferSylow_isComplement' P hP
  refine ⟨MonoidHom.normal_ker _, ?_, disjoint_iff.mp h.disjoint⟩
  have hc := h.card_mul_card
  have hpos : 0 < Nat.card P := Nat.card_pos
  rw [← hc, Nat.mul_div_cancel _ hpos]

/-- **Groups of order 2m with m odd.** A finite group of order 2m, with m odd, has a normal
subgroup of order m. -/
theorem exists_normal_subgroup_card_eq_of_card_eq_two_mul_odd {G : Type*} [Group G] [Finite G]
    {m : ℕ} (hm : Odd m) (hG : Nat.card G = 2 * m) :
    ∃ K : Subgroup G, K.Normal ∧ Nat.card K = m := by
  have hm0 : m ≠ 0 := by rintro rfl; exact absurd hm (by decide)
  obtain ⟨P⟩ : Nonempty (Sylow 2 G) := inferInstance
  have hP2 : Nat.card P = 2 := by
    rw [P.card_eq_multiplicity, hG, Nat.factorization_mul (by norm_num) hm0]
    have h0 : (Nat.factorization m) 2 = 0 :=
      Nat.factorization_eq_zero_of_not_dvd (by rwa [← even_iff_two_dvd, Nat.not_even_iff_odd])
    simp [h0, Nat.Prime.factorization_self Nat.prime_two]
  have hcyc : IsCyclic P := isCyclic_of_prime_card hP2
  have hmin : (Nat.card G).minFac = 2 := by
    rw [hG]; exact Nat.minFac_eq_two_iff _ |>.mpr (dvd_mul_right 2 m)
  have h := IsCyclic.isComplement' hmin hcyc
  refine ⟨_, MonoidHom.normal_ker (MonoidHom.transferSylow P (hcyc.normalizer_le_centralizer hmin)), ?_⟩
  have hc := h.card_mul_card
  rw [hP2, hG, mul_comm] at hc
  exact Nat.eq_of_mul_eq_mul_left (by norm_num) hc

/-- **Squarefree order means solvable.** A finite group whose order is squarefree (no prime
divides it twice) is solvable. -/
theorem isSolvable_of_squarefree_card {G : Type*} [Group G] [Finite G]
    (hG : Squarefree (Nat.card G)) : IsSolvable G := by
  have := IsZGroup.of_squarefree hG
  exact (inferInstance : Group.IsSolvable G)

open DihedralGroup

-- D5, the symmetries of a regular pentagon, has 10 members; P = {1, f} has 10 / 2 = 5 cosets.
example : Fintype.card (DihedralGroup 5) = 10 := by decide
example : 10 / 2 = 5 := by norm_num

-- The flip f = sr 0 has f² = 1, and a flip reverses a turn: f rⁱ = r⁻ⁱ f for every i.
example : (sr 0 : DihedralGroup 5) * sr 0 = 1 := by decide
example : ∀ i : ZMod 5, (sr 0 : DihedralGroup 5) * r i = r (-i) * sr 0 := by decide

-- V(f) by the definition: five leftover parts, each f, so V(f) = f⁵ = f.
example : (sr 0 : DihedralGroup 5) ^ 5 = sr 0 := by decide

-- V(r) by the cycle formula: one cycle of length 5, so V(r) = r⁵ = 1.
example : (r 1 : DihedralGroup 5) ^ 5 = 1 := by decide

-- The kernel, the five turns, has 5 members.
example : (Finset.univ.filter (fun g : DihedralGroup 5 => ∃ i : ZMod 5, g = r i)).card = 5 := by
  decide

-- Order 30 = 2 × 15 with 15 odd, and 30 = 2 × 3 × 5 is squarefree.
example : 30 = 2 * 15 ∧ Odd 15 := by decide
example : Squarefree 30 := by decide +kernel

#print axioms burnside_normal_complement
#print axioms exists_normal_subgroup_card_eq_of_card_eq_two_mul_odd
#print axioms isSolvable_of_squarefree_card
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'burnside_normal_complement' depends on axioms: [propext, Classical.choice, Quot.sound]
'exists_normal_subgroup_card_eq_of_card_eq_two_mul_odd' depends on axioms: [propext, Classical.choice, Quot.sound]
'isSolvable_of_squarefree_card' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - **Guess first: does the transversal matter?** In `cosets`, replace `pick(b)` by `b[1]`, the second member of each coset. Every transfer into an abelian subgroup is unchanged, as Step 1 proves. Only the non-abelian S4-into-D4 count moves, from 12 to 0 of 24, and the last assert stops the run.
> - **Guess first: what if the cycle formula forgets to go round?** In `transfer_cyc`, change `power(g, len(c))` to `power(g, 1)`. The roads now disagree on D5, and the first assert stops the run.
> - **Guess first: a group of order 42.** Add `r21, f21 = perm(21, lambda i: i + 1), perm(21, lambda i: -i)` and `test("D21", closure([r21, f21]), [power(f21, 0), f21])`. The kernel has 21 members, since 21 is odd.
> - **Guess first: A4 with p = 3, where 3 is not the smallest prime.** Add `c = (1, 2, 0, 3)` and `test("A4, p = 3", A4, [power(c, 0), c, power(c, 2)])`. Here N(P) is P itself, of order 3, so P is central after all, and the kernel is the 4-member subgroup of double swaps. The smallest-prime rule is sufficient, not necessary.

---

## The usual mistake

> [!warning]
> **Reading Burnside's theorem as "P is normal".** It says the opposite kind of thing: the *complement* K is normal, and P usually is not. In D5 the flip subgroup P has 5 conjugates, while the five turns form the normal kernel.
>
> - **Forgetting the abelian target.** Multiplying leftover parts inside a non-abelian subgroup gives answers that depend on the transversal: 12 of 24 members of S4 disagree into D4.
> - **Using a prime that is not the smallest.** S3 has a cyclic Sylow 3-subgroup, but 3 is not its smallest prime. Its transfer sends everything to 1, and S3 has no normal subgroup of order 2.
> - **Assuming V(x) = xⁿ without the centrality.** In A4 with p = 2, $`x^3 = x`$ for x = (01)(23), yet V(x) = 1.
> - **Using the sign road with m even.** In A5, of order 2 × 30, every involution makes 30 swaps, an even number, and no member acts oddly.

---

## Where you meet it in real life

- **The search for simple groups.** A **simple** group has no normal subgroups except 1 and itself. By Step 5, a simple group of order 2m with m odd has order 2. By Step 7, a simple group of squarefree order has prime order. With the Feit–Thompson theorem (every group of odd order is solvable, 1963), a non-abelian simple group has order divisible by 4. A5, of order 60 = 4 × 15, fits. More in [Finite simple groups in outline](06-finite-simple-groups-in-outline.md).
- **Listing all groups of an order.** Every group of order 30 has a normal cyclic subgroup of order 15, so it is that subgroup twisted by one involution ([Semidirect products](../../03-Algebra/08-Groups/12-semidirect-products.md)). The involution may invert the 3-part, the 5-part, both or neither: the four groups in the code.
- **Class field theory.** The principal ideal theorem says every ideal of a number field becomes principal in its Hilbert class field, the field defined on [Artin reciprocity](../09-Local%20Fields%20and%20Class%20Field%20Theory/05-artin-reciprocity-and-the-hilbert-class-field.md). Artin reduced it to a group statement: the transfer from a finite group into its commutator subgroup, made abelian, sends everything to 1. Furtwängler proved that in 1930; it is stated here without proof. The code checks it on D5, whose commutator subgroup is the five turns.

> **Say it back**
> A transfer pushes one representative of each coset by a member g and multiplies the parts that slip into the subgroup, in an abelian group. The answer does not depend on the representatives, and it respects multiplication. The cycle formula computes it one cycle at a time: in D5, the flip gives f and the turn gives 1. When a Sylow p-subgroup commutes with its whole normaliser, the transfer is the power xⁿ on it, so its kernel is a normal subgroup of the leftover size. That gives every group of order 30 a normal subgroup of order 15, and makes every group of squarefree order solvable.

---

## What this builds on

- [Hall subgroups and Schur-Zassenhaus](02-hall-subgroups-and-schur-zassenhaus.md): subgroups whose order is prime to their index, and complements to normal ones; this card finds a normal complement to a Sylow subgroup instead.
- [p-groups and nilpotent groups](01-p-groups-nilpotent-groups-and-the-frattini-subgroup.md): groups of prime-power order, the kind of subgroup this card transfers into.
- [The Sylow theorems](../../03-Algebra/08-Groups/11-sylow-theorems.md): existence and conjugacy of Sylow subgroups, used in the fusion lemma, and the cyclic group of order 15.
- [Group actions](../../03-Algebra/08-Groups/08-group-actions-and-counting.md): a group shuffling a set, here the cosets, and the cycles of that shuffle.
- [Normal subgroups and quotient groups](../../03-Algebra/08-Groups/06-normal-subgroups-and-quotient-groups.md): kernels are normal, and $`H/H'`$ is a quotient.

## Where this goes next

- [Primitive permutation groups](04-primitive-permutation-groups-and-blocks.md): the next card, on groups acting on points without preserving any block system.
- [Finite simple groups in outline](06-finite-simple-groups-in-outline.md): transfer arguments rule out many orders for a simple group.
- [Group homology and the Schur multiplier](../../22-Algebraic%20geometry/10-Derived%20Functors%20and%20Derived%20Categories/13-group-homology-and-the-schur-multiplier.md): transfer reappears as a map on homology, where the first homology group is $`H/H'`$.

The question this card leaves open: when P is not abelian, how much of G can the transfer into $`P/P'`$ still detect?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Isaacs, I. Martin. *Finite Group Theory*. American Mathematical Society, Graduate Studies in Mathematics 92, 2008. [doi:10.1090/gsm/092](https://doi.org/10.1090/gsm/092). Chapter 5, "Transfer", and chapter 10, "More transfer theory": the definition, the cycle formula, Burnside's theorem and the focal subgroup theorem.
- Robinson, Derek J. S. *A Course in the Theory of Groups*, 2nd ed. Springer, Graduate Texts in Mathematics 80, 1996. [doi:10.1007/978-1-4419-8594-1](https://doi.org/10.1007/978-1-4419-8594-1). Chapter 10, "The Transfer and Its Applications": Burnside's theorem and Frobenius's normal p-complement criterion.
- Rotman, Joseph J. *An Introduction to the Theory of Groups*, 4th ed. Springer, Graduate Texts in Mathematics 148, 1995. [doi:10.1007/978-1-4612-4176-8](https://doi.org/10.1007/978-1-4612-4176-8). Chapter 7, "Extensions and Cohomology": the transfer and Burnside's theorem at textbook pace.
- Feit, Walter, and John G. Thompson. "Solvability of Groups of Odd Order." *Pacific Journal of Mathematics* 13, no. 3 (1963), in six chapters from page 775. [doi:10.2140/pjm.1963.13-3](https://doi.org/10.2140/pjm.1963.13-3), the issue that holds all six; each chapter has its own DOI, starting with Chapter I at 10.2140/pjm.1963.13.775. The odd-order theorem used in Where you meet it.

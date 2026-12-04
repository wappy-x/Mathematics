# Commuting probability and random generation: two random elements of a finite nonabelian group commute with probability at most 5/8, and two random permutations generate A_n or S_n with probability tending to 1

[Syllabus](../../../SYLLABUS.md) → [Algebraic and analytic number theory](../README.md) → [Finite and Abelian Groups in Depth](../README.md#s10) → Commuting probability and random generation

---

## General Overview

A square tile sits in its recess eight ways: four turns and four flips. Those eight moves form the group D4. Pick two moves at random, each from all eight, and do them in both orders. There are 64 ordered pairs. In 40 of them the two orders give the same position. So two random moves **commute** (give one result in either order) with probability 40/64 = 5/8.

That 5/8 is a ceiling. In 1973 W. H. Gustafson proved that no finite group whose moves do not all commute can beat it. A group either commutes always (probability 1) or at most 5/8 of the time: nothing lies in between. The six shuffles of three cards, S3, commute 18 times in 36. The 24 shuffles of four, S4, commute only 120 times in 576.

The count needs no search over pairs. It is the number of **conjugacy classes** (families of look-alike moves) times the group's size: D4 has 5 classes, so 5 × 8 = 40 pairs commute.

The second half of the card asks another question of two random shuffles. Do they **generate** the whole group? That means every shuffle can be built by composing the two, in some order, as often as needed. For four cards, 312 of the 576 pairs build every shuffle or every **even shuffle** (one made of an even number of swaps). For five cards, 9,120 of 14,400 do: about 63 percent. In 1969 John Dixon proved that this share tends to 1 as the number of cards grows.

**Two random elements of a finite group commute with probability equal to its number of conjugacy classes divided by its order, which is at most 5/8 unless the group is abelian; and two random shuffles of n cards build every shuffle, or every even one, with probability tending to 1.**

**What kind of fact this is:** two theorems proved on this card in Why it works (the class count and Gustafson's 5/8 bound); Dixon's theorem, stated with its proof in outline and a named source; the rate 1 − 1/n, stated with Babai's 1989 proof as its source. The counts for three to six cards are exact. The shares for 8 to 20 cards are a seeded random sample: evidence, not proof.

### The picture: the share of pairs that build A_n or S_n

```mermaid
%%{init: {"theme": "base", "themeVariables": {"xyChart": {"backgroundColor": "#fffaf0", "titleColor": "#1d1d1d", "xAxisLabelColor": "#1d1d1d", "xAxisTitleColor": "#1d1d1d", "xAxisTickColor": "#1d1d1d", "xAxisLineColor": "#1d1d1d", "yAxisLabelColor": "#1d1d1d", "yAxisTitleColor": "#1d1d1d", "yAxisTickColor": "#1d1d1d", "yAxisLineColor": "#1d1d1d", "plotColorPalette": "#e76f51, #2a9d8f, #264653"}}}}%%
xychart-beta
    title "Two random shuffles of n cards: share that build A_n or S_n"
    x-axis "Number of cards, n" ["3", "4", "5", "6", "8", "12", "16", "20"]
    y-axis "Share of ordered pairs" 0.5 --> 1
    line [0.7222, 0.5417, 0.6333, 0.5889, 0.8065, 0.9060, 0.9280, 0.9505]
    line [0.7222, 0.7396, 0.7683, 0.7979, 0.8474, 0.9048, 0.9319, 0.9467]
    line [0.6667, 0.7500, 0.8000, 0.8333, 0.8750, 0.9167, 0.9375, 0.9500]
```

Orange: pairs that build every even shuffle or every shuffle, exact for n = 3 to 6 and from 2,000 sampled pairs for n = 8 to 20. Green: pairs that are **transitive** (together they can carry any card to any place), exact for every n. Dark: the curve 1 − 1/n. The orange line dips at n = 4 and n = 6, then climbs toward 1 beside the green line. A sampled point can sit slightly above green, as at n = 12 and n = 20; that is sampling error, since every giant pair is transitive.

---

## The formula

Notation first, in words. G is a finite group and $`\lvert G\rvert`$ its **order** (its number of members). Write $`ab`$ for "do b, then a". The **centre** $`Z(G)`$ is the set of members that commute with everything. A group is **abelian** when every pair commutes, so that $`Z(G) = G`$. The number of conjugacy classes is $`k(G)`$ ([Conjugacy and the class equation](../../03-Algebra/08-Groups/10-conjugacy-and-the-class-equation.md)).

```math
\Pr(ab = ba) = \frac{\#\{(a, b) : ab = ba\}}{\lvert G\rvert^2} = \frac{k(G)}{\lvert G\rvert} \le \frac{5}{8} \quad \text{when } G \text{ is not abelian}
```

**Read it aloud:** the chance that two random members commute is the share of ordered pairs that commute. It equals the number of classes over the order, and it is at most five eighths for any nonabelian group.

For D4: 40/64 = 5/8. For the second half, $`S_n`$ is the group of all shuffles of n cards and $`A_n`$ its even shuffles, half of them. For shuffles $`\sigma`$ and $`\tau`$ (here shuffles, not wing 07's divisor functions), the **generated subgroup** $`\langle \sigma, \tau\rangle`$ is every shuffle built by composing them repeatedly.

```math
\Pr\bigl(\langle \sigma, \tau\rangle \supseteq A_n\bigr) \to 1 \text{ as } n \to \infty, \qquad \Pr\bigl(\langle \sigma, \tau\rangle \supseteq A_n\bigr) = 1 - \frac{1}{n} + O\!\left(\frac{1}{n^2}\right)
```

**Read it aloud:** the chance that two random shuffles build at least every even shuffle tends to 1, and it falls short of 1 by about one over the number of cards.

A subgroup containing $`A_n`$ is $`A_n`$ or $`S_n`$; together these two are called the **giants**. The left statement is Dixon's 1969 theorem, the right one Babai's 1989 sharpening. Here $`O(1/n^2)`$ is a term at most a constant times $`1/n^2`$ (wing 14's big O).

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`G`$, $`\lvert G\rvert`$ | a finite group, and its order | D4, 8 moves | more pairs to count |
| $`a`$, $`b`$, $`x`$, $`g`$, $`z_1`$, $`ab`$ | members of G ($`z_1`$ a central one); do b, then a | tile moves | — |
| $`k(G)`$, $`c`$ | the number of conjugacy classes; one class's size | 5; 1, 1, 2, 2, 2 | the commuting share rises |
| $`Z(G)`$, $`z`$ | the centre: members commuting with all; its share of G | do nothing and half turn; 2/8 | Gustafson's bound rises |
| $`C(x)`$ | the centraliser: members commuting with $`x`$ | 4 for a quarter turn | more commuting pairs |
| $`\Pr`$ | probability over uniform, independent choices | 5/8 | — |
| $`n`$ | the number of cards | 4 | the giant share tends to 1 |
| $`S_n`$, $`A_n`$ | all shuffles; the even shuffles | 24 and 12 for n = 4 | — |
| $`\sigma`$, $`\tau`$ | two random shuffles | a pair from 576 | — |
| $`\langle \sigma, \tau\rangle`$, $`H`$, $`m`$ | everything they build together; any subgroup; its number of cosets | S4 for 216 pairs | — |
| $`p`$, $`h`$, $`s`$ | a prime cycle length in Jordan's test; a shuffle that is one p-cycle; a block size | 5 when n = 8 | — |
| $`O(1/n^2)`$ | at most a constant times $`1/n^2`$ | — | the error shrinks |

### When it holds

- **A finite group.** The count divides by $`\lvert G\rvert^2`$. An infinite group has no uniform random member, so the question needs extra structure.
- **Ordered pairs, chosen independently, repeats allowed.** Count unordered pairs of different moves in D4 and 16 of 28 commute: 4/7, not 5/8.
- **A nonabelian group, for 5/8.** The cyclic group Z/8 (eight clock positions under addition) is abelian, and its share is 1.
- **"A_n or S_n", not "S_n" alone.** Two even shuffles can only build even shuffles. Of S5's 9,120 good pairs, 2,280 build $`A_5`$ only.
- **Large n, for Dixon.** The share is not monotone for small n: 0.6333 at five cards, 0.5889 at six.

---

## Why it works

### Step 0: count pairs by their first member

Fix $`a`$. The members $`b`$ that commute with it form its **centraliser** $`C(a)`$. So the commuting pairs number $`\sum_a \lvert C(a)\rvert`$, a sum over all members.

The class equation card shows that a class's size times the centraliser of any member is $`\lvert G\rvert`$ (orbit-stabiliser). Group the sum by class. A class of size $`c`$ contributes $`c`$ members, each with centraliser $`\lvert G\rvert / c`$: total $`\lvert G\rvert`$. So every class contributes exactly $`\lvert G\rvert`$, and the commuting pairs number $`k(G)\,\lvert G\rvert`$.

In D4 the classes have sizes 1, 1, 2, 2, 2. The centralisers have sizes 8, 8 for the two central moves and 4 for each of the other six: 8 + 8 + 6 × 4 = 40 = 5 × 8.

The count of classes is also the number of irreducible pieces of the group ([Character tables](../../03-Algebra/12-Group%20Representations/03-character-tables.md)). So the commuting probability is the number of irreducible pieces over the order.

### Step 1: noncentral members commute with at most half

If $`x`$ is in the centre, $`C(x)`$ is all of G. If not, $`C(x)`$ is a subgroup that misses something. Its size divides $`\lvert G\rvert`$ (Lagrange), so it is at most half of $`\lvert G\rvert`$.

Write $`z = \lvert Z(G)\rvert / \lvert G\rvert`$ for the centre's share. A random $`a`$ is central with chance $`z`$, and then every $`b`$ commutes. Otherwise at most half do. So:

```math
\Pr(ab = ba) \le z + \frac{1 - z}{2} = \frac{1 + z}{2}
```

### Step 2: the centre is at most a quarter of a nonabelian group

The quotient $`G/Z(G)`$ (the group of cosets of the centre) cannot be cyclic unless G is abelian. If $`g`$'s coset generated it, every member would be a power of $`g`$ times something central. Two such members commute.

So a nonabelian G has $`\lvert G/Z(G)\rvert`$ at least 4: orders 1, 2 and 3 give only cyclic groups. Then $`z \le 1/4`$, and Step 1 gives $`(1 + 1/4)/2 = 5/8`$.

Equality needs both steps tight: the centre exactly a quarter of the group, and every noncentral centraliser exactly half. D4 and Q8 (the eight unit quaternions) meet both, so both reach 5/8. S3 has a centre of 1 in 6. Its bound is 7/12, and its true share is 1/2.

<details>
<summary>Detailed proof: if G/Z(G) is cyclic, G is abelian</summary>

Suppose the coset $`gZ`$ generates $`G/Z(G)`$. Every member then lies in some coset $`g^i Z`$, so it equals $`g^i z_1`$ with $`z_1`$ central.

Take two members, $`g^i z_1`$ and $`g^j z_2`$. Central members commute with everything, and powers of $`g`$ commute with each other. So both products equal $`g^{i+j} z_1 z_2`$, and the two members commute.

Every pair commutes, so G is abelian. A group of order 1, 2 or 3 is cyclic, since each nontrivial member generates a subgroup whose size divides a prime. So a nonabelian G has a quotient by its centre of order at least 4.

</details>

### Step 3: random generation is the probabilistic method on pairs

The second question uses [The probabilistic method](../../09-Probability%20and%20statistics/14-Random%20Graphs%20and%20the%20Probabilistic%20Method/03-probabilistic-method.md) with the group itself as the sample space. A pair fails to build a giant only in one of three ways. Bound each, add the bounds, and show the total tends to 0.

1. **Not transitive.** The pair keeps some smaller set of cards among themselves. A common fixed card is the main case: each of the n cards is fixed by both shuffles with chance $`1/n^2`$, so the expected number is $`1/n`$.
2. **Transitive but imprimitive.** The pair moves every card but keeps some split of the cards into equal **blocks** (groups of cards that always travel together) ([Primitive permutation groups](04-primitive-permutation-groups-and-blocks.md)). There are few such splits, and each holds with tiny probability.
3. **Primitive but not a giant.** Jordan's theorem, from the primitive groups card, settles this: a primitive group holding a cycle of prime length $`p \le n - 3`$ contains $`A_n`$. Dixon showed that some power of a random shuffle is such a cycle with probability tending to 1.

The first failure dominates. At n = 20 the code counts the exact share of intransitive pairs, 0.0533. Pairs sharing a fixed card make up 0.0487 of all pairs. So most failures come from one card fixed by both shuffles, and the giant share is near 1 − 1/n. Babai proved the error is $`O(1/n^2)`$, using the classification of finite simple groups.

<details>
<summary>Detailed proof: the giant test used by the code</summary>

**Claim.** Let a group of shuffles of n cards be transitive and contain a shuffle with a cycle of prime length $`p`$, with $`n/2 < p \le n - 3`$. Then it contains $`A_n`$.

**Step one, a pure p-cycle.** Every other cycle of that shuffle has length at most $`n - p < p`$, so no other length is a multiple of $`p`$. Raise the shuffle to the least common multiple of the other lengths. The other cycles vanish, and the p-cycle survives as a p-cycle.

**Step two, primitivity.** Suppose the group keeps a split into blocks of size $`s`$, with $`1 < s < n`$. The p-cycle, call it $`h`$, shuffles the blocks among themselves.

If $`h`$ moves some block, that block's orbit under $`h`$ has $`p`$ blocks, so the split has at least $`p > n/2`$ blocks of size at least 2. That needs more than n cards. If $`h`$ moves no block, its whole cycle lies inside one block, so $`s \ge p > n/2`$, and $`s`$ cannot divide n. Either way no such split exists, and the group is primitive.

**Step three.** Jordan's theorem now gives $`A_n`$.

**The second road at eight cards.** For $`n \ge 5`$, the only subgroups of $`S_n`$ with fewer than n cosets are $`A_n`$ and $`S_n`$. Let H have m < n cosets. $`S_n`$ shuffles those cosets, which gives a map to $`S_m`$ whose kernel is a normal subgroup inside H. The normal subgroups of $`S_n`$ are 1, $`A_n`$ and $`S_n`$ for $`n \ge 5`$, since $`A_n`$ is simple. The kernel cannot be 1, because $`n! > m!`$. So H contains $`A_n`$.

At n = 8 a subgroup with more than 8!/8 = 5,040 members has fewer than 8 cosets, so it is a giant. The code builds each pair's group up to 5,041 members and confirms the giant test's verdict on every pair.

</details>

### Step 4: simple groups behave the same way

The alternating groups are not special. Dixon's theorem covers them, Kantor and Lubotzky (1990) the classical groups, and Liebeck and Shalev (1995) the remaining groups of Lie type. Together they prove this: two random members of a finite simple group generate it with probability tending to 1 as the group's order grows. A **simple group** has no normal subgroups but itself and the trivial one ([Finite simple groups in outline](06-finite-simple-groups-in-outline.md)).

The smallest nonabelian case is already well on its way. Of $`A_5`$'s 3,600 pairs, 2,280 generate it.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| D4's classes | sizes 1, 1, 2, 2, 2 | 5 |
| commuting pairs, by classes | 5 × 8 | 40 |
| commuting pairs, by centralisers | 8 + 8 + 6 × 4 | 40 |
| share | 40 / 64 | **5/8** |
| Gustafson's bound | centre 2 of 8: (1 + 2/8) / 2 | 5/8, met exactly |
| S4 | 5 classes × 24 = 120 of 576 | 5/24 |
| S4 pairs that build S4 | count over all 576 pairs | 216 |
| S4 pairs that build A4 only | both even, group of 12 | 96 |
| giant share for four cards | 312 / 576 | **0.5417** |

Five-eighths of D4's pairs commute, the most any nonabelian group allows. For S4 a little over half of all pairs build a giant, and the share climbs toward 1 as cards are added.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| D4's unordered pairs of different moves | 16 of 28 = 4/7 | Pairs must be ordered, with repeats |
| Centre's share read as the answer | 2/8 = 1/4 | Noncentral moves commute with some others too |
| Gustafson's bound applied to Z/8 | share 1, above 5/8 | Z/8 is abelian, so Step 2 fails |
| Transitive pairs taken as generating, S4 | 0.7396 against 0.5417 | D4 and other blocks-keeping groups are transitive too |

The code prints all four.

---

## Code, from first principles, and it actually runs

The script builds each group from generating shuffles and counts commuting pairs three ways: every pair, each centraliser, and classes times order. For generation it counts exact pairs for three to six cards, with one shuffle per cycle type weighted by its class size. A full count over all 576 pairs of S4 checks that weighting. A recursion counts transitive pairs exactly to 20 cards. Then 2,000 seeded random pairs per size run the giant test, and at eight cards a second road (building the group past 5,040 members) confirms every verdict.

### Python

```python
# Commuting probability and random generation -- the check behind the card.  Standard
# library only; a permutation is a tuple p, sending point i to p[i].  Part 1 counts commuting
# pairs and tests Gustafson's 5/8; part 2 counts pairs generating S_n or A_n.
from fractions import Fraction as F
from itertools import permutations
from math import factorial, comb

def mul(p, q):                       # do q first, then p
    return tuple(p[i] for i in q)
def closure(gens, cap=10 ** 9):      # every product of the generators, stopping past cap
    e = tuple(range(len(gens[0])))
    seen, todo = {e}, [e]
    while todo and len(seen) <= cap:
        x = todo.pop()
        for y in [mul(g, x) for g in gens]:
            if y not in seen: seen.add(y); todo.append(y)
    return list(seen)
def cycle_lengths(p):
    seen, out = set(), []
    for s in range(len(p)):
        k, x = 0, s
        while x not in seen:
            seen.add(x); x = p[x]; k += 1
        if k: out.append(k)
    return out
def even(p): return (len(p) - len(cycle_lengths(p))) % 2 == 0
def inv(p): return tuple(sorted(range(len(p)), key=lambda i: p[i]))
def S(n): return sorted(permutations(range(n)))
def classes(G):                      # conjugacy class sizes, by conjugating
    left, out = set(G), []
    while left:
        x = left.pop()
        c = {mul(mul(g, x), inv(g)) for g in G}
        left -= c; out.append(len(c))
    return sorted(out)
def orbit0(gens):                    # how many points point 0 can reach
    seen, grow = set(), {0}
    while grow - seen: seen |= grow; grow = {g[x] for g in gens for x in seen}
    return len(seen)
def dec(num, den):                   # num/den to 4 places, by long division
    q, r = 0, num
    for _ in range(4): q, r = 10 * q + 10 * r // den, 10 * r % den
    q += 2 * r >= den
    return f"{q // 10000}.{q % 10000:04d}"

groups = [("Z/8", closure([(1, 2, 3, 4, 5, 6, 7, 0)])),
          ("D4", closure([(1, 2, 3, 0), (0, 3, 2, 1)])),
          ("Q8", closure([(1, 2, 3, 0, 5, 6, 7, 4), (4, 7, 6, 5, 2, 1, 0, 3)])),
          ("Pauli", closure([(4, 5, 6, 7, 0, 1, 2, 3), (0, 1, 2, 3, 6, 7, 4, 5), (1, 2, 3, 0, 5, 6, 7, 4)])),
          ("S3", S(3)), ("D5", closure([(1, 2, 3, 4, 0), (0, 4, 3, 2, 1)])),
          ("A4", [p for p in S(4) if even(p)]), ("S4", S(4)),
          ("A5", [p for p in S(5) if even(p)]), ("S5", S(5))]
print("group  order  classes  commuting pairs  share  centre  Gustafson (1 + |Z|/|G|)/2")
share = {}
for name, G in groups:
    n, cl = len(G), classes(G)
    brute = sum(mul(a, b) == mul(b, a) for a in G for b in G)        # road 1: every pair
    cents = [sum(mul(a, b) == mul(b, a) for b in G) for a in G]      # road 2: each |C(x)|
    z, share[name] = cl.count(1), F(brute, n * n)
    bound = "abelian" if z == n else str((1 + F(z, n)) / 2)
    print(f"{name:5}  {n:5}  {len(cl):7}  {brute:6} of {n * n:6}  {str(share[name]):5}  {z:6}  {bound}")
    assert brute == sum(cents) == len(cl) * n                         # road 3: classes x order
    assert z == n or (4 * z <= n and max(c for c in cents if c < n) * 2 <= n
                      and share[name] <= (1 + F(z, n)) / 2 <= F(5, 8))
assert share["D4"] == share["Q8"] == share["Pauli"] == F(5, 8) and share["Z/8"] == 1
D4 = groups[1][1]
print("D4 class sizes", classes(D4), "| centraliser sizes",
      sorted(sum(mul(a, b) == mul(b, a) for b in D4) for a in D4))
print(f"mistake 1, D4 unordered pairs of different moves: {(40 - 8) // 2} of {comb(8, 2)} = {F(16, 28)}")
print(f"mistake 2, D4 centre share read as the answer: 2/8 = {F(2, 8)}")
print(f"mistake 3, Z/8 is abelian: share {share['Z/8']}, above 5/8")

def gen_counts(n):                   # exact: pairs giving S_n, A_n, a transitive group
    G, reps = S(n), {}               # the members of each cycle type (each class)
    for i, p in enumerate(G):
        reps.setdefault(tuple(sorted(cycle_lengths(p))), []).append(i)
    s = a = t = 0
    for cls in reps.values():        # one representative, weighted by class size
        i = cls[0]
        for q in G:
            m = len(closure([G[i], q]))
            s += len(cls) * (m == factorial(n))
            a += len(cls) * (m == factorial(n) // 2 and even(G[i]) and even(q))
            t += len(cls) * (orbit0([G[i], q]) == n)
    return s, a, t
T = [0, 1]                           # transitive pairs, split by the orbit of point 0
for n in range(2, 21):
    T.append(factorial(n) ** 2 - sum(comb(n - 1, k - 1) * T[k] * factorial(n - k) ** 2
                                     for k in range(1, n)))
print("n   pairs       give S_n  give A_n  giant share  transitive share  1 - 1/n")
for n in range(3, 7):
    s, a, t = gen_counts(n); N = factorial(n) ** 2
    print(f"{n:<2}  {N:<10}  {s:8}  {a:8}  {dec(s + a, N):>11}  {dec(t, N):>16}  {dec(n - 1, n)}")
    assert t == T[n] and s + a <= t and (n != 5 or (s, a) == (6840, 2280))
G4 = S(4)
full = sum(len(closure([p, q])) in (24, 12 if even(p) and even(q) else 24) for p in G4 for q in G4)
print(f"S4, full closure of all 576 pairs: {full} give S4 or A4")
assert full == 216 + 96 == sum(gen_counts(4)[:2])             # all pairs = class-weighted count
fix = lambda n: sum((-1) ** (k + 1) * comb(n, k) * factorial(n - k) ** 2 for k in range(1, n + 1))
fix_b, N20 = sum(any(p[i] == i == q[i] for i in range(4)) for p in G4 for q in G4), factorial(20) ** 2
print(f"pairs sharing a fixed point: S4 {fix(4)} by inclusion-exclusion, {fix_b} by testing; S20 share "
      f"{dec(fix(20), N20)}, against an intransitive share of {dec(N20 - T[20], N20)}")
assert fix(4) == fix_b and fix(20) < N20 - T[20]

state = 20261130
def rnd(m):                          # SplitMix64, reduced to 0 .. m-1
    global state
    state = (state + 0x9E3779B97F4A7C15) % 2 ** 64
    z = (state ^ (state >> 30)) * 0xBF58476D1CE4E5B9 % 2 ** 64
    z = (z ^ (z >> 27)) * 0x94D049BB133111EB % 2 ** 64
    return (z ^ (z >> 31)) % m
def rperm(n):                        # a uniform shuffle (Fisher-Yates)
    p = list(range(n))
    for i in range(n - 1, 0, -1):
        j = rnd(i + 1); p[i], p[j] = p[j], p[i]
    return tuple(p)
def giant(a, b, n):                  # transitive + a p-cycle, n/2 < p <= n - 3: Jordan
    if orbit0([a, b]) < n: return False
    primes = {p for p in range(n // 2 + 1, n - 2) if all(p % d for d in range(2, p))}
    slots = [a, b, a, b, a]          # product replacement: random words in a and b
    for step in range(80):
        i, j = rnd(5), rnd(4)
        j += j >= i
        slots[i] = mul(slots[i], slots[j])
        if step >= 20 and primes & set(cycle_lengths(slots[i])): return True
    return False
print("n   trials  transitive  giant  giant share  exact transitive share  1 - 1/n")
for n in (8, 12, 16, 20):
    tr = gi = big = 0
    for _ in range(2000):
        a, b = rperm(n), rperm(n)
        tr += orbit0([a, b]) == n
        gi += giant(a, b, n)               # road 2 at n = 8: index below 8 forces A8 or S8
        big += n == 8 and orbit0([a, b]) == n and len(closure([a, b], 5040)) > 5040
    N = factorial(n) ** 2
    print(f"{n:<2}  2000    {tr:10}  {gi:5}  {dec(gi, 2000):>11}  {dec(T[n], N):>22}  {dec(n - 1, n)}")
    assert (tr * N - 2000 * T[n]) ** 2 < 16 * 2000 * T[n] * (N - T[n])   # within 4 SE
    assert gi <= tr and T[n] * n < N * (n - 1) and (n > 8 or gi == big)   # giant <= transitive
    if n == 8: print(f"n = 8 by closure: {big} pairs give more than 5040 members, so A8 or S8")
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
group  order  classes  commuting pairs  share  centre  Gustafson (1 + |Z|/|G|)/2
Z/8        8        8      64 of     64  1           8  abelian
D4         8        5      40 of     64  5/8         2  5/8
Q8         8        5      40 of     64  5/8         2  5/8
Pauli     16       10     160 of    256  5/8         4  5/8
S3         6        3      18 of     36  1/2         1  7/12
D5        10        4      40 of    100  2/5         1  11/20
A4        12        4      48 of    144  1/3         1  13/24
S4        24        5     120 of    576  5/24        1  25/48
A5        60        5     300 of   3600  1/12        1  61/120
S5       120        7     840 of  14400  7/120       1  121/240
D4 class sizes [1, 1, 2, 2, 2] | centraliser sizes [4, 4, 4, 4, 4, 4, 8, 8]
mistake 1, D4 unordered pairs of different moves: 16 of 28 = 4/7
mistake 2, D4 centre share read as the answer: 2/8 = 1/4
mistake 3, Z/8 is abelian: share 1, above 5/8
n   pairs       give S_n  give A_n  giant share  transitive share  1 - 1/n
3   36                18         8       0.7222            0.7222  0.6667
4   576              216        96       0.5417            0.7396  0.7500
5   14400           6840      2280       0.6333            0.7683  0.8000
6   518400        228960     76320       0.5889            0.7979  0.8333
S4, full closure of all 576 pairs: 312 give S4 or A4
pairs sharing a fixed point: S4 123 by inclusion-exclusion, 123 by testing; S20 share 0.0487, against an intransitive share of 0.0533
n   trials  transitive  giant  giant share  exact transitive share  1 - 1/n
8   2000          1701   1613       0.8065                  0.8474  0.8750
n = 8 by closure: 1613 pairs give more than 5040 members, so A8 or S8
12  2000          1816   1812       0.9060                  0.9048  0.9167
16  2000          1857   1856       0.9280                  0.9319  0.9375
20  2000          1901   1901       0.9505                  0.9467  0.9500
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Commuting probability and random generation -- the same check as the Python, in Rust.
// No crates.  A permutation is a Vec p: point i goes to p[i].
// Part 1 counts commuting pairs three ways and tests Gustafson's 5/8 bound.
// Part 2 counts pairs generating S_n or A_n: exactly to n = 6, by sampling after.
use std::collections::{BTreeMap, HashSet};
type P = Vec<usize>;

fn mul(p: &P, q: &P) -> P { q.iter().map(|&i| p[i]).collect() }    // do q first, then p
fn closure(gens: &[P], cap: usize) -> Vec<P> {                         // every product of the generators, stopping past cap
    let e: P = (0..gens[0].len()).collect();
    let (mut seen, mut todo) = (HashSet::from([e.clone()]), vec![e]);
    while let Some(x) = todo.pop() {
        if seen.len() > cap { break }
        for g in gens { let y = mul(g, &x); if seen.insert(y.clone()) { todo.push(y) } }
    }
    seen.into_iter().collect()
}
fn cycle_lengths(p: &P) -> Vec<usize> {
    let (mut seen, mut out) = (vec![false; p.len()], vec![]);
    for s in 0..p.len() {
        let (mut k, mut x) = (0, s);
        while !seen[x] { seen[x] = true; x = p[x]; k += 1 }
        if k > 0 { out.push(k) }
    }
    out
}
fn even(p: &P) -> bool { (p.len() - cycle_lengths(p).len()) % 2 == 0 }
fn inv(p: &P) -> P { let mut r = vec![0; p.len()]; for (i, &x) in p.iter().enumerate() { r[x] = i } r }
fn sym(n: usize) -> Vec<P> {                                           // all n! permutations
    if n == 0 { return vec![vec![]] }
    let mut out = vec![];
    for p in sym(n - 1) {
        for pos in 0..n { let mut q = p.clone(); q.insert(pos, n - 1); out.push(q) }
    }
    out.sort(); out
}
fn classes(g: &[P]) -> Vec<usize> {                                    // conjugacy class sizes, by conjugating
    let (mut left, mut out): (HashSet<P>, Vec<usize>) = (g.iter().cloned().collect(), vec![]);
    while let Some(x) = left.iter().next().cloned() {
        let c: HashSet<P> = g.iter().map(|h| mul(&mul(h, &x), &inv(h))).collect();
        for y in &c { left.remove(y); } out.push(c.len());
    }
    out.sort(); out
}
fn orbit0(gens: &[&P]) -> usize {                                      // how many points point 0 can reach
    let (mut seen, mut todo) = (HashSet::from([0usize]), vec![0usize]);
    while let Some(x) = todo.pop() {
        for g in gens { if seen.insert(g[x]) { todo.push(g[x]) } }
    }
    seen.len()
}
fn dec(num: u128, den: u128) -> String {                               // num/den to 4 places, by long division
    let (mut q, mut r) = (0u128, num);
    for _ in 0..4 { q = 10 * q + 10 * r / den; r = 10 * r % den }
    if 2 * r >= den { q += 1 }
    format!("{}.{:04}", q / 10000, q % 10000)
}
fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn frac(a: i64, b: i64) -> String { let g = gcd(a, b); if b / g == 1 { format!("{}", a / g) } else { format!("{}/{}", a / g, b / g) } }
fn fact(n: u128) -> u128 { (1..=n).product() }
fn comb(n: u128, k: u128) -> u128 { (0..k).fold(1, |c, i| c * (n - i) / (i + 1)) }
fn gen_counts(n: usize) -> (u128, u128, u128) {                       // exact: pairs giving S_n, A_n, transitive
    let g = sym(n);
    let mut reps: BTreeMap<Vec<usize>, Vec<usize>> = BTreeMap::new();  // the members of each cycle type
    for (i, p) in g.iter().enumerate() {
        let mut c = cycle_lengths(p); c.sort(); reps.entry(c).or_default().push(i);
    }
    let (mut s, mut a, mut t, full) = (0u128, 0u128, 0u128, fact(n as u128) as usize);
    for cls in reps.values() {                                         // one representative, weighted by class size
        let (w, x) = (cls.len() as u128, &g[cls[0]]);
        for q in &g {
            let m = closure(&[x.clone(), q.clone()], usize::MAX).len();
            if m == full { s += w }
            if m == full / 2 && even(x) && even(q) { a += w }
            if orbit0(&[x, q]) == n { t += w }
        }
    }
    (s, a, t)
}
struct Rng(u64);
impl Rng {
    fn rnd(&mut self, m: u64) -> usize {                               // SplitMix64, reduced to 0 .. m-1
        self.0 = self.0.wrapping_add(0x9E3779B97F4A7C15);
        let mut z = (self.0 ^ (self.0 >> 30)).wrapping_mul(0xBF58476D1CE4E5B9);
        z = (z ^ (z >> 27)).wrapping_mul(0x94D049BB133111EB);
        ((z ^ (z >> 31)) % m) as usize
    }
    fn rperm(&mut self, n: usize) -> P {                               // a uniform shuffle (Fisher-Yates)
        let mut p: P = (0..n).collect(); for i in (1..n).rev() { let j = self.rnd(i as u64 + 1); p.swap(i, j) } p
    }
    fn giant(&mut self, a: &P, b: &P, n: usize) -> bool {              // transitive + a p-cycle, n/2 < p <= n - 3
        if orbit0(&[a, b]) < n { return false }
        let primes: Vec<usize> = (n / 2 + 1..n - 2).filter(|&p| (2..p).all(|d| p % d != 0)).collect();
        let mut slots = vec![a.clone(), b.clone(), a.clone(), b.clone(), a.clone()];
        for step in 0..80 {                                            // product replacement
            let (i, j0) = (self.rnd(5), self.rnd(4)); let j = j0 + (j0 >= i) as usize;
            slots[i] = mul(&slots[i], &slots[j]);
            if step >= 20 && cycle_lengths(&slots[i]).iter().any(|c| primes.contains(c)) { return true }
        }
        false
    }
}
fn main() {
    let alt = |n: usize| -> Vec<P> { sym(n).into_iter().filter(|p| even(p)).collect() };
    let groups: Vec<(&str, Vec<P>)> = vec![("Z/8", closure(&[vec![1, 2, 3, 4, 5, 6, 7, 0]], usize::MAX)),
        ("D4", closure(&[vec![1, 2, 3, 0], vec![0, 3, 2, 1]], usize::MAX)),
        ("Q8", closure(&[vec![1, 2, 3, 0, 5, 6, 7, 4], vec![4, 7, 6, 5, 2, 1, 0, 3]], usize::MAX)),
        ("Pauli", closure(&[vec![4, 5, 6, 7, 0, 1, 2, 3], vec![0, 1, 2, 3, 6, 7, 4, 5], vec![1, 2, 3, 0, 5, 6, 7, 4]], usize::MAX)),
        ("S3", sym(3)), ("D5", closure(&[vec![1, 2, 3, 4, 0], vec![0, 4, 3, 2, 1]], usize::MAX)),
        ("A4", alt(4)), ("S4", sym(4)), ("A5", alt(5)), ("S5", sym(5))];
    println!("group  order  classes  commuting pairs  share  centre  Gustafson (1 + |Z|/|G|)/2");
    let mut share: BTreeMap<&str, (i64, i64)> = BTreeMap::new();
    for (name, g) in &groups {
        let (n, cl) = (g.len() as i64, classes(g));
        let brute = g.iter().map(|a| g.iter().filter(|b| mul(a, b) == mul(b, a)).count()).sum::<usize>() as i64;  // road 1
        let cents: Vec<i64> = g.iter().map(|a| g.iter().filter(|b| mul(a, b) == mul(b, a)).count() as i64).collect();  // road 2
        let z = cl.iter().filter(|&&c| c == 1).count() as i64;
        share.insert(name, (brute, n * n));
        let bound = if z == n { "abelian".to_string() } else { frac(n + z, 2 * n) };
        println!("{:<5}  {:>5}  {:>7}  {:>6} of {:>6}  {:<5}  {:>6}  {}", name, n, cl.len(), brute, n * n, frac(brute, n * n), z, bound);
        assert!(brute == cents.iter().sum::<i64>() && brute == cl.len() as i64 * n);
        let worst = cents.iter().filter(|&&c| c < n).max().copied().unwrap_or(0);
        assert!(z == n || (4 * z <= n && 2 * worst <= n && brute * 2 * n <= n * n * (n + z) && 8 * (n + z) <= 5 * 2 * n));
    }
    assert!(share["D4"].0 * 8 == share["D4"].1 * 5 && share["Q8"].0 * 8 == share["Q8"].1 * 5 && share["Pauli"].0 * 8 == share["Pauli"].1 * 5 && share["Z/8"].0 == share["Z/8"].1);
    let d4 = &groups[1].1;
    let mut cz: Vec<usize> = d4.iter().map(|a| d4.iter().filter(|b| mul(a, b) == mul(b, a)).count()).collect(); cz.sort();
    println!("D4 class sizes {:?} | centraliser sizes {:?}", classes(d4), cz);
    println!("mistake 1, D4 unordered pairs of different moves: {} of {} = {}", (40 - 8) / 2, comb(8, 2), frac(16, 28));
    println!("mistake 2, D4 centre share read as the answer: 2/8 = {}", frac(2, 8));
    println!("mistake 3, Z/8 is abelian: share {}, above 5/8", frac(share["Z/8"].0, share["Z/8"].1));
    let mut tt: Vec<u128> = vec![0, 1];                                // transitive pairs, split by the orbit of point 0
    for n in 2..=20u128 {
        tt.push(fact(n) * fact(n) - (1..n).map(|k| comb(n - 1, k - 1) * tt[k as usize] * fact(n - k) * fact(n - k)).sum::<u128>());
    }
    println!("n   pairs       give S_n  give A_n  giant share  transitive share  1 - 1/n");
    for n in 3..7usize {
        let ((s, a, t), nn) = (gen_counts(n), fact(n as u128) * fact(n as u128));
        println!("{:<2}  {:<10}  {:>8}  {:>8}  {:>11}  {:>16}  {}", n, nn, s, a, dec(s + a, nn), dec(t, nn), dec(n as u128 - 1, n as u128));
        assert!(t == tt[n] && s + a <= t && (n != 5 || (s, a) == (6840, 2280)));
    }
    let g4 = sym(4);
    let full = g4.iter().map(|p| g4.iter().filter(|q| { let m = closure(&[p.clone(), (*q).clone()], usize::MAX).len();
        m == 24 || (m == 12 && even(p) && even(q)) }).count()).sum::<usize>();
    println!("S4, full closure of all 576 pairs: {} give S4 or A4", full);
    let (s4, a4, _) = gen_counts(4); assert!(full as u128 == s4 + a4 && s4 + a4 == 216 + 96);    // all pairs = class-weighted count
    let fix = |n: u128| -> i128 { (1..=n).map(|k| (if k % 2 == 1 { 1 } else { -1 }) * (comb(n, k) * fact(n - k) * fact(n - k)) as i128).sum() };
    let fix_b = g4.iter().map(|p| g4.iter().filter(|q| (0..4).any(|i| p[i] == i && q[i] == i)).count()).sum::<usize>() as i128;
    let n20 = fact(20) * fact(20);
    println!("pairs sharing a fixed point: S4 {} by inclusion-exclusion, {} by testing; S20 share {}, against an intransitive share of {}",
             fix(4), fix_b, dec(fix(20) as u128, n20), dec(n20 - tt[20], n20));
    assert!(fix(4) == fix_b && (fix(20) as u128) < n20 - tt[20]);
    let mut rng = Rng(20261130);
    println!("n   trials  transitive  giant  giant share  exact transitive share  1 - 1/n");
    for n in [8usize, 12, 16, 20] {
        let (mut tr, mut gi, mut big) = (0u128, 0u128, 0u128);
        for _ in 0..2000 {
            let (a, b) = (rng.rperm(n), rng.rperm(n));
            if orbit0(&[&a, &b]) == n { tr += 1 }
            if rng.giant(&a, &b, n) { gi += 1 }                                // road 2 at n = 8: index below 8 forces A8 or S8
            if n == 8 && orbit0(&[&a, &b]) == n && closure(&[a.clone(), b.clone()], 5040).len() > 5040 { big += 1 }
        }
        let nn = fact(n as u128) * fact(n as u128); let p = tt[n] as f64 / nn as f64;
        println!("{:<2}  2000    {:>10}  {:>5}  {:>11}  {:>22}  {}", n, tr, gi, dec(gi, 2000), dec(tt[n], nn), dec(n as u128 - 1, n as u128));
        assert!((tr as f64 / 2000.0 - p).abs() < 4.0 * (p * (1.0 - p) / 2000.0).sqrt());   // within 4 SE
        assert!(gi <= tr && p < 1.0 - 1.0 / n as f64 && (n > 8 || gi == big));  // giant <= transitive
        if n == 8 { println!("n = 8 by closure: {} pairs give more than 5040 members, so A8 or S8", big) }
    }
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
group  order  classes  commuting pairs  share  centre  Gustafson (1 + |Z|/|G|)/2
Z/8        8        8      64 of     64  1           8  abelian
D4         8        5      40 of     64  5/8         2  5/8
Q8         8        5      40 of     64  5/8         2  5/8
Pauli     16       10     160 of    256  5/8         4  5/8
S3         6        3      18 of     36  1/2         1  7/12
D5        10        4      40 of    100  2/5         1  11/20
A4        12        4      48 of    144  1/3         1  13/24
S4        24        5     120 of    576  5/24        1  25/48
A5        60        5     300 of   3600  1/12        1  61/120
S5       120        7     840 of  14400  7/120       1  121/240
D4 class sizes [1, 1, 2, 2, 2] | centraliser sizes [4, 4, 4, 4, 4, 4, 8, 8]
mistake 1, D4 unordered pairs of different moves: 16 of 28 = 4/7
mistake 2, D4 centre share read as the answer: 2/8 = 1/4
mistake 3, Z/8 is abelian: share 1, above 5/8
n   pairs       give S_n  give A_n  giant share  transitive share  1 - 1/n
3   36                18         8       0.7222            0.7222  0.6667
4   576              216        96       0.5417            0.7396  0.7500
5   14400           6840      2280       0.6333            0.7683  0.8000
6   518400        228960     76320       0.5889            0.7979  0.8333
S4, full closure of all 576 pairs: 312 give S4 or A4
pairs sharing a fixed point: S4 123 by inclusion-exclusion, 123 by testing; S20 share 0.0487, against an intransitive share of 0.0533
n   trials  transitive  giant  giant share  exact transitive share  1 - 1/n
8   2000          1701   1613       0.8065                  0.8474  0.8750
n = 8 by closure: 1613 pairs give more than 5040 members, so A8 or S8
12  2000          1816   1812       0.9060                  0.9048  0.9167
16  2000          1857   1856       0.9280                  0.9319  0.9375
20  2000          1901   1901       0.9505                  0.9467  0.9500
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves the class count and Gustafson's bound for every finite group, and recounts the commuting pairs of four small groups.

- Take a finite group G. Then its ordered commuting pairs number $`k(G)\,\lvert G\rvert`$, so $`\Pr(ab = ba) = k(G)/\lvert G\rvert`$.
- Take a finite group whose centre has share z. Then $`\Pr(ab = ba) \le (1 + z)/2`$.
- In a finite group where some two members do not commute, two random members commute with probability at most 5/8.
- D4 and Q8 each have 40 commuting pairs of 64.
- S3 has 18 commuting pairs of 36, and S4 has 120 of 576.
- In D4, 16 of the 28 unordered pairs of different moves commute.

Dixon's theorem, every generating-pair count, the sampled shares and the commuting table's other rows are left to the Python and Rust checks.

```lean
-- Commuting probability and random generation: two random members of a finite group commute with probability equal to its number of conjugacy classes over its order, which is at most 5/8 unless the group is abelian.
import Mathlib.GroupTheory.CommutingProbability
import Mathlib.GroupTheory.SpecificGroups.Dihedral
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.GroupTheory.Perm.Fin

theorem commProbAux_two_mul_card_le_of_le_of_ne {G : Type*} [Group G] [Finite G]
    {H K : Subgroup G} (hle : H ≤ K) (hne : H ≠ K) : 2 * Nat.card H ≤ Nat.card K := by
  obtain ⟨m, hm⟩ := Subgroup.card_dvd_of_le hle
  have hK : 0 < Nat.card K := Nat.card_pos
  have hm0 : m ≠ 0 := by
    rintro rfl
    rw [mul_zero] at hm
    omega
  have hm1 : m ≠ 1 := by
    rintro rfl
    rw [mul_one] at hm
    exact hne (Subgroup.eq_of_le_of_card_ge hle hm.le)
  have hm2 : 2 ≤ m := by omega
  rw [hm, mul_comm 2]
  exact Nat.mul_le_mul_left _ hm2

theorem commProbAux_card_commute_eq {G : Type*} [Group G] (a : G) :
    Nat.card {b : G // Commute a b} = Nat.card (Subgroup.centralizer ({a} : Set G)) :=
  Nat.card_congr (Equiv.subtypeEquivRight fun _ =>
    (Subgroup.mem_centralizer_singleton_iff.trans eq_comm).symm)

theorem commProbAux_two_mul_card_pairs_le {G : Type*} [Group G] [Finite G] :
    2 * Nat.card {p : G × G // Commute p.1 p.2} ≤
      Nat.card G * (Nat.card G + Nat.card (Subgroup.center G)) := by
  classical
  have := Fintype.ofFinite G
  have hsum : Nat.card {p : G × G // Commute p.1 p.2} =
      ∑ a : G, Nat.card (Subgroup.centralizer ({a} : Set G)) := by
    rw [Nat.card_congr (Equiv.subtypeProdEquivSigmaSubtype Commute), Nat.card_sigma]
    exact Finset.sum_congr rfl fun a _ => commProbAux_card_commute_eq a
  have hpt : ∀ a : G, 2 * Nat.card (Subgroup.centralizer ({a} : Set G)) ≤
      Nat.card G + (if a ∈ Subgroup.center G then Nat.card G else 0) := by
    intro a
    by_cases ha : a ∈ Subgroup.center G
    · simp only [ha, ↓reduceIte]
      have : Nat.card (Subgroup.centralizer ({a} : Set G)) ≤ Nat.card G :=
        Subgroup.card_le_card_group _
      omega
    · simp only [ha, ↓reduceIte, add_zero]
      have hne : Subgroup.centralizer ({a} : Set G) ≠ ⊤ := by
        intro htop
        apply ha
        rw [Subgroup.mem_center_iff]
        intro g
        have hg : g ∈ Subgroup.centralizer ({a} : Set G) := htop ▸ Subgroup.mem_top g
        exact Subgroup.mem_centralizer_singleton_iff.mp hg
      have := commProbAux_two_mul_card_le_of_le_of_ne le_top hne
      rwa [Subgroup.card_top] at this
  have hc : Nat.card (Subgroup.center G) =
      (Finset.univ.filter (fun a : G => a ∈ Subgroup.center G)).card := by
    rw [Nat.card_eq_fintype_card, Fintype.card_subtype]
  rw [hsum, Finset.mul_sum]
  calc ∑ a : G, 2 * Nat.card (Subgroup.centralizer ({a} : Set G))
      ≤ ∑ a : G, (Nat.card G + (if a ∈ Subgroup.center G then Nat.card G else 0)) :=
        Finset.sum_le_sum fun a _ => hpt a
    _ = Nat.card G * (Nat.card G + Nat.card (Subgroup.center G)) := by
        rw [Finset.sum_add_distrib, Finset.sum_ite, Finset.sum_const_zero, add_zero,
          Finset.sum_const, Finset.sum_const, Finset.card_univ, smul_eq_mul, smul_eq_mul, hc,
          Nat.card_eq_fintype_card]
        ring

theorem commProbAux_le_one_add_center_share_div_two {G : Type*} [Group G] [Finite G] :
    commProb G ≤ (1 + (Nat.card (Subgroup.center G) : ℚ) / Nat.card G) / 2 := by
  have hn : (0 : ℚ) < Nat.card G := Nat.cast_pos.mpr Nat.card_pos
  have h : (2 * Nat.card {p : G × G // Commute p.1 p.2} : ℚ) ≤
      Nat.card G * (Nat.card G + Nat.card (Subgroup.center G)) := by
    exact_mod_cast commProbAux_two_mul_card_pairs_le
  rw [commProb_def, div_le_iff₀ (by positivity)]
  have e : (1 + (Nat.card (Subgroup.center G) : ℚ) / Nat.card G) / 2 * (Nat.card G : ℚ) ^ 2 =
      Nat.card G * (Nat.card G + Nat.card (Subgroup.center G)) / 2 := by
    field_simp
  rw [e]
  linarith

#print axioms commProbAux_two_mul_card_le_of_le_of_ne
#print axioms commProbAux_card_commute_eq
#print axioms commProbAux_two_mul_card_pairs_le
#print axioms commProbAux_le_one_add_center_share_div_two

/-- Gustafson's bound: in a finite group in which some two members do not commute, two members
chosen independently and uniformly at random (ordered pairs, repeats allowed) commute with
probability at most 5/8. -/
theorem commProb_le_five_eighths {G : Type*} [Group G] [Finite G]
    (h : ∃ a b : G, a * b ≠ b * a) : commProb G ≤ 5 / 8 := by
  obtain ⟨a, b, hab⟩ := h
  set K := Subgroup.centralizer ({a} : Set G)
  set L := K ⊓ Subgroup.centralizer ({b} : Set G)
  have hZL : Subgroup.center G ≤ L := by
    intro z hz
    rw [Subgroup.mem_center_iff] at hz
    exact ⟨Subgroup.mem_centralizer_singleton_iff.mpr (hz a).symm,
      Subgroup.mem_centralizer_singleton_iff.mpr (hz b).symm⟩
  have hLK : L ≠ K := by
    intro hLK
    have haK : a ∈ K := Subgroup.mem_centralizer_singleton_iff.mpr rfl
    rw [← hLK] at haK
    exact hab (Subgroup.mem_centralizer_singleton_iff.mp haK.2)
  have hKT : K ≠ ⊤ := by
    intro hKT
    have hb : b ∈ K := hKT ▸ Subgroup.mem_top b
    exact hab (Subgroup.mem_centralizer_singleton_iff.mp hb).symm
  have h1 : 2 * Nat.card L ≤ Nat.card K := commProbAux_two_mul_card_le_of_le_of_ne inf_le_left hLK
  have h2 : 2 * Nat.card K ≤ Nat.card (⊤ : Subgroup G) := commProbAux_two_mul_card_le_of_le_of_ne le_top hKT
  rw [Subgroup.card_top] at h2
  have h3 : Nat.card (Subgroup.center G) ≤ Nat.card L := Subgroup.card_le_of_le hZL
  have h4 : 4 * Nat.card (Subgroup.center G) ≤ Nat.card G := by omega
  have hn : (0 : ℚ) < Nat.card G := Nat.cast_pos.mpr Nat.card_pos
  have h4' : (Nat.card (Subgroup.center G) : ℚ) / Nat.card G ≤ 1 / 4 := by
    rw [div_le_iff₀ hn]
    have : (4 * Nat.card (Subgroup.center G) : ℚ) ≤ Nat.card G := by exact_mod_cast h4
    linarith
  have := commProbAux_le_one_add_center_share_div_two (G := G)
  linarith

/-- Counting pairs by classes: in a finite group the ordered commuting pairs number exactly the
number of conjugacy classes times the order, so the commuting probability is the number of
classes divided by the order. -/
theorem card_commuting_pairs_eq_classes_mul_order {G : Type*} [Group G] [Finite G] :
    Nat.card {p : G × G // p.1 * p.2 = p.2 * p.1} = Nat.card (ConjClasses G) * Nat.card G ∧
      commProb G = Nat.card (ConjClasses G) / Nat.card G := by
  exact ⟨card_comm_eq_card_conjClasses_mul_card G, commProb_def' G⟩

/-- Step 1 of the proof: since a noncentral member commutes with at most half of the group, the
commuting probability of a finite group is at most (1 + z)/2, where z is the centre's share
of the group. -/
theorem commProb_le_one_add_center_share_div_two {G : Type*} [Group G] [Finite G] :
    commProb G ≤ (1 + (Nat.card (Subgroup.center G) : ℚ) / Nat.card G) / 2 := by
  exact commProbAux_le_one_add_center_share_div_two

/-- D4, the eight symmetries of a square: 40 of its 64 ordered pairs commute. -/
example : Fintype.card {p : DihedralGroup 4 × DihedralGroup 4 // p.1 * p.2 = p.2 * p.1} = 40 := by
  decide

/-- Q8, the eight unit quaternions: 40 of its 64 ordered pairs commute. -/
example : Fintype.card {p : QuaternionGroup 2 × QuaternionGroup 2 // p.1 * p.2 = p.2 * p.1} = 40 := by
  decide

/-- S3: 18 of its 36 ordered pairs commute. -/
example : Fintype.card {p : Equiv.Perm (Fin 3) × Equiv.Perm (Fin 3) // p.1 * p.2 = p.2 * p.1} = 18 := by
  decide

/-- S4: 120 of its 576 ordered pairs commute. -/
example : Fintype.card {p : Equiv.Perm (Fin 4) × Equiv.Perm (Fin 4) // p.1 * p.2 = p.2 * p.1} = 120 := by
  decide +kernel

/-- D4's unordered pairs of different moves: 16 of 28 commute, not 5/8 of them. -/
example : (Finset.univ.filter (fun p : DihedralGroup 4 × DihedralGroup 4 =>
    p.1 ≠ p.2 ∧ p.1 * p.2 = p.2 * p.1)).card = 2 * 16 ∧ Nat.choose 8 2 = 28 := by
  decide

#print axioms commProb_le_five_eighths
#print axioms card_commuting_pairs_eq_classes_mul_order
#print axioms commProb_le_one_add_center_share_div_two
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'commProbAux_two_mul_card_le_of_le_of_ne' depends on axioms: [propext, Classical.choice, Quot.sound]
'commProbAux_card_commute_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'commProbAux_two_mul_card_pairs_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'commProbAux_le_one_add_center_share_div_two' depends on axioms: [propext, Classical.choice, Quot.sound]
'commProb_le_five_eighths' depends on axioms: [propext, Classical.choice, Quot.sound]
'card_commuting_pairs_eq_classes_mul_order' depends on axioms: [propext, Classical.choice, Quot.sound]
'commProb_le_one_add_center_share_div_two' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: does D6, the twelve symmetries of a hexagon, reach 5/8 like D4? Add `("D6", closure([(1, 2, 3, 4, 5, 0), (0, 5, 4, 3, 2, 1)]))` to `groups`. Its row reads 72 of 144, share 1/2, under its bound 7/12: its centre is 2 of 12, too small a share to reach 5/8. Every assert still passes.
> - Guess first: what if Jordan's test accepts any prime, not only one above n/2? Change `range(n // 2 + 1, n - 2)` to `range(2, n - 2)`. The test then certifies imprimitive pairs, and the n = 8 assert against the closure count fails.
> - Guess first: do the sampled shares depend on the seed? Change `state = 20261130` to `state = 12345`. Every sampled share moves a little, the exact columns stay put, and every assert still passes.
> - Guess first: do the dips at four and six cards come from pairs that build only $`A_n`$? In the exact table's print, change `dec(s + a, N)` to `dec(s, N)`. The shares that build all of $`S_n`$ read 0.5000, 0.3750, 0.4750, 0.4417: the dips remain, so they are not an $`A_n`$ effect. Small n wobble; Dixon's limit is about large n.

---

## The usual mistake

> [!warning]
> **Reading the commuting probability as the share of members that commute with everything.** That share is the centre's: 2/8 = 1/4 in D4. The commuting probability also counts every noncentral pair that happens to commute, and it is 5/8. The centre only sets Gustafson's ceiling.
>
> Smaller traps:
> - **Counting unordered pairs of different members.** D4 then gives 16 of 28 = 4/7. The formula counts ordered pairs, a member paired with itself included.
> - **Taking transitive for generating.** In S4, 0.7396 of pairs are transitive but only 0.5417 build a giant. The rest build D4, a cyclic group of four, and other groups that keep blocks.
> - **Expecting the giant share to climb steadily.** It falls from 0.6333 at five cards to 0.5889 at six. Dixon's theorem is a limit.
> - **Treating the sample as proof.** The 0.9505 at twenty cards comes from 2,000 seeded pairs. The proof is Dixon's; the sample only agrees with it.

---

## Where you meet it in real life

- **Computer algebra.** Many permutation-group algorithms first ask whether the group is a giant. They test exactly as the code does: transitivity, then random members (made by **product replacement**: keep five stored shuffles and repeatedly replace one by its product with another) until one has a prime cycle above n/2. A giant certified this way skips the work of [The Schreier-Sims algorithm](05-schreier-sims-algorithm.md). Seress's *Permutation Group Algorithms* (Cambridge, 2003), cited in full on that card, treats random members in chapter 2 and recognising $`A_n`$ and $`S_n`$ from cycle types in chapter 10.
- **Galois groups of polynomials.** A degree-n polynomial factored modulo many primes gives cycle types in its Galois group. A transitive group holding a long prime cycle is $`A_n`$ or $`S_n`$, so the same test certifies most Galois groups ([Computing a Galois group](../05-Fields%20and%20Galois%20Theory/06-computing-a-galois-group.md)).
- **Testing whether a group is abelian.** Sample random pairs from a group known only through its operation. If more than 5/8 commute, beyond random error, Gustafson's theorem says the group is abelian.
- **Quantum error correction.** The Pauli operators on one qubit, with their phases, form a group whose centre is a quarter of it. Each noncentral operator commutes with exactly half of the group. So two random Pauli errors commute with probability exactly 5/8, Gustafson's ceiling. The check builds this group of 16 as shuffles of eight vectors, the qubit's two basis vectors each times 1, i, −1 and −i, and its Pauli row counts 160 of 256 pairs.

> **Say it back**
> Two random members of a finite group commute with probability equal to its number of classes over its order. A noncentral member commutes with at most half the group, and the centre of a nonabelian group is at most a quarter of it. So the probability is at most 5/8, met by D4 and Q8. Two random shuffles of n cards fail to build every even shuffle mainly when they share a fixed card. That failure has probability about 1/n, so the success share tends to 1.

---

## What this builds on

- [Primitive permutation groups](04-primitive-permutation-groups-and-blocks.md): blocks, primitivity and Jordan's theorem, the last step of Dixon's proof.
- [The Schreier-Sims algorithm](05-schreier-sims-algorithm.md): the exact way to find a group's order from generators, which the random giant test shortcuts.
- [Conjugacy and the class equation](../../03-Algebra/08-Groups/10-conjugacy-and-the-class-equation.md): classes, centralisers and the centre, whose sizes multiply to the group's order.
- [Character tables](../../03-Algebra/12-Group%20Representations/03-character-tables.md): the number of classes equals the number of irreducible pieces.
- [The probabilistic method](../../09-Probability%20and%20statistics/14-Random%20Graphs%20and%20the%20Probabilistic%20Method/03-probabilistic-method.md): add the chances of each failure and show the total is small.

---

## Where this goes next

- [Product-free sets and quasirandom groups](10-product-free-sets-and-quasirandom-groups.md): the next card. Groups whose smallest nontrivial representations are large behave like random objects, and their products spread evenly.

Between 5/8 and 0, which values can a commuting probability take, and what do the groups near each value look like?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- W. H. Gustafson, [What is the probability that two group elements commute?](https://doi.org/10.1080/00029890.1973.11993437), The American Mathematical Monthly 80 (1973), 1031–1034. The class-count formula and the 5/8 bound.
- J. D. Dixon, [The probability of generating the symmetric group](https://doi.org/10.1007/BF01110210), Mathematische Zeitschrift 110 (1969), 199–205. Two random permutations generate A_n or S_n with probability tending to 1.
- L. Babai, [The probability of generating the symmetric group](https://doi.org/10.1016/0097-3165(89)90068-X), Journal of Combinatorial Theory, Series A 52 (1989), 148–153. The rate 1 − 1/n + O(1/n²).
- W. M. Kantor and A. Lubotzky, [The probability of generating a finite classical group](https://doi.org/10.1007/BF00181465), Geometriae Dedicata 36 (1990), 67–87. Random generation of the classical simple groups.
- M. W. Liebeck and A. Shalev, [The probability of generating a finite simple group](https://doi.org/10.1007/BF01263616), Geometriae Dedicata 56 (1995), 103–113. Random generation for every finite simple group.

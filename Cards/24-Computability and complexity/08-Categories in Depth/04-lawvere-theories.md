# Lawvere theories: an algebraic theory as a category whose arrows are the operations, and its models as functors that keep products

[Syllabus](../../../SYLLABUS.md) → [Computability and complexity](../README.md) → [Categories in Depth](../README.md#s08) → Lawvere theories

---

## General Overview

A small disk array stores two data disks, x and y, and a third parity disk holding x + y. Here "+" is XOR: bit by bit, 1 + 1 = 0. If disk y dies, the array rebuilds it as x + (x + y). Every rebuild rule is a formula in x and y built from + and 0.

How many such formulas are there? Write any one you like, say x + y + x + x + y. Order does not matter, and each pair x + x cancels to 0. So every formula collapses to one of four: 0, x, y or x + y. With n disks there are $`2^n`$ formulas, one for each choice of which disks to add.

A **Lawvere theory** turns that list of formulas into a category (a collection of objects and arrows that compose). The objects are the counts 0, 1, 2, 3, and so on. An arrow from 2 to 1 is a formula in two inputs, such as x + y. Plugging one formula into another is composition. The laws of the algebra, such as x + x = 0, become equal arrows.

A real disk array with 3-bit blocks is then a **model**: a functor (a map between categories that keeps composition) from the theory to sets. It sends 1 to the 8 blocks, 2 to the 64 pairs of blocks, and x + y to bitwise addition. Blocks u = (1,0,1) and w = (1,1,0) give parity (0,1,1).

**A Lawvere theory is the category of all formulas of a kind of algebra, with the counts 0, 1, 2, … as objects and the n-input formulas as the arrows from n to 1; a model of the algebra is exactly a functor to sets that sends n to n-tuples, and the algebra's laws hold because a functor keeps equal arrows equal.**

**What kind of fact this is:** a Lawvere theory and its models are definitions. Three theorems are proved on this card in Why it works: the formulas form a category in which n is a product of n copies of 1; product-keeping functors are the same as algebras; and vector spaces over the two-element field have exactly $`2^n`$ operations of n inputs. That Lawvere theories match finitary monads on sets is a theorem stated without proof in Step 6, from Linton (1966).

### The picture: formulas on one side, blocks on the other

```mermaid
flowchart LR
  subgraph T["the theory: formulas"]
    T2["2<br/>two inputs x, y"] -->|"x + y"| T1["1<br/>one input"]
    T1 -->|"copy: (x, x)"| T2
  end
  subgraph S["the model: 3-bit blocks"]
    S2["M(2)<br/>64 pairs of blocks"] -->|"add bit by bit"| S1["M(1)<br/>8 blocks"]
    S1 -->|"(u, u)"| S2
  end
  T2 -.->|"M"| S2
  T1 -.->|"M"| S1
```

Schematic. M sends each count to tuples of blocks and each formula to the function it computes. Copy-then-add is x + x, which equals 0, so it must send every block to the zero block.

---

## The formula

Notation first, in words. $`\mathbb{F}_2`$ is the two-element field: the bits 0 and 1, with + as XOR and × as AND. $`\mathbb{F}_2^{\,n}`$ is the set of lists of n bits. A **free algebra** $`F(n)`$ on n generators is the set of formulas in $`x_1, \dots, x_n`$, where two formulas count as the same when the laws make them equal.

The Lawvere theory $`\mathcal{T}`$ of a kind of algebra has the counts $`0, 1, 2, \dots`$ as objects and

```math
\mathcal{T}(n, m) = F(n)^m, \qquad \mathcal{T}(n, 1) = F(n)
```

**Read it aloud:** an arrow from n to m is a list of m formulas in n inputs; an arrow from n to 1 is one n-input formula, called an n-ary operation.

For vector spaces over $`\mathbb{F}_2`$, the free algebra on n generators is $`\mathbb{F}_2^{\,n}`$ itself, so

```math
\lvert \mathcal{T}(n, 1) \rvert = \lvert \mathbb{F}_2^{\,n} \rvert = 2^n, \qquad \lvert \mathcal{T}(2, 1) \rvert = 4: \quad 0,\ x,\ y,\ x + y
```

**Read it aloud:** an n-ary operation chooses, input by input, whether to add it in: 2 choices, n times over.

A **model** is a functor $`M: \mathcal{T} \to \mathbf{Set}`$ that keeps finite products:

```math
M(n) \cong M(1)^n, \qquad \lvert M(n) \rvert = 8^n \text{ for } M(1) = \mathbb{F}_2^{\,3}
```

**Read it aloud:** the model sends n to the n-tuples of its underlying set: with 3-bit blocks, 8 to the n of them.

For commutative monoids (a set with an addition that is associative and commutative, with a zero) the n-ary operations are the sums $`a_1 x_1 + \dots + a_n x_n`$, one for each list of counts $`(a_1, \dots, a_n)`$ in $`\mathbb{N}^n`$. There are infinitely many.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`\mathbb{F}_2`$, $`\mathbb{F}_2^{\,n}`$ | the bits 0 and 1 with XOR; lists of n bits | blocks of 3 bits | — |
| $`n`$, $`m`$, $`k`$ | objects of the theory: input and output counts | 2 inputs, 1 output | $`2^n`$ doubles per input |
| $`x`$, $`y`$, $`x_i`$ | the inputs of a formula; the i-th input | the two data disks | — |
| $`F(n)`$; $`f`$, $`s`$, $`t`$ | the free algebra: formulas in n inputs, up to the laws; single formulas in it | 0, x, y, x + y | grows with the inputs |
| $`\mathcal{T}`$, $`\mathcal{T}(n, m)`$ | the theory; its arrows from n to m | 16 arrows from 2 to 2 | $`2^{nm}`$ for $`\mathbb{F}_2`$ |
| $`\pi_i`$ | the projection $`x_i`$: the arrow from n to 1 that keeps input i | x and y from 2 to 1 | — |
| $`M`$, $`M(n)`$ | a model; where it sends the object n | $`M(2)`$: 64 pairs of blocks | $`8^n`$ |
| $`V`$; $`A`$, $`M_A`$ | the model's underlying set, $`M(1)`$; an algebra, and the model it gives | $`\mathbb{F}_2^{\,3}`$, 8 blocks | bigger tuples |
| $`u`$, $`w`$ | two blocks of the model | (1,0,1) and (1,1,0) | — |
| $`a_i`$, $`\mathbb{N}^n`$ | a monoid formula's count of $`x_i`$; lists of n counts | 2x + y has (2, 1) | no ceiling: infinitely many |
| $`\binom{n+3}{3}`$ | ways to choose 3 of n + 3 things: monoid formulas with counts adding to at most 3 | 10 for n = 2 | grows with n |
| $`\mathbf{Set}`$, $`S`$, $`c_i`$ | the category of sets and functions; any set fed to the free-algebra monad; a formula's count of $`x_i`$ before reducing | where models live; c = 3 for x + x + x | — |

### When it holds

- **Every law is an equation that holds for all inputs.** Groups, rings and vector spaces qualify. Fields do not: "x has an inverse unless x = 0" is a condition, not an equation, and fields have no Lawvere theory.
- **Every operation takes finitely many inputs.** A sup-lattice takes the join (least upper bound) of a set of any size. That operation has infinitely many inputs, so no Lawvere theory describes sup-lattices.
- **The functor must keep products.** Send 2 to two copies of $`V`$ side by side, 16 blocks, and x + y has no pairs to act on.
- **The functor must keep composition.** {0, 1, 2, 3} with addition wrapping at 4 is no model: 1 + 1 = 2, but x + x is the arrow 0.

---

## Why it works

### Step 0: an operation is a formula in free inputs

An operation does the same thing in every model, so it can be named by a formula in letters $`x_1, \dots, x_n`$ that mentions no model. Two formulas name the same operation exactly when the laws make them equal. Collect these formulas, the free algebra $`F(n)`$, and the theory needs no particular model.

### Step 1: the formulas form a category

Take objects $`0, 1, 2, \dots`$ and let an arrow from n to m be a list of m formulas in n inputs. To compose, substitute: feed the outputs of the first list in as the inputs of the second. The identity on n is the list $`(x_1, \dots, x_n)`$, which changes nothing. Substitution is associative, so this is a category.

For $`\mathbb{F}_2`$, a formula in n inputs is a row of n bits, saying which inputs are added. An arrow from n to m is then an m-by-n matrix of bits. Substitution is matrix multiplication. The code checks all 256 pairs of arrows from 2 to 2 to 2: multiplying the matrices and plugging one function into the other agree every time.

The direction is opposite to the algebra maps: an arrow from n to m is the map $`F(m) \to F(n)`$ sending each generator to its formula.

### Step 2: the object n is a product of n copies of 1

The arrow $`\pi_i = x_i`$ from n to 1 keeps input i. An arrow from k to n is a list of n formulas in k inputs. That is exactly n separate arrows from k to 1, one per position, and $`\pi_i`$ reads position i back.

So every list of n arrows from k to 1 comes from exactly one arrow from k to n, followed by the projections. That is the universal property of a product ([Universal properties](../07-Category%20Theory%20in%20Outline/04-universal-properties-limits-and-colimits.md)). For $`\mathbb{F}_2`$: 16 arrows from 2 to 2, and 4 × 4 = 16 pairs of binary operations.

### Step 3: a product-keeping functor is the same as an algebra

Let $`M`$ keep products and write $`V = M(1)`$. Then $`M(n) \cong V^n`$, with $`M(\pi_i)`$ picking the i-th entry. Each n-ary operation f, an arrow from n to 1, becomes a function $`M(f): V^n \to V`$, so $`V`$ carries every operation.

The laws come free. A law says two formulas are the same arrow of $`\mathcal{T}`$, and a functor sends one arrow to one function. Copy-then-add is the arrow 0, so $`u + u = 0`$ for every block u.

The other way round, an algebra $`A`$ gives a model: send n to $`A^n`$ and each formula to "evaluate it in $`A`$". The two constructions undo each other.

<details>
<summary>Detailed proof: product-keeping functors and algebras match</summary>

Start from an algebra $`A`$. Define $`M_A(n) = A^n`$, and for an arrow $`(f_1, \dots, f_m)`$ from n to m let

$`\displaystyle M_A(f_1, \dots, f_m)(a_1, \dots, a_n) = \big(f_1(a_1, \dots, a_n), \dots, f_m(a_1, \dots, a_n)\big)`$

where $`f_j(a_1, \dots, a_n)`$ means evaluate the formula with $`x_i = a_i`$. This is well defined because $`A`$ obeys the laws, so equal formulas evaluate equally. Evaluating a substituted formula is the same as evaluating in two stages, so $`M_A`$ keeps composition. It sends n to a product by construction.

Start from a product-keeping functor $`M`$. Set $`A = M(1)`$ and choose the bijection $`M(n) \cong A^n`$ given by the $`M(\pi_i)`$. Each operation f gives $`M(f): A^n \to A`$. If a law says formulas $`s`$ and $`t`$ are equal, they are one arrow, so $`M(s) = M(t)`$, and $`A`$ obeys the law.

The round trip from $`A`$ returns $`A`$ with its operations. The round trip from $`M`$ agrees with $`M`$ on every operation, and an arrow is its list of operations, so it agrees on every arrow, up to the chosen bijections.

A map between algebras that respects the operations matches a natural transformation between the two functors ([Natural transformations and Yoneda](../07-Category%20Theory%20in%20Outline/03-natural-transformations-and-yoneda.md)): its component at n is the map applied entry by entry.

</details>

### Step 4: vector spaces over the two-element field have $`2^n`$ operations of n inputs

Scaling by 1 changes nothing, scaling by 0 gives 0, and the negative −x equals x, so + and 0 build every formula. Commutativity and associativity let us gather each letter together: the formula is $`c_1 x_1 + \dots + c_n x_n`$ with whole-number counts. Then $`x + x = 0`$ reduces every count to 0 or 1. So there are at most $`2^n`$ formulas.

Different bit rows give different operations. Evaluate in the model $`\mathbb{F}_2`$ at the input with a 1 in place i and 0 elsewhere: the answer is $`c_i`$. So two rows that differ at place i compute different functions.

The functions on $`\mathbb{F}_2`$ that these formulas compute are exactly the linear readings (linear forms) of $`\mathbb{F}_2^{\,n}`$: each is fixed by its values on the standard basis ([Dual spaces](../../03-Algebra/11-Duals%2C%20Quotients%20and%20Tensors/02-dual-spaces.md)). So the count is $`2^n`$ three ways:

- **Brute force:** of all $`2^{2^n}`$ functions from $`\mathbb{F}_2^{\,n}`$ to $`\mathbb{F}_2`$, keep those that respect + (16 of 65,536 for n = 4).
- **Closure:** start from 0 and the projections, add any two found so far, and stop when nothing new appears.
- **Formula:** one bit row per operation, $`2^n`$ rows.

### Step 5: commutative monoids have infinitely many

Drop the law x + x = 0 and keep the rest. Gathering letters still works, but the counts no longer reduce: x, 2x and 3x are different operations, since they differ on the natural numbers at x = 1. The free commutative monoid on n generators is $`\mathbb{N}^n`$.

The operations whose counts add to at most 3 number $`\binom{n+3}{3}`$: 4, 10 and 20 for n = 1, 2 and 3. Read the 10 binary ones with x + x = 0 imposed and they collapse to 4 distinct: the $`\mathbb{F}_2`$ count. Adding a law merges arrows of the theory.

### Step 6: theories and monads carry the same information

Sending a set $`S`$ to its free algebra $`F(S)`$ is a monad on sets ([Algebras for a monad](03-algebras-for-a-monad-and-monadicity.md)). For $`\mathbb{F}_2`$ vector spaces, $`F(S)`$ is the finite subsets of $`S`$, added by symmetric difference.

This monad is **finitary**: its value on any set is built from its values on finite sets, which are the theory's $`F(n)`$. Linton (1966) proved that Lawvere theories and finitary monads on sets correspond one for one, with a theory's models matching the monad's algebras. This card states that theorem without proof; Hyland and Power (2007) give a modern account.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| binary formulas from + and 0 | gather letters, cancel pairs | 0, x, y, x + y |
| how many | one bit per input, $`2^2`$ | **4** |
| their values at (x,y) = 00, 10, 01, 11 | x + y is XOR | 0000, 0101, 0011, 0110 |
| arrows from 2 to 2 | 2-by-2 bit matrices, 4 × 4 | 16 |
| composites checked | 16 × 16 pairs | 256 |
| model sizes $`M(0)`$ to $`M(3)`$ | $`8^n`$ | 1, 8, 64, 512 |
| parity of u = (1,0,1), w = (1,1,0) | bitwise XOR | **(0,1,1)** |
| monoid operations, counts add to at most 3 | $`\binom{5}{3}`$ for n = 2 | 10 |

The theory of $`\mathbb{F}_2`$ vector spaces has exactly 4 binary operations, and a disk array of 3-bit blocks is one model of it: the parity block (0,1,1) is the operation x + y applied to u and w.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Every function of two bits taken as an operation | 16 binary operations, not 4 | AND is a function on $`\mathbb{F}_2`$ but no formula in + and 0 |
| {0, 1, 2, 3} with addition wrapping at 4 as a model | 1 + 1 = 2, but x + x is the arrow 0 | The functor would send one arrow to two functions |
| {0, 1} with OR as the + | 1 OR 1 = 1, not 0 | Same failure: the law x + x = 0 breaks |
| $`M(2)`$ built as two copies of $`V`$ side by side | 16 elements, not 64 | A sum, not a product: no pairs to add |

The code prints all four.

---

## Code, from first principles, and it actually runs

Nothing is imported; a vector over $`\mathbb{F}_2`$ is an integer whose bits are its entries, so + is XOR. Operations are counted three ways: brute force over truth tables, closure from the projections, and $`2^n`$. Composition is checked two ways, matrix product against plugging in. The model $`\mathbb{F}_2^{\,3}`$ is tested on all 256 pairs of arrows and 64 inputs. Monoid counts come three ways: listing count vectors, closing formulas under +, and the binomial coefficient.

### Python

```python
# Lawvere theories -- the check behind the card.  Nothing is imported.  A vector
# over F2 = {0, 1} is an int whose bit i is coordinate i; addition is XOR.  An
# arrow n -> m of the theory is m rows, each row an n-bit list of coefficients.

def parity(v):                           # 1 if v has an odd number of 1-bits
    p = 0
    while v:
        p, v = p ^ (v & 1), v >> 1
    return p

def linear_brute(n):                     # road 1: every function F2^n -> F2, keep the linear ones
    size = 1 << n
    keep = 0
    for t in range(1 << size):           # t is a truth table: bit v of t is f(v)
        f = [(t >> v) & 1 for v in range(size)]
        if all(f[u ^ v] == f[u] ^ f[v] for u in range(size) for v in range(size)):
            keep += 1
    return keep

def generated(n):                        # road 2: close {0, x1..xn} under +, as truth tables
    size = 1 << n
    found = {0} | {sum(((v >> i) & 1) << v for v in range(size)) for i in range(n)}
    grew = True
    while grew:
        new = {a ^ b for a in found for b in found} - found
        grew = bool(new)
        found |= new
    return len(found)

def apply(rows, v):                      # an arrow n -> m on one vector of F2^n
    return sum(parity(r & v) << i for i, r in enumerate(rows))

def compose(b, a):                       # first a, then b: substitute a's rows into b's
    out = []
    for r in b:
        s = 0
        for j, aj in enumerate(a):
            if (r >> j) & 1:
                s ^= aj
        out.append(s)
    return out

def on_model(rows, vs):                  # the model V = F2^3 applied to one tuple of V^n
    out = []
    for r in rows:
        s = 0
        for j, vj in enumerate(vs):
            if (r >> j) & 1:
                s ^= vj
        out.append(s)
    return tuple(out)

def tuples(k, n):                        # all n-tuples of 0..k-1, written out
    out = [()]
    for _ in range(n):
        out = [t + (x,) for t in out for x in range(k)]
    return out

def choose(a, b):                        # binomial coefficient by the product formula
    out = 1
    for i in range(b):
        out = out * (a - i) // (i + 1)
    return out

def monoid_terms(n, d):                  # close {0, x1..xn} under +, read at x_i = 10^i
    found = {0} | {10 ** i for i in range(n)}
    deg = lambda z: sum(int(c) for c in str(z))
    grew = True
    while grew:
        new = {a + b for a in found for b in found if deg(a) + deg(b) <= d} - found
        grew = bool(new)
        found |= new
    return len(found)

names = {0: "0", 1: "x", 2: "y", 3: "x+y"}
print("n-ary operations for F2 vector spaces, three roads")
for n in range(5):
    lb, gn = linear_brute(n), generated(n)
    print(f"n = {n}: functions F2^{n} -> F2 {1 << (1 << n)}, linear {lb}, "
          f"generated by 0, x_i, + {gn}, formula 2^{n} = {2 ** n}")
    assert lb == gn == 2 ** n
binary = [[(c & 1) * x ^ ((c >> 1) & 1) * y for x, y in [(0, 0), (1, 0), (0, 1), (1, 1)]] for c in range(4)]
for c in range(4):
    print(f"binary operation {names[c]}: at (x,y) = 00, 10, 01, 11 gives {binary[c]}")
arrows22 = [[a, b] for a in range(4) for b in range(4)]
lin22 = [g for g in tuples(4, 4) if all(g[u ^ v] == g[u] ^ g[v] for u in range(4) for v in range(4))]
print(f"arrows 2 -> 2: matrices {len(arrows22)}, linear maps by brute force {len(lin22)}, pairs of binary operations 4 x 4 = {4 * 4}")
assert len(lin22) == len(arrows22) == 16
agree = sum(all(apply(compose(b, a), v) == apply(b, apply(a, v)) for v in range(4))
            for a in arrows22 for b in arrows22)
print(f"composites of 2 -> 2 -> 2: {len(arrows22) ** 2} pairs, substitution equals plugging in on {agree}")
assert agree == 256
print("model V = F2^3: sizes of M(0), M(1), M(2), M(3):", [len(tuples(8, n)) for n in range(4)])
assert [len(tuples(8, n)) for n in range(4)] == [8 ** n for n in range(4)]
u, w = 0b101, 0b011
vec = lambda v: "(" + ",".join(str((v >> i) & 1) for i in range(3)) + ")"
s_uw = on_model([0b11], (u, w))[0]
print(f"M(x+y) on u = {vec(u)}, w = {vec(w)} gives {vec(s_uw)}")
assert s_uw == u ^ w == 0b110
pairs = tuples(8, 2)
func = sum(all(on_model(compose(b, a), p) == on_model(b, on_model(a, p)) for p in pairs)
           for a in arrows22 for b in arrows22)
images = {(on_model([1], p), on_model([2], p)) for p in pairs}
print(f"functor law M(b after a) = M(b) after M(a): holds for {func} of 256 pairs, on all 64 inputs each")
print(f"M(2) -> M(1) x M(1) by the two projections: {len(images)} distinct images of {len(pairs)}")
assert func == 256 and len(images) == 64
twice_z4 = [x for x in range(4) if (x + x) % 4 != 0]
twice_or = [x for x in range(2) if (x | x) != 0]
side = [(i, v) for i in range(2) for v in range(8)]   # two copies of V side by side, each entry tagged
print(f"mistake 1, all functions F2^2 -> F2 taken as operations: {len(tuples(2, 4))}, not {generated(2)}")
print(f"mistake 2, Z/4 with +: x+x differs from 0 at x = {twice_z4}, e.g. 1+1 = {(1 + 1) % 4}")
print(f"mistake 3, {{0,1}} with OR: x+x differs from 0 at x = {twice_or}, e.g. 1 OR 1 = {1 | 1}")
print(f"mistake 4, M(2) built as a sum of two copies of V: {len(side)} elements, not {len(pairs)}")
assert twice_z4 == [1, 3] and twice_or == [1] and len(side) < len(images)   # a sum cannot reach all 64 pairs
print("commutative monoids: operations a1 x1 + ... + an xn with a1 + ... + an <= 3")
for n in range(1, 4):
    lists = [t for t in tuples(4, n) if sum(t) <= 3]
    print(f"n = {n}: lists in N^{n} {len(lists)}, terms closed under + {monoid_terms(n, 3)}, "
          f"binomial C({n + 3},3) = {choose(n + 3, 3)}")
    assert len(lists) == monoid_terms(n, 3) == choose(n + 3, 3)
two = [(a, b) for a, b in tuples(4, 2) if a + b <= 3]
mod2 = {(a % 2, b % 2) for a, b in two}
print(f"the {len(two)} binary monoid operations read with x+x = 0: {len(mod2)} distinct, the F2 count")
assert len(mod2) == 4
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
n-ary operations for F2 vector spaces, three roads
n = 0: functions F2^0 -> F2 2, linear 1, generated by 0, x_i, + 1, formula 2^0 = 1
n = 1: functions F2^1 -> F2 4, linear 2, generated by 0, x_i, + 2, formula 2^1 = 2
n = 2: functions F2^2 -> F2 16, linear 4, generated by 0, x_i, + 4, formula 2^2 = 4
n = 3: functions F2^3 -> F2 256, linear 8, generated by 0, x_i, + 8, formula 2^3 = 8
n = 4: functions F2^4 -> F2 65536, linear 16, generated by 0, x_i, + 16, formula 2^4 = 16
binary operation 0: at (x,y) = 00, 10, 01, 11 gives [0, 0, 0, 0]
binary operation x: at (x,y) = 00, 10, 01, 11 gives [0, 1, 0, 1]
binary operation y: at (x,y) = 00, 10, 01, 11 gives [0, 0, 1, 1]
binary operation x+y: at (x,y) = 00, 10, 01, 11 gives [0, 1, 1, 0]
arrows 2 -> 2: matrices 16, linear maps by brute force 16, pairs of binary operations 4 x 4 = 16
composites of 2 -> 2 -> 2: 256 pairs, substitution equals plugging in on 256
model V = F2^3: sizes of M(0), M(1), M(2), M(3): [1, 8, 64, 512]
M(x+y) on u = (1,0,1), w = (1,1,0) gives (0,1,1)
functor law M(b after a) = M(b) after M(a): holds for 256 of 256 pairs, on all 64 inputs each
M(2) -> M(1) x M(1) by the two projections: 64 distinct images of 64
mistake 1, all functions F2^2 -> F2 taken as operations: 16, not 4
mistake 2, Z/4 with +: x+x differs from 0 at x = [1, 3], e.g. 1+1 = 2
mistake 3, {0,1} with OR: x+x differs from 0 at x = [1], e.g. 1 OR 1 = 1
mistake 4, M(2) built as a sum of two copies of V: 16 elements, not 64
commutative monoids: operations a1 x1 + ... + an xn with a1 + ... + an <= 3
n = 1: lists in N^1 4, terms closed under + 4, binomial C(4,3) = 4
n = 2: lists in N^2 10, terms closed under + 10, binomial C(5,3) = 10
n = 3: lists in N^3 20, terms closed under + 20, binomial C(6,3) = 20
the 10 binary monoid operations read with x+x = 0: 4 distinct, the F2 count
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Lawvere theories -- the same check as the Python, in Rust.  No crates.  A
// vector over F2 = {0, 1} is an int whose bit i is coordinate i; addition is
// XOR.  An arrow n -> m of the theory is m rows, each an n-bit coefficient list.
use std::collections::BTreeSet;

fn parity(mut v: u64) -> u64 {                     // 1 if v has an odd number of 1-bits
    let mut p = 0;
    while v != 0 { p ^= v & 1; v >>= 1; }
    p
}

fn linear_brute(n: u32) -> u64 {                   // road 1: every function F2^n -> F2, keep the linear ones
    let size = 1u64 << n;
    let mut keep = 0;
    for t in 0..(1u64 << size) {                   // t is a truth table: bit v of t is f(v)
        let f = |v: u64| (t >> v) & 1;
        if (0..size).all(|u| (0..size).all(|v| f(u ^ v) == f(u) ^ f(v))) { keep += 1; }
    }
    keep
}

fn generated(n: u32) -> usize {                    // road 2: close {0, x1..xn} under +, as truth tables
    let size = 1u64 << n;
    let mut found: BTreeSet<u64> = BTreeSet::new();
    found.insert(0);
    for i in 0..n { found.insert((0..size).map(|v| ((v >> i) & 1) << v).sum()); }
    loop {
        let mut new = BTreeSet::new();
        for &a in &found { for &b in &found { if !found.contains(&(a ^ b)) { new.insert(a ^ b); } } }
        if new.is_empty() { return found.len(); }
        found.extend(new);
    }
}

fn apply(rows: &[u64], v: u64) -> u64 {            // an arrow n -> m on one vector of F2^n
    rows.iter().enumerate().map(|(i, &r)| parity(r & v) << i).sum()
}

fn compose(b: &[u64], a: &[u64]) -> Vec<u64> {     // first a, then b: substitute a's rows into b's
    b.iter().map(|&r| {
        let mut s = 0;
        for (j, &aj) in a.iter().enumerate() { if (r >> j) & 1 == 1 { s ^= aj; } }
        s
    }).collect()
}

fn on_model(rows: &[u64], vs: &[u64]) -> Vec<u64> { // the model V = F2^3 applied to one tuple of V^n
    compose(rows, vs)                              // same XOR of the chosen entries
}

fn tuples(k: u64, n: usize) -> Vec<Vec<u64>> {     // all n-tuples of 0..k-1, written out
    let mut out: Vec<Vec<u64>> = vec![vec![]];
    for _ in 0..n {
        out = out.iter().flat_map(|t| (0..k).map(move |x| { let mut u = t.clone(); u.push(x); u })).collect();
    }
    out
}

fn choose(a: u64, b: u64) -> u64 {                 // binomial coefficient by the product formula
    let mut out = 1;
    for i in 0..b { out = out * (a - i) / (i + 1); }
    out
}

fn digit_sum(mut z: u64) -> u64 { let mut s = 0; while z > 0 { s += z % 10; z /= 10; } s }

fn monoid_terms(n: u32, d: u64) -> usize {         // close {0, x1..xn} under +, read at x_i = 10^i
    let mut found: BTreeSet<u64> = BTreeSet::new();
    found.insert(0);
    for i in 0..n { found.insert(10u64.pow(i)); }
    loop {
        let mut new = BTreeSet::new();
        for &a in &found { for &b in &found {
            if digit_sum(a) + digit_sum(b) <= d && !found.contains(&(a + b)) { new.insert(a + b); }
        } }
        if new.is_empty() { return found.len(); }
        found.extend(new);
    }
}

fn vec3(v: u64) -> String { format!("({},{},{})", v & 1, (v >> 1) & 1, (v >> 2) & 1) }

fn main() {
    let names = ["0", "x", "y", "x+y"];
    println!("n-ary operations for F2 vector spaces, three roads");
    for n in 0..5u32 {
        let (lb, gn) = (linear_brute(n), generated(n));
        println!("n = {}: functions F2^{} -> F2 {}, linear {}, generated by 0, x_i, + {}, formula 2^{} = {}",
                 n, n, 1u64 << (1u64 << n), lb, gn, n, 2u64.pow(n));
        assert!(lb == 2u64.pow(n) && gn as u64 == 2u64.pow(n));
    }
    for c in 0..4u64 {
        let t: Vec<u64> = [(0, 0), (1, 0), (0, 1), (1, 1)].iter().map(|&(x, y)| (c & 1) * x ^ ((c >> 1) & 1) * y).collect();
        println!("binary operation {}: at (x,y) = 00, 10, 01, 11 gives {:?}", names[c as usize], t);
    }
    let arrows22: Vec<Vec<u64>> = (0..16u64).map(|k| vec![k / 4, k % 4]).collect();
    let lin22 = tuples(4, 4).into_iter()
        .filter(|g| (0..4).all(|u| (0..4).all(|v| g[u ^ v] == g[u] ^ g[v]))).count();
    println!("arrows 2 -> 2: matrices {}, linear maps by brute force {}, pairs of binary operations 4 x 4 = {}",
             arrows22.len(), lin22, 4 * 4);
    assert!(lin22 == 16 && arrows22.len() == 16);
    let mut agree = 0;
    for a in &arrows22 { for b in &arrows22 {
        if (0..4).all(|v| apply(&compose(b, a), v) == apply(b, apply(a, v))) { agree += 1; }
    } }
    println!("composites of 2 -> 2 -> 2: {} pairs, substitution equals plugging in on {}", arrows22.len().pow(2), agree);
    assert!(agree == 256);
    let sizes: Vec<usize> = (0..4).map(|n| tuples(8, n).len()).collect();
    println!("model V = F2^3: sizes of M(0), M(1), M(2), M(3): {:?}", sizes);
    assert!(sizes == (0..4u32).map(|n| 8usize.pow(n)).collect::<Vec<usize>>());
    let (u, w) = (0b101u64, 0b011u64);
    let s_uw = on_model(&[0b11], &[u, w])[0];
    println!("M(x+y) on u = {}, w = {} gives {}", vec3(u), vec3(w), vec3(s_uw));
    assert!(s_uw == u ^ w && s_uw == 0b110);
    let pairs = tuples(8, 2);
    let mut func = 0;
    for a in &arrows22 { for b in &arrows22 {
        if pairs.iter().all(|p| on_model(&compose(b, a), p) == on_model(b, &on_model(a, p))) { func += 1; }
    } }
    let images: BTreeSet<(Vec<u64>, Vec<u64>)> = pairs.iter().map(|p| (on_model(&[1], p), on_model(&[2], p))).collect();
    println!("functor law M(b after a) = M(b) after M(a): holds for {} of 256 pairs, on all 64 inputs each", func);
    println!("M(2) -> M(1) x M(1) by the two projections: {} distinct images of {}", images.len(), pairs.len());
    assert!(func == 256 && images.len() == 64);
    let twice_z4: Vec<u64> = (0..4).filter(|x| (x + x) % 4 != 0).collect();
    let twice_or: Vec<u64> = (0..2).filter(|x| (x | x) != 0).collect();
    let side: Vec<(u64, u64)> = (0..2).flat_map(|i| (0..8).map(move |v| (i, v))).collect();   // two copies of V side by side
    println!("mistake 1, all functions F2^2 -> F2 taken as operations: {}, not {}", tuples(2, 4).len(), generated(2));
    println!("mistake 2, Z/4 with +: x+x differs from 0 at x = {:?}, e.g. 1+1 = {}", twice_z4, (1 + 1) % 4);
    println!("mistake 3, {{0,1}} with OR: x+x differs from 0 at x = {:?}, e.g. 1 OR 1 = {}", twice_or, 1 | 1);
    println!("mistake 4, M(2) built as a sum of two copies of V: {} elements, not {}", side.len(), pairs.len());
    assert!(twice_z4 == vec![1, 3] && twice_or == vec![1] && side.len() < images.len());   // a sum cannot reach all 64 pairs
    println!("commutative monoids: operations a1 x1 + ... + an xn with a1 + ... + an <= 3");
    for n in 1..4u32 {
        let lists = tuples(4, n as usize).into_iter().filter(|t| t.iter().sum::<u64>() <= 3).count();
        let (mt, c) = (monoid_terms(n, 3), choose(n as u64 + 3, 3));
        println!("n = {}: lists in N^{} {}, terms closed under + {}, binomial C({},3) = {}", n, n, lists, mt, n + 3, c);
        assert!(lists == mt && mt as u64 == c);
    }
    let two: Vec<Vec<u64>> = tuples(4, 2).into_iter().filter(|t| t[0] + t[1] <= 3).collect();
    let mod2: BTreeSet<(u64, u64)> = two.iter().map(|t| (t[0] % 2, t[1] % 2)).collect();
    println!("the {} binary monoid operations read with x+x = 0: {} distinct, the F2 count", two.len(), mod2.len());
    assert!(mod2.len() == 4);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
n-ary operations for F2 vector spaces, three roads
n = 0: functions F2^0 -> F2 2, linear 1, generated by 0, x_i, + 1, formula 2^0 = 1
n = 1: functions F2^1 -> F2 4, linear 2, generated by 0, x_i, + 2, formula 2^1 = 2
n = 2: functions F2^2 -> F2 16, linear 4, generated by 0, x_i, + 4, formula 2^2 = 4
n = 3: functions F2^3 -> F2 256, linear 8, generated by 0, x_i, + 8, formula 2^3 = 8
n = 4: functions F2^4 -> F2 65536, linear 16, generated by 0, x_i, + 16, formula 2^4 = 16
binary operation 0: at (x,y) = 00, 10, 01, 11 gives [0, 0, 0, 0]
binary operation x: at (x,y) = 00, 10, 01, 11 gives [0, 1, 0, 1]
binary operation y: at (x,y) = 00, 10, 01, 11 gives [0, 0, 1, 1]
binary operation x+y: at (x,y) = 00, 10, 01, 11 gives [0, 1, 1, 0]
arrows 2 -> 2: matrices 16, linear maps by brute force 16, pairs of binary operations 4 x 4 = 16
composites of 2 -> 2 -> 2: 256 pairs, substitution equals plugging in on 256
model V = F2^3: sizes of M(0), M(1), M(2), M(3): [1, 8, 64, 512]
M(x+y) on u = (1,0,1), w = (1,1,0) gives (0,1,1)
functor law M(b after a) = M(b) after M(a): holds for 256 of 256 pairs, on all 64 inputs each
M(2) -> M(1) x M(1) by the two projections: 64 distinct images of 64
mistake 1, all functions F2^2 -> F2 taken as operations: 16, not 4
mistake 2, Z/4 with +: x+x differs from 0 at x = [1, 3], e.g. 1+1 = 2
mistake 3, {0,1} with OR: x+x differs from 0 at x = [1], e.g. 1 OR 1 = 1
mistake 4, M(2) built as a sum of two copies of V: 16 elements, not 64
commutative monoids: operations a1 x1 + ... + an xn with a1 + ... + an <= 3
n = 1: lists in N^1 4, terms closed under + 4, binomial C(4,3) = 4
n = 2: lists in N^2 10, terms closed under + 10, binomial C(5,3) = 10
n = 3: lists in N^3 20, terms closed under + 20, binomial C(6,3) = 20
the 10 binary monoid operations read with x+x = 0: 4 distinct, the F2 count
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves three claims for every size, and checks the worked numbers and the wrap-at-4 mistake by computation.

- Take any count n. Then the linear forms on $`\mathbb{F}_2^{\,n}`$, the n-ary operations for $`\mathbb{F}_2`$ vector spaces, number exactly $`2^n`$.
- Take any counts k and n in the theory of $`\mathbb{F}_2`$ vector spaces. Then each list of n arrows from k to 1 comes from exactly one arrow from k to n.
- That one arrow, followed by the projections $`\pi_i`$, gives back the list.
- Take any count n. Then the commutative-monoid operations whose counts add to at most 3 number $`\binom{n+3}{3}`$.
- There are 4 binary operations, and x + y takes the values 0, 1, 1, 0 at 00, 10, 01, 11.
- There are 16 arrows from 2 to 2, so 256 composites, and 65,536 functions from $`\mathbb{F}_2^{\,4}`$ to $`\mathbb{F}_2`$.
- The model $`\mathbb{F}_2^{\,3}`$ has sizes 1, 8, 64, 512 for $`M(0)`$ to $`M(3)`$.
- The parity of u = (1,0,1) and w = (1,1,0) is (0,1,1).
- With addition wrapping at 4, 1 + 1 = 2, not 0, so it is no model.
- The monoid counts for n = 1, 2, 3 are 4, 10 and 20. The 10 binary ones collapse to 4 once x + x = 0.

The brute-force and closure roads, the 256 functor-law checks on $`\mathbb{F}_2^{\,3}`$ and the other three mistakes stay with Python and Rust.

```lean
-- Lawvere theories: in the theory of vector spaces over the two-element field the n-ary operations are the 2^n linear forms on F2^n, an arrow from k to n is exactly a list of n arrows from k to 1, and the commutative-monoid operations whose counts add to at most 3 number C(n + 3, 3).
import Mathlib.LinearAlgebra.Dual.Defs
import Mathlib.LinearAlgebra.Pi
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Set.Card
import Mathlib.Data.Sym.NatCard
import Mathlib.Data.Finsupp.Multiset
import Mathlib.LinearAlgebra.StdBasis

/-- In the Lawvere theory of vector spaces over the two-element field F2, the n-ary
operations (the arrows from n to 1) are the linear forms on F2^n, and there are exactly
2^n of them: one for each choice of which of the n inputs to add. -/
theorem card_nary_operations_F2 (n : ℕ) :
    Nat.card (Module.Dual (ZMod 2) (Fin n → ZMod 2)) = 2 ^ n := by
  rw [Nat.card_congr (Module.piEquiv (Fin n) (ZMod 2) (ZMod 2)).toEquiv.symm,
    Nat.card_eq_fintype_card, Fintype.card_fun, ZMod.card, Fintype.card_fin]

/-- The object n of the theory is a product of n copies of 1: every list of n arrows from k
to 1 comes from exactly one arrow from k to n followed by the projections π_1, ..., π_n. -/
theorem arrow_to_n_is_list_of_n_operations (k n : ℕ) :
    Function.Bijective
      (fun g : (Fin k → ZMod 2) →ₗ[ZMod 2] (Fin n → ZMod 2) =>
        fun i : Fin n => (LinearMap.proj i : (Fin n → ZMod 2) →ₗ[ZMod 2] ZMod 2).comp g) := by
  constructor
  · intro f g h
    refine LinearMap.ext fun x => funext fun i => ?_
    have := congrArg (fun F => F i x) h
    simpa using this
  · intro f
    refine ⟨LinearMap.pi f, ?_⟩
    funext i
    exact LinearMap.proj_pi f i

/-- For commutative monoids the n-ary operations are the sums a_1 x_1 + ... + a_n x_n, one
for each list (a_1, ..., a_n) in N^n; those whose counts add to at most 3 number C(n + 3, 3). -/
theorem card_monoid_operations_sum_le_three (n : ℕ) :
    {a : Fin n → ℕ | ∑ i, a i ≤ 3}.ncard = (n + 3).choose 3 := by
  rw [← Nat.card_coe_set_eq]
  let e1 : {a : Fin n → ℕ | ∑ i, a i ≤ 3} ≃ {b : Fin (n + 1) → ℕ // ∑ i, b i = 3} :=
    { toFun := fun a => ⟨Fin.cons (3 - ∑ i, a.1 i) a.1, by
        have h : ∑ i, a.1 i ≤ 3 := a.2
        rw [Fin.sum_cons]; omega⟩
      invFun := fun b => ⟨Fin.tail b.1, by
        have h := b.2
        rw [Fin.sum_univ_succ] at h
        show ∑ i, Fin.tail b.1 i ≤ 3
        simp only [Fin.tail]; omega⟩
      left_inv := fun a => by
        apply Subtype.ext
        simp
      right_inv := fun b => by
        apply Subtype.ext
        have h := b.2
        rw [Fin.sum_univ_succ] at h
        have h0 : 3 - ∑ i, Fin.tail b.1 i = b.1 0 := by simp only [Fin.tail]; omega
        simp only [h0]
        exact Fin.cons_self_tail b.1 }
  rw [Nat.card_congr (e1.trans (Sym.equivNatSumOfFintype (Fin (n + 1)) 3).symm),
    Sym.natCard_sym_eq_choose, Nat.card_eq_fintype_card, Fintype.card_fin]
  congr 1

-- Four binary operations: one bit row per input, 2 rows of 2 choices.
example : Fintype.card (Fin 2 → ZMod 2) = 4 := by decide
-- The values of x + y at (x, y) = 00, 10, 01, 11 are 0, 1, 1, 0.
example : [((0 : ZMod 2), (0 : ZMod 2)), (1, 0), (0, 1), (1, 1)].map (fun p => p.1 + p.2)
    = [0, 1, 1, 0] := by decide
-- 16 arrows from 2 to 2 (2-by-2 bit matrices), and 16 × 16 = 256 composites.
example : Fintype.card (Matrix (Fin 2) (Fin 2) (ZMod 2)) = 16 := by decide
example : 16 * 16 = 256 := by norm_num
-- Brute force for n = 4: 16 linear forms among 2^(2^4) = 65,536 functions.
example : 2 ^ 2 ^ 4 = 65536 := by norm_num
-- The model F2^3: M(0), ..., M(3) have 1, 8, 64, 512 elements.
example : Fintype.card (Fin 3 → ZMod 2) = 8 := by decide
example : (List.range 4).map (8 ^ ·) = [1, 8, 64, 512] := by decide
-- Parity of the blocks u = (1,0,1) and w = (1,1,0) is (0,1,1).
example : (![1, 0, 1] + ![1, 1, 0] : Fin 3 → ZMod 2) = ![0, 1, 1] := by decide
-- Z/4 is no model: 1 + 1 = 2, not 0.
example : (1 + 1 : ZMod 4) = 2 ∧ (1 + 1 : ZMod 4) ≠ 0 := by decide
-- Monoid counts C(4,3), C(5,3), C(6,3) = 4, 10, 20.
example : Nat.choose 4 3 = 4 ∧ Nat.choose 5 3 = 10 ∧ Nat.choose 6 3 = 20 := by decide
-- The 10 binary monoid operations collapse to 4 once x + x = 0.
example : ((Finset.range 4 ×ˢ Finset.range 4).filter (fun p => p.1 + p.2 ≤ 3)).card = 10 := by decide
example : (((Finset.range 4 ×ˢ Finset.range 4).filter (fun p => p.1 + p.2 ≤ 3)).image
    (fun p => (p.1 % 2, p.2 % 2))).card = 4 := by decide

#print axioms card_nary_operations_F2
#print axioms arrow_to_n_is_list_of_n_operations
#print axioms card_monoid_operations_sum_le_three
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'card_nary_operations_F2' depends on axioms: [propext, Classical.choice, Quot.sound]
'arrow_to_n_is_list_of_n_operations' depends on axioms: [propext, Quot.sound]
'card_monoid_operations_sum_le_three' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> Guess first, then run the Python.
> - **Drop the constant.** In `generated`, start from `set()` instead of `{0}`. Which n breaks? Only n = 0: the run prints 0 generated operations against 1. With no inputs, nothing builds the formula 0; with at least one, x + x rebuilds it.
> - **Substitute in the wrong order.** In the composites check, write `compose(a, b)` for `compose(b, a)`. The run prints agreement on only 88 of 256 pairs, and the assert stops it: matrix products do not commute.
> - **Try a real model.** Replace `% 4` with `% 2` in the line for `twice_z4`. The list comes back empty and the assert stops it, because the bits with XOR are a model.
> - **One more input for monoids.** Change `range(1, 4)` to `range(1, 5)` in the monoid loop. The new line reads 35 three ways, $`\binom{7}{3}`$.

---

## The usual mistake

> [!warning]
> **Reading an operation as any function on one model.** The bits have 16 functions of two inputs, but the theory has 4 binary operations. AND is a function on the bits, yet no formula in + and 0 builds it, and it means nothing on 3-bit blocks. An operation must make sense in every model at once.
>
> - **Turning the arrows round.** An n-ary operation is an arrow from n to 1; the arrow from 1 to 2 is the copy (x, x).
> - **Forgetting the products.** Two copies of the 8 blocks give 16 elements, not 64 pairs.
> - **Checking operations but not laws.** With addition wrapping at 4, 1 + 1 = 2, so copy-then-add is not the arrow 0.
> - **Expecting finitely many operations.** Commutative monoids have infinitely many binary operations; 10 already have counts adding to at most 3.

---

## Where you meet it in real life

- **Disk arrays.** RAID parity stores x + y and rebuilds a lost disk with $`x + (x + y)`$. The rebuild works at any block size, because it rests on the law x + x = 0, which every model obeys.
- **Error-correcting codes.** A binary linear code's encoder is a bit matrix: an arrow from the message length to the code length.
- **Programming languages.** Algebraic effects describe state, exceptions and choice by operations and equations: a Lawvere theory, with a program's meaning as a model.
- **Computer algebra.** Deciding whether two formulas are equal under the laws is computing in the free algebra $`F(n)`$.

> **Say it back**
> A Lawvere theory puts every formula of an algebra into one category: object n is "n inputs", an arrow from n to 1 is an n-input formula, and composing is substituting. The laws are equal arrows, and n is a product of n copies of 1. A model is a functor to sets that keeps products, and it obeys the laws because one arrow goes to one function. Vector spaces over the bits have $`2^n`$ operations of n inputs; commutative monoids have infinitely many. Theories match finitary monads on sets, and models match the monad's algebras.

---

## What this builds on

- [Algebras for a monad](03-algebras-for-a-monad-and-monadicity.md): the monad of free algebras, whose algebras are this card's models.
- [Universal properties](../07-Category%20Theory%20in%20Outline/04-universal-properties-limits-and-colimits.md): products, used in Step 2 to make n the product of n copies of 1.
- [Dual spaces](../../03-Algebra/11-Duals%2C%20Quotients%20and%20Tensors/02-dual-spaces.md): linear readings fixed by a basis, the $`2^n`$ operations of Step 4.

## Where this goes next

- [Braided monoidal categories](05-braided-monoidal-categories-and-yang-baxter.md): the arrow from 2 to 2 that swaps x and y, here a plain swap, and monoidal products, such as the tensor product, where the swap can be twisted.
- [Duals in a monoidal category](06-duals-and-traces-in-monoidal-categories.md): duals and traces, where the dimension of a space over $`\mathbb{F}_2`$ is read off as a closed loop.
- [Operads](07-operads.md): operations with n inputs and one output, without the copy and delete arrows that products supply.
- [Enriched categories](08-enriched-categories.md): arrows that form a set with structure, as the 16 arrows from 2 to 2 form a vector space.
- Birkhoff's HSP theorem (planned, on the Universal Algebra and Semigroups shelf): which classes of algebras are cut out by equations at all.

A Lawvere theory names a kind of algebra up to its formulas; which collections of algebras arise this way, and how can that be read off the algebras alone?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Lawvere, F. William. *Functorial Semantics of Algebraic Theories*. PhD thesis, Columbia University, 1963; Reprints in Theory and Applications of Categories 5 (2004). [Reprint page](http://www.tac.mta.ca/tac/reprints/articles/5/tr5abs.html). The original definition of a theory as a category and models as product-keeping functors.
- Linton, F. E. J. "Some aspects of equational categories." *Proceedings of the Conference on Categorical Algebra*, Springer, 1966, 84–94. [doi:10.1007/978-3-642-99902-4_3](https://doi.org/10.1007/978-3-642-99902-4_3). The match between theories and finitary monads stated in Step 6.
- Adámek, Jiří, Jiří Rosický and Enrico M. Vitale. *Algebraic Theories*. Cambridge University Press, Cambridge Tracts in Mathematics 184, 2011. [doi:10.1017/CBO9780511760754](https://doi.org/10.1017/CBO9780511760754). Chapter 1 defines theories as categories with finite products and their algebras as product-keeping functors.
- Borceux, Francis. *Handbook of Categorical Algebra 2: Categories and Structures*. Cambridge University Press, 1994. [doi:10.1017/CBO9780511525865](https://doi.org/10.1017/CBO9780511525865). Chapter 3 treats algebraic theories and their models; chapter 4 treats monads.
- Hyland, Martin, and John Power. "The category theoretic understanding of universal algebra: Lawvere theories and monads." *Electronic Notes in Theoretical Computer Science* 172 (2007): 437–458. [doi:10.1016/j.entcs.2007.02.019](https://doi.org/10.1016/j.entcs.2007.02.019). A survey of theories against monads, and their use for computational effects.

# Complete group varieties are commutative: the rigidity lemma, and Chevalley's theorem splitting a connected group into a linear part and an abelian variety

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Algebraic Groups](../README.md#s11) → Complete group varieties are commutative

---

## General Overview

Take the curve $`y^2 = x^3 - 2`$, the one through (3, 5), and read its coordinates in $`\mathbb{F}_{49}`$: the 49 numbers $`c + d\,i`$ with c and d integers mod 7 and $`i^2 = -1`$. The curve has 63 points there, counting the point O at infinity. That gives 3,969 ordered pairs of points P and Q. For every one of them, P + Q equals Q + P.

Now take the maps $`z \mapsto az + b`$ of the line mod 7, with a not zero. Doing one map after another is again such a map, so they form a group of 42 members. Here order matters: doubling after adding 1 gives $`2z + 2`$, adding 1 after doubling gives $`2z + 1`$. Of the 1,764 ordered pairs, only 294 commute.

Both are **group varieties**: a variety (a shape cut out by polynomial equations) whose multiplication and inverse are themselves given by polynomials. The difference is shape. The curve is **complete**: a moving point always has a limit on it, the way the projective line keeps $`1/t`$ from escaping as t goes to 0 ([Separated and proper](../06-Schemes%20and%20Modern%20Language/12-separated-and-proper-morphisms.md)). The affine group is not: a point can run off as $`b \to \infty`$ or as $`a \to 0`$.

This card proves that completeness, together with connectedness, forces commutativity. The tool is the **rigidity lemma**: a family of maps out of a complete connected variety that is constant at one moment is constant at every moment. The same lemma shows every map between such groups is a homomorphism (a map that respects the group law) followed by a slide. Chevalley's theorem then cuts every connected group variety into a matrix-group part and a complete part.

**On a complete connected variety a family of maps cannot start constant and then move, so the commutator of a complete connected group, constant on one fibre, is constant everywhere: the group is commutative, every map between two such groups is a homomorphism plus a translation, and every connected group over a perfect field is a matrix group extended by one of these.**

**What kind of fact this is:** theorems. The rigidity lemma and its two corollaries are proved on this card in Why it works. That complete group varieties are projective, and Chevalley's theorem, are stated with sources (Mumford; Conrad and Milne); the uniqueness half of Chevalley is deduced here from Conrad's Lemma 2.3, which is stated. The code checks the printed instances over $`\mathbb{F}_7`$ and $`\mathbb{F}_{49}`$ only.

### The picture: one lemma, three consequences

```mermaid
flowchart TB
    R["rigidity lemma<br/>X complete and connected; f: X x Y to Z<br/>f constant on one fibre X x {y0}"]
    R --> C["commutator xyx⁻¹y⁻¹ on A x A<br/>is e on A x {e}, so e everywhere:<br/>A is commutative"]
    R --> H["h(x+y) − h(x) − h(y) on A x A<br/>is 0 on A x {0}, so 0 everywhere:<br/>maps are homomorphisms plus a slide"]
    R --> U["a linear group maps to an abelian variety<br/>only as a constant:<br/>Chevalley's linear part is unique"]
```

The first two arrows apply the lemma once each, with X and Y both the group. The third cannot, since a linear group such as $`\mathbb{G}_m`$ is not complete: it rests on Conrad's Lemmas 2.2 and 2.3, a version of rigidity whose target is an abelian variety, stated in Step 6.

---

## The formula

Notation first, in words. The field k is named on every line: $`\mathbb{F}_7`$ and $`\mathbb{F}_{49}`$ for the checks, any field for the theorems.

- A **variety** here is a separated scheme of finite type over k ([Separated and proper](../06-Schemes%20and%20Modern%20Language/12-separated-and-proper-morphisms.md)), taken irreducible where the card says so. A **morphism** is a map given locally by polynomials.
- **Complete** means proper over k: every curve on a punctured disc has exactly one limit. [Projective varieties](../02-Affine%20and%20Projective%20Varieties/04-projective-varieties-and-closure.md) are complete; the line $`\mathbb{A}^1`$ is not.
- **Connected** means the variety is not two disjoint closed pieces.
- A **group variety** G has a point e, the identity, and morphisms for multiplication and inverse obeying the group laws ([Linear algebraic groups](01-linear-algebraic-groups.md)). A **linear algebraic group** is one that sits as a closed subgroup inside $`\mathrm{GL}_n`$, the invertible n-by-n matrices.
- An **abelian variety** A is a complete connected group variety. Its law is written + and its identity 0, which this card earns.
- The **commutator** of x and y is $`x y x^{-1} y^{-1}`$. It equals e exactly when x and y commute.

The rigidity lemma:

```math
X \text{ complete and connected},\ Y \text{ a variety},\ f: X \times Y \to Z,\ f(X \times \{y_0\}) = \{z_0\} \;\Longrightarrow\; f(x, y) = g(y) \text{ for some } g: Y \to Z
```

**Read it aloud:** if a map out of X times Y squashes the one slice at $`y_0`$ to a single point, then it ignores the X coordinate everywhere, and depends on y alone.

The two corollaries, for abelian varieties A and B and any morphism $`\alpha: A \to B`$:

```math
x + y = y + x \text{ for all } x, y \in A, \qquad \alpha(x) = h(x) + \alpha(0) \text{ with } h \text{ a homomorphism}
```

**Read it aloud:** an abelian variety is commutative, and any map between two of them is a homomorphism followed by sliding everything by where 0 lands.

Chevalley's theorem, for G a connected group variety over a **perfect field** (one where every element has a p-th root when the characteristic is p; $`\mathbb{F}_p`$, $`\mathbb{F}_{49}`$, ℚ and ℂ all are):

```math
1 \to L \to G \to A \to 1, \qquad L \text{ connected linear and normal in } G, \quad A = G/L \text{ an abelian variety}
```

**Read it aloud:** inside G sits exactly one connected normal matrix group L whose quotient is an abelian variety; the arrows say L goes into G and G maps onto A with L as the part sent to the identity.

In the example $`G = \mathbb{G}_m \times E`$ ($`\mathbb{G}_m`$ is the nonzero numbers under multiplication, [Group schemes](02-group-schemes-and-the-functor-of-points.md)), $`L = \mathbb{G}_m`$ and $`A = E`$. Over $`\mathbb{F}_7`$ that is $`6 \times 7 = 42`$ points.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`k`$, $`\mathbb{F}_7`$, $`\mathbb{F}_{49}`$ | the field; the integers mod 7; the numbers $`c + d\,i`$ with $`i^2 = -1`$ | $`\mathbb{F}_{49}`$ for the curve | a bigger field gives more points |
| $`X`$, $`Y`$, $`Z`$, $`U`$, $`V`$ | the complete connected source, the parameter variety, the target; an affine open set around $`z_0`$; the parameters whose slice stays in U | $`X = Y = Z = E`$ | — |
| $`f`$, $`g`$ | a morphism of $`X \times Y`$; the map of $`Y`$ alone it reduces to | the commutator map; $`g = e`$ | — |
| $`y_0`$, $`z_0`$, $`x_0`$ | the parameter with a squashed slice; where it lands; a fixed point of X | $`y_0 = O`$, $`z_0 = O`$ | — |
| $`c`$, $`F`$, $`\psi`$ | the commutator map; how far h is from adding; a sample morphism $`E \to E`$ | $`c = O`$ on 3,969 pairs; $`F = 0`$; $`\psi(Q) = -Q + T`$ | — |
| $`\mathbb{A}^1`$, $`\mathbb{A}^n`$, $`\mathbb{P}^1`$ | the line; n-space; the line with its point ∞ added | $`f = xy`$ on $`\mathbb{A}^1 \times \mathbb{A}^1`$ | — |
| $`E`$, $`O`$, $`T`$ | the curve $`y^2 = x^3 - 2`$; its zero; the point (3, 5) | 7 points over $`\mathbb{F}_7`$, 63 over $`\mathbb{F}_{49}`$ | — |
| $`G`$, $`e`$, $`A`$, $`B`$ | a group variety and its identity; abelian varieties | $`G = \mathbb{G}_m \times E`$; $`e = (1, O)`$; $`A = B = E`$ | — |
| $`\alpha`$, $`h`$ | a morphism between abelian varieties; its homomorphism part $`\alpha - \alpha(0)`$ | $`\alpha = \psi`$, $`h(Q) = -Q`$ | — |
| $`\varphi`$, $`a_7`$ | Frobenius, raising coordinates to the 7th power; $`8 - \#E(\mathbb{F}_7)`$ | $`a_7 = 1`$ | — |
| $`L`$, $`\mathbb{G}_m`$, $`\mathrm{GL}_n`$ | Chevalley's linear part; nonzero numbers under ×; invertible matrices | $`L = \mathbb{G}_m`$ | — |
| $`a`$, $`b`$, $`z`$ | the map $`z \mapsto az + b`$ of the line, $`a \ne 0`$ | $`2z`$ and $`z + 1`$ | 42 maps mod 7 |

### When it holds

- **X complete.** Drop it and the slices can open up. On $`\mathbb{A}^1 \times \mathbb{A}^1`$ the map $`f(x, y) = xy`$ squashes the slice y = 0 to the point 0, but the slice y = 1 is the whole line: 7 values mod 7.
- **X connected.** A finite group is complete, since finitely many points are closed in projective space, but it falls apart into points. The 6 maps $`z \mapsto az + b`$ mod 3, taken as 6 separate points, form such a group, and only 18 of its 36 pairs commute.
- **The source complete for the homomorphism corollary.** On the line under +, which is not complete, $`x \mapsto x^2`$ fixes 0 and is not a homomorphism: $`(1 + 1)^2 = 4`$ but $`1^2 + 1^2 = 2`$.
- **A perfect field for Chevalley.** Conrad proves the theorem over perfect fields, where the linear part is unique and keeps its shape under perfect field extensions. This card claims nothing over imperfect fields.
- **Connected, for Chevalley.** A disconnected G first loses its finite group of components; the theorem speaks of the identity piece.

---

## Why it works

### Step 0: a complete variety cannot drift into an affine one

A function on the projective line that has no pole is a constant: complete shapes carry no nonconstant polynomial functions. So a complete connected X can only map to a point inside an affine variety, whose coordinates are functions.

Rigidity uses that twice. Near $`y_0`$ the slices $`X \times \{y\}`$ stay close to the squashed one, so they land inside a small affine piece around $`z_0`$ and must be points too. Completeness makes "close" an open condition. Then an identity holding on an open part of an irreducible variety holds everywhere.

### Step 1: functions on a complete connected variety are constant

Let $`u: X \to \mathbb{A}^1`$ be a regular function. Follow it by the inclusion of $`\mathbb{A}^1`$ in $`\mathbb{P}^1`$.

- X is complete, so its image in $`\mathbb{P}^1`$ is closed ([Separated and proper](../06-Schemes%20and%20Modern%20Language/12-separated-and-proper-morphisms.md)).
- The image misses the point ∞, so it is a closed set other than the whole line: finitely many points.
- X is connected, so its image is connected: one point.

So u is constant. The same holds for each coordinate of a map from X into any affine variety $`U \subset \mathbb{A}^n`$: such a map is constant.

### Step 2: slices near y0 are trapped, so they are points

Choose an affine open set U around $`z_0`$. The points of $`X \times Y`$ that f sends outside U form a closed set, $`f^{-1}(Z \setminus U)`$. Project it to Y. Since X is complete, the projection $`X \times Y \to Y`$ is closed, so the shadow is closed, and it misses $`y_0`$, because that slice lands at $`z_0 \in U`$.

So the complement V of the shadow is open and contains $`y_0`$. For y in V the whole slice $`X \times \{y\}`$ lands inside the affine U. By Step 1 it lands at one point. Hence $`f(x, y) = f(x_0, y)`$ for every x in X and every y in V.

### Step 3: an open identity spreads to all of Y

Compare f with the map $`(x, y) \mapsto f(x_0, y)`$. They agree on $`X \times V`$, which is open and nonempty. Take Y irreducible (for a group, the connected piece of a group variety is irreducible). Then $`X \times V`$ is dense in $`X \times Y`$, and two morphisms into a separated Z that agree on a dense set agree everywhere. So $`f(x, y) = g(y)`$ with $`g(y) = f(x_0, y)`$.

<details>
<summary>Detailed proof: why two maps that agree on a dense open set agree everywhere</summary>

Let $`f_1, f_2: W \to Z`$ be morphisms with W reduced and Z separated. The pair $`(f_1, f_2)`$ maps W to $`Z \times Z`$, and the set where they agree is the preimage of the diagonal.

Z is separated, so the diagonal is closed, and the agreement set is closed in W. A closed set that contains a dense set is everything. W is reduced, so equal on every point means equal as morphisms.

Without separation this fails: on the line with two origins the maps sending 0 to $`0_A`$ and to $`0_B`$ agree everywhere else.

</details>

### Step 4: the commutator is rigid, so the group is commutative

Let A be complete and connected, and define $`c(x, y) = x y x^{-1} y^{-1}`$ on $`A \times A`$. It is a morphism, built from multiplication and inverse. On the slice y = e it gives $`x e x^{-1} e = e`$: one point. Rigidity says c depends on y alone, so

```math
c(x, y) = c(e, y) = e\,y\,e\,y^{-1} = e
```

**Read it aloud:** the commutator of x and y equals the commutator of the identity and y, which is the identity, so x and y commute.

On the curve over $`\mathbb{F}_{49}`$ the code forms all 3,969 commutators $`P + Q - P - Q`$ and finds O every time. A group of 63 members need not commute: some group of order 63 does not. The curve's does, because the curve is complete. The chord-and-tangent rule of [The group law](../04-Elliptic%20Curves/01-elliptic-curves-and-the-group-law.md) already showed this one curve commutes. Rigidity gives the same answer for every abelian variety, such as the Jacobian of a genus-2 curve ([The Jacobian](../03-Plane%20Curves/11-jacobians-and-abel-jacobi.md)), where no chord rule exists.

### Step 5: every morphism is a homomorphism plus a slide

Let $`\alpha: A \to B`$ be a morphism of abelian varieties, and set $`h(x) = \alpha(x) - \alpha(0)`$, so $`h(0) = 0`$. Define

```math
F(x, y) = h(x + y) - h(x) - h(y)
```

**Read it aloud:** F measures how far h is from respecting addition at the pair x, y.

On the slice y = 0, $`F(x, 0) = h(x) - h(x) - 0 = 0`$: one point. Rigidity gives $`F(x, y) = F(0, y) = h(y) - 0 - h(y) = 0`$. So h is a homomorphism and $`\alpha = h + \alpha(0)`$.

Two instances on the curve:

- **A slide in the mix.** $`\psi(Q) = -Q + T`$ with T = (3, 5) sends O to T. It respects addition on none of the 49 pairs mod 7. Its part $`h = \psi - T`$ respects it on all 49, and h is $`Q \mapsto -Q`$.
- **Frobenius.** $`\varphi(x, y) = (x^7, y^7)`$ fixes O, so it is a homomorphism with no slide. The code confirms it on all 3,969 pairs over $`\mathbb{F}_{49}`$. That is the fact [The curve mod p](../04-Elliptic%20Curves/05-reduction-mod-p-and-hasse.md) borrowed for Hasse's bound, and [Isogenies](../04-Elliptic%20Curves/11-isogenies-and-the-dual-isogeny.md) borrowed to call every isogeny a homomorphism. Because φ is a homomorphism, $`\varphi^2 - a_7\varphi + 7`$ makes sense as a map, and it sends all 63 points to O.

### Step 6: Chevalley's theorem, and why its linear part is unique

**Uniqueness.** Conrad's Lemma 2.3, stated here without proof, shows that a morphism from a connected linear group to an abelian variety is constant. A linear group is not complete, so the lemma of Steps 2 and 3 does not cover it. Conrad first proves a version of rigidity for maps into an abelian variety (his Lemma 2.2), using Weil's extension theorem: a rational map from a smooth variety into an abelian variety is defined everywhere. Suppose L and L′ both qualify. The composite $`L \to G \to G/L'`$ maps a connected linear group into an abelian variety, so it is constant, at the identity. So L lies inside L′. Swap the two, and L = L′.

**Existence** is stated, with source: Conrad, Theorem 1.1, whose whole paper is its proof, and Milne, chapter 8. The proof needs quotients of group varieties and more scheme theory than this shelf carries. Mumford, section 6, supplies a related fact used throughout: every abelian variety is projective.

On $`\mathbb{G}_m \times E`$ both halves are visible. Any map from $`\mathbb{G}_m`$ to E is constant, so $`\mathbb{G}_m`$ is the only candidate for L, and the quotient is E. The affine group has no complete part: it is linear itself, as the 2-by-2 matrices $`\begin{pmatrix} a & b \\ 0 & 1 \end{pmatrix}`$, so L is the whole group and A is a point.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| points mod 7 | x = 3, 5, 6 give $`x^3 - 2 = 4 = 2^2`$, two y each, plus O | 7, so $`a_7 = 8 - 7 = 1`$ |
| points over $`\mathbb{F}_{49}`$ | $`49 + 1 - (a_7^2 - 2 \cdot 7) = 50 - (1 - 14)`$ | 63 |
| ordered pairs | $`63 \times 63`$ | 3,969 |
| commutators equal to O | rigidity, Step 4 | **3,969 of 3,969** |
| Frobenius respects + | rigidity, Step 5 | 3,969 of 3,969 |
| points Frobenius fixes | those with coordinates in $`\mathbb{F}_7`$ | 7 |
| affine maps mod 7 | 6 choices of a times 7 of b | 42 |
| commuting pairs | conjugacy classes times maps: $`7 \times 42`$ | **294 of 1,764** |
| commutator of 2z and z + 1 | $`2z \circ (z + 1) \circ \tfrac{z}{2} \circ (z - 1)`$ | $`z + 1`$ |
| $`\mathbb{G}_m \times E`$ | $`6 \times 7`$ mod 7; $`48 \times 63`$ over $`\mathbb{F}_{49}`$ | 42; 3,024 |

The complete curve commutes on every pair it has; the affine group mod 7, 42 members, commutes on one pair in six. Every commutator of the affine group is a translation $`z \mapsto z + t`$, all 7 of them.

The count of commuting pairs uses Burnside's identity: for each x, the members commuting with x number $`\lvert G\rvert`$ divided by the size of x's conjugacy class, so the commuting pairs number $`\lvert G\rvert`$ times the number of classes. The code counts both sides separately.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Rigidity on $`\mathbb{A}^1`$, not complete: $`f = xy`$ | slice y = 0 has 1 value, slice y = 1 has 7 | The slices escape any affine piece; no closed shadow |
| A complete but disconnected group: the 6 maps mod 3 as points | 18 of 36 pairs commute | Step 1 needs connected: a function can differ on each piece |
| $`x \mapsto x^2`$ on the line under +, which is not complete | $`(1 + 1)^2 = 4`$, $`1^2 + 1^2 = 2`$ | Step 5's rigidity needs the source complete |
| Expecting the affine group to commute | 1,470 of 1,764 pairs do not | It is open in $`\mathbb{A}^2`$: $`a \ne 0`$, not complete |

The code prints all four.

---

## Code, from first principles, and it actually runs

Nothing is imported. Both programs build $`\mathbb{F}_{49}`$ as pairs mod 7, list the curve's points by trying all 2,401 coordinate pairs, and add points by chord and tangent. The roads are independent: the 63-point count by enumeration against the count predicted from $`a_7`$; every commutator and every Frobenius sum checked pair by pair; and the affine group's commuting pairs counted directly against classes times members. Four failures of the hypotheses are printed.

### Python

```python
# Complete group varieties are commutative -- the check behind the card.  Nothing
# is imported.  The curve E: y^2 = x^3 - 2 is worked over F_49 = F_7[i], i^2 = -1.
# Rigidity says its commutators are all O and that a map fixing O, such as
# Frobenius, adds.  The affine group z -> az + b and two failures show the limits.
P = 7

def mul(u, v):                               # (a + b i)(c + d i), with i^2 = -1
    return ((u[0] * v[0] - u[1] * v[1]) % P, (u[0] * v[1] + u[1] * v[0]) % P)

def sub(u, v):
    return ((u[0] - v[0]) % P, (u[1] - v[1]) % P)

def inv(u):                                  # 1/(a + b i) = (a - b i)/(a^2 + b^2)
    n = (u[0] * u[0] + u[1] * u[1]) % P
    m = next(t for t in range(1, P) if n * t % P == 1)
    return (u[0] * m % P, -u[1] * m % P)

def power(u, k):                             # u multiplied in k times
    out = (1, 0)
    for _ in range(k):
        out = mul(out, u)
    return out

def on_curve(x, y):                          # y^2 = x^3 - 2
    return mul(y, y) == sub(mul(x, mul(x, x)), (2, 0))

O = None                                     # the point at infinity, the zero

def neg(q):
    return O if q is O else (q[0], sub((0, 0), q[1]))

def add(q, r):                               # chord and tangent
    if q is O:
        return r
    if r is O:
        return q
    (x1, y1), (x2, y2) = q, r
    if x1 == x2 and (y1 != y2 or y1 == (0, 0)):
        return O
    if x1 == x2:
        m = mul(mul((3, 0), mul(x1, x1)), inv(mul((2, 0), y1)))
    else:
        m = mul(sub(y2, y1), inv(sub(x2, x1)))
    x3 = sub(sub(mul(m, m), x1), x2)
    return (x3, sub(mul(m, sub(x1, x3)), y1))

def times(n, q):                             # n q by repeated addition, n >= 0
    out = O
    for _ in range(n):
        out = add(out, q)
    return out

def yn(claim):
    return "yes" if claim else "no"

def frob(q):                                 # raise both coordinates to the 7th power
    return O if q is O else (power(q[0], P), power(q[1], P))

F49 = [(a, b) for a in range(P) for b in range(P)]
E49 = [O] + [(x, y) for x in F49 for y in F49 if on_curve(x, y)]
E7 = [q for q in E49 if q is O or (q[0][1] == 0 and q[1][1] == 0)]
a7 = P + 1 - len(E7)
weil = P * P + 1 - (a7 * a7 - 2 * P)
comm = [add(add(add(q, r), neg(q)), neg(r)) for q in E49 for r in E49]
frob_adds = sum(frob(add(q, r)) == add(frob(q), frob(r)) for q in E49 for r in E49)
fixed = [q for q in E49 if frob(q) == q]
char_poly = all(add(add(frob(frob(q)), neg(times(a7, frob(q)))), times(P, q)) is O
                for q in E49)
T = ((3, 0), (5, 0))                         # the point (3, 5) mod 7
psi = lambda q: add(neg(q), T)               # a morphism E -> E with psi(O) = T
psi_adds = sum(psi(add(q, r)) == add(psi(q), psi(r)) for q in E7 for r in E7)
h_adds = sum(add(psi(add(q, r)), neg(T)) == add(add(psi(q), neg(T)), add(psi(r), neg(T)))
             for q in E7 for r in E7)
h_is_neg = all(add(psi(q), neg(T)) == neg(q) for q in E49)

def compose(f, g, p=P):                      # f after g: a1 (a2 z + b2) + b1
    return (f[0] * g[0] % p, (f[0] * g[1] + f[1]) % p)

def show(f):                                 # (a, b) written as the map a z + b
    return ("" if f[0] == 1 else str(f[0])) + "z" + (f" + {f[1]}" if f[1] else "")

def aff_inv(f, p=P):
    ai = next(t for t in range(1, p) if f[0] * t % p == 1)
    return (ai, -ai * f[1] % p)

def aff_stats(p):                            # commuting pairs, classes, commutators
    G = [(a, b) for a in range(1, p) for b in range(p)]
    commuting = sum(compose(f, g, p) == compose(g, f, p) for f in G for g in G)
    classes = len({frozenset(compose(compose(g, f, p), aff_inv(g, p), p) for g in G)
                   for f in G})
    image = {compose(compose(f, g, p), compose(aff_inv(f, p), aff_inv(g, p), p), p)
             for f in G for g in G}
    return len(G), commuting, classes, sorted(image)

n7, c7, k7, im7 = aff_stats(7)
n3, c3, k3, _ = aff_stats(3)
two_z, plus_one = (2, 0), (1, 1)
fibre0 = {x * 0 % P for x in range(P)}       # f(x, y) = x y on A^1 x A^1, y = 0
fibre1 = {x * 1 % P for x in range(P)}       # the same map at y = 1

print(f"E: y^2 = x^3 - 2.  points over F_7: {len(E7)}, so a_7 = {a7}")
print(f"points over F_49, by enumeration of 2401 pairs: {len(E49)}")
print(f"points over F_49, from a_7: 49 + 1 - (a_7^2 - 14) = {weil}")
print(f"commutator pairs over F_49: {len(comm)}, sent to O: {comm.count(O)}")
print(f"Frobenius fixes O: {yn(frob(O) is O)}; adds on {frob_adds} of {len(E49) ** 2} pairs")
print(f"points Frobenius fixes: {len(fixed)}, the points over F_7: {len(E7)}")
print(f"phi^2 - a_7 phi + 7 sends every point over F_49 to O: {yn(char_poly)}")
print(f"psi(Q) = -Q + (3, 5): psi(O) = ({psi(O)[0][0]}, {psi(O)[1][0]}); "
      f"adds on {psi_adds} of {len(E7) ** 2} pairs")
print(f"h = psi - psi(O) adds on {h_adds} of {len(E7) ** 2} pairs; h is Q -> -Q: {yn(h_is_neg)}")
print(f"affine group over F_7: {n7} maps, {n7 * n7} pairs, {c7} commute")
print(f"conjugacy classes {k7}; classes x maps = {k7 * n7}")
print(f"commutators of the affine group over F_7: {len(im7)} maps, {im7}")
print(f"z -> 2z after z -> z + 1: {compose(two_z, plus_one)}, i.e. {show(compose(two_z, plus_one))}")
print(f"z -> z + 1 after z -> 2z: {compose(plus_one, two_z)}, i.e. {show(compose(plus_one, two_z))}")
bracket = compose(compose(two_z, plus_one), compose(aff_inv(two_z), aff_inv(plus_one)))
print(f"commutator of 2z and z + 1: {bracket}, i.e. {show(bracket)}")
print(f"G_m x E over F_7: {P - 1} x {len(E7)} = {(P - 1) * len(E7)} points; "
      f"over F_49: {P * P - 1} x {len(E49)} = {(P * P - 1) * len(E49)}")
print(f"break 1, A^1 not complete: f = xy has fibre y = 0 of size {len(fibre0)}, "
      f"fibre y = 1 of size {len(fibre1)}")
print(f"break 2, not connected: the finite group z -> az + b over F_3 has {n3} points, "
      f"{c3} of {n3 * n3} pairs commute")
print(f"break 3, G_a not complete: x -> x^2 fixes 0, but (1 + 1)^2 = {(1 + 1) ** 2 % P}, "
      f"1^2 + 1^2 = {(1 ** 2 + 1 ** 2) % P}")
print(f"break 4, affine group over F_7: {n7 * n7 - c7} pairs do not commute")
assert len(E49) == weil == 63 and len(E7) == 7               # count two ways
assert comm.count(O) == len(comm)                            # rigidity: all commutators O
assert frob_adds == len(E49) ** 2 and len(fixed) == len(E7)  # Frobenius is additive
assert char_poly and psi_adds == 0 and h_adds == 49 and h_is_neg
assert c7 == k7 * n7 == 294 and c3 == k3 * n3 == 18           # Burnside count, two roads
assert im7 == [(1, b) for b in range(P)]                     # commutators: translations
assert compose(two_z, plus_one) == (2, 2) and compose(plus_one, two_z) == (2, 1) and bracket == (1, 1)  # by hand
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
E: y^2 = x^3 - 2.  points over F_7: 7, so a_7 = 1
points over F_49, by enumeration of 2401 pairs: 63
points over F_49, from a_7: 49 + 1 - (a_7^2 - 14) = 63
commutator pairs over F_49: 3969, sent to O: 3969
Frobenius fixes O: yes; adds on 3969 of 3969 pairs
points Frobenius fixes: 7, the points over F_7: 7
phi^2 - a_7 phi + 7 sends every point over F_49 to O: yes
psi(Q) = -Q + (3, 5): psi(O) = (3, 5); adds on 0 of 49 pairs
h = psi - psi(O) adds on 49 of 49 pairs; h is Q -> -Q: yes
affine group over F_7: 42 maps, 1764 pairs, 294 commute
conjugacy classes 7; classes x maps = 294
commutators of the affine group over F_7: 7 maps, [(1, 0), (1, 1), (1, 2), (1, 3), (1, 4), (1, 5), (1, 6)]
z -> 2z after z -> z + 1: (2, 2), i.e. 2z + 2
z -> z + 1 after z -> 2z: (2, 1), i.e. 2z + 1
commutator of 2z and z + 1: (1, 1), i.e. z + 1
G_m x E over F_7: 6 x 7 = 42 points; over F_49: 48 x 63 = 3024
break 1, A^1 not complete: f = xy has fibre y = 0 of size 1, fibre y = 1 of size 7
break 2, not connected: the finite group z -> az + b over F_3 has 6 points, 18 of 36 pairs commute
break 3, G_a not complete: x -> x^2 fixes 0, but (1 + 1)^2 = 4, 1^2 + 1^2 = 2
break 4, affine group over F_7: 1470 pairs do not commute
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Complete group varieties are commutative -- the same check as the Python, in
// Rust.  No crates.  The curve E: y^2 = x^3 - 2 is worked over F_49 = F_7[i].
// Rigidity says its commutators are all O and that a map fixing O, such as
// Frobenius, adds.  The affine group z -> az + b and two failures show the limits.
const P: i64 = 7;
type F = (i64, i64);                         // a + b i, with i^2 = -1
type Pt = Option<(F, F)>;                    // None is O, the point at infinity

fn md(a: i64, p: i64) -> i64 { a.rem_euclid(p) }
fn mul(u: F, v: F) -> F { (md(u.0 * v.0 - u.1 * v.1, P), md(u.0 * v.1 + u.1 * v.0, P)) }
fn sub(u: F, v: F) -> F { (md(u.0 - v.0, P), md(u.1 - v.1, P)) }
fn inv(u: F) -> F {                          // 1/(a + b i) = (a - b i)/(a^2 + b^2)
    let n = md(u.0 * u.0 + u.1 * u.1, P);
    let m = (1..P).find(|t| n * t % P == 1).unwrap();
    (md(u.0 * m, P), md(-u.1 * m, P))
}
fn power(u: F, k: i64) -> F {                // u multiplied in k times
    let mut out = (1, 0);
    for _ in 0..k { out = mul(out, u) }
    out
}
fn on_curve(x: F, y: F) -> bool { mul(y, y) == sub(mul(x, mul(x, x)), (2, 0)) }
fn neg(q: Pt) -> Pt { q.map(|(x, y)| (x, sub((0, 0), y))) }
fn add(q: Pt, r: Pt) -> Pt {                 // chord and tangent
    let ((x1, y1), (x2, y2)) = match (q, r) {
        (None, _) => return r,
        (_, None) => return q,
        (Some(a), Some(b)) => (a, b),
    };
    if x1 == x2 && (y1 != y2 || y1 == (0, 0)) { return None }
    let m = if x1 == x2 { mul(mul((3, 0), mul(x1, x1)), inv(mul((2, 0), y1))) }
            else { mul(sub(y2, y1), inv(sub(x2, x1))) };
    let x3 = sub(sub(mul(m, m), x1), x2);
    Some((x3, sub(mul(m, sub(x1, x3)), y1)))
}
fn times(n: i64, q: Pt) -> Pt {              // n q by repeated addition, n >= 0
    let mut out = None;
    for _ in 0..n { out = add(out, q) }
    out
}
fn frob(q: Pt) -> Pt { q.map(|(x, y)| (power(x, P), power(y, P))) }
fn yn(claim: bool) -> &'static str { if claim { "yes" } else { "no" } }

type A = (i64, i64);                         // z -> a z + b over F_p, as (a, b)
fn compose(f: A, g: A, p: i64) -> A { (f.0 * g.0 % p, (f.0 * g.1 + f.1) % p) }
fn show(f: A) -> String {                    // (a, b) written as the map a z + b
    format!("{}z{}", if f.0 == 1 { String::new() } else { f.0.to_string() }, if f.1 == 0 { String::new() } else { format!(" + {}", f.1) })
}
fn aff_inv(f: A, p: i64) -> A {
    let ai = (1..p).find(|t| f.0 * t % p == 1).unwrap();
    (ai, md(-ai * f.1, p))
}
fn aff_stats(p: i64) -> (usize, usize, usize, Vec<A>) {   // commuting pairs, classes, commutators
    let g: Vec<A> = (1..p).flat_map(|a| (0..p).map(move |b| (a, b))).collect();
    let mut commuting = 0;
    let mut classes: Vec<Vec<A>> = Vec::new();
    let mut image: Vec<A> = Vec::new();
    for &f in &g {
        let mut class: Vec<A> = g.iter().map(|&h| compose(compose(h, f, p), aff_inv(h, p), p)).collect();
        class.sort();
        class.dedup();
        if !classes.contains(&class) { classes.push(class) }
        for &h in &g {
            if compose(f, h, p) == compose(h, f, p) { commuting += 1 }
            let c = compose(compose(f, h, p), compose(aff_inv(f, p), aff_inv(h, p), p), p);
            if !image.contains(&c) { image.push(c) }
        }
    }
    image.sort();
    (g.len(), commuting, classes.len(), image)
}

fn main() {
    let f49: Vec<F> = (0..P).flat_map(|a| (0..P).map(move |b| (a, b))).collect();
    let mut e49: Vec<Pt> = vec![None];
    for &x in &f49 { for &y in &f49 { if on_curve(x, y) { e49.push(Some((x, y))) } } }
    let e7: Vec<Pt> = e49.iter().copied()
        .filter(|q| match q { None => true, Some((x, y)) => x.1 == 0 && y.1 == 0 }).collect();
    let (n49, n7e) = (e49.len() as i64, e7.len() as i64);
    let a7 = P + 1 - n7e;
    let weil = P * P + 1 - (a7 * a7 - 2 * P);
    let (mut comm_o, mut frob_adds) = (0, 0);
    for &q in &e49 { for &r in &e49 {
        if add(add(add(q, r), neg(q)), neg(r)).is_none() { comm_o += 1 }
        if frob(add(q, r)) == add(frob(q), frob(r)) { frob_adds += 1 }
    } }
    let fixed = e49.iter().filter(|&&q| frob(q) == q).count() as i64;
    let char_poly = e49.iter().all(|&q|
        add(add(frob(frob(q)), neg(times(a7, frob(q)))), times(P, q)).is_none());
    let t: Pt = Some(((3, 0), (5, 0)));      // the point (3, 5) mod 7
    let psi = |q: Pt| add(neg(q), t);        // a morphism E -> E with psi(O) = T
    let (mut psi_adds, mut h_adds) = (0, 0);
    for &q in &e7 { for &r in &e7 {
        if psi(add(q, r)) == add(psi(q), psi(r)) { psi_adds += 1 }
        if add(psi(add(q, r)), neg(t)) == add(add(psi(q), neg(t)), add(psi(r), neg(t))) { h_adds += 1 }
    } }
    let h_is_neg = e49.iter().all(|&q| add(psi(q), neg(t)) == neg(q));
    let (n7, c7, k7, im7) = aff_stats(7);
    let (n3, c3, k3, _) = aff_stats(3);
    let (two_z, plus_one): (A, A) = ((2, 0), (1, 1));
    let mut fibre0: Vec<i64> = (0..P).map(|x| x * 0 % P).collect();   // f(x, y) = x y, y = 0
    let mut fibre1: Vec<i64> = (0..P).map(|x| x * 1 % P).collect();   // the same map at y = 1
    fibre0.dedup();
    fibre1.dedup();
    let pso = psi(None).unwrap();

    println!("E: y^2 = x^3 - 2.  points over F_7: {}, so a_7 = {}", n7e, a7);
    println!("points over F_49, by enumeration of 2401 pairs: {}", n49);
    println!("points over F_49, from a_7: 49 + 1 - (a_7^2 - 14) = {}", weil);
    println!("commutator pairs over F_49: {}, sent to O: {}", n49 * n49, comm_o);
    println!("Frobenius fixes O: {}; adds on {} of {} pairs", yn(frob(None).is_none()), frob_adds, n49 * n49);
    println!("points Frobenius fixes: {}, the points over F_7: {}", fixed, n7e);
    println!("phi^2 - a_7 phi + 7 sends every point over F_49 to O: {}", yn(char_poly));
    println!("psi(Q) = -Q + (3, 5): psi(O) = ({}, {}); adds on {} of {} pairs", (pso.0).0, (pso.1).0, psi_adds, n7e * n7e);
    println!("h = psi - psi(O) adds on {} of {} pairs; h is Q -> -Q: {}", h_adds, n7e * n7e, yn(h_is_neg));
    println!("affine group over F_7: {} maps, {} pairs, {} commute", n7, n7 * n7, c7);
    println!("conjugacy classes {}; classes x maps = {}", k7, k7 * n7);
    println!("commutators of the affine group over F_7: {} maps, {:?}", im7.len(), im7);
    println!("z -> 2z after z -> z + 1: {:?}, i.e. {}", compose(two_z, plus_one, P), show(compose(two_z, plus_one, P)));
    println!("z -> z + 1 after z -> 2z: {:?}, i.e. {}", compose(plus_one, two_z, P), show(compose(plus_one, two_z, P)));
    let bracket = compose(compose(two_z, plus_one, P), compose(aff_inv(two_z, P), aff_inv(plus_one, P), P), P);
    println!("commutator of 2z and z + 1: {:?}, i.e. {}", bracket, show(bracket));
    println!("G_m x E over F_7: {} x {} = {} points; over F_49: {} x {} = {}",
             P - 1, n7e, (P - 1) * n7e, P * P - 1, n49, (P * P - 1) * n49);
    println!("break 1, A^1 not complete: f = xy has fibre y = 0 of size {}, fibre y = 1 of size {}",
             fibre0.len(), fibre1.len());
    println!("break 2, not connected: the finite group z -> az + b over F_3 has {} points, {} of {} pairs commute",
             n3, c3, n3 * n3);
    println!("break 3, G_a not complete: x -> x^2 fixes 0, but (1 + 1)^2 = {}, 1^2 + 1^2 = {}",
             (1 + 1) * (1 + 1) % P, (1 * 1 + 1 * 1) % P);
    println!("break 4, affine group over F_7: {} pairs do not commute", n7 * n7 - c7);
    assert!(n49 == weil && weil == 63 && n7e == 7);                  // count two ways
    assert!(comm_o == n49 * n49);                                    // rigidity: all commutators O
    assert!(frob_adds == n49 * n49 && fixed == n7e);                 // Frobenius is additive
    assert!(char_poly && psi_adds == 0 && h_adds == 49 && h_is_neg);
    assert!(c7 == k7 * n7 && c7 == 294 && c3 == k3 * n3 && c3 == 18); // Burnside count, two roads
    assert!(im7 == (0..P).map(|b| (1, b)).collect::<Vec<A>>());      // commutators: translations
    assert!(compose(two_z, plus_one, P) == (2, 2) && compose(plus_one, two_z, P) == (2, 1) && bracket == (1, 1));   // by hand
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
E: y^2 = x^3 - 2.  points over F_7: 7, so a_7 = 1
points over F_49, by enumeration of 2401 pairs: 63
points over F_49, from a_7: 49 + 1 - (a_7^2 - 14) = 63
commutator pairs over F_49: 3969, sent to O: 3969
Frobenius fixes O: yes; adds on 3969 of 3969 pairs
points Frobenius fixes: 7, the points over F_7: 7
phi^2 - a_7 phi + 7 sends every point over F_49 to O: yes
psi(Q) = -Q + (3, 5): psi(O) = (3, 5); adds on 0 of 49 pairs
h = psi - psi(O) adds on 49 of 49 pairs; h is Q -> -Q: yes
affine group over F_7: 42 maps, 1764 pairs, 294 commute
conjugacy classes 7; classes x maps = 294
commutators of the affine group over F_7: 7 maps, [(1, 0), (1, 1), (1, 2), (1, 3), (1, 4), (1, 5), (1, 6)]
z -> 2z after z -> z + 1: (2, 2), i.e. 2z + 2
z -> z + 1 after z -> 2z: (2, 1), i.e. 2z + 1
commutator of 2z and z + 1: (1, 1), i.e. z + 1
G_m x E over F_7: 6 x 7 = 42 points; over F_49: 48 x 63 = 3024
break 1, A^1 not complete: f = xy has fibre y = 0 of size 1, fibre y = 1 of size 7
break 2, not connected: the finite group z -> az + b over F_3 has 6 points, 18 of 36 pairs commute
break 3, G_a not complete: x -> x^2 fixes 0, but (1 + 1)^2 = 4, 1^2 + 1^2 = 2
break 4, affine group over F_7: 1470 pairs do not commute
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves Steps 4 and 5 for every field k, using rigidity on $`A \times A`$, and checks the mod 7 and mod 3 numbers.

- Take a complete connected group variety A over any field k. Then $`xy = yx`$ for all x and y in A.
- Take abelian varieties A and B over k, and any morphism $`\alpha: A \to B`$. Then $`\alpha(x) = h(x) + \alpha(0)`$ for some homomorphism h.
- Mod 7, the curve $`y^2 = x^3 - 2`$ has 6 points besides O, at x = 3, 5 and 6.
- Mod 7, doubling after adding 1 gives $`2z + 2`$, never $`2z + 1`$, for every z.
- Of the 1,764 ordered pairs of affine maps $`z \mapsto az + b`$ mod 7, exactly 294 commute.
- Of the 36 ordered pairs of the 6 affine maps mod 3, exactly 18 commute.
- $`(1 + 1)^2 = 4`$, while $`1^2 + 1^2 = 2`$, so $`x \mapsto x^2`$ does not respect +.

The counts over $`\mathbb{F}_{49}`$, Frobenius, ψ and $`\mathbb{G}_m \times E`$ are left to the Python and Rust checks; Chevalley's theorem stays stated, not proved.

```lean
-- Complete group varieties are commutative: a complete connected group variety over a field is commutative, and every morphism between two of them is a homomorphism followed by a translation.
import Mathlib.AlgebraicGeometry.Group.Abelian
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.Data.ZMod.Basic

open CategoryTheory Limits MonoidalCategory CartesianMonoidalCategory MonObj AlgebraicGeometry

universe u

theorem subsingleton_image_of_finite_of_isPreconnected {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [JacobsonSpace Y] {f : X → Y} {S : Set X} (hS : IsClosed S)
    (hS' : IsPreconnected S) (hf₁ : Continuous f) (hf₂ : IsClosedMap f)
    (hfS : (f '' S).Finite) : (f '' S).Subsingleton := by
  have hT : IsClosed (f '' S) := hf₂ _ hS
  have H₁ : (f '' S ∩ closedPoints Y).Finite := hfS.subset Set.inter_subset_left
  have H₂ : IsClosed (f '' S ∩ closedPoints Y) := by
    rw [← (f '' S ∩ closedPoints Y).biUnion_of_singleton]
    exact H₁.isClosed_biUnion fun x hx ↦ hx.2
  have H₃ : f '' S ⊆ closedPoints Y := by
    have := JacobsonSpace.closure_inter_closedPoints_eq_closure hT.isLocallyClosed
    rw [H₂.closure_eq, hT.closure_eq] at this
    rw [← this]; exact Set.inter_subset_right
  have hD : IsDiscrete (f '' S) := hfS.isDiscrete_of_subset_closedPoints H₃
  have hC : IsPreconnected (f '' S) := hS'.image _ hf₁.continuousOn
  have : DiscreteTopology (f '' S) := hD.to_subtype
  have : PreconnectedSpace (f '' S) := isPreconnected_iff_preconnectedSpace.mp hC
  intro a ha b hb
  have := (isPreconnected_univ (α := f '' S)).subsingleton (Set.mem_univ ⟨a, ha⟩)
    (Set.mem_univ ⟨b, hb⟩)
  exact congr($(this).1)

#print axioms subsingleton_image_of_finite_of_isPreconnected

theorem connectedSpace_pullback_of_section {K L : Type u} [Field K] [Field L]
    {X : Scheme.{u}} (p : X ⟶ Spec (.of K)) (s : Spec (.of K) ⟶ X) (hs : s ≫ p = 𝟙 _)
    [ConnectedSpace X] (g : Spec (.of L) ⟶ Spec (.of K)) [UniversallyClosed g] :
    ConnectedSpace ↥(pullback p g) := by
  have hsub : (pullback.fst p g ⁻¹' Set.range s).Subsingleton := by
    have := Scheme.Pullback.range_map (𝟙 _) g p g s (𝟙 _) (𝟙 _) (by simp [hs]) (by simp)
    simp only [Scheme.Hom.id_base, TopCat.coe_id, Set.range_id, Set.preimage_univ,
      Set.inter_univ] at this
    rw [← this]
    have : Subsingleton ↥(pullback (𝟙 (Spec (.of K))) g) :=
      (asIso (pullback.snd (𝟙 (Spec (.of K))) g)).hom.homeomorph.toEquiv.subsingleton
    exact Set.subsingleton_range _
  have : Nonempty X := ⟨s (IsLocalRing.closedPoint K)⟩
  rw [connectedSpace_iff_clopen]
  refine ⟨inferInstance, fun U hU ↦ ?_⟩
  by_contra hne
  push Not at hne
  obtain ⟨h₁, h₂⟩ := hne
  have key : ∀ V : Set ↥(pullback p g), IsClopen V → V.Nonempty →
      ∃ v ∈ V, pullback.fst p g v ∈ Set.range s := by
    intro V hV hVne
    have hc : IsClopen (pullback.fst p g '' V) :=
      ⟨(pullback.fst p g).isClosedMap _ hV.1, (pullback.fst p g).isOpenMap _ hV.2⟩
    have := (isClopen_iff.mp hc).resolve_left (by simpa [← Set.nonempty_iff_ne_empty] using hVne)
    obtain ⟨v, hv, hv'⟩ : s (IsLocalRing.closedPoint K) ∈ pullback.fst p g '' V := by
      rw [this]; trivial
    exact ⟨v, hv, _, hv'.symm⟩
  obtain ⟨a, ha, ha'⟩ := key U hU h₁
  obtain ⟨b, hb, hb'⟩ := key Uᶜ hU.compl (by
    rw [Set.nonempty_compl]; exact h₂)
  exact hb (hsub ha' hb' ▸ ha)

#print axioms connectedSpace_pullback_of_section

set_option backward.isDefEq.respectTransparency false in
theorem rigidity_of_isAlgClosed {K : Type u} [Field K] [IsAlgClosed K]
    (G B : Over (Spec (.of K))) [GrpObj G] [GrpObj B] [IsProper G.hom] [IsProper B.hom]
    [ConnectedSpace G.left] [IsReduced (G ⊗ G).left] (φ : G ⊗ G ⟶ B)
    (h₁ : lift (toUnit G ≫ η[G]) (𝟙 G) ≫ φ = toUnit G ≫ η[B])
    (h₂ : lift (𝟙 G) (toUnit G ≫ η[G]) ≫ φ = toUnit G ≫ η[B]) :
    φ = toUnit _ ≫ η[B] := by
  let S := Spec (.of K)
  let point : S := IsLocalRing.closedPoint K
  have hpoint : IsClosed {point} := isClosed_discrete _
  have : Nonempty G.left := ⟨η[G].left point⟩
  have : IsProper (G ⊗ G).hom := by dsimp; infer_instance
  have : JacobsonSpace (G ⊗ G).left := LocallyOfFiniteType.jacobsonSpace (Y := Spec _) (G ⊗ G).hom
  have : IsProper (G ⊗ B).hom := by dsimp; infer_instance
  have : JacobsonSpace (G ⊗ B).left := LocallyOfFiniteType.jacobsonSpace (Y := Spec _) (G ⊗ B).hom
  have : JacobsonSpace G.left := LocallyOfFiniteType.jacobsonSpace (Y := Spec _) G.hom
  have : Surjective G.hom := ⟨Function.surjective_to_subsingleton (α := G.left) (β := Spec _) _⟩
  have : IsProper (fst G G).left := by dsimp; infer_instance
  have : UniversallyOpen (fst G G).left := by dsimp; infer_instance
  have : IsProper (fst G B).left := by dsimp; infer_instance
  have : IsProper (fst (G ⊗ B) (G ⊗ B)).left := by dsimp; infer_instance
  have : Surjective (fst G G).left := by dsimp; infer_instance
  have : IsProper (φ.left ≫ B.hom) := by rw [Over.w]; infer_instance
  let γ : G ⊗ G ⟶ G ⊗ B := lift (fst _ _) φ
  let σ : G ⟶ G ⊗ B := lift (𝟙 G) (toUnit G ≫ η[B])
  let ε : G ⊗ G ⟶ G ⊗ B := fst G G ≫ σ
  have : IsProper (γ.left ≫ (fst G B).left) := by simpa [γ]
  have : IsProper γ.left := .of_comp _ (fst G B).left
  have : IsClosedImmersion (σ.left ≫ (fst G B).left) := by
    rw [← Over.comp_left]; simp only [σ, lift_fst, Over.id_left]; infer_instance
  have : IsClosedImmersion σ.left := .of_comp _ (g := (fst G B).left)
  -- Points `y` with `fst y = x` closed satisfy `γ y = ε y` near any good closed `x`.
  have hloc : ∀ x : G.left, IsClosed {x} →
      (∀ y : (G ⊗ G).left, IsClosed {y} → (fst G G).left y = x → γ.left y = ε.left y) →
      ∃ U : G.left.Opens, x ∈ U ∧
        ∀ y : (G ⊗ G).left, IsClosed {y} → (fst G G).left y ∈ U → γ.left y = ε.left y := by
    intro x hx hgood
    have hpx : IsClosed {σ.left x} := by simpa using σ.left.isClosedMap _ hx
    have H : γ.left '' ((fst G G).left ⁻¹' {x}) ⊆ {σ.left x} := by
      rw [Set.image_subset_iff, ← Set.sdiff_eq_empty, ← Set.not_nonempty_iff_eq_empty]
      intro H
      obtain ⟨c₀, ⟨hc₁, hc₂⟩, hc₃⟩ := nonempty_inter_closedPoints H <| by
        rw [Set.sdiff_eq_compl_inter]
        refine (IsOpen.isLocallyClosed ?_).inter (IsClosed.isLocallyClosed ?_)
        · exact (hpx.preimage γ.left.continuous).isOpen_compl
        · exact hx.preimage (fst G G).left.continuous
      apply hc₂
      simp only [Set.mem_preimage, Set.mem_singleton_iff] at hc₁ ⊢
      rw [hgood c₀ hc₃ hc₁, ← hc₁]
      simp [ε, ← Scheme.Hom.comp_apply, -Scheme.Hom.comp_base]
    obtain ⟨U, hxU, H⟩ := exists_finite_imageι_comp_morphismRestrict_of_finite_image_preimage
      γ.left (fst G B).left x (by
        dsimp [-Scheme.Hom.comp_base, γ]
        simp only [pullback.lift_fst]
        exact (Set.finite_singleton _).subset H)
    have H (x : U) : ((pullback.fst G.hom B.hom) ⁻¹' {x.1} ∩ Set.range ⇑γ.left).Finite := by
      refine ((((γ.left.imageι ≫ (fst G B).left) ∣_ U).finite_preimage_singleton x).image
        (Scheme.Opens.ι _ ≫ γ.left.imageι)).subset ?_
      have : U.ι ⁻¹' {x.1} = {x} := by ext; simp
      rw [← this, ← Set.preimage_comp, ← TopCat.coe_comp, ← Scheme.Hom.comp_base,
        morphismRestrict_ι, ← Category.assoc, Scheme.Hom.comp_base (_ ≫ _) (fst G B).left,
        TopCat.coe_comp, Set.preimage_comp, Set.image_preimage_eq_inter_range]
      simp only [Scheme.Hom.comp_base, TopCat.coe_comp, Set.range_comp, Scheme.Opens.range_ι]
      dsimp
      rw [Set.image_preimage_eq_inter_range, Scheme.IdealSheafData.range_subschemeι,
        Scheme.Hom.support_ker, ← Set.inter_assoc, ← Set.preimage_inter,
        Set.singleton_inter_of_mem x.2, IsClosed.closure_eq
        (by exact γ.left.isClosedMap.isClosed_range)]
    refine ⟨U, hxU, fun y hy hyU ↦ ?_⟩
    have hx : IsClosed {(fst G G).left y} := by simpa using (fst G G).left.isClosedMap _ hy
    let x : 𝟙_ _ ⟶ G := Over.homMk (pointOfClosedPoint G.hom _ hx) (by simp)
    let α : G ⊗ G ⟶ G ⊗ G := (toUnit _ ≫ x) ⊗ₘ 𝟙 _
    let α' : G ⟶ G ⊗ G := lift (toUnit _ ≫ x) (𝟙 _)
    have hα : α = snd G G ≫ α' := by ext1 <;> simp [α, α']
    have hα' : α' = lift (𝟙 G) (𝟙 G) ≫ α := by ext1 <;> simp [α, α']
    have hrange : Set.range α.left = Set.range α'.left := by
      apply subset_antisymm
      · rw [hα, Over.comp_left, Scheme.Hom.comp_base, TopCat.coe_comp]
        exact Set.range_comp_subset_range _ _
      · rw [hα', Over.comp_left, Scheme.Hom.comp_base, TopCat.coe_comp]
        exact Set.range_comp_subset_range _ _
    have hS : (fst G G).left ⁻¹' {(fst G G).left y} = Set.range α.left := by
      rw [Over.tensorHom_left]
      simp [Set.range_comp, Scheme.Pullback.range_map, x]
    refine subsingleton_image_of_finite_of_isPreconnected
      (hx.preimage (fst G G).left.continuous) ?_ γ.left.continuous
      γ.left.isClosedMap ((H ⟨_, hyU⟩).subset (Set.image_subset_iff.mpr fun _ ↦ by
        simp [← Scheme.Hom.comp_apply, -Scheme.Hom.comp_base, γ])) ?_ ?_
    · rw [hS, hrange]; exact isPreconnected_range α'.left.continuous
    · exact ⟨y, by simp, rfl⟩
    · refine ⟨(fst G G ≫ lift (𝟙 G) (toUnit G ≫ η[G])).left y, ?_, ?_⟩
      · simp [← Scheme.Hom.comp_apply, -Scheme.Hom.comp_base]
      · have hEq : (fst G G ≫ lift (𝟙 G) (toUnit G ≫ η[G])) ≫ γ = ε := by
          ext1
          · simp [γ, ε, σ]
          · simp only [γ, ε, σ, Category.assoc, lift_snd, h₂]
        rw [← Scheme.Hom.comp_apply, ← Over.comp_left, hEq]
  -- The good locus `A` is open.
  let A : Set G.left := {x | ∃ U : G.left.Opens, x ∈ U ∧
    ∀ y : (G ⊗ G).left, IsClosed {y} → (fst G G).left y ∈ U → γ.left y = ε.left y}
  have hAopen : IsOpen A := by
    rw [isOpen_iff_forall_mem_open]
    rintro x ⟨U, hxU, hU⟩
    exact ⟨U, fun z hz ↦ ⟨U, hz, hU⟩, U.2, hxU⟩
  -- Closed points over the identity are good.
  have hgood_e : ∀ y : (G ⊗ G).left, IsClosed {y} → (fst G G).left y = η[G].left point →
      γ.left y = ε.left y := by
    intro y hy hye
    obtain ⟨⟨c, hc⟩, e⟩ := (pointEquivClosedPoint (G ⊗ G).hom).surjective ⟨y, hy⟩
    obtain rfl : c point = y := congr(($e).1)
    let c' : 𝟙_ (Over S) ⟶ G := Over.homMk c hc ≫ snd G G
    let fc : 𝟙_ (Over S) ⟶ 𝟙_ (Over S) ⊗ G := lift (𝟙 _) c'
    have : c ≫ pullback.fst G.hom G.hom = η[G].left :=
      ext_of_apply_closedPoint_eq G.hom (by simpa) (by simp) (by simpa)
    have H₁ : c = fc.left ≫ (η[G] ▷ G).left := by dsimp; ext <;> simp [fc, c', S, this]
    have H₃ : fc ≫ η[G] ▷ G = c' ≫ lift (toUnit G ≫ η[G]) (𝟙 G) := by
      ext1 <;> simp [fc, c', S]
    have H₂ : fc ≫ η[G] ▷ G ≫ γ = lift η[G] η[B] := by
      rw [reassoc_of% H₃]
      ext1
      · simp [γ, S]
      · simp only [γ, lift_snd, Category.assoc, h₁]
        simp [S]
    have H₄ : fc ≫ η[G] ▷ G ≫ ε = lift η[G] η[B] := by
      rw [reassoc_of% H₃]
      ext1
      · simp [ε, σ, S]
      · simp [ε, σ, S]
    have e1 := congr(($H₂).left point)
    have e2 := congr(($H₄).left point)
    rw [H₁]
    simp only [Over.comp_left, Scheme.Hom.comp_apply] at e1 e2 ⊢
    exact e1.trans e2.symm
  have heA : η[G].left point ∈ A := by
    have hx : IsClosed {η[G].left point} := by simpa using η[G].left.isClosedMap _ hpoint
    obtain ⟨U, hU, H⟩ := hloc _ hx hgood_e
    exact ⟨U, hU, H⟩
  -- The bad locus `W` is open.
  let Δ : G ⊗ B ⟶ (G ⊗ B) ⊗ (G ⊗ B) := lift (𝟙 _) (𝟙 _)
  have : IsClosedImmersion (Δ.left ≫ (fst (G ⊗ B) (G ⊗ B)).left) := by
    rw [← Over.comp_left]; simp only [Δ, lift_fst, Over.id_left]; infer_instance
  have : IsClosedImmersion Δ.left := .of_comp _ (g := (fst (G ⊗ B) (G ⊗ B)).left)
  let W : Set (G ⊗ G).left := (lift γ ε).left ⁻¹' (Set.range Δ.left)ᶜ
  have hWopen : IsOpen W :=
    (Δ.left.isClosedEmbedding.isClosed_range.isOpen_compl).preimage (lift γ ε).left.continuous
  have hW₁ : ∀ y, γ.left y ≠ ε.left y → y ∈ W := by
    rintro y hne ⟨w, hw⟩
    apply hne
    have e₁ := congr((fst (G ⊗ B) (G ⊗ B)).left $hw)
    have e₂ := congr((snd (G ⊗ B) (G ⊗ B)).left $hw)
    simp only [← Scheme.Hom.comp_apply, ← Over.comp_left, Δ, lift_fst, lift_snd,
      Over.id_left] at e₁ e₂
    exact e₂.symm.trans e₁ |>.symm
  have hW₂ : ∀ y, IsClosed {y} → γ.left y = ε.left y → y ∉ W := by
    intro y hy hyy hyW
    obtain ⟨⟨c, hc⟩, e⟩ := (pointEquivClosedPoint (G ⊗ G).hom).surjective ⟨y, hy⟩
    obtain rfl : c point = y := congr(($e).1)
    let c' : 𝟙_ (Over S) ⟶ G ⊗ G := Over.homMk c hc
    have hcc : c' ≫ γ = c' ≫ ε := by
      apply Over.OverMorphism.ext
      refine ext_of_apply_closedPoint_eq (G ⊗ B).hom ?_ ?_ ?_
      · exact Over.w (c' ≫ γ)
      · exact Over.w (c' ≫ ε)
      · simp only [c', Over.comp_left, Over.homMk_left, Scheme.Hom.comp_apply]
        exact hyy
    apply hyW
    refine ⟨γ.left (c point), ?_⟩
    have : c' ≫ lift γ ε = c' ≫ γ ≫ Δ := by
      ext1
      · simp only [Category.assoc, lift_fst, Δ, Category.comp_id]
      · simp only [Category.assoc, lift_snd, Δ, Category.comp_id, hcc]
    have := congr(($this).left point)
    simp only [c', Over.comp_left, Over.homMk_left, Scheme.Hom.comp_apply] at this
    exact this.symm
  let V : Set G.left := (fst G G).left '' W
  have hVopen : IsOpen V := (fst G G).left.isOpenMap _ hWopen
  have hAV₁ : A ∩ V = ∅ := by
    by_contra hne
    obtain ⟨x, ⟨hxA, hxV⟩, hx⟩ := nonempty_inter_closedPoints
      (Set.nonempty_iff_ne_empty.mpr hne) (hAopen.inter hVopen).isLocallyClosed
    obtain ⟨w, hwW, rfl⟩ := hxV
    obtain ⟨y, ⟨hyW, hy₁⟩, hy⟩ := nonempty_inter_closedPoints (Z := W ∩ (fst G G).left ⁻¹' {(fst G G).left w})
      ⟨w, hwW, rfl⟩ (hWopen.isLocallyClosed.inter
        (hx.preimage (fst G G).left.continuous).isLocallyClosed)
    obtain ⟨U, hU, HU⟩ := hxA
    have hy₁' : (fst G G).left y = (fst G G).left w := hy₁
    exact hW₂ y hy (HU y hy (by rw [hy₁']; exact hU)) hyW
  have hAV₂ : A ∪ V = Set.univ := by
    by_contra hne
    have hc : IsClosed (A ∪ V)ᶜ := (hAopen.union hVopen).isClosed_compl
    obtain ⟨x, hxc, hx⟩ := nonempty_inter_closedPoints
      (by rwa [Set.nonempty_compl]) hc.isLocallyClosed
    simp only [Set.mem_compl_iff, Set.mem_union, not_or] at hxc
    apply hxc.1
    by_cases hg : ∀ y : (G ⊗ G).left, IsClosed {y} → (fst G G).left y = x → γ.left y = ε.left y
    · obtain ⟨U, hU, H⟩ := hloc x hx hg
      exact ⟨U, hU, H⟩
    · push Not at hg
      obtain ⟨y, -, hy, hne⟩ := hg
      exact absurd ⟨y, hW₁ y hne, hy⟩ hxc.2
  have hAclosed : IsClosed A := by
    have : A = Vᶜ := by
      ext x
      constructor
      · intro hx hxV
        exact (Set.ext_iff.mp hAV₁ x).mp ⟨hx, hxV⟩
      · intro hx
        have := (Set.ext_iff.mp hAV₂ x).mpr trivial
        exact this.resolve_right hx
    rw [this]; exact hVopen.isClosed_compl
  have hAuniv : A = Set.univ :=
    (isClopen_iff.mp ⟨hAclosed, hAopen⟩).resolve_left (Set.nonempty_iff_ne_empty.mp ⟨_, heA⟩)
  ext1
  refine ext_of_apply_eq B.hom (S := Set.univ) isOpen_univ.isLocallyClosed dense_univ ?_ ?_
  · intro y _ hy
    obtain ⟨U, hU, HU⟩ : (fst G G).left y ∈ A := by rw [hAuniv]; trivial
    have := HU y hy hU
    convert congr((snd G B).left $this) using 1
    · simp [γ, ← Scheme.Hom.comp_apply]
    · simp [ε, σ, ← Scheme.Hom.comp_apply, -Scheme.Hom.comp_base]
  · simp

#print axioms rigidity_of_isAlgClosed

theorem hom_key_of_isAlgClosed {K : Type u} [Field K] [IsAlgClosed K]
    (A B : Over (Spec (.of K))) [GrpObj A] [GrpObj B] [IsProper A.hom] [IsProper B.hom]
    [ConnectedSpace A.left] [IsReduced (A ⊗ A).left] (α : A ⟶ B) :
    (fst A A * snd A A) ≫ (α * ((1 : A ⟶ A) ≫ α)⁻¹) *
      (snd A A ≫ (α * ((1 : A ⟶ A) ≫ α)⁻¹))⁻¹ *
      (fst A A ≫ (α * ((1 : A ⟶ A) ≫ α)⁻¹))⁻¹ = 1 := by
  rw [Hom.one_def (X := A ⊗ A)]
  refine rigidity_of_isAlgClosed A B _ ?_ ?_
  · simp only [comp_mul, comp_mul_assoc, GrpObj.comp_inv, lift_fst, lift_snd, lift_fst_assoc, lift_snd_assoc, ← Hom.one_def,
      Category.id_comp, _root_.one_mul, comp_one_assoc]
    group
  · simp only [comp_mul, comp_mul_assoc, GrpObj.comp_inv, lift_fst, lift_snd, lift_fst_assoc, lift_snd_assoc, ← Hom.one_def,
      Category.id_comp, _root_.mul_one, comp_one_assoc]
    group

#print axioms hom_key_of_isAlgClosed

theorem comm_of_isAlgClosed {K : Type u} [Field K] [IsAlgClosed K]
    (G : Over (Spec (.of K))) [GrpObj G] [IsProper G.hom]
    [ConnectedSpace G.left] [IsReduced (G ⊗ G).left] :
    GrpObj.commutator G = toUnit _ ≫ η[G] := by
  refine rigidity_of_isAlgClosed G G _ ?_ ?_
  · rw [GrpObj.lift_commutator_eq_mul_mul_inv_inv, ← Hom.one_def]
    simp
  · rw [GrpObj.lift_commutator_eq_mul_mul_inv_inv, ← Hom.one_def]
    simp

#print axioms comm_of_isAlgClosed

theorem connectedSpace_baseChange {K : Type u} [Field K] (G : Over (Spec (.of K))) [GrpObj G]
    [ConnectedSpace G.left] :
    ConnectedSpace ((Over.pullback (Spec.map (CommRingCat.ofHom
      (algebraMap K (AlgebraicClosure K))))).obj G).left := by
  have : IsIntegralHom (Spec.map (CommRingCat.ofHom (algebraMap K (AlgebraicClosure K)))) := by
    rw [IsIntegralHom.SpecMap_iff]
    exact fun x ↦ Algebra.IsIntegral.isIntegral x
  exact connectedSpace_pullback_of_section G.hom η[G].left (Over.w η[G]) _

#print axioms connectedSpace_baseChange

/-- A complete connected group variety over a field k is commutative: if G is a group variety
over k (a geometrically reduced group scheme over k) that is complete (proper over k) and
connected, then xy = yx for all x and y in G. -/
theorem complete_connected_group_variety_is_commutative {K : Type u} [Field K]
    (G : Over (Spec (.of K))) [GrpObj G] [IsProper G.hom] [ConnectedSpace G.left]
    [GeometricallyReduced G.hom] :
    IsCommMonObj G := by
  let f := Spec.map (CommRingCat.ofHom <| algebraMap K (AlgebraicClosure K))
  let G' := (Over.pullback f).obj G
  have : IsProper G'.hom := by dsimp [G']; infer_instance
  have : ConnectedSpace G'.left := connectedSpace_baseChange G
  have : IsReduced (G' ⊗ G').left := by dsimp [G']; infer_instance
  let : GrpObj G' := Functor.grpObjObj
  have := comm_of_isAlgClosed G'
  rw [isCommMonObj_iff_commutator_eq_toUnit_η]
  apply (Over.pullback f).map_injective
  rw [← cancel_epi (Functor.Monoidal.μIso (Over.pullback f) G G).hom]
  dsimp [GrpObj.commutator] at this ⊢
  simpa only [Functor.map_mul, one_eq_one, comp_one, Functor.map_one, Functor.map_inv',
    comp_mul, GrpObj.comp_inv, Functor.Monoidal.μ_fst, Functor.Monoidal.μ_snd]

/-- Every morphism α : A → B between abelian varieties (complete connected group varieties over a
field k) is a homomorphism h followed by the translation by α(0): α(x) = h(x) + α(0). -/
theorem morphism_of_abelian_varieties_is_homomorphism_plus_translation {K : Type u} [Field K]
    (A B : Over (Spec (.of K))) [GrpObj A] [GrpObj B]
    [IsProper A.hom] [ConnectedSpace A.left] [GeometricallyReduced A.hom]
    [IsProper B.hom] [ConnectedSpace B.left] [GeometricallyReduced B.hom] (α : A ⟶ B) :
    ∃ h : A ⟶ B, IsMonHom h ∧ α = h * (toUnit A ≫ η[A] ≫ α) := by
  refine ⟨α * (toUnit A ≫ η[A] ≫ α)⁻¹, ?_, (inv_mul_cancel_right _ _).symm⟩
  have hc : toUnit A ≫ η[A] ≫ α = (1 : A ⟶ A) ≫ α := by rw [Hom.one_def, Category.assoc]
  rw [hc]
  have key : (fst A A * snd A A) ≫ (α * ((1 : A ⟶ A) ≫ α)⁻¹) *
      (snd A A ≫ (α * ((1 : A ⟶ A) ≫ α)⁻¹))⁻¹ *
      (fst A A ≫ (α * ((1 : A ⟶ A) ≫ α)⁻¹))⁻¹ = 1 := by
    let f := Spec.map (CommRingCat.ofHom <| algebraMap K (AlgebraicClosure K))
    let A' := (Over.pullback f).obj A
    let B' := (Over.pullback f).obj B
    have : IsProper A'.hom := by dsimp [A']; infer_instance
    have : IsProper B'.hom := by dsimp [B']; infer_instance
    have : ConnectedSpace A'.left := connectedSpace_baseChange A
    have : IsReduced (A' ⊗ A').left := by dsimp [A']; infer_instance
    let : GrpObj A' := Functor.grpObjObj
    let : GrpObj B' := Functor.grpObjObj
    have := hom_key_of_isAlgClosed A' B' ((Over.pullback f).map α)
    apply (Over.pullback f).map_injective
    rw [← cancel_epi (Functor.Monoidal.μIso (Over.pullback f) A A).hom]
    simpa only [Functor.map_mul, one_eq_one, comp_one, comp_one_assoc, Functor.map_one,
      Functor.map_inv', Functor.map_comp, comp_mul, comp_mul_assoc, GrpObj.comp_inv,
      Functor.Monoidal.μ_fst, Functor.Monoidal.μ_snd, Functor.Monoidal.μ_fst_assoc,
      Functor.Monoidal.μ_snd_assoc, Functor.Monoidal.μIso_hom] using this
  set h := α * ((1 : A ⟶ A) ≫ α)⁻¹
  have key' : (fst A A * snd A A) ≫ h = fst A A ≫ h * snd A A ≫ h := by
    rw [mul_inv_eq_one, mul_inv_eq_iff_eq_mul] at key; exact key
  refine ⟨?_, ?_⟩
  · simp only [h, comp_mul, GrpObj.comp_inv, comp_one_assoc, ← one_eq_one]
    rw [one_eq_one, Hom.one_def, toUnit_unique (toUnit _) (𝟙 _), Category.id_comp,
      mul_inv_cancel, ← one_eq_one]
  · rw [MonObj.mul_eq_mul A, key', Hom.mul_def]
    congr 1

-- The curve y^2 = x^3 - 2 has 6 affine points over F_7 (x = 3, 5, 6, two y each), so 7 with O.
example : ((Finset.univ : Finset (ZMod 7 × ZMod 7)).filter
    (fun p => p.2 ^ 2 = p.1 ^ 3 - 2)).card = 6 := by decide

-- The affine maps z ↦ az + b of the line: 2z after z + 1 is 2z + 2, z + 1 after 2z is 2z + 1.
example : ∀ z : ZMod 7, 2 * (z + 1) = 2 * z + 2 ∧ 2 * z + 1 ≠ 2 * z + 2 := by decide

-- Of the 42 × 42 = 1764 ordered pairs of affine maps mod 7, exactly 294 commute:
-- (a, b) and (c, d) commute when a d + b = c b + d.
example : ((Finset.univ : Finset ((ZMod 7 × ZMod 7) × (ZMod 7 × ZMod 7))).filter
    (fun q => q.1.1 ≠ 0 ∧ q.2.1 ≠ 0 ∧
      q.1.1 * q.2.2 + q.1.2 = q.2.1 * q.1.2 + q.2.2)).card = 294 := by decide +kernel

-- The 6 affine maps mod 3, a finite and disconnected group: 18 of its 36 pairs commute.
example : ((Finset.univ : Finset ((ZMod 3 × ZMod 3) × (ZMod 3 × ZMod 3))).filter
    (fun q => q.1.1 ≠ 0 ∧ q.2.1 ≠ 0 ∧
      q.1.1 * q.2.2 + q.1.2 = q.2.1 * q.1.2 + q.2.2)).card = 18 := by decide

-- x ↦ x^2 on the line fixes 0 but does not add: (1 + 1)^2 = 4, 1^2 + 1^2 = 2.
example : ((1 : ℤ) + 1) ^ 2 = 4 ∧ (1 : ℤ) ^ 2 + 1 ^ 2 = 2 := by norm_num

#print axioms complete_connected_group_variety_is_commutative
#print axioms morphism_of_abelian_varieties_is_homomorphism_plus_translation
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'subsingleton_image_of_finite_of_isPreconnected' depends on axioms: [propext, Classical.choice, Quot.sound]
'connectedSpace_pullback_of_section' depends on axioms: [propext, Classical.choice, Quot.sound]
'rigidity_of_isAlgClosed' depends on axioms: [propext, Classical.choice, Quot.sound]
'hom_key_of_isAlgClosed' depends on axioms: [propext, Classical.choice, Quot.sound]
'comm_of_isAlgClosed' depends on axioms: [propext, Classical.choice, Quot.sound]
'connectedSpace_baseChange' depends on axioms: [propext, Classical.choice, Quot.sound]
'complete_connected_group_variety_is_commutative' depends on axioms: [propext, Classical.choice, Quot.sound]
'morphism_of_abelian_varieties_is_homomorphism_plus_translation' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> Guess first, then run it. The asserts are pinned to the printed instance, so expect one to stop the program when a count moves.
> - **Guess first: does any pair fail to commute on another curve?** Change `(2, 0)` in `on_curve` to `(3, 0)`, the curve $`y^2 = x^3 - 3`$. All 1,521 commutators over $`\mathbb{F}_{49}`$ are still O, but the count drops to 39 points, so the first assert stops the run.
> - **Guess first: does a wrong Frobenius still add?** Change `power(q[1], P)` in `frob` to `power(q[1], P + 1)`. The new map does not keep the curve: it respects addition on only 125 of 3,969 pairs, and the Frobenius assert fails.
> - **Guess first: how many pairs commute mod 5?** Add `print(aff_stats(5))`. The affine group has 20 members and 5 conjugacy classes, so $`5 \times 20 = 100`$ of 400 pairs commute.
> - **Guess first: how many commutators mod 11?** Add `print(aff_stats(11))`. The commutators are always the translations $`z \mapsto z + t`$: 11 of them, among 110 members.

---

## The usual mistake

> [!warning]
> **"A map of groups that sends the identity to the identity is a homomorphism."** That is false for groups in general and true for abelian varieties only because of rigidity. On the line under addition, $`x \mapsto x^2`$ sends 0 to 0, yet $`(1 + 1)^2 = 4`$ while $`1^2 + 1^2 = 2`$. The line is not complete, so nothing forces the map to respect +.
>
> - **Credit commutativity to the chord formula.** The chord rule on E is symmetric in P and Q, but a genus-2 Jacobian has no such rule. Rigidity is the reason every abelian variety commutes.
> - **Complete without connected.** A finite group is complete; the 6 maps $`z \mapsto az + b`$ mod 3 commute on only 18 of 36 pairs.
> - **Commutative means abelian variety.** $`\mathbb{G}_m`$ and $`\mathbb{G}_m \times E`$ commute but are not complete: in the $`\mathbb{G}_m`$ coordinate a point can run off to 0 or to ∞. Mod 7, $`\mathbb{G}_m \times E`$ has $`6 \times 7 = 42`$ points, and Chevalley splits off its linear part $`\mathbb{G}_m`$.
> - **Forgetting the slide.** $`\psi(Q) = -Q + (3, 5)`$ respects addition on 0 of 49 pairs mod 7. Subtract $`\psi(O)`$ first and it respects all 49.

---

## Where you meet it in real life

- **Elliptic curve key exchange.** Two parties compute $`a(bP)`$ and $`b(aP)`$ and must get the same point ([Curves for keys](../04-Elliptic%20Curves/09-elliptic-curve-cryptography-and-schoof.md)). Both equal $`(ab)P`$ by the power law $`a(bP) = (ab)P = b(aP)`$, which holds in every group, commutative or not. Commutativity enters when a safe curve is picked, in the next bullet.
- **Point counting.** Schoof's algorithm treats Frobenius as an element of the curve's ring of endomorphisms, maps from E to itself that respect addition. That Frobenius respects addition is Step 5; that a sum such as $`\varphi^2 - a_7\varphi + 7`$ is again such a map needs the group to commute.
- **Isogenies.** Maps between elliptic curves that fix O are automatically homomorphisms, so their kernels are subgroups ([Isogenies](../04-Elliptic%20Curves/11-isogenies-and-the-dual-isogeny.md)).
- **Reduction of abelian varieties.** Conrad notes that the Néron–Ogg–Shafarevich criterion, which tests whether an abelian variety keeps good shape mod p, rests on Chevalley's theorem.

> **Say it back**
> A complete connected variety carries no nonconstant functions, so a family of maps out of it that starts as a point stays a point: that is the rigidity lemma. The commutator of a complete connected group is a point on one slice, so it is the identity everywhere, and the group commutes. The same argument makes every map between abelian varieties a homomorphism plus a slide, which is why Frobenius respects the curve's addition. Chevalley's theorem splits any connected group over a perfect field into a matrix-group part and an abelian variety. On $`y^2 = x^3 - 2`$ over $`\mathbb{F}_{49}`$ all 3,969 commutators are O, while the 42 affine maps mod 7 commute on only 294 of 1,764 pairs.

---

## What this builds on

- [Linear algebraic groups](01-linear-algebraic-groups.md): group varieties inside $`\mathrm{GL}_n`$, the linear half of Chevalley's theorem.
- [Group schemes](02-group-schemes-and-the-functor-of-points.md): $`\mathbb{G}_m`$ and the group law given by structure maps.
- [Separated and proper](../06-Schemes%20and%20Modern%20Language/12-separated-and-proper-morphisms.md): complete means proper, and proper maps send closed sets to closed sets, the engine of Step 2.
- [Projective varieties](../02-Affine%20and%20Projective%20Varieties/04-projective-varieties-and-closure.md): the closed curves in projective space that are the first complete varieties.
- [The group law](../04-Elliptic%20Curves/01-elliptic-curves-and-the-group-law.md): the curve's addition by chord and tangent, the first abelian variety.
- [The Jacobian](../03-Plane%20Curves/11-jacobians-and-abel-jacobi.md): abelian varieties of any dimension g, where rigidity is the only route to commutativity.
- [The curve mod p](../04-Elliptic%20Curves/05-reduction-mod-p-and-hasse.md): the 63-point count over $`\mathbb{F}_{49}`$ and the Frobenius relation this card justifies.

## Where this goes next

- [Jordan decomposition in an algebraic group](05-jordan-decomposition-and-unipotent-groups.md): from here on the shelf studies the linear part L, splitting its members into a diagonalisable and a unipotent piece.
- [Tori](06-tori-characters-and-cocharacters.md): products of $`\mathbb{G}_m`$, the commutative linear groups.
- [Borel subgroups](07-borel-subgroups-and-the-flag-variety.md): the quotient G/B is complete, and that completeness drives the fixed-point theorem there.
- [The Weyl group and the Bruhat decomposition](08-weyl-group-and-bruhat-decomposition.md): the split $`48 = 12 + 36`$ of $`\mathrm{GL}_2(\mathbb{F}_3)`$, inside a purely linear group.
- [Root data](09-root-data-and-reductive-groups.md): the combinatorial data that classifies the reductive linear groups.
- [Reductive groups and invariant theory](10-reductive-groups-and-invariant-theory.md): what the linear part does when it acts on a variety.

The question this card leaves open: once Chevalley has split off the abelian variety, what does the linear part look like inside?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page, except the Conrad paper, linked as the author's copy.

- Mumford, David. *Abelian Varieties*, corrected reprint of the 2nd ed. Tata Institute of Fundamental Research and Hindustan Book Agency, 2008. [Publisher page](https://hindbook.com/index.php/abelian-varieties). Section 4 proves the rigidity lemma and commutativity; section 6 proves that abelian varieties are projective.
- Conrad, Brian. "A modern proof of Chevalley's theorem on algebraic groups." *Journal of the Ramanujan Mathematical Society* 17 (2002), 1–18. [Author's copy](https://math.stanford.edu/~conrad/papers/chev.pdf). Theorem 1.1 states Chevalley's theorem over a perfect field; Lemmas 2.2 and 2.3 are the rigidity facts used in Step 6.
- Milne, J. S. *Algebraic Groups: The Theory of Group Schemes of Finite Type over a Field*. Cambridge Studies in Advanced Mathematics 170, Cambridge University Press, 2017. [DOI 10.1017/9781316711736](https://doi.org/10.1017/9781316711736). Chapter 8, the structure of general algebraic groups, proves the Barsotti–Chevalley theorem.
- Silverman, Joseph H. *The Arithmetic of Elliptic Curves*, 2nd ed. Springer, 2009. [DOI 10.1007/978-0-387-09494-6](https://doi.org/10.1007/978-0-387-09494-6). Chapter III: isogenies fixing O are homomorphisms, and Frobenius as an endomorphism.

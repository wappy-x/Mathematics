# Pontryagin duality as a dictionary: for a compact abelian group, connected means a torsion-free dual and totally disconnected means a torsion dual, and the solenoid is the dual of Z[1/2]

[Syllabus](../../../SYLLABUS.md) → [Differential geometry and Lie groups](../README.md) → [Lie and Topological Groups in Depth](../README.md#s10) → Pontryagin duality as a dictionary

---

## General Overview

Picture a clock hand that reads a point $`z_0`$ on the unit circle of complex numbers. Behind it sits a second hand $`z_1`$ geared to run at half speed, so that squaring $`z_1`$ gives $`z_0`$. Behind that sits a third, $`z_2`$, at half speed again, and so on forever. One full turn of the front hand leaves the train reading

```math
(z_0, z_1, z_2, z_3, \dots) = (1,\ -1,\ i,\ e^{i\pi/4},\ \dots)
```

Each entry is a square root of the one before it. The list below obeys the same rule, and every square checks:

```math
(1,\ -1,\ i,\ e^{5\pi i/4},\ e^{5\pi i/8},\ e^{21\pi i/16},\ \dots)
```

Yet no turning of the front hand, by any real angle, ever produces it. The set of all such lists is a compact group, the **2-adic solenoid** Σ. It is in one piece (connected), but some of its points lie on no path from 1.

Each list is a **character** of the group ℤ[1/2] of dyadic fractions (fractions whose bottom is a power of 2, such as 3/8): the list sends $`k/2^n`$ to $`z_n^k`$. [Pontryagin duality](../../20-Harmonic%20analysis/08-Harmonic%20Analysis%20on%20Groups/03-pontryagin-duality.md) says a group and its dual (the group of all its characters) carry the same information, so each property of one appears as a property of the other. This card proves three entries of that dictionary:

- **closed subgroups** of a group match closed subgroups of its dual, through the **annihilator** (the characters that read 1 on the whole subgroup);
- a compact group is **connected** exactly when its dual has no **torsion** (no element, other than the identity, that some whole number of repeats returns to the identity);
- a compact group is **totally disconnected** (its only connected pieces are single points) exactly when every element of its dual is torsion.

ℤ[1/2] has no torsion, so Σ is connected. It is not finitely generated, so Σ is not a Lie group. The second list is the 2-adic number −1/3 in disguise (a 2-adic integer is a list of remainders modulo 2, 4, 8, …, each consistent with the last), which is why no real angle reaches it.

**Pontryagin duality turns topology into algebra: closed subgroups of G match closed subgroups of its dual by the annihilator, a compact abelian group is connected exactly when its dual is torsion-free and totally disconnected exactly when its dual is torsion, and the dual of ℤ[1/2] is the solenoid, a compact connected group that is neither a Lie group nor path-connected.**

**What kind of fact this is:** theorems. The annihilator match and the two torsion criteria are proved in Why it works, using the double-dual theorem, the extension of characters from a closed subgroup and one fact about compact groups, all stated with sources. The solenoid's properties are proved on this card. The code checks finite cases exactly and the solenoid to 60 coordinates, which is evidence for the infinite statements, not proof.

### The picture: the dictionary

```mermaid
flowchart LR
    subgraph G["compact abelian group G"]
        A1["closed subgroup H"]
        A2["connected"]
        A3["totally disconnected"]
        A4["Lie group: a torus"]
        A5["the solenoid"]
    end
    subgraph D["its dual, a discrete group"]
        B1["its annihilator H⊥"]
        B2["no torsion"]
        B3["all torsion"]
        B4["finitely generated, ℤ × ⋯ × ℤ"]
        B5["ℤ[1/2]"]
    end
    A1 <--> B1
    A2 <--> B2
    A3 <--> B3
    A4 <--> B4
    A5 <--> B5
```

Each arrow is one entry. The last row combines rows two and four: ℤ[1/2] has no torsion but is not finitely generated, so the solenoid is connected but not a torus.

---

## The formula

Notation first, in words.

- $`G`$ is a locally compact abelian (LCA) group: a commutative group with a topology in which adding is continuous, every point has a neighbourhood with compact closure, and points can be kept apart. ([Topological groups](01-topological-groups.md) sets up groups with a topology.)
- 𝕋 is the unit circle of complex numbers, multiplied. A **character** $`\chi`$ (read "chi") is a continuous map from $`G`$ to 𝕋 with $`\chi(x + y) = \chi(x)\,\chi(y)`$. The **dual group** $`\widehat G`$ (read "G hat") is the set of characters.
- $`H`$ is a **closed subgroup** of $`G`$. Its **annihilator** $`H^\perp`$ (read "H perp") is the set of characters that read 1 on all of $`H`$.
- An element has **finite order** $`m`$ when $`m`$ copies of it add to the identity ($`\chi^m = 1`$ for a character). A **torsion** element is one of finite order. A group is **torsion-free** when only its identity has finite order, and a **torsion group** when every element has finite order.

The annihilator, and the match it makes:

```math
H^\perp = \{\chi \in \widehat G : \chi(h) = 1 \text{ for every } h \in H\}, \qquad (H^\perp)^\perp = H, \qquad \widehat{G/H} = H^\perp, \qquad \widehat H = \widehat G / H^\perp
```

**Read it aloud:** the annihilator of a subgroup is the set of characters blind to it; taking the annihilator twice gives the subgroup back; the characters of the quotient are the annihilator; and the characters of the subgroup are all characters, with the annihilator divided out.

The two torsion criteria, for a **compact** abelian group $`G`$:

```math
G \text{ connected} \iff \widehat G \text{ torsion-free}, \qquad G \text{ totally disconnected} \iff \widehat G \text{ a torsion group}
```

**Read it aloud:** a compact abelian group is in one piece exactly when no character except the trivial one has finite order, and it is dust exactly when every character has finite order.

The solenoid, as the dual of the dyadic fractions:

```math
\Sigma = \widehat{\mathbb{Z}[1/2]} = \{ (z_0, z_1, z_2, \dots) : z_n \in \mathbb{T},\ z_{n+1}^2 = z_n \}, \qquad \chi_z(k/2^n) = z_n^k
```

**Read it aloud:** a point of the solenoid is a list of points on the circle, each the square of the next, and it acts on the fraction k over 2 to the n by raising its n-th entry to the power k.

For the −1/3 point, $`\chi(3/8) = z_3^3 = 0.707107 - 0.707107i`$.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`G`$, $`x`$, $`\widehat G`$, $`\chi`$ | an LCA group; a member of it; its dual group; a character | Σ; ℤ[1/2]; the list $`z`$ | — |
| $`H`$, $`H^\perp`$ | a closed subgroup; the characters that read 1 on it | $`H`$ = ℤ in ℤ[1/2]; $`H^\perp`$ = the lists with $`z_0 = 1`$ | bigger $`H`$, smaller $`H^\perp`$ |
| 𝕋, $`i`$, $`\xi`$ | the unit circle; the square root of −1; a frequency, giving the line's character $`e^{2\pi i\xi x}`$ | $`z_2 = i`$; $`\xi`$ = 985 | — |
| $`m`$, $`N`$ | an order: how many repeats return an element to the identity; a number of matching entries | the character 1/8 of $`\mathbb{Z}_2`$ has $`m = 8`$; $`N`$ = 8 | — |
| ℤ[1/2], $`k/2^n`$, ℚ, $`\mathbb{A}_\mathbb{Q}`$ | the dyadic fractions; one of them, with $`k`$ a whole number; all fractions; the adeles | 3/8 | larger $`n`$, finer fractions |
| Σ, $`z = (z_0, z_1, \dots)`$, $`z_n`$ | the solenoid; one of its points; its $`n`$-th entry | the −1/3 point | — |
| $`a_n`$ | the whole number from 0 to $`2^n - 1`$ that equals −1/3 modulo $`2^n`$ (3 times it leaves remainder $`2^n - 1`$) | 0, 1, 1, 5, 5, 21, 21, … | — |
| $`t`$, $`u`$, $`e(t)`$, $`\gamma`$, $`s`$, $`\theta`$ | real numbers; the point $`(e^{2\pi i t/2^n})_n`$ it gives; a path, its time and its lifted angle | $`t`$ = 1 gives $`(1, -1, i, \dots)`$ | the front hand turns further |
| $`\mathbb{Z}_2`$, $`K_n`$ | the 2-adic integers; the lists with $`z_0 = \dots = z_n = 1`$ | −1/3 lies in $`\mathbb{Z}_2`$ | larger $`n`$, smaller $`K_n`$ |
| $`d(z, w)`$ | the distance $`\sum_n 2^{-n}\lvert z_n - w_n\rvert`$ between two lists | 0.007021465 from $`e(85)`$ to the −1/3 point | — |
| $`G_0`$, $`U`$ | the connected piece holding the identity; an open subgroup | $`G_0 = \{0\}`$ in $`\mathbb{Z}_2`$ | — |
| $`(x, y)`$, $`(a, b)`$ | a member of ℤ/4 × ℤ/2; the character $`i^{ax}(-1)^{by}`$ | $`H = \{(0,0), (2,0)\}`$ | — |

### When it holds

- **Closed subgroups only.** $`H = \mathbb{Z} + \sqrt{2}\,\mathbb{Z}`$ is a subgroup of the line that is not closed. A character $`e^{2\pi i\xi x}`$ blind to it needs $`\xi`$ and $`\xi\sqrt2`$ both whole, so $`\xi = 0`$: the best whole $`\xi`$ up to 1000 is 985, which misses by 0.000359. So $`H^\perp = \{0\}`$ and $`(H^\perp)^\perp`$ is the whole line, the closure of $`H`$, not $`H`$.
- **Compact, for the torsion criteria.** ℤ is totally disconnected, but its dual, the circle, holds $`e^{i}`$, of infinite order: up to $`n`$ = 100000, $`e^{in}`$ comes nearest 1 at $`n`$ = 710 and still misses by 0.000060289.
- **Abelian.** Characters see only the commutative part of a group, so a non-abelian group needs representations instead ([Unitary representations of a locally compact group](08-unitary-representations-and-group-c-star-algebras.md)).
- **Connected, not path-connected.** The torsion test detects connectedness only. Σ passes it, yet the −1/3 point lies on no path from 1.

---

## Why it works

### Step 0: a connected group cannot land on a finite set

A character of order $`m`$ satisfies $`\chi(x)^m = 1`$, so every value is an $`m`$-th root of 1. That is a finite set of points on the circle. A continuous image of a connected space is connected, and a connected subset of a finite set is a single point. Every torsion entry of the dictionary comes from these two facts.

### Step 1: annihilators match closed subgroups

**The quotient's characters.** A character of $`G/H`$ is a character of $`G`$ that reads 1 on $`H`$, so $`\widehat{G/H} = H^\perp`$. Continuity carries over because $`G/H`$ has the quotient topology.

**Taking the annihilator twice.** Each $`h`$ in $`H`$ is read as 1 by every character in $`H^\perp`$, so $`H \subseteq (H^\perp)^\perp`$. For the other inclusion, take $`x`$ not in $`H`$. Because $`H`$ is closed, $`G/H`$ is again an LCA group that keeps points apart ([Topological groups](01-topological-groups.md), Step 3). Its characters separate its points (the double-dual theorem, [Pontryagin duality](../../20-Harmonic%20analysis/08-Harmonic%20Analysis%20on%20Groups/03-pontryagin-duality.md), Step 5). So some character of $`G/H`$, that is some $`\chi`$ in $`H^\perp`$, has $`\chi(x) \ne 1`$. Then $`x`$ is not in $`(H^\perp)^\perp`$.

**The match.** The same argument runs on the dual side, because the dual of $`\widehat G`$ is $`G`$. So $`H \mapsto H^\perp`$ is a one-to-one match between closed subgroups of $`G`$ and closed subgroups of $`\widehat G`$, and it reverses inclusion: a bigger subgroup has fewer blind characters.

**The subgroup's characters, stated.** Restricting characters to $`H`$ has kernel $`H^\perp`$ and is onto, because every character of a closed subgroup extends to $`G`$ (Hewitt and Ross, section 24). So $`\widehat H = \widehat G / H^\perp`$.

**The finite check.** In ℤ/4 × ℤ/2 the code finds 8 subgroups two ways, by closure and by generators. Taking the annihilator twice returns each, $`\lvert H\rvert \times \lvert H^\perp\rvert = 8`$ every time, and inclusion is reversed for 64 of 64 pairs. $`H = \{(0,0), (2,0)\}`$ has 4 blind characters, one for each of its 4 cosets.

### Step 2: connected implies a torsion-free dual

Let $`G`$ be connected and $`\chi`$ of finite order $`m`$. By Step 0, $`\chi(G)`$ is a connected set of $`m`$-th roots of 1 holding 1, so $`\chi`$ is trivial. Compactness is not used.

### Step 3: a torsion-free dual implies connected

This direction needs one fact about compact groups.

**Stated:** in a compact group, the identity's connected piece $`G_0`$ is the intersection of all open subgroups (Hewitt and Ross, section 7; [Locally compact groups](02-totally-disconnected-groups-and-hilberts-fifth-problem.md) proves the totally disconnected case, which gives this one through $`G/G_0`$).

Suppose $`G_0 \ne G`$. Then some open subgroup $`U`$ is not all of $`G`$. Its cosets are open and cover the compact $`G`$, so there are finitely many, and $`G/U`$ is a finite abelian group with more than one member.

A finite abelian group has as many characters as members ([Fourier analysis on a finite abelian group](../../20-Harmonic%20analysis/08-Harmonic%20Analysis%20on%20Groups/01-fourier-analysis-on-finite-abelian-groups.md)). So $`G/U`$ has a nontrivial character of finite order, which by Step 1 is a torsion element of $`U^\perp`$ inside $`\widehat G`$. So a torsion-free dual forces $`G`$ to be connected.

### Step 4: totally disconnected exactly when the dual is torsion

**Dust gives torsion.** Let $`G`$ be compact and totally disconnected. By the fact in Step 3, its open subgroups close in on 0, so by compactness one fits inside any neighbourhood of 0. The arc of points within distance 1 of 1 holds no subgroup but $`\{1\}`$, since any other point there has a power outside it. Choose an open subgroup $`U`$ that $`\chi`$ sends into the arc. Then $`\chi(U) = \{1\}`$, so $`\chi`$ factors through the finite group $`G/U`$ and has finite order.

**Torsion gives dust.** Let $`\widehat G`$ be a torsion group. $`G_0`$ is compact and connected, so its dual is torsion-free by Step 2. By Step 1 its dual is also $`\widehat G / G_0^\perp`$, a quotient of a torsion group, so it is torsion. A group that is both torsion and torsion-free has one element. So $`\widehat{G_0}`$ is trivial, and by duality $`G_0 = \{0\}`$.

**The check on $`\mathbb{Z}_2`$.** The 2-adic integers are compact and totally disconnected ([Topological groups](01-topological-groups.md)). Their characters are $`x \mapsto e^{2\pi i a x/2^k}`$. Kept to 12 binary digits (4096 points), each of the 64 characters with $`k \le 6`$ has order equal to its kernel's number of cosets; the orders 1, 2, 4, 8, 16, 32, 64 occur 1, 1, 2, 4, 8, 16, 32 times.

### Step 5: the solenoid is the dual of ℤ[1/2]

**Characters are compatible square roots.** Let $`\chi`$ be a character of ℤ[1/2] and set $`z_n = \chi(1/2^n)`$. Since $`2 \times 1/2^{n+1} = 1/2^n`$, $`z_{n+1}^2 = z_n`$. Every dyadic fraction is $`k/2^n`$ for some $`k`$ and $`n`$, so $`\chi(k/2^n) = z_n^k`$ fixes $`\chi`$.

Conversely, any such list gives a character. The rule is consistent, because $`k/2^n = 2k/2^{n+1}`$ and $`z_{n+1}^{2k} = z_n^k`$, and it turns adding into multiplying once both fractions share a denominator.

**The −1/3 point.** $`a_n`$ comes out two ways: from the inverse of 3 modulo $`2^n`$, and from the series 1 + 4 + 16 + …, which is $`1/(1 - 4) = -1/3`$ in 2-adic arithmetic. Both give 0, 1, 1, 5, 5, 21, 21, 85, 85, 341, … up to $`n`$ = 60. Then $`z_n = e^{2\pi i a_n/2^n}`$, with turns 0/1, 1/2, 1/4, 5/8, 5/16, 21/32, 21/64. Since $`a_{n+1} \equiv a_n`$ modulo $`2^n`$, each entry squares to the one before: the code finds a worst gap of 0.000000000000 for $`n < 40`$, and the character rule holds to 0.000000000000 on 4624 pairs of fractions.

**Compact and connected.** ℤ[1/2] is discrete, so Σ is compact ([Pontryagin duality](../../20-Harmonic%20analysis/08-Harmonic%20Analysis%20on%20Groups/03-pontryagin-duality.md), Step 3). A nonzero dyadic fraction times a whole number $`m \ge 1`$ is never 0, so ℤ[1/2] is torsion-free and Σ is connected by Step 3.

**All primes at once.** Allow every denominator and ℤ[1/2] becomes ℚ. The dual of discrete ℚ is the compact quotient $`\mathbb{A}_\mathbb{Q}/\mathbb{Q}`$ of [Adeles and ideles](../../21-Algebraic%20and%20analytic%20number%20theory/09-Local%20Fields%20and%20Class%20Field%20Theory/06-adeles-and-ideles.md). ℚ is torsion-free, so that quotient is connected: a solenoid over all primes.

### Step 6: annihilators inside the solenoid

Take the subgroup ℤ of ℤ[1/2]. Its annihilator is the set of lists with $`z_0 = \chi(1) = 1`$. Then $`z_n`$ is a $`2^n`$-th root of 1, $`z_n = e^{2\pi i x_n/2^n}`$, with $`x_{n+1} \equiv x_n`$ modulo $`2^n`$. Such a compatible list of remainders is exactly a 2-adic integer. So $`\mathbb{Z}^\perp = \mathbb{Z}_2`$, and the −1/3 point is the 2-adic integer −1/3 sitting inside Σ.

The dictionary now reads both ends of one row:

| Inside Σ | Its dual | Torsion | Topology |
| --- | --- | --- | --- |
| $`\mathbb{Z}_2 = \mathbb{Z}^\perp`$ | ℤ[1/2]/ℤ, the dyadic fractions modulo 1 | all | totally disconnected |
| Σ / $`\mathbb{Z}_2`$, the circle read by $`z_0`$ | ℤ | none | connected |
| Σ | ℤ[1/2] | none | connected |

So Σ lies over the circle read by $`z_0`$, with a copy of $`\mathbb{Z}_2`$, a Cantor set, above every point of it.

### Step 7: not a Lie group

A Lie group has a neighbourhood of the identity holding no subgroup but the identity: **no small subgroups** ([Locally compact groups](02-totally-disconnected-groups-and-hilberts-fifth-problem.md)). Σ fails this. $`K_n`$, the annihilator of $`2^{-n}\mathbb{Z}`$, lies within distance $`2^{1-n}`$ of the identity, since its first $`n + 1`$ entries are 1. It is not trivial: $`K_{16}`$ holds $`e(2^{16})`$, at distance 0.000022610, inside the bound 0.000030518. The code checks $`n`$ = 2, 4, 8 and 16.

A second road: a compact connected abelian Lie group is a torus, whose dual, one copy of ℤ per circle factor, is finitely generated. ℤ[1/2] is not: finitely many dyadic fractions have a largest denominator $`2^N`$ and never generate $`1/2^{N+1}`$.

### Step 8: connected, but not path-connected

**The line through 1.** The point $`e(t)`$ is the gear train after the front hand turns $`t`$ times. As $`t`$ runs over the reals, it traces a path through 1.

**Every path from 1 is on that line.** Let $`\gamma`$ be a path from 1. Its front entry lifts to a continuous angle, $`z_0 = e^{2\pi i \theta(s)}`$ with $`\theta(0) = 0`$. Then $`z_1`$ is a continuous square root of $`z_0`$ starting at 1. The two square roots are opposite points, so a continuous choice never switches, and $`z_1 = e^{2\pi i\theta(s)/2}`$. Each later entry follows, so $`\gamma(s) = e(\theta(s))`$. The code rebuilds a path from $`z_0`$ alone in 1000 steps and matches the line to 0.000000000000 for $`n \le 8`$.

**The −1/3 point is not on it.** On the line, $`z_n = e^{2\pi i t/2^n}`$ tends to 1 as $`n`$ grows. At the −1/3 point the turns $`a_n/2^n`$ approach 1/3 and 2/3, so $`\lvert z_n - 1\rvert`$ tends to $`2\sin(\pi/3) = \sqrt3`$ = 1.732051 instead.

```mermaid
%%{init: {"theme": "base", "themeVariables": {"xyChart": {"backgroundColor": "#fffaf0", "titleColor": "#1d1d1d", "xAxisLabelColor": "#1d1d1d", "xAxisTitleColor": "#1d1d1d", "xAxisTickColor": "#1d1d1d", "xAxisLineColor": "#1d1d1d", "yAxisLabelColor": "#1d1d1d", "yAxisTitleColor": "#1d1d1d", "yAxisTickColor": "#1d1d1d", "yAxisLineColor": "#1d1d1d", "plotColorPalette": "#e76f51, #2a9d8f, #264653"}}}}%%
xychart-beta
    title "Distance of the n-th entry from 1, two points of the solenoid"
    x-axis "Entry number n" [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
    y-axis "Distance of z_n from 1 (no unit)" 0 --> 2.1
    line [0.000, 2.000, 1.414, 0.765, 0.390, 0.196, 0.098, 0.049, 0.025, 0.012, 0.006]
    line [0.000, 2.000, 1.414, 1.848, 1.663, 1.764, 1.715, 1.740, 1.728, 1.734, 1.731]
```

The falling line is $`e(1)`$, a point on the line through 1. The line that settles near 1.732 is the −1/3 point. The two agree for $`n`$ = 0, 1 and 2, then part for good.

**The line is dense.** Whole numbers $`t = a_N`$ match the −1/3 point in entries 0 to $`N`$, so the distance is at most $`2^{1-N}`$:

| $`N`$ | $`t = a_N`$ | distance to the −1/3 point | bound $`2^{1-N}`$ |
| --- | --- | --- | --- |
| 4 | 5 | 0.112343436 | 0.125000000 |
| 8 | 85 | 0.007021465 | 0.007812500 |
| 16 | 21845 | 0.000027428 | 0.000030518 |
| 24 | 5592405 | 0.000000107 | 0.000000119 |

The same trick reaches every point $`w`$ of Σ. Write $`w_N = e^{2\pi i u}`$ with $`u`$ real and take $`t = 2^N u`$: then $`e(t)`$ matches $`w`$ in entries 0 to $`N`$, because each earlier entry is the square of the next. So the line through 1 is dense in Σ. The closure of a connected set is connected, a second proof that Σ is connected. The line comes as close as asked to the −1/3 point and never reaches it: among whole numbers up to 4096 in size, the best, −2731, matches entries 0 to 13 and differs at entry 14.

<details>
<summary>Detailed proof: the line through 1 is exactly the points whose entries tend to 1</summary>

If $`z = e(t)`$, then $`z_n = e^{2\pi i t/2^n}`$ and $`t/2^n`$ tends to 0, so $`z_n`$ tends to 1.

Conversely, suppose $`z_n`$ tends to 1. Write $`z_n = e^{2\pi i\theta_n}`$ with $`\theta_n`$ between −1/2 and 1/2. Pick $`N`$ with $`\lvert\theta_n\rvert < 1/4`$ for all $`n \ge N`$. From $`z_{n+1}^2 = z_n`$, $`2\theta_{n+1}`$ and $`\theta_n`$ differ by a whole number. Both lie strictly between −1/2 and 1/2, so they are equal: $`\theta_{n+1} = \theta_n/2`$ for $`n \ge N`$.

Set $`t = 2^N\theta_N`$. Then $`z_n = e^{2\pi i t/2^n}`$ for $`n \ge N`$. The earlier entries are squares of later ones, so they agree too, and $`z = e(t)`$.

For the −1/3 point, if $`z = e(t)`$, then $`e^{2\pi i t} = z_0 = 1`$ makes $`t`$ a whole number, and $`t \equiv a_n`$ modulo $`2^n`$ for every $`n`$. Then $`3t + 1`$ is divisible by every power of 2, so $`3t + 1 = 0`$. No whole number solves that.

</details>

The path pieces of Σ are the cosets of the line, one for each class of $`\mathbb{Z}_2`$ modulo ℤ. There are uncountably many.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| $`a_3`$ | 3 × 5 = 15 = 16 − 1, so 3 × 5 ≡ −1 modulo 8 | 5 |
| $`z_3`$ | $`e^{2\pi i \cdot 5/8}`$ | $`e^{5\pi i/4}`$ |
| square check | $`z_3^2 = e^{5\pi i/2} = e^{\pi i/2}`$ | $`i = z_2`$ |
| $`a_4`$, $`a_5`$ | 3 × 5 = 15 ≡ −1 mod 16; 3 × 21 = 63 ≡ −1 mod 32 | 5 and 21 |
| $`\chi(3/8)`$ | $`z_3^3 = e^{15\pi i/4} = e^{-\pi i/4}`$ | 0.707107 − 0.707107i |
| $`\chi(6/16)`$ | $`z_4^6 = e^{30\pi i/8}`$, the same angle | 0.707107 − 0.707107i |
| far entries | turns near 1/3 or 2/3; $`2\sin(\pi/3)`$ | **1.732051** |
| on the line through 1 | $`\lvert z_{10} - 1\rvert`$ for $`e(1)`$ | 0.006 |

The −1/3 point's entries stay 1.732051 from 1 while every point on the line through 1 has entries tending to 1. So the point lies in the connected group Σ but on no path from 1.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Drop "compact" from the torsion test | ℤ is totally disconnected, yet $`e^{in}`$ misses 1 by 0.000060289 at best ($`n`$ = 710, $`n \le`$ 100000) | ℤ's dual, the circle, holds characters of infinite order |
| Take the annihilator of a subgroup that is not closed | for ℤ + √2 ℤ, the best whole $`\xi \le`$ 1000 is 985, missing by 0.000359; so $`H^\perp = \{0\}`$ | taking the annihilator twice gives the closure, the whole line |
| Read Σ by its front entry only | the −1/3 point has $`z_0 = 1`$, but $`\lvert z_3 - 1\rvert`$ = 1.847759 | the map to $`z_0`$ has kernel $`\mathbb{Z}_2`$, not just the identity |
| Take connected to mean path-connected | the best whole $`t`$ with $`\lvert t\rvert \le`$ 4096 matches 14 entries, then fails | the line through 1 is dense, not all of Σ |

---

## Code, from first principles, and it actually runs

The scripts take two roads wherever two exist. Subgroups come from closure and from generators; a character's order from search and from its kernel; $`a_n`$ from a modular inverse (Newton steps in Rust) and from the series 1 + 4 + 16 + …. Squares, the character rule, distances against their bounds and a path rebuilt from its front entry are tested in complex arithmetic.

### Python

```python
# Pontryagin duality as a dictionary -- the check behind the card.  Standard
# library only: math gives sin, cos, pi and sqrt.  Part 1 matches the subgroups
# of G = Z/4 x Z/2 with their annihilators.  Part 2 reads torsion off the 2-adic
# integers Z_2, kept to 12 binary digits.  Part 3 builds points of the solenoid,
# the dual of Z[1/2], as sequences z_n = e^(2 pi i a_n / 2^n).  Part 4: what breaks.
import math

def f(x, d=6): return f"{x:.{d}f}"
def cis(turns): return complex(math.cos(2 * math.pi * turns), math.sin(2 * math.pi * turns))
def gap(n, m): return 2 * abs(math.sin(math.pi * (n % 2**m) / 2**m))  # |e^(2 pi i n/2^m) - 1|

print("part 1: annihilators in G = Z/4 x Z/2")
G = [(x, y) for x in range(4) for y in range(2)]
def one(c, g): return (c[0] * g[0] + 2 * c[1] * g[1]) % 4 == 0  # chi_(a,b)(x,y) = i^(ax) (-1)^(by) is 1
def perp(S): return frozenset(c for c in G if all(one(c, g) for g in S))
def add(g, h): return ((g[0] + h[0]) % 4, (g[1] + h[1]) % 2)
subs = []                                     # road one: every subset closed under adding
for mask in range(256):
    S = frozenset(G[i] for i in range(8) if mask >> i & 1)
    if (0, 0) in S and all(add(g, h) in S for g in S for h in S):
        subs.append(S)
gen = set()                                   # road two: every subgroup spanned by two members
for g in G:
    for h in G:
        gen.add(frozenset(((j * g[0] + k * h[0]) % 4, (j * g[1] + k * h[1]) % 2) for j in range(4) for k in range(4)))
images = {perp(S) for S in subs}
pairs = sum(1 for S in subs for T in subs if (S <= T) == (perp(T) <= perp(S)))
print(f"subgroups of G: {len(subs)} by closure, {len(gen)} by generators; annihilators that are subgroups of the dual: {len(images & set(subs))} of {len(images)}")
assert len(subs) == len(gen) == 8 and images == set(subs)
assert all(perp(perp(S)) == S and len(S) * len(perp(S)) == 8 for S in subs) and pairs == 64
print(f"(H-perp)-perp = H and |H| x |H-perp| = 8 for {len(subs)} of {len(subs)}; inclusion reversed for {pairs} of 64 pairs")
H = frozenset([(0, 0), (2, 0)])
print(f"H = {sorted(H)}: H-perp = {sorted(perp(H))}, {len(perp(H))} characters, one for each of the {8 // len(H)} cosets of H")

print("part 2: Z_2 at 12 binary digits, compact and totally disconnected")
M, hist, agree = 4096, {}, 0
for k in range(7):
    for a in range(1, 2**k, 2) if k else [0]:  # the character a/2^k: x -> e^(2 pi i a x / 2^k)
        order = next(m for m in range(1, 200) if m * a % 2**k == 0)
        kernel = sum(1 for x in range(M) if a * x % 2**k == 0)
        agree += order == M // kernel
        hist[order] = hist.get(order, 0) + 1
print(f"64 characters a/2^k, k <= 6: order = index of its kernel for {agree} of 64; orders {list(hist)} occur {list(hist.values())} times")
assert agree == 64 and list(hist.values()) == [1, 1, 2, 4, 8, 16, 32]

print("part 3: the solenoid, the dual of Z[1/2]")
a = [(-pow(3, -1, 2**n)) % 2**n for n in range(61)]          # road one: -1/3 mod 2^n
assert all(a[n] == (4**((n + 1) // 2) - 1) // 3 for n in range(61))  # road two: 1 + 4 + 16 + ...
print(f"a_n = -1/3 mod 2^n, n = 0..12: {a[:13]}; matches 1 + 4 + 16 + ... up to n = 60")
print("turns a_n/2^n: " + ", ".join(f"{a[n]}/{2**n}" for n in range(7)))
P = {"t=1": [cis(1 / 2**n) for n in range(41)], "-1/3": [cis(a[n] / 2**n) for n in range(41)]}
for name, z in P.items():
    sq = max(abs(z[n + 1]**2 - z[n]) for n in range(40))
    print(f"point {name}: worst |z_(n+1)^2 - z_n| over n < 40 = {f(sq, 12)}")
    assert sq < 1e-12
def chi(z, k, n): return z[n]**k if k >= 0 else (z[n].conjugate())**(-k)
z, worst = P["-1/3"], 0.0                     # chi(k/2^n) = z_n^k, on every pair of dyadics in the window
D = [(k, n) for k in range(-8, 9) for n in range(4)]
for (k1, n1) in D:
    for (k2, n2) in D:
        m = max(n1, n2)
        lhs = chi(z, k1 * 2**(m - n1) + k2 * 2**(m - n2), m)
        worst = max(worst, abs(lhs - chi(z, k1, n1) * chi(z, k2, n2)))
c3, c4 = chi(z, 3, 3), chi(z, 6, 4)
print(f"chi(3/8) = z_3^3 = {f(c3.real)} - {f(-c3.imag)}i; as 6/16, z_4^6 = {f(c4.real)} - {f(-c4.imag)}i; chi(x+y) vs chi(x)chi(y), {len(D)**2} pairs: {f(worst, 12)}")
assert worst < 1e-12 and abs(c3 - c4) < 1e-12 and abs(c3 - complex(math.sqrt(0.5), -math.sqrt(0.5))) < 1e-12
for name, g in (("t=1", lambda n: gap(1, n)), ("-1/3", lambda n: gap(a[n], n))):
    print(f"|z_n - 1|, n = 0..10, point {name}: " + ", ".join(f(g(n), 3) for n in range(11)))
print(f"point -1/3: |z_40 - 1| = {f(gap(a[40], 40))}, |z_41 - 1| = {f(gap(a[41], 41))}; sqrt 3 = {f(math.sqrt(3))}")
assert abs(gap(a[40], 40) - math.sqrt(3)) < 1e-9
best = max(range(-M, M + 1), key=lambda t: next(n for n in range(61) if (t - a[n]) % 2**n))
first = next(n for n in range(61) if (best - a[n]) % 2**n)
print(f"integers |t| <= {M}: best is t = {best}, equal on z_0..z_{first - 1}, differs at z_{first}")
assert best == a[13] - 2**13 and first == 14  # -1/3 mod 2^13, shifted below 0
def dist(t, ref): return sum(gap(t - ref[n], n) / 2**n for n in range(61))
for N in (4, 8, 16, 24):
    d = dist(a[N], a)
    print(f"path point t = a_{N} = {a[N]}: distance to point -1/3 = {f(d, 9)}, bound 2^(1-{N}) = {f(2.0**(1 - N), 9)}")
    assert 0 < d <= 2.0**(1 - N)
lift = 0.0                                    # rebuild a path from z_0 alone: the square roots are forced
prev = [1 + 0j] * 9
for s in range(1, 1001):
    cur = [cis(s / 1000)]
    for n in range(1, 9):
        h = math.atan2(cur[n - 1].imag, cur[n - 1].real) / 2
        r = complex(math.cos(h), math.sin(h))  # one square root of z_(n-1); the other is -r
        cur.append(r if abs(r - prev[n]) < abs(-r - prev[n]) else -r)
        lift = max(lift, abs(cur[n] - cis(s / 1000 / 2**n)))
    prev = cur
print(f"path from z_0 = e^(2 pi i s) alone, 1000 steps, n <= 8: worst gap to e^(2 pi i s/2^n) = {f(lift, 12)}")
assert lift < 1e-9
for n in (2, 4, 8, 16):
    d = sum(gap(2**n, m) / 2**m for m in range(61))
    print(f"K_{n} = annihilator of 2^-{n} Z: holds t = 2^{n} at distance {f(d, 9)} from 1, all within {f(2.0**(1 - n), 9)}")
    assert 0 < d < 2.0**(1 - n)

print("part 4: what breaks")
near = min(range(1, 100001), key=lambda n: abs(math.sin(n / 2)))  # |e^(in) - 1| = 2|sin(n/2)|
print(f"Z, discrete but not compact: e^(in) for n <= 100000 comes nearest 1 at n = {near}, gap {f(2 * abs(math.sin(near / 2)), 9)}")
assert near == 710 and 2 * abs(math.sin(near / 2)) > 1e-6
xi = min(range(1, 1001), key=lambda x: abs(x * math.sqrt(2) - round(x * math.sqrt(2))))
print(f"Z + sqrt2 Z: integer xi <= 1000 nearest to killing sqrt2 is {xi}, misses by {f(abs(xi * math.sqrt(2) - round(xi * math.sqrt(2))))}")
assert xi == 985
print(f"solenoid read by z_0 only: point -1/3 has z_0 = 1 but |z_3 - 1| = {f(gap(a[3], 3))}")
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
part 1: annihilators in G = Z/4 x Z/2
subgroups of G: 8 by closure, 8 by generators; annihilators that are subgroups of the dual: 8 of 8
(H-perp)-perp = H and |H| x |H-perp| = 8 for 8 of 8; inclusion reversed for 64 of 64 pairs
H = [(0, 0), (2, 0)]: H-perp = [(0, 0), (0, 1), (2, 0), (2, 1)], 4 characters, one for each of the 4 cosets of H
part 2: Z_2 at 12 binary digits, compact and totally disconnected
64 characters a/2^k, k <= 6: order = index of its kernel for 64 of 64; orders [1, 2, 4, 8, 16, 32, 64] occur [1, 1, 2, 4, 8, 16, 32] times
part 3: the solenoid, the dual of Z[1/2]
a_n = -1/3 mod 2^n, n = 0..12: [0, 1, 1, 5, 5, 21, 21, 85, 85, 341, 341, 1365, 1365]; matches 1 + 4 + 16 + ... up to n = 60
turns a_n/2^n: 0/1, 1/2, 1/4, 5/8, 5/16, 21/32, 21/64
point t=1: worst |z_(n+1)^2 - z_n| over n < 40 = 0.000000000000
point -1/3: worst |z_(n+1)^2 - z_n| over n < 40 = 0.000000000000
chi(3/8) = z_3^3 = 0.707107 - 0.707107i; as 6/16, z_4^6 = 0.707107 - 0.707107i; chi(x+y) vs chi(x)chi(y), 4624 pairs: 0.000000000000
|z_n - 1|, n = 0..10, point t=1: 0.000, 2.000, 1.414, 0.765, 0.390, 0.196, 0.098, 0.049, 0.025, 0.012, 0.006
|z_n - 1|, n = 0..10, point -1/3: 0.000, 2.000, 1.414, 1.848, 1.663, 1.764, 1.715, 1.740, 1.728, 1.734, 1.731
point -1/3: |z_40 - 1| = 1.732051, |z_41 - 1| = 1.732051; sqrt 3 = 1.732051
integers |t| <= 4096: best is t = -2731, equal on z_0..z_13, differs at z_14
path point t = a_4 = 5: distance to point -1/3 = 0.112343436, bound 2^(1-4) = 0.125000000
path point t = a_8 = 85: distance to point -1/3 = 0.007021465, bound 2^(1-8) = 0.007812500
path point t = a_16 = 21845: distance to point -1/3 = 0.000027428, bound 2^(1-16) = 0.000030518
path point t = a_24 = 5592405: distance to point -1/3 = 0.000000107, bound 2^(1-24) = 0.000000119
path from z_0 = e^(2 pi i s) alone, 1000 steps, n <= 8: worst gap to e^(2 pi i s/2^n) = 0.000000000000
K_2 = annihilator of 2^-2 Z: holds t = 2^2 at distance 0.370445315 from 1, all within 0.500000000
K_4 = annihilator of 2^-4 Z: holds t = 2^4 at distance 0.092611329 from 1, all within 0.125000000
K_8 = annihilator of 2^-8 Z: holds t = 2^8 at distance 0.005788208 from 1, all within 0.007812500
K_16 = annihilator of 2^-16 Z: holds t = 2^16 at distance 0.000022610 from 1, all within 0.000030518
part 4: what breaks
Z, discrete but not compact: e^(in) for n <= 100000 comes nearest 1 at n = 710, gap 0.000060289
Z + sqrt2 Z: integer xi <= 1000 nearest to killing sqrt2 is 985, misses by 0.000359
solenoid read by z_0 only: point -1/3 has z_0 = 1 but |z_3 - 1| = 1.847759
ALL CHECKS PASS
```

### Rust

```rust
// Pontryagin duality as a dictionary -- the check behind the card.  Rust std only.
// Part 1 matches the subgroups of G = Z/4 x Z/2 with their annihilators.  Part 2
// reads torsion off the 2-adic integers Z_2, kept to 12 binary digits.  Part 3
// builds points of the solenoid, the dual of Z[1/2], as sequences
// z_n = e^(2 pi i a_n / 2^n).  Part 4: what breaks.
use std::f64::consts::PI;

#[derive(Clone, Copy)]
struct C { re: f64, im: f64 }
impl C {
    fn mul(self, o: C) -> C { C { re: self.re * o.re - self.im * o.im, im: self.re * o.im + self.im * o.re } }
    fn sub(self, o: C) -> C { C { re: self.re - o.re, im: self.im - o.im } }
    fn neg(self) -> C { C { re: -self.re, im: -self.im } }
    fn abs(self) -> f64 { self.re.hypot(self.im) }
    fn pow(self, k: i64) -> C {                // z^k by repeated squaring; z^-k = conj(z)^k
        let (mut b, mut e, mut r) = (if k < 0 { C { re: self.re, im: -self.im } } else { self }, k.unsigned_abs(), C { re: 1.0, im: 0.0 });
        while e > 0 { if e & 1 == 1 { r = r.mul(b); } b = b.mul(b); e >>= 1; }
        r
    }
}
fn cis(turns: f64) -> C { C { re: (2.0 * PI * turns).cos(), im: (2.0 * PI * turns).sin() } }
fn gap(n: i128, m: u32) -> f64 { let p = 1i128 << m; 2.0 * (PI * (n.rem_euclid(p) as f64) / (p as f64)).sin().abs() }
fn f(x: f64, d: usize) -> String { format!("{:.*}", d, x) }
fn one(c: usize, g: usize) -> bool { ((c / 2) * (g / 2) + 2 * (c % 2) * (g % 2)) % 4 == 0 }
fn perp(s: u32) -> u32 { (0..8).filter(|&c| (0..8).all(|g| s >> g & 1 == 0 || one(c, g))).fold(0, |m, c| m | 1 << c) }
fn add(g: usize, h: usize) -> usize { ((g / 2 + h / 2) % 4) * 2 + (g % 2 + h % 2) % 2 }
fn show(s: u32) -> String { format!("[{}]", (0..8).filter(|&i| s >> i & 1 == 1).map(|i| format!("({}, {})", i / 2, i % 2)).collect::<Vec<_>>().join(", ")) }

fn main() {
    println!("part 1: annihilators in G = Z/4 x Z/2");
    let mut subs: Vec<u32> = vec![];              // road one: every subset closed under adding
    for mask in 0u32..256 {
        if mask & 1 == 1 && (0..8).all(|g| (0..8).all(|h| mask >> g & 1 == 0 || mask >> h & 1 == 0 || mask >> add(g, h) & 1 == 1)) { subs.push(mask); }
    }
    let mut gen: Vec<u32> = vec![];               // road two: every subgroup spanned by two members
    for g in 0..8 { for h in 0..8 {
        let mut m = 0u32;
        for j in 0..4 { for k in 0..4 { m |= 1 << ((((j * (g / 2) + k * (h / 2)) % 4) * 2 + (j * (g % 2) + k * (h % 2)) % 2)); } }
        if !gen.contains(&m) { gen.push(m); }
    } }
    let mut images: Vec<u32> = subs.iter().map(|&s| perp(s)).collect();
    images.sort(); images.dedup();
    let inside = images.iter().filter(|s| subs.contains(s)).count();
    let pairs = subs.iter().map(|&s| subs.iter().filter(|&&t| (s & !t == 0) == (perp(t) & !perp(s) == 0)).count()).sum::<usize>();
    println!("subgroups of G: {} by closure, {} by generators; annihilators that are subgroups of the dual: {} of {}", subs.len(), gen.len(), inside, images.len());
    assert!(subs.len() == 8 && gen.len() == 8 && inside == 8 && images.len() == 8);
    assert!(subs.iter().all(|&s| perp(perp(s)) == s && s.count_ones() * perp(s).count_ones() == 8) && pairs == 64);
    println!("(H-perp)-perp = H and |H| x |H-perp| = 8 for {} of {}; inclusion reversed for {} of 64 pairs", subs.len(), subs.len(), pairs);
    let hh: u32 = 1 | 1 << 4;
    println!("H = {}: H-perp = {}, {} characters, one for each of the {} cosets of H", show(hh), show(perp(hh)), perp(hh).count_ones(), 8 / hh.count_ones());

    println!("part 2: Z_2 at 12 binary digits, compact and totally disconnected");
    let mm: i64 = 4096;
    let (mut orders, mut counts, mut agree): (Vec<i64>, Vec<i64>, i64) = (vec![], vec![], 0);
    for k in 0..7u32 {
        let p = 1i64 << k;
        let alist: Vec<i64> = if k == 0 { vec![0] } else { (1..p).step_by(2).collect() };
        for a in alist {                          // the character a/2^k: x -> e^(2 pi i a x / 2^k)
            let order = (1..200).find(|m| m * a % p == 0).unwrap();
            let kernel = (0..mm).filter(|x| a * x % p == 0).count() as i64;
            if order == mm / kernel { agree += 1; }
            match orders.iter().position(|&o| o == order) { Some(i) => counts[i] += 1, None => { orders.push(order); counts.push(1); } }
        }
    }
    println!("64 characters a/2^k, k <= 6: order = index of its kernel for {} of 64; orders {:?} occur {:?} times", agree, orders, counts);
    assert!(agree == 64 && counts == vec![1, 1, 2, 4, 8, 16, 32]);

    println!("part 3: the solenoid, the dual of Z[1/2]");
    let mut inv3: u64 = 3;                        // road one: 1/3 mod 2^64 by Newton steps, then -1/3 mod 2^n
    for _ in 0..6 { inv3 = inv3.wrapping_mul(2u64.wrapping_sub(3u64.wrapping_mul(inv3))); }
    let a: Vec<i128> = (0..61u32).map(|n| { let p = 1i128 << n; (p - (inv3 as i128) % p) % p }).collect();
    assert!((0..61usize).all(|n| a[n] == ((1i128 << (2 * ((n + 1) / 2))) - 1) / 3));  // road two: 1 + 4 + 16 + ...
    println!("a_n = -1/3 mod 2^n, n = 0..12: {:?}; matches 1 + 4 + 16 + ... up to n = 60", &a[..13]);
    println!("turns a_n/2^n: {}", (0..7).map(|n| format!("{}/{}", a[n], 1i128 << n)).collect::<Vec<_>>().join(", "));
    let z1: Vec<C> = (0..41).map(|n| cis(1.0 / 2f64.powi(n))).collect();
    let z: Vec<C> = (0..41).map(|n| cis(a[n as usize] as f64 / 2f64.powi(n))).collect();
    for (name, zz) in [("t=1", &z1), ("-1/3", &z)] {
        let sq = (0..40).map(|n| zz[n + 1].mul(zz[n + 1]).sub(zz[n]).abs()).fold(0.0, f64::max);
        println!("point {}: worst |z_(n+1)^2 - z_n| over n < 40 = {}", name, f(sq, 12));
        assert!(sq < 1e-12);
    }
    let chi = |k: i64, n: usize| z[n].pow(k);   // chi(k/2^n) = z_n^k, on every pair of dyadics in the window
    let d: Vec<(i64, usize)> = (-8..9).flat_map(|k| (0..4).map(move |n| (k, n))).collect();
    let mut worst: f64 = 0.0;
    for &(k1, n1) in &d { for &(k2, n2) in &d {
        let m = n1.max(n2);
        let lhs = chi(k1 * (1 << (m - n1)) + k2 * (1 << (m - n2)), m);
        worst = worst.max(lhs.sub(chi(k1, n1).mul(chi(k2, n2))).abs());
    } }
    let (c3, c4) = (chi(3, 3), chi(6, 4));
    println!("chi(3/8) = z_3^3 = {} - {}i; as 6/16, z_4^6 = {} - {}i; chi(x+y) vs chi(x)chi(y), {} pairs: {}", f(c3.re, 6), f(-c3.im, 6), f(c4.re, 6), f(-c4.im, 6), d.len() * d.len(), f(worst, 12));
    assert!(worst < 1e-12 && c3.sub(c4).abs() < 1e-12 && c3.sub(C { re: 0.5f64.sqrt(), im: -(0.5f64.sqrt()) }).abs() < 1e-12);
    for (name, w) in [("t=1", 0), ("-1/3", 1)] {
        let s: Vec<String> = (0..11u32).map(|n| f(gap(if w == 0 { 1 } else { a[n as usize] }, n), 3)).collect();
        println!("|z_n - 1|, n = 0..10, point {}: {}", name, s.join(", "));
    }
    println!("point -1/3: |z_40 - 1| = {}, |z_41 - 1| = {}; sqrt 3 = {}", f(gap(a[40], 40), 6), f(gap(a[41], 41), 6), f(3f64.sqrt(), 6));
    assert!((gap(a[40], 40) - 3f64.sqrt()).abs() < 1e-9);
    let firstdiff = |t: i128| (0..61u32).find(|&n| (t - a[n as usize]).rem_euclid(1i128 << n) != 0).unwrap();
    let (mut best, mut first) = (0i128, 0u32);
    for t in -4096i128..=4096 { let fd = firstdiff(t); if fd > first { best = t; first = fd; } }
    println!("integers |t| <= 4096: best is t = {}, equal on z_0..z_{}, differs at z_{}", best, first - 1, first);
    assert!(best == a[13] - (1i128 << 13) && first == 14);  // -1/3 mod 2^13, shifted below 0
    let dist = |t: i128| (0..61u32).map(|n| gap(t - a[n as usize], n) / 2f64.powi(n as i32)).sum::<f64>();
    for nn in [4usize, 8, 16, 24] {
        let dd = dist(a[nn]);
        println!("path point t = a_{} = {}: distance to point -1/3 = {}, bound 2^(1-{}) = {}", nn, a[nn], f(dd, 9), nn, f(2f64.powi(1 - nn as i32), 9));
        assert!(dd > 0.0 && dd <= 2f64.powi(1 - nn as i32));
    }
    let (mut lift, mut prev): (f64, Vec<C>) = (0.0, vec![C { re: 1.0, im: 0.0 }; 9]);  // a path rebuilt from z_0 alone
    for s in 1..=1000 {
        let mut cur = vec![cis(s as f64 / 1000.0)];
        for n in 1..9 {
            let h = cur[n - 1].im.atan2(cur[n - 1].re) / 2.0;
            let r = C { re: h.cos(), im: h.sin() };  // one square root of z_(n-1); the other is -r
            cur.push(if r.sub(prev[n]).abs() < r.neg().sub(prev[n]).abs() { r } else { r.neg() });
            lift = lift.max(cur[n].sub(cis(s as f64 / 1000.0 / 2f64.powi(n as i32))).abs());
        }
        prev = cur;
    }
    println!("path from z_0 = e^(2 pi i s) alone, 1000 steps, n <= 8: worst gap to e^(2 pi i s/2^n) = {}", f(lift, 12));
    assert!(lift < 1e-9);
    for n in [2u32, 4, 8, 16] {
        let dd = (0..61u32).map(|m| gap(1i128 << n, m) / 2f64.powi(m as i32)).sum::<f64>();
        println!("K_{} = annihilator of 2^-{} Z: holds t = 2^{} at distance {} from 1, all within {}", n, n, n, f(dd, 9), f(2f64.powi(1 - n as i32), 9));
        assert!(dd > 0.0 && dd < 2f64.powi(1 - n as i32));
    }

    println!("part 4: what breaks");
    let mut near = 1i64;                          // |e^(in) - 1| = 2|sin(n/2)|
    for n in 1..=100000i64 { if (n as f64 / 2.0).sin().abs() < (near as f64 / 2.0).sin().abs() { near = n; } }
    println!("Z, discrete but not compact: e^(in) for n <= 100000 comes nearest 1 at n = {}, gap {}", near, f(2.0 * (near as f64 / 2.0).sin().abs(), 9));
    assert!(near == 710 && 2.0 * (near as f64 / 2.0).sin().abs() > 1e-6);
    let miss = |x: i64| (x as f64 * 2f64.sqrt() - (x as f64 * 2f64.sqrt()).round()).abs();
    let mut xi = 1i64;
    for x in 1..=1000i64 { if miss(x) < miss(xi) { xi = x; } }
    println!("Z + sqrt2 Z: integer xi <= 1000 nearest to killing sqrt2 is {}, misses by {}", xi, f(miss(xi), 6));
    assert!(xi == 985);
    println!("solenoid read by z_0 only: point -1/3 has z_0 = 1 but |z_3 - 1| = {}", f(gap(a[3], 3), 6));
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
part 1: annihilators in G = Z/4 x Z/2
subgroups of G: 8 by closure, 8 by generators; annihilators that are subgroups of the dual: 8 of 8
(H-perp)-perp = H and |H| x |H-perp| = 8 for 8 of 8; inclusion reversed for 64 of 64 pairs
H = [(0, 0), (2, 0)]: H-perp = [(0, 0), (0, 1), (2, 0), (2, 1)], 4 characters, one for each of the 4 cosets of H
part 2: Z_2 at 12 binary digits, compact and totally disconnected
64 characters a/2^k, k <= 6: order = index of its kernel for 64 of 64; orders [1, 2, 4, 8, 16, 32, 64] occur [1, 1, 2, 4, 8, 16, 32] times
part 3: the solenoid, the dual of Z[1/2]
a_n = -1/3 mod 2^n, n = 0..12: [0, 1, 1, 5, 5, 21, 21, 85, 85, 341, 341, 1365, 1365]; matches 1 + 4 + 16 + ... up to n = 60
turns a_n/2^n: 0/1, 1/2, 1/4, 5/8, 5/16, 21/32, 21/64
point t=1: worst |z_(n+1)^2 - z_n| over n < 40 = 0.000000000000
point -1/3: worst |z_(n+1)^2 - z_n| over n < 40 = 0.000000000000
chi(3/8) = z_3^3 = 0.707107 - 0.707107i; as 6/16, z_4^6 = 0.707107 - 0.707107i; chi(x+y) vs chi(x)chi(y), 4624 pairs: 0.000000000000
|z_n - 1|, n = 0..10, point t=1: 0.000, 2.000, 1.414, 0.765, 0.390, 0.196, 0.098, 0.049, 0.025, 0.012, 0.006
|z_n - 1|, n = 0..10, point -1/3: 0.000, 2.000, 1.414, 1.848, 1.663, 1.764, 1.715, 1.740, 1.728, 1.734, 1.731
point -1/3: |z_40 - 1| = 1.732051, |z_41 - 1| = 1.732051; sqrt 3 = 1.732051
integers |t| <= 4096: best is t = -2731, equal on z_0..z_13, differs at z_14
path point t = a_4 = 5: distance to point -1/3 = 0.112343436, bound 2^(1-4) = 0.125000000
path point t = a_8 = 85: distance to point -1/3 = 0.007021465, bound 2^(1-8) = 0.007812500
path point t = a_16 = 21845: distance to point -1/3 = 0.000027428, bound 2^(1-16) = 0.000030518
path point t = a_24 = 5592405: distance to point -1/3 = 0.000000107, bound 2^(1-24) = 0.000000119
path from z_0 = e^(2 pi i s) alone, 1000 steps, n <= 8: worst gap to e^(2 pi i s/2^n) = 0.000000000000
K_2 = annihilator of 2^-2 Z: holds t = 2^2 at distance 0.370445315 from 1, all within 0.500000000
K_4 = annihilator of 2^-4 Z: holds t = 2^4 at distance 0.092611329 from 1, all within 0.125000000
K_8 = annihilator of 2^-8 Z: holds t = 2^8 at distance 0.005788208 from 1, all within 0.007812500
K_16 = annihilator of 2^-16 Z: holds t = 2^16 at distance 0.000022610 from 1, all within 0.000030518
part 4: what breaks
Z, discrete but not compact: e^(in) for n <= 100000 comes nearest 1 at n = 710, gap 0.000060289
Z + sqrt2 Z: integer xi <= 1000 nearest to killing sqrt2 is 985, misses by 0.000359
solenoid read by z_0 only: point -1/3 has z_0 = 1 but |z_3 - 1| = 1.847759
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves the connectedness test of Steps 2 and 3 for every compact abelian group, and Steps 5 and 8 for the solenoid.

- Take a compact abelian group $`G`$ in which adding is continuous and points can be kept apart. Then $`G`$ is connected exactly when its dual is torsion-free.
- Take a character $`\chi`$ of ℤ[1/2] and set $`z_n = \chi(1/2^n)`$. Then $`z_{n+1}^2 = z_n`$ for every $`n`$.
- Take any list $`(z_0, z_1, z_2, \dots)`$ of points on the circle with $`z_{n+1}^2 = z_n`$. Then exactly one character of ℤ[1/2] sends each $`k/2^n`$ to $`z_n^k`$.
- Σ is compact and connected, and the −1/3 point lies in Σ.
- No path inside Σ joins 1 to the −1/3 point.
- Take $`n`$ from 0 to 12. Then $`a_n`$ runs 0, 1, 1, 5, 5, 21, 21, 85, 85, 341, 341, 1365, 1365.
- 3 × 5 = 15 ≡ −1 modulo 8 and 16, and 3 × 21 = 63 ≡ −1 modulo 32.
- The path points $`t = a_N`$ of the table are 5, 85, 21845 and 5592405.
- The whole number −2731 equals $`a_n`$ modulo $`2^n`$ for $`n \le 13`$, but not for $`n`$ = 14.
- In ℤ/4 × ℤ/2, exactly 4 characters are blind to $`H = \{(0,0), (2,0)\}`$.

The annihilator match, Steps 4 and 7, and every decimal value are left to the Python and Rust checks.

```lean
-- Pontryagin duality as a dictionary: a compact abelian group is connected exactly when its dual has no torsion, the characters of Z[1/2] are the compatible square-root sequences on the circle, and the solenoid they form is compact and connected yet holds the -1/3 point, which no path joins to 1.
import Mathlib.Topology.Algebra.PontryaginDual
import Mathlib.GroupTheory.Torsion
import Mathlib.Topology.Connected.PathConnected
import Mathlib.Data.ZMod.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar
import Mathlib.GroupTheory.FiniteAbelian.Duality
import Mathlib.Topology.Algebra.ClopenNhdofOne
import Mathlib.Topology.Homotopy.Lifting

open Real

/-- The dyadic fractions ℤ[1/2]: the subgroup of ℚ generated by 1, 1/2, 1/4, 1/8, …. -/
def dyadic : AddSubgroup ℚ :=
  AddSubgroup.closure (Set.range fun n : ℕ => (1 : ℚ) / 2 ^ n)

/-- The 2-adic solenoid Σ: lists `(z₀, z₁, z₂, …)` of points on the circle with
`z_{n+1}^2 = z_n`, inside the product `ℕ → Circle` with the product topology. -/
def solenoid : Set (ℕ → Circle) :=
  {z | ∀ n, z (n + 1) ^ 2 = z n}

/-- `a n`, the whole number from 0 to `2^n - 1` equal to `-1/3` modulo `2^n`,
from the series `1 + 4 + 16 + ⋯`. -/
def minusThirdDigits (n : ℕ) : ℤ :=
  (4 ^ ((n + 1) / 2) - 1) / 3

/-- The `-1/3` point of the solenoid: `z_n = e^{2πi a_n / 2^n}`. -/
noncomputable def minusThirdPoint : ℕ → Circle :=
  fun n => Circle.exp (2 * π * (minusThirdDigits n : ℝ) / 2 ^ n)

lemma circle_pow_eq_one_finite (n : ℕ) (hn : n ≠ 0) :
    {z : Circle | z ^ n = 1}.Finite := by
  have h : ({w : ℂ | w ^ n = 1}).Finite := by
    refine (Polynomial.nthRoots n (1 : ℂ)).toFinset.finite_toSet.subset ?_
    intro w hw
    have hw' : w ^ n = 1 := hw
    simp [Polynomial.mem_nthRoots (Nat.pos_of_ne_zero hn), hw']
  refine (h.preimage (Circle.coe_injective.injOn)).subset ?_
  intro z hz
  have hz' : z ^ n = 1 := hz
  exact congrArg Subtype.val hz'

lemma dyadic_repr {q : ℚ} (hq : q ∈ dyadic) : ∃ (n : ℕ) (k : ℤ), q = (k : ℚ) / 2 ^ n := by
  induction hq using AddSubgroup.closure_induction with
  | mem x hx =>
    obtain ⟨n, rfl⟩ := hx
    exact ⟨n, 1, by simp⟩
  | zero => exact ⟨0, 0, by simp⟩
  | add x y _ _ hx hy =>
    obtain ⟨n, k, rfl⟩ := hx
    obtain ⟨m, l, rfl⟩ := hy
    refine ⟨n + m, k * 2 ^ m + l * 2 ^ n, ?_⟩
    push_cast
    field_simp
    ring
  | neg x _ hx =>
    obtain ⟨n, k, rfl⟩ := hx
    exact ⟨n, -k, by push_cast; ring⟩

lemma solenoid_pow_two_pow {z : ℕ → Circle} (hz : z ∈ solenoid) (n j : ℕ) :
    z (n + j) ^ (2 ^ j) = z n := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [pow_succ', pow_mul, ← add_assoc, hz (n + j), ih]

lemma solenoid_zpow {z : ℕ → Circle} (hz : z ∈ solenoid) (n j : ℕ) (k : ℤ) :
    z (n + j) ^ (k * 2 ^ j) = z n ^ k := by
  rw [mul_comm, zpow_mul]
  have : ((2 : ℤ) ^ j) = ((2 ^ j : ℕ) : ℤ) := by push_cast; rfl
  rw [this, zpow_natCast, solenoid_pow_two_pow hz]

lemma solenoid_consistent {z : ℕ → Circle} (hz : z ∈ solenoid) {n m : ℕ} {k l : ℤ}
    (h : (k : ℚ) / 2 ^ n = (l : ℚ) / 2 ^ m) : z n ^ k = z m ^ l := by
  have hint : k * 2 ^ m = l * 2 ^ n := by
    have h2 : (k : ℚ) * 2 ^ m = (l : ℚ) * 2 ^ n := by
      field_simp at h
      linarith
    exact_mod_cast h2
  rw [← solenoid_zpow hz n m k, ← solenoid_zpow hz m n l, hint, add_comm]

lemma three_mul_minusThirdDigits (n : ℕ) :
    3 * minusThirdDigits n = 4 ^ ((n + 1) / 2) - 1 := by
  unfold minusThirdDigits
  apply Int.mul_ediv_cancel'
  have := sub_dvd_pow_sub_pow (4 : ℤ) 1 ((n + 1) / 2)
  simpa using this

lemma minusThirdDigits_succ (n : ℕ) :
    ∃ e : ℤ, minusThirdDigits (n + 1) = minusThirdDigits n + e * 2 ^ n := by
  obtain ⟨m, rfl | rfl⟩ := Nat.even_or_odd' n
  · refine ⟨1, ?_⟩
    have h1 := three_mul_minusThirdDigits (2 * m + 1)
    have h2 := three_mul_minusThirdDigits (2 * m)
    rw [show (2 * m + 1 + 1) / 2 = m + 1 by omega] at h1
    rw [show (2 * m + 1) / 2 = m by omega] at h2
    have h4 : (2 : ℤ) ^ (2 * m) = 4 ^ m := by rw [pow_mul]; norm_num
    rw [h4]
    have : (4 : ℤ) ^ (m + 1) = 4 * 4 ^ m := by ring
    linarith
  · refine ⟨0, ?_⟩
    have : (2 * m + 1 + 1 + 1) / 2 = (2 * m + 1 + 1) / 2 := by omega
    simp [minusThirdDigits, this]

lemma two_pow_dvd_three_mul_add_one (n : ℕ) : (2 : ℤ) ^ n ∣ 3 * minusThirdDigits n + 1 := by
  rw [three_mul_minusThirdDigits, sub_add_cancel]
  have : (4 : ℤ) ^ ((n + 1) / 2) = 2 ^ (2 * ((n + 1) / 2)) := by rw [pow_mul]; norm_num
  rw [this]
  exact pow_dvd_pow 2 (by omega)

lemma continuous_solenoidLine : Continuous (fun t : ℝ => fun n : ℕ => Circle.exp (t / 2 ^ n)) :=
  continuous_pi fun _ => (map_continuous Circle.exp).comp (continuous_id.div_const _)

lemma solenoidLine_mem (t : ℝ) : (fun n : ℕ => Circle.exp (t / 2 ^ n)) ∈ solenoid := by
  intro n
  show Circle.exp (t / 2 ^ (n + 1)) ^ 2 = Circle.exp (t / 2 ^ n)
  rw [← Circle.exp_natCast_mul]
  congr 1
  rw [pow_succ]
  field_simp
  ring

lemma circle_eq_one_of_sq {u : Circle} (h : u ^ 2 = 1) (h' : (u : ℂ) ≠ -1) : u = 1 := by
  have hc : (u : ℂ) * (u : ℂ) = 1 := by
    rw [← sq, ← Circle.coe_pow, h, Circle.coe_one]
  rcases mul_self_eq_one_iff.mp hc with h1 | h1
  · exact Circle.coe_eq_one.mp h1
  · exact absurd h1 h'

/-- For a compact (Hausdorff) abelian group `G`, `G` is connected exactly when its
Pontryagin dual is torsion-free: no character other than the trivial one has finite order. -/
theorem compact_abelian_connected_iff_dual_torsion_free
    (G : Type*) [CommGroup G] [TopologicalSpace G] [IsTopologicalGroup G]
    [CompactSpace G] [T2Space G] :
    ConnectedSpace G ↔ IsMulTorsionFree (PontryaginDual G) := by
  constructor
  · intro hconn
    have key : ∀ (n : ℕ), n ≠ 0 → ∀ χ : PontryaginDual G, χ ^ n = 1 → χ = 1 := by
      intro n hn χ hχ
      have hval : ∀ g, (χ g) ^ n = 1 := by
        intro g
        have h1 : ((χ ^ n : PontryaginDual G) g) = 1 := by rw [hχ]; rfl
        exact (ContinuousMonoidHom.pow_apply χ n g).symm.trans h1
      have hfin := circle_pow_eq_one_finite n hn
      have hc : Continuous (fun g => χ g) := χ.continuous
      have hset : {g : G | χ g = 1} = (fun g => χ g) ⁻¹' ({z : Circle | z ^ n = 1} \ {1})ᶜ := by
        ext g; simp [hval g]
      have hclosed : IsClosed ({z : Circle | z ^ n = 1} \ {1}) :=
        (hfin.subset Set.sdiff_subset).isClosed
      have hclopen : IsClopen {g : G | χ g = 1} := by
        constructor
        · exact isClosed_singleton.preimage hc
        · rw [hset]; exact hclosed.isOpen_compl.preimage hc
      have huniv := (isClopen_iff.mp hclopen).resolve_left
        (Set.nonempty_iff_ne_empty.mp ⟨1, by simp⟩)
      apply ContinuousMonoidHom.ext
      intro g
      have : g ∈ {g : G | χ g = 1} := huniv ▸ Set.mem_univ g
      exact this
    refine ⟨fun n hn a b _ hab => ?_⟩
    have : (a * b⁻¹) ^ n = 1 := by rw [mul_pow, hab, inv_pow, mul_inv_cancel]
    exact mul_inv_eq_one.mp (key n hn _ this)
  · intro htf
    by_contra hnc
    rw [connectedSpace_iff_clopen] at hnc
    push Not at hnc
    obtain ⟨S, hS, hne, hnu⟩ := hnc ⟨1⟩
    obtain ⟨W, hW, h1W, hWu⟩ : ∃ W : Set G, IsClopen W ∧ (1 : G) ∈ W ∧ W ≠ Set.univ := by
      by_cases h1 : (1 : G) ∈ S
      · exact ⟨S, hS, h1, hnu⟩
      · refine ⟨Sᶜ, hS.compl, h1, ?_⟩
        intro h
        obtain ⟨x, hx⟩ := hne
        have : x ∈ Sᶜ := h ▸ Set.mem_univ x
        exact this hx
    obtain ⟨H, hH⟩ := IsTopologicalGroup.exist_openSubgroup_sub_clopen_nhds_of_one hW h1W
    obtain ⟨g, hg⟩ : ∃ g : G, g ∉ (H : Set G) := by
      by_contra hcon
      push Not at hcon
      apply hWu
      exact Set.eq_univ_of_forall fun x => hH (hcon x)
    let Q := G ⧸ H.toSubgroup
    have hgQ : (QuotientGroup.mk g : Q) ≠ 1 := by
      intro h
      exact hg ((QuotientGroup.eq_one_iff g).mp h)
    have : NeZero (Monoid.exponent Q) := ⟨Monoid.exponent_ne_zero_of_finite⟩
    obtain ⟨φ, hφ⟩ := CommGroup.exists_apply_ne_one_of_hasEnoughRootsOfUnity Q Circle hgQ
    let ψ : G →* Circle := (Units.coeHom Circle).comp (φ.comp (QuotientGroup.mk' H.toSubgroup))
    have hψ1 : ∀ x ∈ (H : Set G), ψ x = 1 := by
      intro x hx
      have : (QuotientGroup.mk' H.toSubgroup x) = 1 := (QuotientGroup.eq_one_iff x).mpr hx
      simp [ψ, this]
    have hψc : Continuous ψ := by
      apply continuous_of_continuousAt_one
      have hnhds : (H : Set G) ∈ nhds (1 : G) := H.isOpen.mem_nhds H.one_mem
      refine (continuousAt_const (y := (1 : Circle))).congr ?_
      filter_upwards [hnhds] with x hx
      simp [hψ1 x hx]
    let χ : PontryaginDual G := ⟨ψ, hψc⟩
    have hχe : χ ^ Monoid.exponent Q = 1 := by
      apply ContinuousMonoidHom.ext
      intro x
      refine (ContinuousMonoidHom.pow_apply χ _ x).trans ?_
      show (ψ x) ^ Monoid.exponent Q = 1
      simp only [ψ, MonoidHom.comp_apply, Units.coeHom_apply]
      rw [← Units.val_pow_eq_pow_val, ← map_pow, Monoid.pow_exponent_eq_one, map_one, Units.val_one]
    have hχ1 : χ = 1 := htf.eq_of_pow_eq_pow_of_commute (Monoid.exponent_ne_zero_of_finite)
      (Commute.all χ 1) (by rw [hχe, one_pow])
    apply hφ
    have : χ g = 1 := by rw [hχ1]; rfl
    exact Units.val_eq_one.mp this

/-- The characters of ℤ[1/2] are the compatible square-root sequences on the circle:
every character `χ` gives a sequence `z_n = χ(1/2^n)` with `z_{n+1}^2 = z_n`, and every
such sequence comes from exactly one character, the one sending `k/2^n` to `z_n^k`. -/
theorem dyadic_characters_eq_compatible_square_roots :
    (∀ χ : Multiplicative dyadic →* Circle,
        (fun n : ℕ => χ (Multiplicative.ofAdd
          ⟨(1 : ℚ) / 2 ^ n, AddSubgroup.subset_closure ⟨n, rfl⟩⟩)) ∈ solenoid) ∧
    (∀ z ∈ solenoid, ∃! χ : Multiplicative dyadic →* Circle,
        ∀ (n : ℕ) (k : ℤ) (h : (k : ℚ) / 2 ^ n ∈ dyadic),
          χ (Multiplicative.ofAdd ⟨(k : ℚ) / 2 ^ n, h⟩) = z n ^ k) := by
  constructor
  · intro χ n
    show χ _ ^ 2 = χ _
    rw [sq, ← map_mul]
    congr 1
    apply Subtype.ext
    show (1 : ℚ) / 2 ^ (n + 1) + 1 / 2 ^ (n + 1) = 1 / 2 ^ n
    rw [pow_succ]
    field_simp
    norm_num
  · intro z hz
    let F : dyadic → Circle := fun x =>
      z (Classical.choose (dyadic_repr x.2)) ^
        Classical.choose (Classical.choose_spec (dyadic_repr x.2))
    have hF : ∀ (x : dyadic) (n : ℕ) (k : ℤ), (x : ℚ) = (k : ℚ) / 2 ^ n → F x = z n ^ k := by
      intro x n k hx
      have hs := Classical.choose_spec (Classical.choose_spec (dyadic_repr x.2))
      exact solenoid_consistent hz (hs.symm.trans hx)
    let χ : Multiplicative dyadic →* Circle :=
      { toFun := fun x => F x.toAdd
        map_one' := by
          show F 0 = 1
          rw [hF 0 0 0 (by simp)]
          simp
        map_mul' := by
          intro x y
          obtain ⟨n, k, hx⟩ := dyadic_repr x.toAdd.2
          obtain ⟨m, l, hy⟩ := dyadic_repr y.toAdd.2
          show F (x.toAdd + y.toAdd) = F x.toAdd * F y.toAdd
          rw [hF _ n k hx, hF _ m l hy,
            hF _ (n + m) (k * 2 ^ m + l * 2 ^ n) (by
              rw [AddSubgroup.coe_add, hx, hy]; push_cast; field_simp; ring),
            zpow_add, solenoid_zpow hz, add_comm n m, solenoid_zpow hz] }
    refine ⟨χ, fun n k h => hF _ n k rfl, ?_⟩
    intro χ' hχ'
    apply MonoidHom.ext
    intro x
    obtain ⟨n, k, hx⟩ := dyadic_repr x.toAdd.2
    have hxe : x = Multiplicative.ofAdd ⟨(k : ℚ) / 2 ^ n, hx ▸ x.toAdd.2⟩ := by
      apply Multiplicative.toAdd.injective
      exact Subtype.ext hx
    rw [hxe, hχ' n k]
    exact (hF _ n k rfl).symm

/-- The solenoid is compact and connected, the `-1/3` point lies in it, and no path
inside the solenoid joins the identity `(1, 1, 1, …)` to the `-1/3` point:
connected but not path-connected. -/
theorem solenoid_connected_not_path_connected :
    IsCompact solenoid ∧ IsConnected solenoid ∧ minusThirdPoint ∈ solenoid ∧
      ¬ JoinedIn solenoid 1 minusThirdPoint := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · apply IsClosed.isCompact
    have : solenoid = ⋂ n, {z : ℕ → Circle | z (n + 1) ^ 2 = z n} := by
      ext z; simp [solenoid]
    rw [this]
    exact isClosed_iInter fun n =>
      isClosed_eq ((continuous_apply (n + 1)).pow 2) (continuous_apply n)
  · refine (isConnected_range continuous_solenoidLine).subset_closure ?_ ?_
    · rintro _ ⟨t, rfl⟩
      exact solenoidLine_mem t
    · intro z hz
      have hs : ∀ N, ∃ s : ℝ, Circle.exp s = z N := fun N => Circle.exp_surjective (z N)
      choose s hs using hs
      refine mem_closure_of_tendsto
        (f := fun N => (fun n : ℕ => Circle.exp (s N * 2 ^ N / 2 ^ n)))
        (b := Filter.atTop) ?_ (Filter.Eventually.of_forall fun N => ⟨_, rfl⟩)
      rw [tendsto_pi_nhds]
      intro n
      apply tendsto_atTop_of_eventually_const (i₀ := n)
      intro N hN
      obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hN
      show Circle.exp (s (n + j) * 2 ^ (n + j) / 2 ^ n) = z n
      have : s (n + j) * 2 ^ (n + j) / 2 ^ n = ((2 ^ j : ℕ) : ℝ) * s (n + j) := by
        rw [pow_add]; push_cast; field_simp
      rw [this, Circle.exp_natCast_mul, hs, solenoid_pow_two_pow hz]
  · intro n
    obtain ⟨e, he⟩ := minusThirdDigits_succ n
    simp only [minusThirdPoint]
    rw [← Circle.exp_natCast_mul, Circle.exp_eq_exp]
    refine ⟨e, ?_⟩
    rw [he]
    push_cast
    rw [pow_succ]
    field_simp
  · rintro ⟨γ, hγ⟩
    let γ0 : C(unitInterval, Circle) := ⟨fun s => γ s 0, (continuous_apply 0).comp γ.continuous⟩
    have hγ0 : γ0 0 = Circle.exp 0 := by
      simp [γ0, Circle.exp_zero]
    let Γ := Circle.isCoveringMap_exp.liftPath γ0 0 hγ0
    have hΓl : ∀ s, Circle.exp (Γ s) = γ s 0 := fun s =>
      congrFun (Circle.isCoveringMap_exp.liftPath_lifts γ0 0 hγ0) s
    have hΓ0 : Γ 0 = 0 := Circle.isCoveringMap_exp.liftPath_zero γ0 0 hγ0
    have key : ∀ n s, γ s n = Circle.exp (Γ s / 2 ^ n) := by
      intro n
      induction n with
      | zero => intro s; simp [← hΓl s]
      | succ n ih =>
        let u : unitInterval → Circle := fun s => γ s (n + 1) / Circle.exp (Γ s / 2 ^ (n + 1))
        have hu_cont : Continuous u :=
          ((continuous_apply (n + 1)).comp γ.continuous).div'
            ((map_continuous Circle.exp).comp (Γ.continuous.div_const _))
        have hu_sq : ∀ s, u s ^ 2 = 1 := by
          intro s
          simp only [u, div_pow]
          rw [hγ s n, ih s, ← Circle.exp_natCast_mul]
          rw [div_eq_one]
          congr 1
          rw [pow_succ]; field_simp; norm_num
        have hset : {s | u s = 1} = (fun s => (u s : ℂ)) ⁻¹' {-1}ᶜ := by
          ext s
          simp only [Set.mem_ofPred_eq, Set.mem_preimage, Set.mem_compl_iff,
            Set.mem_singleton_iff]
          constructor
          · intro h h'
            rw [h, Circle.coe_one] at h'
            norm_num at h'
          · exact circle_eq_one_of_sq (hu_sq s)
        have hclopen : IsClopen {s | u s = 1} := by
          constructor
          · exact isClosed_eq hu_cont continuous_const
          · rw [hset]
            exact isOpen_compl_singleton.preimage (continuous_subtype_val.comp hu_cont)
        have hu0 : u 0 = 1 := by
          simp only [u, γ.source, hΓ0, zero_div, Circle.exp_zero]
          simp
        have huniv := (isClopen_iff.mp hclopen).resolve_left
          (Set.nonempty_iff_ne_empty.mp ⟨0, hu0⟩)
        intro s
        have hs : u s = 1 := by
          have : s ∈ {s | u s = 1} := huniv ▸ Set.mem_univ s
          exact this
        exact div_eq_one.mp hs
    have hend : ∀ n, Circle.exp (Γ 1 / 2 ^ n) =
        Circle.exp (2 * π * (minusThirdDigits n : ℝ) / 2 ^ n) := by
      intro n
      rw [← key n 1, γ.target]
      rfl
    obtain ⟨m₀, hm₀⟩ := Circle.exp_eq_exp.mp (hend 0)
    have hm₀' : Γ 1 = m₀ * (2 * π) := by
      simpa [minusThirdDigits] using hm₀
    have hdvd : ∀ n, (2 : ℤ) ^ n ∣ m₀ - minusThirdDigits n := by
      intro n
      obtain ⟨m, hm⟩ := Circle.exp_eq_exp.mp (hend n)
      refine ⟨m, ?_⟩
      rw [hm₀'] at hm
      have hpi : (0 : ℝ) < π := Real.pi_pos
      have h2 : ((m₀ : ℝ) - minusThirdDigits n) = (2 : ℝ) ^ n * m := by
        field_simp at hm
        nlinarith [hm]
      exact_mod_cast h2
    have hall : ∀ n, (2 : ℤ) ^ n ∣ 3 * m₀ + 1 := by
      intro n
      have h1 := two_pow_dvd_three_mul_add_one n
      have h2 := (hdvd n).mul_left 3
      have := dvd_add h2 h1
      convert this using 1
      ring
    set x := 3 * m₀ + 1 with hx
    have hlt : |x| < (2 : ℤ) ^ x.natAbs := by
      rw [Int.abs_eq_natAbs]
      exact_mod_cast Nat.lt_two_pow_self
    have hx0 := Int.eq_zero_of_abs_lt_dvd (hall x.natAbs) hlt
    omega

-- The digits a_n of -1/3, n = 0..12, as printed by the card's code.
example : (List.range 13).map minusThirdDigits =
    [0, 1, 1, 5, 5, 21, 21, 85, 85, 341, 341, 1365, 1365] := by decide
-- 3 × a_n leaves remainder 2^n - 1 modulo 2^n: 3 × 5 = 15 ≡ -1 mod 8 and mod 16, 3 × 21 = 63 ≡ -1 mod 32.
example : (3 * minusThirdDigits 3 + 1) % 2 ^ 3 = 0 ∧ (3 * minusThirdDigits 4 + 1) % 2 ^ 4 = 0 ∧
    (3 * minusThirdDigits 5 + 1) % 2 ^ 5 = 0 := by decide
-- The path points t = a_N in the table: a_4 = 5, a_8 = 85, a_16 = 21845, a_24 = 5592405.
example : minusThirdDigits 4 = 5 ∧ minusThirdDigits 8 = 85 ∧ minusThirdDigits 16 = 21845 ∧
    minusThirdDigits 24 = 5592405 := by decide
-- The best whole t with |t| ≤ 4096 is a_13 - 2^13 = -2731, matching a_n mod 2^n for n ≤ 13 but not n = 14.
example : minusThirdDigits 13 - 2 ^ 13 = -2731 ∧
    (∀ n ∈ Finset.range 14, (-2731 - minusThirdDigits n) % 2 ^ n = 0) ∧
    (-2731 - minusThirdDigits 14) % 2 ^ 14 ≠ 0 := by decide
-- In Z/4 × Z/2, the subgroup H = {(0,0), (2,0)} has 4 characters i^(ax)(-1)^(by) blind to it.
example : ((Finset.univ : Finset (ZMod 4 × ZMod 2)).filter
    (fun c => ∀ g ∈ ({(0, 0), (2, 0)} : Finset (ZMod 4 × ZMod 2)),
      (c.1.val * g.1.val + 2 * c.2.val * g.2.val) % 4 = 0)).card = 4 := by decide

#print axioms circle_pow_eq_one_finite
#print axioms dyadic_repr
#print axioms solenoid_pow_two_pow
#print axioms solenoid_zpow
#print axioms solenoid_consistent
#print axioms three_mul_minusThirdDigits
#print axioms minusThirdDigits_succ
#print axioms two_pow_dvd_three_mul_add_one
#print axioms continuous_solenoidLine
#print axioms solenoidLine_mem
#print axioms circle_eq_one_of_sq
#print axioms compact_abelian_connected_iff_dual_torsion_free
#print axioms dyadic_characters_eq_compatible_square_roots
#print axioms solenoid_connected_not_path_connected
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'circle_pow_eq_one_finite' depends on axioms: [propext, Classical.choice, Quot.sound]
'dyadic_repr' depends on axioms: [propext, Classical.choice, Quot.sound]
'solenoid_pow_two_pow' depends on axioms: [propext, Classical.choice, Quot.sound]
'solenoid_zpow' depends on axioms: [propext, Classical.choice, Quot.sound]
'solenoid_consistent' depends on axioms: [propext, Classical.choice, Quot.sound]
'three_mul_minusThirdDigits' depends on axioms: [propext, Classical.choice, Quot.sound]
'minusThirdDigits_succ' depends on axioms: [propext, Classical.choice, Quot.sound]
'two_pow_dvd_three_mul_add_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'continuous_solenoidLine' depends on axioms: [propext, Classical.choice, Quot.sound]
'solenoidLine_mem' depends on axioms: [propext, Classical.choice, Quot.sound]
'circle_eq_one_of_sq' depends on axioms: [propext, Classical.choice, Quot.sound]
'compact_abelian_connected_iff_dual_torsion_free' depends on axioms: [propext, Classical.choice, Quot.sound]
'dyadic_characters_eq_compatible_square_roots' depends on axioms: [propext, Classical.choice, Quot.sound]
'solenoid_connected_not_path_connected' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> Guess first, then run it.
> - **A different subgroup.** Change `H = frozenset([(0, 0), (2, 0)])` to `H = frozenset([(0, 0), (1, 0), (2, 0), (3, 0)])`. Guess first: how many characters are blind to it? Answer: 2, namely `(0, 0)` and `(0, 1)`, one for each of the 2 cosets. Every assert still passes.
> - **A different 2-adic point.** Change `pow(3, -1, 2**n)` to `pow(5, -1, 2**n)`, giving the point −1/5. Guess first: is it still a point of Σ? Yes: any 2-adic integer gives a compatible list. The run stops at the assert pinned to the series 1 + 4 + 16 + ….
> - **More characters of $`\mathbb{Z}_2`$.** Change `for k in range(7):` to `for k in range(8):`. Guess first: does order still equal the number of kernel cosets? Yes, for 128 of 128, with a new order 128 occurring 64 times. The assert pinned to 64 characters stops the run.
> - **Another dense subgroup.** In part 4, change `math.sqrt(2)` to `math.sqrt(3)` throughout. Guess first: is $`H^\perp`$ still trivial? Yes. The best whole $`\xi \le`$ 1000 is now 780, missing by 0.000370, and the assert pinned to 985 stops the run.

---

## The usual mistake

> [!warning]
> **Reading "connected" as "path-connected".** ℤ[1/2] is torsion-free, so Σ is connected, yet the −1/3 point lies on no path from 1: its entries stay 1.732051 from 1, while every point on a path from 1 has entries tending to 1.
>
> - **Dropping compactness.** ℤ is totally disconnected, but its dual contains $`e^{i}`$, whose powers come no nearer 1 than 0.000060289 up to $`n`$ = 100000. The torsion criteria need $`G`$ compact.
> - **Annihilating a subgroup that is not closed.** ℤ + √2 ℤ has annihilator $`\{0\}`$, and taking it again gives the whole line. The match recovers only the closure.
> - **Treating Σ as a circle.** Reading only $`z_0`$ loses the copy of $`\mathbb{Z}_2`$: the −1/3 point has $`z_0 = 1`$ but $`\lvert z_3 - 1\rvert`$ = 1.847759.
> - **Expecting a Lie group because the group is compact and connected.** Σ has nontrivial subgroups $`K_{16}`$ within 0.000030518 of the identity. A Lie group has none that small.

---

## Where you meet it in real life

- **Chaotic dynamics.** The Smale–Williams attractor, a textbook strange attractor, is a solid torus wrapped twice inside itself forever. It is Σ, moved by $`z \mapsto (z_0^2, z_0, z_1, \dots)`$.
- **The binary odometer.** Adding 1 to a 2-adic integer, with carries running forever, is a basic model in ergodic theory (the study of long-run averages). Its frequencies are the $`2^n`$-th roots of 1: the torsion dual ℤ[1/2]/ℤ of the totally disconnected $`\mathbb{Z}_2`$.
- **Number theory.** Tate's thesis does Fourier analysis on the adeles, and the compact connected $`\mathbb{A}_\mathbb{Q}/\mathbb{Q}`$, dual to ℚ, is the solenoid over all primes ([Adeles and ideles](../../21-Algebraic%20and%20analytic%20number%20theory/09-Local%20Fields%20and%20Class%20Field%20Theory/06-adeles-and-ideles.md)).
- **Topology.** Σ is the standard space where path-based and approximation-based ways of counting holes disagree. The approximation-based (Čech) count of its one-dimensional holes is ℤ[1/2], the dual group again.

> **Say it back**
> Pontryagin duality makes a dictionary between a group and its dual. Closed subgroups match closed subgroups through the annihilator, and taking the annihilator twice gives the subgroup back. A compact abelian group is connected exactly when its dual has no torsion, because a character of finite order lands on finitely many points. It is totally disconnected exactly when every character has finite order. The solenoid, the dual of ℤ[1/2], is a list of compatible square roots on the circle: compact and connected, but not a Lie group, and not path-connected, as the −1/3 point shows.

---

## What this builds on

- [Structure of locally compact abelian groups](03-structure-of-locally-compact-abelian-groups.md): the earlier card on this shelf that builds LCA groups from lines, compact parts and discrete parts; this card reads the compact part's topology off its dual.
- [Pontryagin duality](../../20-Harmonic%20analysis/08-Harmonic%20Analysis%20on%20Groups/03-pontryagin-duality.md): characters, the dual group, the double-dual theorem and "discrete has compact dual", all used here without re-proof.
- [Fourier analysis on a finite abelian group](../../20-Harmonic%20analysis/08-Harmonic%20Analysis%20on%20Groups/01-fourier-analysis-on-finite-abelian-groups.md): a finite abelian group has as many characters as members, which Step 3 needs.
- [Adeles and ideles](../../21-Algebraic%20and%20analytic%20number%20theory/09-Local%20Fields%20and%20Class%20Field%20Theory/06-adeles-and-ideles.md): the compact quotient $`\mathbb{A}_\mathbb{Q}/\mathbb{Q}`$, here recognised as the dual of ℚ.
- [Topological groups](01-topological-groups.md): open subgroups are closed, quotients by closed subgroups keep points apart, and $`\mathbb{Z}_2`$ is totally disconnected.
- [Locally compact groups](02-totally-disconnected-groups-and-hilberts-fifth-problem.md): compact open subgroups in totally disconnected groups, and no small subgroups for Lie groups.

## Where this goes next

- [SL(2, R) and the hyperbolic plane](05-sl2r-and-the-upper-half-plane.md): the next card leaves abelian groups for SL(2, ℝ), the matrices of determinant 1 that move the hyperbolic plane, the shelf's house example.
- [Unitary representations of a locally compact group](08-unitary-representations-and-group-c-star-algebras.md): characters become unitary representations, the words a non-abelian dictionary needs.
- [Induced representations](10-induced-representations-and-the-mackey-machine.md): annihilators and quotient characters return as the Mackey machine, which builds representations from those of a subgroup.
- [Amenable groups](09-amenable-groups-folner-sets-and-kesten.md): every abelian group, the solenoid included, has invariant averages.

The dictionary reads connectedness off the dual, but not path-connectedness; the finer entry that does is left unproved here: for a countable dual, a compact connected abelian group is path-connected exactly when its dual is free, a sum of copies of ℤ, which ℤ[1/2] is not (Hofmann and Morris).

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Pontrjagin, L. "The Theory of Topological Commutative Groups." *Annals of Mathematics* 35, no. 2 (1934): 361–388. [doi:10.2307/1968438](https://doi.org/10.2307/1968438). The original duality paper.
- Hewitt, Edwin, and Kenneth A. Ross. *Abstract Harmonic Analysis I*, 2nd ed. Grundlehren der mathematischen Wissenschaften 115, Springer, 1979. [doi:10.1007/978-1-4419-8638-2](https://doi.org/10.1007/978-1-4419-8638-2). Sections 23–25: annihilators, the duality theorem, connectedness and total disconnectedness read from the dual, and the a-adic solenoids; section 7 for the identity component of a compact group.
- Morris, Sidney A. *Pontryagin Duality and the Structure of Locally Compact Abelian Groups*. London Mathematical Society Lecture Note Series 29, Cambridge University Press, 1977. [doi:10.1017/CBO9780511600722](https://doi.org/10.1017/CBO9780511600722). A short route to annihilators and the duality theorem, with the structure results built on them.
- Hofmann, Karl H., and Sidney A. Morris. *The Structure of Compact Groups*, 3rd ed. De Gruyter, 2013. [doi:10.1515/9783110296792](https://doi.org/10.1515/9783110296792). Compact abelian groups through their duals, including solenoids, path components and the link with Čech cohomology.

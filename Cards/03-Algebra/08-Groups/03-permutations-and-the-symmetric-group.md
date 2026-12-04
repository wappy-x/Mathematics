# Permutations: shuffles compose, every shuffle can be undone, and the n! shuffles of n cards form the symmetric group

[Syllabus](../../../SYLLABUS.md) → [Algebra](../README.md) → [Groups](../README.md#s08) → Permutations

---

## General Overview

Three cards lie face up in places 1, 2 and 3: a seven, an eight, a nine. Two moves are allowed. One swaps the cards in places 1 and 2; call it t. The other shifts each card one place along, place 3's coming round to place 1; call it r.

Do t, then r, and the seven ends in place 3. Do r, then t, and it ends in place 1.

Such a move is a **permutation**: every place sends its card to one place and receives one card. Nothing is lost or doubled, so it can be run backwards. Three places allow six, and those six, under "do one, then the next", obey every rule of a group ([Groups](01-groups.md)): the symmetric group on three places, written $`S_3`$.

**Reversible rearrangements of labelled places compose into further rearrangements, each has an undo, and together they form a group: the symmetric group.**

**What kind of fact this is:** a definition, carrying two theorems proved below: n places have n! rearrangements (n × (n − 1) × … × 1 for n ≥ 1, and 1 for zero places), and none is both even and odd.

### The picture: two moves, two orders

```mermaid
flowchart LR
    A["the seven,<br/>place 1"] -->|"t: swap places 1 and 2"| B["place 2"]
    B -->|"then r: shift one along"| C["place 3"]
    A -->|"r first: shift one along"| D["place 2"]
    D -->|"then t: swap places 1 and 2"| E["place 1"]
```

Upper road: t then r. Lower road: r then t. Order is part of the answer.

---

## The formula

Two rows of numbers fix a shuffle: the places along the top, under each the place its card goes to. That is **two-line notation**; beside it, **cycle notation**:

```math
r = \begin{pmatrix} 1 & 2 & 3 \\ 2 & 3 & 1 \end{pmatrix} = (1\ 2\ 3), \qquad t = \begin{pmatrix} 1 & 2 & 3 \\ 2 & 1 & 3 \end{pmatrix} = (1\ 2)
```

Read (1 2 3) as: 1's card to place 2, 2's to place 3, 3's back to place 1. A place left out keeps its own card, so t is (1 2), not (1 2)(3). A two-place cycle is a **swap**. Shuffles side by side mean do both, right-hand one first:

```math
(rt)(1) = r(t(1)) = r(2) = 3
```

**Read it aloud:** the right-hand shuffle goes first, so follow each place through t, then through r.

Then the count, and the fewest swaps a shuffle takes:

```math
n! = n \times (n - 1) \times \cdots \times 2 \times 1, \qquad \text{fewest swaps} = n - (\text{cycles, fixed places counted})
```

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`n`$ | labelled places being shuffled | 3 | each place multiplies the count |
| $`S_n`$ (so $`S_3`$, $`S_4`$) | all shuffles of n places, under "do one then the next" | $`S_3`$: six | 24 for four places, 120 for five |
| $`n!`$ | that count, read "n factorial" | 3 × 2 × 1 = 6 | beats every fixed power of n |
| $`e`$, $`r`$, $`t`$ | do-nothing; shift along; swap places 1 and 2 | e, (1 2 3), (1 2) | — |
| $`rt`$, $`tr`$ | t then r; r then t | (1 3); (2 3) | — |

### When it holds

- **Finitely many places, each with its own label.** Cards nobody can tell apart make shuffles look alike, and n! over-counts. The product $`n \times \cdots \times 1`$ is for $`n \ge 1`$, with $`0! = 1`$ for zero places.
- **One destination per place, one card per destination.** In 2, 2, 1, place 2 takes two cards and place 3 none.
- **Right-hand factor first, bottom row destinations.** Compose the other way and rt is (2 3); read 2, 3, 1 as occupants and out comes the undo.

---

## Why it works

### Step 0: a shuffle is a matching that runs backwards

A shuffle sends each place's card to one place and fills every place: one-to-one and onto, a **bijection** ([One-to-one and onto](../../01-Foundations/08-Relations%20and%20Functions/04-injective-surjective-bijective.md)). Without onto a place gets nothing; without one-to-one two cards want one place. With both, the arrows read backwards are a shuffle — the undo.

### Step 1: the shuffles of n places form a group

Shuffling has the four things a group needs ([Groups](01-groups.md)). One shuffle after another is a shuffle, since a bijection after a bijection is a bijection ([Composing functions](../../01-Foundations/08-Relations%20and%20Functions/03-composition.md)). Bracketing either way sends each place along the same arrows. The do-nothing shuffle e is the identity, Step 0 the undo. So $`S_n`$ is a group under composition.

### Step 2: counting the shuffles

Place 1's card may go to any of the n places, place 2's to any of the n − 1 still free, down to one for the last. Each chain of choices gives one shuffle and no shuffle twice, so the counts multiply: 3 × 2 × 1 = 6, then 24 and 120.

```mermaid
%%{init: {"theme": "base", "themeVariables": {"xyChart": {"backgroundColor": "#fffaf0", "titleColor": "#1d1d1d", "xAxisLabelColor": "#1d1d1d", "xAxisTitleColor": "#1d1d1d", "xAxisTickColor": "#1d1d1d", "xAxisLineColor": "#1d1d1d", "yAxisLabelColor": "#1d1d1d", "yAxisTitleColor": "#1d1d1d", "yAxisTickColor": "#1d1d1d", "yAxisLineColor": "#1d1d1d", "plotColorPalette": "#e76f51, #2a9d8f, #264653"}}}}%%
xychart-beta
    title "How many shuffles, by how many places"
    x-axis "Places being shuffled, n" [1, 2, 3, 4, 5]
    y-axis "Number of shuffles" 0 --> 130
    line [1, 2, 6, 24, 120]
```

The line counts shuffles: 1 of one place, then 2, 6, 24, 120.

### Step 3: order matters, and three cards already show it

Through rt, t going first: 1 to 2, then 2 to 3; 2 to 1, then 1 to 2; 3 stays, then 3 to 1 — destinations 3, 2, 1, the swap (1 3). The same tracing through tr gives 1, 3, 2, the swap (2 3). A group whose operation never minds the order is **commutative**; $`S_3`$ is the smallest that is not.

### Step 4: cycles come from following one place round

Follow the arrows from any place: 1 to 2, 2 to 3, 3 to 1. The places are finite, so the trail must revisit one, and since each place receives one card only, the first revisit is the start: the trail closes into a loop, a **cycle**.

Start again at an unused place, and the new cycle shares nothing with the old — so every shuffle splits into cycles with no place in common, which is what cycle notation writes. Reversing its arrows undoes a cycle: the undo of (1 2 3) is (1 3 2).

### Step 5: swaps, and why even or odd never changes

A cycle of k places is k − 1 swaps: hold its first place and swap it with the second, then the third. For (1 2 3) that is (1 3)(1 2), right-hand swap first. Summed over the cycles, fixed places costing nothing, that is the formula above: r is 3 − 1 = 2 swaps, t is 3 − 2 = 1. That many swaps always work, and no shorter chain exists (stated, not proved here).

No shuffle has only one swap count: repeat a swap and nothing moves, so a chain can always be padded by two. What survives is even or odd — the shuffle's **parity**.

<details>
<summary>Detailed proof: no shuffle is both even and odd</summary>

Count the **out-of-order pairs** in a destination list: a larger destination standing left of a smaller one. The list 2, 3, 1 has two; the list 1, 2, 3 has none.

Swapping two neighbouring entries changes only their own comparison, so the count moves by exactly 1. Swapping two entries j places apart takes 2j − 1 neighbour swaps, j out and j − 1 back: odd either way, so every swap flips the count between even and odd.

The do-nothing list starts at zero, even, so the count is even exactly when the chain of swaps was even in length. And the count belongs to the finished list, not the chain: two chains ending at one shuffle agree.

</details>

Out-of-order pairs are a second road to the label: r has two, so it is even; the code checks both roads across all 24 shuffles of four places.

Lengths add when chains join, so even with even is even. The even shuffles close under the operation and hold each other's undos. They form a group inside $`S_n`$, the **alternating group**, exactly half of it from two places up: in $`S_3`$, e with (1 2 3) and (1 3 2).

Written as +1 for even and −1 for odd, the label multiplies when shuffles compose. A map that respects the operation like this is a homomorphism, the subject of [Homomorphisms and isomorphisms](05-homomorphisms-and-isomorphisms.md).

<details>
<summary>Every finite group is a group of shuffles</summary>

Cayley's theorem: each member of a finite group shuffles the group's own member list, so a group with n members sits inside $`S_n`$.

</details>

---

## Worked numbers, by hand

The three cards, then a square tile set down eight ways — four turns, four flips — corners labelled 1 to 4.

| Step | Arithmetic | Value |
| --- | --- | --- |
| shuffles of three cards | 3 × 2 × 1 | **6** |
| swap then shift, rt | 1→2→3; 2→1→2; 3→3→1 | **(1 3)** |
| shift then swap, tr | 1→2→1; 2→3→3; 3→1→2 | **(2 3)** |
| r as swaps, then by out-of-order pairs | 3 places − 1 cycle; 2 before 1, 3 before 1 | 2, **even** |
| the tile's corner shuffles, then its rigid ones | 4 × 3 × 2 × 1, then those keeping neighbours | 24, of which **8** |

Two orders, two different shuffles. Only 8 of the 24 corner rearrangements survive lifting the tile: a rigid move leaves neighbours neighbouring.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Reading rt from the left | (2 3) | that is tr; the right-hand shuffle goes first |
| Calling (1 2 3) odd because three is odd | odd | it is 2 swaps; (1 2 3 4) is the odd one, at 3 |
| Every corner shuffle taken for a symmetry | 24 for 8 | 16 of them would bend the square |

The code prints all three.

---

## Code, from first principles, and it actually runs

A shuffle is a list of destinations: entry number i says where the card in place i goes. Every answer comes by two roads sharing no arithmetic. The count: list every shuffle, against multiplying n down to 1. The label: out-of-order pairs, against places minus cycles. The tile: turns and flips, against filtering the 24 corner shuffles for neighbour-keeping ones.

### Python

```python
# Permutations -- the check behind the card.  Nothing is imported.  A shuffle of n
# places is a list of destinations: entry i says where the card lying in place i
# goes.  Composition does the right-hand shuffle first, so rt means t and then r.
# Every number quoted on the card is printed here, and each answer is reached by
# two roads: the count by listing every shuffle and by multiplying n down to 1,
# the even-or-odd label by out-of-order pairs and by places minus cycles, the
# square's symmetries by the turn-and-flip rule and by keeping corner neighbours.
def all_shuffles(n):                   # road one to the count: pick unused places
    def grow(used):
        if len(used) == n: return [tuple(used)]
        return [s for d in range(1, n + 1) if d not in used for s in grow(used + [d])]
    return grow([])
def multiply_down(n):                  # road two to the count: n x (n - 1) x ... x 1
    total = 1
    for k in range(2, n + 1): total = total * k
    return total
def compose(a, b): return tuple(a[j - 1] for j in b)          # do b first, then a
def undo(a): return tuple(a.index(i) + 1 for i in range(1, len(a) + 1))
def cycles(a):                         # follow each place until it comes back
    seen, out = set(), []
    for start in range(1, len(a) + 1):
        if start in seen: continue
        cyc, j = [], start
        while j not in seen:
            cyc.append(j); seen.add(j); j = a[j - 1]
        out.append(cyc)
    return out
def name(a):                           # cycle notation, single places left out
    return "".join("(" + " ".join(str(x) for x in c) + ")" for c in cycles(a) if len(c) > 1) or "e"
def out_of_order(a):                   # pairs of places standing in the wrong order
    return sum(1 for i in range(len(a)) for j in range(i + 1, len(a)) if a[i] > a[j])
def swaps(a): return len(a) - len(cycles(a))                  # places minus cycles
def parity(a): return "odd" if swaps(a) % 2 else "even"
def row(a): return " ".join(str(x) for x in a)

s3, s4 = all_shuffles(3), all_shuffles(4)
e, r, t, four = (1, 2, 3), (2, 3, 1), (2, 1, 3), (2, 3, 4, 1)
print("the six shuffles of three cards: destinations, cycle name, even or odd")
for p in s3:
    print(f"  {row(p)}  {name(p):<9}{parity(p)}")
print(f"swap then shift, rt: destinations {row(compose(r, t))} = {name(compose(r, t))}")
print(f"shift then swap, tr: destinations {row(compose(t, r))} = {name(compose(t, r))}")
print(f"the undo of r: destinations {row(undo(r))} = {name(undo(r))}")
print(f"r as swaps: 3 places minus {len(cycles(r))} cycle = {swaps(r)} swaps, {parity(r)}")
print(f"out-of-order pairs in {row(r)}: {out_of_order(r)}, so {parity(r)}")
counts = [len(all_shuffles(k)) for k in range(1, 6)]
print("shuffles of 1, 2, 3, 4, 5 places: " + ", ".join(str(c) for c in counts))
print(f"S_3 splits: even {sum(1 for p in s3 if swaps(p) % 2 == 0)}, "
      f"odd {sum(1 for p in s3 if swaps(p) % 2)}")
print(f"the four-cycle {name(four)}: {swaps(four)} swaps, {parity(four)}")
tile = {tuple((s * i + k) % 4 + 1 for i in range(4)) for s in (1, -1) for k in range(4)}
rigid = {p for p in s4 if all((p[(i + 1) % 4] - p[i]) % 4 in (1, 3) for i in range(4))}
print(f"corner shuffles of the square: {len(s4)}; rigid symmetries among them: {len(tile)}")
print(f"the list 2 2 1 is a shuffle: {'yes' if len(set((2, 2, 1))) == 3 else 'no'}")
assert counts == [multiply_down(k) for k in range(1, 6)]
assert all(out_of_order(p) % 2 == swaps(p) % 2 for p in s4)
assert compose(r, t) == (3, 2, 1) and compose(t, r) == (1, 3, 2) and undo(r) == (3, 1, 2)
assert all(compose(p, undo(p)) == e and all(compose(p, q) in s3 for q in s3) for p in s3) and tile == rigid
print("ALL CHECKS PASS")
```

**Ran 2026-09-14 on macOS, Python 3.14.6, standard library only. All checks passed. Output, pasted from the run:**

```
the six shuffles of three cards: destinations, cycle name, even or odd
  1 2 3  e        even
  1 3 2  (2 3)    odd
  2 1 3  (1 2)    odd
  2 3 1  (1 2 3)  even
  3 1 2  (1 3 2)  even
  3 2 1  (1 3)    odd
swap then shift, rt: destinations 3 2 1 = (1 3)
shift then swap, tr: destinations 1 3 2 = (2 3)
the undo of r: destinations 3 1 2 = (1 3 2)
r as swaps: 3 places minus 1 cycle = 2 swaps, even
out-of-order pairs in 2 3 1: 2, so even
shuffles of 1, 2, 3, 4, 5 places: 1, 2, 6, 24, 120
S_3 splits: even 3, odd 3
the four-cycle (1 2 3 4): 3 swaps, odd
corner shuffles of the square: 24; rigid symmetries among them: 8
the list 2 2 1 is a shuffle: no
ALL CHECKS PASS
```

### Rust

Same rows, built with `rustc --edition 2021 -O`.

```rust
// Permutations -- the same check as the Python, in Rust.  No crates.  A shuffle of n
// places is a list of destinations: entry i says where the card lying in place i goes.
// Composition does the right-hand shuffle first, so rt means t and then r.  Each answer
// is reached by two roads: the count by listing every shuffle and by multiplying n down
// to 1, the even-or-odd label by out-of-order pairs and by places minus cycles, the
// square's symmetries by the turn-and-flip rule and by keeping corner neighbours.
use std::collections::HashSet;
fn all_shuffles(n: usize) -> Vec<Vec<usize>> {     // road one: pick unused places
    fn grow(n: usize, used: Vec<usize>, out: &mut Vec<Vec<usize>>) {
        if used.len() == n { out.push(used); return; }
        for d in 1..=n {
            if !used.contains(&d) { let mut next = used.clone(); next.push(d); grow(n, next, out); }
        }
    }
    let (mut out, start) = (vec![], vec![]);
    grow(n, start, &mut out);
    out
}
fn multiply_down(n: usize) -> usize {              // road two: n x (n - 1) x ... x 1
    let mut total = 1;
    for k in 2..=n { total = total * k; }
    total
}
fn compose(a: &[usize], b: &[usize]) -> Vec<usize> { b.iter().map(|&j| a[j - 1]).collect() }
fn undo(a: &[usize]) -> Vec<usize> {               // the shuffle that puts cards back
    (1..=a.len()).map(|i| a.iter().position(|&j| j == i).unwrap() + 1).collect() }
fn cycles(a: &[usize]) -> Vec<Vec<usize>> {        // follow each place until it returns
    let (mut seen, mut out) = (vec![false; a.len() + 1], vec![]);
    for start in 1..=a.len() {
        if seen[start] { continue; }
        let (mut cyc, mut j) = (vec![], start);
        while !seen[j] { cyc.push(j); seen[j] = true; j = a[j - 1]; }
        out.push(cyc);
    }
    out
}
fn row(a: &[usize]) -> String {
    a.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(" ")
}
fn name(a: &[usize]) -> String {                   // cycle notation, single places out
    let text: String = cycles(a).iter().filter(|c| c.len() > 1)
        .map(|c| format!("({})", row(c))).collect::<Vec<_>>().join("");
    if text.is_empty() { "e".to_string() } else { text }
}
fn out_of_order(a: &[usize]) -> usize {            // pairs standing in the wrong order
    (0..a.len()).map(|i| (i + 1..a.len()).filter(|&j| a[i] > a[j]).count()).sum()
}
fn swaps(a: &[usize]) -> usize { a.len() - cycles(a).len() }    // places minus cycles
fn parity(a: &[usize]) -> &'static str { if swaps(a) % 2 == 1 { "odd" } else { "even" } }
fn main() {
    let (s3, s4) = (all_shuffles(3), all_shuffles(4));
    let (e, r, t, four) = (vec![1, 2, 3], vec![2, 3, 1], vec![2, 1, 3], vec![2, 3, 4, 1]);
    println!("the six shuffles of three cards: destinations, cycle name, even or odd");
    for p in &s3 { println!("  {}  {:<9}{}", row(p), name(p), parity(p)); }
    println!("swap then shift, rt: destinations {} = {}", row(&compose(&r, &t)), name(&compose(&r, &t)));
    println!("shift then swap, tr: destinations {} = {}", row(&compose(&t, &r)), name(&compose(&t, &r)));
    println!("the undo of r: destinations {} = {}", row(&undo(&r)), name(&undo(&r)));
    println!("r as swaps: 3 places minus {} cycle = {} swaps, {}", cycles(&r).len(), swaps(&r), parity(&r));
    println!("out-of-order pairs in {}: {}, so {}", row(&r), out_of_order(&r), parity(&r));
    let counts: Vec<usize> = (1..=5).map(|k| all_shuffles(k).len()).collect();
    println!("shuffles of 1, 2, 3, 4, 5 places: {}",
             counts.iter().map(|c| c.to_string()).collect::<Vec<_>>().join(", "));
    println!("S_3 splits: even {}, odd {}", s3.iter().filter(|p| swaps(p) % 2 == 0).count(),
             s3.iter().filter(|p| swaps(p) % 2 == 1).count());
    println!("the four-cycle {}: {} swaps, {}", name(&four), swaps(&four), parity(&four));
    let mut tile: HashSet<Vec<usize>> = HashSet::new();
    for s in [1_i32, -1] { for k in 0..4 {
        tile.insert((0..4).map(|i| ((s * i + k).rem_euclid(4) + 1) as usize).collect());
    } }
    let rigid: HashSet<Vec<usize>> = s4.iter()
        .filter(|p| (0..4).all(|i| [1, 3].contains(&((p[(i + 1) % 4] + 4 - p[i]) % 4)))).cloned().collect();
    println!("corner shuffles of the square: {}; rigid symmetries among them: {}", s4.len(), tile.len());
    let distinct: HashSet<usize> = [2, 2, 1].into_iter().collect();
    println!("the list 2 2 1 is a shuffle: {}", if distinct.len() == 3 { "yes" } else { "no" });
    assert!(counts == (1..=5).map(multiply_down).collect::<Vec<usize>>());
    assert!(s4.iter().all(|p| out_of_order(p) % 2 == swaps(p) % 2));
    assert!(compose(&r, &t) == vec![3, 2, 1] && compose(&t, &r) == vec![1, 3, 2] && undo(&r) == vec![3, 1, 2]);
    assert!(s3.iter().all(|p| compose(p, &undo(p)) == e && s3.iter().all(|q| s3.contains(&compose(p, q)))) && tile == rigid);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-09-14 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
the six shuffles of three cards: destinations, cycle name, even or odd
  1 2 3  e        even
  1 3 2  (2 3)    odd
  2 1 3  (1 2)    odd
  2 3 1  (1 2 3)  even
  3 1 2  (1 3 2)  even
  3 2 1  (1 3)    odd
swap then shift, rt: destinations 3 2 1 = (1 3)
shift then swap, tr: destinations 1 3 2 = (2 3)
the undo of r: destinations 3 1 2 = (1 3 2)
r as swaps: 3 places minus 1 cycle = 2 swaps, even
out-of-order pairs in 2 3 1: 2, so even
shuffles of 1, 2, 3, 4, 5 places: 1, 2, 6, 24, 120
S_3 splits: even 3, odd 3
the four-cycle (1 2 3 4): 3 swaps, odd
corner shuffles of the square: 24; rigid symmetries among them: 8
the list 2 2 1 is a shuffle: no
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves the main claims for any finite number of labelled places, and checks the three-card and tile numbers.

- Shuffles compose into shuffles, the do-nothing shuffle is one, bracketing never matters, and every shuffle has an undo: a group.
- n places have exactly n × (n − 1) × … × 1 shuffles (with 0! = 1 for zero places).
- Two chains of swaps giving the same shuffle are both even or both odd in length.
- From three places up, some two shuffles give different results in the two orders.
- On three cards, rt is (1 3), tr is (2 3), and the undo of r is (1 3 2).
- r is two swaps and even, with two out-of-order pairs; t is odd; the four-cycle (1 2 3 4) is odd.
- One to five places give 1, 2, 6, 24 and 120 shuffles; $`S_3`$ has 3 even ones.
- Exactly 8 of the tile's 24 corner shuffles keep neighbours neighbouring, and 2, 2, 1 is not a shuffle.

The parity match over all four-place shuffles and the tile's turns and flips are left to the Python and Rust checks; the minimality of the fewest-swaps formula is stated without proof.

```lean
-- Permutations: the one-to-one and onto rearrangements of n labelled places compose into rearrangements, each has an undo, there are n! of them, no rearrangement is both an even and an odd number of swaps, and from three places up the order of composing matters, with the card's three-card and four-corner numbers checked.
import Mathlib.Data.Finite.Perm
import Mathlib.Data.Fintype.Perm
import Mathlib.GroupTheory.Perm.Sign
import Mathlib.GroupTheory.SpecificGroups.Alternating
import Mathlib.Logic.Equiv.Fin.Rotate
import Mathlib.Tactic.NormNum

/-- The card's main claim, for any finite collection `α` of labelled places, a shuffle being a
rule `f : α → α` that is one to one and onto.
Doing one shuffle and then another gives a shuffle; the do-nothing rule is a shuffle; grouping
three shuffles either way gives the same shuffle; every shuffle has an undo that is itself a
shuffle and cancels it from either side. So the shuffles form a group under composition, the
symmetric group, and there are exactly `n! = n × (n − 1) × ⋯ × 1` of them when `α` has `n`
members. -/
theorem shuffles_form_symmetric_group_of_size_factorial {α : Type*} [Finite α] :
    (∀ f g : α → α, Function.Bijective f → Function.Bijective g →
        Function.Bijective (g ∘ f)) ∧
      Function.Bijective (id : α → α) ∧
      (∀ f g h : α → α, (h ∘ g) ∘ f = h ∘ (g ∘ f)) ∧
      (∀ f : α → α, Function.Bijective f →
        ∃ g : α → α, Function.Bijective g ∧ g ∘ f = id ∧ f ∘ g = id) ∧
      Nat.card {f : α → α // Function.Bijective f} = (Nat.card α).factorial := by
  classical
  have : Fintype α := Fintype.ofFinite α
  refine ⟨fun f g hf hg => hg.comp hf, Function.bijective_id, fun f g h => rfl, ?_, ?_⟩
  · intro f hf
    refine ⟨(Equiv.ofBijective f hf).symm, (Equiv.ofBijective f hf).symm.bijective, ?_, ?_⟩
    · funext x
      exact (Equiv.ofBijective f hf).symm_apply_apply x
    · funext x
      exact (Equiv.ofBijective f hf).apply_symm_apply x
  · let e : Equiv.Perm α ≃ {f : α → α // Function.Bijective f} :=
      { toFun := fun σ => ⟨σ, σ.bijective⟩
        invFun := fun f => Equiv.ofBijective f.1 f.2
        left_inv := fun σ => by ext; rfl
        right_inv := fun f => by apply Subtype.ext; rfl }
    rw [← Nat.card_congr e, Nat.card_eq_fintype_card, Fintype.card_perm,
      Nat.card_eq_fintype_card]

/-- No shuffle is both even and odd: if one shuffle of the finite places `α` is written as a
chain of swaps in two ways, the two chains are both even in length or both odd. -/
theorem no_shuffle_is_both_even_and_odd {α : Type*} [Fintype α] [DecidableEq α]
    (l l' : List (Equiv.Perm α)) (hl : ∀ τ ∈ l, τ.IsSwap) (hl' : ∀ τ ∈ l', τ.IsSwap)
    (h : l.prod = l'.prod) :
    Even l.length ↔ Even l'.length := by
  have h1 := Equiv.Perm.sign_prod_list_swap hl
  have h2 := Equiv.Perm.sign_prod_list_swap hl'
  rw [h] at h1
  have h3 : ((-1 : ℤˣ)) ^ l.length = (-1) ^ l'.length := h1.symm.trans h2
  have hne : (-1 : ℤˣ) ≠ 1 := by decide
  rw [← neg_one_pow_eq_one_iff_even hne, ← neg_one_pow_eq_one_iff_even hne, h3]

/-- Order is part of the answer: as soon as there are at least three labelled places, some two
shuffles give different results when done in the two orders. -/
theorem shuffle_order_matters_from_three_places {α : Type*} [Finite α]
    (h : 3 ≤ Nat.card α) :
    ∃ σ τ : Equiv.Perm α, σ * τ ≠ τ * σ := by
  classical
  have : Fintype α := Fintype.ofFinite α
  rw [Nat.card_eq_fintype_card] at h
  obtain ⟨e⟩ : Nonempty (Fin 3 ↪ α) := Function.Embedding.nonempty_of_card_le (by simpa using h)
  have hab : e 0 ≠ e 1 := fun h => by simpa using e.injective h
  have hbc : e 1 ≠ e 2 := fun h => by simpa using e.injective h
  refine ⟨Equiv.swap (e 0) (e 1), Equiv.swap (e 1) (e 2), fun H => ?_⟩
  have := congrArg (fun p : Equiv.Perm α => p (e 0)) H
  have hac : e 0 ≠ e 2 := fun h => by simpa using e.injective h
  simp [Equiv.swap_apply_of_ne_of_ne, hab, hbc, hac, hac.symm] at this

-- Places 1, 2, 3 on the card are 0, 1, 2 here. `r` shifts each card one place along, (1 2 3);
-- `t` swaps places 1 and 2, (1 2). In `r * t` the right-hand shuffle `t` goes first.
-- Shuffles of 1, 2, 3, 4, 5 places: 1, 2, 6, 24, 120, and n! gives the same counts.
example : Fintype.card (Equiv.Perm (Fin 1)) = 1 ∧ Fintype.card (Equiv.Perm (Fin 2)) = 2 ∧
    Fintype.card (Equiv.Perm (Fin 3)) = 6 ∧ Fintype.card (Equiv.Perm (Fin 4)) = 24 ∧
    Fintype.card (Equiv.Perm (Fin 5)) = 120 := by
  decide
example : Nat.factorial 3 = 3 * 2 * 1 ∧ Nat.factorial 3 = 6 ∧ Nat.factorial 4 = 24 ∧
    Nat.factorial 5 = 120 := by
  decide
-- r has destinations 2, 3, 1 and t has destinations 2, 1, 3.
example : (finRotate 3 0, finRotate 3 1, finRotate 3 2) = (1, 2, 0) := by decide
example : (Equiv.swap (0 : Fin 3) 1 0, Equiv.swap (0 : Fin 3) 1 1, Equiv.swap (0 : Fin 3) 1 2) =
    (1, 0, 2) := by
  decide
-- Swap then shift, rt, is (1 3); shift then swap, tr, is (2 3).
example : finRotate 3 * Equiv.swap 0 1 = Equiv.swap 0 2 := by decide
example : Equiv.swap 0 1 * finRotate 3 = Equiv.swap 1 2 := by decide
example : finRotate 3 * Equiv.swap 0 1 ≠ Equiv.swap 0 1 * finRotate 3 := by decide
-- The seven starts in place 1: t then r takes it to place 3, r then t brings it to place 1.
example : (finRotate 3 * Equiv.swap 0 1 : Equiv.Perm (Fin 3)) 0 = 2 ∧
    (Equiv.swap 0 1 * finRotate 3 : Equiv.Perm (Fin 3)) 0 = 0 := by
  decide
-- The undo of r has destinations 3, 1, 2: the cycle (1 3 2).
example : ((finRotate 3)⁻¹ 0, (finRotate 3)⁻¹ 1, (finRotate 3)⁻¹ 2) = (2, 0, 1) := by decide
-- r is the two swaps (1 3)(1 2), right-hand swap first, so it is even; t is one swap, odd.
example : finRotate 3 = Equiv.swap 0 2 * Equiv.swap 0 1 := by decide
example : Equiv.Perm.sign (finRotate 3) = 1 ∧ Equiv.Perm.sign (Equiv.swap (0 : Fin 3) 1) = -1 := by
  decide
-- Out-of-order pairs in the list 2, 3, 1: two.
example : ((Finset.univ : Finset (Fin 3 × Fin 3)).filter
    (fun p => p.1 < p.2 ∧ finRotate 3 p.2 < finRotate 3 p.1)).card = 2 := by
  decide
-- S_3 splits into 3 even and 3 odd shuffles: the even ones are e, (1 2 3), (1 3 2).
example : Fintype.card (alternatingGroup (Fin 3)) = 3 := by decide
-- The four-cycle (1 2 3 4) is three swaps, odd.
example : Equiv.Perm.sign (finRotate 4) = -1 := by decide
-- The square tile: of its 24 corner shuffles, 8 keep neighbouring corners neighbouring.
example : ((Finset.univ : Finset (Equiv.Perm (Fin 4))).filter
    (fun p => ∀ i : Fin 4, p (i + 1) - p i = 1 ∨ p (i + 1) - p i = 3)).card = 8 := by
  decide
-- The list 2, 2, 1 is not a shuffle.
example : ¬ Function.Bijective (![1, 1, 0] : Fin 3 → Fin 3) := by decide

#print axioms shuffles_form_symmetric_group_of_size_factorial
#print axioms no_shuffle_is_both_even_and_odd
#print axioms shuffle_order_matters_from_three_places
```

**Checked 2026-11-11 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'shuffles_form_symmetric_group_of_size_factorial' depends on axioms: [propext, Classical.choice, Quot.sound]
'no_shuffle_is_both_even_and_odd' depends on axioms: [propext, Classical.choice, Quot.sound]
'shuffle_order_matters_from_three_places' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> Guess first, then run it. An assert stops the program when a number comes out wrong; all four are pinned to the cards and the tile.
> - **Break the swap count.** Add 1 to the result of `swaps`. Every label flips and the second assert stops it: out-of-order pairs still call (1 2 3) even.
> - **Break the counting.** In `multiply_down`, add k instead of multiplying by it. The counts drift to 1, 3, 6, 10, 15 and the first assert stops it.
> - **Loosen the tile's rule.** Allow a corner gap of 2 in `rigid`. Shuffles that fold the square get in, the two roads part, and the last assert stops it.

---

## The usual mistake

> [!warning]
> **Reading the bottom row as "which card sits here" rather than "where this card goes".** The list 2, 3, 1 says place 1's card goes to place 2, not that card 2 sits in place 1. Read as occupants it names the undo, (1 3 2), reversing every product with it.
>
> - **Multiplying left to right.** The right-hand shuffle goes first, so rt is (1 3). From the left out comes (2 3), the other product.
> - **Hearing "odd" in a cycle's length.** A cycle of three places is two swaps, even. The cycle (1 2 3 4) is three swaps, odd.
> - **Hunting for a single swap count.** There is none: any chain can be padded by the same swap twice.

---

## Where you meet it in real life

- **Sorting.** A routine that swaps neighbours pays one swap per out-of-order pair: the proof's count is the sort's workload.
- **Puzzles.** Each slide of a sliding-tile puzzle swaps a tile with the blank, and returning the blank home takes an even number of slides, so the numbered tiles are shuffled evenly. Prise two tiles out and swap them: that target is odd, so no slides reach it.
- **Symmetry and determinants.** Label a shape's corners and each rigid motion becomes a shuffle — the tile's 8 turns and flips among 24 corner shuffles; counting with symmetry is [Group actions](08-group-actions-and-counting.md). A determinant's signs are this same label ([Determinants](../05-Solving%20Systems/04-determinants.md): the number that says how much a square matrix stretches signed area or volume).

> **Say it back**
> A permutation rearranges labelled places, each sending its card to one place and receiving one, so it can be undone. One after another gives another permutation, so the collection is a group: the symmetric group, with n! members (six for three cards). Order matters: swap then shift is (1 3), the other order (2 3). Following one place round cuts a shuffle into cycles, a cycle of k places being k − 1 swaps — the fewest, though only even-or-odd is fixed.

---

## What this builds on

- [Groups](01-groups.md): the four rules checked here, closure to undo.
- [One-to-one and onto](../../01-Foundations/08-Relations%20and%20Functions/04-injective-surjective-bijective.md): one-to-one and onto, the undo's conditions.
- [Composing functions](../../01-Foundations/08-Relations%20and%20Functions/03-composition.md): one function after another, right to left.

## Where this goes next

- [Cosets and Lagrange's theorem](04-cosets-and-lagranges-theorem.md): the next card; why a subgroup's size, like 3 of 6 or 8 of 24, always divides a finite group's.
- [Homomorphisms and isomorphisms](05-homomorphisms-and-isomorphisms.md): maps that respect the operation, like the +1 or −1 parity label.
- [Group actions](08-group-actions-and-counting.md): using a group of moves to count arrangements that symmetry merges.
- [Why there is no quintic formula](../10-For%20the%20Curious/02-why-no-quintic-formula.md): why the shuffles of five roots block a formula in roots for degree five.
- [Derangements](../../04-Combinatorics%20and%20graphs/04-Inclusion-Exclusion%20and%20Pigeonhole/02-derangements.md): shuffles leaving nothing in its own place.
- [Counting shuffles by their loops](../../04-Combinatorics%20and%20graphs/08-Partitions/05-permutations-by-cycles.md): how many shuffles split into cycles of each given set of lengths.
- [Computing a Galois group](../../21-Algebraic%20and%20analytic%20number%20theory/05-Fields%20and%20Galois%20Theory/06-computing-a-galois-group.md): finding which shuffles of a polynomial's roots keep all algebraic rules between them.
- [Solvable by radicals](../../21-Algebraic%20and%20analytic%20number%20theory/05-Fields%20and%20Galois%20Theory/07-solvability-by-radicals-and-the-quintic.md): which polynomial equations have a formula built from arithmetic and roots (radicals).
- [A_n is simple for n at least 5](13-simplicity-of-alternating-groups.md): from five places up, the even shuffles cannot be collapsed partway into a smaller group, blocking a quintic formula.
- [Polya counting](../../04-Combinatorics%20and%20graphs/02-Repeats%2C%20Groups%20and%20Double%20Counting/06-polya-enumeration.md): record each move's cycles in one polynomial, the cycle index, and substitute colours to count patterns by type.
- [Operads](../../24-Computability%20and%20complexity/08-Categories%20in%20Depth/07-operads.md): operations with many inputs, plugged into one another, and the algebras they describe.
- [Coxeter groups](../../23-Differential%20geometry%20and%20Lie%20groups/11-Geometric%20Group%20Theory/11-coxeter-groups.md): groups generated by mirrors with (s_i s_j)^m = 1, where a word's length counts the walls crossed, and the group is finite exactly when its cosine matrix is positive definite.
- [Primitive permutation groups](../../21-Algebraic%20and%20analytic%20number%20theory/10-Finite%20and%20Abelian%20Groups%20in%20Depth/04-primitive-permutation-groups-and-blocks.md): a transitive group that keeps no nontrivial system of blocks, and Jordan's theorem that a primitive group with a 3-cycle contains A_n.
- [The Schreier-Sims algorithm](../../21-Algebraic%20and%20analytic%20number%20theory/10-Finite%20and%20Abelian%20Groups%20in%20Depth/05-schreier-sims-algorithm.md): the order of a permutation group from its generators, by a chain of point stabilisers.
- [The Weyl group and the Bruhat decomposition](../../22-Algebraic%20geometry/11-Algebraic%20Groups/08-weyl-group-and-bruhat-decomposition.md): GL_n over a field is the disjoint union of the double cosets B w B, one for each permutation matrix w.
- [Rings with a polynomial identity](../../22-Algebraic%20geometry/12-Noncommutative%20Rings/14-polynomial-identity-rings-and-amitsur-levitzki.md): every commutative ring satisfies xy - yx = 0, and the n by n matrices over a commutative ring satisfy the standard identity of degree 2n (Amitsur-Levitzki).

The 3 even shuffles sit inside the 6 of $`S_3`$, and the tile's 8 rigid moves inside the 24 corner shuffles: each subgroup's size divides the group's. Is that always so? The next card, [Cosets and Lagrange's theorem](04-cosets-and-lagranges-theorem.md), proves it is.

---

## Sources

Verified 14 Sep 2026: every link below resolves to the publisher's page.

- Judson, Thomas W. *Abstract Algebra: Theory and Applications*, chapter 5, "Permutation Groups." [Publisher page](https://scholarworks.sfasu.edu/ebooks/23/). Cycles, swaps and parity.
- O'Connor, J. J., and E. F. Robertson. "The Development of Group Theory." MacTutor, University of St Andrews. [History topic](https://mathshistory.st-andrews.ac.uk/HistTopics/Development_group_theory/). Cauchy's 1844 memoir, where cycle notation begins.
- Milne, J. S. *Group Theory*, course notes. [Author's page](https://www.jmilne.org/math/CourseNotes/GT.pdf). The symmetric group, swaps, the sign.

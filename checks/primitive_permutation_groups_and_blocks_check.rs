// Primitive permutation groups and blocks -- the same check as the Python, in Rust.
// No crates.  A permutation of n points is a Vec p with p[i] the image of point i
// (points 0..n-1 here, printed as 1..n).  Blocks are found twice: by testing every
// subset against every move (road one), and from the subgroups that sit between a
// point stabiliser and the group (road two).
use std::collections::BTreeSet;
type Perm = Vec<usize>;
type Group = BTreeSet<Perm>;

fn mul(p: &Perm, q: &Perm) -> Perm { q.iter().map(|&x| p[x]).collect() } // p after q
fn id(n: usize) -> Perm { (0..n).collect() }

fn closure(gens: &[Perm]) -> Group {               // every product of the generators
    let e = id(gens[0].len());
    let (mut group, mut todo) = (Group::new(), vec![e.clone()]);
    group.insert(e);
    while let Some(g) = todo.pop() {
        for s in gens {
            let h = mul(s, &g);
            if group.insert(h.clone()) { todo.push(h) }
        }
    }
    group
}

fn cyc(n: usize, cycles: &[&[usize]]) -> Perm {    // a permutation from 1-based cycles
    let mut p = id(n);
    for c in cycles {
        for i in 0..c.len() { p[c[i] - 1] = c[(i + 1) % c.len()] - 1 }
    }
    p
}

fn even(p: &Perm) -> bool {                        // parity by out-of-order pairs
    let mut k = 0;
    for i in 0..p.len() { for j in i + 1..p.len() { if p[i] > p[j] { k += 1 } } }
    k % 2 == 0
}

fn yn(claim: bool) -> &'static str { if claim { "yes" } else { "no" } }
fn show(points: &BTreeSet<usize>) -> String {
    let v: Vec<String> = points.iter().map(|x| (x + 1).to_string()).collect();
    format!("{{{}}}", v.join(", "))
}

fn subsets_with_0(n: usize) -> Vec<BTreeSet<usize>> { // sizes 2..n-1, in Python's order
    let mut out = Vec::new();
    for k in 2..n {
        let mut c: Vec<usize> = (1..k).collect();
        loop {
            out.push(std::iter::once(0).chain(c.iter().copied()).collect());
            let mut i = k - 1;
            while i > 0 && c[i - 1] == n - k + i { i -= 1 }
            if i == 0 { break }
            c[i - 1] += 1;
            for j in i..k - 1 { c[j] = c[j - 1] + 1 }
        }
    }
    out
}

fn image(g: &Perm, b: &BTreeSet<usize>) -> BTreeSet<usize> { b.iter().map(|&x| g[x]).collect() }
fn blocks_by_test(g: &Group, n: usize) -> Vec<BTreeSet<usize>> { // road one
    subsets_with_0(n).into_iter().filter(|b| g.iter().all(|x| {
        let gb = image(x, b);
        gb == *b || gb.is_disjoint(b)
    })).collect()
}

fn blocks_by_subgroups(g: &Group, n: usize) -> Vec<(BTreeSet<usize>, usize, usize)> { // road two
    let stab = g.iter().filter(|x| x[0] == 0).count();
    let mut out = Vec::new();
    for t in subsets_with_0(n) {
        let h: Group = g.iter().filter(|x| t.contains(&x[0])).cloned().collect();
        if h.iter().all(|a| h.iter().all(|b| h.contains(&mul(a, b)))) { out.push((t, h.len(), stab)) }
    }
    out
}

fn transitive(g: &Group, n: usize) -> bool { g.iter().map(|x| x[0]).collect::<BTreeSet<_>>().len() == n }
fn two_transitive(g: &Group, n: usize) -> bool {
    g.iter().map(|x| (x[0], x[1])).collect::<BTreeSet<_>>().len() == n * (n - 1)
}

fn normal_closures(g: &Group) -> Vec<Group> {      // smallest normal subgroup holding each g
    let n = g.iter().next().unwrap().len();
    let inv = |x: &Perm| g.iter().find(|h| mul(x, h) == id(n)).unwrap().clone();
    g.iter().filter(|x| **x != id(n)).map(|x| {
        let gens: Vec<Perm> = g.iter().map(|y| mul(&mul(y, x), &inv(y))).collect::<Group>().into_iter().collect();
        closure(&gens)
    }).collect()
}

fn three_cycles(g: &Group) -> usize {
    g.iter().filter(|x| (0..x.len()).filter(|&i| x[i] != i).count() == 3 && mul(x, &mul(x, x)) == id(x.len())).count()
}

fn all_perms(n: usize) -> Vec<Perm> {              // every shuffle of n points
    if n == 0 { return vec![vec![]] }
    let mut out = Vec::new();
    for p in all_perms(n - 1) {
        for i in 0..n { let mut q = p.clone(); q.insert(i, n - 1); out.push(q) }
    }
    out
}

fn main() {
    let d4 = closure(&[cyc(4, &[&[1, 2, 3, 4]]), cyc(4, &[&[2, 4]])]);
    let s4 = closure(&[cyc(4, &[&[1, 2, 3, 4]]), cyc(4, &[&[1, 2]])]);
    let d5 = closure(&[cyc(5, &[&[1, 2, 3, 4, 5]]), cyc(5, &[&[2, 5], &[3, 4]])]);
    let j = closure(&[cyc(5, &[&[1, 2, 3, 4, 5]]), cyc(5, &[&[1, 2, 3]])]);
    let w = closure(&[cyc(6, &[&[1, 2, 3]]), cyc(6, &[&[1, 2]]), cyc(6, &[&[1, 4], &[2, 5], &[3, 6]])]);
    let groups: Vec<(&str, &Group, usize)> = vec![("D4 on the square", &d4, 4), ("S4", &s4, 4),
        ("D5 on the pentagon", &d5, 5), ("<(1 2 3 4 5), (1 2 3)>", &j, 5), ("S3 wr S2", &w, 6)];
    println!("group                    | order | transitive | 2-transitive | blocks with 1 | primitive");
    let mut verdict = Vec::new();
    for (name, g, n) in &groups {
        let road1 = blocks_by_test(g, *n);
        let road2 = blocks_by_subgroups(g, *n);
        assert!(road1 == road2.iter().map(|r| r.0.clone()).collect::<Vec<_>>()); // two roads agree
        assert!(road2.iter().all(|(t, _, s)| { let gb: Group = g.iter().filter(|x| image(x, t) == *t).cloned().collect();
            gb == g.iter().filter(|x| t.contains(&x[0])).cloned().collect::<Group>() && gb.len() == t.len() * s })); // |B| = [G_B : G_1]
        let prim = transitive(g, *n) && road1.is_empty();
        verdict.push(prim);
        let bl: Vec<String> = road1.iter().map(show).collect();
        let bl = if bl.is_empty() { "none".to_string() } else { bl.join(", ") };
        println!("{:24} | {:5} | {:10} | {:12} | {:13} | {}", name, g.len(), yn(transitive(g, *n)),
                 yn(two_transitive(g, *n)), bl, yn(prim));
        for (t, h, s) in &road2 {
            println!("  block {} <-> subgroup of order {} over the stabiliser's {}: index {}", show(t), h, s, h / s);
        }
    }
    let sys4: BTreeSet<BTreeSet<usize>> = d4.iter().map(|g| [g[0], g[2]].into_iter().collect()).collect();
    println!("D4's block system, the orbit of {{1, 3}}: {}", sys4.iter().map(show).collect::<Vec<_>>().join(", "));
    let blk: BTreeSet<usize> = [0, 2].into_iter().collect();
    let (st1, stb) = (d4.iter().filter(|g| g[0] == 0).count(), d4.iter().filter(|g| image(g, &blk) == blk).count());
    println!("in D4: stabiliser of corner 1 has {} members; stabiliser of the block {{1, 3}} has {}", st1, stb);
    let r2 = closure(&[cyc(4, &[&[1, 3], &[2, 4]])]);
    let orb = |x: usize| -> BTreeSet<usize> { r2.iter().map(|g| g[x]).collect() };
    println!("D4's normal subgroup {{e, (1 3)(2 4)}}: orbits {}, {}", show(&orb(0)), show(&orb(1)));
    for (name, g, n) in &groups[1..4] {
        let ncs = normal_closures(g);
        let sizes: BTreeSet<usize> = ncs.iter().map(|x| x.len()).collect();
        let all_t = ncs.iter().all(|x| transitive(x, *n));
        println!("{}: normal closures of size {:?}, all transitive: {}", name, sizes.iter().collect::<Vec<_>>(), yn(all_t));
        assert!(all_t);                                  // primitive => normal is transitive
    }
    let a5: Group = all_perms(5).into_iter().filter(even).collect();
    println!("Jordan: <(1 2 3 4 5), (1 2 3)> has {} members; all even: {} | even shuffles of 5: {} | equal: {}",
             j.len(), yn(j.iter().all(even)), a5.len(), yn(j == a5));
    let share1 = closure(&[cyc(5, &[&[1, 2, 3]]), cyc(5, &[&[3, 4, 5]])]);
    let share2 = closure(&[cyc(5, &[&[1, 2, 3]]), cyc(5, &[&[2, 3, 4]])]);
    println!("two 3-cycles sharing one point generate {} | sharing two points: {}", share1.len(), share2.len());
    let quintic = closure(&[cyc(5, &[&[1, 2, 3, 4, 5]]), cyc(5, &[&[1, 2]])]);
    let all5 = all_perms(5).len();
    let a6 = all_perms(6).iter().filter(|p| even(p)).count();
    println!("5-cycle and a swap (primitive, prime degree) generate {} | all shuffles of 5: {}", quintic.len(), all5);
    println!("drop primitive, S3 wr S2: has (1 2 3): {} | order {} against A6's {} | holds (1 2 4): {}",
             yn(w.contains(&cyc(6, &[&[1, 2, 3]]))), w.len(), a6, yn(w.contains(&cyc(6, &[&[1, 2, 4]]))));
    println!("drop the 3-cycle, D5: primitive {} | 3-cycles {} | order {} against {}",
             yn(verdict[2]), three_cycles(&d5), d5.len(), a5.len());
    let c3 = closure(&[cyc(5, &[&[1, 2, 3]])]);
    println!("drop transitive, <(1 2 3)> on 5 points: transitive {} | order {}", yn(transitive(&c3, 5)), c3.len());
    assert!(d4.len() == 8 && d5.len() == 10 && s4.len() == 24 && w.len() == 72 && (st1, stb) == (2, 4)); // orders against counts
    assert!(j == a5 && share1.len() == 60 && share2.len() == 12 && quintic.len() == all5);
    assert!(verdict == vec![false, true, true, true, false]);
    assert!(groups.iter().map(|(_, g, n)| two_transitive(g, *n)).collect::<Vec<_>>() == vec![false, true, false, true, false]);
    assert!(three_cycles(&d5) == 0 && !w.contains(&cyc(6, &[&[1, 2, 4]])) && !transitive(&c3, 5));
    println!("ALL CHECKS PASS");
}

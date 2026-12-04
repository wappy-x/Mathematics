// Gabriel's theorem -- the same check as the Python, in Rust.  No crates.
// A quiver is (vertex count, list of arrows (tail, head)).  Three roads to the
// indecomposables: search the box for d >= 0 with q(d) = 1; close the simple
// roots under reflections; count representations over F_p by Burnside's lemma.
use std::collections::HashSet;
type Quiver = (usize, Vec<(usize, usize)>);
type V = Vec<i64>;

fn q(qv: &Quiver, d: &[i64]) -> i64 {                 // the Tits form
    d.iter().map(|x| x * x).sum::<i64>() - qv.1.iter().map(|&(a, b)| d[a] * d[b]).sum::<i64>()
}
fn chain(n: usize) -> Quiver { (n, (0..n - 1).map(|i| (i, i + 1)).collect()) }
fn dn(n: usize) -> Quiver { let mut a: Vec<_> = (0..n - 2).map(|i| (i, i + 1)).collect(); a.push((n - 1, n - 3)); (n, a) }
fn en(n: usize) -> Quiver { let mut a: Vec<_> = (0..n - 2).map(|i| (i, i + 1)).collect(); a.push((2, n - 1)); (n, a) }
fn s(d: &[i64]) -> String {
    if d.iter().any(|&x| x < 0) { return format!("-{}", s(&d.iter().map(|x| -x).collect::<V>())); }
    d.iter().map(|x| x.to_string()).collect()
}
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn join(ds: &[V], sep: &str) -> String { ds.iter().map(|d| s(d)).collect::<Vec<_>>().join(sep) }
fn by_height(v: &mut Vec<V>) { v.sort_by(|x, y| x.iter().sum::<i64>().cmp(&y.iter().sum::<i64>()).then(y.cmp(x))) }
fn boxx(n: usize, top: i64) -> Vec<V> {               // every d with entries 0..top
    let mut out: Vec<V> = vec![vec![]];
    for _ in 0..n {
        out = out.iter().flat_map(|d| (0..=top).map(move |v| { let mut e = d.clone(); e.push(v); e })).collect();
    }
    out
}
fn roots_search(qv: &Quiver, top: i64) -> Vec<V> {    // road 1: d >= 0 with q(d) = 1
    let mut r: Vec<V> = boxx(qv.0, top).into_iter().filter(|d| q(qv, d) == 1).collect();
    by_height(&mut r); r
}
fn reflect(qv: &Quiver, d: &[i64], i: usize) -> V {   // s_i: d_i -> neighbours - d_i
    let nb: i64 = qv.1.iter().map(|&(a, b)| if a == i { d[b] } else if b == i { d[a] } else { 0 }).sum();
    let mut e = d.to_vec(); e[i] = nb - d[i]; e
}
fn roots_reflect(qv: &Quiver) -> Vec<V> {             // road 2: reflect the simple roots
    let n = qv.0;
    let mut found: HashSet<V> = (0..n).map(|i| (0..n).map(|j| (i == j) as i64).collect()).collect();
    let mut todo: Vec<V> = found.iter().cloned().collect();
    while let Some(d) = todo.pop() {
        for i in 0..n {
            let e = reflect(qv, &d, i);
            if e.iter().all(|&x| x >= 0) && found.insert(e.clone()) { todo.push(e) }
        }
    }
    let mut r: Vec<V> = found.into_iter().collect();
    by_height(&mut r); r
}
fn minors(qv: &Quiver) -> V {                         // leading minors of 2I - A - A^T
    let n = qv.0;
    let mut m: Vec<V> = (0..n).map(|i| (0..n).map(|j| 2 * (i == j) as i64).collect()).collect();
    for &(a, b) in &qv.1 { m[a][b] -= 1; m[b][a] -= 1; }
    let (mut prev, mut out) = (1i64, vec![]);
    for k in 0..n {                                   // Bareiss: exact integer steps
        out.push(m[k][k]);
        for i in k + 1..n {
            for j in k + 1..n { m[i][j] = (m[i][j] * m[k][k] - m[i][k] * m[k][j]) / prev; }
        }
        prev = m[k][k];
    }
    out
}
fn mul(a: &[i64], b: &[i64], r: usize, k: usize, c: usize, p: i64) -> V {
    (0..r * c).map(|x| (0..k).map(|l| a[(x / c) * k + l] * b[l * c + x % c]).sum::<i64>() % p).collect()
}
fn invertible(a: &[i64], m: usize, p: i64) -> bool {  // Gaussian elimination over F_p
    let mut mm: Vec<V> = (0..m).map(|i| a[i * m..(i + 1) * m].to_vec()).collect();
    for c in 0..m {
        let piv = match (c..m).find(|&r| mm[r][c] != 0) { Some(r) => r, None => return false };
        mm.swap(c, piv);
        let mut inv = 1;
        for _ in 0..p - 2 { inv = inv * mm[c][c] % p }
        for r in c + 1..m {
            let f = mm[r][c] * inv % p;
            for j in 0..m { mm[r][j] = ((mm[r][j] - f * mm[c][j]) % p + p) % p }
        }
    }
    true
}
fn classes(qv: &Quiver, d: &[i64], p: i64) -> i64 {   // road 3: orbits of GL(d) on Rep(Q, d)
    let du: Vec<usize> = d.iter().map(|&x| x as usize).collect();
    let mats: Vec<Vec<V>> = qv.1.iter().map(|&(a, b)| boxx(du[a] * du[b], p - 1)).collect();
    let mut tuples: Vec<Vec<V>> = vec![vec![]];
    for &x in &du {
        let gl: Vec<V> = boxx(x * x, p - 1).into_iter().filter(|g| invertible(g, x, p)).collect();
        tuples = tuples.iter().flat_map(|t| gl.iter().map(move |g| { let mut u = t.clone(); u.push(g.clone()); u })).collect();
    }
    let mut total = 0;
    for g in &tuples {                                // Burnside: average the fixed points
        let mut fix = 1;
        for (k, &(a, b)) in qv.1.iter().enumerate() {
            fix *= mats[k].iter().filter(|m| mul(&g[b], m, du[b], du[b], du[a], p) == mul(m, &g[a], du[b], du[a], du[a], p)).count() as i64;
        }
        total += fix;
    }
    total / tuples.len() as i64
}
fn splittings(d: &[i64], roots: &[V], i: usize) -> i64 {  // multisets of roots adding to d
    if d.iter().all(|&x| x == 0) || i == roots.len() { return d.iter().all(|&x| x == 0) as i64; }
    let rest: V = d.iter().zip(&roots[i]).map(|(x, y)| x - y).collect();
    splittings(d, roots, i + 1) + if rest.iter().all(|&x| x >= 0) { splittings(&rest, roots, i) } else { 0 }
}
fn main() {
    let (a3, a3b, d4): (Quiver, Quiver, Quiver) = (chain(3), (3, vec![(0, 1), (2, 1)]), (4, vec![(0, 1), (2, 1), (3, 1)]));
    let (kron, d4x): (Quiver, Quiver) = ((2, vec![(0, 1), (0, 1)]), (5, vec![(0, 1), (2, 1), (3, 1), (4, 1)]));
    let (r3, r4) = (roots_search(&a3, 2), roots_search(&d4, 3));
    println!("house quiver 1 -> 2 -> 3: paths e1 e2 e3 a b ba = {}, the triangular 3 x 3 matrices", 3 + 2 + 1);
    println!("A_3 roots by search: {} -> {}", join(&r3, " "), r3.len());
    println!("A_3 q at 111, 101, 121: {}, {}, {}", q(&a3, &[1, 1, 1]), q(&a3, &[1, 0, 1]), q(&a3, &[1, 2, 1]));
    let refl: Vec<String> = r3.iter().map(|d| format!("{}->{}", s(d), s(&reflect(&a3, d, 2)))).collect();
    println!("s_3 at the sink 3: {}", refl.join(", "));
    let ar: Vec<(Vec<V>, Vec<V>)> = vec![(vec![vec![0, 0, 1], vec![0, 1, 0]], vec![vec![0, 1, 1]]),
        (vec![vec![0, 1, 1], vec![1, 1, 0]], vec![vec![1, 1, 1], vec![0, 1, 0]]), (vec![vec![0, 1, 0], vec![1, 0, 0]], vec![vec![1, 1, 0]])];
    for (ends, mid) in &ar {
        let add = |ds: &Vec<V>| -> V { (0..3).map(|j| ds.iter().map(|d| d[j]).sum()).collect() };
        println!("almost split sequence: ends {}, middle {}: equal sums {}", join(ends, " + "), join(mid, " + "), yn(add(ends) == add(mid)));
    }
    println!("D_4 roots (centre second): {} -> {}, q({}) = {}", join(&r4, " "), r4.len(), s(&r4[11]), q(&d4, &r4[11]));
    let mut counts = vec![];
    let fam: Vec<(&str, Quiver, i64)> = vec![("A_1", chain(1), 2), ("A_2", chain(2), 2), ("A_3", chain(3), 2), ("A_4", chain(4), 2),
        ("A_5", chain(5), 2), ("A_6", chain(6), 2), ("D_4", dn(4), 2), ("D_5", dn(5), 2), ("D_6", dn(6), 2), ("D_7", dn(7), 2),
        ("E_6", en(6), 6), ("E_7", en(7), 6), ("E_8", en(8), 6)];
    for (name, qv, top) in &fam {
        let (a, b, m, n) = (roots_search(qv, *top), roots_reflect(qv), minors(qv), qv.0 as i64);
        let formula = if name.starts_with('A') { (n * (n + 1) / 2).to_string() } else if name.starts_with('D') { (n * (n - 1)).to_string() } else { "-".to_string() };
        println!("{}: search {}, reflection {}, formula {}, top {}, minors {:?}", name, a.len(), b.len(), formula, s(&b[b.len() - 1]), m);
        let mut intervals: Vec<V> = vec![];
        for i in 0..n { for k in i + 1..=n { intervals.push((0..n).map(|j| (i <= j && j < k) as i64).collect()) } }
        by_height(&mut intervals);
        assert!(a == b && m.iter().all(|&x| x > 0) && (formula == "-" || formula == a.len().to_string()) && (!name.starts_with('A') || a == intervals));
        counts.push(a.len());
    }
    let ext: Vec<(&str, Quiver, V)> = vec![("Kronecker", kron.clone(), vec![1, 1]), ("four lines", d4x.clone(), vec![1, 2, 1, 1, 1]),
        ("E~_6", (7, vec![(0, 1), (1, 2), (2, 3), (3, 4), (2, 5), (5, 6)]), vec![1, 2, 3, 2, 1, 2, 1]),
        ("E~_7", (8, { let mut a: Vec<_> = (0..6).map(|i| (i, i + 1)).collect(); a.push((3, 7)); a }), vec![1, 2, 3, 4, 3, 2, 1, 2]),
        ("E~_8", (9, { let mut a: Vec<_> = (0..7).map(|i| (i, i + 1)).collect(); a.push((2, 8)); a }), vec![2, 4, 6, 5, 4, 3, 2, 1, 3])];
    for (name, qv, dl) in &ext {
        let m = minors(qv);
        println!("{}: q({}) = {}, minors {:?}", name, s(dl), q(qv, dl), m);
        assert!(q(qv, dl) == 0 && m[m.len() - 1] == 0 && m[..m.len() - 1].iter().all(|&x| x > 0));
    }
    println!("Tits count dim Rep, dim GL, q:");
    for (name, qv, d) in [("A_3 111", &a3, vec![1, 1, 1]), ("D_4 1211", &d4, vec![1, 2, 1, 1]),
                          ("Kronecker 11", &kron, vec![1, 1]), ("four lines 12111", &d4x, vec![1, 2, 1, 1, 1])] {
        let (rep, gl): (i64, i64) = (qv.1.iter().map(|&(a, b)| d[a] * d[b]).sum(), d.iter().map(|x| x * x).sum());
        println!("  {}: {}, {}, {}", name, rep, gl, gl - rep);
    }
    println!("iso classes over F_p by Burnside against splittings into roots:");
    for (name, qv, d, p) in [("A_3", &a3, vec![1, 1, 1], 2), ("A_3", &a3, vec![1, 2, 1], 2), ("A_3", &a3, vec![2, 2, 2], 2),
        ("1->2<-3", &a3b, vec![1, 1, 1], 2), ("1->2<-3", &a3b, vec![1, 2, 1], 3), ("D_4", &d4, vec![1, 2, 1, 1], 2),
        ("D_4", &d4, vec![1, 2, 1, 1], 3), ("D_4", &d4, vec![1, 2, 2, 1], 2)] {
        let (c, sp) = (classes(qv, &d, p), splittings(&d, &roots_search(qv, *d.iter().max().unwrap()), 0));
        println!("  {} {} over F_{}: {} classes, {} splittings", name, s(&d), p, c, sp);
        assert!(c == sp);                             // Gabriel plus Krull-Schmidt, by brute force
    }
    let (k2, k3, k5) = (classes(&kron, &[1, 1], 2), classes(&kron, &[1, 1], 3), classes(&kron, &[1, 1], 5));
    let (f2, f3) = (classes(&d4x, &[1, 2, 1, 1, 1], 2), classes(&d4x, &[1, 2, 1, 1, 1], 3));
    let neg = boxx(3, 2).iter().filter(|d| q(&a3, &d.iter().map(|x| x - 1).collect::<V>()) == 1).count();
    println!("mistake 1, negative vectors allowed: {} solutions of q = 1 for A_3, not 6", neg);
    println!("mistake 2, Kronecker 11 over F_2, F_3, F_5: {}, {}, {} classes, splittings {}", k2, k3, k5,
             splittings(&[1, 1], &[vec![1, 0], vec![0, 1]], 0));
    println!("mistake 3, four lines 12111 over F_2 and F_3: {} and {} classes, splittings {}", f2, f3,
             splittings(&[1, 2, 1, 1, 1], &roots_search(&d4x, 2), 0));
    assert!(r3 == vec![vec![1, 0, 0], vec![0, 1, 0], vec![0, 0, 1], vec![1, 1, 0], vec![0, 1, 1], vec![1, 1, 1]]);
    assert!(counts[10..] == [36, 63, 120] && r4.len() == 12 && r4[11] == vec![1, 2, 1, 1]);
    assert!(neg == 12 && (k2, k3, k5) == (4, 5, 7) && f3 > f2);
    println!("ALL CHECKS PASS");
}

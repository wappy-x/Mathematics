// Homotopy pushouts -- the check behind the card.  std only, no crates.
// A space is a finite list of simplices: a tuple of vertices plus a tag, so two
// triangles may share one rim.  Homology is computed over the integers by Smith
// normal form, written out.  Other roads: the Euler characteristic with the pieces
// counted, Mayer-Vietoris, and an explicit cycle; the nerve of 0 < 1 < 2, counted
// with its degenerate simplices, checks the cells.
use std::collections::{BTreeMap, BTreeSet};
type S = (Vec<usize>, &'static str);
type K = BTreeSet<S>;
const E: &str = "";

fn face(k: &K, s: &S, i: usize) -> S { // face i: drop vertex i, keep the tag if that face has it
    let mut sub = s.0.clone();
    sub.remove(i);
    let t = (sub.clone(), s.1);
    if k.contains(&t) { t } else { (sub, E) }
}
fn cells(k: &K, d: usize, sub: &K) -> Vec<S> {
    k.iter().filter(|s| s.0.len() == d + 1 && !sub.contains(*s)).cloned().collect()
}
fn bd(k: &K, d: usize, sub: &K) -> Vec<Vec<i64>> { // boundary matrix C_d -> C_(d-1), relative to sub
    let (rows, cols) = (cells(k, d - 1, sub), cells(k, d, sub));
    let mut m = vec![vec![0i64; cols.len()]; rows.len()];
    for (c, s) in cols.iter().enumerate() {
        for i in 0..=d {
            if let Some(r) = rows.iter().position(|x| *x == face(k, s, i)) {
                m[r][c] += if i % 2 == 0 { 1 } else { -1 };
            }
        }
    }
    m
}
fn divisors(m: Vec<Vec<i64>>) -> Vec<i64> { // Smith normal form: the nonzero diagonal, made positive
    let mut a: Vec<Vec<i64>> = m.into_iter().filter(|r| r.iter().any(|&x| x != 0)).collect();
    let mut out = vec![];
    while !a.is_empty() && !a[0].is_empty() {
        let mut best: Option<(i64, usize, usize)> = None;
        for (r, row) in a.iter().enumerate() {
            for (c, &x) in row.iter().enumerate() {
                if x != 0 && best.map_or(true, |b| (x.abs(), r, c) < b) { best = Some((x.abs(), r, c)); }
            }
        }
        let Some((_, r, c)) = best else { break };
        a.swap(0, r);
        for row in a.iter_mut() { row.swap(0, c); }
        for r in 1..a.len() {
            let q = a[r][0].div_euclid(a[0][0]);
            for c in 0..a[0].len() { let y = a[0][c]; a[r][c] -= q * y; }
        }
        for c in 1..a[0].len() {
            let q = a[0][c].div_euclid(a[0][0]);
            for row in a.iter_mut() { let y = row[0]; row[c] -= q * y; }
        }
        if a[1..].iter().any(|row| row[0] != 0) || a[0][1..].iter().any(|&x| x != 0) { continue; }
        let p = a[0][0];
        if let Some(b) = (1..a.len()).find(|&r| a[r][1..].iter().any(|&x| x % p != 0)) {
            for c in 0..a[0].len() { let y = a[b][c]; a[0][c] += y; }
            continue;
        }
        out.push(p.abs());
        a = a[1..].iter().map(|row| row[1..].to_vec()).collect();
    }
    out
}
fn top(k: &K) -> usize { k.iter().map(|s| s.0.len()).max().unwrap() - 1 }
fn homology(k: &K, sub: &K) -> Vec<(i64, Vec<i64>)> {
    let t = top(k);
    let dv: Vec<Vec<i64>> = (0..t + 2).map(|d| if d > 0 { divisors(bd(k, d, sub)) } else { vec![] }).collect();
    (0..=t).map(|d| (cells(k, d, sub).len() as i64 - dv[d].len() as i64 - dv[d + 1].len() as i64,
        dv[d + 1].iter().cloned().filter(|&x| x > 1).collect())).collect()
}
fn show(h: &[(i64, Vec<i64>)]) -> String {
    h.iter().map(|(b, tor)| {
        let mut p: Vec<String> = (0..*b).map(|_| "Z".to_string()).collect();
        p.extend(tor.iter().map(|t| format!("Z/{}", t)));
        if p.is_empty() { "0".to_string() } else { p.join(" + ") }
    }).collect::<Vec<_>>().join(", ")
}
fn counts(k: &K) -> Vec<i64> { (0..=top(k)).map(|d| cells(k, d, &K::new()).len() as i64).collect() }
fn euler(c: &[i64]) -> i64 { c.iter().enumerate().map(|(d, x)| if d % 2 == 0 { *x } else { -*x }).sum() }
fn pieces(k: &K) -> i64 { // connected pieces: each corner takes the least label along edges
    let mut lab: BTreeMap<usize, usize> = k.iter().filter(|s| s.0.len() == 1).map(|s| (s.0[0], s.0[0])).collect();
    for _ in 0..lab.len() { for s in k.iter().filter(|s| s.0.len() == 2) { let m = lab[&s.0[0]].min(lab[&s.0[1]]); lab.insert(s.0[0], m); lab.insert(s.0[1], m); } }
    lab.iter().filter(|(v, l)| v == l).count() as i64
}
fn fmt(v: &[i64]) -> String { format!("[{}]", v.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(", ")) }
fn all_faces(v: &[usize], tag: &'static str) -> K { // a simplex with all its faces; only the top one tagged
    let n = v.len();
    (1..1usize << n).map(|m| ((0..n).filter(|k| m >> k & 1 == 1).map(|k| v[k]).collect(),
        if m == (1 << n) - 1 { tag } else { E })).collect()
}
fn sphere(n: usize) -> K { // boundary of the simplex on n + 2 vertices
    (0..n + 2).flat_map(|k| all_faces(&(0..n + 2).filter(|&x| x != k).collect::<Vec<_>>(), E)).collect()
}
fn cone(k: &K, a: usize) -> K { // join every simplex to a new last vertex a
    let mut out = k.clone();
    out.insert((vec![a], E));
    for s in k { let mut v = s.0.clone(); v.push(a); out.insert((v, E)); }
    out
}
fn mono(k: usize) -> Vec<Vec<usize>> { // order-preserving maps [k] -> [2], as tuples
    if k == 0 { return (0..3).map(|a| vec![a]).collect(); }
    mono(k - 1).into_iter().flat_map(|t| { let l = t[t.len() - 1];
        (l..3).map(move |b| { let mut u = t.clone(); u.push(b); u }) }).collect()
}
fn distinct(t: &[usize]) -> usize { t.iter().collect::<BTreeSet<_>>().len() }
fn betti(h: &[(i64, Vec<i64>)]) -> Vec<i64> { h.iter().map(|x| x.0).collect() }

fn main() {
    let none = K::new();
    let s1 = sphere(1);
    let mut dn = s1.clone(); dn.insert((vec![0, 1, 2], "N"));
    let mut ds = s1.clone(); ds.insert((vec![0, 1, 2], "S"));
    let s2: K = dn.union(&ds).cloned().collect(); // the pushout of D <- S1 -> D
    let pt: K = [(vec![0], E)].into_iter().collect();
    println!("circle S1, the rim of the nerve's triangle: cells {}; H = {}", fmt(&counts(&s1)), show(&homology(&s1, &none)));
    println!("disc D: cells {}; H = {}; point: H = {}", fmt(&counts(&dn)), show(&homology(&dn, &none)), show(&homology(&pt, &none)));
    println!("ordinary pushout point <- S1 -> point: cells {}; H = {}; Euler {}", fmt(&counts(&pt)), show(&homology(&pt, &none)), euler(&counts(&pt)));
    let (c, h) = (counts(&s2), homology(&s2, &none));
    println!("homotopy pushout D <- S1 -> D: cells {}; H = {}", fmt(&c), show(&h));
    let r2 = euler(&c) - pieces(&s2) + pieces(&s1) - 1; // rank H_2 = chi - rank H_0 + rank H_1; H_1 by Mayer-Vietoris
    println!("  Euler road: from cells {}, pieces {}, rank H_1 by Mayer-Vietoris {}, so rank H_2 = {}", euler(&c), pieces(&s2), pieces(&s1) - 1, r2);
    let bvec = |s: S| -> BTreeMap<Vec<usize>, i64> {
        (0..3).map(|i| (face(&s2, &s, i).0, if i % 2 == 0 { 1 } else { -1 })).collect() };
    let (bn, bs) = (bvec((vec![0, 1, 2], "N")), bvec((vec![0, 1, 2], "S")));
    let z: Vec<i64> = cells(&s2, 1, &none).iter()
        .map(|e| bn.get(&e.0).copied().unwrap_or(0) - bs.get(&e.0).copied().unwrap_or(0)).collect();
    println!("  boundary of each triangle: (1, 2) - (0, 2) + (0, 1); boundary of N - S: {}", fmt(&z));
    let hr = homology(&dn, &s1);
    println!("one leg replaced, H(D, S1), the disc with its rim crushed: {}", show(&hr));
    let cy = [[0, 1, 3], [1, 3, 4], [1, 2, 4], [2, 4, 5], [0, 2, 5], [0, 3, 5]];
    let mut tu2 = K::new();
    for t in cy.iter() {
        tu2.extend(all_faces(t, E));
        let mut u: Vec<usize> = t.iter().map(|&x| if x > 2 { x + 3 } else { x }).collect();
        u.sort();
        tu2.extend(all_faces(&u, E));
    }
    let hc = homology(&tu2, &none);
    println!("wrong replacement, S1 -> cylinder, glued twice: cells {}; H = {}; Euler {}", fmt(&counts(&tu2)), show(&hc), euler(&counts(&tu2)));
    let mut susp = vec![];
    for n in 0..3 {
        let x: K = cone(&sphere(n), 100).union(&cone(&sphere(n), 101)).cloned().collect();
        let (hs, hx) = (homology(&sphere(n), &none), homology(&x, &none));
        let rs: Vec<i64> = hs.iter().enumerate().map(|(d, b)| b.0 - (d == 0) as i64).collect();
        let rx: Vec<i64> = hx.iter().enumerate().map(|(d, b)| b.0 - (d == 0) as i64).collect();
        let mut up = vec![0]; up.extend(rs);
        susp.push(rx == up);
        println!("point <- S{} -> point, homotopy pushout: cells {}; H = {}; reduced H(X) is reduced H(S{}) one step up: {}",
            n, fmt(&counts(&x)), show(&hx), n, if rx == up { "yes" } else { "no" });
    }
    let tot: Vec<i64> = (0..3).map(|k| mono(k).len() as i64).collect();
    let rim: Vec<i64> = (0..3).map(|k| mono(k).iter().filter(|t| distinct(t) < 3).count() as i64).collect();
    let push: Vec<i64> = tot.iter().zip(&rim).map(|(a, b)| 2 * a - b).collect(); // |A| + |B| - |S|
    let nd: Vec<i64> = (0..3).map(|k| {
        let f = mono(k).iter().filter(|t| distinct(t) == k + 1).count() as i64;
        2 * f - if k + 1 < 3 { f } else { 0 } }).collect();
    println!("nerve of 0<1<2, all simplices {}; its rim {}; levelwise pushout {}", fmt(&tot), fmt(&rim), fmt(&push));
    println!("nondegenerate simplices of the pushout {}; Euler {}; with degenerate ones counted {}", fmt(&nd), euler(&nd), euler(&push));
    let mut pt3 = homology(&pt, &none); pt3.extend(vec![(0, vec![]), (0, vec![])]);
    assert!(homology(&dn, &none) == pt3); // D -> point: same homology
    assert!(h == vec![(1, vec![]), (0, vec![]), (1, vec![])] && r2 == h[2].0 && pieces(&s2) == h[0].0); // Smith form against Euler
    assert!(homology(&pt, &none) == vec![(1, vec![])] && h[2].0 == 1); // 0 against Z
    assert!(z == vec![0, 0, 0] && cells(&s2, 3, &none).is_empty() && h[2].0 >= 1); // an explicit cycle
    let rh: Vec<i64> = h.iter().enumerate().map(|(d, b)| b.0 - (d == 0) as i64).collect();
    assert!(betti(&hr) == vec![0, 0, 1] && rh == vec![0, 0, 1]);
    assert!(betti(&hc) == vec![1, 1, 0] && susp.iter().all(|&b| b)); // Mayer-Vietoris
    assert!(nd == c && push == vec![3, 6, 11] && euler(&push) == 8 && euler(&push) != euler(&nd));
    println!("ALL CHECKS PASS");
}

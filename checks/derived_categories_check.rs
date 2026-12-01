// Derived categories -- the check behind the card.  Rust std only, no crates.
// Every number on the card is printed here.  Minors, ranks, chain maps, homotopies
// and carry rules are written out; nothing used knows homology or Ext.
use std::collections::BTreeSet;
type M = Vec<Vec<i64>>;

fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn det(m: &M) -> i64 {                                  // Laplace expansion, small integer matrices
    if m.is_empty() { return 1; }
    (0..m.len()).map(|j| (if j % 2 == 0 { 1 } else { -1 }) * m[0][j]
        * det(&m[1..].iter().map(|r| r.iter().enumerate().filter(|(k, _)| *k != j).map(|(_, &x)| x).collect()).collect())).sum()
}
fn subsets(n: usize, k: usize, s: usize) -> Vec<Vec<usize>> {  // k-element index lists from s..n-1
    if k == 0 { return vec![vec![]]; }
    (s..n).flat_map(|i| subsets(n, k - 1, i + 1).into_iter().map(move |t| [vec![i], t].concat())).collect()
}
fn factors(m: &M) -> Vec<i64> {                         // invariant factors: d_k = gcd of k-by-k minors
    let (mut out, mut prev) = (vec![], 1);
    let cols = if m.is_empty() { 0 } else { m[0].len() };
    for k in 1..=m.len().min(cols) {
        let mut g = 0;
        for r in subsets(m.len(), k, 0) { for c in subsets(cols, k, 0) {
            g = gcd(g, det(&r.iter().map(|&i| c.iter().map(|&j| m[i][j]).collect()).collect()));
        } }
        if g == 0 { break; }
        out.push(g / prev); prev = g;
    }
    out
}
fn rank_mod(m: &M, p: i64) -> i64 {                     // rank over F_p by row reduction
    let mut a: M = m.iter().map(|r| r.iter().map(|x| x.rem_euclid(p)).collect()).collect();
    let mut rk = 0;
    let cols = if a.is_empty() { 0 } else { a[0].len() };
    for c in 0..cols {
        let piv = match (rk..a.len()).find(|&i| a[i][c] != 0) { Some(i) => i, None => continue };
        a.swap(rk, piv);
        let mut inv = 1; for _ in 0..p - 2 { inv = inv * a[rk][c] % p; }
        a[rk] = a[rk].iter().map(|x| x * inv % p).collect();
        for i in 0..a.len() { if i != rk && a[i][c] != 0 {
            let (f, row) = (a[i][c], a[rk].clone());
            a[i] = a[i].iter().zip(row.iter()).map(|(x, y)| (x - f * y).rem_euclid(p)).collect();
        } }
        rk += 1;
    }
    rk as i64
}
fn mul(a: &M, b: &M) -> M { (0..a.len()).map(|i| (0..b[0].len()).map(|j| (0..b.len()).map(|k| a[i][k] * b[k][j]).sum()).collect()).collect() }
fn roofs(m: i64, n: i64) -> i64 {   // Hom_K([Z -m-> Z], N[1]), N = Z/n, or Z on [-40, 40] if n = 0: f ~ f + m h; count classes
    let e: Vec<i64> = if n > 0 { (0..n).collect() } else { (-40..=40).collect() };
    e.iter().map(|&f| e.iter().map(|&h| if n > 0 { (f + m * h) % n } else { f + m * h }).filter(|&v| v >= 0).min().unwrap()).collect::<BTreeSet<_>>().len() as i64
}
fn grp_maps(a: i64, b: i64) -> Vec<i64> {   // images of 1 under group maps Z/a -> Z/b; b = 0 is Z on [-40, 40]; Z/1 is 0
    (if b > 0 { 0..b } else { -40..41 }).filter(|&g| if b > 0 { a * g % b == 0 } else { a * g == 0 }).collect()
}
fn carry_rules(m: usize, n: usize) -> i64 {   // extensions of Z/m by Z/n: symmetric normalised cocycles / coboundaries
    let mut pairs = vec![]; for a in 1..m { for b in a..m { pairs.push((a, b)); } }
    let val = |f: &Vec<usize>, a: usize, b: usize| -> i64 {
        if a == 0 || b == 0 { 0 } else { f[pairs.iter().position(|&q| q == (a.min(b), a.max(b))).unwrap()] as i64 } };
    let coc = (0..n.pow(pairs.len() as u32)).filter(|code| {
        let f: Vec<usize> = (0..pairs.len()).map(|i| code / n.pow(i as u32) % n).collect();
        (0..m * m * m).all(|q| { let (a, b, c) = (q / (m * m), q / m % m, q % m);
            (val(&f, a, b) + val(&f, (a + b) % m, c) - val(&f, b, c) - val(&f, a, (b + c) % m)).rem_euclid(n as i64) == 0 })
    }).count() as i64;
    let cob: BTreeSet<Vec<usize>> = (0..n.pow(m as u32 - 1)).map(|code| {
        let g: Vec<usize> = (0..m).map(|i| if i == 0 { 0 } else { code / n.pow(i as u32 - 1) % n }).collect();
        pairs.iter().map(|&(a, b)| (g[a] + g[b] + n - g[(a + b) % m]) % n).collect() }).collect();
    coc / cob.len() as i64
}
fn v(x: &[i64]) -> String { format!("[{}]", x.iter().map(|y| y.to_string()).collect::<Vec<_>>().join(", ")) }
fn mm(x: &M) -> String { format!("[{}]", x.iter().map(|r| v(r)).collect::<Vec<_>>().join(", ")) }
fn tf(b: bool) -> &'static str { if b { "True" } else { "False" } }

fn z_complex(d1: &M, d2: &M, show: bool) -> Vec<(i64, Vec<i64>, Vec<i64>)> {  // homology from minors; Hom_D two ways
    let dims = [1i64, 2, 2];
    let maps: Vec<M> = vec![vec![vec![0]], d2.clone(), d1.clone(), vec![vec![0, 0]]];   // zero maps at both ends
    let mut h: Vec<(i64, Vec<i64>)> = vec![];
    for i in 0..3 {
        let (fin, fout) = (factors(&maps[i]), factors(&maps[i + 1]));
        h.push((dims[i] - fin.len() as i64 - fout.len() as i64, fin.iter().cloned().filter(|&e| e > 1).collect()));
        if show { println!("  H^{}: free rank {}, torsion {}", i as i64 - 2, h[i].0, v(&h[i].1)); }
    }
    let mut rows = vec![];
    for p in [2i64, 3] {
        let direct: Vec<i64> = (0..3).map(|n| dims[2 - n] - rank_mod(&maps[2 - n], p) - rank_mod(&maps[3 - n], p)).collect();
        let cnt = |t: &Vec<i64>| t.iter().filter(|&&e| e % p == 0).count() as i64;
        let split: Vec<i64> = (0..3).map(|n| h[2 - n].0 + cnt(&h[2 - n].1) + if n > 0 { cnt(&h[3 - n].1) } else { 0 }).collect();
        rows.push((p, direct, split));
    }
    rows
}
fn amul(u: (i64, i64), w: (i64, i64)) -> (i64, i64) { (u.0 * w.0 % 2, (u.0 * w.1 + u.1 * w.0) % 2) }   // x^2 = 0
fn x_times(w: (i64, i64)) -> (i64, i64) { amul((0, 1), w) }
fn ev(r: (i64, i64), w: (i64, i64)) -> i64 { (r.0 * w.0 + r.1 * w.1) % 2 }   // the F2-linear map r : A -> F2 at w
fn proj(w: (i64, i64)) -> i64 { w.0 }                    // A -> F2 = A/xA
fn hom_dims(l: i64, top: i64, s: i64) -> Vec<i64> {      // H^n Hom([A -x-> ... -x-> A] with l terms, F2)
    (0..=top).map(|n| (if n < l { 1 } else { 0 }) - (if 0 < n && n < l { s } else { 0 }) - (if n < l - 1 { s } else { 0 })).collect()
}

fn main() {
    println!("part 1: over Z, C = [Z -2-> Z] in degrees -1, 0");
    println!("H^-1(C) free rank {}  H^0(C) torsion {}", 1 - factors(&vec![vec![2]]).len() as i64, v(&factors(&vec![vec![2]])));
    let back = grp_maps(2, 0).len();                              // chain maps Z/2 -> C: a map Z/2 -> Z in degree 0
    let cmaps: Vec<(i64, i64)> = (-6i64..7).flat_map(|a| (-6i64..7).filter(move |b| b * 2 == 2 * a).map(move |b| (a, b))).collect();
    let selfmaps: BTreeSet<_> = cmaps.iter().map(|&(a, b)| (-6i64..7).filter(|h| a - 2 * h >= 0).map(|h| (a - 2 * h, b - 2 * h)).min().unwrap()).collect();
    println!("chain maps Z/2 -> C: {}  Hom_K(C, C) classes: {}", back, selfmaps.len());
    assert!(back == 1 && selfmaps.len() == 2);
    println!("part 2: Hom_D(Z/m, Z/n[1]) by roofs, by gcd, by carry rules");
    for (m, n) in [(2i64, 2i64), (4, 6), (3, 4), (3, 9)] {
        let (r, c) = (roofs(m, n), carry_rules(m as usize, n as usize));
        println!("  m={} n={}: {} {} {}", m, n, r, gcd(m, n), c);
        assert!(r == gcd(m, n) && gcd(m, n) == c);
    }
    let inc: Vec<i64> = (0..2).map(|a| 2 * a % 4).collect();     // Z/2 -> Z/4, 1 -> 2
    let (yk, yc) = (inc.iter().filter(|&&x| x == 0).count(), 4 / inc.iter().collect::<BTreeSet<_>>().len());
    println!("Yoneda roof top [Z/2 -> Z/4]: H^-1 size {}  H^0 size {}", yk, yc);
    assert!(yk == 1 && yc == 2);
    println!("part 3: over Z, X = [Z -> Z^2 -> Z^2] in degrees -2, -1, 0");
    let (d2, d1): (M, M) = (vec![vec![2], vec![2]], vec![vec![3, -3], vec![0, 0]]);   // d^-2 and d^-1
    assert!(mul(&d1, &d2) == vec![vec![0], vec![0]]);
    for (p, direct, split) in z_complex(&d1, &d2, true) {
        println!("  p={}: Hom_D(X, F_p[n]) n=0..2 direct {} split {}", p, v(&direct), v(&split));
        assert!(direct == split);
    }
    let (u, ui): (M, M) = (vec![vec![1, 1], vec![1, 0]], vec![vec![0, 1], vec![1, -1]]);   // new basis of X^-1
    println!("  new basis: d^-2 = {}  d^-1 = {}  det U = {}", mm(&mul(&ui, &d2)), mm(&mul(&d1, &u)), det(&u));
    assert!(mul(&u, &ui) == vec![vec![1, 0], vec![0, 1]] && mul(&ui, &d2) == vec![vec![2], vec![0]] && mul(&d1, &u) == vec![vec![0, 3], vec![0, 0]]);
    println!("part 4: over A = F2[x]/(x^2), elements a + b x as (a, b)");
    let a_el: Vec<(i64, i64)> = vec![(0, 0), (0, 1), (1, 0), (1, 1)];
    let homs: Vec<(i64, i64)> = a_el.iter().cloned().filter(|&r| a_el.iter().all(|&w| ev(r, x_times(w)) == 0)).collect();   // A-linear
    let s = a_el.iter().map(|&w| homs[1].0 * x_times(w).0 + homs[1].1 * x_times(w).1).sum::<i64>() % 2;
    let kx: Vec<(i64, i64)> = a_el.iter().cloned().filter(|&w| x_times(w) == (0, 0)).collect();
    let im: BTreeSet<(i64, i64)> = a_el.iter().map(|&w| x_times(w)).collect();
    let cx = 4 / im.len();
    println!("Hom_A(A, F2) size {}  map induced by x: {}  X = [A -x-> A]: H^-1 size {}  H^0 size {}", homs.len(), s, kx.len(), cx);
    assert!(kx == im.iter().cloned().collect::<Vec<_>>() && homs.len() == 2 && s == 0);   // ker x = im x
    let listed = |l: i64, top: i64| -> Vec<i64> {   // A-linear chain maps [A -x-> ... -x-> A] (l terms) -> F2[n], mod homotopy
        let tab = |r: (i64, i64), x: bool| -> Vec<i64> { a_el.iter().map(|&w| ev(r, if x { x_times(w) } else { w })).collect() };
        (0..=top).map(|n| {
            let coc: BTreeSet<_> = homs.iter().filter(|&&r| n < l && (n == l - 1 || tab(r, true) == vec![0; 4])).map(|&r| tab(r, false)).chain([vec![0; 4]]).collect();
            let cob: BTreeSet<_> = homs.iter().filter(|_| 0 < n && n < l).map(|&r| tab(r, true)).chain([vec![0; 4]]).collect();   // h after d
            (coc.len() / cob.len()).ilog2() as i64
        }).collect()
    };
    let ext = hom_dims(9, 4, s);
    let x_dims = hom_dims(2, 3, s);
    let split: Vec<i64> = (0..4).map(|n| ext[n] + if n > 0 { ext[n - 1] } else { 0 }).collect();
    println!("Ext^n(F2, F2) n=0..3: {}  Hom_D(X, F2[n]): {}  if split: {}", v(&ext[..4]), v(&x_dims), v(&split));
    println!("  again, listing A-linear chain maps X -> F2[n] up to homotopy: {}", v(&listed(2, 3)));
    assert!(x_dims == listed(2, 3) && hom_dims(3, 3, s) == listed(3, 3) && x_dims != split && split[2] == 2);
    let splice = a_el.iter().all(|&w| x_times(w) == amul((proj(w), 0), (0, 1)));   // A -> F2 -> A (1 -> x) is times x
    let exact = kx.len() == 2 && a_el.iter().map(|&w| proj(w)).collect::<BTreeSet<_>>().len() == 2;
    println!("splice of t with t equals A -x-> A: {}  0 -> F2 -> A -> A -> F2 -> 0 exact: {}", tf(splice), tf(exact));
    println!("t^2 class in Ext^2: cocycle 1, coboundaries rank {} -> nonzero: {}", s, tf(s == 0));
    assert!(splice && exact);
    println!("what breaks");
    let (zt, zt1) = (|i: i64| if i == 0 { 2 } else { 1 }, |i: i64| if i == -1 { 2 } else { 1 });  // Z/2, Z/2[1]; Z/1 is 0
    let noinv: usize = (-3i64..3).map(|i| grp_maps(zt(i), zt1(i)).len()).product();   // a map per degree; d h + h d = 0
    println!("  Hom in K, no inverses: Hom_K(Z/2, Z/2[1]) has {} element(s), Hom_D has {}", noinv, roofs(2, 2));
    let bad = grp_maps(2, 0).iter().map(|g| grp_maps(4, 0).iter().map(|h| g + 2 * h).min().unwrap()).collect::<BTreeSet<_>>().len();
    println!("  top [Z/2 -> Z/4] to Z[1]: Hom_K has {} element(s); Ext^1(Z/2, Z) has {} by roofs, {} by minors", bad, roofs(2, 0), factors(&vec![vec![2]])[0]);
    assert!(noinv == 1 && 1 < roofs(2, 2) && bad == 1 && 1 < roofs(2, 0) && roofs(2, 0) == factors(&vec![vec![2]])[0]);
    println!("  split assumed over A: Hom_D(X, F2[2]) predicted {} actual {}", split[2], x_dims[2]);
    println!("  boundaries xA have size {} but free A-modules have size 4^k", kx.len());
    let d6: M = vec![vec![6, -6], vec![0, 0]];
    println!("try: m=4 n=9 roofs {} ; d^-1 = [[6,-6],[0,0]]: H^0 torsion {} Hom_D(X, F2[n]) {}", roofs(4, 9), v(&factors(&d6)), v(&z_complex(&d6, &d2, false)[0].1));
    let split3: Vec<i64> = (0..4).map(|n| ext[n] + if n > 1 { ext[n - 2] } else { 0 }).collect();
    println!("try: [A -x-> A -x-> A] Hom_D n=0..3 {}  if split {}", v(&hom_dims(3, 3, s)), v(&split3));
    println!("ALL CHECKS PASS");
}

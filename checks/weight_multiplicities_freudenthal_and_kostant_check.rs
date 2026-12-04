// Weight multiplicities of sl(3) -- the same check as the Python, in Rust.  No crates.
// A weight is a pair of whole numbers in fundamental-weight coordinates; ip(u, v) is
// 3 times the inner product, so it stays a whole number.  Three roads to the multiplicities of V(2,2):
// Freudenthal's recursion, Kostant's alternating sum of partition counts, and the
// Casimir matrix on the 36-dimensional module Sym2(C^3) x Sym2(C^3*).
use std::collections::HashMap;
type W = (i64, i64);                                   // a weight, in fundamental-weight coordinates
type M = Vec<Vec<i64>>;
const G: [[i64; 2]; 2] = [[2, 1], [1, 2]];             // 3 (w_i, w_j) for the fundamental weights
const POS: [W; 3] = [(2, -1), (-1, 2), (1, 1)];       // positive roots a1, a2, a1 + a2
const RHO: W = (1, 1);
const WORDS: [&[u8]; 6] = [&[], &[1], &[2], &[1, 2], &[2, 1], &[1, 2, 1]];   // the Weyl group
const NAMES: [&str; 6] = ["e", "s1", "s2", "s1s2", "s2s1", "s1s2s1"];
fn ip(u: W, v: W) -> i64 { let (a, b) = ([u.0, u.1], [v.0, v.1]); (0..2).map(|i| (0..2).map(|j| a[i] * G[i][j] * b[j]).sum::<i64>()).sum() }
fn add(u: W, v: W, k: i64) -> W { (u.0 + k * v.0, u.1 + k * v.1) }
fn dimf(a: i64, b: i64) -> i64 { (a + 1) * (b + 1) * (a + b + 2) / 2 }   // Weyl's dimension formula
fn depth(lam: W, mu: W) -> Option<W> {                // lam - mu = n1 a1 + n2 a2: (n1, n2), or None
    let (d1, d2) = (lam.0 - mu.0, lam.1 - mu.1);
    if (2 * d1 + d2).rem_euclid(3) != 0 { None } else { Some(((2 * d1 + d2) / 3, (d1 + 2 * d2) / 3)) } }
fn s(i: u8, mu: W) -> W { if i == 1 { (-mu.0, mu.1 + mu.0) } else { (mu.0 + mu.1, -mu.1) } }
fn act(word: &[u8], mut mu: W) -> W { for &i in word.iter().rev() { mu = s(i, mu) } mu }
fn dominant(mut mu: W) -> W { while mu.0 < 0 || mu.1 < 0 { mu = if mu.0 < 0 { s(1, mu) } else { s(2, mu) } } mu }
fn is_weight(lam: W, mu: W) -> bool { matches!(depth(lam, dominant(mu)), Some((a, b)) if a >= 0 && b >= 0) }
fn weights(lam: W) -> Vec<W> {
    let r = 2 * (lam.0 + lam.1) + 2;
    (-r..=r).rev().flat_map(|b| (-r..=r).map(move |a| (a, b))).filter(|&u| is_weight(lam, u)).collect() }
struct Fr { lam: W, kmax: i64, shift: W, memo: HashMap<W, f64>, log: Vec<(W, Vec<(f64, i64)>, i64, f64)> }
impl Fr {                                              // road 1: Freudenthal's recursion
    fn new(lam: W, kmax: i64, shift: W) -> Fr { Fr { lam, kmax, shift, memo: HashMap::new(), log: Vec::new() } }
    fn m(&mut self, mu: W) -> f64 {
        if !is_weight(self.lam, mu) { return 0.0 }
        let nu = dominant(mu);                         // multiplicities are the same on a Weyl orbit
        if nu == self.lam { return 1.0 }
        if let Some(&x) = self.memo.get(&nu) { return x }
        let mut terms = Vec::new();
        for &a in POS.iter() { for k in 1..=self.kmax {
            let v = add(nu, a, k);
            if is_weight(self.lam, v) { let x = self.m(v); terms.push((x, ip(v, a))) } } }
        let (l, sh) = (self.lam, self.shift);
        let coef = ip(add(l, sh, 1), add(l, sh, 1)) - ip(add(nu, sh, 1), add(nu, sh, 1));
        let val = 2.0 * terms.iter().map(|&(x, y)| x * y as f64).sum::<f64>() / coef as f64;
        self.memo.insert(nu, val);
        self.log.push((nu, terms, coef, val));
        val
    }
}
fn partitions(v: W) -> i64 {                           // ways to write v as a sum of positive roots
    match depth(v, (0, 0)) {                           // k copies of a1 + a2, the rest a1 and a2
        Some((a, b)) if a >= 0 && b >= 0 => (0..=a.max(b)).filter(|&k| a >= k && b >= k).count() as i64, _ => 0 } }
fn kterm(w: &[u8], lam: W, mu: W) -> i64 {              // sign(w) P(w(lam + rho) - (mu + rho))
    (if w.len() % 2 == 0 { 1 } else { -1 }) * partitions(add(act(w, add(lam, RHO, 1)), add(mu, RHO, 1), -1)) }
fn kostant(lam: W, mu: W, n: usize) -> i64 { WORDS[..n].iter().map(|w| kterm(w, lam, mu)).sum() }   // road 2
fn mul(a: &M, b: &M) -> M { (0..a.len()).map(|i| (0..b[0].len()).map(|j| (0..b.len()).map(|k| a[i][k] * b[k][j]).sum()).collect()).collect() }
fn gcd(mut a: i64, mut b: i64) -> i64 { while b != 0 { (a, b) = (b, a % b) } a.abs() }
fn rank(m0: &M) -> usize {                             // integer elimination, exact
    let (mut m, mut r) = (m0.clone(), 0);
    for c in 0..m[0].len() {
        let p = match (r..m.len()).find(|&i| m[i][c] != 0) { Some(p) => p, None => continue };
        m.swap(r, p);
        for i in r + 1..m.len() {
            let row: Vec<i64> = (0..m[i].len()).map(|j| m[r][c] * m[i][j] - m[i][c] * m[r][j]).collect();
            let g = row.iter().fold(0, |g, &x| gcd(g, x));
            m[i] = if g != 0 { row.iter().map(|x| x / g).collect() } else { row };
        }
        r += 1;
    }
    r
}

fn main() {
    let mut mons = Vec::new();
    for i in 0..3usize { for j in 0..3 - i { mons.push([i, j, 2 - i - j]) } }
    let basis: Vec<([usize; 3], [usize; 3])> = mons.iter().flat_map(|&a| mons.iter().map(move |&b| (a, b))).collect();
    let idx = |v: ([usize; 3], [usize; 3])| basis.iter().position(|&x| x == v).unwrap();
    let e = |i: usize, j: usize| -> M {                // x_i d/dx_j - y_j d/dy_i on Sym2(C^3) x Sym2(C^3*)
        let mut m = vec![vec![0i64; 36]; 36];
        for (c, &(a, b)) in basis.iter().enumerate() {
            if a[j] > 0 { let mut a2 = a; a2[j] -= 1; a2[i] += 1; m[idx((a2, b))][c] += a[j] as i64 }
            if b[i] > 0 { let mut b2 = b; b2[i] -= 1; b2[j] += 1; m[idx((a, b2))][c] -= b[i] as i64 }
        }
        m
    };
    let mut cm = vec![vec![0i64; 36]; 36];             // Casimir C = sum E_ij E_ji
    for i in 0..3 { for j in 0..3 { let p = mul(&e(i, j), &e(j, i)); for r in 0..36 { for c in 0..36 { cm[r][c] += p[r][c] } } } }
    let d = |a: [usize; 3], b: [usize; 3], k: usize| a[k] as i64 - b[k] as i64;
    let wt: Vec<W> = basis.iter().map(|&(a, b)| (d(a, b, 0) - d(a, b, 1), d(a, b, 1) - d(a, b, 2))).collect();
    let casimir = |mu: W, val: i64| -> i64 {           // road 3: dim of the val-eigenspace in weight space mu
        let blk: Vec<usize> = (0..36).filter(|&c| wt[c] == mu).collect();
        if blk.is_empty() { return 0 }
        let sub: M = blk.iter().map(|&r| blk.iter().map(|&c| cm[r][c] - if r == c { val } else { 0 }).collect()).collect();
        (blk.len() - rank(&sub)) as i64
    };
    let lam = (2, 2);
    let cas = (ip(add(lam, RHO, 1), add(lam, RHO, 1)) - ip(RHO, RHO)) / 3;
    println!("V(2,2) of sl(3): Weyl dimension {}, |lam+rho|^2 = {}, |rho|^2 = {}, Casimir {}", dimf(2, 2), ip((3, 3), (3, 3)) / 3, ip(RHO, RHO) / 3, cas);
    let (mut fr, ws) = (Fr::new(lam, 99, RHO), weights(lam));
    let fv: Vec<f64> = ws.iter().map(|&u| fr.m(u)).collect();
    let f: Vec<i64> = fv.iter().map(|x| x.round() as i64).collect();
    let k: Vec<i64> = ws.iter().map(|&u| kostant(lam, u, 6)).collect();
    let cs: Vec<i64> = ws.iter().map(|&u| casimir(u, cas)).collect();
    for (nu, terms, coef, val) in fr.log.iter() {
        let rhs = terms.iter().map(|&(x, y)| format!("{}x{}", x.round() as i64, y / 3)).collect::<Vec<_>>().join(" + ");
        let tot = (2.0 * terms.iter().map(|&(x, y)| x * y as f64).sum::<f64>()).round() as i64 / 3;
        println!("Freudenthal at {:?}: 2 x ({}) = {}; 18 - {} = {}; m = {}", nu, rhs, tot, ip(add(*nu, RHO, 1), add(*nu, RHO, 1)) / 3, coef / 3, val.round() as i64);
    }
    let mut doms: Vec<W> = ws.iter().map(|&u| dominant(u)).collect();
    doms.sort_by_key(|u| (-u.0 - u.1, u.0)); doms.dedup();
    for nu in doms {
        let orb: Vec<usize> = (0..ws.len()).filter(|&c| dominant(ws[c]) == nu).collect();
        let pick = |v: &Vec<i64>| orb.iter().map(|&c| v[c]).collect::<Vec<_>>();
        println!("orbit of {:?}, size {}: Freudenthal {:?}, Kostant {:?}, Casimir {:?}", nu, orb.len(), pick(&f), pick(&k), pick(&cs));
    }
    let cnt = |n: i64| f.iter().filter(|&&x| x == n).count();
    println!("{} weights; multiplicity 1 on {}, 2 on {}, 3 on {}; total {}", ws.len(), cnt(1), cnt(2), cnt(3), f.iter().sum::<i64>());
    for mu in [(-2, -2), (0, 0)] {
        let t: Vec<String> = WORDS.iter().zip(NAMES).map(|(w, n)| {
            let p = kterm(w, lam, mu);
            let d = depth(add(act(w, (3, 3)), add(mu, RHO, 1), -1), (0, 0)).unwrap();
            if p != 0 { format!("{} {:+} P{:?}", n, p, d) } else { format!("{} {:+}", n, p) }
        }).collect();
        println!("Kostant at {:?}: {} -> {}", mu, t.join(", "), kostant(lam, mu, 6));
    }
    let (mut ad, adw) = (Fr::new((1, 1), 99, RHO), weights((1, 1)));
    let adm: Vec<i64> = adw.iter().map(|&u| ad.m(u).round() as i64).collect();
    println!("adjoint V(1,1): zero weight Freudenthal {}, Kostant {}, Casimir-6 kernel {}; 6 roots x 1 + 2 = {}",
             ad.m((0, 0)).round() as i64, kostant((1, 1), (0, 0), 6), casimir((0, 0), 6), adm.iter().sum::<i64>());
    let mut wset = wt.clone(); wset.sort(); wset.dedup();
    let spec: Vec<(i64, i64)> = [16, 6, 0].iter().map(|&v| (v, wset.iter().map(|&u| casimir(u, v)).sum())).collect();
    println!("Casimir on Sym2(C^3) x Sym2(C^3*), 36 states: {}", spec.iter().map(|(v, n)| format!("{} on {}", v, n)).collect::<Vec<_>>().join(", "));
    let mut agree = true;
    for tot in 1..5i64 {
        let mut row = Vec::new();
        for a in (0..=tot).rev() {
            let (mut mm, wl) = (Fr::new((a, tot - a), 99, RHO), weights((a, tot - a)));
            let fs: Vec<f64> = wl.iter().map(|&u| mm.m(u)).collect();
            let sum = fs.iter().map(|x| x.round() as i64).sum::<i64>();
            agree &= wl.iter().zip(&fs).all(|(&u, &x)| x == kostant((a, tot - a), u, 6) as f64) && sum == dimf(a, tot - a);
            row.push(format!("V({},{}) {}", a, tot - a, sum));
        }
        println!("a+b = {}: {}; Freudenthal = Kostant = Weyl: {}", tot, row.join(", "), if agree { "yes" } else { "no" });
    }
    let mut left: HashMap<W, i64> = HashMap::new();
    for (i, &u) in adw.iter().enumerate() { for (j, &v) in adw.iter().enumerate() { *left.entry(add(u, v, 1)).or_insert(0) += adm[i] * adm[j] } }
    let mut pieces = Vec::new();
    while left.values().any(|&x| x != 0) {
        let top = *left.iter().filter(|(_, &x)| x != 0).map(|(u, _)| u).max_by_key(|u| (u.0 + u.1, u.0)).unwrap();
        let mut mt = Fr::new(top, 99, RHO);
        for u in weights(top) { *left.get_mut(&u).unwrap() -= mt.m(u).round() as i64 }
        pieces.push((top, dimf(top.0, top.1)));
    }
    println!("8 x 8 = 64 peeled by multiplicities: {}", pieces.iter().map(|(p, d)| format!("V{:?}={}", p, d)).collect::<Vec<_>>().join(" + "));
    let (bad1, bad2) = (Fr::new(lam, 99, (0, 0)).m((3, 0)), Fr::new(lam, 1, RHO).m((0, 0)));
    let (bad3, bad4): (Vec<i64>, i64) = (ws.iter().map(|&u| kostant(lam, u, 1)).collect(), kostant((-1, 0), (-1, 0), 6));
    println!("mistake 1, rho dropped: (3,0) gets {:.2}, not 1", bad1);
    println!("mistake 2, only k = 1: zero weight gets {:.2}, not 3", bad2);
    println!("mistake 3, Kostant with w = e only: (-2,-2) gets {}, total {}, not 27", bad3[ws.iter().position(|&u| u == (-2, -2)).unwrap()], bad3.iter().sum::<i64>());
    println!("mistake 4, top weight (-1,0), not dominant: Kostant at the top gives {}, not 1", bad4);
    println!("mistake 5, counting weights: {} points, not {} states", ws.len(), f.iter().sum::<i64>());
    let px = |u: W| format!("({:.1},{:.1})", 210.0 + 30.0 * u.0 as f64, 200.0 - 10.0 * (u.0 + 2 * u.1) as f64 * 3f64.sqrt());
    for nu in [(2, 2), (1, 1)] {
        let orb: Vec<String> = ws.iter().filter(|&&u| dominant(u) == nu).map(|&u| px(u)).collect();
        println!("figure, orbit of {:?} at 60 px per root: {}", nu, orb.join(" "));
    }
    assert!(fv.iter().zip(&k).all(|(&x, &y)| x == y as f64) && k == cs);   // three roads agree weight by weight
    assert!((cnt(1), cnt(2), cnt(3), f.len()) == (12, 6, 1, 19) && f.iter().sum::<i64>() == dimf(2, 2));
    assert!(spec == vec![(16, 27), (6, 8), (0, 1)] && agree);
    assert!(pieces.iter().map(|p| p.1).collect::<Vec<_>>() == vec![27, 10, 10, 8, 8, 1]);
    assert!(bad1 != 1.0 && bad2 != 3.0 && bad3.iter().sum::<i64>() != 27 && bad4 == 0);
    println!("ALL CHECKS PASS");
}

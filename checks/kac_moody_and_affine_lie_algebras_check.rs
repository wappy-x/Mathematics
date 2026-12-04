// Affine sl(2) -- the check behind the card.  std only, no crates.
// An element holds loops (m -> the 2x2 matrix x_m of x_m t^m), c and d.
// Same roads and same output as the Python check.
use std::collections::{BTreeMap, BTreeSet};
const N: i64 = 20; const M: i64 = 3; // q-order of the identity; loop window |m| <= M
type Mx = [i64; 4];
const E: Mx = [0, 1, 0, 0]; const F: Mx = [0, 0, 1, 0]; const H: Mx = [1, 0, 0, -1]; const Z0: Mx = [0; 4];
const A: [[i64; 2]; 2] = [[2, -2], [-2, 2]];
#[derive(Clone, PartialEq, Debug)]
struct El { l: BTreeMap<i64, Mx>, c: i64, d: i64 }
fn mul(x: Mx, y: Mx) -> Mx { [x[0]*y[0] + x[1]*y[2], x[0]*y[1] + x[1]*y[3], x[2]*y[0] + x[3]*y[2], x[2]*y[1] + x[3]*y[3]] }
fn lin(s: i64, x: Mx, r: i64, y: Mx) -> Mx { [s*x[0] + r*y[0], s*x[1] + r*y[1], s*x[2] + r*y[2], s*x[3] + r*y[3]] }
fn comm(x: Mx, y: Mx) -> Mx { lin(1, mul(x, y), -1, mul(y, x)) }
fn tr(x: Mx) -> i64 { x[0] + x[3] }
fn coc(m: i64, x: Mx, n: i64, y: Mx, k: i32) -> i64 { // k=1: m [m+n=0] tr(xy); k=0: m dropped; k=2: none
    if m + n == 0 { (if k == 1 { m } else if k == 0 { 1 } else { 0 }) * tr(mul(x, y)) } else { 0 } }
fn put(l: &mut BTreeMap<i64, Mx>, m: i64, v: Mx) { let o = *l.get(&m).unwrap_or(&Z0); l.insert(m, lin(1, o, 1, v)); }
fn tidy(l: BTreeMap<i64, Mx>) -> BTreeMap<i64, Mx> { l.into_iter().filter(|(_, v)| *v != Z0).collect() }
fn br(x: &El, y: &El, k: i32) -> El {
    let (mut l, mut c) = (BTreeMap::new(), 0);
    for (&m, &a) in &x.l { put(&mut l, m, lin(-y.d * m, a, 0, a));
        for (&n, &b) in &y.l { put(&mut l, m + n, comm(a, b)); c += coc(m, a, n, b, k); } }
    for (&n, &b) in &y.l { put(&mut l, n, lin(x.d * n, b, 0, b)); }
    El { l: tidy(l), c, d: 0 }
}
fn plus(x: &El, y: &El, s: i64) -> El {
    let mut l = x.l.clone();
    for (&m, &b) in &y.l { let o = *l.get(&m).unwrap_or(&Z0); l.insert(m, lin(1, o, s, b)); }
    El { l: tidy(l), c: x.c + s * y.c, d: x.d + s * y.d }
}
fn zero() -> El { El { l: BTreeMap::new(), c: 0, d: 0 } }
fn one(m: i64, x: Mx) -> El { let mut l = BTreeMap::new(); l.insert(m, x); El { l, c: 0, d: 0 } }
fn show(x: &El) -> String {
    let mut ts = vec![];
    for (&m, v) in &x.l { let t = if m == 1 { " t".to_string() } else if m != 0 { format!(" t^{}", m) } else { String::new() };
        for (a, nm) in [(v[1], "E"), (v[2], "F"), (v[0], "H")] { ts.push((a, format!("{}{}", nm, t))); } }
    ts.push((x.c, "c".to_string())); ts.push((x.d, "d".to_string()));
    let out: Vec<String> = ts.into_iter().filter(|(a, _)| *a != 0).map(|(a, nm)|
        format!("{}{}", if a == 1 { String::new() } else if a == -1 { "-".to_string() } else { format!("{} ", a) }, nm)).collect();
    if out.is_empty() { "0".to_string() } else { out.join(" + ").replace("+ -", "- ") }
}
fn yn(b: bool) -> &'static str { if b { "yes" } else { "no" } }
fn ratio(p: &El, q: &El) -> i64 { (-M - 4..M + 5).find(|&a| *p == plus(&zero(), q, a)).unwrap() }
fn ad(x: &El, k: u32, y: &El) -> El { if k == 0 { y.clone() } else { br(x, &ad(x, k - 1, y), 1) } }
fn refl(g: [[i64; 2]; 2], i: usize, b: (i64, i64)) -> (i64, i64) {
    let s = b.0 * g[i][0] + b.1 * g[i][1]; if i == 0 { (b.0 - s, b.1) } else { (b.0, b.1 - s) } }
fn word(w: &[usize], mut b: (i64, i64)) -> (i64, i64) { for &i in w.iter().rev() { b = refl(A, i, b); } b }
type P = BTreeMap<(i64, i64), i64>;
fn pmul(p: &P, q: &P) -> P {
    let mut r = P::new();
    for (&(a, b), &x) in p { for (&(c, e), &y) in q { if a + c <= N { *r.entry((a + c, b + e)).or_insert(0) += x * y; } } }
    r.into_iter().filter(|(_, v)| *v != 0).collect()
}
fn product(imag: usize) -> P {
    let mut p = pmul(&P::from([((0, 0), 1)]), &P::from([((0, 0), 1), ((0, 1), -1)]));
    for m in 1..=N { let mut fs = vec![(m, 1), (m, -1)]; for _ in 0..imag { fs.push((m, 0)); }
        for f in fs { p = pmul(&p, &P::from([((0, 0), 1), (f, -1)])); } }
    p
}
fn cx(a: (f64, f64), b: (f64, f64)) -> (f64, f64) { (a.0 * b.0 - a.1 * b.1, a.0 * b.1 + a.1 * b.0) }
fn at(p: &[(i64, Mx)], th: f64, der: bool) -> [(f64, f64); 4] {
    let mut r = [(0.0, 0.0); 4];
    for &(m, x) in p { let z = cx(if der { (0.0, m as f64) } else { (1.0, 0.0) }, ((m as f64 * th).cos(), (m as f64 * th).sin()));
        for i in 0..4 { r[i] = (r[i].0 + x[i] as f64 * z.0, r[i].1 + x[i] as f64 * z.1); } }
    r
}
fn main() {
    let mut lp = vec![];
    for m in -M..=M { for x in [E, F, H] { lp.push((m, x)); } }
    let mut bs: Vec<El> = lp.iter().map(|&(m, x)| one(m, x)).collect();
    bs.push(El { l: BTreeMap::new(), c: 1, d: 0 }); bs.push(El { l: BTreeMap::new(), c: 0, d: 1 });
    println!("basis: E, F, H times t^m for m = {}..{}, plus c and d: {} elements", -M, M, bs.len());
    for (k, name) in [(1, "m [m+n=0] tr(xy)"), (0, "[m+n=0] tr(xy), no m")] {
        let (mut anti, mut cyc, mut jac) = (0, 0, 0);
        for &(m, x) in &lp { for &(n, y) in &lp {
            if coc(m, x, n, y, k) != -coc(n, y, m, x, k) { anti += 1; }
            for &(p, z) in &lp { if coc(m + n, comm(x, y), p, z, k) + coc(n + p, comm(y, z), m, x, k) + coc(p + m, comm(z, x), n, y, k) != 0 { cyc += 1; } }
        } }
        for a in &bs { for b in &bs { for c in &bs {
            if plus(&plus(&br(a, &br(b, c, k), k), &br(b, &br(c, a, k), k), 1), &br(c, &br(a, b, k), k), 1) != zero() { jac += 1; } } } }
        println!("cocycle {}: antisymmetry fails on {} of {} pairs, identity on {} of {} triples, Jacobi on {} of {}", name, anti, lp.len().pow(2), cyc, lp.len().pow(3), jac, bs.len().pow(3));
        if k == 1 { assert!((anti, cyc, jac) == (0, 0, 0)); } else { assert!(anti.min(cyc).min(jac) > 0); }
    }
    let (xs, ys, mut avg) = ([(1, F), (0, lin(2, E, 0, E)), (2, lin(3, H, 0, H))], [(-1, E), (-2, H), (0, F)], (0.0, 0.0));
    for j in 0..64 {
        let t = 2.0 * std::f64::consts::PI * j as f64 / 64.0;
        let (p, q) = (at(&xs, t, true), at(&ys, t, false));
        for (u, v) in [(0, 0), (1, 2), (2, 1), (3, 3)] { let z = cx(p[u], q[v]); avg = (avg.0 + z.0 / 64.0, avg.1 + z.1 / 64.0); }
    }
    let avg = (avg.1, -avg.0); // divide by i
    let (mut form, mut back) = (0, 0);
    for &(m, x) in &xs { for &(n, y) in &ys { form += coc(m, x, n, y, 1); back += coc(n, y, m, x, 1); } }
    println!("X = F t + 2 E + 3 H t^2, Y = E t^-1 + H t^-2 + F: c(X, Y) = {}, circle average of tr(X'Y)/i over 64 points = {:.6}", form, avg.0);
    assert!((avg.0 - form as f64).abs() < 1e-9 && avg.1.abs() < 1e-9 && form == -back);

    let (e0, f0, e1, f1, d) = (one(1, F), one(-1, E), one(0, E), one(0, F), El { l: BTreeMap::new(), c: 0, d: 1 });
    let (h0, h1) = (br(&e0, &f0, 1), br(&e1, &f1, 1));
    println!("e0 = F t, f0 = E t^-1, h0 = [e0, f0] = {}; e1 = E, f1 = F, h1 = [e1, f1] = {}", show(&h0), show(&h1));
    let s = plus(&h0, &h1, 1);
    println!("[e0, f1] = {}, [e1, f0] = {}; h0 + h1 = {}, brackets to 0 with all {}: {}", show(&br(&e0, &f1, 1)), show(&br(&e1, &f0, 1)), show(&s), bs.len(), yn(bs.iter().all(|b| br(&s, b, 1) == zero())));
    let hs = [&h0, &h1];
    let ae: Vec<Vec<i64>> = hs.iter().map(|h| [&e0, &e1].iter().map(|e| ratio(&br(h, e, 1), e)).collect()).collect();
    let af: Vec<Vec<i64>> = hs.iter().map(|h| [&f0, &f1].iter().map(|f| -ratio(&br(h, f, 1), f)).collect()).collect();
    println!("Cartan matrix from [h_i, e_j] = a_ij e_j: {:?}; from [h_i, f_j] = -a_ij f_j: {:?}; determinant {}", ae, af, ae[0][0] * ae[1][1] - ae[0][1] * ae[1][0]);
    assert!(ae == af && ae == vec![vec![2, -2], vec![-2, 2]] && br(&d, &e0, 1) == e0 && br(&d, &e1, 1) == zero());
    println!("Serre: ad(e0) e1 = {}, ad(e0)^2 e1 = {}, ad(e0)^3 e1 = {}", show(&ad(&e0, 1, &e1)), show(&ad(&e0, 2, &e1)), show(&ad(&e0, 3, &e1)));
    let srr = [ad(&e1, 3, &e0), ad(&f0, 3, &f1), ad(&f1, 3, &f0)];
    println!("Serre: ad(e1)^3 e0 = {}, ad(f0)^3 f1 = {}, ad(f1)^3 f0 = {}", show(&srr[0]), show(&srr[1]), show(&srr[2]));
    assert!(ad(&e0, 3, &e1) == zero() && ad(&e0, 2, &e1) != zero() && srr.iter().all(|x| *x == zero()));
    let nc = br(&e0, &f0, 2);
    println!("drop c: [e0, f0] = {}, so h0 + h1 = {}", show(&nc), show(&plus(&nc, &h1, 1)));
    let wts: BTreeSet<(i64, i64)> = (-M..=M).map(|m| { let x = one(m, E); (ratio(&br(&h0, &x, 1), &x), ratio(&br(&h1, &x, 1), &x)) }).collect();
    println!("drop d: E t^m for m = {}..{} have (h0, h1)-weights {:?}: one weight, {} vectors", -M, M, wts.iter().collect::<Vec<_>>(), 2 * M + 1);

    let mut roots: BTreeMap<(i64, i64), i64> = BTreeMap::new();
    for &(m, x) in &lp { let x1 = one(m, x); let (a, w1) = (ratio(&br(&d, &x1, 1), &x1), ratio(&br(&h1, &x1, 1), &x1));
        if (a, w1) != (0, 0) { *roots.entry((a, (w1 + 2 * a) / 2)).or_insert(0) += 1; } }
    let norm = |b: (i64, i64)| b.0 * A[0][0] * b.0 + b.0 * A[0][1] * b.1 + b.1 * A[1][0] * b.0 + b.1 * A[1][1] * b.1;
    let real: Vec<(i64, i64)> = roots.keys().cloned().filter(|&b| norm(b) == 2).collect();
    let imag: Vec<(i64, i64)> = roots.keys().cloned().filter(|&b| norm(b) == 0).collect();
    let mults: BTreeSet<i64> = roots.values().cloned().collect();
    println!("roots a alpha0 + b alpha1 with |m| <= {}: {} real, (beta,beta) = 2; {} imaginary m delta, (beta,beta) = 0; multiplicities {:?}", M, real.len(), imag.len(), mults.iter().collect::<Vec<_>>());
    let mut words: Vec<Vec<usize>> = vec![vec![]];
    for s in 0..2 { for n in 1..13 { words.push((0..n).map(|j| (s + j) % 2).collect()); } }
    let orbit: Vec<(i64, i64)> = words.iter().flat_map(|w| [(1, 0), (0, 1)].map(|b| word(w, b))).filter(|b| b.0.abs() <= M).collect::<BTreeSet<_>>().into_iter().collect();
    let fixed = words.iter().all(|w| word(w, (1, 1)) == (1, 1));
    println!("Weyl orbit of alpha0, alpha1 ({} words, |m| <= {}): {} roots, equal to the real roots: {}; delta fixed by all: {}", words.len(), M, orbit.len(), yn(orbit == real), yn(fixed));
    assert!(orbit == real && imag.len() as i64 == 2 * M && mults == BTreeSet::from([1]) && fixed);
    let tk: Vec<(i64, i64)> = (0..4).map(|k| word(&[0, 1].repeat(k), (0, 1))).collect();
    println!("(s0 s1)^k alpha1, k = 0..3: {:?} = alpha1 - 2k delta", tk);

    println!("a b | det | trace s0s1 | order of s0s1 | type");
    for (p, q, nm) in [(0, 0, "A1 x A1"), (1, 1, "A2"), (1, 2, "B2"), (1, 3, "G2"), (2, 2, "affine sl(2)"), (1, 4, "twisted affine A2"), (3, 3, "hyperbolic")] {
        let g = [[2, -p], [-q, 2]];
        let s01 = |b| refl(g, 0, refl(g, 1, b));
        let tr01 = s01((1, 0)).0 + s01((0, 1)).1;
        let (mut order, mut u, mut v) = (0, s01((1, 0)), s01((0, 1)));
        for n in 1..25 { if (u, v) == ((1, 0), (0, 1)) { order = n; break; } u = s01(u); v = s01(v); }
        let det = 4 - p * q; let ty = if det > 0 { "finite" } else if det == 0 { "affine" } else { "indefinite" };
        println!("{} {} | {} | {} | {} | {}: {}", p, q, det, tr01, if order > 0 { order.to_string() } else { "infinite".to_string() }, ty, nm);
        assert!((order > 0) == (det > 0) && tr01 == p * q - 2);
    }

    let mut wsum = P::from([((0, 0), 1)]);
    for s in 0..2 { let (mut n, mut i) = ([0i64, 0], s);
        for k in 1..4 * N { n[i] += 1 - (n[0] * A[i][0] + n[1] * A[i][1]); i = 1 - i;
            if n[0] <= N { *wsum.entry((n[0], n[1] - n[0])).or_insert(0) += if k % 2 == 0 { 1 } else { -1 }; } } }
    let wsum: P = wsum.into_iter().filter(|(_, v)| *v != 0).collect();
    let closed: P = (-N..N + 2).filter(|k| k * (k - 1) / 2 <= N).map(|k| ((k * (k - 1) / 2, k), if k % 2 == 0 { 1 } else { -1 })).collect();
    let mut terms: Vec<(i64, i64)> = wsum.keys().cloned().collect();
    terms.sort_by_key(|t| t.1);
    println!("Weyl side to q^{}: {} terms; u-powers {:?}", N, wsum.len(), terms.iter().map(|t| t.1).collect::<Vec<_>>());
    println!("  q-powers {:?}; signs {}", terms.iter().map(|t| t.0).collect::<Vec<_>>(), terms.iter().map(|t| if wsum[t] > 0 { '+' } else { '-' }).collect::<String>());
    let p1 = product(1);
    println!("product side, {} factors: {} nonzero terms, equal to Weyl side: {}; closed sum (-1)^k u^k q^(k(k-1)/2) equal: {}", 3 * N + 1, p1.len(), yn(p1 == wsum), yn(closed == wsum));
    assert!(p1 == wsum && closed == wsum);
    for mult in [0, 2] {
        let pm = product(mult);
        let keys: BTreeSet<(i64, i64)> = pm.keys().chain(wsum.keys()).cloned().collect();
        let bad: Vec<(i64, i64)> = keys.into_iter().filter(|t| pm.get(t).unwrap_or(&0) != wsum.get(t).unwrap_or(&0)).collect();
        println!("imaginary multiplicity {}: first wrong term at q^{} u^{}, {} coefficients wrong", mult, bad[0].0, bad[0].1, bad.len());
        assert!(!bad.is_empty());
    }
    println!("ALL CHECKS PASS");
}

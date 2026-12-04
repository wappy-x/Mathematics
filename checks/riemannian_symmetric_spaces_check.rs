// Riemannian symmetric spaces: curvature from brackets, checked against circles measured in the space.
// std only. Complex numbers and n-by-n complex matrices are written out here.
use std::f64::consts::PI;
use std::ops::{Add, Div, Mul, Sub};
#[derive(Clone, Copy, Debug)]
struct C { re: f64, im: f64 }
fn c(re: f64, im: f64) -> C { C { re, im } }
impl Add for C { type Output = C; fn add(self, o: C) -> C { c(self.re + o.re, self.im + o.im) } }
impl Sub for C { type Output = C; fn sub(self, o: C) -> C { c(self.re - o.re, self.im - o.im) } }
impl Mul for C { type Output = C; fn mul(self, o: C) -> C { c(self.re * o.re - self.im * o.im, self.re * o.im + self.im * o.re) } }
impl Div for C { type Output = C; fn div(self, o: C) -> C { let d = o.re * o.re + o.im * o.im; c((self.re * o.re + self.im * o.im) / d, (self.im * o.re - self.re * o.im) / d) } }
impl C { fn abs(self) -> f64 { self.re.hypot(self.im) } }
type M = Vec<Vec<C>>;
fn mul(a: &M, b: &M) -> M { (0..a.len()).map(|i| (0..b[0].len()).map(|j| (0..b.len()).fold(c(0.0, 0.0), |s, k| s + a[i][k] * b[k][j])).collect()).collect() }
fn lin(a: &M, b: &M, s: C, t: C) -> M { a.iter().zip(b).map(|(r, q)| r.iter().zip(q).map(|(x, y)| s * *x + t * *y).collect()).collect() }
fn re(x: f64) -> C { c(x, 0.0) }
fn br(a: &M, b: &M) -> M { lin(&mul(a, b), &mul(b, a), re(1.0), re(-1.0)) }
fn tr(a: &M) -> C { (0..a.len()).fold(c(0.0, 0.0), |s, i| s + a[i][i]) }
fn eye(n: usize) -> M { (0..n).map(|i| (0..n).map(|j| re(if i == j { 1.0 } else { 0.0 })).collect()).collect() }
fn sc(a: &M, s: C) -> M { lin(a, a, s, re(0.0)) }
fn expm(a: &M) -> M { // power series, 40 terms
    let (mut s, mut t) = (eye(a.len()), eye(a.len()));
    for k in 1..40 { t = sc(&mul(&t, a), re(1.0 / k as f64)); s = lin(&s, &t, re(1.0), re(1.0)); }
    s
}
fn ip(a: &M, b: &M, s: f64) -> f64 { s * 2.0 * tr(&mul(a, b)).re } // <A, B> = 2 tr(AB), s = -1 on the compact side
fn rm(x: &M, y: &M, z: &M) -> M { sc(&br(&br(x, y), z), re(-1.0)) } // Rm(X, Y)Z = -[[X, Y], Z]
fn sec(x: &M, y: &M, s: f64) -> f64 { ip(&rm(x, y, y), x, s) / (ip(x, x, s) * ip(y, y, s) - ip(x, y, s).powi(2)) }
fn f(x: f64) -> f64 { if x.abs() < 5e-13 { 0.0 } else { x } }
fn show(a: &M) -> String { format!("[{}]", a.iter().map(|r| format!("[{}]", r.iter().map(|v| format!("{:.4}", f(v.re))).collect::<Vec<_>>().join(", "))).collect::<Vec<_>>().join(", ")) }
fn gap(a: &M, b: &M) -> f64 { a.iter().zip(b).flat_map(|(r, q)| r.iter().zip(q).map(|(x, y)| (*x - *y).abs())).fold(0.0, f64::max) }
fn yn(ok: bool) -> &'static str { if ok { "yes" } else { "no" } }
fn m2(a: f64, b: f64, cc: f64, d: f64) -> M { vec![vec![re(a), re(b)], vec![re(cc), re(d)]] }
fn circle(x: &M, y: &M, r: f64, s: f64, n: usize) -> f64 {
    let k = if s > 0.0 { re(2.0 * r) } else { c(0.0, 2.0 * r) };
    let p = |t: f64, e: f64| expm(&sc(&lin(x, y, re(t.cos()), re(t.sin())), k * re(e)));
    let mut l = 0.0;
    for j in 0..n {
        let (a, b) = (2.0 * PI * j as f64 / n as f64, 2.0 * PI * (j + 1) as f64 / n as f64);
        let m = mul(&p((a + b) / 2.0, -1.0), &lin(&p(b, 1.0), &p(a, 1.0), re(1.0), re(-1.0)));
        l += (s * 0.5 * tr(&mul(&m, &m)).re).sqrt();
    }
    l
}
fn sk(k: f64, r: f64) -> f64 { if k > 0.0 { (k.sqrt() * r).sin() / k.sqrt() } else if k < 0.0 { ((-k).sqrt() * r).sinh() / (-k).sqrt() } else { r } }
fn k_from(cl: f64, r: f64) -> f64 {
    let (mut lo, mut hi) = (-4.0, 4.0);
    for _ in 0..100 { let mid = (lo + hi) / 2.0; if 2.0 * PI * sk(mid, r) > cl { lo = mid } else { hi = mid } }
    (lo + hi) / 2.0
}
fn mob(a: &M, z: C) -> C { (a[0][0] * z + a[0][1]) / (a[1][0] * z + a[1][1]) }
fn dh(z: C, w: C) -> f64 { (1.0 + (z - w).abs().powi(2) / (2.0 * z.im * w.im)).acosh() }
fn house(g: &M) -> (M, f64, f64, f64) {
    let t = tr(g).re; let lam = (t + (t * t - 4.0).sqrt()) / 2.0; let root = (t * t - 4.0).sqrt() / 2.0;
    let l = sc(&lin(g, &eye(2), re(1.0), re(-t / 2.0)), re(lam.ln() / root)); // log g: g = (t/2) I + root N, N^2 = I
    assert!(gap(&expm(&l), g) < 1e-12);
    let d = ip(&l, &l, 1.0).sqrt();
    (l, d, dh(c(0.0, 1.0), mob(g, c(0.0, 1.0))), 2.0 * (t / 2.0).acosh())
}
fn rank(mut rows: Vec<Vec<i64>>) -> usize { // exact elimination, no division
    let mut rk = 0;
    for col in 0..rows[0].len() {
        let piv = match (rk..rows.len()).find(|&i| rows[i][col] != 0) { Some(p) => p, None => continue };
        rows.swap(rk, piv);
        for i in 0..rows.len() {
            if i != rk && rows[i][col] != 0 {
                let (p, q) = (rows[rk][col], rows[i][col]);
                rows[i] = rows[i].iter().zip(&rows[rk]).map(|(a, b)| p * a - q * b).collect();
            }
        }
        rk += 1;
    }
    rk
}
fn main() {
    let x = m2(0.5, 0.0, 0.0, -0.5); // stretch along the axes
    let y = m2(0.0, 0.5, 0.5, 0.0); // stretch along the diagonals
    let (ix, iy) = (sc(&x, c(0.0, 1.0)), sc(&y, c(0.0, 1.0))); // the same directions on the compact dual
    let xy = br(&x, &y);
    println!("<X, X> {:.6}, <Y, Y> {:.6}, <X, Y> {:.6}", ip(&x, &x, 1.0), ip(&y, &y, 1.0), f(ip(&x, &y, 1.0)));
    println!("XY = {}, YX = {}", show(&mul(&x, &y)), show(&mul(&y, &x)));
    let tneg: M = (0..2).map(|i| (0..2).map(|j| re(0.0) - xy[j][i]).collect()).collect();
    let skew = gap(&tneg, &xy) < 1e-15 && xy[0][1].abs() > 0.0;
    println!("[X, Y] = {}, nonzero and skew, so it lies in k, not p: {}", show(&xy), yn(skew));
    println!("Rm(X, Y)Y = {}, equals -X: {}", show(&rm(&x, &y, &y)), yn(gap(&rm(&x, &y, &y), &sc(&x, re(-1.0))) < 1e-15));
    let (kh, ks) = (sec(&x, &y, 1.0), sec(&ix, &iy, -1.0));
    println!("road 1, brackets: sec SL(2,R)/SO(2) {:.6}, sec SU(2)/SO(2) {:.6}", kh, ks);
    let (mut ch, mut cs) = (0.0, 0.0);
    for n in [16, 1024] {
        ch = circle(&x, &y, 1.0, 1.0, n); cs = circle(&x, &y, 1.0, -1.0, n);
        println!("road 2, circle r = 1, {} steps: hyperbolic C {:.6} so K {:.6}; sphere C {:.6} so K {:.6}", n, ch, k_from(ch, 1.0), cs, k_from(cs, 1.0));
    }
    assert!((k_from(ch, 1.0) - kh).abs() < 1e-4 && (k_from(cs, 1.0) - ks).abs() < 1e-4);
    println!("exact: 2 pi sinh 1 = {:.6}, 2 pi sin 1 = {:.6}", 2.0 * PI * 1f64.sinh(), 2.0 * PI * 1f64.sin());

    // the house example: g = [[2, 1], [1, 1]] on the upper half-plane
    let g = m2(2.0, 1.0, 1.0, 1.0);
    let (lg, d1, d2, d3) = house(&g);
    let s5 = 5f64.sqrt();
    println!("house g: trace 3, eigenvalues {:.6} and {:.6}, fixed points {:.6} and {:.6}, axis centre 0.5 radius {:.6}", (3.0 + s5) / 2.0, (3.0 - s5) / 2.0, (1.0 - s5) / 2.0, (1.0 + s5) / 2.0, s5 / 2.0);
    println!("log g = {}; |log g| {:.6}, half-plane d(i, g i) {:.6}, 2 arccosh(3/2) {:.6}", show(&lg), d1, d2, d3);
    assert!((d1 - d2).abs() < 1e-12 && (d1 - d3).abs() < 1e-12);
    let h = sc(&lin(&g, &eye(2), re(1.0), re(1.0)), re(1.0 / s5)); // square root of g: (g + I) / sqrt(tr g + 2)
    let i1 = c(0.0, 1.0);
    let (q, gi) = (mob(&h, i1), mob(&g, i1));
    println!("g i = {:.6} + {:.6}i; midpoint q = h i = {:.6} + {:.6}i; d(i, q) {:.6}, d(q, g i) {:.6}", gi.re, gi.im, q.re, q.im, dh(i1, q), dh(q, gi));
    let s_i = |z: C| re(-1.0) / z;
    let sl: Vec<C> = [c(1e-6, 0.0), c(0.0, 1e-6)].iter().map(|&e| (s_i(i1 + e) - s_i(i1 - e)) / (e * re(2.0))).collect(); // slope of s_i at i, across and up
    let hinv = vec![vec![h[1][1], re(0.0) - h[0][1]], vec![re(0.0) - h[1][0], h[0][0]]];
    let s_q = |z: C| mob(&h, s_i(mob(&hinv, z))); // mirror at q = h (mirror at i) h^-1
    let ok = [c(0.3, 0.7), c(-2.0, 1.0), c(5.0, 0.1)].iter().all(|&z| (s_q(s_i(z)) - mob(&g, z)).abs() < 1e-12);
    println!("mirror at i: z -> -1/z, fixes i: {}, slope at i {:.6}; mirror at q after mirror at i equals g: {}", yn((s_i(i1) - i1).abs() < 1e-15), sl[0].re, yn(ok));
    println!("figure, axis centre (0.5, 0) radius 1.118034, ends (-0.618034, 0) (1.618034, 0), points i (0, 1), q (1, 1), g i (1.5, 0.5)");
    assert!(ok && (s_i(i1) - i1).abs() < 1e-15 && sl.iter().all(|v| (*v + re(1.0)).abs() < 1e-6) && [i1, q, gi].iter().all(|&z| ((z - re(0.5)).abs() - s5 / 2.0).abs() < 1e-12) && (dh(i1, q) - d1 / 2.0).abs() < 1e-12);

    // what breaks
    println!("wrong: drop the minus sign, sec {:.6}; metric tr(XY) instead of 2 tr(XY): sec {:.6}, |log g| {:.6}", -kh, kh * 2.0, d1 / 2f64.sqrt());
    let (hh, e) = (m2(0.5, 0.0, 0.0, -0.5), m2(0.0, 1.0, 0.0, 0.0)); // the AN group: x + iy -> y z + x, no mirror
    let vel: Vec<C> = [&hh, &e, &y].iter().map(|a| (mob(&expm(&sc(a, re(1e-6))), i1) - mob(&expm(&sc(a, re(-1e-6))), i1)) / re(2e-6)).collect();
    let naive = -(br(&br(&hh, &e), &e)[0][0].re * 2.0); // -<[[H, E], E], H>: minus its H-coefficient
    println!("velocities at i: H = X gives {:.6}i, E gives {:.6}, Y gives {:.6}", vel[0].im, vel[1].re, vel[2].re);
    println!("wrong: AN group, [H, E] = E: {}, naive sec {:.6}, true {:.6}", yn(gap(&br(&hh, &e), &e) < 1e-15), f(naive), kh);
    assert!(skew && (naive - kh).abs() > 0.5);
    let d = |a: [f64; 3]| -> M { (0..3).map(|i| (0..3).map(|j| re(if i == j { a[i] } else { 0.0 })).collect()).collect() };
    let pair = |i: usize, j: usize| -> M { (0..3).map(|a| (0..3).map(|b| re(if (a, b) == (i, j) || (a, b) == (j, i) { 0.5 } else { 0.0 })).collect()).collect() };
    let t12 = 1.0 / 12f64.sqrt();
    let (x3, f3) = (d([0.5, -0.5, 0.0]), d([t12, t12, -2.0 * t12]));
    let planes = [(x3.clone(), pair(0, 1)), (x3.clone(), pair(0, 2)), (x3.clone(), f3)];
    let nc: Vec<f64> = planes.iter().map(|(a, b)| sec(a, b, 1.0)).collect();
    let cp: Vec<f64> = planes.iter().map(|(a, b)| sec(&sc(a, i1), &sc(b, i1), -1.0)).collect();
    let j = |v: &Vec<f64>| v.iter().map(|t| format!("{:.6}", f(*t))).collect::<Vec<_>>().join(", ");
    println!("SL(3,R)/SO(3) planes: sec {}; SU(3)/SO(3): {}", j(&nc), j(&cp));
    assert!(nc[2].abs() < 1e-12 && (nc[1] + 0.25).abs() < 1e-12 && nc.iter().zip(&cp).all(|(a, b)| (a + b).abs() < 1e-12));

    // rank: dimension of the largest flat (commuting) subspace of p, by exact elimination
    let mut out = vec![];
    for n in [2i64, 3, 4, 5] {
        let nu = n as usize;
        let mut basis: Vec<Vec<Vec<i64>>> = (0..nu - 1).map(|i| (0..nu).map(|a| (0..nu).map(|b| (a == b && b == i) as i64 - (a == b && b == nu - 1) as i64).collect()).collect()).collect();
        for i in 0..nu { for k in i + 1..nu { basis.push((0..nu).map(|a| (0..nu).map(|b| ((a, b) == (i, k) || (a, b) == (k, i)) as i64).collect()).collect()); } }
        let hd: Vec<i64> = (0..n).map(|a| n + 1 - 2 * (a + 1)).collect();
        // [H, B] for diagonal H has entries (h_a - h_b) B_ab; flattened, one column per basis matrix
        let cols: Vec<Vec<i64>> = basis.iter().map(|bm| (0..nu * nu).map(|t| (hd[t / nu] - hd[t % nu]) * bm[t / nu][t % nu]).collect()).collect();
        let rows: Vec<Vec<i64>> = (0..nu * nu).map(|t| cols.iter().map(|cl| cl[t]).collect()).collect();
        let flat = basis.len() - rank(rows);
        assert!(basis.len() as i64 == (n * n - 1) - n * (n - 1) / 2 && flat as i64 == n - 1);
        out.push(format!("n = {}: dim p {}, rank {}", n, basis.len(), flat));
    }
    println!("SL(n,R)/SO(n): {}", out.join("; "));

    let ai = (2.0 * (((3.0 + s5) / 2.0).powi(2)).ln().powi(2)).sqrt(); // affine-invariant distance from I to g g^T = g^2
    println!("covariance ruler: d(I, g g^T) {:.6} = sqrt 2 x {:.6}, so sec {:.6}", ai, d1, kh / 2.0);
    assert!((ai - 2f64.sqrt() * d1).abs() < 1e-12);
    let rs: Vec<f64> = (0..9).map(|k| 0.25 * k as f64).collect();
    let line = |v: Vec<f64>| v.iter().map(|t| format!("{:.2}", t)).collect::<Vec<_>>().join(", ");
    println!("chart r: {}", line(rs.clone()));
    println!("chart flat: {}", line(rs.iter().map(|r| 2.0 * PI * r).collect()));
    println!("chart hyperbolic: {}", line(rs.iter().map(|&r| circle(&x, &y, r, 1.0, 1024)).collect()));
    println!("chart sphere: {}", line(rs.iter().map(|&r| circle(&x, &y, r, -1.0, 1024)).collect()));
    let (gt, rt) = (m2(5.0, 2.0, 2.0, 1.0), 2.5); // try: change the matrix or the radius
    let (_, e1, _, e3) = house(&gt);
    let (cth, cts) = (circle(&x, &y, rt, 1.0, 1024), circle(&x, &y, rt, -1.0, 1024));
    println!("try: g = [[{:.0}, {:.0}], [{:.0}, {:.0}]]: |log g| {:.6}, 2 arccosh({}) {:.6}; r = {}: flat C {:.6}, hyperbolic C {:.6} K {:.6}, sphere C {:.6} K {:.6}",
             gt[0][0].re, gt[0][1].re, gt[1][0].re, gt[1][1].re, e1, tr(&gt).re / 2.0, e3, rt, 2.0 * PI * rt, cth, k_from(cth, rt), cts, k_from(cts, rt));
    println!("ALL CHECKS PASS");
}

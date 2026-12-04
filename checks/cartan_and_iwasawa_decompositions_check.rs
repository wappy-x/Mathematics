// Cartan and Iwasawa decompositions -- the same check as the Python, in Rust.
// No crates: matrices are Vec<Vec<f64>>, and a small fraction type does the exact LDL.
type M = Vec<Vec<f64>>;

fn mul(a: &M, b: &M) -> M {
    (0..a.len()).map(|i| (0..b[0].len()).map(|j| { let mut s = 0.0; for t in 0..b.len() { s += a[i][t] * b[t][j] } s }).collect()).collect()
}
fn tp(a: &M) -> M { (0..a[0].len()).map(|j| (0..a.len()).map(|i| a[i][j]).collect()).collect() }
fn lin(a: &M, b: &M, s: f64, t: f64) -> M { (0..a.len()).map(|i| (0..a.len()).map(|j| s * a[i][j] + t * b[i][j]).collect()).collect() }
fn eye(n: usize) -> M { (0..n).map(|i| (0..n).map(|j| if i == j { 1.0 } else { 0.0 }).collect()).collect() }
fn diag(d: &[f64]) -> M { (0..d.len()).map(|i| (0..d.len()).map(|j| if i == j { d[i] } else { 0.0 }).collect()).collect() }
fn gap(a: &M, b: &M) -> f64 { let mut m = 0.0f64; for i in 0..a.len() { for j in 0..a.len() { m = m.max((a[i][j] - b[i][j]).abs()) } } m }
fn trace(a: &M) -> f64 { let mut s = 0.0; for i in 0..a.len() { s += a[i][i] } s }
fn det(a: &M) -> f64 {
    if a.len() == 2 { return a[0][0] * a[1][1] - a[0][1] * a[1][0] }
    let mut s = 0.0;
    for j in 0..3 { s += (if j % 2 == 0 { 1.0 } else { -1.0 }) * a[0][j] * det(&a[1..].iter().map(|r| [&r[..j], &r[j + 1..]].concat()).collect()) }
    s
}
fn f6(x: f64) -> String { format!("{:.6}", if x.abs() < 5e-13 { 0.0 } else { x }) }
fn yes(e: f64) -> &'static str { if e < 1e-12 { "yes" } else { "no" } }
fn show(a: &M) -> String { format!("[{}]", a.iter().map(|r| format!("[{}]", r.iter().map(|&x| f6(x)).collect::<Vec<_>>().join(", "))).collect::<Vec<_>>().join(", ")) }
fn vecs(v: &[f64]) -> String { format!("({})", v.iter().map(|&x| f6(x)).collect::<Vec<_>>().join(", ")) }
fn gram_schmidt(g: &M) -> (M, M) {           // columns of g -> g = k r, k orthonormal, r upper triangular
    let (n, cols) = (g.len(), tp(g));
    let (mut qs, mut r): (M, M) = (vec![], vec![vec![0.0; n]; n]);
    for j in 0..n {
        let mut w = cols[j].clone();
        for i in 0..j {
            let mut s = 0.0; for t in 0..n { s += qs[i][t] * cols[j][t] } r[i][j] = s;
            w = (0..n).map(|t| w[t] - r[i][j] * qs[i][t]).collect();
        }
        let mut s = 0.0; for x in &w { s += x * x } r[j][j] = s.sqrt();
        qs.push(w.iter().map(|x| if r[j][j] > 1e-12 { x / r[j][j] } else { 0.0 }).collect());
    }
    (tp(&qs), r)
}
fn jacobi(s: &M) -> (Vec<f64>, M) {           // symmetric s -> eigenvalues (largest first), rotation v
    let n = s.len();
    let (mut a, mut v) = (s.clone(), eye(n));
    for _ in 0..30 { for p in 0..n { for q in p + 1..n {
        let th = 0.5 * (2.0 * a[p][q]).atan2(a[q][q] - a[p][p]);
        let mut j = eye(n); j[p][p] = th.cos(); j[q][q] = th.cos(); j[p][q] = th.sin(); j[q][p] = -j[p][q];
        a = mul(&tp(&j), &mul(&a, &j)); v = mul(&v, &j);
    } } }
    let mut order: Vec<usize> = (0..n).collect();
    order.sort_by(|&x, &y| (-a[x][x]).partial_cmp(&-a[y][y]).unwrap());
    let mut v: M = (0..n).map(|i| order.iter().map(|&c| v[i][c]).collect()).collect();
    if det(&v) < 0.0 { for r in v.iter_mut() { r[n - 1] = -r[n - 1] } }
    (order.iter().map(|&i| a[i][i]).collect(), v)
}
fn expm(x: &M) -> M {                           // exp by its power series, 40 terms
    let (mut out, mut term) = (eye(x.len()), eye(x.len()));
    for k in 1..40 { term = mul(&term, x).iter().map(|r| r.iter().map(|t| t / k as f64).collect()).collect(); out = lin(&out, &term, 1.0, 1.0) } out
}
#[derive(Clone, Copy, PartialEq)]
struct Q(i64, i64);                             // exact fraction, numerator over positive denominator
fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn q(n: i64, d: i64) -> Q { let s = if d < 0 { -1 } else { 1 }; let g = gcd(n, d).max(1); Q(s * n / g, s * d / g) }
impl std::ops::Sub for Q { type Output = Q; fn sub(self, o: Q) -> Q { q(self.0 * o.1 - o.0 * self.1, self.1 * o.1) } }
impl std::ops::Mul for Q { type Output = Q; fn mul(self, o: Q) -> Q { q(self.0 * o.0, self.1 * o.1) } }
impl std::ops::Div for Q { type Output = Q; fn div(self, o: Q) -> Q { q(self.0 * o.1, self.1 * o.0) } }
impl Q { fn s(&self) -> String { if self.1 == 1 { format!("'{}'", self.0) } else { format!("'{}/{}'", self.0, self.1) } } fn f(&self) -> f64 { self.0 as f64 / self.1 as f64 } }
fn br(x: &M, y: &M) -> M { lin(&mul(x, y), &mul(y, x), 1.0, -1.0) }
fn unit(i: usize, j: usize) -> M { (0..3).map(|r| (0..3).map(|s| if (r, s) == (i, j) { 1.0 } else { 0.0 }).collect()).collect() }
fn coords(x: &M) -> Vec<f64> {
    let mut c: Vec<f64> = (0..9).filter(|t| t % 4 != 0).map(|t| x[t / 3][t % 3]).collect(); c.push(x[0][0]); c.push(x[0][0] + x[1][1]); c
}
fn ad(x: &M, basis: &[M]) -> M { tp(&basis.iter().map(|b| coords(&br(x, b))).collect()) }
fn kill(x: &M, y: &M, basis: &[M]) -> f64 { trace(&mul(&ad(x, basis), &ad(y, basis))) }
fn theta(x: &M) -> M { lin(&tp(x), x, -1.0, 0.0) }
fn main() {
    println!("the example g, a 3 by 3 matrix of determinant 1");
    let g: M = vec![vec![1.0, 2.0, 0.0], vec![0.0, 1.0, 0.0], vec![1.0, 0.0, 1.0]];
    println!("g = {}, det {:.0}", show(&g), det(&g));
    println!("Iwasawa G = KAN, road one: Gram-Schmidt on the columns");
    let (k, r) = gram_schmidt(&g);
    let a: Vec<f64> = (0..3).map(|i| r[i][i]).collect();
    let n: M = (0..3).map(|i| (0..3).map(|j| r[i][j] / r[i][i]).collect()).collect();
    println!("k = {}, det {:.6}", show(&k), det(&k));
    println!("a = diag{}, product {}", vecs(&a), f6(a[0] * a[1] * a[2]));
    println!("n = {}", show(&n));
    println!("k^T k = I and k a n = g to 1e-12: {}", yes(gap(&mul(&tp(&k), &k), &eye(3)) + gap(&mul(&k, &mul(&diag(&a), &n)), &g)));
    let gi: Vec<Vec<i64>> = g.iter().map(|r| r.iter().map(|&x| x as i64).collect()).collect();   // road two: exact LDL
    let mi: Vec<Vec<i64>> = (0..3).map(|i| (0..3).map(|j| (0..3).map(|t| gi[t][i] * gi[t][j]).sum()).collect()).collect();
    let mq: Vec<Vec<Q>> = mi.iter().map(|r| r.iter().map(|&x| q(x, 1)).collect()).collect();
    let (mut d, mut l) = (vec![q(0, 1); 3], (0..3).map(|i| (0..3).map(|j| q((i == j) as i64, 1)).collect()).collect::<Vec<Vec<Q>>>());
    for j in 0..3 {
        d[j] = mq[j][j]; for t in 0..j { d[j] = d[j] - l[t][j] * l[t][j] * d[t] }
        for i in j + 1..3 { let mut s = mq[j][i]; for t in 0..j { s = s - l[t][j] * l[t][i] * d[t] } l[j][i] = s / d[j] }
    }
    let qrow = |r: &Vec<Q>| format!("[{}]", r.iter().map(|x| x.s()).collect::<Vec<_>>().join(", "));
    println!("road two, exact: g^T g = {:?}; a^2 = {}", mi, qrow(&d));
    println!("  n from exact LDL: [{}]", l.iter().map(|r| qrow(r)).collect::<Vec<_>>().join(", "));
    println!("  so a = diag(sqrt 2, sqrt 3, 1/sqrt 6) = {}", vecs(&d.iter().map(|x| x.f().sqrt()).collect::<Vec<_>>()));
    println!("Cartan G = KAK, road one: Jacobi rotations on g^T g");
    let mf: M = mi.iter().map(|r| r.iter().map(|&x| x as f64).collect()).collect();
    let (lam, v) = jacobi(&mf);
    let sig: Vec<f64> = lam.iter().map(|x| x.sqrt()).collect();
    let (k1, k2) = (mul(&g, &mul(&v, &diag(&sig.iter().map(|s| 1.0 / s).collect::<Vec<_>>()))), tp(&v));
    println!("singular values sigma = {}, product {}, sum of squares {}", vecs(&sig), f6(sig[0] * sig[1] * sig[2]), f6(lam[0] + lam[1] + lam[2]));
    println!("k = {}, det {:.6}", show(&k1), det(&k1));
    println!("k' = {}, det {:.6}", show(&k2), det(&k2));
    println!("k a k' = g to 1e-12: {}", yes(gap(&mul(&k1, &mul(&diag(&sig), &k2)), &g)));
    let mut c1 = 0; for i in 0..3 { for j in i + 1..3 { c1 += mi[i][i] * mi[j][j] - mi[i][j] * mi[i][j] } }
    let c = [mi[0][0] + mi[1][1] + mi[2][2], c1, det(&mf).round() as i64];
    let cp = |x: f64| x.powi(3) - c[0] as f64 * x.powi(2) + c[1] as f64 * x - c[2] as f64;
    let mut roots = vec![];                     // road two: bisection on the characteristic polynomial
    for s in 0..100 * c[0] {
        let (mut lo, mut hi) = (s as f64 / 100.0, (s + 1) as f64 / 100.0);
        if cp(lo) * cp(hi) < 0.0 {
            for _ in 0..80 { let mid = (lo + hi) / 2.0; if cp(lo) * cp(mid) > 0.0 { lo = mid } else { hi = mid } }
            roots.push(lo);
        }
    }
    roots.sort_by(|x, y| y.partial_cmp(x).unwrap());
    println!("road two: lambda^3 - {} lambda^2 + {} lambda - {} = 0 has roots {}, square roots {}", c[0], c[1], c[2], vecs(&roots), vecs(&roots.iter().map(|x| x.sqrt()).collect::<Vec<_>>()));
    let x = mul(&v, &mul(&diag(&sig.iter().map(|s| s.ln()).collect::<Vec<_>>()), &tp(&v)));
    let kp = mul(&g, &expm(&lin(&x, &x, -1.0, 0.0)));
    println!("polar form g = u exp(X): X = {}, trace {}", show(&x), f6(trace(&x)));
    println!("exp(2X) = g^T g to 1e-12: {}; polar u = {}", yes(gap(&expm(&lin(&x, &x, 2.0, 0.0)), &mf)), show(&kp));
    println!("polar u = k k' from KAK to 1e-12: {}", yes(gap(&kp, &mul(&k1, &k2))));
    let y = lin(&g, &eye(3), 1.0, -1.0);
    let (sk, sy) = (lin(&y, &tp(&y), 0.5, -0.5), lin(&y, &tp(&y), 0.5, 0.5));
    println!("Y = g - I = {} = skew part {} + symmetric part {}", show(&y), show(&sk), show(&sy));
    let mut basis: Vec<M> = (0..9).filter(|t| t % 4 != 0).map(|t| unit(t / 3, t % 3)).collect();
    basis.push(diag(&[1.0, -1.0, 0.0])); basis.push(diag(&[0.0, 1.0, -1.0]));
    for (lab, p, qq) in [("B(skew, skew)", &sk, &sk), ("B(sym, sym)", &sy, &sy), ("B(skew, sym)", &sk, &sy), ("B(Y, Y)", &y, &y)] {
        println!("{}: trace of ad ad {}; 6 tr(XY) {}", lab, f6(kill(p, qq, &basis)), f6(6.0 * trace(&mul(p, qq))));
    }
    let z = diag(&[1.0, -1.0, 0.0]);
    let mut kb: Vec<M> = vec![];
    for s in [-1.0, 1.0] { for i in 0..3 { for j in i + 1..3 { kb.push(lin(&unit(i, j), &unit(j, i), 1.0, s)) } } }
    kb.push(z.clone()); kb.push(diag(&[1.0, 1.0, -2.0]));
    let gram: M = kb.iter().map(|p| kb.iter().map(|qq| kill(p, qq, &basis)).collect()).collect();
    let mut off = 0.0f64; for i in 0..8 { for j in 0..8 { if i != j { off = off.max(gram[i][j].abs()) } } }
    println!("B on 3 skew (k), then 5 symmetric traceless (p) basis members: {}; largest pairing of two different members {}",
             (0..8).map(|i| format!("{:.0}", gram[i][i])).collect::<Vec<_>>().join(", "), f6(off));
    let (e_good, e_bad) = (gap(&theta(&br(&y, &z)), &br(&theta(&y), &theta(&z))), gap(&tp(&br(&y, &z)), &br(&tp(&y), &tp(&z))));
    println!("theta(X) = -X^T keeps brackets: |theta[Y,H] - [theta Y, theta H]| = {}", f6(e_good));
    println!("house example: h = [[2, 1], [1, 1]] in SL(2,R)");
    let h: M = vec![vec![2.0, 1.0], vec![1.0, 1.0]]; let (hk, hr) = gram_schmidt(&h);
    println!("KAN: turn {} rad ({:.2} deg), a = diag{}, n = [[1, {}], [0, 1]]", f6(hk[1][0].atan2(hk[0][0])), hk[1][0].atan2(hk[0][0]).to_degrees(), vecs(&[hr[0][0], hr[1][1]]), f6(hr[0][1] / hr[0][0]));
    let hs: Vec<f64> = jacobi(&mul(&tp(&h), &h)).0.iter().map(|x| x.sqrt()).collect();
    let (zr, zi) = ((1.0 * 1.0 + 2.0 * 1.0) / 2.0, (2.0 * 1.0 - 1.0 * 1.0) / 2.0);   // (1 + 2i) / (1 + i)
    let dist = (1.0 + (zr * zr + (zi - 1.0f64).powi(2)) / (2.0 * zi)).acosh();
    println!("KAK: sigma = {}; 2 ln sigma_1 = {}", vecs(&hs), f6(2.0 * hs[0].ln()));
    println!("h moves i to {} + {} i, hyperbolic distance {}; 2 arccosh(3/2) = {}", f6(zr), f6(zi), f6(dist), f6(2.0 * 1.5f64.acosh()));
    println!("what breaks");
    println!("Iwasawa a read as singular values: {} against {}", vecs(&a), vecs(&sig));
    println!("theta(X) = +X^T as the involution: |theta[Y,H] - [theta Y, theta H]| = {}", f6(e_bad));
    let gm: M = g.iter().map(|r| vec![-r[0], r[1], r[2]]).collect();
    println!("first column negated, det {:.0}: Gram-Schmidt k has det {:.6}, not a rotation", det(&gm), det(&gram_schmidt(&gm).0));
    let gs: M = g.iter().map(|r| vec![r[0], r[1], r[0] + r[1]]).collect();
    println!("third column = first + second, det {:.0}: third Gram-Schmidt length {}", det(&gs), f6(gram_schmidt(&gs).1[2][2]));
    assert!((det(&k) - 1.0).abs() < 1e-12 && gap(&mul(&k, &mul(&diag(&a), &n)), &g) < 1e-12);   // k a n rebuilds g
    assert!((0..3).all(|i| (a[i] - d[i].f().sqrt()).abs() < 1e-12 && (0..3).all(|j| (n[i][j] - l[i][j].f()).abs() < 1e-12)));
    assert!((0..3).all(|i| (lam[i] - roots[i]).abs() < 1e-9) && (sig[0] * sig[1] * sig[2] - 1.0).abs() < 1e-12);
    assert!((det(&k1) - 1.0).abs() < 1e-12 && gap(&mul(&tp(&k1), &k1), &eye(3)) < 1e-12 && gap(&mul(&k1, &mul(&diag(&sig), &k2)), &g) < 1e-12);
    assert!(gap(&expm(&lin(&x, &x, 2.0, 0.0)), &mf) < 1e-9 && gap(&kp, &mul(&k1, &k2)) < 1e-9 && trace(&x).abs() < 1e-12);
    assert!((kill(&sy, &sy, &basis) - 6.0 * trace(&mul(&sy, &sy))).abs() < 1e-9 && kill(&sy, &sy, &basis) > 0.0 && 0.0 > kill(&sk, &sk, &basis));
    assert!((0..8).map(|i| gram[i][i] > 0.0).collect::<Vec<_>>() == [false, false, false, true, true, true, true, true] && off < 1e-9);
    assert!((kill(&y, &y, &basis) - 6.0 * trace(&mul(&y, &y))).abs() < 1e-9 && e_good < 1e-12 && 1e-12 < e_bad);
    assert!((dist - 2.0 * hs[0].ln()).abs() < 1e-12 && (dist - 2.0 * 1.5f64.acosh()).abs() < 1e-12);
    println!("ALL CHECKS PASS");
}

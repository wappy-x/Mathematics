// Unitary representations of SL(2, R) -- the same check as the Python, in Rust.
// No crates.  Three roads reach the ladder rule r_n = lam + n(n + 2)/4:
// (1) 2 by 2 matrices fix the brackets; (2) the series is built on the circle
// and its raising and lowering operators are measured by Fourier sums; (3)
// finite-difference Laplacians on the upper half-plane read off lam directly.
use std::f64::consts::PI;
use std::ops::{Add, Div, Mul, Sub};

#[derive(Clone, Copy)]
struct C { re: f64, im: f64 }
fn c(re: f64, im: f64) -> C { C { re, im } }
impl Add for C { type Output = C; fn add(self, o: C) -> C { c(self.re + o.re, self.im + o.im) } }
impl Sub for C { type Output = C; fn sub(self, o: C) -> C { c(self.re - o.re, self.im - o.im) } }
impl Mul for C { type Output = C; fn mul(self, o: C) -> C { c(self.re * o.re - self.im * o.im, self.re * o.im + self.im * o.re) } }
impl Div for C {
    type Output = C;
    fn div(self, o: C) -> C { let d = o.re * o.re + o.im * o.im; c((self.re * o.re + self.im * o.im) / d, (self.im * o.re - self.re * o.im) / d) }
}
impl C {
    fn abs(self) -> f64 { self.re.hypot(self.im) }
    fn conj(self) -> C { c(self.re, -self.im) }
    fn exp(self) -> C { let m = self.re.exp(); c(m * self.im.cos(), m * self.im.sin()) }
    fn ln(self) -> C { c(self.abs().ln(), self.im.atan2(self.re)) }
}
fn r(x: f64) -> C { c(x, 0.0) }
type M = [[C; 2]; 2];
fn mul(a: &M, b: &M) -> M {
    let mut o = [[r(0.0); 2]; 2];
    for i in 0..2 { for j in 0..2 { o[i][j] = a[i][0] * b[0][j] + a[i][1] * b[1][j] } }
    o
}
fn lin(x: C, a: &M, y: C, b: &M) -> M {
    let mut o = [[r(0.0); 2]; 2];
    for i in 0..2 { for j in 0..2 { o[i][j] = x * a[i][j] + y * b[i][j] } }
    o
}
fn br(a: &M, b: &M) -> M { lin(r(1.0), &mul(a, b), r(-1.0), &mul(b, a)) }
fn same(a: &M, b: &M) -> bool { (0..4).all(|k| (a[k / 2][k % 2] - b[k / 2][k % 2]).abs() < 1e-12) }
fn yn(claim: bool) -> &'static str { if claim { "yes" } else { "no" } }

const N: usize = 32;                                   // Fourier sample points on the circle
fn coeff(x: &M, s: C, n: i64, m: i64) -> C {          // coefficient of e_m in drho(X) e_n
    let mut tot = r(0.0);
    for j in 0..N {
        let th = 2.0 * PI * j as f64 / N as f64;
        let (cs, sn) = (r(th.cos()), r(th.sin()));
        let w0 = r(0.0) - (x[0][0] * cs + x[0][1] * sn);
        let w1 = r(0.0) - (x[1][0] * cs + x[1][1] * sn);
        let val = r(-2.0) * s * (w0 * cs + w1 * sn) + c(0.0, n as f64) * (w1 * cs - w0 * sn);
        tot = tot + val * c(0.0, (n - m) as f64 * th).exp();
    }
    tot / r(N as f64)
}
fn lam_of(s: C) -> f64 { (s * (r(1.0) - s)).re }
fn r_rule(lam: f64, n: i64) -> f64 { lam + (n * (n + 2)) as f64 / 4.0 }
fn norms(lam: f64) -> Vec<f64> {                      // |v_n|^2 with |v_0|^2 = 1, n even
    let (mut out, mut up, mut down) = (vec![1.0; 7], 1.0, 1.0);
    for k in 0..3 {
        let n = 2 * k as i64;
        up *= r_rule(lam, n); out[4 + k] = up;
        down /= r_rule(lam, -n - 2); out[2 - k] = down;
    }
    out
}
fn mob(g: &[[f64; 2]; 2], z: C) -> C { (r(g[0][0]) * z + r(g[0][1])) / (r(g[1][0]) * z + r(g[1][1])) }
fn lap(f: &dyn Fn(C) -> C, z: C, h: f64, k: f64) -> C { // -y^2 (f_xx + f_yy) + i k y f_x
    let (hx, hy) = (r(h), c(0.0, h));
    let fxx = (f(z + hx) - r(2.0) * f(z) + f(z - hx)) / r(h * h);
    let fyy = (f(z + hy) - r(2.0) * f(z) + f(z - hy)) / r(h * h);
    r(-z.im * z.im) * (fxx + fyy) + c(0.0, k * z.im) * (f(z + hx) - f(z - hx)) / r(2.0 * h)
}
fn e4(z: C) -> C {
    let q = (c(0.0, 2.0 * PI) * z).exp();
    let (mut tot, mut qn) = (r(1.0), r(1.0));
    for n in 1..30i64 {
        qn = qn * q;
        let sig: i64 = (1..=n).filter(|d| n % d == 0).map(|d| d * d * d).sum();
        tot = tot + r(240.0 * sig as f64) * qn;
    }
    tot
}
fn join(v: &[f64], fmt: fn(f64) -> String) -> String { v.iter().map(|&x| fmt(x)).collect::<Vec<_>>().join(", ") }

fn main() {
    let (z, one) = (r(0.0), r(1.0));
    let h0: M = [[one, z], [z, r(-1.0)]];
    let v: M = [[z, one], [one, z]];
    let w: M = [[z, one], [r(-1.0), z]];             // W turns: SO(2)
    let hp = lin(c(0.0, -1.0), &w, z, &w);           // H' = -iW reads the weight
    let ep = lin(r(0.5), &h0, c(0.0, 0.5), &v);
    let em = lin(r(0.5), &h0, c(0.0, -0.5), &v);
    let cas2 = lin(one, &mul(&hp, &hp), r(2.0), &lin(one, &mul(&ep, &em), one, &mul(&em, &ep)));
    println!("brackets [H',E+] = 2E+, [H',E-] = -2E-, [E+,E-] = H': {} {} {}", yn(same(&br(&hp, &ep), &lin(r(2.0), &ep, z, &ep))),
             yn(same(&br(&hp, &em), &lin(r(-2.0), &em, z, &em))), yn(same(&br(&ep, &em), &hp)));
    let lam2 = -cas2[0][0].re / 4.0;
    println!("2-dim rep: Casimir C = {:.4}, lam = -C/4 = {:.4}; r_-1 = {:.4}, r_1 = {:.4}",
             cas2[0][0].re, lam2, lam2 + (-1.0) * 1.0 / 4.0, lam2 + 1.0 * 3.0 / 4.0);

    let r_model = |s: C, n: i64| -> f64 { (r(-1.0) * coeff(&ep, s, n, n + 2) * coeff(&em, s, n + 2, n)).re };
    let t = 9.53369526135;                           // first Maass cusp form on SL(2, Z)
    let phi = (1.0 + 5f64.sqrt()) / 2.0;
    println!("principal: t^2 = {:.4}, lam = 1/4 + t^2 = {:.4}", t * t, 0.25 + t * t);
    let cases = [("principal, t = 9.5337", c(0.5, t)), ("complementary, s = 39/64", r(39.0 / 64.0)),
                 ("even, s = golden ratio", r(phi)), ("even, s = 2", r(2.0))];
    let mut worst: f64 = 0.0;
    for (name, s) in cases {
        let lam = lam_of(s);
        let rs: Vec<f64> = (-3..4).map(|k| r_rule(lam, 2 * k)).collect();
        for k in -3..4 { worst = worst.max((r_model(s, 2 * k) - r_rule(lam, 2 * k)).abs()) }
        println!("{}: lam = {:.4}; r_n at n=-6..6: {}", name, lam, join(&rs, |x| format!("{:.4}", x)));
    }
    println!("circle model against the rule, 28 rungs, every gap below 1e-9: {}", yn(worst < 1e-9));

    let s = c(0.5, t);
    let cas: Vec<f64> = [-4i64, 0, 4].iter().map(|&n| (n * n) as f64 - 2.0 * r_model(s, n - 2) - 2.0 * r_model(s, n)).collect();
    let (a0, b0) = (coeff(&ep, s, 0, 2), coeff(&em, s, 2, 0));
    println!("principal Casimir on weights -4, 0, 4: {}; -4 lam = {:.4}", join(&cas, |x| format!("{:.4}", x)), -4.0 * lam_of(s));
    println!("principal, L2 on the circle: |E+ e_0|^2 = {:.4}, E+ = -(E-)*: {}", a0.abs().powi(2), yn((a0 + b0.conj()).abs() < 1e-9));
    println!("lam = -1, norms |v_n|^2 at n=-6..6: {}", join(&norms(-1.0), |x| format!("{:+.2}", x)));
    println!("complementary on odd weights: r_-1 = {:.4}", r_rule(lam_of(r(39.0 / 64.0)), -1));
    println!("D_4+ (lam = -2), norm ratios r_4, r_6, r_8: {:.0}, {:.0}, {:.0}", r_rule(-2.0, 4), r_rule(-2.0, 6), r_rule(-2.0, 8));

    let (mut agree, mut count) = (true, [0, 0]);     // lam = k/1000 exactly, two-sided ladders
    for par in 0..2i64 {
        for k in -3000..=3000i64 {
            let brute = (-200..=200).map(|j| 2 * j + par).filter(|&n| n <= 400)
                .all(|n| 4 * k + 1000 * n * (n + 2) > 0);
            let rule = if par == 0 { k > 0 } else { 4 * k > 1000 };
            agree &= brute == rule;
            count[par as usize] += brute as i64;
        }
    }
    println!("lam = k/1000 in [-3, 3]: unitary even ladders {}, odd {}; scan = Bargmann rule: {}", count[0], count[1], yn(agree));

    let (z0, g) = (c(0.3, 1.1), [[2.0, 1.0], [1.0, 1.0]]);
    let ell = 2.0 * 1.5f64.acosh();
    println!("house g: trace 3, translation length 2 arccosh(3/2) = {:.4}, fixed points {:.4}, {:.4}", ell, (1.0 - 5f64.sqrt()) / 2.0, phi);
    let ys = move |q: C| (s * r(q.im).ln()).exp();
    let gys = move |q: C| (s * r(mob(&g, q).im).ln()).exp();
    let f4 = |q: C| r(q.im * q.im) * e4(q);
    let (mut l1, mut l2, mut l3, mut l4) = (z, z, z, z);
    for (h, hs) in [(1e-3, "0.001"), (5e-4, "0.0005")] {
        l1 = lap(&ys, z0, h, 0.0) / ys(z0);
        l2 = lap(&gys, z0, h, 0.0) / gys(z0);
        l3 = lap(&f4, z0, h, 4.0) / f4(z0);
        l4 = lap(&f4, z0, h, 0.0) / f4(z0);
        println!("h = {}: Lap y^s / y^s = {:.4}, Lap of y^s moved by g = {:.4}, weight-4 Lap of y^2 E4 = {:.4}, plain Lap = {:.2}{:+.2}i",
                 hs, l1.re, l2.re, l3.re, l4.re, l4.im);
    }
    let (lhs, rhs) = (e4(r(-1.0) / z0), z0 * z0 * z0 * z0 * e4(z0));
    println!("E4(-1/z) = {:.6}{:+.6}i, z^4 E4(z) = {:.6}{:+.6}i at z = 0.3+1.1i", lhs.re, lhs.im, rhs.re, rhs.im);

    assert!(same(&br(&hp, &ep), &lin(r(2.0), &ep, z, &ep)) && same(&br(&ep, &em), &hp)); // the sl(2) triple
    assert!((cas2[0][0] - r(3.0)).abs() < 1e-12 && cas2[0][1].abs() < 1e-12);          // C = n(n+2), n = 1
    assert!(worst < 1e-9);                                                              // circle model = rule
    assert!(cas.iter().all(|&x| (x + 4.0 * lam_of(s)).abs() < 1e-8));                  // one Casimir per ladder
    assert!((a0.abs().powi(2) - r_rule(lam_of(s), 0)).abs() < 1e-8);                    // L2 norm = r_0
    assert!(agree && count[0] == 3000 && count[1] == 2750);                             // Bargmann by scan
    assert!((l1 - r(lam_of(s))).abs() < 1e-2 && (l2 - r(lam_of(s))).abs() < 1e-2);      // Laplacian = Casimir
    assert!((l3 + r(2.0)).abs() < 1e-4 && (l4 + r(2.0)).abs() > 1.0);                   // weight 4: lam = -2
    assert!((lhs - rhs).abs() < 1e-9);                                                  // E4 is modular
    assert!(norms(-1.0).iter().filter(|&&x| x > 0.0).count() == 1);                     // lam = -1: indefinite
    println!("ALL CHECKS PASS");
}

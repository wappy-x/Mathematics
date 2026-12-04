// Howe-Moore for SL(2, R) -- the check behind the card.  Rust std only.
// Matrices are arrays [a, b, c, d] for [[a, b], [c, d]].  Every number on the
// card is printed here.  Roads: closed forms against grid sums, Monte Carlo
// against exact measures, and the Mautner limits against matrix products.
use std::f64::consts::PI;
type M = [f64; 4];

fn mul(p: M, q: M) -> M {
    [p[0]*q[0] + p[1]*q[2], p[0]*q[1] + p[1]*q[3], p[2]*q[0] + p[3]*q[2], p[2]*q[1] + p[3]*q[3]]
}
fn a(t: f64) -> M { [t.exp(), 0.0, 0.0, (-t).exp()] }
fn n(s: f64) -> M { [1.0, s, 0.0, 1.0] }
fn nlow(s: f64) -> M { [1.0, 0.0, s, 1.0] }
fn k(th: f64) -> M { [th.cos(), -th.sin(), th.sin(), th.cos()] }
fn dist(p: M, q: M) -> f64 {
    let mut s = 0.0;
    for i in 0..4 { s += (p[i] - q[i]) * (p[i] - q[i]); }
    s.sqrt()
}
fn coef_formula(g: M) -> f64 {
    let mut s = 0.0;
    for x in g { s += x * x; }
    2.0 / (2.0 + s).sqrt()
}
fn coef_grid(g: M) -> f64 {
    let (l, m) = (4.0, 400);
    let gi = [g[3], -g[1], -g[2], g[0]];
    let h = 2.0 * l / m as f64;
    let mut tot = 0.0;
    for i in 0..m {
        let u = -l + (i as f64 + 0.5) * h;
        for j in 0..m {
            let v = -l + (j as f64 + 0.5) * h;
            let (p, q) = (gi[0]*u + gi[1]*v, gi[2]*u + gi[3]*v);
            tot += (-PI * (p*p + q*q + u*u + v*v)).exp();
        }
    }
    tot * h * h / 0.5
}
struct Rng(u64);
impl Rng {
    fn next(&mut self) -> f64 {
        self.0 = self.0.wrapping_add(0x9E3779B97F4A7C15);
        let mut z = self.0;
        z = (z ^ (z >> 30)).wrapping_mul(0xBF58476D1CE4E5B9);
        z = (z ^ (z >> 27)).wrapping_mul(0x94D049BB133111EB);
        ((z ^ (z >> 31)) >> 11) as f64 / 9007199254740992.0
    }
}
fn frame(x: f64, y: f64, th: f64) -> M { mul([y.sqrt(), x / y.sqrt(), 0.0, 1.0 / y.sqrt()], k(th)) }
fn height(mut g: M, invert: bool) -> f64 {
    for _ in 0..500 {
        let [p, q, r, s] = g;
        let den = r*r + s*s;
        let (x, y) = ((p*r + q*s) / den, 1.0 / den);
        let m = (x + 0.5).floor();
        if m != 0.0 { g = [p - m*r, q - m*s, r, s]; }
        else if invert && x*x + y*y < 1.0 { g = [-r, -s, p, q]; }
        else { return y; }
    }
    panic!("no reduction");
}
fn share(starts: &Vec<(M, f64)>, flow: M, invert: bool, level: f64) -> f64 {
    let (mut c, mut tot) = (0, 0);
    for (s0, y0) in starts {
        if *y0 > level {
            tot += 1;
            if height(mul(*s0, flow), invert) > level { c += 1; }
        }
    }
    c as f64 / tot as f64
}

fn main() {
    println!("1. Mautner: a_t n_1 a_-t = n_(e^(2t)), shrinking to the identity as t -> -infinity");
    for t in [1.0f64, 0.0, -1.0, -3.0, -6.0] {
        let m = mul(mul(a(t), n(1.0)), a(-t));
        assert!((m[1] - (2.0*t).exp()).abs() < 1e-9 * (2.0*t).exp() && m[2] == 0.0);
        println!("conj,t={:+.0},top_right={:.6},distance_to_identity={:.6}", t, m[1], dist(m, [1.0, 0.0, 0.0, 1.0]));
    }
    println!("2. Mautner, unipotent to diagonal: n_x nlow_eps n_y = [[e^t, 0], [eps, e^-t]] -> a_t");
    for eps in [0.1f64, 0.01, 0.001] {
        let t = 1.0f64;
        let (x, y) = ((t.exp() - 1.0) / eps, ((-t).exp() - 1.0) / eps);
        let m = mul(mul(n(x), nlow(eps)), n(y));
        assert!(dist(m, [t.exp(), 0.0, eps, (-t).exp()]) < 1e-9);
        println!("squeeze,eps={},x={:.6},y={:.6},distance_to_a_1={:.6}", eps, x, y, dist(m, a(t)));
    }
    println!("3. Gaussian f = exp(-pi |v|^2) in L2(R^2): c(g) = <f(g^-1 v), f> / |f|^2");
    let g: M = [2.0, 1.0, 1.0, 1.0];
    for (name, m) in [("identity", [1.0, 0.0, 0.0, 1.0]), ("g", g), ("a_1", a(1.0)), ("a_3", a(3.0)),
                      ("n_5", n(5.0)), ("k_0.7", k(0.7))] {
        let (cf, cg) = (coef_formula(m), coef_grid(m));
        assert!((cf - cg).abs() < 1e-9);
        println!("coef,{},formula={:.6},grid={:.6}", name, cf, cg);
    }
    assert!((coef_formula(a(1.0)) - 1.0 / 1.0f64.cosh()).abs() < 1e-12);
    let mut p = g;
    for j in 1..5 {
        let tr = p[0] + p[3];
        assert!((coef_formula(p) - 2.0 / tr).abs() < 1e-12);
        println!("power,g^{},trace={:.0},coef={:.6},2/trace={:.6}", j, tr, coef_formula(p), 2.0 / tr);
        p = mul(p, g);
    }
    let tg = 1.5f64.acosh();
    println!("house,g_conjugate_to_a_t_with_t={:.6},stretch_2t={:.6},1/cosh_t={:.6}", tg, 2.0*tg, 1.0 / tg.cosh());

    println!("4. Modular surface: area of |x| <= 1/2, |z| >= 1 under dx dy / y^2");
    let sn = 200;
    let h = 1.0 / sn as f64;
    let mut simpson = 0.0;
    for i in 0..=sn {
        let w = if i == 0 || i == sn { 1.0 } else if i % 2 == 1 { 4.0 } else { 2.0 };
        let x = -0.5 + i as f64 * h;
        simpson += w / (1.0 - x * x).sqrt();
    }
    simpson = simpson * h / 3.0;
    let area = 2.0 * 0.5f64.asin();                  // closed form: the integral of dx / sqrt(1 - x^2)
    let angle = |u: [f64; 2], w: [f64; 2]| (u[0]*w[1] - u[1]*w[0]).abs().atan2(u[0]*w[0] + u[1]*w[1]);
    let x0 = 0.5f64; let y0 = (1.0 - x0*x0).sqrt(); let up = [0.0, 1.0]; // corner where x = 1/2 meets |z| = 1; sides head up
    let corners = [angle(up, [-y0, x0]), angle(up, [y0, x0]), angle(up, up)]; // arc tangents at +-x0 + i y0; the cusp
    let gb = PI - (corners[0] + corners[1] + corners[2]); // Gauss-Bonnet with curvature -1
    assert!((simpson - area).abs() < 1e-9);
    assert!((gb - simpson).abs() < 1e-9);
    println!("area,closed_form={:.6},simpson={:.6},gauss_bonnet={:.6}", area, simpson, gb);
    println!("corner_angles,at_e^(i pi/3)={:.6},at_e^(2i pi/3)={:.6},at_cusp={:.6}", corners[0], corners[1], corners[2]);
    let mut rng = Rng(20261130);
    let (nn, umax) = (20000usize, 2.0 / 3.0f64.sqrt());
    let mut tries = 0usize;
    let mut starts: Vec<(M, f64)> = Vec::new();
    while starts.len() < nn {
        let (x, u, th) = (rng.next() - 0.5, rng.next() * umax, rng.next() * PI);
        tries += 1;
        if u == 0.0 || x*x + 1.0 / (u*u) < 1.0 { continue; }
        starts.push((frame(x, 1.0 / u, th), 1.0 / u));
    }
    let in_c = starts.iter().filter(|p| p.1 > 2.0).count();
    let mu_c = 0.5 / area;
    let se = (mu_c * (1.0 - mu_c) / nn as f64).sqrt();
    let area_mc = nn as f64 / tries as f64 * umax;
    println!("cusp,mu_C_exact={:.6},mu_C_monte_carlo={:.6},area_monte_carlo={:.6}", mu_c, in_c as f64 / nn as f64, area_mc);
    assert!((in_c as f64 / nn as f64 - mu_c).abs() < 4.0 * se);
    assert!((area_mc - area).abs() < 0.01);
    println!("5. Mixing: of {} starts in C = {{y > 2}}, the share in C after the flow; mu(C) = {:.6}", in_c, mu_c);
    let se_c = (mu_c * (1.0 - mu_c) / in_c as f64).sqrt();
    let mut sh = 0.0;
    for t in [0.0f64, 0.5, 1.0, 1.5, 2.0, 3.0, 4.0, 5.0, 6.0] {
        sh = share(&starts, a(t), true, 2.0);
        println!("geodesic,t={:.1},distance={:.1},share={:.6}", t, 2.0*t, sh);
    }
    assert!((sh - mu_c).abs() < 4.0 * se_c);
    for s in [1.0f64, 3.0, 10.0, 30.0, 100.0] {
        sh = share(&starts, n(s), true, 2.0);
        println!("horocycle,s={:.0},share={:.6}", s, sh);
    }
    assert!((sh - mu_c).abs() < 4.0 * se_c);
    println!("6. What breaks");
    let shk: Vec<f64> = [0.5f64, 1.5, 3.0].iter().map(|&th| share(&starts, k(th), true, 2.0)).collect();
    assert!(shk.iter().cloned().fold(1.0, f64::min) == 1.0);
    println!("rotation_SO2,theta=0.5/1.5/3.0,share={:.6}/{:.6}/{:.6}", shk[0], shk[1], shk[2]);
    for t in [3.0f64, 6.0] {
        println!("no_lattice_strip,t={:.1},share={:.6}", t, share(&starts, a(t), false, 2.0));
    }
    println!("wrong_direction,t=+6,top_right_of_a_t_n_1_a_-t={:.6}", mul(mul(a(6.0), n(1.0)), a(-6.0))[1]);
    println!("try,C=y>1.5,mu={:.6},share_t6={:.6}", (2.0 / 3.0) / area, share(&starts, a(6.0), true, 1.5));
    let h2: M = [3.0, 2.0, 1.0, 1.0];
    println!("try,[[3,2],[1,1]],coef={:.6},grid={:.6},2/trace={:.6}", coef_formula(h2), coef_grid(h2), 2.0 / 4.0);
    println!("try,n_20,coef={:.6}", coef_formula(n(20.0)));
    println!("ALL CHECKS PASS");
}

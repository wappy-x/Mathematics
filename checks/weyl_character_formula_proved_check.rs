// Weyl's character formula, proved -- the same check as the Python, in Rust.
// No crates.  SU(2): the integration formula's weight (2/pi) sin^2 t against
// random points on the whole group (the unit 3-sphere).  SU(3): characters on
// its torus with weight |Delta|^2 / 6.  U(3): Weyl's ratio of alternating sums
// against Schur polynomials counted by tableaux.  The denominator identity.
use std::f64::consts::PI;

fn f6(x: f64) -> String { let s = format!("{:.6}", x); if s == "-0.000000" { "0.000000".into() } else { s } }
fn chi(n: i64, t: f64) -> f64 { (0..=n).fold(0.0, |acc, k| acc + (((n - 2 * k) as f64) * t).cos()) } // n + 1 weights

const M: usize = 64; // trapezoid points on [0, 2 pi): exact for these waves
fn ts() -> Vec<f64> { (0..M).map(|j| 2.0 * PI * j as f64 / M as f64).collect() }
fn su2(f: &dyn Fn(f64) -> f64, weight: bool) -> f64 { // integral over SU(2) of a class function
    if weight { // (1/|W|) (1/2pi) int |Delta|^2 f, |Delta|^2 = 4 sin^2 t
        return ts().iter().fold(0.0, |a, &t| a + 4.0 * t.sin().powf(2.0) * f(t)) / M as f64 / 2.0;
    }
    ts().iter().fold(0.0, |a, &t| a + f(t)) / M as f64 // the flat torus average: the usual mistake
}

struct Mix(u64); // SplitMix64: uniform numbers in [-1, 1)
impl Mix {
    fn unit(&mut self) -> f64 {
        self.0 = self.0.wrapping_add(0x9E3779B97F4A7C15); let mut z = (self.0 ^ (self.0 >> 30)).wrapping_mul(0xBF58476D1CE4E5B9);
        z = (z ^ (z >> 27)).wrapping_mul(0x94D049BB133111EB);
        2.0 * ((z ^ (z >> 31)) >> 11) as f64 * 2f64.powi(-53) - 1.0
    }
}

const G: usize = 24; // SU(3) torus grid, t3 = -t1 - t2
fn su3(f: &dyn Fn(&[f64; 3], &[f64; 3]) -> f64, weight: bool) -> f64 {
    let mut tot = 0.0;
    for j in 0..G {
        for k in 0..G {
            let a = [2.0 * PI * j as f64 / G as f64, 2.0 * PI * k as f64 / G as f64, -2.0 * PI * (j + k) as f64 / G as f64];
            let d = [a[0] - a[1], a[0] - a[2], a[1] - a[2]];
            let w = (2.0 - 2.0 * d[0].cos()) * (2.0 - 2.0 * d[1].cos()) * (2.0 - 2.0 * d[2].cos()) / 6.0;
            tot += f(&a, &d) * if weight { w } else { 1.0 };
        }
    }
    tot / G as f64 / G as f64
}
fn sum_cos(v: &[f64; 3]) -> f64 { v.iter().fold(0.0, |s, e| s + e.cos()) }
fn sum_sin(v: &[f64; 3]) -> f64 { v.iter().fold(0.0, |s, e| s + e.sin()) }
fn c8(d: &[f64; 3]) -> f64 { 2.0 + 2.0 * sum_cos(d) } // the 8 from its 8 weights

fn perms(n: usize) -> Vec<(Vec<usize>, i64)> { // every reordering of 0..n-1, with its sign
    if n == 1 { return vec![(vec![0], 1)] }
    perms(n - 1).into_iter().flat_map(|(p, s)| (0..n).map(move |i| {
        let mut q = p.clone(); q.insert(i, n - 1); (q, if (n - 1 - i) % 2 == 0 { s } else { -s }) })).collect()
}
fn alt(e: &[i64], z: &[i64]) -> i64 { // alternating sum over S_n: det[z_i^(e_j)]
    perms(z.len()).iter().map(|(p, s)| (0..z.len()).fold(*s, |acc, i| acc * z[i].pow(e[p[i]] as u32))).sum()
}
fn tableaux(cells: &[(usize, usize)], z: &[i64], fill: &mut Vec<(usize, usize, usize)>) -> (i64, i64) {
    let i = fill.len(); // semistandard tableaux: (sum of z^content, count)
    if i == cells.len() { return (fill.iter().map(|f| z[f.2]).product(), 1) }
    let (r, c) = cells[i];
    let get = |rr: usize, cc: usize| fill.iter().find(|f| f.0 == rr && f.1 == cc).map(|f| f.2);
    let left = if c > 0 { get(r, c - 1).unwrap() } else { 0 };
    let above = if r > 0 { get(r - 1, c).unwrap() + 1 } else { 0 };
    let mut tot = (0, 0);
    for v in left.max(above)..z.len() {
        fill.push((r, c, v)); let (s, k) = tableaux(cells, z, fill); fill.pop();
        tot = (tot.0 + s, tot.1 + k);
    }
    tot
}
fn tuple(v: &[i64]) -> String {
    format!("({})", v.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(", "))
}

fn main() {
    println!("spin 1 at t = 1 rad: weights 1 + 2 cos 2 = {}, Weyl ratio sin 3 / sin 1 = {}",
             f6(chi(2, 1.0)), f6(3f64.sin() / 1f64.sin()));
    for n in 0..6 {
        for t in [0.3, 1.0, 2.5] { assert!((chi(n, t) - ((n + 1) as f64 * t).sin() / t.sin()).abs() < 1e-12) } // two roads
    }
    for m in 0..4 {
        let row: Vec<f64> = (0..4).map(|n| su2(&|t| chi(m, t) * chi(n, t), true)).collect();
        println!("<chi_{}, chi_n> for n = 0..3, weight (2/pi) sin^2 t: {}", m,
                 row.iter().map(|&g| f6(g)).collect::<Vec<_>>().join(", "));
        assert!((0..4).all(|n| (row[n] - if m == n as i64 { 1.0 } else { 0.0 }).abs() < 1e-12));
    }
    let (flat, no_w) = (su2(&|t| chi(2, t).powf(2.0), false), 2.0 * su2(&|t| chi(2, t).powf(2.0), true));
    println!("spin 1 norm, flat weight 1/pi: {}; |Delta|^2 without the 1/|W|: {}", f6(flat), f6(no_w));
    println!("four spin-1/2 particles, integral of (2 cos t)^4: {} spin-0 states", f6(su2(&|t| chi(1, t).powf(4.0), true)));

    let mut rng = Mix(2026); // seed 2026: uniform points in the 4-ball
    let n_pts = 200000usize;
    let (mut got, mut s1, mut s2, mut low, mut bins) = (0usize, 0.0f64, 0.0f64, 0usize, [0usize; 12]);
    while got < n_pts { // a unit quaternion = a member of SU(2); Haar = round volume
        let x: Vec<f64> = (0..4).map(|_| rng.unit()).collect();
        let r2 = x.iter().fold(0.0, |s, v| s + v * v);
        if r2 > 1.0 || r2 < 1e-12 { continue }
        got += 1;
        let c2 = x[0] * x[0] / r2; // cos^2 t, where t is the rotation angle
        let v = (4.0 * c2 - 1.0).powf(2.0); // chi_2 = 1 + 2 cos 2t = 4 cos^2 t - 1
        (s1, s2) = (s1 + v, s2 + v * v);
        if x[0] > 0.0 && 2.0 * c2 >= 1.0 { low += 1 } // t < 45 degrees
        bins[11.min(((x[0] / r2.sqrt()).acos() / (PI / 12.0)) as usize)] += 1;
    }
    let nf = n_pts as f64;
    let (mean, se) = (s1 / nf, ((s2 / nf - (s1 / nf).powf(2.0)) / nf).sqrt());
    let (p, exact) = (low as f64 / nf, 0.25 - 1.0 / (2.0 * PI));
    println!("Monte Carlo, {} random members of SU(2): mean chi_2^2 = {} (standard error {})", n_pts, f6(mean), f6(se));
    println!("P(angle < 45 deg): Monte Carlo {}, Weyl weight 1/4 - 1/(2 pi) = {}", f6(p), f6(exact));
    println!("a fair random turn of space is under 90 deg: 2 x {} = {}; a flat angle says 0.500000", f6(exact), f6(2.0 * exact));
    assert!((mean - 1.0).abs() < 4.0 * se && (p - exact).abs() < 4.0 * (exact * (1.0 - exact) / nf).sqrt());
    let w: Vec<String> = (0..12).map(|k| format!("{:.3}", 2.0 / PI * ((k as f64 + 0.5) * PI / 12.0).sin().powf(2.0))).collect();
    let mc: Vec<String> = bins.iter().map(|&b| format!("{:.3}", b as f64 / nf / (PI / 12.0))).collect();
    println!("chart, Weyl weight (2/pi) sin^2 t: {}", w.join(", "));
    println!("chart, Monte Carlo density:        {}", mc.join(", "));
    println!("chart, flat weight 1/pi:           {:.3}", 1.0 / PI);

    let vol = su3(&|_, _| 1.0, true);
    let n3 = su3(&|a, _| sum_cos(a).powf(2.0) + sum_sin(a).powf(2.0), true);
    let n8 = su3(&|_, d| c8(d).powf(2.0), true);
    let (x81, fl8) = (su3(&|_, d| c8(d), true), su3(&|_, d| c8(d).powf(2.0), false));
    let sq3 = su3(&|a, _| sum_cos(a).powf(2.0) - sum_sin(a).powf(2.0), true); // real part of chi_3^2
    let cube = su3(&|a, _| sum_cos(a).powf(3.0) - 3.0 * sum_cos(a) * sum_sin(a).powf(2.0), true);
    println!("SU(3), weight |Delta|^2/6: volume {}, <3,3> {}, <8,8> {}, <8,1> {}", f6(vol), f6(n3), f6(n8), f6(x81));
    println!("SU(3), flat torus average of chi_8^2: {}; multiplicities squared 6 x 1 + 2^2 = {}", f6(fl8), 6 + 2i64.pow(2));
    println!("colourless states: 3 x 3bar {}, 3 x 3 {}, 3 x 3 x 3 {}", f6(n3), f6(sq3), f6(cube));
    for (g, want) in [(vol, 1.0), (n3, 1.0), (n8, 1.0), (x81, 0.0), (fl8, 10.0), (sq3, 0.0), (cube, 1.0)] { assert!((g - want).abs() < 1e-9) }

    let z = [1i64, 2, 3];
    let prev = [1i64, 6, 11, 25, 60, 85, 90, 239, 444, 575]; // 23-08-04's column
    let mut i = 0;
    for s in 0..4i64 {
        for a in (0..=s).rev() {
            let b = s - a;
            let lam = [a + b, b, 0];
            let ratio = alt(&[lam[0] + 2, lam[1] + 1, lam[2]], &z) / alt(&[2, 1, 0], &z);
            let cells: Vec<(usize, usize)> = (0..3).flat_map(|r| (0..lam[r] as usize).map(move |c| (r, c))).collect();
            let (val, cnt) = tableaux(&cells, &z, &mut Vec::new());
            println!("U(3) {} = SU(3) ({}, {}): {} tableaux; at (1, 2, 3): tableaux {}, Weyl ratio {}",
                     tuple(&lam), a, b, cnt, val, ratio);
            assert!(val == ratio && ratio == prev[i] && 2 * cnt == (a + 1) * (b + 1) * (a + b + 2));
            i += 1;
        }
    }
    let mut by_weights = 2 * 6;
    for i in 0..3 { for j in 0..3 { if i != j { by_weights += z[i] * 6 / z[j] } } }
    println!("the 8 at (1, 2, 3) from its weights: (2 + sum z_i/z_j) x det = {} x 6 = {}", by_weights / 6, by_weights);
    assert!(by_weights == 60);
    for zz in [vec![1i64, 2, 3], vec![1, 2, 3, 4], vec![2, 3, 5, 7]] {
        let mut prod = 1;
        for i in 0..zz.len() { for j in i + 1..zz.len() { prod *= zz[i] - zz[j] } }
        let e: Vec<i64> = (0..zz.len() as i64).rev().collect();
        let a_rho = alt(&e, &zz);
        println!("denominator identity at {}: sum over {} reorderings {}, product {}", tuple(&zz), perms(zz.len()).len(), a_rho, prod);
        assert!(a_rho == prod);
    }
    let (mut rot, mut o2) = (0.0, 0.0); // trivial against det on O(2): rotations, then reflections
    for t in ts() {
        let d_rot = t.cos() * t.cos() + t.sin() * t.sin(); // det [[c, -s], [s, c]]
        let d_ref = -t.cos() * t.cos() - t.sin() * t.sin(); // det [[c, s], [s, -c]]
        (rot, o2) = (rot + d_rot / M as f64, o2 + (d_rot + d_ref) / M as f64 / 2.0);
    }
    println!("O(2), not connected: <trivial, det> from rotations alone {}, over all of O(2) {}", f6(rot), f6(o2));
    assert!((rot - 1.0).abs() < 1e-12 && o2.abs() < 1e-12);
    println!("mistake, dropping rho for spin 1: sin 2t / sin t at t -> 0 gives {} states, not {}", f6(chi(1, 0.0)), f6(chi(2, 0.0)));
    println!("ALL CHECKS PASS");
}

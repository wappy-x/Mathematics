// Arithmetic groups and congruence subgroups -- the same check as the Python,
// in Rust.  No crates.  A 2 by 2 matrix [[a, b], [c, d]] is the array
// [a, b, c, d].  Indices come by brute-force counting, by walking the
// generators S and T, and by formula; areas by Gauss-Bonnet, by counting
// cycles, and by integrating the fundamental domain.
use std::f64::consts::PI;
type M = [i64; 4];
const S: M = [0, -1, 1, 0];
const T: M = [1, 1, 0, 1];
const I: M = [1, 0, 0, 1];

fn mul(x: M, y: M, n: i64) -> M {                  // matrix product, entries mod n
    let [a, b, c, d] = x;
    let [e, f, g, h] = y;
    [(a*e + b*g).rem_euclid(n), (a*f + b*h).rem_euclid(n), (c*e + d*g).rem_euclid(n), (c*f + d*h).rem_euclid(n)]
}

fn primes(n: i64) -> Vec<i64> {                    // the primes dividing n
    (2..=n).filter(|&p| n % p == 0 && (2..p).all(|q| p % q != 0)).collect()
}

fn sl_mod(n: i64) -> Vec<M> {                      // every matrix mod n with determinant 1
    let mut out = Vec::new();
    for a in 0..n { for b in 0..n { for c in 0..n { for d in 0..n {
        if (a*d - b*c).rem_euclid(n) == 1 % n { out.push([a, b, c, d]) }
    }}}}
    out
}

fn gamma_formula(n: i64) -> i64 {                  // N^3 times the product of (1 - 1/p^2)
    primes(n).iter().fold(n * n * n, |o, &p| o / (p * p) * (p * p - 1))
}

fn gamma0_formula(n: i64) -> i64 {                 // N times the product of (1 + 1/p)
    primes(n).iter().fold(n, |o, &p| o / p * (p + 1))
}

fn key(sub: &[M], g: M, n: i64) -> M { sub.iter().map(|&h| mul(h, g, n)).min().unwrap() }

fn walk(n: i64, sub: &[M]) -> Vec<M> {             // right cosets sub*g, reached from I by S and T
    let mut reps = vec![key(sub, I, n)];
    let mut i = 0;
    while i < reps.len() {
        for x in [S, T] {
            let k = key(sub, mul(reps[i], x, n), n);
            if !reps.contains(&k) { reps.push(k) }
        }
        i += 1;
    }
    reps
}

fn perm(reps: &[M], sub: &[M], x: M, n: i64) -> Vec<usize> {
    reps.iter().map(|&g| { let k = key(sub, mul(g, x, n), n); reps.iter().position(|&r| r == k).unwrap() }).collect()
}

fn cycles(p: &[usize]) -> Vec<usize> {             // cycle lengths of a permutation
    let mut seen = vec![false; p.len()];
    let mut out = Vec::new();
    for s in 0..p.len() {
        let (mut i, mut k) = (s, 0);
        while !seen[i] { seen[i] = true; i = p[i]; k += 1 }
        if k > 0 { out.push(k) }
    }
    out
}

fn with_minus(sub: &[M], n: i64) -> Vec<M> {       // add -h for each h: pass from SL to PSL
    let mut out: Vec<M> = sub.to_vec();
    for h in sub { let m = h.map(|x| (-x).rem_euclid(n)); if !out.contains(&m) { out.push(m) } }
    out
}

fn legendre(a: i64, p: i64) -> i64 {              // odd prime p: 1 if a is a square mod p, -1 if not, 0 if p | a
    let (mut r, mut b, mut e) = (1, a.rem_euclid(p), (p - 1) / 2);
    if b == 0 { return 0 }
    while e > 0 { if e % 2 == 1 { r = r * b % p } b = b * b % p; e /= 2 }
    if r == 1 { 1 } else { -1 }
}

fn by_formulas(n: i64, upper: bool) -> (usize, usize, usize, usize) { // PSL index, nu2, nu3, cusps, no cosets used
    if upper { return (gamma0_formula(n) as usize, (1 + legendre(-1, n)) as usize, (1 + legendre(-3, n)) as usize, 2) }
    let mu = (gamma_formula(n) / if n > 2 { 2 } else { 1 }) as usize;      // Gamma(N) holds -I only for N <= 2
    if n == 1 { (mu, 1, 1, 1) } else { (mu, 0, 0, mu / n as usize) }       // N >= 2: no turns, cusps of width N
}

fn mid(n: usize) -> f64 {                          // area of F: integral of dx / sqrt(1 - x^2)
    let h = 1.0 / n as f64;
    (0..n).map(|k| { let x = -0.5 + (k as f64 + 0.5) * h; h / (1.0 - x * x).sqrt() }).sum()
}

fn main() {
    println!("N | SL(2,Z/N) counted | N^3 prod(1-1/p^2) | reached by S,T | Gamma0(N) cosets | N prod(1+1/p)");
    for n in 2..9 {
        let group = sl_mod(n);
        let reached = walk(n, &[I]).len();
        let upper: Vec<M> = group.iter().copied().filter(|g| g[2] == 0).collect();
        let g0 = walk(n, &upper).len();
        println!("{} | {} | {} | {} | {} | {}", n, group.len(), gamma_formula(n), reached, g0, gamma0_formula(n));
        assert!(group.len() as i64 == gamma_formula(n) && group.len() == reached);
        assert!(g0 as i64 == gamma0_formula(n) && g0 == group.len() / upper.len());
    }
    let cases = [("SL(2,Z)", 1, false), ("Gamma(2)", 2, false), ("Gamma(3)", 3, false),
                 ("Gamma0(5)", 5, true), ("Gamma0(11)", 11, true)];
    println!("group | SL index | PSL index | nu2 | nu3 | cusp widths | area/pi | genus by area | genus by cycles | by formulas: PSL index, nu2, nu3, cusps");
    for (name, n, upper) in cases {
        let sub: Vec<M> = if upper { sl_mod(n).into_iter().filter(|g| g[2] == 0).collect() } else { vec![I] };
        let mu_sl = walk(n, &sub).len();
        let psub = with_minus(&sub, n);
        let reps = walk(n, &psub);
        let mu = reps.len();
        let (ps, pst, pt) = (perm(&reps, &psub, S, n), perm(&reps, &psub, mul(S, T, n), n), perm(&reps, &psub, T, n));
        let nu2 = (0..mu).filter(|&i| ps[i] == i).count();
        let nu3 = (0..mu).filter(|&i| pst[i] == i).count();
        let mut widths = cycles(&pt);
        widths.sort();
        let c = widths.len();
        let (fmu, f2, f3, fc) = by_formulas(n, upper);
        let area = fmu as f64 * PI / 3.0;
        let g_raw = (area / (2.0 * PI) + 2.0 - fc as f64 - f2 as f64 / 2.0 - 2.0 * f3 as f64 / 3.0) / 2.0;
        let g_area = (g_raw * 1e9).round() / 1e9 + 0.0;
        let g_cyc = (2 - (cycles(&ps).len() + cycles(&pst).len() + c) as i64 + mu as i64) / 2; // Riemann-Hurwitz
        println!("{} | {} | {} | {} | {} | {:?} | {:.6} | {:.6} | {} | {}, {}, {}, {}", name, mu_sl, mu, nu2, nu3, widths, mu as f64 / 3.0, g_area, g_cyc, fmu, f2, f3, fc);
        assert!((mu, nu2, nu3, c) == (fmu, f2, f3, fc) && g_cyc as f64 == g_area && g_cyc >= 0); // cosets against formulas
    }
    println!("area of F = pi/3 = {:.6}; Gamma(2): 6 pi/3 = {:.6}; Gamma(3): 12 pi/3 = {:.6}", PI / 3.0, 2.0 * PI, 4.0 * PI);
    for n in [10, 100] {
        println!("area of F by midpoint rule, {} strips: {:.9}, error {:.9}", n, mid(n), mid(n) - PI / 3.0);
    }
    assert!((mid(100) - PI / 3.0).abs() < 1e-5 && (mid(10) - PI / 3.0).abs() > (mid(100) - PI / 3.0).abs());
    println!("orbifold Gauss-Bonnet for F: 2 pi (-2 + 1 + 1/2 + 2/3) = {:.6}", 2.0 * PI * (-2.0 + 1.0 + 0.5 + 2.0 / 3.0));
    println!("Siegel set |x| <= 1/2, y >= sqrt3/2: area 1 x 2/sqrt3 = {:.6}, finite and at least pi/3", 2.0 / 3f64.sqrt());
    assert!(2.0 / 3f64.sqrt() > mid(100));         // the Siegel set contains F

    let (mut x, mut y) = (0.1234f64, 0.0005f64);   // Gauss reduction: walk z into F, track the matrix
    let mut m: [i64; 4] = [1, 0, 0, 1];
    let (mut flips, mut shifts) = (0, 0);
    loop {
        let k = (x + 0.5).floor() as i64;
        x -= k as f64; shifts += k.abs(); m = [m[0] - k * m[2], m[1] - k * m[3], m[2], m[3]];
        if x * x + y * y >= 1.0 { break }
        let r = x * x + y * y; x = -x / r; y = y / r; flips += 1;
        m = [-m[2], -m[3], m[0], m[1]];
    }
    let [a, b, c, d] = m;
    let (af, bf, cf, df) = (a as f64, b as f64, c as f64, d as f64);
    let (z0x, z0y) = (0.1234f64, 0.0005f64);
    let den = (cf * 0.1234 + df).powi(2) + (cf * 0.0005).powi(2);
    let mx = ((af * z0x + bf) * (cf * z0x + df) + af * cf * z0y * z0y) / den;
    let my = z0y / den;
    println!("reduce z = 0.1234 + 0.0005i: {} flips, {} unit shifts, lands at {:.6} + {:.6}i", flips, shifts, x, y);
    println!("the matrix used: [[{}, {}], [{}, {}]], determinant {}, sends z to {:.6} + {:.6}i", a, b, c, d, a * d - b * c, mx, my);
    assert!(x.abs() <= 0.5 && x * x + y * y >= 1.0 && a * d - b * c == 1 && (mx - x).abs() + (my - y).abs() < 1e-9);

    let (phi, psi) = (2.0 * (PI / 5.0).cos(), 2.0 * (3.0 * PI / 5.0).cos());   // Hecke group G_5
    let (t, tc) = ((4.0 * phi).powi(2) - 2.0, (4.0 * psi).powi(2) - 2.0);
    println!("Hecke G5: shift {:.6}, area 2 pi (1/2 - 1/5) = {:.6}; trace {:.6}, conjugate {:.6}", phi, 2.0 * PI * 0.3, t, tc);
    assert!(tc > 2.0 && (phi + psi - 1.0).abs() < 1e-12);
    for k in [5, 10, 20] {                         // SL(2, Z[sqrt2]) is not discrete in SL(2, R)
        println!("[[1, (sqrt2-1)^{}], [0, 1]]: entry {:.12}, conjugate entry {:.1}", k, (2f64.sqrt() - 1.0).powi(k), (-(2f64.sqrt()) - 1.0).powi(k));
    }
    println!("mistakes: Gamma(3) area with SL index 24 pi/3 = {:.6}, genus {:.1}; Gamma(2) halved: 2g - 2 + 3 = {:.2}; N=3 with (1 - 1/p): {}; with N^3 alone: 27",
             8.0 * PI, (8.0 / 2.0 + 2.0 - 4.0) / 2.0, 3.0 / 6.0, 27 * 2 / 3);
    let h = 3f64.sqrt() / 2.0;                     // the figure: corners of the six tiles of Gamma(2)
    println!("figure, cusps -1, 0, 1, infinity; corners {:.1} + {:.6}i and {:.1} + {:.6}i; i; tile feet +-0.5 + 0.5i", -0.5, h, 0.5, h);
    println!("ALL CHECKS PASS");
}

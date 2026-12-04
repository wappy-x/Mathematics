// Induced representations and the Mackey machine -- the same check as the
// Python, in Rust.  No crates.  Part 1: the affine group x -> a x + b over F_5,
// order 20, built from pairs (a, b).  Part 2: the real ax + b group, by quadrature.
use std::f64::consts::PI;
const P: i64 = 5;
type E = (i64, i64);

#[derive(Clone, Copy)]
struct C { re: f64, im: f64 }
impl C {
    fn add(self, o: C) -> C { C { re: self.re + o.re, im: self.im + o.im } }
    fn mul(self, o: C) -> C { C { re: self.re * o.re - self.im * o.im, im: self.re * o.im + self.im * o.re } }
    fn conj(self) -> C { C { re: self.re, im: -self.im } }
    fn scale(self, s: f64) -> C { C { re: self.re * s, im: self.im * s } }
}
const Z: C = C { re: 0.0, im: 0.0 };
fn w(k: i64) -> C { let t = 2.0 * PI * (k.rem_euclid(P) as f64) / P as f64; C { re: t.cos(), im: t.sin() } }
fn ipow(k: i64) -> C { [C { re: 1.0, im: 0.0 }, C { re: 0.0, im: 1.0 }, C { re: -1.0, im: 0.0 }, C { re: 0.0, im: -1.0 }][(k % 4) as usize] }
fn log2(a: i64) -> i64 { match a { 1 => 0, 2 => 1, 4 => 2, _ => 3 } }

fn mul(g: E, h: E) -> E { (g.0 * h.0 % P, (g.0 * h.1 + g.1) % P) }   // do h first, then g
fn inv(g: E) -> E { let a = (1..P).find(|c| c * g.0 % P == 1).unwrap(); (a, (-a * g.1).rem_euclid(P)) }

fn classes<T: Ord + Copy>(group: &[T], m: fn(T, T) -> T, i: fn(T) -> T) -> Vec<Vec<T>> {
    let mut seen: Vec<Vec<T>> = Vec::new();
    for &g in group {
        let mut c: Vec<T> = group.iter().map(|&x| m(m(x, g), i(x))).collect();
        c.sort(); c.dedup();
        if !seen.contains(&c) { seen.push(c) }
    }
    seen.sort(); seen
}
fn rep(g: E) -> Vec<Vec<C>> {                // the induced matrix: (pi f)(t) = w(t b) f(t a)
    (1..P).map(|t| (1..P).map(|s| if s == t * g.0 % P { w(t * g.1) } else { Z }).collect()).collect()
}
fn matmul(x: &[Vec<C>], y: &[Vec<C>]) -> Vec<Vec<C>> {
    (0..4).map(|i| (0..4).map(|j| (0..4).fold(Z, |s, k| s.add(x[i][k].mul(y[k][j])))).collect()).collect()
}
fn tr(g: E) -> C { let m = rep(g); (0..4).fold(Z, |s, i| s.add(m[i][i])) }
fn induce(k: &[E], psi: &dyn Fn(E) -> C, g: E, all: &[E]) -> C {   // Frobenius formula
    let mut s = Z;
    for &x in all { let y = mul(mul(x, g), inv(x)); if k.contains(&y) { s = s.add(psi(y)) } }
    s.scale(1.0 / k.len() as f64)
}
fn ip(c1: &dyn Fn(E) -> C, c2: &dyn Fn(E) -> C, group: &[E]) -> C {
    group.iter().fold(Z, |s, &g| s.add(c1(g).mul(c2(g).conj()))).scale(1.0 / group.len() as f64)
}
fn rnd(z: C) -> i64 { assert!(z.im.abs() < 1e-9 && (z.re - z.re.round()).abs() < 1e-9); z.re.round() as i64 }
fn hmul(g: (i64, i64, i64), h: (i64, i64, i64)) -> (i64, i64, i64) { ((g.0 + h.0) % 3, (g.1 + h.1) % 3, (g.2 + h.2 + g.0 * h.1) % 3) }
fn hinv(g: (i64, i64, i64)) -> (i64, i64, i64) { ((-g.0).rem_euclid(3), (-g.1).rem_euclid(3), (-g.2 + g.0 * g.1).rem_euclid(3)) }
fn simpson(f: &dyn Fn(f64) -> f64, lo: f64, hi: f64, n: usize) -> f64 {
    let h = (hi - lo) / n as f64;
    let mut s = 0.0;
    for i in 1..n { s += (if i % 2 == 1 { 4.0 } else { 2.0 }) * f(lo + i as f64 * h) }
    h / 3.0 * (f(lo) + f(hi) + s)
}
fn f(t: f64) -> f64 { t * (-t).exp() }                    // a test signal on t > 0
fn norm(a: f64, n: usize) -> f64 { simpson(&|u: f64| f(u.exp() * a).powi(2), -40.0, 5.0, n) }
fn flat(a: f64) -> f64 { simpson(&|u: f64| f(u.exp() * a).powi(2) * u.exp(), -40.0, 5.0, 4000) }
fn coeff_sq(al: f64, be: f64) -> f64 {
    let q = (1.0 + al.tan()).powi(2) + 4.0 * PI.powi(2) * be.tan().powi(2);
    2.0 / (q * q * al.cos().powi(2) * be.cos().powi(2))
}
fn grid(n: usize) -> f64 { simpson(&|al: f64| simpson(&|be: f64| coeff_sq(al, be), 0.0, PI / 2.0, n), 0.0, PI / 2.0, n) }

fn main() {
    let g_all: Vec<E> = (1..P).flat_map(|a| (0..P).map(move |b| (a, b))).collect();
    let n_sub: Vec<E> = (0..P).map(|b| (1, b)).collect();
    let h_sub: Vec<E> = (1..P).map(|a| (a, 0)).collect();
    let cls = classes(&g_all, mul, inv);
    let reps: Vec<E> = cls.iter().map(|c| c[0]).collect();
    println!("affine group of F_5: order {}, {} classes of sizes {:?}", g_all.len(), cls.len(), cls.iter().map(|c| c.len()).collect::<Vec<_>>());
    println!("class representatives (a, b): {:?}", reps);
    let homs = g_all.iter().all(|&g| g_all.iter().all(|&h| { let (x, y) = (matmul(&rep(g), &rep(h)), rep(mul(g, h)));
        (0..4).all(|i| (0..4).all(|j| { let d = x[i][j].add(y[i][j].scale(-1.0)); (d.re * d.re + d.im * d.im).sqrt() < 1e-12 })) }));
    println!("induced 4-by-4 matrices multiply like the group (400 products): {}", if homs { "yes" } else { "no" });
    let trace: Vec<i64> = reps.iter().map(|&g| rnd(tr(g))).collect();
    let frob: Vec<i64> = reps.iter().map(|&g| rnd(induce(&n_sub, &|n: E| w(n.1), g, &g_all))).collect();
    println!("its character by traces:            {:?}", trace);
    println!("its character by Frobenius formula: {:?}", frob);
    let mut irr: Vec<Box<dyn Fn(E) -> C>> = (0..4).map(|k| Box::new(move |g: E| ipow(k * log2(g.0))) as Box<dyn Fn(E) -> C>).collect();
    irr.push(Box::new(tr));
    let gram: Vec<Vec<i64>> = irr.iter().map(|x| irr.iter().map(|y| rnd(ip(x.as_ref(), y.as_ref(), &g_all))).collect()).collect();
    println!("inner products of the 5 characters: {:?}", gram);
    let lhom = irr[..4].iter().all(|l| g_all.iter().all(|&g| g_all.iter().all(|&h| {
        let d = l(mul(g, h)).add(l(g).mul(l(h)).scale(-1.0)); (d.re * d.re + d.im * d.im).sqrt() < 1e-12 })));
    println!("4 lifted characters multiply like the group (1600 products): {}", if lhom { "yes" } else { "no" });
    let mut orbits: Vec<Vec<i64>> = (0..P).map(|k| { let mut o: Vec<i64> = (1..P).map(|a| k * a % P).collect(); o.sort(); o.dedup(); o }).collect();
    orbits.sort(); orbits.dedup();
    let stab: Vec<usize> = orbits.iter().map(|o| (1..P).filter(|a| o[0] * a % P == o[0]).count()).collect();
    let dims: Vec<usize> = orbits.iter().zip(&stab).flat_map(|(o, &s)| std::iter::repeat(o.len()).take(s)).collect();
    let sq: usize = dims.iter().map(|d| d * d).sum();
    println!("stretches acting on frequencies: orbits {:?}, stabilisers of sizes {:?}", orbits, stab);
    println!("Mackey machine: dimensions {:?}; squares add to {}", dims, sq);
    println!("translations act in the 4-dim piece with frequencies {:?}", (1..P).collect::<Vec<i64>>());
    for k in 0..P {
        let psik = move |n: E| w(k * n.1);
        let ind = |g: E| induce(&n_sub, &psik, g, &g_all);
        let lhs: Vec<i64> = irr.iter().map(|c| rnd(ip(&ind, c.as_ref(), &g_all))).collect();
        let rhs: Vec<i64> = irr.iter().map(|c| rnd(ip(&psik, c.as_ref(), &n_sub))).collect();
        println!("reciprocity from translations, frequency {}: <Ind, chi> {:?}  <psi, Res chi> {:?}", k, lhs, rhs);
        assert!(lhs == rhs);
    }
    let one = |_: E| C { re: 1.0, im: 0.0 };
    let perm: Vec<i64> = reps.iter().map(|&g| rnd(induce(&h_sub, &one, g, &g_all))).collect();
    let fixed: Vec<i64> = reps.iter().map(|g| (0..P).filter(|x| (g.0 * x + g.1) % P == *x).count() as i64).collect();
    let indh = |g: E| induce(&h_sub, &one, g, &g_all);
    let lhs: Vec<i64> = irr.iter().map(|c| rnd(ip(&indh, c.as_ref(), &g_all))).collect();
    let rhs: Vec<i64> = irr.iter().map(|c| rnd(ip(&one, c.as_ref(), &h_sub))).collect();
    println!("induced from the stretches, trivial: character {:?}, fixed points of x -> ax+b {:?}", perm, fixed);
    println!("reciprocity from the stretches: <Ind, chi> {:?}  <1, Res chi> {:?}", lhs, rhs);
    println!("usual mistake, dimension read as the subgroup's size: {} from the translations, not {}; {} from the stretches, not {}",
             n_sub.len(), trace[0], h_sub.len(), perm[0]);
    let ind0 = |g: E| induce(&n_sub, &one, g, &g_all);
    println!("mistake 1, induce frequency 0 from translations: <chi, chi> = {}, not 1", rnd(ip(&ind0, &ind0, &g_all)));
    println!("mistake 2, one piece per orbit: {} pieces, squares 1 + 16 = {}, not 20", orbits.len(), 1 + 16);
    let heis: Vec<(i64, i64, i64)> = (0..27).map(|i| (i / 9, i / 3 % 3, i % 3)).collect();
    let hcls = classes(&heis, hmul, hinv).len();
    println!("mistake 3, Heisenberg mod 3 (centre has no complement): {} classes, naive recipe gives 27", hcls);

    println!("real ax+b: |f|^2 in dt/t = {:.9} (2000 steps), {:.9} (4000 steps)", norm(1.0, 2000), norm(1.0, 4000));
    println!("|pi(2, 0.3) f|^2 in dt/t = {:.9}", norm(2.0, 4000));
    println!("mistake 4, measure dt instead: |f|^2 = {:.9}, |pi(2, 0.3) f|^2 = {:.9}", flat(1.0), flat(2.0));
    let (a, b) = (2.0_f64, 0.1_f64);
    let cre = simpson(&|u: f64| (2.0 * PI * u.exp() * b).cos() * f(u.exp() * a) * f(u.exp()), -40.0, 5.0, 4000);
    let cim = simpson(&|u: f64| (2.0 * PI * u.exp() * b).sin() * f(u.exp() * a) * f(u.exp()), -40.0, 5.0, 4000);
    let d = C { re: 1.0 + a, im: -2.0 * PI * b };
    let d2 = d.mul(d);
    let closed = d2.conj().scale(a / (d2.re * d2.re + d2.im * d2.im));
    println!("<pi({:.1}, {:.1}) f, f> by quadrature {:.9} {:+.9}i, closed form {:.9} {:+.9}i", a, b, cre, cim, closed.re, closed.im);
    let inv_sq = simpson(&|u: f64| f(u.exp()).powi(2) * (-u).exp(), -40.0, 5.0, 4000);
    let (g200, g400) = (grid(200), grid(400));
    println!("square-integrable coefficient: double integral {:.9} (200 steps), {:.9} (400 steps)", g200, g400);
    println!("product formula |f|^2 x int |f|^2/t^2 dt = {:.6} x {:.6} = {:.9}", norm(1.0, 4000), inv_sq, norm(1.0, 4000) * inv_sq);
    let num = C { re: 1.0, im: 2.0 };                       // (2i + 1) / (i + 1)
    let den = C { re: 1.0, im: 1.0 };
    let z = num.mul(den.conj()).scale(1.0 / 2.0);
    println!("house example: g = [[2, 1], [1, 1]] sends i to {:.6} {:+.6}i; so does z -> {:.1} z + {:.1}", z.re, z.im, z.im, z.re);

    assert!(cls.iter().map(|c| c.len()).collect::<Vec<_>>() == vec![1, 4, 5, 5, 5] && homs);
    assert!(trace == frob && frob == vec![4, -1, 0, 0, 0]);                       // two roads to the character
    assert!(gram == (0..5).map(|i| (0..5).map(|j| (i == j) as i64).collect()).collect::<Vec<Vec<i64>>>());
    assert!(lhom);                                                                // the lifted maps are characters
    assert!(trace[0] == (g_all.len() / n_sub.len()) as i64 && perm[0] == (g_all.len() / h_sub.len()) as i64);   // dimension = cosets
    let mut sd = dims.clone(); sd.sort();
    assert!(sd == vec![1, 1, 1, 1, 4] && dims.len() == cls.len() && sq == g_all.len());
    assert!(perm == fixed && lhs == rhs && rhs == vec![1, 0, 0, 0, 1] && hcls == 11);
    assert!((norm(2.0, 4000) - 0.25).abs() < 1e-9 && (flat(2.0) - 0.125).abs() < 1e-9);
    assert!((cre - closed.re).abs() < 1e-9 && (cim - closed.im).abs() < 1e-9);
    assert!((g400 - norm(1.0, 4000) * inv_sq).abs() < 1e-8 && (g400 - 0.125).abs() < 1e-8);
    println!("ALL CHECKS PASS");
}

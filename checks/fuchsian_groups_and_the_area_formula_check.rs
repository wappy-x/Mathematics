// Fuchsian groups and the area formula -- the check behind the card.  std only.
// Roads to each area: the signature formula, Gauss-Bonnet on the angles, an integral, a count of tiles.
use std::collections::HashSet;
use std::f64::consts::PI;
fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
#[derive(Clone, Copy, PartialEq, Debug)]
struct Q { n: i64, d: i64 } // a fraction n/d in lowest terms, d > 0
fn q(n: i64, d: i64) -> Q { let g = gcd(n, d) * d.signum(); Q { n: n / g, d: d / g } }
fn add(a: Q, b: Q) -> Q { q(a.n * b.d + b.n * a.d, a.d * b.d) }
fn mulq(a: Q, b: Q) -> Q { q(a.n * b.n, a.d * b.d) }
fn less(a: Q, b: Q) -> bool { a.n * b.d < b.n * a.d }
fn qs(a: Q) -> String { if a.d == 1 { format!("{}", a.n) } else { format!("{}/{}", a.n, a.d) } }
fn f6(x: f64) -> String { format!("{:.6}", x) }
fn pi_str(a: Q) -> String { format!("pi*{} = {}", qs(a), f6(PI * a.n as f64 / a.d as f64)) }
fn fdiv(a: i64, b: i64) -> i64 { let t = a / b; if a % b != 0 && ((a < 0) != (b < 0)) { t - 1 } else { t } }
type C = (f64, f64); // complex numbers as (re, im)
fn cabs(z: C) -> f64 { z.0.hypot(z.1) }
fn cdiv(a: C, b: C) -> C { let m = b.0 * b.0 + b.1 * b.1; ((a.0 * b.0 + a.1 * b.1) / m, (a.1 * b.0 - a.0 * b.1) / m) }
fn cosh_d(z: C, w: C) -> f64 { let r = cabs((z.0 - w.0, z.1 - w.1)); 1.0 + r * r / (2.0 * z.1 * w.1) }
fn act(g: [i64; 4], z: C) -> C { let (a, b, c, d) = (g[0] as f64, g[1] as f64, g[2] as f64, g[3] as f64); cdiv((a * z.0 + b, a * z.1), (c * z.0 + d, c * z.1)) }
fn simpson(f: &dyn Fn(f64) -> f64, a: f64, b: f64, n: usize) -> f64 {
    let (h, mut s) = ((b - a) / n as f64, 0.0);
    for k in 0..=n { s += (if k == 0 || k == n { 1.0 } else if k % 2 == 1 { 4.0 } else { 2.0 }) * f(a + k as f64 * h); }
    h / 3.0 * s
}
// angle A at 0, right angle on the real axis, angle C on the ray at angle A
fn triangle(aa: f64, cc: f64, n: usize) -> (f64, f64, f64, f64, f64, f64) {
    let rb = ((cc.cos() / aa.sin()).acosh() / 2.0).tanh();
    let c0 = (1.0 + rb * rb) / (2.0 * rb); let r0 = (c0 * c0 - 1.0).sqrt();
    let rho = move |t: f64| c0 * t.cos() - ((c0 * t.cos()) * (c0 * t.cos()) - 1.0).sqrt();
    let area = simpson(&|t: f64| 2.0 * rho(t) * rho(t) / (1.0 - rho(t) * rho(t)), 0.0, aa, n);
    let cz = (rho(aa) * aa.cos(), rho(aa) * aa.sin()); let mut t = (-cz.1, cz.0 - c0);
    if !(t.1 * aa.cos() - t.0 * aa.sin() < 0.0) { t = (-t.0, -t.1); }
    let u = (-cz.0 / cabs(cz), -cz.1 / cabs(cz));
    (area, ((u.0 * t.0 + u.1 * t.1) / cabs(t)).acos(), rb, cabs(cz), c0, r0)
}
// reading a polygon: side pairings -> vertex cycles -> cone orders, cusps, genus
fn read(name: &str, angles: &[Q], pairs: &[(usize, usize)]) -> Q {
    let n = angles.len(); let mut up: Vec<usize> = (0..n).collect();
    fn root(up: &Vec<usize>, mut v: usize) -> usize { while up[v] != v { v = up[v]; } v }
    for &(i, j) in pairs { // side i (v_i -> v_i+1) glued to side j, reversed
        let (a, b) = (root(&up, i), root(&up, (j + 1) % n)); up[a] = b;
        let (a, b) = (root(&up, (i + 1) % n), root(&up, j)); up[a] = b;
    }
    let (mut cyc, mut roots): (Vec<Vec<usize>>, Vec<usize>) = (Vec::new(), Vec::new());
    for v in 0..n { let r = root(&up, v); match roots.iter().position(|&x| x == r) { Some(k) => cyc[k].push(v), None => { roots.push(r); cyc.push(vec![v]); } } }
    let (mut orders, mut cusps, mut chi) = (Vec::new(), 0, q(0, 1));
    for vs in &cyc {
        let s = vs.iter().fold(q(0, 1), |acc, &v| add(acc, angles[v])); // angle sum, in units of pi
        if s.n == 0 { cusps += 1; chi = add(chi, q(1, 1)); continue; }
        let m = q(2 * s.d, s.n); assert!(m.d == 1);
        if m.n > 1 { orders.push(m.n); } chi = add(chi, add(q(1, 1), q(-1, m.n)));
    }
    let genus = (2 - (cyc.len() as i64 - n as i64 / 2 + 1)) / 2;
    let gb = angles.iter().fold(q(n as i64 - 2, 1), |acc, &a| add(acc, q(-a.n, a.d)));
    let formula = mulq(q(2, 1), add(q(2 * genus - 2, 1), chi));
    cyc.sort(); orders.sort();
    println!("{}: {} sides, cycles {:?}, cone orders {:?}, cusps {}, genus {}", name, n, cyc, orders, cusps, genus);
    println!("  angle sum pi*{}, bracket {}; area by Gauss-Bonnet {}; by the formula {}", qs(angles.iter().fold(q(0, 1), |acc, &a| add(acc, a))), qs(mulq(formula, q(1, 2))), pi_str(gb), pi_str(formula));
    assert!(gb == formula);
    gb
}
fn egcd(a: i64, c: i64) -> (i64, i64) { // (u, v) with a u + c v = gcd(a, c)
    if c == 0 { return (if a > 0 { 1 } else { -1 }, 0); }
    let (u, v) = egcd(c, a - c * fdiv(a, c)); (v, u - fdiv(a, c) * v)
}
fn count(x: i64) -> i64 {
    let (mut tot, s) = (0, (x as f64).sqrt() as i64);
    for a in -s..=s {
        let t = ((x - a * a) as f64).sqrt() as i64;
        for c in -t..=t {
            if gcd(a, c) != 1 { continue; }
            let (d0, v) = egcd(a, c); let b0 = -v; // a d0 - b0 c = 1
            let qq = a * a + c * c; let k0 = -fdiv(a * b0 + c * d0, qq);
            for sgn in [1i64, -1] {
                let mut k = if sgn == 1 { k0 } else { k0 - 1 };
                while (b0 + k * a).pow(2) + (d0 + k * c).pow(2) + qq <= x { tot += 1; k += sgn; }
            }
        }
    }
    tot
}
fn cwr(vals: &[i64], r: usize, start: usize, cur: &mut Vec<i64>, out: &mut Vec<Vec<i64>>) {
    if cur.len() == r { out.push(cur.clone()); return; }
    for i in start..vals.len() { cur.push(vals[i]); cwr(vals, r, i, cur, out); cur.pop(); }
}
type M = [i64; 4];
fn mul7(x: M, y: M) -> M { [(x[0] * y[0] + x[1] * y[2]) % 7, (x[0] * y[1] + x[1] * y[3]) % 7, (x[2] * y[0] + x[3] * y[2]) % 7, (x[2] * y[1] + x[3] * y[3]) % 7] }
fn norm(x: M) -> M { let y = [(7 - x[0]) % 7, (7 - x[1]) % 7, (7 - x[2]) % 7, (7 - x[3]) % 7]; if y < x { y } else { x } }
fn order(x: M) -> usize { let mut y = x; let mut k = 1; while norm(y) != [1, 0, 0, 1] { y = mul7(y, x); k += 1; } k }
fn main() {
    // 1. discreteness
    let mut small: Vec<M> = Vec::new();
    for a in -3..4 { for b in -3..4 { for c in -3..4 { for d in -3..4 { if a * d - b * c == 1 && [a, b, c, d] != [1, 0, 0, 1] && [a, b, c, d] != [-1, 0, 0, -1] { small.push([a, b, c, d]); } } } } }
    let gap = small.iter().map(|g| ((g[0] - 1).pow(2) + g[1] * g[1] + g[2] * g[2] + (g[3] - 1).pow(2)).min((g[0] + 1).pow(2) + g[1] * g[1] + g[2] * g[2] + (g[3] + 1).pow(2))).min().unwrap();
    println!("SL(2,Z): elements with entries in -3..3: {}  least squared distance from +-I: {}", small.len() + 2, gap);
    assert!(gap == 1);
    let least_shift = |nn: i64| { let mut b = f64::MAX; for n in 1..=nn { for m in -2 * nn..2 * nn { let v = (m as f64 + n as f64 * 2f64.sqrt()).abs(); if v < b { b = v; } } } b };
    let (s12, s70) = (least_shift(12), least_shift(70)); println!("<T, T_sqrt2>: least nonzero shift, |n| <= 12: {}  |n| <= 70: {}", f6(s12), f6(s70));
    assert!(s70 < s12 / 5.0);
    for (name, tr) in [("S", 0.0f64), ("ST", 1.0)] {
        println!("trace {} = {}: elliptic, turn {} rad, order {} in PSL", name, tr as i64, f6(2.0 * (tr / 2.0).acos()), (PI / (tr / 2.0).acos()).round() as i64);
    }
    // 2. the Dirichlet polygon about p = 2i
    let p: C = (0.0, 2.0); let gens: Vec<M> = small.iter().cloned().filter(|&g| { let w = act(g, p); cabs((w.0 - p.0, w.1 - p.1)) > 1e-9 }).collect();
    let (mut pts, mut inside, mut bad) = (0, 0, 0);
    for i in 0..131 { for j in 0..200 {
        let z: C = (-0.9 + i as f64 * 0.0139, 0.25 + j as f64 * 0.0137);
        let in_d = gens.iter().all(|&g| cosh_d(z, p) <= cosh_d(z, act(g, p)));
        let in_f = z.0.abs() <= 0.5 && cabs(z) >= 1.0;
        pts += 1; if in_d { inside += 1; } if in_d != in_f { bad += 1; }
    } }
    println!("Dirichlet test: {} grid points, {} in the polygon, {} disagree with F", pts, inside, bad);
    assert!(bad == 0 && inside > 1000);
    // 3. reading polygons; 4. integrals
    let a_mod = read("modular F", &[q(0, 1), q(1, 3), q(1, 1), q(1, 3)], &[(0, 3), (1, 2)]);
    let a_kite = read("(2,3,7) kite", &[q(2, 7), q(1, 2), q(2, 3), q(1, 2)], &[(0, 3), (1, 2)]);
    let a_oct = read("genus-2 octagon", &[q(1, 4); 8], &[(0, 2), (1, 3), (4, 6), (5, 7)]);
    for n in [4, 40] { println!("F by integral of 1/sqrt(1 - x^2), {} steps: {}", n, f6(simpson(&|x: f64| 1.0 / (1.0 - x * x).sqrt(), -0.5, 0.5, n))); }
    let (mut k, mut ang_c, mut o) = (0.0, 0.0, 0.0); for n in [20, 400] {
        let t = triangle(PI / 7.0, PI / 3.0, n); k = t.0; ang_c = t.1; o = triangle(PI / 8.0, PI / 8.0, n).0;
        println!("{} steps: kite = 2 triangles {}, octagon = 16 triangles {}, angle at C {} deg", n, f6(2.0 * k), f6(16.0 * o), f6(ang_c.to_degrees()));
    }
    assert!((2.0 * k - PI * a_kite.n as f64 / a_kite.d as f64).abs() < 1e-8 && (16.0 * o - PI * a_oct.n as f64).abs() < 1e-6 && (ang_c - PI / 3.0).abs() < 1e-9);
    let (_, _, rb, rc, c0, r0) = triangle(PI / 7.0, PI / 3.0, 200);
    println!("figure, rB {} rC {} arc centre {} arc radius {}", f6(rb), f6(rc), f6(c0), f6(r0));
    // 5. counting tiles
    let mut est = 0.0; for x in [3000i64, 30000] {
        let n = count(x); est = 2.0 * PI * (x - 2) as f64 / n as f64;
        println!("X = {}: {} elements; area per tile 2 pi (X - 2) / N = {}", x, n, f6(est));
    }
    assert!((est - PI / 3.0).abs() < 0.001);
    // 6. Hurwitz: least positive 2g - 2 + sum(1 - 1/m), 0 = cusp
    let (vals, mut sigs): (Vec<i64>, Vec<(Q, i64, Vec<i64>)>) = ((2..44).chain([0]).collect(), Vec::new());
    for g in 0..3 { for r in 0..5 {
        let mut out = Vec::new(); cwr(&vals, r, 0, &mut Vec::new(), &mut out);
        for t in out {
            let v = t.iter().fold(q(2 * g - 2, 1), |acc, &m| add(acc, if m == 0 { q(1, 1) } else { q(m - 1, m) }));
            if v.n > 0 { sigs.push((v, g, t)); }
        }
    } }
    sigs.sort_by(|a, b| if less(a.0, b.0) { std::cmp::Ordering::Less } else if less(b.0, a.0) { std::cmp::Ordering::Greater } else { std::cmp::Ordering::Equal });
    let mut best: Vec<(Q, i64, Vec<i64>)> = Vec::new(); for s in sigs { if best.is_empty() || s.0 != best[best.len() - 1].0 { best.push(s); } }
    for (v, g, t) in best.iter().take(3) {
        let ms: Vec<String> = t.iter().map(|&m| if m == 0 { "inf".to_string() } else { m.to_string() }).collect();
        println!("signature ({}; {}): bracket {}, area {}", g, ms.join(", "), qs(*v), pi_str(mulq(q(2, 1), *v)));
    }
    assert!(best[0].0 == q(1, 42) && best[0].1 == 0 && best[0].2 == vec![2, 3, 7]);
    let hb: Vec<i64> = [2, 3, 7].iter().map(|g| 84 * (g - 1)).collect();
    println!("Hurwitz bound 84(g-1) for g = 2, 3, 7: {:?} ; genus 3: area 8 pi / (pi/21) = {}", hb, qs(mulq(q(2 * (2 * 3 - 2), 1), q(a_kite.d, a_kite.n))));
    // 7. Klein's quartic
    let mut sl = 0;
    for a in 0..7i64 { for b in 0..7 { for c in 0..7 { for d in 0..7 { if (a * d - b * c).rem_euclid(7) == 1 { sl += 1; } } } } }
    let (x, y): (M, M) = ([0, 6, 1, 0], [0, 6, 1, 1]);
    let (mut seen, mut todo): (HashSet<M>, Vec<M>) = (HashSet::from([[1, 0, 0, 1]]), vec![[1, 0, 0, 1]]);
    while let Some(e) = todo.pop() { for h in [x, y] { let w = norm(mul7(e, h)); if seen.insert(w) { todo.push(w); } } }
    let mut cs: HashSet<M> = HashSet::new(); for u in 0..7 { for v in 0..7 { if (u, v) != (0, 0) { cs.insert(norm([u, v, 0, 0])); } } }
    let (idx, cusps7) = (seen.len() as i64, cs.len() as i64); let g7 = mulq(add(q(idx, 6), q(2 - cusps7, 1)), q(1, 2));
    println!("SL(2,7): {} tables, PSL(2,7): {}; orders x {}, y {}, xy {}; <x, y> has {}", sl, sl / 2, order(x), order(y), order(mul7(x, y)), idx);
    println!("Gamma(7): index {}, area {}, cusps {}, genus {}", idx, pi_str(q(idx, 3)), cusps7, qs(g7));
    assert!(idx == sl / 2 && idx == 84 * (3 - 1) && (order(x), order(y), order(mul7(x, y))) == (2, 3, 7) && g7 == q(3, 1));
    let mut gam2 = 0; for a in 0..2i64 { for b in 0..2 { for c in 0..2 { for d in 0..2 { if (a * d - b * c).rem_euclid(2) == 1 { gam2 += 1; } } } } }
    println!("Gamma(2): index {}, area {}, signature (0; inf, inf, inf) gives {}", gam2, pi_str(mulq(q(gam2, 1), a_mod)), pi_str(q(2 * (-2 + 3), 1)));
    assert!(mulq(q(gam2, 1), a_mod) == q(2 * (-2 + 3), 1));
    // what breaks
    let two = |v: Q| mulq(q(2, 1), v);
    println!("drop the cusp: {} ; 1/m for 1 - 1/m: {}", pi_str(two(add(q(-2, 1), add(q(1, 2), q(2, 3))))), pi_str(two(add(q(-2, 1), add(q(1, 2), add(q(1, 3), q(1, 7)))))));
    println!("one corner pi/3 read as order 6: {} ; Hurwitz at genus 1: 84(1-1) = {}", pi_str(two(add(q(-2, 1), add(q(1, 2), add(q(5, 6), q(1, 1)))))), 84 * (1 - 1));
    println!("ALL CHECKS PASS");
}

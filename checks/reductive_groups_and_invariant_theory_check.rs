// Reductive groups and invariant theory -- the same check as the Python, in Rust.  No crates.
// Exact i128 fractions (overflow stops the run); floats only for the circle average.
use std::collections::{BTreeMap, BTreeSet};
#[derive(Clone, Copy, PartialEq, Debug)]
struct Q { n: i128, d: i128 }
fn gcd(a: i128, b: i128) -> i128 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn q(n: i128, d: i128) -> Q { let g = gcd(n, d) * d.signum(); Q { n: n / g, d: d / g } }
fn add(a: Q, b: Q) -> Q { q(a.n.checked_mul(b.d).unwrap() + b.n.checked_mul(a.d).unwrap(), a.d.checked_mul(b.d).unwrap()) }
fn mul(a: Q, b: Q) -> Q { q(a.n.checked_mul(b.n).unwrap(), a.d.checked_mul(b.d).unwrap()) }
fn div(a: Q, b: Q) -> Q { q(a.n.checked_mul(b.d).unwrap(), a.d.checked_mul(b.n).unwrap()) }
fn z(n: i128) -> Q { q(n, 1) }
fn fs(a: Q) -> String { if a.d == 1 { format!("{}", a.n) } else { format!("{}/{}", a.n, a.d) } }
fn fl(v: &[Q]) -> String { format!("[{}]", v.iter().map(|&a| fs(a)).collect::<Vec<_>>().join(", ")) }
fn fm(m: [[Q; 2]; 2]) -> String { format!("[{}, {}]", fl(&m[0]), fl(&m[1])) }
type P = BTreeMap<Vec<u32>, Q>;              // a polynomial: {exponents: coefficient}
fn padd(p: &P, r: &P, s: i128) -> P {
    let mut o = p.clone();
    for (m, &c) in r { let e = o.entry(m.clone()).or_insert(z(0)); *e = add(*e, mul(z(s), c)); }
    o.retain(|_, c| c.n != 0); o
}
fn pmul(p: &P, r: &P) -> P {
    let mut o = P::new();
    for (m, &c) in p { for (n, &d) in r {
        let e = o.entry(m.iter().zip(n).map(|(a, b)| a + b).collect()).or_insert(z(0)); *e = add(*e, mul(c, d)); } }
    o.retain(|_, c| c.n != 0); o
}
fn mono(m: &[u32], c: Q) -> P { let mut o = P::new(); o.insert(m.to_vec(), c); o }
fn scale(p: &P, c: Q) -> P { p.iter().map(|(m, &a)| (m.clone(), mul(a, c))).collect() }
fn ev(p: &P, pt: &[Q]) -> Q {
    p.iter().fold(z(0), |s, (m, &c)| add(s, pt.iter().zip(m).fold(c, |t, (v, &e)| (0..e).fold(t, |t, _| mul(t, *v)))))
}
fn show(p: &P, names: &[&str]) -> String {           // leading term first: higher degree, then lex
    let (mut keys, mut out): (Vec<&Vec<u32>>, String) = (p.keys().collect(), String::new());
    keys.sort_by(|a, b| b.iter().sum::<u32>().cmp(&a.iter().sum::<u32>()).then(b.cmp(a)));
    for m in keys {
        let (c, a) = (p[m], Q { n: p[m].n.abs(), d: p[m].d });
        let mo: String = names.iter().zip(m).filter(|(_, &e)| e > 0)
            .map(|(v, &e)| if e > 1 { format!("{}^{}", v, e) } else { v.to_string() }).collect();
        let term = if a == z(1) && !mo.is_empty() { mo } else if a.d > 1 { format!("{} {}", fs(a), mo).trim().to_string() } else { format!("{}{}", fs(a), mo) };
        out = if out.is_empty() { format!("{}{}", if c.n < 0 { "-" } else { "" }, term) } else { format!("{}{}{}", out, if c.n < 0 { " - " } else { " + " }, term) };
    }
    if out.is_empty() { "0".to_string() } else { out }
}
fn rr(p: &P) -> P { p.iter().filter(|(m, _)| m[0] == m[1]).map(|(m, &c)| (m.clone(), c)).collect() }
fn cm(a: (f64, f64), b: (f64, f64)) -> (f64, f64) { (a.0 * b.0 - a.1 * b.1, a.0 * b.1 + a.1 * b.0) }
fn circle_avg(p: &P, n: usize, pt: (f64, f64)) -> (f64, f64) {   // average f(z x, y / z) over n-th roots of unity
    let mut s = (0.0, 0.0);
    for j in 0..n {
        let th = 2.0 * std::f64::consts::PI * j as f64 / n as f64;
        let (x, y) = ((th.cos() * pt.0, th.sin() * pt.0), (th.cos() * pt.1, -th.sin() * pt.1));
        for (m, &c) in p {
            let t = (0..m[1]).fold((0..m[0]).fold((c.n as f64 / c.d as f64, 0.0), |t, _| cm(t, x)), |t, _| cm(t, y));
            s = (s.0 + t.0, s.1 + t.1);
        }
    }
    (s.0 / n as f64, s.1 / n as f64)
}
fn rank(cols: &[Vec<Q>]) -> usize {                  // exact row reduction over Q
    let (mut rows, mut rk): (Vec<Vec<Q>>, usize) = ((0..cols[0].len()).map(|i| cols.iter().map(|c| c[i]).collect()).collect(), 0);
    for c in 0..cols.len() {
        let piv = match (rk..rows.len()).find(|&i| rows[i][c].n != 0) { Some(i) => i, None => continue };
        rows.swap(rk, piv);
        for i in 0..rows.len() {
            if i != rk && rows[i][c].n != 0 {
                let (f, pr) = (div(rows[i][c], rows[rk][c]), rows[rk].clone());
                for (a, &b) in rows[i].iter_mut().zip(pr.iter()) { *a = add(*a, mul(z(-1), mul(f, b))) }
            }
        }
        rk += 1;
    } rk
}
fn subst(p: &P, imgs: &[P]) -> P {                   // replace variable i by the polynomial imgs[i]
    let mut out = P::new();
    for (m, &c) in p {
        let mut t = mono(&vec![0; m.len()], c);
        for (img, &e) in imgs.iter().zip(m) { for _ in 0..e { t = pmul(&t, img) } }
        out = padd(&out, &t, 1);
    } out
}
fn wts(v: &[i128]) -> Vec<i64> { (0..3).filter(|&i| v[i] != 0).map(|i| 2 - 2 * i as i64).collect() }
fn main() {
    let xy_n = ["x", "y"];
    let mut f = mono(&[2, 2], z(1)); f.insert(vec![3, 0], z(1)); f.insert(vec![0, 1], z(1));
    println!("G_m on the plane, t.(x, y) = (tx, y/t); f = {}", show(&f, &xy_n));
    println!("rod of 2 m at 3 kg per m, units changed by t = 100: {}; xy = {} and {}", fl(&[z(200), q(3, 100)]), 2 * 3, fs(mul(z(200), q(3, 100))));
    let mut ks: Vec<&Vec<u32>> = f.keys().collect(); ks.sort_by_key(|m| std::cmp::Reverse(m[0] + m[1]));
    println!("weights a - b of the terms: {:?}", ks.iter().map(|m| m[0] as i64 - m[1] as i64).collect::<Vec<i64>>());
    let p23 = [z(2), z(3)];
    println!("Reynolds R(f) = {}; R(f)(2, 3) = {}; f(2, 3) = {}", show(&rr(&f), &xy_n), fs(ev(&rr(&f), &p23)), fs(ev(&f, &p23)));
    let (a8, a3) = (circle_avg(&f, 8, (2.0, 3.0)), circle_avg(&f, 3, (2.0, 3.0)));
    println!("circle average over 8 points at (2, 3): {:.6}; over 3 points: {:.6}", a8.0, a3.0);
    let (gmi, pxy): (Vec<usize>, Vec<usize>) = ((0..9).map(|d: usize| (0..=d).filter(|&a| a == d - a).count()).collect(), (0..9).map(|d| 1 - d % 2).collect());
    println!("G_m invariants of degree 0..8: {:?}; powers of xy: {:?}", gmi, pxy);
    assert!((a8.0 - 36.0).abs() < 1e-9 && a8.1.abs() < 1e-9 && (a3.0 - 44.0).abs() < 1e-9 && a3.1.abs() < 1e-9 && gmi == pxy);
    let (xy, one) = (mono(&[1, 1], z(1)), mono(&[0, 0], z(1))); let (g1, g2) = (padd(&xy, &one, -1), padd(&xy, &mono(&[0, 0], z(4)), -1));
    let f1 = padd(&scale(&g1, q(1, 3)), &pmul(&mono(&[1, 0], z(1)), &pmul(&g1, &g2)), 1); let f2 = padd(&one, &f1, -1);
    let (w1, w2) = ([[z(1), z(1)], [z(2), q(1, 2)], [q(1, 3), z(3)]], [[z(1), z(4)], [z(2), z(2)], [z(4), z(1)], [z(8), q(1, 2)]]);
    let (e1, e2): (Vec<Q>, Vec<Q>) = (w1.iter().map(|t| ev(&f1, t)).collect(), w2.iter().map(|t| ev(&f2, t)).collect());
    println!("separate xy = 1 from xy = 4: f1 = {}", show(&f1, &xy_n));
    println!("f1 on xy = 1: {}; f2 = 1 - f1 on xy = 4: {}", fl(&e1), fl(&e2));
    let (p12, p21) = ([z(1), z(2)], [z(2), z(1)]); println!("f1 at (1, 2) and (2, 1), one orbit: {}, {}", fs(ev(&f1, &p12)), fs(ev(&f1, &p21)));
    println!("R(f1) = {}: at (1, 2) and (2, 1) {}, {}; R(f1) + R(f2) = {}", show(&rr(&f1), &xy_n),
             fs(ev(&rr(&f1), &p12)), fs(ev(&rr(&f1), &p21)), show(&padd(&rr(&f1), &rr(&f2), 1), &xy_n));
    assert!(e1.iter().all(|a| a.n == 0) && e2.iter().all(|a| a.n == 0));
    assert!(rr(&f1) == scale(&g1, q(1, 3)) && padd(&rr(&f1), &rr(&f2), 1) == one);
    let (a, b, c) = (mono(&[1, 0, 0], z(1)), mono(&[0, 1, 0], z(1)), mono(&[0, 0, 1], z(1)));
    let u = vec![a.clone(), padd(&b, &a, 2), padd(&padd(&a, &b, 1), &c, 1)];   // x -> x + y
    let l = vec![padd(&padd(&a, &b, 1), &c, 1), padd(&b, &c, 2), c.clone()];   // y -> x + y
    let disc = padd(&pmul(&b, &b), &pmul(&a, &c), -4);
    println!("SL_2 on ax^2 + bxy + cy^2: disc = {}; fixed by U and L: {}", show(&disc, &["a", "b", "c"]),
             if subst(&disc, &u) == disc && subst(&disc, &l) == disc { "yes" } else { "no" });
    let (q0, mut dims) = ([z(1), z(5), z(6)], Vec::new());
    let q2: Vec<Q> = [&a, &b, &c].iter().map(|x| ev(&subst(&subst(x, &u), &u), &q0)).collect();
    println!("x^2 + 5xy + 6y^2 = (x + 2y)(x + 3y): disc {}; after x -> x + 2y: {}, disc {}", fs(ev(&disc, &q0)), fl(&q2), fs(ev(&disc, &q2)));
    for d in 0..7u32 {
        let mons: Vec<Vec<u32>> = (0..=d).flat_map(|i| (0..=d - i).map(move |j| vec![i, j, d - i - j])).collect();
        let cols: Vec<Vec<Q>> = mons.iter().map(|m| {
            let (du, dl) = (padd(&subst(&mono(m, z(1)), &u), &mono(m, z(1)), -1), padd(&subst(&mono(m, z(1)), &l), &mono(m, z(1)), -1));
            mons.iter().map(|n| *du.get(n).unwrap_or(&z(0))).chain(mons.iter().map(|n| *dl.get(n).unwrap_or(&z(0)))).collect()
        }).collect();
        dims.push(mons.len() - rank(&cols));
    }
    println!("SL_2 invariants of degree 0..6 (kernel of U - 1 and L - 1): {:?}", dims);
    assert!(dims == (0..7).map(|d| 1 - d % 2).collect::<Vec<usize>>() && subst(&disc, &u) == disc && subst(&disc, &l) == disc);
    let p: i64 = 7; let pts: Vec<(i64, i64)> = (0..p).flat_map(|x| (0..p).map(move |y| (x, y))).collect();
    let orbits = |act: &dyn Fn((i64, i64), i64) -> (i64, i64), ts: Vec<i64>| {
        let (mut seen, mut out) = (BTreeSet::new(), Vec::<BTreeSet<(i64, i64)>>::new());
        for &pt in &pts { if !seen.contains(&pt) {
            let o: BTreeSet<(i64, i64)> = ts.iter().map(|&t| act(pt, t)).collect(); seen.extend(o.iter().copied()); out.push(o); } }
        out
    };
    let inv7 = |t: i64| (1..p).find(|&s| s * t % p == 1).unwrap();
    let gm = orbits(&|pt, t| (pt.0 * t % p, pt.1 * inv7(t) % p), (1..p).collect());
    let ga = orbits(&|pt, t| ((pt.0 + t * pt.1) % p, pt.1), (0..p).collect());
    let mut fib0: Vec<usize> = gm.iter().filter(|o| { let m = o.iter().next().unwrap(); m.0 * m.1 % p == 0 }).map(|o| o.len()).collect(); fib0.sort();
    let vxy: BTreeSet<i64> = pts.iter().map(|&(x, y)| x * y % p).collect();
    println!("F_7, G_m: {} orbits; xy takes {} values; fibre over 0 has orbits of sizes {:?}", gm.len(), vxy.len(), fib0);
    let lines: Vec<(i64, i64)> = std::iter::once((1, 0)).chain((0..p).map(|u| (u, 1))).collect();
    let kept: Vec<(i64, i64)> = lines.iter().copied().filter(|v| (1..p).any(|s| ((v.0 + v.1) % p, v.1) == (s * v.0 % p, s * v.1 % p))).collect();
    let (over0, vy) = (ga.iter().filter(|o| o.iter().next().unwrap().1 == 0).count(), pts.iter().map(|&(_, y)| y).collect::<BTreeSet<i64>>());
    println!("F_7, G_a: {} orbits; y takes {} values; orbits over y = 0: {}, each of size 1", ga.len(), vy.len(), over0);
    println!("F_7, G_a: lines through 0: {}; kept by [[1, 1], [0, 1]]: {} [{}]", lines.len(), kept.len(),
             kept.iter().map(|v| format!("[{}, {}]", v.0, v.1)).collect::<Vec<_>>().join(", "));
    assert!(gm.len() as i64 == (p - 1) + 3 && fib0 == vec![1, 6, 6] && ga.len() as i64 == (p - 1) + p && kept == vec![(1, 0)]
            && gm.iter().all(|o| o.iter().map(|&(x, y)| x * y % p).collect::<BTreeSet<i64>>().len() == 1));
    type M = [[i64; 2]; 2];
    let mm = |x: M, y: M| -> M { let mut r = [[0; 2]; 2]; for i in 0..2 { for j in 0..2 { r[i][j] = (x[i][0] * y[0][j] + x[i][1] * y[1][j]) % 3 } } r };
    let mats: Vec<M> = (0..81).map(|k| [[k / 27, k / 9 % 3], [k / 3 % 3, k % 3]]).collect();
    let det = |m: M| (m[0][0] * m[1][1] - m[0][1] * m[1][0]).rem_euclid(3);
    let gl: Vec<M> = mats.iter().copied().filter(|&m| det(m) != 0).collect();
    let inv3 = |g: M| *gl.iter().find(|&&h| mm(g, h) == [[1, 0], [0, 1]]).unwrap();
    let cls: BTreeSet<BTreeSet<M>> = mats.iter().map(|&m| gl.iter().map(|&g| mm(mm(g, m), inv3(g))).collect()).collect();
    let td: BTreeSet<(i64, i64)> = mats.iter().map(|&m| ((m[0][0] + m[1][1]) % 3, det(m))).collect();
    println!("GL_2(F_3), {} members, conjugating 81 matrices: {} orbits; (trace, det) takes {} values", gl.len(), cls.len(), td.len());
    assert!(gl.len() == 48 && cls.len() == 3 * 3 + 3 && td.len() == 9);
    let t = q(1, 10);
    let lam = |m: [[Q; 2]; 2]| [[m[0][0], mul(t, m[0][1])], [div(m[1][0], t), m[1][1]]];   // diag(t, 1) m diag(1/t, 1)
    println!("lambda(t) = diag(t, 1), t = 1/10: [[1, 1], [0, 1]] -> {}; [[0, 1], [0, 0]] -> {}",
             fm(lam([[z(1), z(1)], [z(0), z(1)]])), fm(lam([[z(0), z(1)], [z(0), z(0)]])));
    let sub = vec![a.clone(), padd(&b, &a, -2), padd(&padd(&a, &b, -1), &c, 1)];   // x -> x - y
    let sq: Vec<Q> = [&a, &b, &c].iter().map(|x| ev(&subst(x, &sub), &[z(1), z(2), z(1)])).collect();
    println!("diag(t, 1/t) on forms: (x + y)^2 weights {:?}; after x -> x - y it is {}, weights {:?}; xy weights {:?}, disc {}",
             wts(&[1, 2, 1]), fl(&sq), wts(&sq.iter().map(|v| v.n).collect::<Vec<i128>>()), wts(&[0, 1, 0]), fs(ev(&disc, &[z(0), z(1), z(0)])));
    assert!(sq == vec![z(1), z(0), z(0)] && ev(&disc, &[z(1), z(2), z(1)]) == z(0));
    println!("mistake 1, G_a: lines kept {} of {}, no kept complement; 7 closed orbits share y = 0", kept.len(), lines.len());
    println!("mistake 2, every orbit a point: {} orbits against {} quotient points over F_7", gm.len(), p);
    println!("mistake 3, averaging over 3 points: {:.6} instead of {:.6}; x^3 survives", a3.0, a8.0);
    println!("mistake 4, one cocharacter only: (x + y)^2 shows weights {:?}, yet disc = 0 and it is unstable", wts(&[1, 2, 1]));
    println!("ALL CHECKS PASS");
}

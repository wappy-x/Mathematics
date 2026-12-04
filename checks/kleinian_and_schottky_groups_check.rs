// Kleinian and Schottky groups -- the check behind the card.  std only, no crates.
// a(z) = (2z+3)/(z+2) pairs the circles |z+2| = 1 and |z-2| = 1; b(z) = (2z+3i)/(-iz+2)
// pairs |z+2i| = 1 and |z-2i| = 1.  Roads: exact matrices counted by breadth-first search
// against the reduced-word count; ping-pong images of 0; nested discs from a circle formula
// against fixed points from a quadratic; the figure-eight volume by two integrals.
use std::collections::{HashMap, HashSet};
type C = (f64, f64);
type M = [(i64, i64); 4]; // exact Gaussian-integer matrix, row by row
fn cmul(p: C, q: C) -> C { (p.0 * q.0 - p.1 * q.1, p.0 * q.1 + p.1 * q.0) }
fn cadd(p: C, q: C) -> C { (p.0 + q.0, p.1 + q.1) }
fn cdiv(p: C, q: C) -> C { let d = q.0 * q.0 + q.1 * q.1; ((p.0 * q.0 + p.1 * q.1) / d, (p.1 * q.0 - p.0 * q.1) / d) }
fn imul(p: (i64, i64), q: (i64, i64)) -> (i64, i64) { (p.0 * q.0 - p.1 * q.1, p.0 * q.1 + p.1 * q.0) }
fn iadd(p: (i64, i64), q: (i64, i64)) -> (i64, i64) { (p.0 + q.0, p.1 + q.1) }
fn mmul(m: &M, n: &M) -> M {
    [iadd(imul(m[0], n[0]), imul(m[1], n[2])), iadd(imul(m[0], n[1]), imul(m[1], n[3])),
     iadd(imul(m[2], n[0]), imul(m[3], n[2])), iadd(imul(m[2], n[1]), imul(m[3], n[3]))]
}
fn neg(m: &M) -> M { [(-m[0].0, -m[0].1), (-m[1].0, -m[1].1), (-m[2].0, -m[2].1), (-m[3].0, -m[3].1)] }
fn f(m: &M, i: usize) -> C { (m[i].0 as f64, m[i].1 as f64) }
fn mob(m: &M, z: Option<C>) -> Option<C> { // the Mobius map; None is the point at infinity
    match z {
        None => if m[2] == (0, 0) { None } else { Some(cdiv(f(m, 0), f(m, 2))) },
        Some(z) => { let den = cadd(cmul(f(m, 2), z), f(m, 3));
            if den == (0.0, 0.0) { None } else { Some(cdiv(cadd(cmul(f(m, 0), z), f(m, 1)), den)) } }
    }
}
fn fz(z: Option<C>) -> String { match z { None => "inf".to_string(), Some(z) => format!("{:.6}{:+.6}i", z.0 + 0.0, z.1 + 0.0) } }
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn sci(x: f64) -> String { let s = format!("{:.6e}", x); let (a, e) = s.split_once('e').unwrap(); format!("{}e{:+03}", a, e.parse::<i32>().unwrap()) }
const L: [char; 4] = ['a', 'A', 'b', 'B']; // A and B are the inverses of a and b
fn inv(x: char) -> char { match x { 'a' => 'A', 'A' => 'a', 'b' => 'B', _ => 'b' } }
fn g(x: char) -> M { match x { 'a' => [(2, 0), (3, 0), (1, 0), (2, 0)], 'A' => [(2, 0), (-3, 0), (-1, 0), (2, 0)],
    'b' => [(2, 0), (0, 3), (0, -1), (2, 0)], _ => [(2, 0), (0, -3), (0, 1), (2, 0)] } }
fn cen(x: char) -> C { match x { 'a' => (2.0, 0.0), 'A' => (-2.0, 0.0), 'b' => (0.0, 2.0), _ => (0.0, -2.0) } }
fn first(w: &str) -> char { w.chars().next().unwrap() }
fn act(w: &str, z: C) -> C { let z2 = if w.len() == 1 { Some(z) } else { Some(act(&w[1..], z)) }; mob(&g(first(w)), z2).unwrap() }
fn matw(w: &str) -> M { if w.len() == 1 { g(first(w)) } else { mmul(&g(first(w)), &matw(&w[1..])) } }
type D = (f64, f64, f64);
fn disc(m: &M, d: D) -> D { // image circle of |z-c| = r under a map of determinant 1
    let (c, r) = ((d.0, d.1), d.2);
    let t = cadd(cmul(f(m, 2), c), f(m, 3));
    let den = t.0 * t.0 + t.1 * t.1 - (f(m, 2).0 * f(m, 2).0 + f(m, 2).1 * f(m, 2).1) * r * r;
    let num = cadd(cmul(cadd(cmul(f(m, 0), c), f(m, 1)), (t.0, -t.1)), cmul(cmul(f(m, 0), (f(m, 2).0, -f(m, 2).1)), (-r * r, 0.0)));
    (num.0 / den, num.1 / den, r / den.abs())
}
fn inside(d: D, e: D) -> bool { (d.0 - e.0).hypot(d.1 - e.1) + d.2 < e.2 }
fn csqrt(z: C) -> C { let r = z.0.hypot(z.1); (((r + z.0) / 2.0).sqrt(), (f64::max(r - z.0, 0.0) / 2.0).sqrt().copysign(z.1)) }
fn attract(m: &M) -> C { // roots of r z^2 + (s - p) z - q = 0, keep |rz + s| > 1
    let (p, q, r, s) = (f(m, 0), f(m, 1), f(m, 2), f(m, 3));
    let pm = (p.0 - s.0, p.1 - s.1); let rt = csqrt(cadd(cmul(pm, pm), cmul((4.0, 0.0), cmul(q, r))));
    for sg in [1.0, -1.0] {
        let z = cdiv(cadd(pm, (sg * rt.0, sg * rt.1)), cmul((2.0, 0.0), r));
        let u = cadd(cmul(r, z), s);
        if u.0.hypot(u.1) > 1.0 { return z; }
    }
    panic!("no attracting fixed point")
}
fn em(p: (i64, i64), q: (i64, i64)) -> (i64, i64) { (p.0 * q.0 - p.1 * q.1, p.0 * q.1 + p.1 * q.0 - p.1 * q.1) }
fn emm(m: &M, n: &M) -> M {
    [iadd(em(m[0], n[0]), em(m[1], n[2])), iadd(em(m[0], n[1]), em(m[1], n[3])),
     iadd(em(m[2], n[0]), em(m[3], n[2])), iadd(em(m[2], n[1]), em(m[3], n[3]))]
}
fn main() {
    let i2: M = [(1, 0), (0, 0), (0, 0), (1, 0)];
    for x in ['a', 'b'] {
        let m = g(x);
        let dt = iadd(imul(m[0], m[3]), (-imul(m[1], m[2]).0, -imul(m[1], m[2]).1));
        let tr = iadd(m[0], m[3]);
        println!("det {} = {}, trace {} = {}", x, fz(Some((dt.0 as f64, dt.1 as f64))), x, fz(Some((tr.0 as f64, tr.1 as f64))));
    }
    let pts: [(char, [Option<C>; 5]); 2] = [('a', [Some((-1.0, 0.0)), Some((-3.0, 0.0)), Some((-2.0, 1.0)), Some((-2.0, 0.0)), None]),
        ('b', [Some((0.0, -1.0)), Some((0.0, -3.0)), Some((1.0, -2.0)), Some((0.0, -2.0)), None])];
    for (x, ps) in pts.iter() {
        let s: Vec<String> = ps.iter().map(|z| format!("{} -> {}", fz(*z), fz(mob(&g(*x), *z)))).collect();
        println!("{}: {}", x, s.join(", "));
    }
    println!("a(-1.5) = {}: inside |z+2| = 1 goes outside |z-2| = 1", fz(mob(&g('a'), Some((-1.5, 0.0)))));
    let r3 = 3f64.sqrt();
    println!("fixed points of a: +-sqrt 3 = +-{:.6}, multipliers 1/(z+2)^2 = {:.6} and {:.6}", r3,
             1.0 / ((2.0 + r3) * (2.0 + r3)), 1.0 / ((2.0 - r3) * (2.0 - r3)));
    // road 1: distinct group elements by breadth-first search on exact matrices (up to sign)
    let key = |m: &M| if *m > neg(m) { *m } else { neg(m) };
    let mut seen: HashSet<M> = HashSet::new(); seen.insert(key(&i2));
    let (mut front, mut spheres) = (vec![i2], Vec::new());
    for _ in 1..9 {
        let mut new = Vec::new();
        for h0 in &front { for &x in &L { let h = mmul(h0, &g(x)); if seen.insert(key(&h)) { new.push(h); } } }
        spheres.push(new.len() as u64); front = new;
    }
    let formula: Vec<u64> = (1..9).map(|n| 4 * 3u64.pow(n - 1)).collect();
    println!("distinct maps of word length n = 1..8: {}", spheres.iter().map(|v| v.to_string()).collect::<Vec<_>>().join(", "));
    println!("  formula 4 x 3^(n-1): {}; strings of length 8: {}, group elements: {}", yn(spheres == formula), 4u64.pow(8), spheres[7]);
    // road 2: ping-pong -- every reduced word sends 0 into the disc of its first letter
    let mut words: Vec<String> = L.iter().map(|c| c.to_string()).collect();
    let mut allw = words.clone();
    for _ in 2..7 {
        words = words.iter().flat_map(|w| L.iter().filter(move |&&x| x != inv(first(w))).map(move |&x| format!("{}{}", x, w))).collect();
        allw.extend(words.iter().cloned());
    }
    let ping = allw.iter().all(|w| { let z = act(w, (0.0, 0.0)); let c = cen(first(w)); (z.0 - c.0).hypot(z.1 - c.1) < 1.0 });
    println!("ping-pong: {} reduced words of length 1..6 send 0 into their first letter's disc: {}", allw.len(), yn(ping));
    println!("  abAB(0) = {}, a(0) = {}", fz(Some(act("abAB", (0.0, 0.0)))), fz(Some(act("a", (0.0, 0.0)))));
    // nested discs D_xw = x(D_w)
    let mut lev: Vec<Vec<(String, D)>> = vec![L.iter().map(|&x| (x.to_string(), (cen(x).0, cen(x).1, 1.0))).collect()];
    for _ in 2..9 {
        let next: Vec<(String, D)> = lev.last().unwrap().iter().flat_map(|(w, d)| L.iter()
            .filter(move |&&x| x != inv(first(w))).map(move |&x| (format!("{}{}", x, w), disc(&g(x), *d)))).collect();
        lev.push(next);
    }
    let idx: Vec<HashMap<String, D>> = lev.iter().map(|l| l.iter().cloned().collect()).collect();
    let nest = (1..8).all(|n| lev[n].iter().all(|(w, d)| inside(*d, idx[n - 1][&w[..w.len() - 1]])));
    let apart = (0..4).all(|n| { let v = &lev[n]; (0..v.len()).all(|i| (i + 1..v.len()).all(|j|
        (v[i].1 .0 - v[j].1 .0).hypot(v[i].1 .1 - v[j].1 .1) > v[i].1 .2 + v[j].1 .2)) });
    println!("level n = 1..8: discs, largest radius, smallest radius");
    let mut rmin = Vec::new();
    for n in 0..8 {
        let rs: Vec<f64> = lev[n].iter().map(|(_, d)| d.2).collect();
        let (mx, mn) = (rs.iter().cloned().fold(f64::MIN, f64::max), rs.iter().cloned().fold(f64::MAX, f64::min));
        println!("  {}  {:5}  {}  {}", n + 1, rs.len(), sci(mx), sci(mn)); rmin.push(mn);
    }
    println!("  each disc inside its parent: {}; levels 1..4 pairwise disjoint: {}; smallest-radius ratio {:.6}", yn(nest), yn(apart), rmin[7] / rmin[6]);
    let orth = lev.iter().all(|l| l.iter().all(|(_, d)| (d.0 * d.0 + d.1 * d.1 - d.2 * d.2 - 3.0).abs() < 1e-9)); println!("  every disc of levels 1..8 meets |z| = sqrt 3 at right angles, |c|^2 = 3 + r^2: {}", yn(orth));
    // fixed points: the attracting fixed point of a cyclically reduced word lies in its disc
    let cyc: Vec<Vec<String>> = (0..5).map(|n| lev[n].iter().map(|(w, _)| w.clone())
        .filter(|w| first(w) != inv(w.chars().last().unwrap())).collect()).collect();
    let fixok = (0..5).all(|n| cyc[n].iter().all(|w| { let z = attract(&matw(w)); inside((z.0, z.1, 0.0), idx[n][w]) }));
    let cf: Vec<i64> = (1..6).map(|n: u32| 3i64.pow(n) + 2 + (-1i64).pow(n)).collect();
    println!("cyclically reduced words n = 1..5: {}; formula 3^n + 2 + (-1)^n: {}", cyc.iter().map(|c| c.len().to_string()).collect::<Vec<_>>().join(", "),
             cf.iter().map(|v| v.to_string()).collect::<Vec<_>>().join(", "));
    println!("  attracting fixed point of each inside its own disc: {}; of ab: {}, of b: {}", yn(fixok), fz(Some(attract(&matw("ab")))), fz(Some(attract(&g('b')))));
    // Hausdorff dimension estimate: the s where level n and level n+1 give the same sum of r^s
    let delta = |n: usize| { let (mut lo, mut hi) = (0.0f64, 2.0f64);
        for _ in 0..60 { let mid = (lo + hi) / 2.0;
            let s1: f64 = lev[n].iter().map(|(_, d)| d.2.powf(mid)).sum(); let s0: f64 = lev[n - 1].iter().map(|(_, d)| d.2.powf(mid)).sum();
            if s1 > s0 { lo = mid } else { hi = mid } }
        lo };
    let dims: Vec<f64> = (4..8).map(delta).collect();
    println!("dimension estimate from levels (4,5) (5,6) (6,7) (7,8): {}", dims.iter().map(|v| format!("{:.6}", v)).collect::<Vec<_>>().join(", "));
    let nd = lev[0].len() as i64; println!("quotient surface: sphere minus {} discs, chi = 2 - {} = {}, circles glued in pairs, genus {}", nd, nd, 2 - nd, 1 - (2 - nd) / 2);
    let (s, t): (M, M) = ([(0, 0), (-1, 0), (1, 0), (0, 0)], [(1, 0), (1, 0), (0, 0), (1, 0)]);
    let st = mmul(&s, &t);
    let (s2, st3) = (mmul(&s, &s), mmul(&st, &mmul(&st, &st)));
    println!("modular group: S^2 = -I: {}, (ST)^3 = -I: {}", yn(s2 == neg(&i2)), yn(st3 == neg(&i2)));
    // figure-eight knot (Riley): exact entries u + v w with w^2 = -1 - w
    let e8 = |u: i64, v: i64| -> M { [(1, 0), (u, 0), (0, v), (1, 0)] };
    let (x8, y8, xi8, yi8) = (e8(1, 0), e8(0, -1), e8(-1, 0), e8(0, 1));
    let w8 = emm(&emm(&xi8, &y8), &emm(&x8, &yi8));
    let rel = emm(&w8, &x8) == emm(&y8, &w8);
    println!("figure-eight: x = [[1,1],[0,1]], y = [[1,0],[-w,1]], W = x^-1 y x y^-1; Wx = yW exactly: {}; trace x = trace y = {}", yn(rel), x8[0].0 + x8[3].0);
    let (t3, h) = (std::f64::consts::PI / 3.0, std::f64::consts::PI / 6000.0); // Lobachevsky, log(2u) part exact
    let smooth = |u: f64| if u > 0.0 { (u.sin() / u).ln() } else { 0.0 };
    let simp = h / 3.0 * (0..2001).map(|k| (if k == 0 || k == 2000 { 1.0 } else if k % 2 == 1 { 4.0 } else { 2.0 }) * smooth(k as f64 * h)).sum::<f64>();
    let lob1 = -(t3 * (2.0 * t3).ln() - t3) - simp;
    let lob2 = 0.5 * (1..200001).map(|k| (2.0 * k as f64 * t3).sin() / (k as f64 * k as f64)).sum::<f64>();
    println!("regular ideal tetrahedron 3 L(pi/3): integral {:.9}, series {:.9}; figure-eight volume {:.9}", 3.0 * lob1, 3.0 * lob2, 6.0 * lob1);
    println!("figure, level 1: {}", lev[0].iter().map(|(w, d)| format!("{} {:.3} {:.3} {:.3}", w, d.0, d.1, d.2)).collect::<Vec<_>>().join("; "));
    for n in [1, 2] {
        for ch in lev[n].chunks(6) {
            println!("figure, level {}: {}", n + 1, ch.iter().map(|(w, d)| format!("{} {:.3} {:.3} {:.3}", w, d.0 + 0.0, d.1 + 0.0, d.2)).collect::<Vec<_>>().join("; "));
        }
    }
    assert!(spheres == formula); // search = word count
    assert!(ping && nest && apart && orth); // ping-pong discs
    assert!(fixok && cyc.iter().map(|c| c.len() as i64).collect::<Vec<_>>() == cf);
    assert!((rmin[7] / rmin[6] - 1.0 / ((2.0 + r3) * (2.0 + r3))).abs() < 1e-6); // multiplier of a
    assert!((dims[3] - dims[2]).abs() < 1e-6 && (dims[0] - dims[3]).abs() < 1e-5);
    assert!(rel && (lob1 - lob2).abs() < 1e-9);
    assert!(s2 == neg(&i2) && st3 == neg(&i2));
    println!("ALL CHECKS PASS");
}

// Gromov-Hausdorff distance -- the same check as the Python, in Rust.  No crates.
// A finite metric space is a table of distances.  Road one searches every
// correspondence (every pairing in which each point has a partner); road two
// builds an actual common space and measures the Hausdorff distance in it.
use std::f64::consts::PI;
type M = Vec<Vec<f64>>;

fn simplex(n: usize) -> M {              // n points, every two at distance 1
    (0..n).map(|i| (0..n).map(|j| if i == j { 0.0 } else { 1.0 }).collect()).collect()
}
fn roots(n: usize) -> M {                // n-th roots of unity, arc distance
    let st = |i: usize, j: usize| { let d = if i > j { i - j } else { j - i }; d.min(n - d) as f64 };
    (0..n).map(|i| (0..n).map(|j| st(i, j) * 2.0 * PI / n as f64).collect()).collect()
}
fn diam(a: &M) -> f64 { a.iter().flatten().cloned().fold(0.0, f64::max) }
fn dis(a: &M, b: &M, r: &[(usize, usize)]) -> f64 {   // distortion: worst mismatch
    let mut d: f64 = 0.0;
    for &(x, y) in r { for &(u, v) in r { d = d.max((a[x][u] - b[y][v]).abs()) } }
    d
}
fn next(c: &mut Vec<usize>, base: usize) -> bool {    // odometer over all maps
    for k in 0..c.len() { c[k] += 1; if c[k] < base { return true } c[k] = 0 }
    false
}
fn gh_brute(a: &M, b: &M) -> f64 {       // every correspondence holds graph(f) + graph(h)
    let (na, nb) = (a.len(), b.len());
    let (mut best, mut f) = (f64::INFINITY, vec![0; na]);
    loop {
        let mut h = vec![0; nb];
        loop {
            let mut r: Vec<(usize, usize)> = (0..na).map(|i| (i, f[i])).collect();
            for j in 0..nb { if !r.contains(&(h[j], j)) { r.push((h[j], j)) } }
            best = best.min(dis(a, b, &r));
            if !next(&mut h, na) { break }
        }
        if !next(&mut f, nb) { break }
    }
    best / 2.0
}
fn gh_all_relations(a: &M, b: &M) -> (f64, usize) {  // 2^(ab) subsets, keep correspondences
    let pairs: Vec<(usize, usize)> = (0..a.len()).flat_map(|i| (0..b.len()).map(move |j| (i, j))).collect();
    let (mut best, mut count) = (f64::INFINITY, 0);
    for mask in 1u32..(1 << pairs.len()) {
        let r: Vec<(usize, usize)> = (0..pairs.len()).filter(|k| mask >> k & 1 == 1).map(|k| pairs[k]).collect();
        if (0..a.len()).all(|x| r.iter().any(|p| p.0 == x)) && (0..b.len()).all(|y| r.iter().any(|p| p.1 == y)) {
            count += 1;
            best = best.min(dis(a, b, &r));
        }
    }
    (best / 2.0, count)
}
fn glue(a: &M, b: &M, r: &[(usize, usize)], rr: f64) -> M {  // one metric on A and B together
    let (na, nb) = (a.len(), b.len());
    let mut z = vec![vec![0.0; na + nb]; na + nb];
    for i in 0..na + nb { for j in 0..na + nb {
        z[i][j] = if i < na && j < na { a[i][j] } else if i >= na && j >= na { b[i - na][j - na] } else {
            let (x, y) = if i < na { (i, j - na) } else { (j, i - na) };
            r.iter().map(|&(u, v)| a[x][u] + rr + b[v][y]).fold(f64::INFINITY, f64::min)
        };
    } }
    z
}
fn arcd(s: f64, t: f64) -> f64 { (s - t).abs().min(2.0 * PI - (s - t).abs()) }
fn circle_bounds(n: usize, m: usize) -> (f64, f64) {  // circle sampled at 2nm points
    let g = 2 * n * m;
    let pts: Vec<f64> = (0..g).map(|k| 2.0 * PI * k as f64 / g as f64).collect();
    let root: Vec<f64> = (0..n).map(|k| 2.0 * PI * k as f64 / n as f64).collect();
    let near = |p: f64| root.iter().map(|&q| arcd(p, q)).fold(f64::INFINITY, f64::min);
    let haus = pts.iter().map(|&p| near(p)).fold(0.0, f64::max);
    let mut r: Vec<(f64, f64)> = Vec::new();         // each sample with its nearest root(s)
    for &p in &pts { for &q in &root { if arcd(p, q) <= near(p) + 1e-12 { r.push((p, q)) } } }
    let mut d: f64 = 0.0;
    for &(p, q) in &r { for &(s, t) in &r { d = d.max((arcd(p, s) - arcd(q, t)).abs()) } }
    (haus, d / 2.0)
}
fn net_formula(n: usize, eps: f64) -> usize {         // fewest closed eps-balls covering C_n
    let k = ((eps * n as f64 / (2.0 * PI) + 1e-12) as usize).min((n - 1) / 2);
    (n + 2 * k) / (2 * k + 1)
}
fn net_greedy(n: usize, eps: f64) -> usize {          // walk round from every start, best count
    let (d, mut best) = (roots(n), n);
    for s in 0..n {
        let (mut covered, mut used, mut i) = (vec![false; n], 0, s);
        while !covered.iter().all(|&c| c) {
            let mut j = i;                                 // farthest point ahead still covering i
            while d[i][(j + 1) % n] <= eps + 1e-12 && (j + 1) % n != i { j = (j + 1) % n }
            used += 1;
            for t in 0..n { if d[j][t] <= eps + 1e-12 { covered[t] = true } }
            i = (s..s + n).find(|&t| !covered[t % n]).unwrap_or(s) % n;
        }
        best = best.min(used);
    }
    best
}
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn xy(t: f64) -> String { format!("({:.2}, {:.2})", 210.0 + 150.0 * t.sin(), 210.0 - 150.0 * t.cos()) }

fn main() {
    let (p1, t2, t3, t4) = (simplex(1), simplex(2), simplex(3), simplex(4));
    let (c3, c6, c12) = (roots(3), roots(6), roots(12));
    let (g1t, g1c) = (gh_brute(&p1, &t3), gh_brute(&p1, &c12));
    println!("one point vs triangle: brute {:.6}, diam/2 {:.6}", g1t, diam(&t3) / 2.0);
    println!("one point vs C_12: brute {:.6}, diam/2 {:.6}", g1c, diam(&c12) / 2.0);
    let g23 = gh_brute(&t2, &t3);
    let (g23all, ncorr) = gh_all_relations(&t2, &t3);
    println!("two points vs triangle: by maps {:.6}, all {} correspondences {:.6}", g23, ncorr, g23all);
    let z = glue(&t2, &t3, &[(0, 0), (0, 1), (1, 2)], 0.5);
    let tri = (0..5).all(|i| (0..5).all(|j| (0..5).all(|k| z[i][k] <= z[i][j] + z[j][k] + 1e-12)));
    let h1 = (0..2).map(|i| (2..5).map(|j| z[i][j]).fold(f64::INFINITY, f64::min)).fold(0.0, f64::max);
    let h2 = (2..5).map(|i| (0..2).map(|j| z[i][j]).fold(f64::INFINITY, f64::min)).fold(0.0, f64::max);
    let hz = h1.max(h2);
    let cross: Vec<f64> = (0..2).flat_map(|i| (2..5).map(move |j| (i, j))).map(|(i, j)| z[i][j]).collect();
    println!("glued space: triangle rule {}, Hausdorff {:.6}, cross distances {:.6} to {:.6}", yn(tri), hz,
             cross.iter().cloned().fold(f64::INFINITY, f64::min), cross.iter().cloned().fold(0.0, f64::max));
    println!("n, Hausdorff in circle, half distortion, pi/n, diameter floor, gap floor");
    let mut rows = Vec::new();
    for n in [3usize, 4, 6, 12, 24] {
        let (h, hd) = circle_bounds(n, 4);
        let low = (PI - diam(&roots(n))) / 2.0;
        let gap = roots(n)[0][1..].iter().cloned().fold(f64::INFINITY, f64::min) / 2.0;  // rim is connected
        rows.push((n, h, hd, gap));
        println!("{}, {:.6}, {:.6}, {:.6}, {:.6}, {:.6}", n, h, hd, PI / n as f64, low, gap);
    }
    println!("C_12 to circle exactly {:.6} rad = {:.1} degrees; neighbouring marks {:.6} apart", PI / 12.0, 180.0 / 12.0, c12[0][1]);
    let g36 = gh_brute(&c3, &c6);
    println!("C_3 vs C_6: brute {:.6}, Hausdorff of C_3 inside C_6 {:.6}, diameter bound {:.6}", g36, PI / 3.0,
             (diam(&c6) - diam(&c3)) / 2.0);
    let nets: Vec<usize> = (1..=1000).map(|n| net_formula(n, 0.5)).collect();
    let same = (1..=60).all(|n| net_formula(n, 0.5) == net_greedy(n, 0.5));
    let mx = *nets.iter().max().unwrap();
    let at = nets.iter().position(|&v| v == mx).unwrap() + 1;
    let pick: Vec<usize> = [3usize, 6, 12, 13, 100].iter().map(|&n| nets[n - 1]).collect();
    println!("eps 0.5 nets for C_n, n = 3, 6, 12, 13, 100: {:?}; max over n <= 1000: {} at n = {}; formula = greedy: {}",
             pick, mx, at, yn(same));
    println!("circle: net {} balls; packing cap 2*pi/eps = {:.4}", (PI / 0.5).ceil() as usize, 2.0 * PI / 0.5);
    println!("surfaces K >= 0, diam <= pi: cap (2 pi/eps)^2 = {:.4}; unit sphere, k = 1: 2/(1 - cos(eps/2)) = {:.4}",
             (2.0 * PI / 0.5).powi(2), 2.0 / (1.0 - 0.25f64.cos()));
    let g34 = gh_brute(&t3, &t4);
    println!("simplices: diameter 1, eps 0.5 nets need n balls; gh(T3, T4) = {:.6}, gh(T2, T3) = {:.6}", g34, g23);
    let fmap = dis(&t2, &t3, &[(0, 0), (1, 1)]);
    println!("mistakes: forget the half {:.6}; one-way map only {:.6}; C_3 inside C_6 {:.6}", 2.0 * g23, fmap / 2.0, PI / 3.0);
    println!("figure, centre (210, 210), radius 150, roots 0 1 3 at {} {} {}, farthest point {}",
             xy(0.0), xy(PI / 6.0), xy(PI / 2.0), xy(PI / 12.0));
    assert!((g1t - diam(&t3) / 2.0).abs() < 1e-12 && (g1c - PI / 2.0).abs() < 1e-12);
    assert!((g23 - 0.5).abs() < 1e-12 && (g23all - g23).abs() < 1e-12 && tri && (hz - 0.5).abs() < 1e-12);
    assert!(rows.iter().all(|&(n, h, hd, gap)| (h - PI / n as f64).abs() < 1e-9 && (hd - PI / n as f64).abs() < 1e-9
        && (gap - h).abs() < 1e-9));
    assert!((g36 - (diam(&c6) - diam(&c3)) / 2.0).abs() < 1e-12 && g36 < PI / 3.0 - 0.1);
    assert!(same && mx == (2.0 * PI / 0.5) as usize && (g34 - 0.5).abs() < 1e-12);
    println!("ALL CHECKS PASS");
}

// Length and geodesic spaces: measure paths from a distance, and see when a shortest path exists.
use std::f64::consts::PI;

type Pt = (f64, f64);

fn d1(p: Pt, q: Pt) -> f64 { (p.0 - q.0).abs() + (p.1 - q.1).abs() } // taxicab distance
fn d2(p: Pt, q: Pt) -> f64 { ((p.0 - q.0) * (p.0 - q.0) + (p.1 - q.1) * (p.1 - q.1)).sqrt() } // straight line

// One partition sum: add the distances between consecutive points.
fn chain(pts: &[Pt], d: fn(Pt, Pt) -> f64) -> f64 {
    let mut s = 0.0;
    for i in 0..pts.len() - 1 { s += d(pts[i], pts[i + 1]); }
    s
}

fn binom(n: u64, k: u64) -> u64 { // n choose k from factorials written out
    let mut f = vec![1u64];
    for i in 1..=n { let last = f[f.len() - 1]; f.push(last * i); }
    f[n as usize] / (f[k as usize] * f[(n - k) as usize])
}

fn pascal(m: usize, n: usize) -> u64 { // each corner is the sum of its west and south neighbours
    let mut row = vec![1u64; m + 1];
    for _ in 0..n { for i in 1..=m { row[i] += row[i - 1]; } }
    row[m]
}

fn dijkstra(nn: usize, adj: &Vec<Vec<(usize, f64)>>, s: usize) -> Vec<f64> {
    let (mut dist, mut done) = (vec![f64::INFINITY; nn], vec![false; nn]);
    dist[s] = 0.0;
    for _ in 0..nn {
        let mut u = usize::MAX;
        for i in 0..nn { if !done[i] && (u == usize::MAX || dist[i] < dist[u]) { u = i; } }
        done[u] = true;
        for &(v, w) in &adj[u] { dist[v] = dist[v].min(dist[u] + w); }
    }
    dist
}

fn main() {
    let (a, b, r13): (Pt, Pt, f64) = ((0.0, 0.0), (3.0, 2.0), 13f64.sqrt());
    println!("taxicab plane, (0, 0) to (3, 2): d1 = {:.6} blocks, straight line {:.6}", d1(a, b), d2(a, b));
    let mut routes: Vec<Vec<Pt>> = vec![];
    for code in 0..32u32 { // every string of 5 steps; bit 1 = one block east, bit 0 = one block north
        let steps: Vec<u32> = (0..5).map(|i| (code >> i) & 1).collect();
        if steps.iter().sum::<u32>() == 3 {
            let mut pts: Vec<Pt> = vec![(0.0, 0.0)];
            for &s in &steps {
                let (x, y) = pts[pts.len() - 1];
                pts.push(if s == 1 { (x + 1.0, y) } else { (x, y + 1.0) });
            }
            routes.push(pts);
        }
    }
    let lens: Vec<f64> = routes.iter().map(|r| chain(r, d1)).collect();
    let (lmin, lmax) = (lens.iter().cloned().fold(f64::INFINITY, f64::min), lens.iter().cloned().fold(0.0, f64::max));
    println!("grid routes: listed {}, C(5,2) {}, Pascal table {}; d1 lengths min {:.6} max {:.6}",
             routes.len(), binom(5, 2), pascal(3, 2), lmin, lmax);
    assert!(routes.len() as u64 == binom(5, 2) && binom(5, 2) == pascal(3, 2) && pascal(3, 2) == 10);
    assert!(lens.iter().all(|l| (l - d1(a, b)).abs() < 1e-12));
    for g in 1..=3usize { // grid of spacing 1/g block: more and more shortest routes
        let g6 = g as u64;
        println!("  spacing 1/{} block: Pascal table {}, C({},{}) {}", g, pascal(3 * g, 2 * g), 5 * g, 2 * g, binom(5 * g6, 2 * g6));
        assert_eq!(pascal(3 * g, 2 * g), binom(5 * g6, 2 * g6));
    }
    for x in [0.5, 1.5, 2.5] {
        let m = (x, 2.5 - x);
        println!("  midpoint ({:.1}, {:.1}): d1 to start {:.6}, to end {:.6}", m.0, m.1, d1(a, m), d1(m, b));
        assert!((d1(a, m) - 2.5).abs() < 1e-12);
        assert!((d1(m, b) - 2.5).abs() < 1e-12);
    }
    for n in [1usize, 10, 100] { // the straight diagonal, measured with each metric
        let pts: Vec<Pt> = (0..=n).map(|i| (3.0 * i as f64 / n as f64, 2.0 * i as f64 / n as f64)).collect();
        println!("  diagonal in {:3} equal pieces: d1 length {:.6}, straight-line length {:.6}", n, chain(&pts, d1), chain(&pts, d2));
        assert!((chain(&pts, d1) - 5.0).abs() < 1e-9);
        assert!((chain(&pts, d2) - r13).abs() < 1e-9);
    }
    println!("staircases of k steps, straight-line metric: length, largest gap to the diagonal (measured, 6/(k sqrt 13))");
    for k in [1usize, 10, 100] {
        let kf = k as f64;
        let mut pts: Vec<Pt> = vec![(0.0, 0.0)];
        for i in 0..k {
            let fi = i as f64;
            pts.push((3.0 * (fi + 1.0) / kf, 2.0 * fi / kf));
            pts.push((3.0 * (fi + 1.0) / kf, 2.0 * (fi + 1.0) / kf));
        }
        let gap = pts.iter().map(|&(x, y)| (2.0 * x - 3.0 * y).abs() / r13).fold(0.0, f64::max);
        println!("  k {:3}: length {:.6}, gap {:.6}, {:.6}", k, chain(&pts, d2), gap, 6.0 / (kf * r13));
        assert!((chain(&pts, d2) - 5.0).abs() < 1e-9);
        assert!((gap - 6.0 / (kf * r13)).abs() < 1e-12);
    }
    println!("  limit path, the diagonal: length {:.6}, below the staircases' 5.000000", r13);
    println!("circle with the chord metric, (1, 0) to (-1, 0): chord 2.000000; upper half cut into n pieces");
    let (mut prev, mut last_n) = (0.0, 0usize);
    for n in [1usize, 2, 4, 16, 256] {
        let nf = n as f64;
        let pts: Vec<Pt> = (0..=n).map(|i| ((PI * i as f64 / nf).cos(), (PI * i as f64 / nf).sin())).collect();
        let (s, cf) = (chain(&pts, d2), 2.0 * nf * (PI / (2.0 * nf)).sin());
        println!("  n {:3}: sum of chords {:.6}, 2n sin(pi/2n) {:.6}", n, s, cf);
        assert!((s - cf).abs() < 1e-12);
        assert!(s > prev);
        prev = s;
        last_n = n;
    }
    println!("  limit pi = {:.6}; gap at n = {}: {:.6}", PI, last_n, PI - prev);
    assert!(PI - prev > 0.0 && PI - prev < 1e-4);
    let (mut bv, mut bj) = (f64::INFINITY, 0usize);
    for j in 0..=1800usize {
        let t = (j as f64 / 10.0) * (PI / 180.0);
        let p = (t.cos(), t.sin());
        let v = d2(p, (1.0, 0.0)).max(d2(p, (-1.0, 0.0)));
        if v < bv { bv = v; bj = j; }
    }
    println!("  best midpoint on the circle: at {:.1} deg, worst distance {:.6}; a midpoint needs 1.000000", bj as f64 / 10.0, bv);
    assert!((bv - 2f64.sqrt()).abs() < 1e-12);
    let (p, q): (Pt, Pt) = ((-1.0, 0.0), (1.0, 0.0));
    println!("plane without the origin, (-1, 0) to (1, 0): d2 = {:.6}; detour through (0, h)", d2(p, q));
    for h in [0.1, 0.01, 0.001] {
        let l = chain(&[p, (0.0, h), q], d2);
        let ex = 2.0 * h * h / ((1.0 + h * h).sqrt() + 1.0);
        println!("  h {:.3}: length {:.6}, extra {:.6}, 2h^2/(sqrt(1+h^2)+1) {:.6}, largest gap to the segment {:.3}", h, l, l - 2.0, ex, h);
        assert!(((l - 2.0) - ex).abs() < 1e-12);
        assert!(l > d2(p, q));
    }
    println!("two points p, q joined by edges of lengths 1 + 1/n; x_n is the point 1/2 from p on edge n");
    let mut adj: Vec<Vec<(usize, f64)>> = vec![];
    let mut nn = 0;
    for big_n in [10usize, 100, 1000] {
        nn = big_n + 2;
        adj = vec![vec![]; nn]; // node 0 = p, node 1 = q, node n + 1 = x_n
        for n in 1..=big_n {
            let w = 0.5 + 1.0 / n as f64;
            adj[0].push((n + 1, 0.5)); adj[n + 1].push((0, 0.5));
            adj[1].push((n + 1, w)); adj[n + 1].push((1, w));
        }
        let dist = dijkstra(nn, &adj, 0);
        let f = 1.0 + 1.0 / big_n as f64;
        println!("  first {:4} edges: d(p, q) by Dijkstra {:.6}, 1 + 1/N {:.6}", big_n, dist[1], f);
        assert!((dist[1] - f).abs() < 1e-12);
    }
    let dx = dijkstra(nn, &adj, 2);
    let row: Vec<String> = (2..7).map(|m| format!("{:.6}", dx[m + 1])).collect();
    println!("  d(x_1, x_m), m = 2..6: {}; formula min(1, 2 + 1/m) = 1", row.join(" "));
    assert!((2..7).all(|m| (dx[m + 1] - 1.0f64.min(2.0 + 1.0 / m as f64)).abs() < 1e-12));
    let tops: Vec<String> = [0.5, 0.25, 0.1].iter().map(|h| format!("{:.1}", 200.0 - 120.0 * h)).collect();
    println!("figure, grid (0,0) at (40, 230), 80 px a block, (3,2) at (280, 70); (-1,0) at (340, 200), hole (460, 200), (1,0) at (580, 200); detour tops y {}", tops.join(" "));
    println!("ALL CHECKS PASS");
}

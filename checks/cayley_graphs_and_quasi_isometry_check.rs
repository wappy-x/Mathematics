// Cayley graphs and quasi-isometry -- the same check as the Python, in Rust.  No
// crates.  Part 1 measures words in Z^2 for two generating sets, by search in
// the Cayley graph and by closed form.  Part 2 runs the Svarc-Milnor recipe for
// Z sliding along the line.  Part 3 builds the genus-2 surface group from the
// regular octagon in the hyperbolic plane and compares word length with distance.
use std::collections::{HashMap, HashSet};
use std::f64::consts::PI;
type M3 = [[f64; 3]; 3];

fn acosh(x: f64) -> f64 { (x + (x * x - 1.0).sqrt()).ln() }
fn atanh(x: f64) -> f64 { 0.5 * ((1.0 + x) / (1.0 - x)).ln() }
fn cosh(x: f64) -> f64 { 0.5 * (x.exp() + (-x).exp()) }
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }

fn lengths(steps: &[Vec<i64>], radius: i64) -> HashMap<Vec<i64>, i64> { // breadth-first search
    let mut dist = HashMap::new();
    dist.insert(vec![0; steps[0].len()], 0);
    let mut front: Vec<Vec<i64>> = dist.keys().cloned().collect();
    for n in 1..=radius {
        let mut new = Vec::new();
        for v in &front {
            for s in steps {
                let w: Vec<i64> = v.iter().zip(s).map(|(a, b)| a + b).collect();
                if !dist.contains_key(&w) { dist.insert(w.clone(), n); new.push(w); }
            }
        }
        front = new;
    }
    dist
}

fn walk(word: &[(i64, i64)]) -> String {     // the vertices a word visits from (0, 0)
    let mut p = (0, 0);
    let mut out = vec!["(0,0)".to_string()];
    for &(a, b) in word { p = (p.0 + a, p.1 + b); out.push(format!("({},{})", p.0, p.1)); }
    out.join(" ")
}

fn mul(a: &M3, v: &[f64; 3]) -> [f64; 3] {
    [0, 1, 2].map(|i| a[i][0] * v[0] + a[i][1] * v[1] + a[i][2] * v[2])
}

fn main() {
    // ---- Part 1: Z^2 with S1 = (1,0), (0,1) and S2 = (1,0), (1,1) ----
    let (s1, s2) = ([(1i64, 0i64), (0, 1)], [(1i64, 0i64), (1, 1)]);
    let pm = |s: &[(i64, i64)]| -> Vec<Vec<i64>> {
        let mut v: Vec<Vec<i64>> = s.iter().map(|&(a, b)| vec![a, b]).collect();
        v.extend(s.iter().map(|&(a, b)| vec![-a, -b]));
        v
    };
    let (d1, d2) = (lengths(&pm(&s1), 30), lengths(&pm(&s2), 30));
    let l1 = |p: (i64, i64)| d1[&vec![p.0, p.1]];
    let l2 = |p: (i64, i64)| d2[&vec![p.0, p.1]];
    let cx = s2[1].0;
    let bx: Vec<(i64, i64)> = (-6..7).flat_map(|x| (-6..7).map(move |y| (x, y))).collect();
    let nz: Vec<(i64, i64)> = bx.iter().cloned().filter(|&b| b != (0, 0)).collect();
    let f1 = |(x, y): (i64, i64)| x.abs() + y.abs();
    let f2 = |(x, y): (i64, i64)| (x - cx * y).abs() + y.abs();
    let k12 = s2.iter().map(|&s| l1(s)).max().unwrap();
    let k21 = s1.iter().map(|&s| l2(s)).max().unwrap();
    let r12 = nz.iter().map(|&b| l1(b) as f64 / l2(b) as f64).fold(0.0, f64::max);
    let r21 = nz.iter().map(|&b| l2(b) as f64 / l1(b) as f64).fold(0.0, f64::max);
    let (x, y) = (3i64, 2i64);
    let (ok1, ok2) = (bx.iter().all(|&b| l1(b) == f1(b)), bx.iter().all(|&b| l2(b) == f2(b)));
    println!("Z2: (3, 2) has word length {} for S1 and {} for S2 (closed forms {} and {})", l1((x, y)), l2((x, y)), f1((x, y)), f2((x, y)));
    println!("Z2: search equals closed form on all {} elements with |x|, |y| <= 6: S1 {}, S2 {}", bx.len(), yn(ok1), yn(ok2));
    println!("Z2: longest S2 generator in S1 letters {}; longest S1 generator in S2 letters {}", k12, k21);
    println!("Z2: largest |g|_S1 / |g|_S2 = {:.1}, at (1, 1): {} / {}; largest |g|_S2 / |g|_S1 = {:.1}, at (0, 1): {} / {}",
             r12, l1((1, 1)), l2((1, 1)), r21, l2((0, 1)), l1((0, 1)));
    let mut w1 = vec![s1[0]; x as usize]; w1.extend(vec![s1[1]; y as usize]);
    let mut w2 = vec![s2[0]; (x - cx * y) as usize]; w2.extend(vec![s2[1]; y as usize]);
    println!("figure, S1 path {}; S2 path {}", walk(&w1), walk(&w2));

    // ---- Part 2: Z acting on the line by translation; the Svarc-Milnor recipe ----
    let dd = 0.5;                            // balls of radius D round the integers cover R
    let s: Vec<i64> = (-5..6i64).filter(|&n| n != 0 && (n.abs() as f64) <= 2.0 * dd + 1.0).collect();
    let mu = *s.iter().max().unwrap();
    let dz = lengths(&s.iter().map(|&n| vec![n]).collect::<Vec<_>>(), 40);
    let lz = |n: i64| dz[&vec![n]];
    let ok = (-50..51).all(|n: i64| lz(n) == (n.abs() + 1) / 2);
    let sm = (-50..51).all(|n: i64| lz(n) <= n.abs() + 1 && n.abs() <= mu * lz(n));
    println!("Z on R: D = {}; S = {{s : |s| <= 2D + 1, s != 0}} = {:?}; mu = {}", dd, s, mu);
    println!("Z on R: search gives ceil(|n|/2) for |n| <= 50: {}; |7|_S = {}", yn(ok), lz(7));
    println!("Z on R: |n|_S <= |n| + 1 and |n| <= {} |n|_S for all |n| <= 50: {}", mu, yn(sm));

    // ---- Part 3: the regular octagon with 45-degree corners, on the hyperboloid ----
    let r = acosh(1.0 + 2f64.sqrt());        // inradius: centre to the middle of a side
    let big_r1 = acosh(1.0 / (PI / 8.0).tan().powi(2));             // circumradius, road one
    let big_r2 = atanh(r.tanh() / (PI / 8.0).cos());                // circumradius, road two
    let simpson = |n: usize| -> f64 {        // area as 8 wedges in polar coordinates
        let (a, h, t) = (-PI / 8.0, PI / 4.0 / n as f64, r.tanh());
        let f = |p: f64| 1.0 / (1.0 - (t / p.cos()).powi(2)).sqrt() - 1.0;
        let mut s = f(a) + f(-a);
        for i in 1..n { s += (if i % 2 == 1 { 4.0 } else { 2.0 }) * f(a + i as f64 * h); }
        8.0 * s * h / 3.0
    };
    let gb = 6.0 * PI - 8.0 * PI / 4.0;      // Gauss-Bonnet: (8 - 2) pi minus the corners
    println!("octagon: inradius {:.12}; circumradius {:.12} and {:.12}", r, big_r1, big_r2);
    println!("octagon: area by Gauss-Bonnet {:.12} = -2 pi chi with chi = 1 - 4 + 1 = {}", gb, 1 - 4 + 1);
    println!("octagon: area by Simpson, 32 steps {:.12}, 256 steps {:.12}", simpson(32), simpson(256));

    let lf = [1.0, 1.0, -1.0];               // the Lorentz form x^2 + y^2 - z^2
    let side_mirror = |k: f64| -> M3 {       // reflection in the geodesic through side k
        let th = PI * k / 4.0;
        let m = [cosh(r) * th.cos(), cosh(r) * th.sin(), (cosh(r).powi(2) - 1.0).sqrt()];
        [0, 1, 2].map(|i| [0, 1, 2].map(|j| (if i == j { 1.0 } else { 0.0 }) - 2.0 * m[i] * lf[j] * m[j]))
    };
    let centre_mirror = |k: f64| -> M3 {     // reflection in the line through x0 and side k's middle
        let (c, s) = ((PI * k / 2.0).cos(), (PI * k / 2.0).sin());
        [[c, s, 0.0], [s, -c, 0.0], [0.0, 0.0, 1.0]]
    };
    let mut gens: Vec<M3> = Vec::new();
    for j in [0.0, 1.0, 4.0, 5.0] {          // side j is glued to side j + 2
        let (a, b) = (side_mirror(j + 2.0), centre_mirror(j + 1.0));
        let g: M3 = [0, 1, 2].map(|i| [0, 1, 2].map(|l| a[i][0] * b[0][l] + a[i][1] * b[1][l] + a[i][2] * b[2][l]));
        gens.push(g);
        gens.push([0, 1, 2].map(|i| [0, 1, 2].map(|l| g[l][i] * lf[i] * lf[l])));
    }
    let x0 = [0.0, 0.0, 1.0];
    let moves: Vec<f64> = gens.iter().map(|g| acosh(mul(g, &x0)[2])).collect();
    let (mvlo, mvhi) = (moves.iter().cloned().fold(f64::MAX, f64::min), moves.iter().cloned().fold(0.0, f64::max));
    println!("octagon: each of the 8 side pairings moves x0 by {:.12} to {:.12}; 2 r = {:.12}", mvlo, mvhi, 2.0 * r);
    let key = |v: &[f64; 3]| -> [i64; 3] { [0, 1, 2].map(|i| (v[i] * 1e4 + 0.5).floor() as i64) };
    let mut seen: HashSet<[i64; 3]> = HashSet::from([key(&x0)]);
    let mut front = vec![x0];
    let mut rows: Vec<(usize, usize, f64, f64, usize)> = Vec::new();
    for n in 1..6 {                          // spheres in the Cayley graph, found as orbit points
        let mut new = Vec::new();
        for v in &front {
            for g in &gens {
                let w = mul(g, v);
                if seen.insert(key(&w)) { new.push(w); }
            }
        }
        let ds: Vec<f64> = new.iter().map(|w| acosh(w[2])).collect();
        let (lo, hi) = (ds.iter().cloned().fold(f64::MAX, f64::min), ds.iter().cloned().fold(0.0, f64::max));
        rows.push((n, new.len(), lo, hi, ds.iter().filter(|&&d| d <= 2.0 * big_r1 + 1.0).count()));
        front = new;
    }
    println!("genus 2: covering radius D = {:.6}; Svarc-Milnor set S: d(x0, g x0) <= 2D + 1 = {:.6}", big_r1, 2.0 * big_r1 + 1.0);
    for &(n, c, lo, hi, s) in &rows {
        println!("genus 2: word length {}: {:5} elements, distance {:.6} to {:.6}, ratio {:.4} to {:.4}, in S {}",
                 n, c, lo, hi, lo / n as f64, hi / n as f64, s);
    }
    println!("genus 2: free group on 4 letters has {} words of length 4; the octagon's one rule merges 8 pairs", 8 * 7i64.pow(3));

    // ---- What breaks ----
    let big = lengths(&(-1000..1001i64).filter(|&s| s != 0).map(|s| vec![s]).collect::<Vec<_>>(), 1);
    let (rt2, n70) = (2f64.sqrt(), 70i64);
    let m70 = -((n70 as f64 * rt2 + 0.5).floor() as i64);
    let off = |n: i64| (-((n as f64 * rt2 + 0.5).floor()) + n as f64 * rt2).abs();
    let best = (1..101i64).fold(1, |b, n| if off(n) < off(b) { n } else { b });
    let gap = (-200..201).map(|n: i64| (n as f64).hypot(100.0)).fold(f64::MAX, f64::min);
    println!("break 1, every integer a generator: |1000| = {}, so the graph has diameter 1", big[&vec![1000]]);
    println!("break 2, Z2 on R by x + m + n sqrt 2 (not proper): g = ({}, {}) has word length {} but moves 0 by {:.6}; best n <= 100 is {}",
             m70, n70, m70.abs() + n70, (m70 as f64 + n70 as f64 * rt2).abs(), best);
    println!("break 3, Z on R2 by horizontal shifts (not cocompact): (0, 100) lies {:.1} from the orbit", gap);
    println!("break 4, rounding R to Z with no additive constant: 0.499 and 0.501 go to {} and {}, stretch {:.1}",
             (0.499f64 + 0.5).floor() as i64, (0.501f64 + 0.5).floor() as i64, 1.0 / (0.501 - 0.499));

    assert!(ok1 && ok2);
    assert!(bx.iter().all(|&b| l1(b) <= k12 * l2(b) && l2(b) <= k21 * l1(b)) && r12 == k12 as f64 && r21 == k21 as f64);
    assert!(ok && sm && lz(7) == 4);
    assert!((big_r1 - big_r2).abs() < 1e-9 && (simpson(256) - gb).abs() < 1e-5 && 1e-5 < (simpson(32) - gb).abs());
    assert!(moves.iter().all(|m| (m - 2.0 * r).abs() < 1e-9));
    assert!(rows[..4].iter().map(|t| t.1 as i64).collect::<Vec<_>>() == vec![8, 56, 392, 8 * 7i64.pow(3) - 8]);
    assert!(rows.iter().all(|&(n, _, lo, hi, _)| hi <= n as f64 * 2.0 * r + 1e-9 && n as f64 <= 4.0 * (lo + 1.0)));
    assert!(best == n70);
    println!("ALL CHECKS PASS");
}

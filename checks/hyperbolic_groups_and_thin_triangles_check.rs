// Hyperbolic groups and thin triangles -- the check behind the card. Rust std only.
// Slimness of a triangle = the largest distance from a point on one side to the other two sides.
use std::collections::{HashMap, HashSet};
use std::f64::consts::PI;
struct Rng(u64);
impl Rng {
    fn next(&mut self) -> u64 { // SplitMix64, written out so Python matches
        self.0 = self.0.wrapping_add(0x9E3779B97F4A7C15); let z = (self.0 ^ (self.0 >> 30)).wrapping_mul(0xBF58476D1CE4E5B9);
        let z = (z ^ (z >> 27)).wrapping_mul(0x94D049BB133111EB); z ^ (z >> 31)
    }
    fn unif(&mut self) -> f64 { (self.next() >> 11) as f64 / 9007199254740992.0 }
    fn word(&mut self, n: usize, abc: &[u8]) -> Vec<u8> {
        let mut w: Vec<u8> = Vec::new(); while w.len() < n { let ch = abc[(self.next() % abc.len() as u64) as usize]; if w.last() != Some(&(ch ^ 32)) { w.push(ch); } } w
    }
}
fn inv(w: &[u8]) -> Vec<u8> { w.iter().rev().map(|c| c ^ 32).collect() } // capital = inverse letter
fn red(w: &[u8]) -> Vec<u8> { // free reduction: cancel x X and X x
    let mut out: Vec<u8> = Vec::new(); for &ch in w { if out.last() == Some(&(ch ^ 32)) { out.pop(); } else { out.push(ch); } } out
}
fn cat(parts: &[&[u8]]) -> Vec<u8> { parts.concat() }
fn slim<T>(sides: &[Vec<T>; 3], dist: &dyn Fn(&T, &T) -> i64) -> i64 {
    (0..3).flat_map(|i| sides[i].iter().map(move |p| (i, p)))
        .map(|(i, p)| (0..3).filter(|&j| j != i).flat_map(|j| sides[j].iter()).map(|q| dist(p, q)).min().unwrap()).max().unwrap()
}
type P = (i64, i64);
fn grid_sides(n: i64) -> [Vec<P>; 3] {
    let stair: Vec<P> = (0..n).flat_map(|j| [(n - j, j), (n - j, j + 1)]).chain([(0, n)]).collect(); [(0..=n).map(|k| (k, 0)).collect(), stair, (0..=n).map(|k| (0, k)).collect()]
}
fn l1(p: &P, q: &P) -> i64 { (p.0 - q.0).abs() + (p.1 - q.1).abs() }
fn bfs_slim(n: i64) -> i64 { // graph distance in the grid, box [-n, 2n]^2
    let (sides, mut best) = (grid_sides(n), 0);
    for i in 0..3 {
        let mut d: HashMap<P, i64> = (0..3).filter(|&j| j != i).flat_map(|j| sides[j].iter().map(|p| (*p, 0))).collect();
        let mut frontier: Vec<P> = d.keys().cloned().collect();
        while !frontier.is_empty() {
            let mut nxt = Vec::new();
            for &(x, y) in &frontier { for q in [(x + 1, y), (x - 1, y), (x, y + 1), (x, y - 1)] {
                if !d.contains_key(&q) && -n <= q.0 && q.0 <= 2 * n && -n <= q.1 && q.1 <= 2 * n { let v = d[&(x, y)] + 1; d.insert(q, v); nxt.push(q); }
            } }
            frontier = nxt;
        }
        for p in &sides[i] { best = best.max(d[p]); }
    }
    best
}
fn tern(f: &dyn Fn(f64) -> f64, mut lo: f64, mut hi: f64, n: usize) -> f64 { // ternary search: a one-dip function's minimum
    for _ in 0..n { let (m1, m2) = (lo + (hi - lo) / 3.0, hi - (hi - lo) / 3.0); if f(m1) < f(m2) { hi = m2; } else { lo = m1; } } (lo + hi) / 2.0
}
fn hp(x: f64, y: f64, a: f64, b: f64) -> f64 { (1.0 + ((x - a).powi(2) + (y - b).powi(2)) / (2.0 * y * b)).acosh() }
fn to_line(x: f64, y: f64, a: f64) -> (f64, f64) { let u = tern(&|u: f64| hp(x, y, a, u.exp()), -30.0, 30.0, 100); (hp(x, y, a, u.exp()), u.exp()) }
type H = [f64; 3]; // a point on the hyperboloid t^2 - x^2 - y^2 = 1
fn hd(p: &H, q: &H) -> f64 { (p[0] * q[0] - p[1] * q[1] - p[2] * q[2]).max(1.0).acosh() }
fn geo(p: &H, q: &H, t: f64) -> H {
    let d = hd(p, q); let (a, b) = (((1.0 - t) * d).sinh() / d.sinh(), (t * d).sinh() / d.sinh()); [a * p[0] + b * q[0], a * p[1] + b * q[1], a * p[2] + b * q[2]]
}
fn to_seg(x: &H, p: &H, q: &H) -> f64 { hd(x, &geo(p, q, tern(&|t: f64| hd(x, &geo(p, q, t)), 0.0, 1.0, 60))) }
fn hslim(p: &[H; 3], m: usize, sides: &[usize]) -> f64 {
    sides.iter().flat_map(|&i| (0..=m).map(move |k| (i, geo(&p[i], &p[(i + 1) % 3], k as f64 / m as f64))))
        .map(|(i, x)| to_seg(&x, &p[(i + 1) % 3], &p[(i + 2) % 3]).min(to_seg(&x, &p[(i + 2) % 3], &p[i]))).fold(f64::MIN, f64::max)
}
fn polar(r: f64, th: f64) -> H { [r.cosh(), r.sinh() * th.cos(), r.sinh() * th.sin()] }
fn peak(p: &[H; 3], i: usize) -> f64 { // along side i the distance to one other side rises from 0, to the other falls to 0: one peak
    let (a, b, c) = (&p[i], &p[(i + 1) % 3], &p[(i + 2) % 3]); let f = |t: f64| to_seg(&geo(a, b, t), c, a).min(to_seg(&geo(a, b, t), b, c));
    f(tern(&|t: f64| -f(t), 0.0, 1.0, 60)) }
fn table(r: &[u8]) -> HashMap<Vec<u8>, Vec<u8>> {
    let mut t = HashMap::new();
    for c0 in [r.to_vec(), inv(r)] { for i in 0..r.len() { let c = cat(&[&c0[i..], &c0[..i]]);
        for k in (r.len() / 2 + 1..=r.len()).rev() { t.insert(c[..k].to_vec(), inv(&c[k..])); } } }
    t
}
fn dehn(w0: &[u8], tab: &HashMap<Vec<u8>, Vec<u8>>, top: usize) -> (Vec<u8>, usize) {
    let (mut w, mut steps) = (w0.to_vec(), 0);
    'outer: loop {
        for i in 0..w.len() { for k in (top / 2 + 1..=top).rev() { if i + k <= w.len() { if let Some(rep) = tab.get(&w[i..i + k]) {
            w = red(&cat(&[&w[..i], rep, &w[i + k..]])); steps += 1; continue 'outer;
        } } } }
        return (w, steps);
    }
}
fn main() {
    let mut g = Rng(20261130);
    // 1. A tree: the Cayley graph of the free group on a, b.
    let tside = |u: &[u8], v: &[u8]| -> Vec<Vec<u8>> { let s = red(&cat(&[&inv(u), v])); (0..=s.len()).map(|k| red(&cat(&[u, &s[..k]]))).collect() };
    let tdist = |x: &Vec<u8>, y: &Vec<u8>| red(&cat(&[&inv(x), y])).len() as i64;
    let mut tree = 0;
    for _ in 0..60 { let ws: Vec<Vec<u8>> = (0..3).map(|_| { let n = (g.next() % 13) as usize; g.word(n, b"aAbB") }).collect();
        tree = tree.max(slim(&[tside(&ws[0], &ws[1]), tside(&ws[1], &ws[2]), tside(&ws[2], &ws[0])], &tdist)); }
    println!("tree (free group on a, b): 60 random triangles, largest slimness {}", tree);
    assert!(tree == 0);
    // 2. The grid Z^2: road 1 by L1 distance, road 2 by BFS.
    for n in [2i64, 4, 8, 16, 32] {
        let (s, b) = (slim(&grid_sides(n), &l1), bfs_slim(n));
        println!("grid n = {:2}: slimness {:2} (L1), {:2} (BFS), n/2 = {}", n, s, b, n / 2);
        assert!(s == n / 2 && n / 2 == b);
    }
    let mut qp: Vec<P> = vec![(0, 0)];
    for ch in "ur".repeat(8).chars().chain("rd".repeat(8).chars()) { let (x, y) = *qp.last().unwrap(); qp.push((x + (ch == 'r') as i64, y + (ch == 'u') as i64 - (ch == 'd') as i64)); }
    for i in 0..33 { for j in i + 1..33 { assert!(2 * l1(&qp[i], &qp[j]) >= (j - i) as i64); } }
    println!("grid bent path (0,0)->(8,8)->(16,0): length {}, every stretch <= 2 x distance, strays {} from the geodesic",
             qp.len() - 1, qp.iter().map(|p| p.1).max().unwrap());
    let kn = |x: &(P, P, i64), y: &(P, P, i64)| -> i64 { if (x.0, x.1) == (y.0, y.1) { (x.2 - y.2).abs() } else { // every element a generator: one edge joins any two
        [(x.0, x.2), (x.1, 4 - x.2)].iter().flat_map(|&(e, dx)| [(y.0, y.2), (y.1, 4 - y.2)].map(|(f, dy)| dx + 4 * (e != f) as i64 + dy)).min().unwrap() } };
    let side = |p: P, q: P| -> Vec<(P, P, i64)> { (0..5).map(|k| (p, q, k)).collect() }; let every = slim(&[side((0, 0), (8, 0)), side((8, 0), (0, 8)), side((0, 8), (0, 0))], &kn) as f64 / 4.0;
    println!("wrong: grid with every element a generator, sides one edge long, points every quarter edge: slimness {}", every);
    // 3. The hyperbolic plane: the ideal triangle by closed form and search, then finite triangles.
    let lns = (1.0 + 2f64.sqrt()).ln();
    let ideal = (1..2000).map(|k| PI * k as f64 / 2000.0)
        .map(|t| to_line(t.cos(), t.sin(), 1.0).0.min(to_line(t.cos(), t.sin(), -1.0).0)).fold(f64::MIN, f64::max);
    let foot = to_line(0.0, 1.0, 1.0).1;
    println!("ideal triangle: arcsinh 1 = {:.6}, ln(1 + sqrt 2) = {:.6}, searched {:.6}", 1f64.asinh(), lns, ideal);
    println!("figure, half-plane: top point (0, 1), foot on Re z = 1 at (1, {:.6}), arc centre (1, 0); grid n = 8: far point (4, 4)", foot);
    assert!((ideal - lns).abs() < 1e-7 && (foot - 2f64.sqrt()).abs() < 1e-6);
    let mut last = 0.0;
    for l in [1.0f64, 2.0, 4.0, 8.0, 16.0] {
        let rho = ((l.cosh() - 1.0) / 1.5).sqrt().asinh();
        let s = hslim(&[0.0, 1.0, 2.0].map(|k: f64| polar(rho, 2.0 * PI * k / 3.0)), 400, &[0]);
        println!("equilateral side {:2}: slimness {:.6}", l as i64, s);
        assert!(last < s && s < lns); last = s;
    }
    let tris: Vec<[H; 3]> = (0..12).map(|_| { let mut tri = [[0.0; 3]; 3];
        for v in tri.iter_mut() { let r = 6.0 * g.unif(); let th = 2.0 * PI * g.unif(); *v = polar(r, th); } tri }).collect();
    let samp = |m: usize| tris.iter().map(|t| hslim(t, m, &[0, 1, 2])).fold(f64::MIN, f64::max); let (s200, s400) = (samp(200), samp(400));
    let worst = tris.iter().flat_map(|t| (0..3).map(move |i| peak(t, i))).fold(f64::MIN, f64::max);
    println!("12 random triangles, radius up to 6, largest slimness: {:.6} (200 steps a side), {:.6} (400 steps), {:.6} (each side's peak); half-disc area bound arccosh 2 = {:.6}", s200, s400, worst, 2f64.acosh());
    assert!(worst < lns && s400 <= worst + 1e-9); // the sharp bound holds; no sample beats the peak
    // 4. Dehn's algorithm: genus-2 surface group <a, b, c, d | abAB cdCD> against Z^2 = <a, b | abAB>.
    let (r, t2): (&[u8], _) = (b"abABcdCD", table(b"abABcdCD"));
    assert!(t2.len() == 64); // 16 cyclic words x 4 lengths: no long piece repeats
    let w0 = cat(&[b"a", r, b"A", b"c", r, b"C"]);
    let (left, steps) = dehn(&w0, &t2, 8);
    println!("worked word {}: length {}, Dehn steps {}, letters left {}", String::from_utf8_lossy(&w0), w0.len(), steps, left.len());
    assert!(steps == 2 && left.is_empty());
    let (mut mx_len, mut mx_ratio) = (0usize, 0.0f64);
    for _ in 0..300 {
        let mut w: Vec<u8> = Vec::new();
        for _ in 0..1 + g.next() % 6 {
            let n = (g.next() % 4) as usize; let gw = g.word(n, b"aAbBcCdD");
            let rel = if g.next() % 2 == 1 { r.to_vec() } else { inv(r) }; w = cat(&[&w, &gw, &rel, &inv(&gw)]);
        }
        let w = red(&w); let (left, steps) = dehn(&w, &t2, 8);
        assert!(left.is_empty() && 2 * steps <= w.len()); mx_len = mx_len.max(w.len());
        mx_ratio = mx_ratio.max(steps as f64 / w.len().max(1) as f64);
    }
    println!("300 random words equal to 1, longest {} letters: all reach the empty word; most steps per letter {:.4}", mx_len, mx_ratio);
    for nt in [&b"ab"[..], b"abAB", b"abABcd"] { assert!(!dehn(nt, &t2, 8).0.is_empty()); }
    let z2 = cat(&[&[b'a'; 8], &[b'b'; 8], &[b'A'; 8], &[b'B'; 8]]);
    let (left, steps) = dehn(&z2, &table(b"abAB"), 4);
    let mut pts: Vec<P> = vec![(0, 0)];
    for &ch in &z2 { let (x, y) = *pts.last().unwrap(); pts.push((x + (ch == b'a') as i64 - (ch == b'A') as i64, y + (ch == b'b') as i64 - (ch == b'B') as i64)); }
    let shoe = (0..z2.len()).map(|i| pts[i].0 * pts[i + 1].1 - pts[i + 1].0 * pts[i].1).sum::<i64>().abs() / 2;
    let cells = (-1..9i64).flat_map(|i| (-1..9i64).map(move |j| (i, j))).filter(|&(i, j)| (0..z2.len())
        .filter(|&k| pts[k].0 == pts[k + 1].0 && pts[k + 1].0 > i && pts[k].1.min(pts[k + 1].1) == j).count() % 2 == 1).count();
    println!("grid word a^8 b^8 A^8 B^8: Dehn stalls after {} steps at length {}; area {} (shoelace), {} (cell count)", steps, left.len(), shoe, cells);
    assert!(steps == 0 && shoe == 64 && cells == 64);
    // 5. The house example: a -> [[1,2],[0,1]] and b -> [[1,0],[2,1]] in SL(2, Z) give a free group.
    type M = [i64; 4];
    let mat = |c: u8| -> M { match c { b'a' => [1, 2, 0, 1], b'A' => [1, -2, 0, 1], b'b' => [1, 0, 2, 1], _ => [1, 0, -2, 1] } };
    let mul = |p: M, q: M| -> M { [p[0] * q[0] + p[1] * q[2], p[0] * q[1] + p[1] * q[3], p[2] * q[0] + p[3] * q[2], p[2] * q[1] + p[3] * q[3]] };
    let mut level: Vec<(Vec<u8>, M)> = vec![(Vec::new(), [1, 0, 0, 1])];
    let mut seen: HashSet<M> = HashSet::from([[1, 0, 0, 1]]);
    for _ in 0..6 {
        level = level.iter().flat_map(|(w, m)| b"aAbB".iter().filter(move |&&ch| w.last() != Some(&(ch ^ 32)))
            .map(move |&ch| (cat(&[w, &[ch]]), mul(*m, mat(ch))))).collect();
        seen.extend(level.iter().map(|(_, m)| *m));
    }
    println!("SL(2, Z): reduced words in a, b of length <= 6: {} different matrices (free group count 1457)", seen.len());
    assert!(seen.len() == 1457 && !seen.contains(&[-1, 0, 0, -1]));
    println!("ALL CHECKS PASS");
}

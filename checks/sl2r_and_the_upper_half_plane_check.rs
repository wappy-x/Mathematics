// SL(2,R) and the hyperbolic plane -- the same check as the Python, in Rust.  No
// crates.  A table g = [[a, b], [c, d]] with ad - bc = 1 moves a point z = x + iy
// (y > 0) of the upper half-plane to (az + b)/(cz + d), written out in real
// arithmetic so Python and Rust agree.
type Mat = [[f64; 2]; 2];
type Pt = (f64, f64);

fn mul(p: &Mat, q: &Mat) -> Mat {
    let mut r = [[0.0; 2]; 2];
    for i in 0..2 { for j in 0..2 { r[i][j] = p[i][0] * q[0][j] + p[i][1] * q[1][j] } }
    r
}
fn tr(g: &Mat) -> f64 { g[0][0] + g[1][1] }
fn act(g: &Mat, z: Pt) -> Pt {
    let ([a, b], [c, d]) = (g[0], g[1]);
    let (x, y) = z;
    let den = (c * x + d) * (c * x + d) + (c * y) * (c * y);
    (((a * x + b) * (c * x + d) + a * c * y * y) / den, y / den)
}
fn ratio(z: Pt, w: Pt) -> f64 { ((z.0 - w.0) * (z.0 - w.0) + (z.1 - w.1) * (z.1 - w.1)) / (2.0 * z.1 * w.1) }
fn acosh(u: f64) -> f64 { (u + (u * u - 1.0).sqrt()).ln() }
fn dist(z: Pt, w: Pt) -> f64 { acosh(1.0 + ratio(z, w)) }   // half-plane distance: cosh d = 1 + ratio
fn deg(t: f64) -> f64 { t * 180.0 / std::f64::consts::PI }
fn rot(t: f64) -> Mat { [[t.cos(), -t.sin()], [t.sin(), t.cos()]] }
fn f6(x: f64) -> String { format!("{:.6}", x) }
fn pt(z: Pt) -> String { format!("{} + {}i", f6(z.0), f6(z.1)) }
fn mat(g: &Mat) -> String { format!("[[{:.0}, {:.0}], [{:.0}, {:.0}]]", g[0][0] + 0.0, g[0][1] + 0.0, g[1][0] + 0.0, g[1][1] + 0.0) }
fn kind(g: &Mat) -> &'static str {
    if tr(g).abs() < 2.0 - 1e-12 { "elliptic" } else if tr(g).abs() > 2.0 + 1e-12 { "hyperbolic" } else { "parabolic" }
}
fn kan(g: &Mat) -> (f64, f64, f64, Mat) {        // Gram-Schmidt on the columns: g = k(th) a n
    let th = g[1][0].atan2(g[0][0]);
    let k = rot(th);
    let r = mul(&[[k[0][0], k[1][0]], [k[0][1], k[1][1]]], g);   // k^T g is a triangle
    (th, r[0][0] * r[0][0], r[0][1] / r[0][0], r)
}
fn diag(y: f64) -> Mat { [[y.sqrt(), 0.0], [0.0, 1.0 / y.sqrt()]] }
struct SplitMix(u64);
impl SplitMix {                                  // SplitMix64, written out; uniform in [0, 1)
    fn rand(&mut self) -> f64 {
        self.0 = self.0.wrapping_add(0x9E3779B97F4A7C15);
        let mut z = (self.0 ^ (self.0 >> 30)).wrapping_mul(0xBF58476D1CE4E5B9);
        z = (z ^ (z >> 27)).wrapping_mul(0x94D049BB133111EB);
        ((z ^ (z >> 31)) >> 11) as f64 / 2f64.powi(53)
    }
    fn sl2(&mut self) -> Mat {
        let a = 0.5 + 1.5 * self.rand();
        let b = 4.0 * self.rand() - 2.0;
        let c = 4.0 * self.rand() - 2.0;
        [[a, b], [c, (1.0 + b * c) / a]]
    }
}

fn main() {
    let mut rng = SplitMix(2026);
    let (g, i0): (Mat, Pt) = ([[2.0, 1.0], [1.0, 1.0]], (0.0, 1.0));
    println!("part 1: the house example g = {} acting on the upper half-plane", mat(&g));
    let ([a, b], [c, d]) = (g[0], g[1]);
    let (t, gi): (f64, Mat) = (tr(&g), [[d, -b], [-c, a]]);
    println!("trace {:.0}, det {:.0}, trace^2 - 4 = {:.0}: g is {}", t, a * d - b * c, t * t - 4.0, kind(&g));
    let s5 = (t * t - 4.0).sqrt();               // fixed points solve c z^2 + (d - a) z - b = 0
    let (zp, zm) = (((a - d) + s5) / (2.0 * c), ((a - d) - s5) / (2.0 * c));
    let (mut fw, mut bw) = (i0, i0);
    for _ in 0..40 { fw = act(&g, fw); bw = act(&gi, bw) }
    println!("fixed points from the quadratic: {} and {}", f6(zp), f6(zm));
    println!("road two, 40 steps from i: g lands at {}, g^-1 at {}", pt(fw), pt(bw));
    let orbit = [act(&gi, i0), i0, act(&g, i0), act(&g, act(&g, i0))];
    println!("orbit of i, n = -1, 0, 1, 2: {}", orbit.iter().map(|&z| pt(z)).collect::<Vec<_>>().join("; "));
    let radii: Vec<String> = orbit.iter().map(|z| f6(((z.0 - 0.5) * (z.0 - 0.5) + z.1 * z.1).sqrt())).collect();
    println!("axis: half-circle with centre {}, radius {}; orbit points from the centre: {}", f6((zp + zm) / 2.0), f6((zp - zm) / 2.0), radii.join(", "));
    let steps: Vec<f64> = (0..3).map(|n| dist(orbit[n], orbit[n + 1])).collect();
    println!("each step along the orbit, by the half-plane distance: {}", steps.iter().map(|&s| f6(s)).collect::<Vec<_>>().join(", "));
    let (lam, ell, mult) = ((t + s5) / 2.0, 2.0 * acosh(t / 2.0), 1.0 / ((c * zp + d) * (c * zp + d)));
    println!("translation length: 2 arccosh({:.0}/2) = {}; 2 ln(eigenvalue {}) = {}", t, f6(ell), f6(lam), f6(2.0 * lam.ln()));
    println!("cosh d(i, g i) = {}, d = {}; at z+ g stretches by g'(z+) = {}, -ln of it = {}", f6(1.0 + ratio(i0, orbit[2])), f6(steps[1]), f6(mult), f6(-mult.ln()));
    let (mut best, mut arg) = (9e9f64, i0);
    for i in 0..301 {                            // road three: smallest move over a grid of points
        for j in 1..201 {
            let z = (-1.0 + i as f64 / 100.0, j as f64 / 100.0);
            let r = ratio(z, act(&g, z));
            if r < best { best = r; arg = z }
        }
    }
    println!("grid of 60200 points: smallest d(z, g z) = {} at z = {}, {} from the axis centre", f6(acosh(1.0 + best)), pt(arg), f6(((arg.0 - 0.5) * (arg.0 - 0.5) + arg.1 * arg.1).sqrt()));
    let mut iso = 0;
    for _ in 0..1000 {                           // every table in SL(2,R) keeps the distance
        let h = rng.sl2();
        let z = (4.0 * rng.rand() - 2.0, 0.1 + 3.0 * rng.rand());
        let w = (4.0 * rng.rand() - 2.0, 0.1 + 3.0 * rng.rand());
        if (dist(act(&h, z), act(&h, w)) - dist(z, w)).abs() < 1e-12 { iso += 1 }
    }
    println!("1000 random tables h and point pairs z, w: d(hz, hw) = d(z, w) to 1e-12 in {} of 1000", iso);
    println!("part 2: the three kinds, sorted by |trace|");
    let (s, e, p): (Mat, Mat, Mat) = ([[0.0, -1.0], [1.0, 0.0]], [[1.0, -1.0], [1.0, 0.0]], [[1.0, 1.0], [0.0, 1.0]]);
    for (name, h) in [("s", s), ("e", e), ("p", p), ("g", g)] {
        println!("{} = {}: trace {:.0}, trace^2 - 4 = {:.0}, {}", name, mat(&h), tr(&h), tr(&h) * tr(&h) - 4.0, kind(&h));
    }
    let mut angles = vec![];
    for (name, h) in [("s", s), ("e", e)] {
        let ([a2, _], [c2, d2]) = (h[0], h[1]);
        let z0 = ((a2 - d2) / (2.0 * c2), (4.0 - tr(&h) * tr(&h)).sqrt() / (2.0 * c2.abs()));
        let ang = (deg(2.0 * (tr(&h).abs() / 2.0).acos()), deg(-2.0 * (c2 * z0.1).atan2(c2 * z0.0 + d2)));
        angles.push(ang);
        println!("{}: fixed point {}, moved by {}; turn 2 arccos(|trace|/2) = {} degrees, derivative angle {}", name, pt(z0), f6(dist(z0, act(&h, z0))), f6(ang.0), f6(ang.1));
    }
    println!("e^3 = {}: three turns of {:.0} degrees make {:.0}", mat(&mul(&mul(&e, &e), &e)), angles[1].0, 3.0 * angles[1].0);
    let moves: Vec<f64> = [1.0, 10.0, 100.0].iter().map(|&y| dist((0.0, y), act(&p, (0.0, y)))).collect();
    let pfix = if p[1][0] == 0.0 { "infinity".to_string() } else { f6((p[0][0] - p[1][1]) / (2.0 * p[1][0])) };
    println!("p fixes only {}; it moves points at height 1, 10, 100 by {}", pfix, moves.iter().map(|&m| f6(m)).collect::<Vec<_>>().join(", "));
    println!("part 3: Iwasawa, g = k a n (slide, then stretch, then turn)");
    let (th, y1, x1, r) = kan(&g);
    println!("Gram-Schmidt: first column length {}, k turns by {} rad = {} degrees", f6((a * a + c * c).sqrt()), f6(th), f6(deg(th)));
    println!("k^T g = [[{}, {}], [{}, {}]]: a = diag({}, {}), n = [[1, {}], [0, 1]]", f6(r[0][0]), f6(r[0][1]), f6(r[1][0].abs()), f6(r[1][1]), f6(r[0][0]), f6(r[1][1]), f6(x1));
    let (ca, cb, cc) = (a * a + c * c, a * b + c * d, b * b + d * d);   // road two: Cholesky of g^T g = n^T a^2 n
    println!("road two, Cholesky: g^T g = [[{:.0}, {:.0}], [{:.0}, {:.0}]] = n^T a^2 n gives a^2 = diag({}, {}), n entry {}; corner {}",
             ca, cb, cb, cc, f6(ca), f6(1.0 / ca), f6(cb / ca), f6(ca * (cb / ca) * (cb / ca) + 1.0 / ca));
    let p1 = act(&[[1.0, x1], [0.0, 1.0]], i0);
    let p2 = act(&diag(y1), p1);
    let p3 = act(&rot(th), p2);
    println!("i -> n -> {} -> a -> {} -> k -> {}; g i directly = {}", pt(p1), pt(p2), pt(p3), pt(orbit[2]));
    println!("cosh d from i: to {} {}, to {} {} (k turns about i)", pt(p2), f6(1.0 + ratio(i0, p2)), pt(p3), f6(1.0 + ratio(i0, p3)));
    let mut nkan = 0;
    for _ in 0..1000 {                           // rebuild h from k a n; compare with Cholesky
        let h = rng.sl2();
        let (th2, y2, x2, _) = kan(&h);
        let back = mul(&mul(&rot(th2), &diag(y2)), &[[1.0, x2], [0.0, 1.0]]);
        let (a2, b2) = (h[0][0] * h[0][0] + h[1][0] * h[1][0], h[0][0] * h[0][1] + h[1][0] * h[1][1]);
        let mut err: f64 = 0.0;
        for i in 0..2 { for j in 0..2 { err = err.max((back[i][j] - h[i][j]).abs()) } }
        if err + (a2 - y2).abs() + (b2 / a2 - x2).abs() < 1e-12 { nkan += 1 }
    }
    println!("1000 random tables h: k a n rebuilds h and matches Cholesky to 1e-12 in {} of 1000", nkan);
    println!("part 4: Cartan, g = k a k' (turn, stretch up the imaginary axis, turn)");
    let (ga, gb, gc) = (a * a + b * b, a * c + b * d, c * c + d * d);   // g g^T, eigen-split by hand
    let (al, yk) = ((2.0 * gb).atan2(ga - gc) / 2.0, (ga + gc + ((ga - gc) * (ga - gc) + 4.0 * gb * gb).sqrt()) / 2.0);
    let kb = mul(&mul(&[[1.0 / yk.sqrt(), 0.0], [0.0, yk.sqrt()]], &rot(-al)), &g);
    let be = kb[1][0].atan2(kb[0][0]);
    println!("g g^T = [[{:.0}, {:.0}], [{:.0}, {:.0}]]: top eigenvalue y = {}, a = diag({}, {})", ga, gb, gb, gc, f6(yk), f6(yk.sqrt()), f6(1.0 / yk.sqrt()));
    println!("first turn {} rad = {} degrees, second turn {} rad; ln y = {}", f6(al), f6(deg(al)), f6(be), f6(yk.ln()));
    println!("road two: cosh d(i, g i) = (a^2 + b^2 + c^2 + d^2)/2 = {}, d = {}", f6((ga + gc) / 2.0), f6(acosh((ga + gc) / 2.0)));
    let mut ncar = 0;
    for _ in 0..1000 {
        let h = rng.sl2();
        let ([hp, hq], [hu, hv]) = (h[0], h[1]);
        let (ah, bh, ch) = (hp * hp + hq * hq, hp * hu + hq * hv, hu * hu + hv * hv);
        let ly = ((ah + ch + ((ah - ch) * (ah - ch) + 4.0 * bh * bh).sqrt()) / 2.0).ln();
        if (ly - dist(i0, act(&h, i0))).abs() < 1e-12 { ncar += 1 }
    }
    println!("1000 random tables h: ln y = d(i, h i) to 1e-12 in {} of 1000", ncar);
    println!("what breaks");
    let neg: Mat = [[-a, -b], [-c, -d]];
    println!("-g: trace {:.0}, so 'trace < 2' calls it elliptic; it sends i to {}, the same map as g", tr(&neg), pt(act(&neg, i0)));
    println!("arccosh({:.0}/2) without the 2: {}, half of the slide {}", t, f6(acosh(t / 2.0)), f6(ell));
    let off = act(&g, (0.0, 2.0));
    println!("measured off the axis: g sends 2i to {}, d(2i, g 2i) = {}, more than {}", pt(off), f6(dist((0.0, 2.0), off)), f6(ell));
    println!("k a n numbers read as g i: {}, but g i = {}, {} away", pt((x1, y1)), pt(orbit[2]), f6(dist((x1, y1), orbit[2])));
    println!("det 2 table [[2, 0], [0, 1]]: raw trace 3 gives {}; trace/sqrt(det) = {} gives {} = ln 2 = d(i, 2i) {}",
             f6(2.0 * acosh(1.5)), f6(3.0 / 2f64.sqrt()), f6(2.0 * acosh(1.5 / 2f64.sqrt())), f6(dist(i0, (0.0, 2.0))));
    let fig: Vec<Pt> = [(zm, 0.0), (zp, 0.0)].iter().chain(orbit.iter()).chain([(0.0, 2.0), off].iter()).copied().collect();
    println!("figure, {}", fig.iter().map(|z| format!("{} {}", f6(z.0), f6(z.1))).collect::<Vec<_>>().join("; "));
    assert!((fw.0 - zp).abs() < 1e-9 && (bw.0 - zm).abs() < 1e-9 && fw.1 < 1e-9);          // iteration against the quadratic
    assert!(steps.iter().all(|s| (s - ell).abs() < 1e-12) && (2.0 * lam.ln() - ell).abs() < 1e-12 && (-mult.ln() - ell).abs() < 1e-12);
    assert!(ell - 1e-12 <= acosh(1.0 + best) && acosh(1.0 + best) < ell + 1e-3);    // grid search against the trace formula
    assert!(iso == 1000 && nkan == 1000 && ncar == 1000);
    assert!(angles.iter().all(|(u, v)| (u + v).abs() < 1e-9) && moves[0] > moves[1] && moves[1] > moves[2] && moves[2] > 0.0);
    assert!((p3.0 - orbit[2].0).abs() < 1e-12 && (p3.1 - orbit[2].1).abs() < 1e-12 && r[1][0].abs() < 1e-12);
    assert!((yk.ln() - steps[1]).abs() < 1e-12 && (acosh((ga + gc) / 2.0) - ell).abs() < 1e-12);
    assert!(kind(&neg) == "hyperbolic" && dist((0.0, 2.0), off) > ell + 0.1);
    println!("ALL CHECKS PASS");
}

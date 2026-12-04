// Structure of locally compact abelian groups -- the same check as the Python,
// in Rust.  No crates.  Two subgroups of the plane are tested: H1, made by
// (1, 0), (0, 1) and (sqrt2, 0), whose closure is R x Z, and H2, made by
// (1, 0) and (sqrt2, 1), a lattice.  Then three compactly generated groups are
// split as R^a x Z^b x K, and the broken cases from the card's table are printed.
fn f6(x: f64) -> String { format!("{:.6}", x) }
fn frac(x: f64) -> f64 { x - x.floor() }
fn near(x: f64) -> f64 { (x - (x + 0.5).floor()).abs() }   // distance to the nearest whole number
fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn hyp(x: f64, y: f64) -> f64 { x.hypot(y) }
fn phi(x: f64, y: f64, s2: f64) -> (f64, f64) { (x - s2 * y, frac(y)) }  // R^2/<(sqrt2, 1)> -> R x circle
fn split2(mut x: i64) -> (u32, i64) { let mut v = 0; while x % 2 == 0 { x /= 2; v += 1 } (v, x) }
fn mul(a: [[i64; 2]; 2], b: [[i64; 2]; 2]) -> [[i64; 2]; 2] {
    let mut c = [[0; 2]; 2];
    for i in 0..2 { for j in 0..2 { c[i][j] = a[i][0] * b[0][j] + a[i][1] * b[1][j] } }
    c
}
fn unit_count(n_max: i64, third: bool, s2: f64) -> i64 {   // points within distance 1, coefficients up to N
    let mut c = if third { 2 } else { 0 };                // H1: the points (0, 1) and (0, -1)
    for n in -n_max..=n_max {
        let x0 = -(n as f64) * s2;
        for m in (x0.floor() as i64 - 1)..(x0.floor() as i64 + 3) {
            let x = m as f64 + n as f64 * s2;
            let y2 = if third { 0.0 } else { (n * n) as f64 };
            if m.abs() <= n_max && x * x + y2 <= 1.0 { c += 1 }
        }
    }
    c
}

fn main() {
    let s2 = 2f64.sqrt();
    println!("part 1: the subgroup Z + alpha Z of the line is cyclic or dense");
    let mut small = i64::MAX;
    for m in -20..21i64 { for n in -20..21i64 { let v = 2 * m + 3 * n; if v > 0 && v < small { small = v } } }
    println!("alpha = 3/2: smallest positive m + n alpha over |m|, |n| <= 20 is {}/2; gcd(2, 3)/2 = {}/2, so the group is (1/2)Z", small, gcd(2, 3));
    let mut res = vec![];
    for nn in [10i64, 100, 1000] {
        let mut pts: Vec<f64> = (0..=nn).map(|n| frac(n as f64 * s2)).collect();  // road two: points on a circle
        pts.sort_by(|a, b| a.partial_cmp(b).unwrap());
        let mut gaps: Vec<f64> = pts.windows(2).map(|w| w[1] - w[0]).collect();
        gaps.push(1.0 + pts[0] - pts[pts.len() - 1]);
        let mut best = 1;                                 // road one: every n, distance to a whole number
        for n in 1..=nn { if near(n as f64 * s2) < near(best as f64 * s2) { best = n } }
        let mut k: Vec<i64> = gaps.iter().map(|g| (g * 1e9).round() as i64).collect();
        k.sort();
        k.dedup();
        let miss = (0..=nn).map(|n| near(n as f64 * s2 - 0.3)).fold(9.0f64, f64::min);  // target 0.3, m free
        let (gmin, gmax) = (gaps.iter().cloned().fold(9.0f64, f64::min), gaps.iter().cloned().fold(0.0f64, f64::max));
        let sm = near(best as f64 * s2);
        res.push((sm, gmin, gmax, k.len(), miss));
        println!("alpha = sqrt2, N = {}: smallest |m + n sqrt2| for 1 <= n <= N is {} at n = {}; smallest gap {}", nn, f6(sm), best, f6(gmin));
        println!("   {} gap lengths, largest {}; target (0.3, 2) missed by {}", k.len(), f6(gmax), f6(miss));
    }
    let m25 = (-5..6).map(|k: i64| (k as f64 - 2.5).abs()).fold(9.0f64, f64::min);
    println!("target (0.3, 2.5): every point of H1 has a whole second coordinate, so the miss is {} for every N", f6(m25));
    println!("closure of H1 = R x Z: a = 1 (the line R x 0), b = 1 (the step (0, 1))");

    println!("part 2: H2, made by (1, 0) and (sqrt2, 1), is a lattice");
    println!("determinant of the two generators: 1 x 1 - sqrt2 x 0 = {}", f6(1.0 * 1.0 - s2 * 0.0));
    let (mut first, mut second) = (f64::MAX, f64::MAX);
    for m in -20..21i64 { for n in -20..21i64 {
        let l = hyp(m as f64 + n as f64 * s2, n as f64);
        if (m, n) != (0, 0) && l < first { first = l }
        if n != 0 && l < second { second = l }
    } }
    let (mut b1, mut b2) = ([1.0f64, 0.0], [s2, 1.0]);
    loop {                                                // Gauss reduction, written out
        if b2[0] * b2[0] + b2[1] * b2[1] < b1[0] * b1[0] + b1[1] * b1[1] { std::mem::swap(&mut b1, &mut b2) }
        let mu = ((b1[0] * b2[0] + b1[1] * b2[1]) / (b1[0] * b1[0] + b1[1] * b1[1]) + 0.5).floor();
        if mu == 0.0 { break }
        b2 = [b2[0] - mu * b1[0], b2[1] - mu * b1[1]];
    }
    println!("brute force over |m|, |n| <= 20: shortest vector {}, shortest off the x-axis {}", f6(first), f6(second));
    println!("Gauss reduction: basis ({}, {}) and ({}, {}), lengths {} and {}", f6(b1[0]), f6(b1[1]), f6(b2[0]), f6(b2[1]), f6(hyp(b1[0], b1[1])), f6(hyp(b2[0], b2[1])));
    let mut disc = vec![];
    for r in [10i64, 30] {
        let mut c = 0;
        for n in -r..=r { for m in -3 * r..=3 * r { let x = m as f64 + n as f64 * s2; if x * x + (n * n) as f64 <= (r * r) as f64 { c += 1 } } }
        let area = std::f64::consts::PI * (r * r) as f64;
        disc.push((c, area));
        println!("points of H2 in the disc of radius {}: {}; area / determinant = pi R^2 = {:.2}", r, c, area);
    }
    let c1: Vec<i64> = [10, 100, 1000].iter().map(|&n| unit_count(n, true, s2)).collect();
    let c2: Vec<i64> = [10, 100, 1000].iter().map(|&n| unit_count(n, false, s2)).collect();
    println!("points within distance 1 of 0, coefficients up to N = 10, 100, 1000: H2 {:?}, H1 {:?}", c2, c1);
    let types2: Vec<(i64, i64)> = (0..3).flat_map(|a| (0..3).map(move |b| (a, b))).filter(|&(a, b)| a + b <= 2).collect();
    let types3 = (0..4).flat_map(|a| (0..4).map(move |b| a + b)).filter(|&s| s <= 3).count();
    println!("closed subgroups up to coordinates: in R^2 the types (a, b) are {:?}, {} in all; in R^3 there are {}", types2, types2.len(), types3);
    let p = (3.0 + 5.0 * s2, 5.0);
    println!("3(1, 0) + 5(sqrt2, 1) = ({}, {}); new coordinates (x - sqrt2 y, y) = ({}, {})", f6(p.0), f6(p.1), f6(p.0 - s2 * p.1), f6(p.1));

    println!("part 3: compactly generated groups, split as R^a x Z^b x K");
    let mut err = 0.0f64;
    for i in 1..1001 {
        let i = i as f64;
        let (p, q) = (((i * 0.37) % 7.0, (i * 0.53) % 5.0), ((i * 0.71) % 3.0, (i * 0.29) % 11.0));
        let (s, a, b) = (phi(p.0 + q.0, p.1 + q.1, s2), phi(p.0, p.1, s2), phi(q.0, q.1, s2));
        err = err.max((s.0 - a.0 - b.0).abs()).max(near(s.1 - a.1 - b.1));
    }
    let v = phi(s2, 1.0, s2);
    println!("R^2/<(sqrt2, 1)>: phi(sqrt2, 1) = ({}, {}); phi(p + q) - phi(p) - phi(q) over 1000 pairs, worst {}; a = 1, b = 0, K = circle", f6(v.0.abs()), f6(v.1), f6(err));
    let (l8, lq, l2) = (8f64.ln(), 0.25f64.ln(), 2f64.ln());
    println!("nonzero reals: -8 x 0.25 = -2; logs {} + ({}) = {} = ln 2 = {}; signs - x + = -; a = 1, b = 0, K = {{1, -1}}", f6(l8), f6(lq), f6(l8 + lq), f6(l2));
    let ((v1, u1), (v2, u2), (v3, u3)) = (split2(12), split2(40), split2(480));
    println!("nonzero 2-adics: 12 = 2^{} x {}, 40 = 2^{} x {}, 480 = 2^{} x {}; powers add {} + {} = {}, units multiply {} x {} = {}; a = 0, b = 1, K = 2-adic units",
             v1, u1, v2, u2, v3, u3, v1, v2, v1 + v2, u1, u2, u1 * u2);

    println!("what breaks");
    println!("H1 read as a lattice: within distance 1 of 0 it has {}, {}, {} points as N grows; a lattice keeps a fixed count", c1[0], c1[1], c1[2]);
    let dep = (1..1001).map(|n| near(n as f64 * s2)).fold(9.0f64, f64::min);
    println!("(1, 0), (sqrt2, 0) read as a lattice: determinant {}; a nonzero member of length {}, dense in R x 0", f6(1.0 * 0.0 - s2 * 0.0), f6(dep));
    let (mut l, mut l10) = (1i64, 0i64);
    for k in 1..21i64 { l = l * k / gcd(l, k); if k == 10 { l10 = l } }
    let pp: i64 = [2i64, 3, 5, 7, 11, 13, 17, 19].iter().map(|&q| (1..6u32).map(|e| q.pow(e)).filter(|&x| x <= 20).max().unwrap()).product();
    println!("discrete Q: 1/1, ..., 1/10 make (1/{})Z; 1/1, ..., 1/20 make (1/{})Z; prime powers up to 20 multiply to {}; 1/23 is outside: {}", l10, l, pp, if l % 23 != 0 { "True" } else { "False" });
    let (g, h) = ([[2i64, 1], [1, 1]], [[1i64, 1], [0, 1]]);
    println!("SL(2,R) read as abelian: g = {:?}, trace 3, stretch 2 arccosh(3/2) = {}; gh = {:?}, hg = {:?}", g, f6(2.0 * 1.5f64.acosh()), mul(g, h), mul(h, g));

    assert!(small == gcd(2, 3));                                       // brute force against gcd
    assert!(res.iter().all(|r| (r.0 - r.1).abs() < 1e-12));            // smallest element = smallest gap
    assert!(res.iter().all(|r| r.3 <= 3 && r.4 <= r.2 / 2.0 + 1e-12)); // three gaps; miss within half a gap
    assert!(res[0].0 > res[1].0 && res[1].0 > res[2].0);
    assert!((first - hyp(b1[0], b1[1])).abs() < 1e-12 && (second - hyp(b2[0], b2[1])).abs() < 1e-12);  // brute force against Gauss
    assert!(disc.iter().all(|&(c, a)| (c as f64 / a - 1.0).abs() < 0.05));
    assert!(c2 == vec![3, 3, 3] && c1[0] < c1[1] && c1[1] < c1[2]);
    assert!(err < 1e-9 && v.0.abs() < 1e-12 && v.1 == 0.0);
    assert!((l8 + lq - l2).abs() < 1e-12 && (v3, u3) == (v1 + v2, u1 * u2));
    assert!((types2.len(), types3) == (3 * 4 / 2, 4 * 5 / 2));          // count against (n + 1)(n + 2)/2
    assert!(l == pp && l10 == 2520 && mul(g, h) != mul(h, g));
    println!("ALL CHECKS PASS");
}

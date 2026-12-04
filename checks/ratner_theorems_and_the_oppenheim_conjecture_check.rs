// Ratner's theorems and the Oppenheim conjecture -- the same check as the Python,
// in Rust.  No crates.  Part 1 hunts small values of Q = x^2 + y^2 - sqrt2 z^2 at
// whole-number points by two roads.  Part 2 runs a horocycle on a compact
// hyperbolic triangle and compares the time it spends in five bands with their
// areas.  Part 3 checks a unipotent matrix keeps Q.  Then the broken cases.
use std::collections::BTreeMap;
use std::f64::consts::PI;
type Rec = (i64, f64, i64, i64, i64);
fn brute_min(n: i64, a: f64, b: f64, c: f64) -> (f64, i64, i64, i64) { // road 1: every point
    let mut best = (1e18, 0, 0, 0);
    for x in 0..=n { for y in 0..=n { for z in 0..=n {
        let (xf, yf, zf) = (x as f64, y as f64, z as f64);
        let q = (a * xf * xf + b * yf * yf + c * zf * zf).abs();
        if (x, y, z) != (0, 0, 0) && 1e-9 < q && q < best.0 { best = (q, x, y, z) }
    } } }
    best
}
fn records(n: i64, r2: f64) -> Vec<Rec> {   // road 2: for each x <= y, the two z nearest the cone
    let mut best: BTreeMap<i64, (f64, i64, i64, i64)> = BTreeMap::new();
    for x in 0..=n { for y in x..=n {
        let s = x * x + y * y;
        let z0 = ((s as f64) / r2).sqrt() as i64;
        for z in [z0, z0 + 1] {
            let k = y.max(z);
            if 0 < k && k <= n {
                let q = (s as f64 - r2 * z as f64 * z as f64).abs();
                if q < best.get(&k).map_or(1e18, |b| b.0) { best.insert(k, (q, x, y, z)); }
            }
        }
    } }
    let (mut out, mut m) = (Vec::new(), 1e18);
    for (k, b) in best { if b.0 < m { m = b.0; out.push((k, b.0, b.1, b.2, b.3)) } }
    out
}
fn box_min(recs: &[Rec], n: i64) -> Rec { *recs.iter().filter(|r| r.0 <= n).last().unwrap() }
fn solve_x(n: i64, r2: f64) -> f64 {         // road 3: for each (y, z), only the two x nearest the cone
    let mut best = 1e18;
    for y in 0..=n { for z in 0..=n {
        let t = r2 * z as f64 * z as f64 - (y * y) as f64;
        let x0 = if t > 0.0 { t.sqrt() as i64 } else { 0 };
        for x in [x0, x0 + 1] { if 0 < x.max(y).max(z) && x <= n && ((x * x) as f64 - t).abs() < best { best = ((x * x) as f64 - t).abs() } }
    } }
    best
}
fn main() {
    let r2 = 2f64.sqrt();
    let phi = (1.0 + 5f64.sqrt()) / 2.0;
    let recs = records(3000, r2);
    println!("Part 1: Q = x^2 + y^2 - sqrt2 z^2, smallest |Q| over nonzero points with |x|,|y|,|z| <= N");
    for r in &recs { println!("record at N = {:4}: (x, y, z) = ({}, {}, {}), |Q| = {:.6}", r.0, r.2, r.3, r.4, r.1) }
    for n in [10, 30, 100, 300, 1000, 3000] {
        let r = box_min(&recs, n);
        println!("box N = {:4}: min |Q| = {:.6}, N x min = {:.3}", n, r.1, n as f64 * r.1);
    }
    let b100 = brute_min(100, 1.0, 1.0, -r2);
    println!("brute force over the 1030301 points with 0 <= x, y, z <= 100 (signs do not change Q): min |Q| = {:.6} at ({}, {}, {})", b100.0, b100.1, b100.2, b100.3);
    let (x, y, z) = (93i64, 155i64, 152i64);
    println!("by hand: {}^2 + {}^2 = {}, {}^2 = {}, sqrt2 x {} = {:.6}", x, y, x * x + y * y, z, z * z, z * z, r2 * z as f64 * z as f64);
    assert!((b100.0 - box_min(&recs, 100).1).abs() < 1e-12);               // two roads, one minimum
    assert!(box_min(&recs, 300).1 < 0.01 && 0.01 < box_min(&recs, 100).1); // below 0.01 needs a box past 100
    let third: Vec<f64> = [300, 1000, 3000].iter().map(|&n| solve_x(n, r2)).collect();
    println!("solving for x from each (y, z) instead: min |Q| for N = 300, 1000, 3000: {}", third.iter().map(|m| format!("{:.6}", m)).collect::<Vec<_>>().join(", "));
    assert!(third.iter().zip([300, 1000, 3000]).all(|(m, n)| (m - box_min(&recs, n).1).abs() < 1e-12)); // roads 2 and 3 agree
    assert!(third[0] > third[1] && third[1] > third[2]);                   // the minimum falls strictly as the box grows
    // Part 2: the (pi/7, pi/2, pi/3) triangle in the Poincare disc; sides: real axis, ray at pi/7, circle
    let a = PI / 7.0;
    let coshc = (PI / 3.0).cos() / a.sin();
    let coshb = ((PI / 2.0).cos() + a.cos() * (PI / 3.0).cos()) / (a.sin() * (PI / 3.0).sin());
    let tb = ((coshc - 1.0) / (coshc + 1.0)).sqrt();
    let tc = ((coshb - 1.0) / (coshb + 1.0)).sqrt();
    let d = (tb * tb + 1.0) / (2.0 * tb);
    let rr = d - tb;
    let (c2, s2, ca, sa) = ((2.0 * a).cos(), (2.0 * a).sin(), a.cos(), a.sin());
    let fold = |mut u: f64, mut v: f64| -> (f64, f64) {        // reflect into the triangle
        loop {
            if v < 0.0 { v = -v }
            else if u * sa - v * ca < 0.0 { let t = c2 * u + s2 * v; v = s2 * u - c2 * v; u = t }
            else if (u - d).powi(2) + v * v < rr * rr {
                let q = (u - d).powi(2) + v * v;
                let t = d + rr * rr * (u - d) / q; v = rr * rr * v / q; u = t;
            } else { return (u, v) }
        }
    };
    let cuts: Vec<f64> = [0.2, 0.4, 0.6, 0.8].iter().map(|f| f / 6.0).collect();
    let horo = |xx: f64| (xx * xx / (xx * xx + 4.0), -2.0 * xx / (xx * xx + 4.0)); // xx + i, Cayley map z -> (z - i)/(z + i)
    let shares = |t_end: f64, steps: usize| -> Vec<f64> {    // horocycle Im z = 1 at unit speed
        let mut cnt = [0usize; 5];
        for k in 0..steps {
            let xx = t_end * (k as f64 + 0.5) / steps as f64;
            let (u, v) = { let (u0, v0) = horo(xx); fold(u0, v0) };
            let h = 2.0 * (u * u + v * v) / (1.0 - u * u - v * v);
            cnt[cuts.iter().filter(|&&c| h > c).count()] += 1;
        }
        cnt.iter().map(|&c| c as f64 / steps as f64).collect()
    };
    let simpson_area = |n: usize| -> f64 {                      // area element 4 r dr dth / (1 - r^2)^2
        let f = |t: f64| { let e = d * t.cos() - ((d * t.cos()).powi(2) - 1.0).sqrt(); 2.0 / (1.0 - e.powi(2)) - 2.0 };
        let h = a / n as f64;
        h / 3.0 * (0..=n).map(|i| (if i == 0 || i == n { 1.0 } else if i % 2 == 1 { 4.0 } else { 2.0 }) * f(i as f64 * h)).sum::<f64>()
    };
    let dist_c = (tc * ca - d).hypot(tc * sa);
    println!("Part 2: horocycle on the compact (pi/7, pi/2, pi/3) triangle surface");
    println!("area by Gauss-Bonnet pi - pi/7 - pi/2 - pi/3 = {:.6}; by Simpson = {:.6}", PI / 42.0, simpson_area(2000));
    println!("vertex C on the third side: distance from centre {:.6}, radius {:.6}", dist_c, rr);
    println!("band share of area (by the sector formula): {:.6} each, five bands", 6.0 * cuts[0]);
    println!("genus-3 surface: area 4 pi (3 - 1) = {:.6} = {:.0} triangles", 8.0 * PI, 8.0 * PI / (PI / 42.0));
    let mut gaps = Vec::new();
    for t in [100usize, 1000, 10000] {
        let sh = shares(t as f64, 200000);
        let gap = sh.iter().map(|s| (s - 0.2).abs()).fold(0.0, f64::max);
        let txt: Vec<String> = sh.iter().map(|s| format!("{:.4}", s)).collect();
        println!("time T = {:5}: shares {}; worst gap {:.4}", t, txt.join(", "), gap);
        gaps.push(gap);
    }
    assert!((simpson_area(2000) - PI / 42.0).abs() < 1e-9);    // two roads to the area
    assert!((dist_c - rr).abs() < 1e-12);                       // the triangle closes up
    assert!(gaps[2] < 0.005 && 0.005 < gaps[0]);
    assert!(cuts[3] < coshc - 1.0);                            // every band sector stays inside the triangle
    assert!([0.5, 7.0, 300.0].iter().all(|&s| { let (u, v) = horo(s); ((u - 0.5).powi(2) + v * v - 0.25).abs() < 1e-12 })); // circle touching the edge at 1
    // Part 3: in w = 2^(1/4) z, Q = x^2 + y^2 - w^2; u(s) = I + sX + s^2 X^2 / 2 is unipotent
    let nil = [[0i64, -1, 1], [1, 0, 0], [1, 0, 0]];
    let mul = |p: [[i64; 3]; 3], m: [[i64; 3]; 3]| {
        let mut o = [[0i64; 3]; 3];
        for i in 0..3 { for j in 0..3 { o[i][j] = (0..3).map(|k| p[i][k] * m[k][j]).sum() } }
        o
    };
    let n2 = mul(nil, nil);
    let n3 = mul(n2, nil);
    let q0 = |v: [f64; 3]| v[0].powi(2) + v[1].powi(2) - v[2].powi(2);
    let v0 = [93.0, 155.0, 2f64.powf(0.25) * 152.0];
    println!("Part 3: unipotent flow u(s) on the form, starting at the record point (93, 155, 152)");
    println!("X^3 = {:?}, so u(s) is a polynomial in s", n3.iter().map(|r| r.to_vec()).collect::<Vec<_>>());
    for s in [0.5f64, 3.0] {
        let mut w = [0.0f64; 3];
        for i in 0..3 { for j in 0..3 {
            let uij = (if i == j { 1.0 } else { 0.0 }) + s * nil[i][j] as f64 + s * s * n2[i][j] as f64 / 2.0;
            w[i] += uij * v0[j];
        } }
        println!("s = {:.1}: moved to ({:.4}, {:.4}, {:.4}), Q = {:.6}", s, w[0], w[1], w[2], q0(w));
        assert!((q0(w) - q0(v0)).abs() < 1e-6 && (q0(v0) - recs[4].1).abs() < 1e-9);
    }
    assert!(n3 == [[0i64; 3]; 3]);
    println!("house example: trace 3 stretches by 2 arccosh(3/2) = {:.6}; [[1, s], [0, 1]] has trace 2", 2.0 * 1.5f64.acosh());
    println!("What breaks");
    let rat = brute_min(100, 1.0, 1.0, -2.0);
    println!("rational x^2 + y^2 - 2z^2, box 100: smallest nonzero |Q| = {:.6}; Q(1, 1, 1) = {}", rat.0, 1 + 1 - 2);
    let mut two = (1e18, 0i64, 0i64);
    for x in 0..=1000i64 { for y in 0..=1000i64 {
        if x != 0 || y != 0 {
            let q = ((x * x) as f64 - phi * phi * y as f64 * y as f64).abs();
            if q < two.0 { two = (q, x, y) }
        }
    } }
    println!("two variables x^2 - phi^2 y^2, box 1000: smallest |Q| = {:.6} at ({}, {})", two.0, two.1, two.2);
    let dfn = brute_min(30, 1.0, 1.0, r2);
    println!("definite x^2 + y^2 + sqrt2 z^2, box 30: smallest |Q| = {:.6}", dfn.0);
    let modular_height = |xx: f64| -> f64 {                     // fold x + i into |x| <= 1/2, |z| >= 1
        let (mut zr, mut zi) = (xx, 1.0f64);
        loop {
            zr -= (zr + 0.5).floor();
            let m = zr * zr + zi * zi;
            if m < 1.0 - 1e-12 { zr = -zr / m; zi = zi / m } else { return zi }
        }
    };
    let above = (0..200000).filter(|&k| modular_height(10000.0 * (k as f64 + 0.5) / 200000.0) > 2.0).count() as f64 / 200000.0;
    println!("non-compact modular surface: horocycle through i closes after time 1; time above height 2 = {:.6}, area share {:.6}", above, 1.5 / PI);
    assert!(rat.0 == 1.0 && two.0 > 0.99 && dfn.0 == 1.0 && above == 0.0);
    println!("ALL CHECKS PASS");
}

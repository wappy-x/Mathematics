// CAT(0) spaces and the Bruhat-Tits fixed point -- the same check as the Python, in Rust.
// No crates: every distance, midpoint and centre is computed here.
type P2 = (f64, f64);

fn cn_gap(dxm: f64, dxy: f64, dxz: f64, dyz: f64) -> f64 {  // right side minus left side of CN
    dxy * dxy / 2.0 + dxz * dxz / 2.0 - dyz * dyz / 4.0 - dxm * dxm }
const LEGS: [f64; 3] = [1.0, 2.0, 3.0];                    // a tripod: legs from the centre o
fn tree_d(p: (usize, f64), q: (usize, f64)) -> f64 { if p.0 == q.0 { (p.1 - q.1).abs() } else { p.1 + q.1 } }
fn on_side(i: usize, j: usize, s: f64) -> (usize, f64) {   // s along the side from corner i to j
    if s <= LEGS[i] { (i, LEGS[i] - s) } else { (j, s - LEGS[i]) } }
fn dist(p: P2, q: P2) -> f64 { ((p.0 - q.0).powi(2) + (p.1 - q.1).powi(2)).sqrt() }
fn hp_cosh(z: P2, w: P2) -> f64 {                          // cosh of half-plane distance
    1.0 + ((z.0 - w.0).powi(2) + (z.1 - w.1).powi(2)) / (2.0 * z.1 * w.1) }
fn hp_d(z: P2, w: P2) -> f64 { hp_cosh(z, w).acosh() }
type Spd = (f64, f64, f64);                                // (top-left, off-diagonal, bottom-right)
fn det(p: Spd) -> f64 { p.0 * p.2 - p.1 * p.1 }
fn spd_d(p: Spd, q: Spd) -> f64 {                          // sqrt of sum of log^2 of eig(P^-1 Q)
    let tr = (p.0 * q.2 + p.2 * q.0 - 2.0 * p.1 * q.1) / det(p);
    let disc = (tr * tr / 4.0 - det(q) / det(p)).sqrt();
    (tr / 2.0 + disc).ln().hypot((tr / 2.0 - disc).ln())
}
fn vd(u: &[usize], v: &[usize]) -> f64 {                   // tree distance between vertices
    let mut n = 0;
    while n < u.len().min(v.len()) && u[n] == v[n] { n += 1 }
    (u.len() + v.len() - 2 * n) as f64
}
fn pd(p: &(Vec<usize>, f64), w: &[usize]) -> f64 {         // (v, h): h along the edge towards o
    if p.1 == 0.0 { vd(&p.0, w) } else { vd(&p.0, w).min(vd(&p.0[..p.0.len() - 1], w)) + 0.5 } }
fn name(p: &(Vec<usize>, f64)) -> String {
    let s: String = p.0.iter().map(|k| format!("-{}", k)).collect();
    format!("o{}{}", s, if p.1 != 0.0 { " (edge midpoint)" } else { "" }) }
fn mob(z: P2, m: (f64, f64, f64, f64)) -> P2 {             // z -> (a z + b) / (c z + d)
    let (nr, ni) = (m.0 * z.0 + m.1, m.0 * z.1);
    let (dr, di) = (m.2 * z.0 + m.3, m.2 * z.1);
    let q = dr * dr + di * di;
    ((nr * dr + ni * di) / q, (ni * dr - nr * di) / q)
}
fn klein_to_hp(u: f64, v: f64) -> P2 {
    let k = 1.0 + (1.0 - u * u - v * v).max(0.0).sqrt();
    let (p, q) = (u / k, v / k);
    let dn = (1.0 - p).powi(2) + q * q;
    (-2.0 * q / dn, (1.0 - p * p - q * q) / dn)
}
fn tern(f: &dyn Fn(f64) -> f64, mut lo: f64, mut hi: f64) -> f64 {  // minimum of a one-dip function
    for _ in 0..100 {
        let (m1, m2) = (lo + (hi - lo) / 3.0, hi - (hi - lo) / 3.0);
        if f(m1) < f(m2) { hi = m2 } else { lo = m1 }
    }
    (lo + hi) / 2.0
}
fn arc(u: [f64; 3], v: [f64; 3]) -> f64 {                 // great-circle distance on the globe, km
    6371.0 * (u[0] * v[0] + u[1] * v[1] + u[2] * v[2]).clamp(-1.0, 1.0).acos() }

fn main() {
    // 1. The tripod triangle against its flat comparison triangle.
    let (a, b, c) = (LEGS[1] + LEGS[2], LEGS[0] + LEGS[2], LEGS[0] + LEGS[1]);
    let rx = (c * c + b * b - a * a) / (2.0 * c);
    let flat: [P2; 3] = [(0.0, 0.0), (c, 0.0), (rx, (b * b - rx * rx).sqrt())];
    let mut pts: Vec<((usize, f64), P2)> = Vec::new();
    for &(i, j, l) in &[(0, 1, c), (1, 2, a), (0, 2, b)] {
        for k in 0..=((l * 4.0) as usize) {
            let s = k as f64 / 4.0;
            let fx = flat[i].0 + s / l * (flat[j].0 - flat[i].0);
            let fy = flat[i].1 + s / l * (flat[j].1 - flat[i].1);
            pts.push((on_side(i, j, s), (fx, fy)));
        }
    }
    let gaps: Vec<f64> = pts.iter().flat_map(|p| pts.iter().map(move |q| dist(p.1, q.1) - tree_d(p.0, q.0))).collect();
    let tree_med = tree_d((0, LEGS[0]), on_side(1, 2, a / 2.0));
    let flat_med = (b * b / 2.0 + c * c / 2.0 - a * a / 4.0).sqrt();
    println!("tripod legs {:.0}, {:.0}, {:.0}: sides {:.0}, {:.0}, {:.0}; comparison triangle corner ({:.0}, {:.0})",
             LEGS[0], LEGS[1], LEGS[2], c, b, a, rx, flat[2].1);
    println!("tree median {:.6} vs flat median {:.6}; CN: {:.6} <= {:.6}", tree_med, flat_med,
             tree_med * tree_med, tree_med * tree_med + cn_gap(tree_med, c, b, a));
    println!("pairs of points tested {}, violations {}, largest room {:.6}", gaps.len(),
             gaps.iter().filter(|&&g| g < -1e-12).count(), gaps.iter().cloned().fold(f64::MIN, f64::max));
    // 2. Hyperbolic equilateral triangle, side 2: three roads to its median.
    let med_a = ((2.0f64.cosh() + 2.0f64.cosh()) / (2.0 * 1.0f64.cosh())).acosh();
    let e = std::f64::consts::E;
    let (mut lo, mut hi) = (1e-9, std::f64::consts::FRAC_PI_2);
    for _ in 0..200 {
        let mid = (lo + hi) / 2.0;
        if hp_d((e * mid.cos(), e * mid.sin()), (0.0, 1.0)) > 2.0 { lo = mid } else { hi = mid }
    }
    let xc = (e * lo.cos(), e * lo.sin());
    let med_b = hp_d(xc, (0.0, e));
    let rr = ((2.0f64.cosh() + 0.5) / 1.5).sqrt().acosh();      // centre to corner
    let r = (rr.cosh() / 1.0f64.cosh()).acosh();                // centre to side midpoint
    let (med_c, ang) = (rr + r, ((2f64.cosh().powi(2) - 2f64.cosh()) / 2f64.sinh().powi(2)).acos()); // ang: corner angle
    println!("hyperbolic median: law of cosines {:.6}, half-plane coordinates {:.6}, centre {:.6} + {:.6} = {:.6}",
             med_a, med_b, rr, r, med_c);
    println!("flat median sqrt 3 = {:.6}; CN: {:.6} <= {:.6}; corner angle {:.2} deg, flat triangle with base 2 and those base angles: median {:.6}", 3f64.sqrt(), med_a * med_a, 2.0 + 2.0 - 1.0, ang.to_degrees(), ang.tan());
    println!("third corner in the half-plane ({:.6}, {:.6}); cosh 2 = {:.6}, cosh 1 = {:.6}, ratio {:.6}",
             xc.0, xc.1, 2f64.cosh(), 1f64.cosh(), 2f64.cosh() / 1f64.cosh());
    let (vr, mr) = ((rr / 2.0).tanh(), (r / 2.0).tanh());
    let dd = (1.0 + vr * vr) / vr;
    println!("figure, disc corner radius {:.6}, side midpoint radius {:.6}, side arc centre {:.6}, arc radius {:.6}",
             vr, mr, dd, (dd * dd - 1.0).sqrt());
    // 3. Covariance matrices, affine-invariant distance.
    let (ma, mb, mc): (Spd, Spd, Spd) = ((16.0, 2.0, 4.0), (36.0, 9.0, 9.0), (9.0, -3.0, 9.0));
    let (sa, sb) = (det(ma).sqrt(), det(mb).sqrt());
    let s: Spd = (sb * ma.0 + sa * mb.0, sb * ma.1 + sa * mb.1, sb * ma.2 + sa * mb.2);
    let k = (sa * sb / det(s)).sqrt();
    let m: Spd = (s.0 * k, s.1 * k, s.2 * k);                   // A # B, the 2-by-2 formula
    println!("midpoint of A and B: [[{:.4}, {:.4}], [{:.4}, {:.4}]]; d(A, M) {:.6}, d(M, B) {:.6}, d(A, B) {:.6}",
             m.0, m.1, m.1, m.2, spd_d(ma, m), spd_d(m, mb), spd_d(ma, mb));
    let spd_gap = cn_gap(spd_d(mc, m), spd_d(mc, ma), spd_d(mc, mb), spd_d(ma, mb));
    println!("CN at C: {:.6} <= {:.6}", spd_d(mc, m).powi(2), spd_d(mc, m).powi(2) + spd_gap);
    // 4. Fixed points.  Quarter turn of the 4-regular tree, centre o, to depth 3.
    let mut verts: Vec<Vec<usize>> = vec![vec![]];
    for i in 0..4 { verts.push(vec![i]) }
    for lv in [1usize, 5] {
        let layer: Vec<Vec<usize>> = verts[lv..].to_vec();
        for v in layer { for kk in 0..3 { let mut w = v.clone(); w.push(kk); verts.push(w) } }
    }
    let turn = |v: &Vec<usize>| -> Vec<usize> { let mut w = v.clone(); if !w.is_empty() { w[0] = (w[0] + 1) % 4 } w };
    let mut cands: Vec<(Vec<usize>, f64)> = verts.iter().map(|v| (v.clone(), 0.0)).collect();
    for v in &verts { if !v.is_empty() { cands.push((v.clone(), 0.5)) } }
    let orbit: Vec<Vec<usize>> = (0..4).map(|i| vec![i, 1]).collect();
    let rad: Vec<f64> = cands.iter().map(|p| orbit.iter().map(|w| pd(p, w)).fold(0.0, f64::max)).collect();
    let best = rad.iter().cloned().fold(f64::MAX, f64::min);
    let centres: Vec<&(Vec<usize>, f64)> = cands.iter().zip(&rad).filter(|(_, &x)| x == best).map(|(p, _)| p).collect();
    let fixed: Vec<(Vec<usize>, f64)> = verts.iter().filter(|v| turn(v) == **v).map(|v| (v.clone(), 0.0)).collect();
    let join = |v: Vec<String>| v.join(", ");
    println!("tree: {} vertices, orbit of {} has {} points; smallest radius {:.1} at {}; fixed by the turn: {}",
             verts.len(), name(&(orbit[0].clone(), 0.0)), orbit.len(), best,
             join(centres.iter().map(|p| name(p)).collect()), join(fixed.iter().map(name).collect()));
    let crad: Vec<(f64, f64)> = (0..8).map(|t| {
        let x = t as f64 / 2.0;
        (x, (0..4).map(|k| (x - k as f64).abs().min(4.0 - (x - k as f64).abs())).fold(0.0, f64::max))
    }).collect();
    let cbest = crad.iter().map(|p| p.1).fold(f64::MAX, f64::min);
    println!("4-cycle, quarter turn: smallest radius {:.1} at {}", cbest,
             join(crad.iter().filter(|p| p.1 == cbest).map(|p| format!("{:.1}", p.0)).collect()));
    // Modular group: S z = -1/z and g = ST, z -> -1/(z + 1), acting on the half-plane.
    let g = (0.0, -1.0, 1.0, 1.0);
    let so = mob((0.0, 2.0), (0.0, -1.0, 1.0, 0.0));
    println!("S: orbit of 2i is 2i and ({:.6}, {:.6}); midpoint height {:.6}, radius {:.6}",
             so.0, so.1, (2.0 * so.1).sqrt(), hp_d((0.0, 2.0), (0.0, 1.0)));
    let orb = [(0.0, 2.0), mob((0.0, 2.0), g), mob(mob((0.0, 2.0), g), g)];
    let rho = (-0.5, 3f64.sqrt() / 2.0);                         // road A: z^2 + z + 1 = 0
    let f = |u: f64, v: f64| orb.iter().map(|&w| hp_cosh(klein_to_hp(u, v), w)).fold(f64::MIN, f64::max);
    let inner = |u: f64| { let h = 0.999999 * (1.0 - u * u).sqrt(); tern(&|v| f(u, v), -h, h) };
    let u0 = tern(&|u| f(u, inner(u)), -0.999999, 0.999999);
    let cen = klein_to_hp(u0, inner(u0));                        // road B: smallest ball centre
    let avg = ((orb[0].0 + orb[1].0 + orb[2].0) / 3.0, (orb[0].1 + orb[1].1 + orb[2].1) / 3.0);
    println!("ST orbit of 2i: {}", join(orb.iter().map(|z| format!("({:.6}, {:.6})", z.0, z.1)).collect()));
    println!("fixed point from z^2 + z + 1 = 0: ({:.6}, {:.6}); smallest ball centre ({:.6}, {:.6}), radius {:.6}",
             rho.0, rho.1, cen.0, cen.1, hp_d(cen, orb[0]));
    println!("coordinate average ({:.6}, {:.6}) is {:.6} from the fixed point and moves {:.6}",
             avg.0, avg.1, hp_d(avg, rho), hp_d(avg, mob(avg, g)));
    println!("T: z -> z + 1 moves i by {} after 1, 10, 100 steps",
             join([1.0, 10.0, 100.0].iter().map(|&n| format!("{:.6}", hp_d((0.0, 1.0), (n, 1.0)))).collect()));
    let h = 0.5f64.sqrt();
    let (np, sp, y, z, myz) = ([0.0, 0.0, 1.0], [0.0, 0.0, -1.0], [1.0, 0.0, 0.0], [0.0, 1.0, 0.0], [h, h, 0.0]);
    let (side, gmed) = (arc(y, z), arc(np, myz)); let glob_gap = cn_gap(gmed, side, side, side);
    println!("globe, pole and two equator points 90 deg apart: side {:.2} km, median {:.2} km, flat median {:.2} km",
             side, gmed, (0.75 * side * side).sqrt());
    println!("antipodal map: north pole {:.2} km and south pole {:.2} km from (0 E); {:.2} and {:.2} km from (90 E)",
             arc(np, y), arc(sp, y), arc(np, z), arc(sp, z));

    assert!((med_a - med_b).abs().max((med_a - med_c).abs()).max((ang.tan() - med_a.tanh() / 1f64.sinh()).abs()) < 1e-9); // three roads; tan(angle)
    assert!(med_a < 3f64.sqrt() && tree_med < flat_med);                // thinner than flat
    assert!(gaps.iter().cloned().fold(f64::MAX, f64::min) > -1e-12 && glob_gap < 0.0);
    assert!((dd - (dd * dd - 1.0).sqrt() - mr).abs() < 1e-12);         // arc passes the side midpoint
    assert!((spd_d(ma, m) - spd_d(ma, mb) / 2.0).abs() < 1e-9 && spd_gap > 0.0);
    assert!(centres.len() == 1 && *centres[0] == (vec![], 0.0) && fixed == vec![(vec![], 0.0)] && best == 2.0);
    assert!(dist(cen, rho) < 1e-6 && hp_d(cen, mob(cen, g)) < 1e-6);   // half-plane: centre = fixed
    println!("ALL CHECKS PASS");
}

// Complete group varieties are commutative -- the same check as the Python, in
// Rust.  No crates.  The curve E: y^2 = x^3 - 2 is worked over F_49 = F_7[i].
// Rigidity says its commutators are all O and that a map fixing O, such as
// Frobenius, adds.  The affine group z -> az + b and two failures show the limits.
const P: i64 = 7;
type F = (i64, i64);                         // a + b i, with i^2 = -1
type Pt = Option<(F, F)>;                    // None is O, the point at infinity

fn md(a: i64, p: i64) -> i64 { a.rem_euclid(p) }
fn mul(u: F, v: F) -> F { (md(u.0 * v.0 - u.1 * v.1, P), md(u.0 * v.1 + u.1 * v.0, P)) }
fn sub(u: F, v: F) -> F { (md(u.0 - v.0, P), md(u.1 - v.1, P)) }
fn inv(u: F) -> F {                          // 1/(a + b i) = (a - b i)/(a^2 + b^2)
    let n = md(u.0 * u.0 + u.1 * u.1, P);
    let m = (1..P).find(|t| n * t % P == 1).unwrap();
    (md(u.0 * m, P), md(-u.1 * m, P))
}
fn power(u: F, k: i64) -> F {                // u multiplied in k times
    let mut out = (1, 0);
    for _ in 0..k { out = mul(out, u) }
    out
}
fn on_curve(x: F, y: F) -> bool { mul(y, y) == sub(mul(x, mul(x, x)), (2, 0)) }
fn neg(q: Pt) -> Pt { q.map(|(x, y)| (x, sub((0, 0), y))) }
fn add(q: Pt, r: Pt) -> Pt {                 // chord and tangent
    let ((x1, y1), (x2, y2)) = match (q, r) {
        (None, _) => return r,
        (_, None) => return q,
        (Some(a), Some(b)) => (a, b),
    };
    if x1 == x2 && (y1 != y2 || y1 == (0, 0)) { return None }
    let m = if x1 == x2 { mul(mul((3, 0), mul(x1, x1)), inv(mul((2, 0), y1))) }
            else { mul(sub(y2, y1), inv(sub(x2, x1))) };
    let x3 = sub(sub(mul(m, m), x1), x2);
    Some((x3, sub(mul(m, sub(x1, x3)), y1)))
}
fn times(n: i64, q: Pt) -> Pt {              // n q by repeated addition, n >= 0
    let mut out = None;
    for _ in 0..n { out = add(out, q) }
    out
}
fn frob(q: Pt) -> Pt { q.map(|(x, y)| (power(x, P), power(y, P))) }
fn yn(claim: bool) -> &'static str { if claim { "yes" } else { "no" } }

type A = (i64, i64);                         // z -> a z + b over F_p, as (a, b)
fn compose(f: A, g: A, p: i64) -> A { (f.0 * g.0 % p, (f.0 * g.1 + f.1) % p) }
fn show(f: A) -> String {                    // (a, b) written as the map a z + b
    format!("{}z{}", if f.0 == 1 { String::new() } else { f.0.to_string() }, if f.1 == 0 { String::new() } else { format!(" + {}", f.1) })
}
fn aff_inv(f: A, p: i64) -> A {
    let ai = (1..p).find(|t| f.0 * t % p == 1).unwrap();
    (ai, md(-ai * f.1, p))
}
fn aff_stats(p: i64) -> (usize, usize, usize, Vec<A>) {   // commuting pairs, classes, commutators
    let g: Vec<A> = (1..p).flat_map(|a| (0..p).map(move |b| (a, b))).collect();
    let mut commuting = 0;
    let mut classes: Vec<Vec<A>> = Vec::new();
    let mut image: Vec<A> = Vec::new();
    for &f in &g {
        let mut class: Vec<A> = g.iter().map(|&h| compose(compose(h, f, p), aff_inv(h, p), p)).collect();
        class.sort();
        class.dedup();
        if !classes.contains(&class) { classes.push(class) }
        for &h in &g {
            if compose(f, h, p) == compose(h, f, p) { commuting += 1 }
            let c = compose(compose(f, h, p), compose(aff_inv(f, p), aff_inv(h, p), p), p);
            if !image.contains(&c) { image.push(c) }
        }
    }
    image.sort();
    (g.len(), commuting, classes.len(), image)
}

fn main() {
    let f49: Vec<F> = (0..P).flat_map(|a| (0..P).map(move |b| (a, b))).collect();
    let mut e49: Vec<Pt> = vec![None];
    for &x in &f49 { for &y in &f49 { if on_curve(x, y) { e49.push(Some((x, y))) } } }
    let e7: Vec<Pt> = e49.iter().copied()
        .filter(|q| match q { None => true, Some((x, y)) => x.1 == 0 && y.1 == 0 }).collect();
    let (n49, n7e) = (e49.len() as i64, e7.len() as i64);
    let a7 = P + 1 - n7e;
    let weil = P * P + 1 - (a7 * a7 - 2 * P);
    let (mut comm_o, mut frob_adds) = (0, 0);
    for &q in &e49 { for &r in &e49 {
        if add(add(add(q, r), neg(q)), neg(r)).is_none() { comm_o += 1 }
        if frob(add(q, r)) == add(frob(q), frob(r)) { frob_adds += 1 }
    } }
    let fixed = e49.iter().filter(|&&q| frob(q) == q).count() as i64;
    let char_poly = e49.iter().all(|&q|
        add(add(frob(frob(q)), neg(times(a7, frob(q)))), times(P, q)).is_none());
    let t: Pt = Some(((3, 0), (5, 0)));      // the point (3, 5) mod 7
    let psi = |q: Pt| add(neg(q), t);        // a morphism E -> E with psi(O) = T
    let (mut psi_adds, mut h_adds) = (0, 0);
    for &q in &e7 { for &r in &e7 {
        if psi(add(q, r)) == add(psi(q), psi(r)) { psi_adds += 1 }
        if add(psi(add(q, r)), neg(t)) == add(add(psi(q), neg(t)), add(psi(r), neg(t))) { h_adds += 1 }
    } }
    let h_is_neg = e49.iter().all(|&q| add(psi(q), neg(t)) == neg(q));
    let (n7, c7, k7, im7) = aff_stats(7);
    let (n3, c3, k3, _) = aff_stats(3);
    let (two_z, plus_one): (A, A) = ((2, 0), (1, 1));
    let mut fibre0: Vec<i64> = (0..P).map(|x| x * 0 % P).collect();   // f(x, y) = x y, y = 0
    let mut fibre1: Vec<i64> = (0..P).map(|x| x * 1 % P).collect();   // the same map at y = 1
    fibre0.dedup();
    fibre1.dedup();
    let pso = psi(None).unwrap();

    println!("E: y^2 = x^3 - 2.  points over F_7: {}, so a_7 = {}", n7e, a7);
    println!("points over F_49, by enumeration of 2401 pairs: {}", n49);
    println!("points over F_49, from a_7: 49 + 1 - (a_7^2 - 14) = {}", weil);
    println!("commutator pairs over F_49: {}, sent to O: {}", n49 * n49, comm_o);
    println!("Frobenius fixes O: {}; adds on {} of {} pairs", yn(frob(None).is_none()), frob_adds, n49 * n49);
    println!("points Frobenius fixes: {}, the points over F_7: {}", fixed, n7e);
    println!("phi^2 - a_7 phi + 7 sends every point over F_49 to O: {}", yn(char_poly));
    println!("psi(Q) = -Q + (3, 5): psi(O) = ({}, {}); adds on {} of {} pairs", (pso.0).0, (pso.1).0, psi_adds, n7e * n7e);
    println!("h = psi - psi(O) adds on {} of {} pairs; h is Q -> -Q: {}", h_adds, n7e * n7e, yn(h_is_neg));
    println!("affine group over F_7: {} maps, {} pairs, {} commute", n7, n7 * n7, c7);
    println!("conjugacy classes {}; classes x maps = {}", k7, k7 * n7);
    println!("commutators of the affine group over F_7: {} maps, {:?}", im7.len(), im7);
    println!("z -> 2z after z -> z + 1: {:?}, i.e. {}", compose(two_z, plus_one, P), show(compose(two_z, plus_one, P)));
    println!("z -> z + 1 after z -> 2z: {:?}, i.e. {}", compose(plus_one, two_z, P), show(compose(plus_one, two_z, P)));
    let bracket = compose(compose(two_z, plus_one, P), compose(aff_inv(two_z, P), aff_inv(plus_one, P), P), P);
    println!("commutator of 2z and z + 1: {:?}, i.e. {}", bracket, show(bracket));
    println!("G_m x E over F_7: {} x {} = {} points; over F_49: {} x {} = {}",
             P - 1, n7e, (P - 1) * n7e, P * P - 1, n49, (P * P - 1) * n49);
    println!("break 1, A^1 not complete: f = xy has fibre y = 0 of size {}, fibre y = 1 of size {}",
             fibre0.len(), fibre1.len());
    println!("break 2, not connected: the finite group z -> az + b over F_3 has {} points, {} of {} pairs commute",
             n3, c3, n3 * n3);
    println!("break 3, G_a not complete: x -> x^2 fixes 0, but (1 + 1)^2 = {}, 1^2 + 1^2 = {}",
             (1 + 1) * (1 + 1) % P, (1 * 1 + 1 * 1) % P);
    println!("break 4, affine group over F_7: {} pairs do not commute", n7 * n7 - c7);
    assert!(n49 == weil && weil == 63 && n7e == 7);                  // count two ways
    assert!(comm_o == n49 * n49);                                    // rigidity: all commutators O
    assert!(frob_adds == n49 * n49 && fixed == n7e);                 // Frobenius is additive
    assert!(char_poly && psi_adds == 0 && h_adds == 49 && h_is_neg);
    assert!(c7 == k7 * n7 && c7 == 294 && c3 == k3 * n3 && c3 == 18); // Burnside count, two roads
    assert!(im7 == (0..P).map(|b| (1, b)).collect::<Vec<A>>());      // commutators: translations
    assert!(compose(two_z, plus_one, P) == (2, 2) && compose(plus_one, two_z, P) == (2, 1) && bracket == (1, 1));   // by hand
    println!("ALL CHECKS PASS");
}

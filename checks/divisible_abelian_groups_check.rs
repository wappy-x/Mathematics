// Divisible abelian groups -- the same check as the Python, in Rust.  No crates.
// A member of Q/Z is an exact fraction (num, den) in [0, 1), added mod 1.
// Roads: Bezout's formula for the p-parts against a search over all triples; a
// division formula against a search for n-th parts; members of order p against
// p^r - 1; and the Zorn proof's one step, done on Q/Z + Z.
use std::collections::{HashMap, HashSet};
use std::f64::consts::PI;

type Q = (i64, i64);                        // (num, den), den > 0, lowest terms
const N: i64 = 360;                         // the window: a/360 for a = 0..359

fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn fr(n: i64, d: i64) -> Q { let g = gcd(n, d).max(1) * d.signum(); (n / g, d / g) }
fn m1(x: Q) -> Q { fr(x.0.rem_euclid(x.1), x.1) }                 // reduce mod 1
fn add(x: Q, y: Q) -> Q { fr(x.0 * y.1 + y.0 * x.1, x.1 * y.1) }
fn sub(x: Q, y: Q) -> Q { add(x, (-y.0, y.1)) }
fn mul(k: i64, x: Q) -> Q { fr(k * x.0, x.1) }
fn div(x: Q, k: i64) -> Q { fr(x.0, x.1 * k) }
fn show(x: Q) -> String { if x.1 == 1 { format!("{}", x.0) } else { format!("{}/{}", x.0, x.1) } }
fn yn(claim: bool) -> &'static str { if claim { "yes" } else { "no" } }

fn inverse(a: i64, m: i64) -> i64 {         // a^-1 mod m, extended Euclid written out
    let (mut r0, mut r1, mut s0, mut s1) = (a.rem_euclid(m), m, 1i64, 0i64);
    while r1 != 0 {
        let q = r0 / r1;
        (r0, r1, s0, s1) = (r1, r0 - q * r1, s1, s0 - q * s1);
    }
    s0.rem_euclid(m)
}

fn prime_powers(mut n: i64) -> Vec<(i64, i64)> {    // n as (p, p^k), trial division
    let (mut out, mut p) = (Vec::new(), 2);
    while n > 1 {
        if n % p == 0 {
            let mut q = 1;
            while n % p == 0 { n /= p; q *= p }
            out.push((p, q));
        }
        p += 1;
    }
    out
}

fn p_parts(x: Q) -> [Q; 3] {                // road one: x_p = (m u) x, m = n / p^k, m u = 1 mod p^k
    let mut out = [(0, 1); 3];
    for (p, q) in prime_powers(x.1) {
        let m = x.1 / q;
        let i = [2, 3, 5].iter().position(|&r| r == p).unwrap();
        out[i] = m1(mul(m * inverse(m, q), x));
    }
    out
}

fn z(x: Q) -> (f64, f64) {                  // the root of unity e^(2 pi i x)
    let t = 2.0 * PI * x.0 as f64 / x.1 as f64;
    (t.cos(), t.sin())
}
fn cmul(a: (f64, f64), b: (f64, f64)) -> (f64, f64) { (a.0 * b.0 - a.1 * b.1, a.0 * b.1 + a.1 * b.0) }
fn cdist(a: (f64, f64), b: (f64, f64)) -> f64 { ((a.0 - b.0).powi(2) + (a.1 - b.1).powi(2)).sqrt() }

fn complements(add4: fn(usize, usize) -> usize, h: &HashSet<usize>) -> usize {
    let all: HashSet<usize> = (0..4).collect();
    let subs: Vec<HashSet<usize>> = (0..16usize)
        .map(|m| (0..4).filter(|e| m >> e & 1 == 1).collect::<HashSet<usize>>())
        .filter(|s| s.contains(&0) && s.iter().all(|&u| s.iter().all(|&v| s.contains(&add4(u, v)))))
        .collect();
    subs.iter().filter(|s| s.intersection(h).count() == 1
        && s.iter().flat_map(|&u| h.iter().map(move |&v| add4(u, v))).collect::<HashSet<usize>>() == all).count()
}

fn main() {
    let window: Vec<Q> = (0..N).map(|a| fr(a, N)).collect();
    let mut by_sum: HashMap<Q, Vec<[Q; 3]>> = HashMap::new();       // road two: every triple
    for a2 in 0..8 { for a3 in 0..9 { for a5 in 0..5 {
        let t = [fr(a2, 8), fr(a3, 9), fr(a5, 5)];
        by_sum.entry(m1(add(add(t[0], t[1]), t[2]))).or_default().push(t);
    } } }
    let once = by_sum.len() == window.len() && window.iter().all(|x| by_sum.get(x).map_or(false, |v| v.len() == 1));
    let same = window.iter().all(|&x| by_sum.get(&x).map_or(false, |v| v[0] == p_parts(x)));
    println!("window a/{}: 8 x 9 x 5 = {} triples of 2-, 3-, 5-parts hit each member once: {}", N, by_sum.len(), yn(once));
    println!("Bezout's formula gives the same three parts for all {}: {}", N, yn(same));
    for x in [fr(1, 6), fr(7, 12)] {
        let parts: Vec<String> = p_parts(x).iter().filter(|y| y.0 != 0).map(|&y| show(y)).collect();
        let total = p_parts(x).iter().fold((0, 1), |s, &y| add(s, y));
        let steps: Vec<String> = prime_powers(x.1).iter().map(|&(p, q)| { let (m, u) = (x.1 / q, inverse(x.1 / q, q));
            format!("{}-part: m = {}, u = {}, {} x {} = {}", p, m, u, m * u, show(x), show(mul(m * u, x))) }).collect();
        println!("{} = {} mod 1 (sum {}); {}", show(x), parts.join(" + "), show(total), steps.join("; "));
    }
    let mut hits: HashMap<(i64, i64, Q), Vec<Q>> = HashMap::new();  // road two: search n y = x, y = b/(kNn)
    for k in 1..3i64 { for n in 1..7i64 { for b in 0..k * n * N {
        let y = fr(b, k * n * N);
        hits.entry((k, n, m1(mul(n, y)))).or_default().push(y);
    } } }
    let sols = |k: i64, n: i64, x: Q| hits.get(&(k, n, x)).cloned().unwrap_or_default();
    let counts = (1..7i64).all(|n| window.iter().all(|&x| sols(1, n, x).len() as i64 == n));
    let formula = (1..7i64).all(|n| window.iter().all(|&x| sols(1, n, x).contains(&div(x, n))));
    let no_more = (1..7i64).all(|n| window.iter().all(|&x| sols(2, n, x) == sols(1, n, x)));
    println!("n y = x searched over y = b/({}n): exactly n solutions for every member, n = 1..6: {}; x/n among them: {}", N, yn(counts), yn(formula));
    println!("the wider search over y = b/({}n) finds no other solution: {}", 2 * N, yn(no_more));
    let doubles = (0..N).map(|a| 2 * a % N).collect::<HashSet<i64>>().len() as i64;
    println!("inside Z mod {} alone, members that are doubles: {} of {}", N, doubles, N);
    let order_p: Vec<i64> = [2i64, 3, 5, 7].iter().map(|&p| (1..p * p).filter(|a| p * a % (p * p) == 0).count() as i64).collect();
    println!("members of order p in Q/Z, p = 2, 3, 5, 7: {:?}, so r_p = 1 each", order_p);
    let pairs = (0..9).flat_map(|a| (0..9).map(move |b| (a, b)))
        .filter(|&(a, b)| (a, b) != (0, 0) && 3 * a % 9 == 0 && 3 * b % 9 == 0).count() as i64;
    println!("members of order 3 in Z(3^inf) + Z(3^inf): {} = 3^2 - 1, so r_3 = 2", pairs);

    let w12: Vec<Q> = (0..12).map(|a| fr(a, 12)).collect();
    let hom = w12.iter().all(|&x| w12.iter().all(|&y| cdist(z(m1(add(x, y))), cmul(z(x), z(y))) < 1e-12));
    let distinct = w12.iter().map(|&x| { let (re, im) = z(x); ((re * 1e9).round() as i64, (im * 1e9).round() as i64) })
        .collect::<HashSet<(i64, i64)>>().len();
    println!("12th roots of unity: {} distinct, z(x + y) = z(x) z(y) for all 144 pairs: {}", distinct, yn(hom));
    let w = z(fr(1, 6));
    let near = cdist(cmul(z(fr(1, 2)), z(fr(2, 3))), w) < 1e-12;
    println!("z(1/6) = {:.12} + {:.12}i, and z(1/2) z(2/3) agrees to 1e-12: {}", w.0, w.1, yn(near));

    let (c, b): ((Q, i64), (Q, i64)) = ((fr(1, 3), 2), (fr(0, 1), 1));   // A = Q/Z + Z, D = Q/Z + 0
    let d = m1(sub(mul(2, b.0), c.0));      // 2b = (d, 0) + c with (d, 0) in D
    let dh = div(d, 2);                     // D is divisible: 2 dh = d
    let b2 = (m1(sub(b.0, dh)), b.1);
    let outside = b.1 % c.1 != 0;           // D + C holds only even second entries
    println!("Zorn step: b = (0, 1) outside D + C: {}; 2b - c = ({}, 0) = ({}, 0) mod 1; halve {} to {}",
        yn(outside), show(sub(mul(2, b.0), c.0)), show(d), show(d), show(dh));
    println!("corrected b' = ({}, {}); 2b' = ({}, {}) = ({}, {}) mod 1, in C", show(b2.0), b2.1, show(mul(2, b2.0)), 2 * b2.1, show(m1(mul(2, b2.0))), 2 * b2.1);
    let mut hit_new: HashSet<Q> = HashSet::new();
    for m in -6..7i64 { for k in -12..13i64 {
        let h = m1(add(mul(m, c.0), mul(k, b2.0)));
        if 2 * m + k == 0 && h.0 != 0 { hit_new.insert(h); }
    } }
    let mut hit_old: Vec<Q> = Vec::new();
    for m in -6..7i64 { for j in -6..7i64 {
        let h = m1(mul(m, c.0));
        if 2 * m + j == 0 && h.0 != 0 && !hit_old.contains(&h) { hit_old.push(h) }
    } }
    hit_old.sort_by(|x, y| (x.0 * y.1).cmp(&(y.0 * x.1)));
    let old_s: Vec<String> = hit_old.iter().map(|&h| show(h)).collect();
    println!("<C, b'> meets D in {} nonzero members; <C, b> uncorrected meets D at {}", hit_new.len(), old_s.join(" and "));
    let split = (-6..7i64).any(|k| (m1(mul(k, b2.0)), k * b2.1) == c);
    let other = (-6..7i64).all(|k| (m1(mul(k, b2.0)), k * b2.1) != (fr(0, 1), 1));
    println!("C lies in <(2/3, 1)>, so A = D + <(2/3, 1)> extends C: {}; (0, 1) outside it, a second complement: {}", yn(split), yn(other));

    let mod4 = complements(|u, v| (u + v) % 4, &[0, 2].into_iter().collect());
    let klein = complements(|u, v| u ^ v, &[0, 1].into_iter().collect());
    println!("mistake, a subgroup that is not divisible: {{0, 2}} in Z mod 4 has {} complements ({{0, 1}} in Z mod 2 + Z mod 2 has {})", mod4, klein);
    let s = (m1(add(fr(1, 2), fr(0, 1))), 1 + -1);
    let order_s = (1..100i64).find(|&k| m1(mul(k, s.0)).0 == 0 && k * s.1 == 0).unwrap();
    println!("mistake, infinite order as a subgroup: (1/2, 1) + (0, -1) = ({}, {}), of order {}", show(s.0), s.1, order_s);
    println!("mistake, 2-divisible taken for divisible: 3y = 1 needs y = 1/3, not dyadic; <1/3> meets Z[1/2] at {}", show(mul(3, fr(1, 3))));
    let (mut gen, mut frontier): (HashSet<Q>, Vec<Q>) = ([fr(0, 1)].into_iter().collect(), vec![fr(0, 1)]);
    while let Some(x) = frontier.pop() {
        for g in [fr(1, 8), fr(1, 9), fr(1, 5)] {
            let y = m1(add(x, g));
            if gen.insert(y) { frontier.push(y) }
        }
    }
    println!("mistake, Q/Z taken as finitely generated: 1/8, 1/9, 1/5 generate {} members; 1/7 among them: {}", gen.len(), yn(gen.contains(&fr(1, 7))));
    println!("mistake, order-3 count read as copies: {} members of order 3, but 2 Prufer copies", pairs);

    assert!(once && same && p_parts(fr(1, 6)) == [fr(1, 2), fr(2, 3), fr(0, 1)]);   // two roads, one split
    assert!(counts && formula && no_more && doubles == N / 2);                     // search against formula
    assert!(order_p == vec![1, 2, 4, 6] && pairs == 3 * 3 - 1);
    assert!(hom && distinct == 12 && near && outside);
    assert!(m1(mul(2, b2.0)) == c.0 && hit_new.is_empty() && hit_old == vec![fr(1, 3), fr(2, 3)] && split && other);
    assert!(mod4 == 0 && klein == 2 && order_s == 2 && gen.len() as i64 == N && !gen.contains(&fr(1, 7)));
    println!("ALL CHECKS PASS");
}

// Quaternion algebras over Q -- the same check as quaternion_algebras_over_the_rationals_check.py.
// Standard library only, no crates.  Integer quaternions in (a, b)_Q; reduced trace and norm
// three ways; Hilbert symbols by formula against a search mod p^N; ramification sets.
use std::collections::{BTreeMap, BTreeSet, HashSet};
type Q = [i64; 4];
const E: [Q; 4] = [[1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 1, 0], [0, 0, 0, 1]];

fn mul(x: Q, y: Q, a: i64, b: i64) -> Q {          // i^2 = a, j^2 = b, k = ij = -ji
    [x[0]*y[0] + a*x[1]*y[1] + b*x[2]*y[2] - a*b*x[3]*y[3], x[0]*y[1] + x[1]*y[0] - b*x[2]*y[3] + b*x[3]*y[2],
     x[0]*y[2] + x[2]*y[0] + a*x[1]*y[3] - a*x[3]*y[1], x[0]*y[3] + x[3]*y[0] + x[1]*y[2] - x[2]*y[1]]
}
fn conj(x: Q) -> Q { [x[0], -x[1], -x[2], -x[3]] }
fn nrd(x: Q, a: i64, b: i64) -> i64 { x[0]*x[0] - a*x[1]*x[1] - b*x[2]*x[2] + a*b*x[3]*x[3] }
fn det(m: &Vec<Vec<i64>>) -> i64 {                  // cofactor expansion along the top row
    if m.len() == 1 { return m[0][0]; }
    (0..m.len()).map(|c| {
        let minor: Vec<Vec<i64>> = m[1..].iter().map(|r| [&r[..c], &r[c + 1..]].concat()).collect();
        (if c % 2 == 0 { 1 } else { -1 }) * m[0][c] * det(&minor)
    }).sum()
}
fn left(x: Q, a: i64, b: i64) -> Vec<Vec<i64>> {    // 4 by 4 matrix of q -> x q
    let cols: Vec<Q> = E.iter().map(|&e| mul(x, e, a, b)).collect();
    (0..4).map(|r| (0..4).map(|c| cols[c][r]).collect()).collect()
}
fn tup(x: Q) -> String { format!("({}, {}, {}, {})", x[0], x[1], x[2], x[3]) }
fn strip(mut n: i64, p: i64) -> (i64, i64) { let mut e = 0; while n % p == 0 { n /= p; e += 1; } (e, n) }
fn powmod(mut b: i64, mut e: i64, m: i64) -> i64 {
    let mut r = 1; b = b.rem_euclid(m);
    while e > 0 { if e & 1 == 1 { r = r * b % m; } b = b * b % m; e >>= 1; }
    r
}
fn leg(u: i64, p: i64) -> i64 { if powmod(u, (p - 1) / 2, p) == 1 { 1 } else { -1 } }   // Euler's criterion
fn hilbert(a: i64, b: i64, v: i64, odd_rule_at_2: bool) -> i64 {   // v = 0 means the real place
    if v == 0 { return if a < 0 && b < 0 { -1 } else { 1 }; }
    let (al, u) = strip(a, v); let (be, w) = strip(b, v);
    if v == 2 && !odd_rule_at_2 {
        let e = (u - 1).div_euclid(2) * (w - 1).div_euclid(2) + al * ((w*w - 1) / 8) + be * ((u*u - 1) / 8);
        return if e.rem_euclid(2) == 1 { -1 } else { 1 };
    }
    let s = if (al * be * ((v - 1) / 2)) % 2 == 1 { -1 } else { 1 };
    s * (if be % 2 == 1 { leg(u, v) } else { 1 }) * (if al % 2 == 1 { leg(w, v) } else { 1 })
}
fn search(a: i64, b: i64, p: i64) -> i64 {         // primitive z^2 = a x^2 + b y^2 mod p^N (a, b squarefree)
    let m = p.pow(if p == 2 { 5 } else { 3 });
    let anyz: HashSet<i64> = (0..m).map(|z| z * z % m).collect();
    let unitz: HashSet<i64> = (0..m).filter(|z| z % p != 0).map(|z| z * z % m).collect();
    for x in 0..m { for y in 0..m {
        let r = (a*x*x + b*y*y).rem_euclid(m);
        if (if x % p != 0 || y % p != 0 { &anyz } else { &unitz }).contains(&r) { return 1; }
    } }
    -1
}
fn primes(n: i64) -> Vec<i64> { (2..=n.abs()).filter(|&p| n % p == 0 && (2..p).all(|q| p % q != 0)).collect() }
fn places(a: i64, b: i64) -> Vec<i64> { let mut v = vec![0]; v.extend(primes(2 * a * b)); v }
fn ram_r(a: i64, b: i64, odd2: bool) -> Vec<i64> { places(a, b).into_iter().filter(|&v| hilbert(a, b, v, odd2) == -1).collect() }
fn ram(a: i64, b: i64) -> Vec<i64> { ram_r(a, b, false) }
fn name(s: &[i64]) -> String {
    let parts: Vec<String> = s.iter().map(|&v| if v == 0 { "inf".to_string() } else { v.to_string() }).collect();
    format!("{{{}}}", parts.join(", "))
}
fn disc(s: &[i64]) -> i64 { s.iter().map(|&v| if v == 0 { 1 } else { v }).product() }
fn isq(n: i64) -> bool { let r = (n as f64).sqrt() as i64; (r - 1..=r + 1).any(|t| t >= 0 && t * t == n) }

fn main() {
    println!("norm and trace of x = 1 + 2i + 3j + 4k");
    let (x, y): (Q, Q) = ([1, 2, 3, 4], [2, -1, 1, 0]);
    for (a, b) in [(-1, -1), (-1, -3)] {
        let (n, xc, l) = (nrd(x, a, b), mul(x, conj(x), a, b), left(x, a, b));
        let q = mul(x, x, a, b);
        let quad: Q = [q[0] - 2*x[0] + n, q[1] - 2*x[1], q[2] - 2*x[2], q[3] - 2*x[3]];
        println!("  ({}, {}): trd {}, nrd {}, x x* {}, trace L {}, det L {}", a, b, x[0] + conj(x)[0], n, tup(xc),
                 (0..4).map(|i| l[i][i]).sum::<i64>(), det(&l));
        let (xy, yx) = (mul(x, y, a, b), mul(y, x, a, b));
        println!("    x^2 - trd x + nrd = {}, nrd(y) {}, nrd(xy) {}, trd(xy - yx) {}", tup(quad), nrd(y, a, b), nrd(xy, a, b), 2 * (xy[0] - yx[0]));
        assert!(xc == [n, 0, 0, 0] && det(&l) == n * n && quad == [0, 0, 0, 0]);
        assert!(nrd(xy, a, b) == n * nrd(y, a, b) && xy[0] == yx[0] && xy != yx);
    }
    for r in 0..4 { for s in 0..4 { for t in 0..4 {
        assert!(mul(mul(E[r], E[s], -2, -5), E[t], -2, -5) == mul(E[r], mul(E[s], E[t], -2, -5), -2, -5), "associative on the basis");
    } } }

    println!("Hilbert symbols, formula / search, at each place that can ramify");
    for (a, b) in [(-1, -1), (-1, -3), (-1, 3), (-2, -5), (-1, -2), (1, 7)] {
        let mut row: Vec<String> = vec![];
        for v in places(a, b) {
            let f = hilbert(a, b, v, false);
            let s = if v == 0 { if a < 0 && b < 0 { -1 } else { 1 } } else { search(a, b, v) };
            assert!(f == s, "{} {} {}", a, b, v);
            row.push(format!("{}: {:+}/{:+}", if v == 0 { "inf".to_string() } else { v.to_string() }, f, s));
        }
        let s = ram(a, b); let kind = if s.contains(&0) { "definite" } else { "indefinite" };
        println!("  ({}, {})  {}  -> ram {}, disc {}, {}", a, b, row.join("  "), name(&s), disc(&s), kind);
    }
    let jk: Q = [0, 0, 1, 1];                       // j + k inside (-1, -1)
    let (p1, p2) = (mul(E[1], jk, -1, -1), mul(jk, E[1], -1, -1));
    println!("(-1, -2) inside (-1, -1): (j + k)^2 = {}  i(j+k) + (j+k)i = {}", tup(mul(jk, jk, -1, -1)),
             tup([p1[0] + p2[0], p1[1] + p2[1], p1[2] + p2[2], p1[3] + p2[3]]));
    assert!(mul(jk, jk, -1, -1) == [-2, 0, 0, 0] && ram(-1, -2) == ram(-1, -1) && ram(-1, -1) == vec![0, 2] && ram(-1, -3) == vec![0, 3]);
    println!("(1, 3): (1 + i)(1 - i) = {}", tup(mul([1, 1, 0, 0], [1, -1, 0, 0], 1, 3)));

    let mut sf: Vec<i64> = (-30..=30).filter(|&n| n != 0 && (2..6).all(|p| n % (p * p) != 0)).collect();
    sf.sort_by_key(|&n| (n.abs(), n));
    let (mut count, mut sets, mut first) = (BTreeMap::new(), BTreeSet::new(), BTreeMap::new());
    let (mut split_ok, mut odd) = (0, 0);
    for &a in &sf { for &b in &sf {
        let s = ram(a, b);
        *count.entry(s.len()).or_insert(0) += 1; sets.insert(s.clone());
        first.entry(s.clone()).or_insert((a, b)); odd += s.len() % 2;
        let sol = (0..31i64).any(|u| (0..31i64).any(|w| (u != 0 || w != 0) && a*u*u + b*w*w >= 0 && isq(a*u*u + b*w*w)));
        if sol == s.is_empty() { split_ok += 1; }
    } }
    let n2 = sf.len() * sf.len(); let g = |k: usize| *count.get(&k).unwrap_or(&0);
    println!("pairs a, b squarefree in [-30, 30]: {}; ramified places 0/2/4: {}/{}/{}; odd: {}", n2, g(0), g(2), g(4), odd);
    println!("  empty set <-> rational zero of z^2 = a u^2 + b w^2 found: {} of {}", split_ok, n2);
    println!("  distinct ramification sets: {}", sets.len());
    assert!(odd == 0 && split_ok == n2 && count.values().sum::<usize>() == n2);
    println!("first algebra found for each set");
    for s in [vec![0, 2], vec![0, 3], vec![0, 5], vec![0, 7], vec![2, 3], vec![2, 5], vec![3, 5], vec![0, 2, 3, 5]] {
        let (a, b) = first[&s];
        println!("  {:18} ({}, {})  disc {}", name(&s), a, b, disc(&s));
    }

    println!("what breaks");
    println!("  odd-prime rule at 2 for (-1, -1): ram {}", name(&ram_r(-1, -1, true)));
    let only_ab: Vec<i64> = primes(-1 * -1).into_iter().filter(|&v| hilbert(-1, -1, v, false) == -1).collect();
    println!("  only primes dividing ab for (-1, -1): ram {}", name(&only_ab));
    println!("  disc as |ab| for (-2, -5): {}  true disc {}", (-2i64 * -5).abs(), disc(&ram(-2, -5)));
    println!("  det of left multiplication as the norm of x: {}  nrd {}", det(&left(x, -1, -1)), nrd(x, -1, -1));
    assert!(ram_r(-1, -1, true).len() == 1);
    println!("try");
    for (a, b) in [(-1, -7), (2, 5), (-3, -3)] { println!("  ({}, {}): ram {}, disc {}", a, b, name(&ram(a, b)), disc(&ram(a, b))); }
    println!("  nrd(1 + i + j + k) in (-1, -1): {}  in (-1, 3): {}", nrd([1, 1, 1, 1], -1, -1), nrd([1, 1, 1, 1], -1, 3));
    println!("ALL CHECKS PASS");
}

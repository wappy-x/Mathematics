// Torsion-free abelian groups and Baer-Specker -- the same check in Rust, std
// only, with a small exact fraction type.  Roads: heights by brute division
// against the formula; isomorphism by Baer's type test against a brute search
// for a multiplier; rank by elimination against minors; then the product of
// Z/p and the sequences behind Baer-Specker.
const INF: i64 = 1_000_000;
const TOP: i64 = 40;
const PRIMES: [i128; 15] = [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47];

#[derive(Clone, Copy, PartialEq)]
struct Q { n: i128, d: i128 }               // lowest terms, d > 0
fn gcd(a: i128, b: i128) -> i128 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn q(n: i128, d: i128) -> Q { let g = gcd(n, d).max(1) * d.signum(); Q { n: n / g, d: d / g } }
fn add(a: Q, b: Q) -> Q { q(a.n.checked_mul(b.d).unwrap() + b.n * a.d, a.d.checked_mul(b.d).unwrap()) }
fn mul(a: Q, b: Q) -> Q { q(a.n.checked_mul(b.n).unwrap(), a.d.checked_mul(b.d).unwrap()) }
fn div(a: Q, b: Q) -> Q { q(a.n * b.d, a.d * b.n) }
fn fs(a: Q) -> String { if a.d == 1 { format!("{}", a.n) } else { format!("{}/{}", a.n, a.d) } }

fn v(p: i128, mut n: i128) -> i64 { let mut k = 0; while n % p == 0 { n /= p; k += 1 } k }
// A subgroup of Q holding 1: (value at every other prime, exceptions).
fn group(g: usize) -> (i64, Vec<(i128, i64)>) { match g { 0 => (0, vec![]), 1 => (0, vec![(2, 1)]),
    2 => (0, vec![(2, INF)]), 3 => (0, vec![(3, INF)]), 4 => (0, vec![(2, INF), (3, INF)]), _ => (1, vec![]) } }
const NAMES: [&str; 6] = ["Z", "(1/2)Z", "Z[1/2]", "Z[1/3]", "Z[1/6]", "S"];
fn cap(g: usize, p: i128) -> i64 { let (d, ex) = group(g); ex.iter().find(|e| e.0 == p).map(|e| e.1).unwrap_or(d) }
fn show(h: i64) -> String { if h >= TOP { "inf".into() } else { h.to_string() } }

fn member(g: usize, x: Q) -> bool {         // read the denominator prime by prime
    let (mut n, mut p) = (x.d, 2);
    while n > 1 {
        if n % p == 0 { if v(p, n) > cap(g, p) { return false } while n % p == 0 { n /= p } }
        p += 1;
    }
    true
}
fn height_brute(g: usize, x: Q, p: i128) -> i64 {          // road one: divide until it fails
    let mut k = 0; while k < TOP && member(g, div(x, q(p.pow(k as u32 + 1), 1))) { k += 1 } k
}
fn height_formula(g: usize, x: Q, p: i128) -> i64 {        // road two: cap(p) + v_p(x)
    let c = cap(g, p); if c == INF { INF } else { c + v(p, x.n) - v(p, x.d) }
}
fn same_type(a: usize, b: usize) -> bool {
    let (da, ea) = group(a); let (db, eb) = group(b);
    if da != db { return false }              // then they differ at infinitely many primes
    ea.iter().chain(eb.iter()).all(|e| (cap(a, e.0) == INF) == (cap(b, e.0) == INF))
}
fn gens(g: usize, ps: &[i128]) -> Vec<Q> {
    let mut out = vec![q(1, 1)]; for &p in ps { for k in 1..=cap(g, p).min(4) { out.push(q(1, p.pow(k as u32))) } } out
}
fn search(a: usize, b: usize, ps: &[i128]) -> Option<Q> {
    let mut best: Option<Q> = None;
    for code in 0..5usize.pow(ps.len() as u32) {
        let (mut r, mut c) = (q(1, 1), code);
        for i in (0..ps.len()).rev() {
            let e = (c % 5) as i32 - 2; c /= 5;
            r = if e >= 0 { mul(r, q(ps[i].pow(e as u32), 1)) } else { mul(r, q(1, ps[i].pow((-e) as u32))) };
        }
        if gens(a, ps).iter().all(|&x| member(b, mul(r, x))) && gens(b, ps).iter().all(|&x| member(a, div(x, r))) {
            if best.map_or(true, |bb| (r.n + r.d, r.n) < (bb.n + bb.d, bb.n)) { best = Some(r) }
        }
    }
    best
}
fn rank_elim(rows: &Vec<Vec<Q>>) -> usize {
    let (mut m, mut r) = (rows.clone(), 0);    // Gaussian elimination over Q
    for c in 0..m[0].len() {
        let piv = match (r..m.len()).find(|&i| m[i][c].n != 0) { Some(i) => i, None => continue };
        m.swap(r, piv);
        for i in 0..m.len() {
            if i != r && m[i][c].n != 0 {
                let f = div(m[i][c], m[r][c]);
                m[i] = (0..m[i].len()).map(|j| add(m[i][j], mul(q(-1, 1), mul(f, m[r][j])))).collect();
            }
        }
        r += 1;
    }
    r
}
fn det(m: &Vec<Vec<Q>>) -> Q {
    if m.len() == 1 { return m[0][0] } let mut s = q(0, 1);
    for j in 0..m.len() {
        let minor: Vec<Vec<Q>> = m[1..].iter().map(|row| [&row[..j], &row[j + 1..]].concat()).collect();
        let t = mul(m[0][j], det(&minor));
        s = add(s, if j % 2 == 0 { t } else { mul(q(-1, 1), t) });
    }
    s
}
fn combos(n: usize, k: usize) -> Vec<Vec<usize>> {
    if k == 0 { return vec![vec![]] }
    let mut out = vec![]; for last in (k - 1)..n { for mut c in combos(last, k - 1) { c.push(last); out.push(c) } } out.sort(); out
}
fn rank_minors(rows: &Vec<Vec<Q>>) -> usize {
    for k in (1..=rows.len().min(rows[0].len())).rev() {
        for ri in combos(rows.len(), k) { for ci in combos(rows[0].len(), k) {
            let sub: Vec<Vec<Q>> = ri.iter().map(|&i| ci.iter().map(|&j| rows[i][j]).collect()).collect();
            if det(&sub).n != 0 { return k }
        } }
    }
    0
}
fn yn(b: bool) -> &'static str { if b { "yes" } else { "no" } }
fn main() {
    println!("height of 1 at primes 2 3 5 7 11 13 (inf: divisible by every power)");
    for g in 0..6 {
        let row: Vec<String> = PRIMES[..6].iter().map(|&p| format!("{:>3}", show(cap(g, p).min(TOP)))).collect();
        println!("  {:7} {}", NAMES[g], row.join(" "));
    }
    let samples = [(0, q(12, 1)), (1, q(5, 2)), (2, q(3, 4)), (3, q(2, 9)), (5, q(10, 7))];
    let mut agree = true;
    for &(g, x) in &samples {
        let hb: Vec<i64> = PRIMES[..4].iter().map(|&p| height_brute(g, x, p)).collect();
        let hf: Vec<i64> = PRIMES[..4].iter().map(|&p| height_formula(g, x, p)).collect();
        agree &= hb.iter().zip(&hf).all(|(&b, &f)| b == f || (f == INF && b == TOP));
        let hs: Vec<String> = hb.iter().map(|&h| show(h)).collect();
        println!("heights of {} in {} at 2 3 5 7: {}", fs(x), NAMES[g], hs.join(" "));
    }
    println!("brute division agrees with cap + v_p(x) on every sample: {}", yn(agree));
    println!("pairs: Baer's type test | brute multiplier search on primes 2, 3, 5, 7");
    let mut clash: Vec<(usize, usize)> = vec![];
    for a in 0..6 { for b in a + 1..6 {
        let (t, r) = (same_type(a, b), search(a, b, &PRIMES[..4]));
        if t != r.is_some() { clash.push((a, b)) }
        println!("  {} ~ {}: type {} | multiplier {}", NAMES[a], NAMES[b], if t { "same" } else { "different" },
                 r.map_or("none".to_string(), fs));
    } }
    let cs: Vec<String> = clash.iter().map(|&(a, b)| format!("('{}', '{}')", NAMES[a], NAMES[b])).collect();
    println!("pairs where the two roads disagree: [{}]", cs.join(", "));
    let prim: Vec<i128> = (0..16).map(|m| PRIMES[..m].iter().try_fold(1i128, |a, &p| a.checked_mul(p)).unwrap()).collect();
    let (fake13, r47) = (search(0, 5, &PRIMES[..6]), q(1, prim[15]));   // a search to 13; the candidate to 47, tested
    let ok47 = gens(0, &PRIMES).iter().all(|&x| member(5, mul(r47, x))) && gens(5, &PRIMES).iter().all(|&x| member(0, div(x, r47)));
    println!("multiplier faking S ~ Z: search on primes up to 13 finds {}; {} passes on primes up to 47: {}", fake13.map_or("none".to_string(), fs), fs(r47), yn(ok47));
    let qq = |rows: Vec<Vec<(i128, i128)>>| -> Vec<Vec<Q>> { rows.iter().map(|r| r.iter().map(|&(n, d)| q(n, d)).collect()).collect() };
    let ex = [("1, 1/2, 1/4, 1/8 in Z[1/2]", qq(vec![vec![(1, 1)], vec![(1, 2)], vec![(1, 4)], vec![(1, 8)]])),
              ("1, sqrt2, 3+2sqrt2 in Z[sqrt2]", qq(vec![vec![(1, 1), (0, 1)], vec![(0, 1), (1, 1)], vec![(3, 1), (2, 1)]])),
              ("(1,2,3), (4,5,6), (7,8,9) in Z^3", qq((0..3).map(|i| (1..4).map(|j| (3 * i + j, 1)).collect()).collect()))];
    let ranks: Vec<(usize, usize)> = ex.iter().map(|(_, m)| (rank_elim(m), rank_minors(m))).collect();
    for ((name, _), (re, rm)) in ex.iter().zip(&ranks) { println!("rank of {}: elimination {}, minors {}", name, re, rm) }
    let qs = &PRIMES[..10];
    let y: Vec<i128> = qs.iter().map(|&p| if 6 % p == 0 { 0 } else { (0..p).find(|t| 6 * t % p == 1).unwrap() }).collect();
    let gap: Vec<i128> = qs.iter().zip(&y).filter(|(&p, &t)| (6 * t - 1) % p != 0).map(|(&p, _)| p).collect();
    println!("y with 6y = (1,1,1,...) off a finite set, primes 2..29: {:?}", y);
    println!("6y - (1,1,1,...) is nonzero only at primes {:?}", gap);
    println!("order of (1,...,1) on the first m primes, m = 1..10: {:?}", &prim[1..11]);
    println!("q times every element of Z/q is 0, q up to 29: {}", yn(qs.iter().all(|&p| (0..p).all(|t| p * t % p == 0))));
    let mut x: Vec<i128> = vec![]; let mut f = 1; for n in 1..13 { f *= n; x.push(f) }          // the sequence n!
    let cut = (0..12).find(|&n| x[n..].iter().all(|t| t % 2 == 0)).unwrap();
    let s: Vec<i128> = (0..12).map(|n| if n < cut { x[n] } else { 0 }).collect();
    let half: Vec<i128> = x.iter().zip(&s).map(|(a, b)| (a - b) / 2).collect();
    let vx: Vec<i64> = x.iter().map(|&t| v(2, t)).collect();
    let vh: Vec<String> = half.iter().map(|&t| if t == 0 { "'inf'".into() } else { v(2, t).to_string() }).collect();
    println!("x = n!: {:?}", x);
    println!("2-exponents of x: {:?}; finite part s = {:?}", vx, &s[..cut]);
    println!("(x - s)/2 = {:?}; its 2-exponents [{}]", half, vh.join(", "));
    let mut pats: Vec<Vec<i128>> = (0..1024u32).map(|b| (1..11).map(|n| (((b >> (10 - n)) & 1) as i128) << n).collect()).collect();
    pats.sort(); pats.dedup();
    let in_b2 = pats.iter().filter(|seq| seq.iter().zip(1..11).all(|(&t, n)| t % 2 == 0 && (t == 0 || v(2, t / 2) >= n - 1))).count();
    println!("sequences e_n 2^n, n = 1..10: {} distinct, {} of them in 2H", pats.len(), in_b2);
    let odd: Vec<usize> = (0..24).filter(|&n| (1 - if n < 12 { 1 } else { 0 }) % 2 != 0).map(|n| n + 1).collect();
    println!("mistake, all of Z^N: (1,1,1,...) minus its first 12 places is odd at places {}..{}", odd[0], odd[odd.len() - 1]);

    assert!(agree);
    assert!(clash == vec![(0, 5), (1, 5)]);
    assert!(same_type(0, 1) && search(0, 1, &PRIMES[..4]) == Some(q(1, 2)));
    assert!(fake13 == Some(q(1, prim[6])) && ok47);
    assert!(ranks == vec![(1, 1), (2, 2), (2, 2)]);
    assert!(gap == vec![2, 3] && qs.iter().zip(&y).all(|(&p, &t)| p <= 3 || 6 * t % p == 1));
    assert!(x.iter().zip(&s).all(|(a, b)| (a - b) % 2 == 0) && half[1..].windows(2).all(|w| v(2, w[0]) <= v(2, w[1])));
    assert!(in_b2 == pats.len() && pats.len() == 1024);
    println!("ALL CHECKS PASS");
}

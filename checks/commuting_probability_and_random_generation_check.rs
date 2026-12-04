// Commuting probability and random generation -- the same check as the Python, in Rust.
// No crates.  A permutation is a Vec p: point i goes to p[i].
// Part 1 counts commuting pairs three ways and tests Gustafson's 5/8 bound.
// Part 2 counts pairs generating S_n or A_n: exactly to n = 6, by sampling after.
use std::collections::{BTreeMap, HashSet};
type P = Vec<usize>;

fn mul(p: &P, q: &P) -> P { q.iter().map(|&i| p[i]).collect() }    // do q first, then p
fn closure(gens: &[P], cap: usize) -> Vec<P> {                         // every product of the generators, stopping past cap
    let e: P = (0..gens[0].len()).collect();
    let (mut seen, mut todo) = (HashSet::from([e.clone()]), vec![e]);
    while let Some(x) = todo.pop() {
        if seen.len() > cap { break }
        for g in gens { let y = mul(g, &x); if seen.insert(y.clone()) { todo.push(y) } }
    }
    seen.into_iter().collect()
}
fn cycle_lengths(p: &P) -> Vec<usize> {
    let (mut seen, mut out) = (vec![false; p.len()], vec![]);
    for s in 0..p.len() {
        let (mut k, mut x) = (0, s);
        while !seen[x] { seen[x] = true; x = p[x]; k += 1 }
        if k > 0 { out.push(k) }
    }
    out
}
fn even(p: &P) -> bool { (p.len() - cycle_lengths(p).len()) % 2 == 0 }
fn inv(p: &P) -> P { let mut r = vec![0; p.len()]; for (i, &x) in p.iter().enumerate() { r[x] = i } r }
fn sym(n: usize) -> Vec<P> {                                           // all n! permutations
    if n == 0 { return vec![vec![]] }
    let mut out = vec![];
    for p in sym(n - 1) {
        for pos in 0..n { let mut q = p.clone(); q.insert(pos, n - 1); out.push(q) }
    }
    out.sort(); out
}
fn classes(g: &[P]) -> Vec<usize> {                                    // conjugacy class sizes, by conjugating
    let (mut left, mut out): (HashSet<P>, Vec<usize>) = (g.iter().cloned().collect(), vec![]);
    while let Some(x) = left.iter().next().cloned() {
        let c: HashSet<P> = g.iter().map(|h| mul(&mul(h, &x), &inv(h))).collect();
        for y in &c { left.remove(y); } out.push(c.len());
    }
    out.sort(); out
}
fn orbit0(gens: &[&P]) -> usize {                                      // how many points point 0 can reach
    let (mut seen, mut todo) = (HashSet::from([0usize]), vec![0usize]);
    while let Some(x) = todo.pop() {
        for g in gens { if seen.insert(g[x]) { todo.push(g[x]) } }
    }
    seen.len()
}
fn dec(num: u128, den: u128) -> String {                               // num/den to 4 places, by long division
    let (mut q, mut r) = (0u128, num);
    for _ in 0..4 { q = 10 * q + 10 * r / den; r = 10 * r % den }
    if 2 * r >= den { q += 1 }
    format!("{}.{:04}", q / 10000, q % 10000)
}
fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn frac(a: i64, b: i64) -> String { let g = gcd(a, b); if b / g == 1 { format!("{}", a / g) } else { format!("{}/{}", a / g, b / g) } }
fn fact(n: u128) -> u128 { (1..=n).product() }
fn comb(n: u128, k: u128) -> u128 { (0..k).fold(1, |c, i| c * (n - i) / (i + 1)) }
fn gen_counts(n: usize) -> (u128, u128, u128) {                       // exact: pairs giving S_n, A_n, transitive
    let g = sym(n);
    let mut reps: BTreeMap<Vec<usize>, Vec<usize>> = BTreeMap::new();  // the members of each cycle type
    for (i, p) in g.iter().enumerate() {
        let mut c = cycle_lengths(p); c.sort(); reps.entry(c).or_default().push(i);
    }
    let (mut s, mut a, mut t, full) = (0u128, 0u128, 0u128, fact(n as u128) as usize);
    for cls in reps.values() {                                         // one representative, weighted by class size
        let (w, x) = (cls.len() as u128, &g[cls[0]]);
        for q in &g {
            let m = closure(&[x.clone(), q.clone()], usize::MAX).len();
            if m == full { s += w }
            if m == full / 2 && even(x) && even(q) { a += w }
            if orbit0(&[x, q]) == n { t += w }
        }
    }
    (s, a, t)
}
struct Rng(u64);
impl Rng {
    fn rnd(&mut self, m: u64) -> usize {                               // SplitMix64, reduced to 0 .. m-1
        self.0 = self.0.wrapping_add(0x9E3779B97F4A7C15);
        let mut z = (self.0 ^ (self.0 >> 30)).wrapping_mul(0xBF58476D1CE4E5B9);
        z = (z ^ (z >> 27)).wrapping_mul(0x94D049BB133111EB);
        ((z ^ (z >> 31)) % m) as usize
    }
    fn rperm(&mut self, n: usize) -> P {                               // a uniform shuffle (Fisher-Yates)
        let mut p: P = (0..n).collect(); for i in (1..n).rev() { let j = self.rnd(i as u64 + 1); p.swap(i, j) } p
    }
    fn giant(&mut self, a: &P, b: &P, n: usize) -> bool {              // transitive + a p-cycle, n/2 < p <= n - 3
        if orbit0(&[a, b]) < n { return false }
        let primes: Vec<usize> = (n / 2 + 1..n - 2).filter(|&p| (2..p).all(|d| p % d != 0)).collect();
        let mut slots = vec![a.clone(), b.clone(), a.clone(), b.clone(), a.clone()];
        for step in 0..80 {                                            // product replacement
            let (i, j0) = (self.rnd(5), self.rnd(4)); let j = j0 + (j0 >= i) as usize;
            slots[i] = mul(&slots[i], &slots[j]);
            if step >= 20 && cycle_lengths(&slots[i]).iter().any(|c| primes.contains(c)) { return true }
        }
        false
    }
}
fn main() {
    let alt = |n: usize| -> Vec<P> { sym(n).into_iter().filter(|p| even(p)).collect() };
    let groups: Vec<(&str, Vec<P>)> = vec![("Z/8", closure(&[vec![1, 2, 3, 4, 5, 6, 7, 0]], usize::MAX)),
        ("D4", closure(&[vec![1, 2, 3, 0], vec![0, 3, 2, 1]], usize::MAX)),
        ("Q8", closure(&[vec![1, 2, 3, 0, 5, 6, 7, 4], vec![4, 7, 6, 5, 2, 1, 0, 3]], usize::MAX)),
        ("Pauli", closure(&[vec![4, 5, 6, 7, 0, 1, 2, 3], vec![0, 1, 2, 3, 6, 7, 4, 5], vec![1, 2, 3, 0, 5, 6, 7, 4]], usize::MAX)),
        ("S3", sym(3)), ("D5", closure(&[vec![1, 2, 3, 4, 0], vec![0, 4, 3, 2, 1]], usize::MAX)),
        ("A4", alt(4)), ("S4", sym(4)), ("A5", alt(5)), ("S5", sym(5))];
    println!("group  order  classes  commuting pairs  share  centre  Gustafson (1 + |Z|/|G|)/2");
    let mut share: BTreeMap<&str, (i64, i64)> = BTreeMap::new();
    for (name, g) in &groups {
        let (n, cl) = (g.len() as i64, classes(g));
        let brute = g.iter().map(|a| g.iter().filter(|b| mul(a, b) == mul(b, a)).count()).sum::<usize>() as i64;  // road 1
        let cents: Vec<i64> = g.iter().map(|a| g.iter().filter(|b| mul(a, b) == mul(b, a)).count() as i64).collect();  // road 2
        let z = cl.iter().filter(|&&c| c == 1).count() as i64;
        share.insert(name, (brute, n * n));
        let bound = if z == n { "abelian".to_string() } else { frac(n + z, 2 * n) };
        println!("{:<5}  {:>5}  {:>7}  {:>6} of {:>6}  {:<5}  {:>6}  {}", name, n, cl.len(), brute, n * n, frac(brute, n * n), z, bound);
        assert!(brute == cents.iter().sum::<i64>() && brute == cl.len() as i64 * n);
        let worst = cents.iter().filter(|&&c| c < n).max().copied().unwrap_or(0);
        assert!(z == n || (4 * z <= n && 2 * worst <= n && brute * 2 * n <= n * n * (n + z) && 8 * (n + z) <= 5 * 2 * n));
    }
    assert!(share["D4"].0 * 8 == share["D4"].1 * 5 && share["Q8"].0 * 8 == share["Q8"].1 * 5 && share["Pauli"].0 * 8 == share["Pauli"].1 * 5 && share["Z/8"].0 == share["Z/8"].1);
    let d4 = &groups[1].1;
    let mut cz: Vec<usize> = d4.iter().map(|a| d4.iter().filter(|b| mul(a, b) == mul(b, a)).count()).collect(); cz.sort();
    println!("D4 class sizes {:?} | centraliser sizes {:?}", classes(d4), cz);
    println!("mistake 1, D4 unordered pairs of different moves: {} of {} = {}", (40 - 8) / 2, comb(8, 2), frac(16, 28));
    println!("mistake 2, D4 centre share read as the answer: 2/8 = {}", frac(2, 8));
    println!("mistake 3, Z/8 is abelian: share {}, above 5/8", frac(share["Z/8"].0, share["Z/8"].1));
    let mut tt: Vec<u128> = vec![0, 1];                                // transitive pairs, split by the orbit of point 0
    for n in 2..=20u128 {
        tt.push(fact(n) * fact(n) - (1..n).map(|k| comb(n - 1, k - 1) * tt[k as usize] * fact(n - k) * fact(n - k)).sum::<u128>());
    }
    println!("n   pairs       give S_n  give A_n  giant share  transitive share  1 - 1/n");
    for n in 3..7usize {
        let ((s, a, t), nn) = (gen_counts(n), fact(n as u128) * fact(n as u128));
        println!("{:<2}  {:<10}  {:>8}  {:>8}  {:>11}  {:>16}  {}", n, nn, s, a, dec(s + a, nn), dec(t, nn), dec(n as u128 - 1, n as u128));
        assert!(t == tt[n] && s + a <= t && (n != 5 || (s, a) == (6840, 2280)));
    }
    let g4 = sym(4);
    let full = g4.iter().map(|p| g4.iter().filter(|q| { let m = closure(&[p.clone(), (*q).clone()], usize::MAX).len();
        m == 24 || (m == 12 && even(p) && even(q)) }).count()).sum::<usize>();
    println!("S4, full closure of all 576 pairs: {} give S4 or A4", full);
    let (s4, a4, _) = gen_counts(4); assert!(full as u128 == s4 + a4 && s4 + a4 == 216 + 96);    // all pairs = class-weighted count
    let fix = |n: u128| -> i128 { (1..=n).map(|k| (if k % 2 == 1 { 1 } else { -1 }) * (comb(n, k) * fact(n - k) * fact(n - k)) as i128).sum() };
    let fix_b = g4.iter().map(|p| g4.iter().filter(|q| (0..4).any(|i| p[i] == i && q[i] == i)).count()).sum::<usize>() as i128;
    let n20 = fact(20) * fact(20);
    println!("pairs sharing a fixed point: S4 {} by inclusion-exclusion, {} by testing; S20 share {}, against an intransitive share of {}",
             fix(4), fix_b, dec(fix(20) as u128, n20), dec(n20 - tt[20], n20));
    assert!(fix(4) == fix_b && (fix(20) as u128) < n20 - tt[20]);
    let mut rng = Rng(20261130);
    println!("n   trials  transitive  giant  giant share  exact transitive share  1 - 1/n");
    for n in [8usize, 12, 16, 20] {
        let (mut tr, mut gi, mut big) = (0u128, 0u128, 0u128);
        for _ in 0..2000 {
            let (a, b) = (rng.rperm(n), rng.rperm(n));
            if orbit0(&[&a, &b]) == n { tr += 1 }
            if rng.giant(&a, &b, n) { gi += 1 }                                // road 2 at n = 8: index below 8 forces A8 or S8
            if n == 8 && orbit0(&[&a, &b]) == n && closure(&[a.clone(), b.clone()], 5040).len() > 5040 { big += 1 }
        }
        let nn = fact(n as u128) * fact(n as u128); let p = tt[n] as f64 / nn as f64;
        println!("{:<2}  2000    {:>10}  {:>5}  {:>11}  {:>22}  {}", n, tr, gi, dec(gi, 2000), dec(tt[n], nn), dec(n as u128 - 1, n as u128));
        assert!((tr as f64 / 2000.0 - p).abs() < 4.0 * (p * (1.0 - p) / 2000.0).sqrt());   // within 4 SE
        assert!(gi <= tr && p < 1.0 - 1.0 / n as f64 && (n > 8 || gi == big));  // giant <= transitive
        if n == 8 { println!("n = 8 by closure: {} pairs give more than 5040 members, so A8 or S8", big) }
    }
    println!("ALL CHECKS PASS");
}

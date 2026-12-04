// Nil and prime radicals -- the check behind the card.  std only.
// Finite rings are searched exhaustively; the infinite examples use exact
// integers and fractions.  Nothing used here knows any radical.
use std::collections::{BTreeMap, BTreeSet};
type Set = BTreeSet<u32>;

// kind 0: Z/n.  kind 1: 2 by 2 matrices over F_3, coded a*27 + b*9 + c*3 + d for [[a, b], [c, d]].
struct Ring { kind: u8, n: u32, els: Vec<u32> }
fn dec(x: u32) -> [u32; 4] { [x / 27, x / 9 % 3, x / 3 % 3, x % 3] }
fn enc(m: [u32; 4]) -> u32 { m[0] * 27 + m[1] * 9 + m[2] * 3 + m[3] }
impl Ring {
    fn add(&self, a: u32, b: u32) -> u32 {
        if self.kind == 0 { return (a + b) % self.n; }
        let (x, y) = (dec(a), dec(b));
        enc([0, 1, 2, 3].map(|i| (x[i] + y[i]) % 3))
    }
    fn neg(&self, a: u32) -> u32 {
        if self.kind == 0 { return (self.n - a) % self.n; }
        enc(dec(a).map(|v| (3 - v) % 3))
    }
    fn mul(&self, a: u32, b: u32) -> u32 {
        if self.kind == 0 { return a * b % self.n; }
        let (x, y) = (dec(a), dec(b));
        enc([(0, 0), (0, 1), (2, 0), (2, 1)].map(|(i, j)| (x[i] * y[j] + x[i + 1] * y[j + 2]) % 3))
    }
    fn one(&self) -> u32 { if self.kind == 0 { 1 } else { enc([1, 0, 0, 1]) } }
}
fn span(r: &Ring, gens: &Set) -> Set {
    let mut s: Set = [0].into();
    loop {
        let new: Vec<u32> = s.iter().flat_map(|&x| gens.iter().map(move |&g| (x, g)))
            .map(|(x, g)| r.add(x, g)).filter(|y| !s.contains(y)).collect();
        if new.is_empty() { return s; }
        s.extend(new);
    }
}
fn ideals(r: &Ring, two: bool) -> Vec<Set> {
    let rights: Vec<u32> = if two { r.els.clone() } else { vec![r.one()] };
    let mut found: BTreeSet<Set> = r.els.iter().map(|&a| span(r, &r.els.iter()
        .flat_map(|&x| rights.iter().map(move |&s| (x, s))).map(|(x, s)| r.mul(r.mul(x, a), s)).collect())).collect();
    loop {
        let mut more = vec![];
        for i in &found { for k in &found {
            let u = span(r, &i.union(k).cloned().collect());
            if !found.contains(&u) { more.push(u); }
        } }
        if more.is_empty() { break; }
        found.extend(more);
    }
    let mut v: Vec<Set> = found.into_iter().collect();
    v.sort_by(|a, b| (a.len(), a).cmp(&(b.len(), b)));
    v
}
fn nilpotent(r: &Ring, x: u32) -> bool {
    let mut y = x;
    for _ in 0..r.els.len() { if y == 0 { return true; } y = r.mul(y, x); }
    false
}
fn nil(r: &Ring, i: &Set) -> bool { i.iter().all(|&x| nilpotent(r, x)) }
fn is_prime(r: &Ring, p: &Set) -> bool { // aRb inside P forces a or b in P
    let out: Vec<u32> = r.els.iter().cloned().filter(|a| !p.contains(a)).collect();
    !out.is_empty() && out.iter().all(|&a| out.iter().all(|&b|
        r.els.iter().any(|&t| !p.contains(&r.mul(r.mul(a, t), b)))))
}
fn completely_prime(r: &Ring, p: &Set) -> bool { // the wrong, elementwise test
    let out: Vec<u32> = r.els.iter().cloned().filter(|a| !p.contains(a)).collect();
    !out.is_empty() && out.iter().all(|&a| out.iter().all(|&b| !p.contains(&r.mul(a, b))))
}
fn meet(r: &Ring, sets: &[Set]) -> Set {
    r.els.iter().cloned().filter(|x| sets.iter().all(|s| s.contains(x))).collect()
}
fn name(r: &Ring, s: &Set) -> String { // Z/n: an ideal by its generator
    if r.kind == 0 { return format!("({})", s.iter().cloned().find(|&x| x > 0).unwrap_or(0)); }
    let t2 = |f: &dyn Fn([u32; 4]) -> bool| -> Set { (0..81).filter(|&x| dec(x)[2] == 0 && f(dec(x))).collect() };
    if *s == [0].into() { return "(0)".into(); }
    if *s == t2(&|m| m[0] == 0 && m[3] == 0) { return "[[0, *], [0, 0]]".into(); }
    if *s == t2(&|m| m[0] == 0) { return "[[0, *], [0, *]]".into(); }
    if *s == t2(&|m| m[3] == 0) { return "[[*, *], [0, 0]]".into(); }
    format!("{} elements", s.len())
}
fn list<T: std::fmt::Display>(v: &[T]) -> String {
    format!("[{}]", v.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(", "))
}
type Poly = BTreeMap<Vec<u32>, i128>; // Q[x2, x3, ...]/(x_n^n): exponents (e2, e3, ...) -> integer
fn pmul(f: &Poly, g: &Poly) -> Poly {
    let mut h = Poly::new();
    for (a, c) in f { for (b, d) in g {
        let e: Vec<u32> = a.iter().zip(b).map(|(x, y)| x + y).collect();
        if e.iter().enumerate().all(|(n, &x)| x < n as u32 + 2) { *h.entry(e).or_insert(0) += c * d; }
    } }
    h.into_iter().filter(|(_, c)| *c != 0).collect()
}
fn var(n: u32) -> Poly { [((0..9).map(|i| (i + 2 == n) as u32).collect(), 1)].into() }
fn fact(n: u32) -> i128 { (1..=n as i128).product() }
fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a.abs() } else { gcd(b, a % b) } }

fn main() {
    let zn = |n: u32| Ring { kind: 0, n, els: (0..n).collect() };
    let t2 = Ring { kind: 1, n: 3, els: (0..81).filter(|&x| dec(x)[2] == 0).collect() };
    let m2 = Ring { kind: 1, n: 3, els: (0..81).collect() };
    for (nm, r) in [("Z/8", &zn(8)), ("T_2(F_3)", &t2), ("M_2(F_3)", &m2), ("Z/12", &zn(12)), ("Z/30", &zn(30))] {
        let ids = ideals(r, true);
        let primes: Vec<Set> = ids.iter().filter(|p| is_prime(r, p)).cloned().collect();
        let lower = meet(r, &primes); // road 1: meet of the primes
        let upper = span(r, &ids.iter().filter(|i| nil(r, i)).flatten().cloned().collect()); // road 2
        let units: Set = r.els.iter().cloned().filter(|&x| r.els.iter().any(|&y| r.mul(x, y) == r.one())).collect();
        let j: Set = r.els.iter().cloned().filter(|&a| r.els.iter() // road 3: 1 - ra always a unit
            .all(|&t| units.contains(&r.add(r.one(), r.neg(r.mul(t, a)))))).collect();
        let (mut k, mut ik) = (1, lower.clone());
        while ik != [0].into() && k <= r.els.len() {
            ik = span(r, &ik.iter().flat_map(|&x| lower.iter().map(move |&y| (x, y))).map(|(x, y)| r.mul(x, y)).collect());
            k += 1;
        }
        let lefts = ideals(r, false);
        let nil_left: Vec<&Set> = lefts.iter().filter(|l| nil(r, l)).collect();
        let nils = r.els.iter().filter(|&&x| nilpotent(r, x)).count();
        assert!(lower == upper && upper == j && nil_left.iter().all(|l| l.is_subset(&j)));
        assert!(nil_left.iter().all(|a| nil_left.iter().all(|b| nil(r, &span(r, &a.union(b).cloned().collect())))));
        println!("{}: {} elements, two-sided ideals of sizes {}", nm, r.els.len(), list(&ids.iter().map(|i| i.len()).collect::<Vec<_>>()));
        println!("   nilpotent elements {}; prime ideals {}", nils, primes.iter().map(|p| name(r, p)).collect::<Vec<_>>().join(", "));
        println!("   prime radical = largest nil ideal = J = {}; its power {} is 0", name(r, &lower), k);
        println!("   left ideals {}; nil left ideals {}, all inside J, sums nil", lefts.len(), nil_left.len());
        if r.n == 8 { assert!(lower == [0, 2, 4, 6].into() && nils == 4 && k == 3); }
        if r.n == 12 { assert!(lower == [0, 6].into()); }
        if r.n == 30 { assert!(lower == [0].into()); }
        if r.els.len() == 27 { assert!(name(r, &lower) == "[[0, *], [0, 0]]" && primes.len() == 2 && k == 2); }
        if r.els.len() == 81 {
            let cp: Vec<Set> = ids.iter().filter(|p| completely_prime(r, p)).cloned().collect();
            let s = r.add(enc([0, 1, 0, 0]), enc([0, 0, 1, 0]));
            assert!(lower == [0].into() && cp.is_empty() && r.mul(s, s) == r.one() && nils == 9);
            println!("   elementwise-prime ideals {}, so their meet would be all {} elements", cp.len(), meet(r, &cp).len());
            println!("   E12, E21 square to 0; (E12 + E21)^2 = {}, the identity", list(&dec(r.mul(s, s))));
        }
    }
    println!("Q[x2, x3, ...]/(x_n^n): the ideal I of all x_n");
    for gens in [vec![2u32, 3, 4], vec![2, 5]] {
        let f: Poly = gens.iter().flat_map(|&n| var(n)).collect();
        let (mut p, mut k, mut last) = (f.clone(), 1, Poly::new());
        while !p.is_empty() { last = p.clone(); p = pmul(&p, &f); k += 1; }
        let bound = gens.iter().map(|n| n - 1).sum::<u32>() + 1;
        let lead = gens.iter().fold(fact(bound - 1), |acc, &n| acc / fact(n - 1));
        let names: Vec<String> = gens.iter().map(|n| format!("x{}", n)).collect();
        println!("   f = {}: f^{} = 0; f^{} = {} times one monomial; bound {}, multinomial {}",
                 names.join(" + "), k, k - 1, last.values().next().unwrap(), bound, lead);
        assert!(k == bound && last.len() == 1 && *last.values().next().unwrap() == lead);
    }
    for n in 2..11 {
        let mut xp = var(n);
        for _ in 0..n - 2 { xp = pmul(&xp, &var(n)); }
        assert!(!xp.is_empty() && pmul(&xp, &var(n)).is_empty());
    }
    println!("   x_n^(n-1) != 0 and x_n^n = 0 for n = 2..10, so I^9 != 0 (it holds x10^9)");
    println!("Z_(2): fractions a/b with b odd; a unit has an odd numerator too");
    let unit = |p: i64, q: i64| (p / gcd(p, q)) % 2 != 0; // the fraction p/q in lowest terms
    let rs: Vec<(i64, i64)> = (-10..11).flat_map(|a| [1, 3, 5, 7, 9].map(|b| (a, b))).collect();
    assert!(rs.iter().all(|&(a, b)| unit(b - 2 * a, b)) && !unit(0, 1));
    println!("   1 - 2r is a unit for all {} sample r; 1 - 1 = 0 is not, so 1 is not in J", rs.len());
    println!("   2 is in J but not nilpotent: 2^10 = {}; both nilradicals are 0 (a domain)", 2i64.pow(10));
    let s8: Vec<i64> = (0..8).map(|k| 2i64.pow(k) % 8).collect(); // (1 - 2x)^-1 = 1 + 2x + ...
    let s0: Vec<i64> = (0..8).map(|k| 2i64.pow(k)).collect();
    let pm = |f: &[i64], g: &[i64]| -> Vec<i64> { (0..f.len() + g.len() - 1).map(|t| (0..f.len())
        .filter(|&i| i <= t && t - i < g.len()).map(|i| f[i] * g[t - i]).sum()).collect() }; // polynomial product
    let prod8: Vec<i64> = pm(&[1, -2], &s8[..3]).iter().map(|c| c.rem_euclid(8)).collect();
    let prod0 = pm(&[1, -2], &s0);
    println!("   inverse of 1 - 2x over Z/8: {}; (1 - 2x)(1 + 2x + 4x^2) = {}", list(&s8), list(&prod8));
    println!("   inverse of 1 - 2x over Z_(2): {}, never stops: no unit in Z_(2)[x]", list(&s0));
    println!("   cut after 128x^7: (1 - 2x)(1 + 2x + ... + 128x^7) = {}, remainder {}x^8, not 0", list(&prod0), prod0[8]);
    assert!(prod8 == vec![1, 0, 0, 0] && prod0 == [vec![1], vec![0; 7], vec![-(2i64.pow(8))]].concat() && s8[3..].iter().all(|&c| c == 0));
    println!("ALL CHECKS PASS");
}

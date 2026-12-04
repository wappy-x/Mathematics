// Pontryagin duality as a dictionary -- the check behind the card.  Rust std only.
// Part 1 matches the subgroups of G = Z/4 x Z/2 with their annihilators.  Part 2
// reads torsion off the 2-adic integers Z_2, kept to 12 binary digits.  Part 3
// builds points of the solenoid, the dual of Z[1/2], as sequences
// z_n = e^(2 pi i a_n / 2^n).  Part 4: what breaks.
use std::f64::consts::PI;

#[derive(Clone, Copy)]
struct C { re: f64, im: f64 }
impl C {
    fn mul(self, o: C) -> C { C { re: self.re * o.re - self.im * o.im, im: self.re * o.im + self.im * o.re } }
    fn sub(self, o: C) -> C { C { re: self.re - o.re, im: self.im - o.im } }
    fn neg(self) -> C { C { re: -self.re, im: -self.im } }
    fn abs(self) -> f64 { self.re.hypot(self.im) }
    fn pow(self, k: i64) -> C {                // z^k by repeated squaring; z^-k = conj(z)^k
        let (mut b, mut e, mut r) = (if k < 0 { C { re: self.re, im: -self.im } } else { self }, k.unsigned_abs(), C { re: 1.0, im: 0.0 });
        while e > 0 { if e & 1 == 1 { r = r.mul(b); } b = b.mul(b); e >>= 1; }
        r
    }
}
fn cis(turns: f64) -> C { C { re: (2.0 * PI * turns).cos(), im: (2.0 * PI * turns).sin() } }
fn gap(n: i128, m: u32) -> f64 { let p = 1i128 << m; 2.0 * (PI * (n.rem_euclid(p) as f64) / (p as f64)).sin().abs() }
fn f(x: f64, d: usize) -> String { format!("{:.*}", d, x) }
fn one(c: usize, g: usize) -> bool { ((c / 2) * (g / 2) + 2 * (c % 2) * (g % 2)) % 4 == 0 }
fn perp(s: u32) -> u32 { (0..8).filter(|&c| (0..8).all(|g| s >> g & 1 == 0 || one(c, g))).fold(0, |m, c| m | 1 << c) }
fn add(g: usize, h: usize) -> usize { ((g / 2 + h / 2) % 4) * 2 + (g % 2 + h % 2) % 2 }
fn show(s: u32) -> String { format!("[{}]", (0..8).filter(|&i| s >> i & 1 == 1).map(|i| format!("({}, {})", i / 2, i % 2)).collect::<Vec<_>>().join(", ")) }

fn main() {
    println!("part 1: annihilators in G = Z/4 x Z/2");
    let mut subs: Vec<u32> = vec![];              // road one: every subset closed under adding
    for mask in 0u32..256 {
        if mask & 1 == 1 && (0..8).all(|g| (0..8).all(|h| mask >> g & 1 == 0 || mask >> h & 1 == 0 || mask >> add(g, h) & 1 == 1)) { subs.push(mask); }
    }
    let mut gen: Vec<u32> = vec![];               // road two: every subgroup spanned by two members
    for g in 0..8 { for h in 0..8 {
        let mut m = 0u32;
        for j in 0..4 { for k in 0..4 { m |= 1 << ((((j * (g / 2) + k * (h / 2)) % 4) * 2 + (j * (g % 2) + k * (h % 2)) % 2)); } }
        if !gen.contains(&m) { gen.push(m); }
    } }
    let mut images: Vec<u32> = subs.iter().map(|&s| perp(s)).collect();
    images.sort(); images.dedup();
    let inside = images.iter().filter(|s| subs.contains(s)).count();
    let pairs = subs.iter().map(|&s| subs.iter().filter(|&&t| (s & !t == 0) == (perp(t) & !perp(s) == 0)).count()).sum::<usize>();
    println!("subgroups of G: {} by closure, {} by generators; annihilators that are subgroups of the dual: {} of {}", subs.len(), gen.len(), inside, images.len());
    assert!(subs.len() == 8 && gen.len() == 8 && inside == 8 && images.len() == 8);
    assert!(subs.iter().all(|&s| perp(perp(s)) == s && s.count_ones() * perp(s).count_ones() == 8) && pairs == 64);
    println!("(H-perp)-perp = H and |H| x |H-perp| = 8 for {} of {}; inclusion reversed for {} of 64 pairs", subs.len(), subs.len(), pairs);
    let hh: u32 = 1 | 1 << 4;
    println!("H = {}: H-perp = {}, {} characters, one for each of the {} cosets of H", show(hh), show(perp(hh)), perp(hh).count_ones(), 8 / hh.count_ones());

    println!("part 2: Z_2 at 12 binary digits, compact and totally disconnected");
    let mm: i64 = 4096;
    let (mut orders, mut counts, mut agree): (Vec<i64>, Vec<i64>, i64) = (vec![], vec![], 0);
    for k in 0..7u32 {
        let p = 1i64 << k;
        let alist: Vec<i64> = if k == 0 { vec![0] } else { (1..p).step_by(2).collect() };
        for a in alist {                          // the character a/2^k: x -> e^(2 pi i a x / 2^k)
            let order = (1..200).find(|m| m * a % p == 0).unwrap();
            let kernel = (0..mm).filter(|x| a * x % p == 0).count() as i64;
            if order == mm / kernel { agree += 1; }
            match orders.iter().position(|&o| o == order) { Some(i) => counts[i] += 1, None => { orders.push(order); counts.push(1); } }
        }
    }
    println!("64 characters a/2^k, k <= 6: order = index of its kernel for {} of 64; orders {:?} occur {:?} times", agree, orders, counts);
    assert!(agree == 64 && counts == vec![1, 1, 2, 4, 8, 16, 32]);

    println!("part 3: the solenoid, the dual of Z[1/2]");
    let mut inv3: u64 = 3;                        // road one: 1/3 mod 2^64 by Newton steps, then -1/3 mod 2^n
    for _ in 0..6 { inv3 = inv3.wrapping_mul(2u64.wrapping_sub(3u64.wrapping_mul(inv3))); }
    let a: Vec<i128> = (0..61u32).map(|n| { let p = 1i128 << n; (p - (inv3 as i128) % p) % p }).collect();
    assert!((0..61usize).all(|n| a[n] == ((1i128 << (2 * ((n + 1) / 2))) - 1) / 3));  // road two: 1 + 4 + 16 + ...
    println!("a_n = -1/3 mod 2^n, n = 0..12: {:?}; matches 1 + 4 + 16 + ... up to n = 60", &a[..13]);
    println!("turns a_n/2^n: {}", (0..7).map(|n| format!("{}/{}", a[n], 1i128 << n)).collect::<Vec<_>>().join(", "));
    let z1: Vec<C> = (0..41).map(|n| cis(1.0 / 2f64.powi(n))).collect();
    let z: Vec<C> = (0..41).map(|n| cis(a[n as usize] as f64 / 2f64.powi(n))).collect();
    for (name, zz) in [("t=1", &z1), ("-1/3", &z)] {
        let sq = (0..40).map(|n| zz[n + 1].mul(zz[n + 1]).sub(zz[n]).abs()).fold(0.0, f64::max);
        println!("point {}: worst |z_(n+1)^2 - z_n| over n < 40 = {}", name, f(sq, 12));
        assert!(sq < 1e-12);
    }
    let chi = |k: i64, n: usize| z[n].pow(k);   // chi(k/2^n) = z_n^k, on every pair of dyadics in the window
    let d: Vec<(i64, usize)> = (-8..9).flat_map(|k| (0..4).map(move |n| (k, n))).collect();
    let mut worst: f64 = 0.0;
    for &(k1, n1) in &d { for &(k2, n2) in &d {
        let m = n1.max(n2);
        let lhs = chi(k1 * (1 << (m - n1)) + k2 * (1 << (m - n2)), m);
        worst = worst.max(lhs.sub(chi(k1, n1).mul(chi(k2, n2))).abs());
    } }
    let (c3, c4) = (chi(3, 3), chi(6, 4));
    println!("chi(3/8) = z_3^3 = {} - {}i; as 6/16, z_4^6 = {} - {}i; chi(x+y) vs chi(x)chi(y), {} pairs: {}", f(c3.re, 6), f(-c3.im, 6), f(c4.re, 6), f(-c4.im, 6), d.len() * d.len(), f(worst, 12));
    assert!(worst < 1e-12 && c3.sub(c4).abs() < 1e-12 && c3.sub(C { re: 0.5f64.sqrt(), im: -(0.5f64.sqrt()) }).abs() < 1e-12);
    for (name, w) in [("t=1", 0), ("-1/3", 1)] {
        let s: Vec<String> = (0..11u32).map(|n| f(gap(if w == 0 { 1 } else { a[n as usize] }, n), 3)).collect();
        println!("|z_n - 1|, n = 0..10, point {}: {}", name, s.join(", "));
    }
    println!("point -1/3: |z_40 - 1| = {}, |z_41 - 1| = {}; sqrt 3 = {}", f(gap(a[40], 40), 6), f(gap(a[41], 41), 6), f(3f64.sqrt(), 6));
    assert!((gap(a[40], 40) - 3f64.sqrt()).abs() < 1e-9);
    let firstdiff = |t: i128| (0..61u32).find(|&n| (t - a[n as usize]).rem_euclid(1i128 << n) != 0).unwrap();
    let (mut best, mut first) = (0i128, 0u32);
    for t in -4096i128..=4096 { let fd = firstdiff(t); if fd > first { best = t; first = fd; } }
    println!("integers |t| <= 4096: best is t = {}, equal on z_0..z_{}, differs at z_{}", best, first - 1, first);
    assert!(best == a[13] - (1i128 << 13) && first == 14);  // -1/3 mod 2^13, shifted below 0
    let dist = |t: i128| (0..61u32).map(|n| gap(t - a[n as usize], n) / 2f64.powi(n as i32)).sum::<f64>();
    for nn in [4usize, 8, 16, 24] {
        let dd = dist(a[nn]);
        println!("path point t = a_{} = {}: distance to point -1/3 = {}, bound 2^(1-{}) = {}", nn, a[nn], f(dd, 9), nn, f(2f64.powi(1 - nn as i32), 9));
        assert!(dd > 0.0 && dd <= 2f64.powi(1 - nn as i32));
    }
    let (mut lift, mut prev): (f64, Vec<C>) = (0.0, vec![C { re: 1.0, im: 0.0 }; 9]);  // a path rebuilt from z_0 alone
    for s in 1..=1000 {
        let mut cur = vec![cis(s as f64 / 1000.0)];
        for n in 1..9 {
            let h = cur[n - 1].im.atan2(cur[n - 1].re) / 2.0;
            let r = C { re: h.cos(), im: h.sin() };  // one square root of z_(n-1); the other is -r
            cur.push(if r.sub(prev[n]).abs() < r.neg().sub(prev[n]).abs() { r } else { r.neg() });
            lift = lift.max(cur[n].sub(cis(s as f64 / 1000.0 / 2f64.powi(n as i32))).abs());
        }
        prev = cur;
    }
    println!("path from z_0 = e^(2 pi i s) alone, 1000 steps, n <= 8: worst gap to e^(2 pi i s/2^n) = {}", f(lift, 12));
    assert!(lift < 1e-9);
    for n in [2u32, 4, 8, 16] {
        let dd = (0..61u32).map(|m| gap(1i128 << n, m) / 2f64.powi(m as i32)).sum::<f64>();
        println!("K_{} = annihilator of 2^-{} Z: holds t = 2^{} at distance {} from 1, all within {}", n, n, n, f(dd, 9), f(2f64.powi(1 - n as i32), 9));
        assert!(dd > 0.0 && dd < 2f64.powi(1 - n as i32));
    }

    println!("part 4: what breaks");
    let mut near = 1i64;                          // |e^(in) - 1| = 2|sin(n/2)|
    for n in 1..=100000i64 { if (n as f64 / 2.0).sin().abs() < (near as f64 / 2.0).sin().abs() { near = n; } }
    println!("Z, discrete but not compact: e^(in) for n <= 100000 comes nearest 1 at n = {}, gap {}", near, f(2.0 * (near as f64 / 2.0).sin().abs(), 9));
    assert!(near == 710 && 2.0 * (near as f64 / 2.0).sin().abs() > 1e-6);
    let miss = |x: i64| (x as f64 * 2f64.sqrt() - (x as f64 * 2f64.sqrt()).round()).abs();
    let mut xi = 1i64;
    for x in 1..=1000i64 { if miss(x) < miss(xi) { xi = x; } }
    println!("Z + sqrt2 Z: integer xi <= 1000 nearest to killing sqrt2 is {}, misses by {}", xi, f(miss(xi), 6));
    assert!(xi == 985);
    println!("solenoid read by z_0 only: point -1/3 has z_0 = 1 but |z_3 - 1| = {}", f(gap(a[3], 3), 6));
    println!("ALL CHECKS PASS");
}

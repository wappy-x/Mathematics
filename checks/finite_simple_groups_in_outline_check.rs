// Finite simple groups in outline -- the same check as the Python, in Rust.  No
// crates.  PSL(2, q) is built as permutations of the q + 1 points of the
// projective line over a field of q elements, written out here.  Its order is
// counted against q(q^2 - 1)/gcd(2, q - 1); Iwasawa's conditions are tested one
// by one; and, as a second road, every class is grown into the subgroup it
// generates, which for a simple group is everything.
use std::collections::{BTreeSet, HashSet};
type P = Vec<usize>;
const FIELDS: [(usize, usize, usize, [usize; 3]); 8] = [(2, 2, 1, [0, 0, 0]), (3, 3, 1, [0, 0, 0]),
    (4, 2, 2, [1, 1, 0]), (5, 5, 1, [0, 0, 0]), (7, 7, 1, [0, 0, 0]), (8, 2, 3, [1, 1, 0]),
    (9, 3, 2, [1, 0, 0]), (11, 11, 1, [0, 0, 0])];
fn field(p: usize, k: usize, m: [usize; 3]) -> (usize, Vec<Vec<usize>>, Vec<Vec<usize>>) {
    let q = p.pow(k as u32);           // GF(p^k): an element is the base-p digits of a polynomial
    let dig = |a: usize| -> Vec<i64> { (0..k).map(|i| (a / p.pow(i as u32) % p) as i64).collect() };
    let num = |d: &[i64]| -> usize { d.iter().enumerate().map(|(i, &c)| (c.rem_euclid(p as i64) as usize) * p.pow(i as u32)).sum() };
    let mul = |a: usize, b: usize| -> usize {
        let mut r = vec![0i64; 2 * k];
        for (i, x) in dig(a).iter().enumerate() { for (j, y) in dig(b).iter().enumerate() { r[i + j] += x * y } }
        for t in (k..2 * k).rev() {                   // x^k = -(m0 + m1 x + ...)
            for i in 0..k { r[t - k + i] -= r[t] * m[i] as i64 }
        }
        num(&r[..k])
    };
    let add = (0..q).map(|a| (0..q).map(|b| num(&dig(a).iter().zip(dig(b)).map(|(x, y)| x + y).collect::<Vec<_>>())).collect()).collect();
    (q, add, (0..q).map(|a| (0..q).map(|b| mul(a, b)).collect()).collect())
}
fn mul(p: &P, r: &P) -> P { r.iter().map(|&i| p[i]).collect() }   // r first, then p
fn inv(p: &P) -> P { let mut o = vec![0; p.len()]; for (i, &x) in p.iter().enumerate() { o[x] = i } o }
fn conj(g: &P, x: &P) -> P { mul(&mul(g, x), &inv(g)) }
fn gen(gens: &[P], n: usize) -> usize {               // size of the subgroup the gens generate
    let e: P = (0..n).collect();
    let mut got: HashSet<P> = HashSet::from([e.clone()]);
    let mut edge = vec![e];
    while !edge.is_empty() {
        let mut new = Vec::new();
        for x in &edge { for g in gens { let y = mul(g, x); if got.insert(y.clone()) { new.push(y) } } }
        edge = new;
    }
    got.len()
}
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn formula(q: usize) -> usize { q * (q * q - 1) / if q % 2 == 1 { 2 } else { 1 } }
fn commas(s: &str) -> String {
    let b = s.as_bytes(); let mut o = String::new();
    for (i, &c) in b.iter().enumerate() { if i > 0 && (b.len() - i) % 3 == 0 { o.push(',') } o.push(c as char) }
    o
}
fn nprimes(n: usize) -> usize { (2..=n).filter(|&p| n % p == 0 && (2..p).all(|d| p % d != 0)).count() }
fn main() {
    let mut union168: Vec<usize> = vec![];
    for &(_, p, k, m) in FIELDS.iter() {
        let (q, a, mm) = field(p, k, m); let n = q + 1; let inf = q;
        let invf = |x: usize| (1..q).find(|&y| mm[x][y] == 1).unwrap();
        let neg = |x: usize| (0..q).find(|&y| a[x][y] == 0).unwrap();
        let act = |(aa, b, c, d): (usize, usize, usize, usize), z: usize| -> usize {   // z -> (az + b)/(cz + d)
            if z == inf { return if c == 0 { inf } else { mm[aa][invf(c)] } }
            let den = a[mm[c][z]][d];
            if den == 0 { inf } else { mm[a[mm[aa][z]][b]][invf(den)] }
        };
        let mut mats = vec![];
        for w in 0..q * q * q * q {
            let (x, b, c, d) = (w / (q * q * q), w / (q * q) % q, w / q % q, w % q);
            if a[mm[x][d]][neg(mm[b][c])] == 1 { mats.push((x, b, c, d)) }
        }
        let perm = |mt| -> P { (0..n).map(|z| act(mt, z)).collect() };
        let id: P = (0..n).collect();
        let kernel = mats.iter().filter(|&&mt| perm(mt) == id).count();
        let g: Vec<P> = mats.iter().map(|&mt| perm(mt)).collect::<BTreeSet<P>>().into_iter().collect();
        let t: Vec<P> = (0..q).map(|b| perm((1, b, 0, 1))).collect::<BTreeSet<P>>().into_iter().collect();
        let ts: HashSet<P> = t.iter().cloned().collect();
        let h: Vec<&P> = g.iter().filter(|x| x[inf] == inf).collect();
        let two = g.iter().map(|x| (x[inf], x[0])).collect::<HashSet<_>>().len() == n * q;
        let abel = t.iter().all(|x| t.iter().all(|y| mul(x, y) == mul(y, x)));
        let norm = h.iter().all(|hh| t.iter().all(|x| ts.contains(&conj(hh, x))));
        let cj: Vec<P> = g.iter().flat_map(|x| t.iter().map(move |y| conj(x, y))).collect::<HashSet<P>>().into_iter().collect();
        let byconj = gen(&cj, n);
        let cm: Vec<P> = g.iter().flat_map(|x| g.iter().map(move |y| mul(&mul(x, y), &mul(&inv(x), &inv(y)))))
            .collect::<HashSet<P>>().into_iter().collect();
        let comm = gen(&cm, n);
        let mut seen: HashSet<P> = HashSet::new(); let mut classes: Vec<Vec<P>> = vec![];
        for x in &g {
            if !seen.contains(x) {
                let c: Vec<P> = g.iter().map(|y| conj(y, x)).collect::<HashSet<P>>().into_iter().collect();
                for y in &c { seen.insert(y.clone()); }
                classes.push(c);
            }
        }
        classes.sort_by_key(|c| c.len());
        let sizes: Vec<usize> = classes.iter().map(|c| c.len()).collect();
        let grown: Vec<usize> = classes.iter().map(|c| gen(c, n)).collect();
        println!("q={}: {} matrices, {} permutations of {} points, formula {}, kernel {}", q, mats.len(), g.len(), n, formula(q), kernel);
        println!("  2-transitive {}; stabiliser of inf {}; translations {}, abelian {}, normal {}; their conjugates generate {}; commutators generate {}",
                 yn(two), h.len(), t.len(), yn(abel), yn(norm), byconj, comm);
        println!("  class sizes {:?} generate {:?}", sizes, grown);
        assert!(g.len() == formula(q) && formula(q) == mats.len() / kernel);   // count against formula
        assert!(two && abel && norm && byconj == g.len());                     // Iwasawa's conditions
        assert!((comm == g.len()) == (q >= 4) && grown[1..].iter().all(|&s| s == g.len()) == (q >= 4));
        if q == 7 {
            let s = &sizes[1..];
            union168 = (0..32).map(|b| 1 + (0..5).filter(|i| b >> i & 1 == 1).map(|i| s[i]).sum::<usize>())
                .collect::<BTreeSet<usize>>().into_iter().collect();
        }
    }
    let div: Vec<usize> = union168.iter().cloned().filter(|u| 168 % u == 0).collect();
    println!("PSL(2,7): class unions holding do-nothing whose size divides 168: {:?}", div);
    assert!(div == vec![1, 168]);
    println!("mistakes: no gcd at q=7 gives {}; always halving at q=8 gives {}, true {}", 7 * 48, 8 * 63 / 2, formula(8));
    let mut names: Vec<(usize, String)> = vec![(60, "A5".into()), (360, "A6".into()), (2520, "A7".into())];
    for q in [4, 5, 7, 8, 9, 11, 13, 16] { names.push((formula(q), format!("PSL(2,{})", q))) }
    let small: Vec<usize> = names.iter().map(|x| x.0).filter(|&o| o < 1000).collect::<BTreeSet<_>>().into_iter().collect();
    for &o in &small {
        let nm: Vec<String> = names.iter().filter(|x| x.0 == o).map(|x| x.1.clone()).collect();
        println!("{:>4} {:<33} {}", o, "#".repeat(o / 20), nm.join(" = "));
    }
    let mut gl32 = 0;
    for b in 0..512usize {
        let m = |i: usize, j: usize| b >> (3 * i + j) & 1;
        gl32 += (m(0, 0) * (m(1, 1) * m(2, 2) + m(1, 2) * m(2, 1)) + m(0, 1) * (m(1, 0) * m(2, 2) + m(1, 2) * m(2, 0))
            + m(0, 2) * (m(1, 0) * m(2, 1) + m(1, 1) * m(2, 0))) % 2;
    }
    println!("invertible 3x3 matrices over GF(2): {}; Suzuki Sz(8) = 64 x 65 x 7 = {}, divisible by 3: {}", gl32, 64 * 65 * 7, yn(64 * 65 * 7 % 3 == 0));
    assert!(gl32 == formula(7));                                         // PSL(3,2) and PSL(2,7): one order
    assert!(small == vec![60, 168, 360, 504, 660]);
    let burn = (1..=1000).filter(|&n| nprimes(n) <= 2).count();
    let odd = (1..=1000).filter(|&n| n % 2 == 1 && nprimes(n) > 2).count();
    let left: Vec<usize> = (1..=1000).filter(|&n| n % 2 == 0 && nprimes(n) > 2).collect();
    println!("orders 1..1000: {} have at most two primes (Burnside), {} more are odd (Feit-Thompson), {} left", burn, odd, left.len());
    let among: Vec<usize> = small.iter().cloned().filter(|o| left.contains(o)).collect();
    println!("  the first left: {:?}; simple orders among them: {:?}", &left[..8], among);
    assert!(among == small);                                             // both theorems agree with the groups
    let sp: Vec<(&str, &str)> = "M11 7920,M12 95040,J1 175560,M22 443520,J2 604800,M23 10200960,HS 44352000,J3 50232960,\
M24 244823040,McL 898128000,He 4030387200,Ru 145926144000,Suz 448345497600,O'N 460815505920,\
Co3 495766656000,Co2 42305421312000,Fi22 64561751654400,HN 273030912000000,Ly 51765179004000000,\
Th 90745943887872000,Fi23 4089470473293004800,Co1 4157776806543360000,J4 86775571046077562880,\
Fi24' 1255205709190661721292800,B 4154781481226426191177580544000000,\
M 808017424794512875886459904961710757005754368000000000".split(',').map(|s| { let mut w = s.split(' '); (w.next().unwrap(), w.next().unwrap()) }).collect();
    for ch in sp.chunks(3) {
        println!("  {}", ch.iter().map(|(a, b)| format!("{} {}", a, commas(b))).collect::<Vec<_>>().join(" | "));
    }
    let get = |k: &str| sp.iter().find(|x| x.0 == k).unwrap().1.parse::<u128>().unwrap();
    let mat: [(&str, u128); 5] = [("M11", 11 * 10 * 9 * 8), ("M12", 12 * 11 * 10 * 9 * 8), ("M22", 22 * 21 * 20 * 48),
        ("M23", 23 * 22 * 21 * 20 * 48), ("M24", 24 * 23 * 22 * 21 * 20 * 48)];
    let mf: [(u128, u32); 15] = [(2, 46), (3, 20), (5, 9), (7, 6), (11, 2), (13, 3), (17, 1), (19, 1), (23, 1), (29, 1), (31, 1), (41, 1), (47, 1), (59, 1), (71, 1)];
    let modstr = |s: &str, m: u128| s.bytes().fold(0u128, |r, c| (r * 10 + (c - b'0') as u128) % m);
    let modprod = |m: u128| mf.iter().fold(1u128, |r, &(p, e)| (0..e).fold(r, |r, _| r * p % m));   // the factorisation, reduced mod m
    let mon = [1_000_000_007u128, 998_244_353].iter().all(|&m| modstr(sp[25].1, m) == modprod(m));
    let rising = sp.windows(2).all(|w| (w[0].1.len(), w[0].1) < (w[1].1.len(), w[1].1));
    let matok = mat.iter().all(|&(k, v)| get(k) == v);
    println!("{} sporadic groups, rising: {}; Mathieu orders from transitivity: {:?} match: {}", sp.len(), yn(rising), mat.iter().map(|x| x.1).collect::<Vec<_>>(), yn(matok));
    let fs: Vec<String> = mf.iter().map(|&(p, e)| if e > 1 { format!("{}^{}", p, e) } else { p.to_string() }).collect();
    println!("Monster = {}, matches mod two primes: {}", fs.join(" "), yn(mon));
    let par = ["J1", "J3", "J4", "O'N", "Ru", "Ly"];                    // the six outside the Monster
    println!("pariahs {}: {}; the other {} sit inside the Monster", par.join(" "), par.len(), sp.len() - par.len());
    assert!(sp.len() == 26 && rising);                                  // transcription check: the typed table
    assert!(matok && mon);                                               // two roads to the orders
    println!("ALL CHECKS PASS");
}

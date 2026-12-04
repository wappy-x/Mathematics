// Graded and filtered rings -- the check behind the card.  std only, no crates.
// Key (e, i, j) = t^e x^i d^j in the Rees ring of A_1, d x = x d + t^2: t = 1 gives A_1, t = 0
// gives gr A_1 = Q[x, y].  Roads: products against operators on polynomials; V^n word by word
// against 1/(1-t)^3; top parts against commuting products; quantum-plane rewriting vs 1/(1-t)^2.
use std::collections::{BTreeMap, BTreeSet};
type K = (i64, i64, i64);
type El = BTreeMap<K, i128>;
type Basis = BTreeMap<K, El>;
const P: i128 = 1_000_003;

fn fact(n: i64) -> i128 { (1..=n as i128).product() }
fn comb(n: i64, k: i64) -> i128 { fact(n) / (fact(k) * fact(n - k)) }
fn clean(m: El) -> El { m.into_iter().filter(|(_, c)| *c != 0).collect() }
fn mul(a: &El, b: &El) -> El {      // d^j x^c = sum_k k! C(j,k) C(c,k) t^2k x^(c-k) d^(j-k)
    let mut out = El::new();
    for (&(e1, i1, j1), c1) in a { for (&(e2, i2, j2), c2) in b {
        for k in 0..=j1.min(i2) {
            *out.entry((e1 + e2 + 2 * k, i1 + i2 - k, j1 + j2 - k)).or_insert(0) +=
                c1 * c2 * fact(k) * comb(j1, k) * comb(i2, k);
        } } }
    clean(out)
}
fn at1(a: &El) -> El {               // t = 1: A_1 itself
    let mut out = El::new(); for (&(_, i, j), c) in a { *out.entry((0, i, j)).or_insert(0) += c; } clean(out) }
fn at0(a: &El) -> El { a.iter().filter(|(k, _)| k.0 == 0).map(|(k, c)| (*k, *c)).collect() }
fn amul(a: &El, b: &El) -> El { at1(&mul(a, b)) }
fn sub(a: &El, b: &El) -> El {
    let mut out = a.clone(); for (k, c) in b { *out.entry(*k).or_insert(0) -= c; } clean(out) }
fn deg(a: &El) -> i64 { a.keys().map(|k| k.1 + k.2).max().unwrap() }
fn top(a: &El) -> El { let d = deg(a); a.iter().filter(|(k, _)| k.1 + k.2 == d).map(|(k, c)| (*k, *c)).collect() }
fn mono(i: i64, j: i64) -> El { El::from([((0, i, j), 1)]) }
fn cum(s: &[i64]) -> Vec<i64> { (0..s.len()).map(|n| s[..=n].iter().sum()).collect() }
fn fmt(a: &El) -> String {
    let mut ks: Vec<K> = a.keys().cloned().collect();
    ks.sort_by_key(|k| (-(k.1 + k.2), -k.1));
    ks.iter().map(|k| {
        let mut p: Vec<String> = if a[k] != 1 { vec![a[k].to_string()] } else { vec![] };
        p.extend([("t", k.0), ("x", k.1), ("d", k.2)].iter().filter(|v| v.1 > 0)
            .map(|&(v, n)| if n > 1 { format!("{}^{}", v, n) } else { v.to_string() }));
        if p.is_empty() { "1".to_string() } else { p.join(" ") }
    }).collect::<Vec<_>>().join(" + ")
}
fn pw(b: i128, e: i128) -> i128 { if e == 0 { 1 } else { let h = pw(b * b % P, e / 2); if e % 2 == 1 { h * b % P } else { h } } }
fn insert(basis: &mut Basis, v: &El) -> bool {   // echelon basis mod P; true if v is new
    let mut vec: El = clean(v.iter().map(|(k, c)| (*k, c.rem_euclid(P))).collect());
    while let Some((&k, &c)) = vec.iter().next() {
        let Some(b) = basis.get(&k) else {
            let inv = pw(c, P - 2);
            basis.insert(k, vec.iter().map(|(kk, x)| (*kk, x * inv % P)).collect());
            return true;
        };
        for (kk, x) in b { let e = vec.entry(*kk).or_insert(0); *e = (*e - c * x).rem_euclid(P); }
        vec = clean(vec);
    }
    false
}
fn op(a: &El, p: &[i128]) -> Vec<i128> {        // x^i d^j on a polynomial in s: d = d/ds, x = times s
    let mut out = vec![0i128; 40];
    for (&(_, i, j), c) in a { for (m, pm) in p.iter().enumerate().map(|(m, pm)| (m as i64, pm)) {
        if *pm != 0 && m >= j { out[(m - j + i) as usize] += c * pm * fact(m) / fact(m - j); } } }
    out
}
fn unit(m: usize) -> Vec<i128> { let mut u = vec![0i128; m + 1]; u[m] = 1; u }
fn join<T: ToString>(v: &[T]) -> String { v.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(",") }
fn main() {
    let (x, d, one, th) = (mono(1, 0), mono(0, 1), mono(0, 0), mono(1, 1));
    let f10: Vec<(i64, i64)> = (0..11).flat_map(|n| (0..=n).map(move |i| (i, n - i))).collect();
    let low = &f10[..21];
    let m = |a: (i64, i64)| mono(a.0, a.1);
    // Road 1: the normal-form product agrees with composing operators on Q[s].
    for (&a, &b, s) in low[..15].iter().flat_map(|a| low[..15].iter().flat_map(move |b| (0..9).map(move |s| (a, b, s)))) {
        assert_eq!(op(&amul(&m(a), &m(b)), &unit(s)), op(&m(a), &op(&m(b), &unit(s)))); }
    let mut ind = Basis::new();
    for &a in &f10 {
        let v: El = (0..21).flat_map(|s| op(&m(a), &unit(s)).into_iter().enumerate().map(move |(r, c)| ((s as i64, r as i64, 0), c))).collect();
        insert(&mut ind, &v);
    }
    println!("225 products checked as operators; x^i d^j with i + j <= 10 as operators: rank {}", ind.len());
    assert_eq!(ind.len(), 66);
    // Road 2: F_n = V^n, V = span(1, x, d), built word by word; against the series 1/(1-t)^3.
    let (h2, mut dims) = (cum(&[1; 11]), Vec::<i64>::new());
    let h3 = cum(&h2);
    let mut basis = Basis::from([((0, 0, 0), one.clone())]);
    println!("n, dim F_n, dim gr_n, words of length <= n, coefficient of t^n in 1/(1-t)^3");
    for n in 0..11i64 {
        if n > 0 {
            let mut new = basis.clone();
            for v in basis.values() { for g in [&x, &d] { insert(&mut new, &amul(v, g)); } }
            basis = new;
        }
        assert!(basis.keys().all(|k| k.1 + k.2 <= n) && basis.len() as i64 == (n + 1) * (n + 2) / 2 && basis.len() as i64 == h3[n as usize]);
        dims.push(basis.len() as i64);
        let gr = dims[n as usize] - if n > 0 { dims[n as usize - 1] } else { 0 };
        assert_eq!(gr, h2[n as usize]);
        println!("{},{},{},{},{}", n, dims[n as usize], gr, (1i64 << (n + 1)) - 1, h3[n as usize]);
    }
    // Road 3: the top part of a product is the commuting product, so gr A_1 = Q[x, y].
    let mut drop = 0;
    for &a in low { for &b in low {
        let (ab, ba) = (amul(&m(a), &m(b)), amul(&m(b), &m(a)));
        assert!(top(&ab) == mono(a.0 + b.0, a.1 + b.1) && top(&ba) == top(&ab));
        let br = sub(&ab, &ba);
        assert!(br.is_empty() || deg(&br) <= a.0 + a.1 + b.0 + b.1 - 2);
        assert!(ab.keys().all(|k| k.1 - k.2 == a.0 - a.1 + b.0 - b.1));      // x: +1, d: -1
        if !br.is_empty() { drop += 1; }
        assert_eq!(sub(&amul(&th, &m(a)), &amul(&m(a), &th)), clean(El::from([((0, a.0, a.1), (a.0 - a.1) as i128)])));
    } }
    println!("pairs of x^i d^j with i + j <= 5: {}; top of product = commuting product in all; noncommuting pairs {}, each commutator at least 2 degrees lower", low.len() * low.len(), drop);
    println!("Euler grading: every product homogeneous for deg x = 1, deg d = -1; xd m - m xd = (i - j) m");
    let mut s: u64 = 2026;
    let mut rnd = || {                                // SplitMix64
        s = s.wrapping_add(0x9E3779B97F4A7C15);
        let mut z = (s ^ (s >> 30)).wrapping_mul(0xBF58476D1CE4E5B9);
        z = (z ^ (z >> 27)).wrapping_mul(0x94D049BB133111EB);
        z ^ (z >> 31)
    };
    let mut relt = || {
        let mut el = El::new();
        for _ in 0..4 { let k = low[(rnd() % 15) as usize]; let c = (rnd() % 11) as i128 - 5; el.insert((0, k.0, k.1), if c == 0 { 1 } else { c }); }
        el
    };
    let mut ok = 0;
    for _ in 0..200 {
        let (a, b) = (relt(), relt());
        let p = amul(&a, &b);
        if deg(&p) == deg(&a) + deg(&b) && top(&p) == at0(&mul(&top(&a), &top(&b))) { ok += 1; }
    }
    println!("200 random pairs a, b of degree <= 4: deg ab = deg a + deg b and top(ab) = top(a) top(b) in {}", ok);
    assert_eq!(ok, 200);
    // The Rees ring: graded by e + i + j; t = 1 gives A_1 and t = 0 gives Q[x, y].
    let r = mul(&d, &mono(3, 0));
    assert!(r == El::from([((0, 3, 1), 1), ((2, 2, 0), 3)]) && at1(&r) == amul(&d, &mono(3, 0)));
    println!("Rees: d x^3 = {}; at t = 1: {}; at t = 0: {}", fmt(&r), fmt(&at1(&r)), fmt(&at0(&r)));
    let rees10: i64 = (0..11).map(|e| 11 - e).sum();
    assert_eq!(rees10, dims[10]);
    println!("Rees ring, degree 10: {} monomials t^e x^i d^j with e + i + j = 10, = dim F_10", rees10);
    // A left ideal is not read off its generators: L = A_1 x + A_1 d contains d x - x d = 1.
    let mut l = Basis::new();
    for &a in &f10[..55] { for g in [&x, &d] { insert(&mut l, &amul(&m(a), g)); } }
    let sym = f10.iter().filter(|a| a.0 + a.1 >= 1).count();
    println!("L = A_1 x + A_1 d inside F_10: dim {}; ideal (x, y) of the symbols: dim {}", l.len(), sym);
    assert!(l.len() == 66 && sub(&amul(&d, &x), &amul(&x, &d)) == one);
    // The converse fails: R = Q[x, y]/(y - x^2) is a domain, but in gr, x times x is 0.
    let dg = |m: i64| (0..=m).flat_map(|i| (0..=m).map(move |j| (i, j))).filter(|&(i, j)| i + 2 * j == m).map(|(i, j)| i + j).min().unwrap();
    let f: Vec<usize> = [9, 10].iter().map(|&n| (0..23).filter(|&q| dg(q) <= n).count()).collect();
    println!("Q[x,y]/(y - x^2): deg x = {}, deg x*x = {}; dim F_10 = {}, dim gr_10 = {}", dg(1), dg(2), f[1], f[1] - f[0]);
    assert!((0..9).all(|q| dg(q) == (q + 1) / 2) && f == vec![19, 21]);
    // Quantum plane, y x = q x y with q = 2: rewrite every word one swap at a time.
    let mut hq: Vec<i64> = vec![];
    for n in 0..11usize {
        let mut seen = BTreeSet::new();
        for code in 0..(1u32 << n) {
            let w: String = (0..n).map(|k| if code >> (n - 1 - k) & 1 == 1 { 'y' } else { 'x' }).collect();
            let (mut nf, mut c) = (w.clone(), 1i64);
            while nf.contains("yx") { nf = nf.replacen("yx", "xy", 1); c *= 2; }
            let (b, nx) = (w.as_bytes(), w.matches('x').count());
            let inv = (0..n).flat_map(|a| (a + 1..n).map(move |bb| (a, bb))).filter(|&(a, bb)| b[a] == b'y' && b[bb] == b'x').count();
            assert!(c == 1i64 << inv && nf == "x".repeat(nx) + &"y".repeat(n - nx));
            seen.insert(nf);
        }
        hq.push(seen.len() as i64);
    }
    println!("quantum plane, dim of degree n: {}; 1/(1-t)^2: {}", join(&hq), join(&h2));
    assert_eq!(hq, h2);
    println!("mistake, total degree as a grading of A_1: d x = {}, a degree-0 part", fmt(&amul(&d, &x)));
    println!("mistake, symbols of the generators of L: {} instead of {}", sym, l.len());
    println!("mistake, expect the converse: deg x*x = {} in Q[x,y]/(y - x^2), not 2", dg(2));
    println!("mistake, quantum plane counted as free: {} words of degree 10 instead of {}", 1 << 10, hq[10]);
    println!("ALL CHECKS PASS");
}

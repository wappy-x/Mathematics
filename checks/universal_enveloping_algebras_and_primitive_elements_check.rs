// Universal enveloping algebra of sl_2 -- the same check as the Python, in Rust.
// No crates.  An element of U(sl_2) is a map {word: integer coefficient}, a word
// being a string over the letters e < h < f.  Three rules rewrite fe, he and fh.
// Rewriting, operators, tensors and ranks are all written out here.
use std::collections::BTreeMap;
type El = BTreeMap<String, i64>;
type Ten = BTreeMap<(String, String), i64>;
type Mat = Vec<Vec<i64>>; type Rules = Vec<(&'static str, El)>;
const ORD: &str = "ehf"; const BIG: i64 = 1000003;           // letter order; a large prime

fn add<K: Ord + Clone>(p: &mut BTreeMap<K, i64>, w: K, c: i64) {
    let v = *p.get(&w).unwrap_or(&0) + c;
    if v == 0 { p.remove(&w); } else { p.insert(w, v); }
}
fn el(t: &[(&str, i64)]) -> El { let mut p = El::new(); for &(w, c) in t { add(&mut p, w.to_string(), c) } p }
fn rules(fh: i64) -> Rules {
    vec![("fe", el(&[("ef", 1), ("h", -1)])), ("he", el(&[("eh", 1), ("e", 2)])), ("fh", el(&[("hf", 1), ("f", fh)]))]
}
fn key(w: &str) -> (i64, Vec<usize>) { (-(w.len() as i64), w.chars().map(|c| ORD.find(c).unwrap()).collect()) }
fn sub(p: &El, q: &El) -> El { let mut o = p.clone(); for (w, c) in q { add(&mut o, w.clone(), -c) } o }
fn mul(p: &El, q: &El) -> El {
    let mut o = El::new(); for (u, a) in p { for (v, b) in q { add(&mut o, format!("{}{}", u, v), a * b) } } o
}
fn rule_at<'a>(w: &str, i: usize, r: &'a Rules) -> Option<&'a El> {
    r.iter().find(|(l, _)| w.get(i..i + 2) == Some(*l)).map(|(_, e)| e)
}
fn spots(w: &str, r: &Rules) -> Vec<usize> { (0..w.len().saturating_sub(1)).filter(|&i| rule_at(w, i, r).is_some()).collect() }
fn rewrite(p: &El, w: &str, i: usize, r: &Rules) -> El {     // fire one rule on w[i..i+2]
    let (mut p, mut c) = (p.clone(), 0); c += p.remove(w).unwrap();
    for (v, a) in rule_at(w, i, r).unwrap() { add(&mut p, format!("{}{}{}", &w[..i], v, &w[i + 2..]), c * a) } p
}
fn nf(p: &El, r: &Rules, right: bool) -> El {                 // largest word first, leftmost or rightmost spot
    let mut p = p.clone();
    loop {
        let mut red: Vec<String> = p.keys().filter(|w| !spots(w, r).is_empty()).cloned().collect();
        if red.is_empty() { return p }
        red.sort_by_key(|w| key(w));
        let s = spots(&red[0], r); p = rewrite(&p, &red[0], if right { *s.last().unwrap() } else { s[0] }, r);
    }
}
fn show(p: &El) -> String {
    let (mut ws, mut out): (Vec<&String>, String) = (p.keys().collect(), String::new()); ws.sort_by_key(|w| key(w));
    for w in ws {
        let (c, b, mut s, mut i) = (p[w], w.as_bytes(), String::new(), 0);
        while i < b.len() {
            let mut j = i; while j < b.len() && b[j] == b[i] { j += 1 }
            s.push(b[i] as char); if j > i + 1 { s += &format!("^{}", j - i) } i = j;
        }
        out += if c < 0 { " - " } else { " + " }; if !(c.abs() == 1 && !s.is_empty()) { out += &c.abs().to_string() } out += &s;
    }
    if out.is_empty() { "0".into() } else if &out[1..2] == "+" { out[3..].into() } else { format!("-{}", &out[3..]) }
}
fn words(n: usize) -> Vec<String> {
    if n == 0 { return vec![String::new()] }
    words(n - 1).iter().flat_map(|w| ORD.chars().map(move |c| format!("{}{}", w, c))).collect()
}
fn mons(d: usize) -> Vec<String> {
    (0..=d).flat_map(|k| (0..=k).flat_map(move |a| (0..=k - a).map(move |b| format!("{}{}{}", "e".repeat(a), "h".repeat(b), "f".repeat(k - a - b))))).collect()
}
fn rho(n: usize, x: char) -> Mat {                            // x acting on V_n, basis x^(n-k) y^k
    let mut m = vec![vec![0; n + 1]; n + 1]; for k in 0..=n {
        if x == 'h' { m[k][k] = n as i64 - 2 * k as i64 }
        if x == 'e' && k > 0 { m[k - 1][k] = k as i64 }
        if x == 'f' && k < n { m[k + 1][k] = (n - k) as i64 }
    } m
}
fn mm(a: &Mat, b: &Mat) -> Mat { (0..a.len()).map(|i| (0..b.len()).map(|j| (0..b.len()).map(|t| a[i][t] * b[t][j]).sum()).collect()).collect() }
fn eye(n: usize) -> Mat { (0..n).map(|i| (0..n).map(|j| (i == j) as i64).collect()).collect() }
fn kron(a: &Mat, b: &Mat) -> Mat { let n = b.len(); (0..a.len() * n).map(|i| (0..a.len() * n).map(|j| a[i / n][j / n] * b[i % n][j % n]).collect()).collect() }
fn act(p: &El, gen: &[Mat], n: usize) -> Mat {               // an element of U as an n x n matrix
    let mut out = vec![vec![0; n]; n];
    for (w, c) in p {
        let mut m = eye(n); for ch in w.chars() { m = mm(&m, &gen[ORD.find(ch).unwrap()]) }
        for i in 0..n { for j in 0..n { out[i][j] += c * m[i][j] } }
    }
    out
}
fn delta(p: &El) -> Ten {                                     // algebra map with x -> x(x)1 + 1(x)x
    let mut out = Ten::new();
    for (w, c) in p {
        let mut t = Ten::new(); t.insert((String::new(), String::new()), *c);
        for ch in w.chars() {
            let mut t2 = Ten::new(); for ((a, b), v) in &t { add(&mut t2, (format!("{}{}", a, ch), b.clone()), *v); add(&mut t2, (a.clone(), format!("{}{}", b, ch)), *v) } t = t2;
        }
        for (k, v) in t { add(&mut out, k, v) }
    }
    out
}
fn nf2(t: &Ten, r: &Rules) -> Ten {                           // rewrite inside each tensor factor
    let mut out = Ten::new();
    for ((a, b), c) in t { for (u, x) in nf(&el(&[(a, 1)]), r, false) { for (v, y) in nf(&el(&[(b, 1)]), r, false) { add(&mut out, (u.clone(), v), c * x * y) } } } out
}
fn anti(p: &El) -> El { let mut o = El::new(); for (w, c) in p { add(&mut o, w.chars().rev().collect(), if w.len() % 2 == 0 { *c } else { -c }) } o }
fn powmod(mut b: i64, mut e: i64, q: i64) -> i64 { let mut r = 1; while e > 0 { if e & 1 == 1 { r = r * b % q } b = b * b % q; e >>= 1 } r }
fn rank(rows: &[El], q: i64) -> usize {                        // Gaussian elimination modulo a prime q
    let mut keys: Vec<&String> = rows.iter().flat_map(|r| r.keys()).collect(); keys.sort(); keys.dedup();
    let mut m: Mat = rows.iter().map(|r| keys.iter().map(|k| r.get(*k).unwrap_or(&0).rem_euclid(q)).collect()).collect();
    let mut rk = 0; for col in 0..keys.len() {
        let Some(piv) = (rk..m.len()).find(|&i| m[i][col] != 0) else { continue };
        m.swap(rk, piv); let inv = powmod(m[rk][col], q - 2, q);
        for i in 0..m.len() {
            if i != rk && m[i][col] != 0 {
                let (f, pr) = (m[i][col] * inv % q, m[rk].clone()); for (x, y) in m[i].iter_mut().zip(pr) { *x = (*x - f * y).rem_euclid(q) }
            }
        }
        rk += 1;
    } rk
}
fn yn(b: bool) -> &'static str { if b { "yes" } else { "no" } }
fn frac(v: i64) -> String { if v % 2 == 0 { (v / 2).to_string() } else { format!("{}/2", v) } }
fn flat(ms: &[(usize, Mat)]) -> El {
    let mut o = El::new(); for (n, m) in ms { for (i, r) in m.iter().enumerate() { for (j, v) in r.iter().enumerate() { add(&mut o, format!("{},{},{}", n, i, j), *v) } } } o
}
fn main() {
    let (good, bad) = (rules(2), rules(-2)); let one = |w: &str| el(&[(w, 1)]);
    let (r1, r2) = (nf(&rewrite(&one("fhe"), "fhe", 0, &good), &good, false), nf(&rewrite(&one("fhe"), "fhe", 1, &good), &good, false));
    println!("rules: {}", good.iter().map(|(l, r)| format!("{} -> {}", l, show(r))).collect::<Vec<_>>().join(", "));
    let ov: Vec<String> = good.iter().flat_map(|(a, _)| good.iter().filter(move |(b, _)| a[1..] == b[..1]).map(move |(b, _)| format!("{}{}", a, &b[1..]))).collect();
    println!("overlaps: {}", ov.join(", "));
    println!("(fh)e ends at {}\nf(he) ends at {}; resolves: {}", show(&r1), show(&r2), yn(r1 == r2));
    let cnt: Vec<usize> = (0..5).map(|n| words(n).iter().filter(|w| spots(w, &good).is_empty()).count()).collect();
    let tri: Vec<usize> = (0..5).map(|n| (n + 1) * (n + 2) / 2).collect();
    println!("irreducible words of length 0..4: {:?}; commuting monomials (n+1)(n+2)/2: {:?}", cnt, tri);
    let all_w: Vec<String> = (0..5).flat_map(words).collect();
    let ordered = all_w.iter().filter(|w| spots(w, &good).is_empty()).all(|w| { let mut s: Vec<char> = w.chars().collect(); s.sort_by_key(|c| ORD.find(*c)); s.iter().collect::<String>() == *w });
    let agree = all_w.iter().all(|w| nf(&one(w), &good, false) == nf(&one(w), &good, true));
    println!("every irreducible word is e^a h^b f^c: {}; leftmost and rightmost agree on {} words: {}", yn(ordered), all_w.len(), yn(agree));
    let p3 = mons(3); let gens: Vec<Vec<Mat>> = (0..5).map(|n| ORD.chars().map(|x| rho(n, x)).collect()).collect();
    let rows: Vec<El> = p3.iter().map(|m| flat(&(0..4).map(|n| (n, act(&one(m), &gens[n], n + 1))).collect::<Vec<_>>())).collect();
    let r20 = rank(&rows, BIG);
    let r4 = rank(&p3.iter().map(|m| flat(&[(1, act(&one(m), &gens[1], 2))])).collect::<Vec<_>>(), BIG);
    println!("the {} monomials e^a h^b f^c of degree <= 3 as operators on V_0..V_3: rank {}", p3.len(), r20);
    let c2 = el(&[("ef", 2), ("fe", 2), ("hh", 1)]); let cas = nf(&c2, &good, false);
    let com: Vec<El> = ORD.chars().map(|x| nf(&sub(&mul(&c2, &one(&x.to_string())), &mul(&one(&x.to_string()), &c2)), &good, false)).collect();
    println!("2C = 2ef + 2fe + h^2 rewrites to {}; [2C, e], [2C, h], [2C, f]: {}", show(&cas), com.iter().map(show).collect::<Vec<_>>().join(", "));
    let vals: Vec<i64> = (1..5).map(|n| act(&c2, &gens[n], n + 1)[0][0]).collect();
    let scal = (1..5).all(|n| act(&c2, &gens[n], n + 1) == eye(n + 1).iter().map(|r| r.iter().map(|x| vals[n - 1] * x).collect()).collect::<Mat>());
    println!("C on V_1..V_4: {}; a multiple of the identity each time: {}", vals.iter().map(|&v| frac(v)).collect::<Vec<_>>().join(", "), yn(scal));
    println!("into 2 x 2 matrices: e^2 -> {:?}, ef -> {:?}; the 20 monomials span rank {}", act(&one("ee"), &gens[1], 2), act(&one("ef"), &gens[1], 2), r4);
    let rel: Vec<El> = good.iter().map(|(l, r)| sub(&one(l), r)).collect();
    let dl: Vec<Ten> = rel.iter().map(|p| nf2(&delta(p), &good)).collect();
    let sl: Vec<El> = rel.iter().map(|p| nf(&anti(p), &good, false)).collect();
    let ax: Vec<El> = p3.iter().map(|m| { let mut s = El::new(); for ((a, b), c) in delta(&one(m)) { for (w, v) in mul(&anti(&one(&a)), &one(&b)) { add(&mut s, w, c * v) } } nf(&s, &good, false) }).collect();
    let ax_ok = ax[0] == one("") && ax[1..].iter().all(|e| e.is_empty());
    println!("Delta of the three relations rewrites to {}; S of them to {}", dl.iter().map(|t| if t.is_empty() { "0" } else { "?" }).collect::<Vec<_>>().join(", "), sl.iter().map(show).collect::<Vec<_>>().join(", "));
    println!("S(ef) = fe = {}; m(S x id)Delta = epsilon on all {} monomials: {}", show(&nf(&anti(&one("ef")), &good, false)), p3.len(), yn(ax_ok));
    let two: Vec<Mat> = gens[1].iter().map(|g| { let (a, b) = (kron(g, &eye(2)), kron(&eye(2), g)); (0..4).map(|i| (0..4).map(|j| a[i][j] + b[i][j]).collect()).collect() }).collect();
    let m = act(&c2, &two, 4); let tr: i64 = (0..4).map(|i| m[i][i]).sum();
    let ok2 = mm(&m, &(0..4).map(|i| (0..4).map(|j| m[i][j] - 8 * (i == j) as i64).collect()).collect()) == vec![vec![0; 4]; 4];
    println!("two electrons: trace of 2 Delta(C) = {}, 2 Delta(C) (2 Delta(C) - 8) = 0: {}; C = 4 on {} states, 0 on {}", tr, yn(ok2), tr / 8, 4 - tr / 8);
    println!("adding the two Casimirs instead: C = {} on all 4 states", frac(vals[0] * 2));
    println!("e^2 on one electron: {:?}; Delta(e^2) sends down-down to {} up-up", act(&one("ee"), &gens[1], 2), act(&one("ee"), &two, 4)[0][3]);
    let bino: Vec<(usize, Vec<i64>)> = [2, 3, 5].iter().map(|&p| { let d = delta(&one(&"e".repeat(p))); (p, (1..p).map(|i| d[&("e".repeat(i), "e".repeat(p - i))]).collect()) }).collect();
    let bz = bino.iter().all(|(p, b)| b.iter().all(|c| c % *p as i64 == 0));
    println!("middle coefficients of Delta(e^p): {}; all zero mod p: {}", bino.iter().map(|(p, b)| format!("p = {}: {:?}", p, b)).collect::<Vec<_>>().join("; "), yn(bz));
    let prim = |d: usize| -> Vec<El> { mons(d).iter().map(|m| { let mut t = nf2(&delta(&one(m)), &good); add(&mut t, (m.clone(), String::new()), -1); add(&mut t, (String::new(), m.clone()), -1); t.into_iter().map(|((a, b), c)| (format!("{}|{}", a, b), c)).collect() }).collect() };
    let (kq, k2, k3) = (20 - rank(&prim(3), BIG), 10 - rank(&prim(2), 2), 20 - rank(&prim(3), 3));
    println!("primitive elements of degree <= 3 over Q: dimension {}; over F_2, degree <= 2: {}; over F_3, degree <= 3: {}", kq, k2, k3);
    let (b1, b2) = (nf(&rewrite(&one("fhe"), "fhe", 0, &bad), &bad, false), nf(&rewrite(&one("fhe"), "fhe", 1, &bad), &bad, false));
    println!("mistake, [h, f] = 2f breaks Jacobi: the two ends of fhe differ by {}", show(&sub(&b1, &b2)));
    assert!(r1 == r2 && cnt == tri && ordered && agree);         // diamond lemma: overlap and two strategies
    assert!(r20 == 20 && r4 == 4);                                // PBW independence, seen from outside
    assert!(com.iter().all(|c| c.is_empty()) && scal && vals == (1..5).map(|n| n * (n + 2)).collect::<Vec<i64>>());
    assert!(dl.iter().all(|t| t.is_empty()) && sl.iter().all(|e| e.is_empty()) && ax_ok);
    assert!(tr == 24 && ok2 && kq == 3 && k2 == 6 && k3 == 6 && b1 != b2);
    assert!(prim(1)[1..4].iter().all(|e| e.is_empty()) && bz);
    println!("ALL CHECKS PASS");
}

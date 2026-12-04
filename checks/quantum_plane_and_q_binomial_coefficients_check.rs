// The quantum plane and q-binomial coefficients -- the check behind the card.  std only.
// A polynomial in q is a Vec of integer coefficients from q^0 up.  Roads: q-Pascal against word
// inversions against the product formula; normal ordering in the plane by the rule yx -> q xy; subspaces
// of F_2^4 and F_3^4 by search, against ordered bases and row-reduced forms; quantum matrices by rewriting.
use std::collections::{BTreeMap, BTreeSet};
#[derive(Clone, Copy, PartialEq, Debug)]
struct Fr(i128, i128); // exact fraction in lowest terms; checked_mul stops the run on overflow
fn gcd(a: i128, b: i128) -> i128 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn fr(n: i128, d: i128) -> Fr { let g = gcd(n, d) * d.signum(); Fr(n / g, d / g) }
fn fa(a: Fr, b: Fr) -> Fr { fr(a.0.checked_mul(b.1).unwrap() + b.0.checked_mul(a.1).unwrap(), a.1.checked_mul(b.1).unwrap()) }
fn fm(a: Fr, b: Fr) -> Fr { fr(a.0.checked_mul(b.0).unwrap(), a.1.checked_mul(b.1).unwrap()) }
fn fs(a: Fr) -> String { if a.1 == 1 { format!("{}", a.0) } else { format!("{}/{}", a.0, a.1) } }
type P = Vec<i128>;
fn trim(mut a: P) -> P { while a.len() > 1 && *a.last().unwrap() == 0 { a.pop(); } a }
fn padd(a: &P, b: &P) -> P { trim((0..a.len().max(b.len())).map(|i| a.get(i).unwrap_or(&0) + b.get(i).unwrap_or(&0)).collect()) }
fn pmul(a: &P, b: &P) -> P { trim((0..a.len() + b.len() - 1).map(|k| (0..a.len()).filter(|&i| k >= i && k - i < b.len()).map(|i| a[i] * b[k - i]).sum()).collect()) }
fn pdiv(a: &P, b: &P) -> P { let (mut a, mut out) = (a.clone(), vec![0; a.len() - b.len() + 1]); // exact: b has leading coefficient 1
    for i in (0..out.len()).rev() { out[i] = a[i + b.len() - 1]; for j in 0..b.len() { a[i + j] -= out[i] * b[j]; } }
    assert!(a.iter().all(|&x| x == 0), "division left a remainder"); trim(out)
}
fn qfact(n: usize) -> P { if n == 0 { vec![1] } else { pmul(&qfact(n - 1), &vec![1; n]) } }
fn ev(a: &P, x: i128, m: i128) -> i128 { let s = a.iter().rev().fold(0, |s, &c| s * x + c); if m > 0 { s.rem_euclid(m) } else { s } }
fn fp(a: &P) -> String {
    let t: Vec<String> = a.iter().enumerate().filter(|(_, &c)| c != 0).map(|(i, &c)| {
        let m = if i == 0 { String::new() } else if i == 1 { "q".to_string() } else { format!("q^{}", i) };
        if c == 1 && i > 0 { m } else { format!("{}{}", c, m) } }).collect(); t.join(" + ")
}
type El = BTreeMap<Vec<u8>, Fr>;
type Rules = BTreeMap<Vec<u8>, Vec<(Fr, Vec<u8>)>>;
fn nf(el: &El, r: &Rules) -> El { // normal form: rewrite a pair that has a rule, until none is left
    let (mut out, mut todo) = (El::new(), el.iter().map(|(w, c)| (w.clone(), *c)).collect::<Vec<_>>());
    while let Some((w, c)) = todo.pop() {
        match (0..w.len().saturating_sub(1)).find(|&i| r.contains_key(&w[i..i + 2])) {
            None => { let e = out.entry(w).or_insert(fr(0, 1)); *e = fa(*e, c); }
            Some(i) => for (c2, v) in &r[&w[i..i + 2]] { let mut n = w[..i].to_vec(); n.extend(v); n.extend(&w[i + 2..]); todo.push((n, fm(c, *c2))); },
        } }
    out.retain(|_, c| c.0 != 0); out
}
fn mul(e: &El, f: &El, r: &Rules) -> El { let mut m = El::new();
    for (u, c) in e { for (v, d) in f { let mut w = u.clone(); w.extend(v); let x = m.entry(w).or_insert(fr(0, 1)); *x = fa(*x, fm(*c, *d)); } } nf(&m, r) }
fn comb(e: &El, f: &El, r: &Rules, s: Fr) -> El { let mut m = e.clone();
    for (w, c) in f { let x = m.entry(w.clone()).or_insert(fr(0, 1)); *x = fa(*x, fm(s, *c)); } nf(&m, r) }
fn lin(t: &[(Fr, &str)]) -> El { t.iter().map(|(c, w)| (w.as_bytes().to_vec(), *c)).collect() }
fn fe(e: &El) -> String { // print an element, x x x as x^3
    let mut s = String::new();
    for (w, c) in e {
        let mut r = String::new(); let mut i = 0;
        while i < w.len() { let mut j = i; while j < w.len() && w[j] == w[i] { j += 1; }
            r.push(w[i] as char); if j - i > 1 { r += &format!("^{}", j - i); } i = j; }
        let a = Fr(c.0.abs(), c.1); let t = if a == fr(1, 1) && !w.is_empty() { r } else { fs(a) + &r };
        s += &if s.is_empty() { (if c.0 < 0 { "-" } else { "" }).to_string() + &t } else { (if c.0 < 0 { " - " } else { " + " }).to_string() + &t };
    } if s.is_empty() { "0".to_string() } else { s }
}
fn one(n: i128) -> Fr { fr(n, 1) }
fn power(n: usize, q: i128) -> El {
    let r: Rules = [(b"yx".to_vec(), vec![(one(q), b"xy".to_vec())])].into_iter().collect();
    if n == 0 { lin(&[(one(1), "")]) } else { mul(&power(n - 1, q), &lin(&[(one(1), "x"), (one(1), "y")]), &r) }
}
fn subspaces(p: u8, n: usize) -> Vec<usize> { // dimension k + 1: span of a k-dimensional one and one more vector
    let mut vecs: Vec<Vec<u8>> = vec![vec![]];
    for _ in 0..n { vecs = vecs.iter().flat_map(|v| (0..p).map(move |t| { let mut w = v.clone(); w.push(t); w })).collect(); }
    let mut lev: Vec<BTreeSet<Vec<Vec<u8>>>> = vec![[vec![vec![0u8; n]]].into_iter().collect()];
    for _ in 0..n {
        let mut nx = BTreeSet::new();
        for s in lev.last().unwrap() { for v in &vecs { if s.contains(v) { continue; }
            let sp: BTreeSet<Vec<u8>> = s.iter().flat_map(|x| (0..p).map(move |t| (0..n).map(|i| (x[i] + t * v[i]) % p).collect())).collect();
            nx.insert(sp.into_iter().collect::<Vec<_>>()); } }
        lev.push(nx); } lev.iter().map(|l| l.len()).collect()
}
fn bases(p: i128, n: u32, k: u32) -> (i128, i128) { // ordered lists of k independent vectors, in F_p^n and in F_p^k
    ((0..k).map(|i| p.pow(n) - p.pow(i)).product(), (0..k).map(|i| p.pow(k) - p.pow(i)).product())
}
fn free(n: usize, piv: &[usize]) -> usize { piv.iter().map(|&c| n - 1 - c - piv.iter().filter(|&&d| d > c).count()).sum() }
fn qm(q: Fr, qp: Fr) -> Rules { // O_q(M_2) in a..d and a copy A..D; the plane x, y with its own qp
    let mut r = Rules::new(); r.insert(b"yx".to_vec(), vec![(qp, b"xy".to_vec())]);
    for s in ["abcd", "ABCD"] { let g: Vec<char> = s.chars().collect(); let w = |i: usize, j: usize| format!("{}{}", g[i], g[j]).into_bytes();
        for (k, o, c) in [((1, 0), (0, 1), q), ((2, 0), (0, 2), q), ((2, 1), (1, 2), one(1)), ((3, 1), (1, 3), q), ((3, 2), (2, 3), q)] {
            r.insert(w(k.0, k.1), vec![(c, w(o.0, o.1))]); }
        r.insert(w(3, 0), vec![(one(1), w(0, 3)), (fa(q, fr(-q.1, q.0)), w(1, 2))]); }
    for u in "ABCDxy".chars() { for l in "abcd".chars() { r.insert(format!("{}{}", u, l).into_bytes(), vec![(one(1), format!("{}{}", l, u).into_bytes())]); } }
    r // the two tensor factors commute
}
fn sub(rel: &El, im: &BTreeMap<u8, El>, r: &Rules, rev: bool) -> El { // put images in for letters; rev = an anti-map such as S
    let mut out = El::new();
    for (w, c) in rel { let (mut t, mut ws): (El, Vec<u8>) = ([(vec![], *c)].into_iter().collect(), w.clone()); if rev { ws.reverse(); }
        for ch in ws { t = mul(&t, &im[&ch], r); } out = comb(&out, &t, r, one(1)); } out
}
fn main() {
    let mut g: Vec<Vec<P>> = vec![vec![vec![1]]]; // Road 1: q-Pascal.  Road 2: word inversions.  Road 3: product formula.
    for n in 1..15 { let row = (0..=n).map(|k| { let a = if k < n { g[n - 1][k].clone() } else { vec![0] };
        let mut b = vec![0; n - k]; if k > 0 { b.extend(&g[n - 1][k - 1]); } else { b = vec![0]; } padd(&a, &b) }).collect(); g.push(row); }
    for n in 0..8usize { let mut w = vec![vec![0i128; n * n + 1]; n + 1];
        for m in 0..1u32 << n { let y = |i: usize| m >> i & 1 == 1;
            let inv = (0..n).map(|i| (i + 1..n).filter(|&j| y(i) && !y(j)).count()).sum::<usize>();
            w[n - m.count_ones() as usize][inv] += 1; }
        for k in 0..=n { assert!(g[n][k] == trim(w[k].clone()) && g[n][k] == pdiv(&qfact(n), &pmul(&qfact(k), &qfact(n - k))), "{} {}", n, k); } }
    println!("== Gaussian coefficients [n k]_q ==");
    for k in 0..5 { println!("[4 {}] = {}", k, fp(&g[4][k])); }
    println!("q-Pascal, word inversions and [n]!/([k]![n-k]!) agree for every n <= 7");
    let ws: Vec<String> = (0..16u32).rev().filter(|m| m.count_ones() == 2).map(|m| { let w: Vec<char> = (0..4).map(|i| if m >> (3 - i) & 1 == 1 { 'x' } else { 'y' }).collect();
        format!("{}:{}", w.iter().collect::<String>(), (0..4).map(|i| (i + 1..4).filter(|&j| w[i] == 'y' && w[j] == 'x').count()).sum::<usize>()) }).collect();
    println!("words with two x and two y, q to the number of y before x: {}", ws.join(" "));
    let (f4, f2) = (ev(&qfact(4), 2, 0), ev(&qfact(2), 2, 0)); println!("q = 2: [1], [2], [3], [4] = {}; [4]!/([2]! [2]!) = {}/({} x {}) = {}", (1..5).map(|j| ev(&vec![1; j], 2, 0).to_string()).collect::<Vec<_>>().join(", "), f4, f2, f2, f4 / (f2 * f2));
    let t: Vec<String> = g[4][2].iter().enumerate().map(|(i, c)| (c * 2i128.pow(i as u32)).to_string()).collect();
    println!("at q = 1: [4 2] = {}; at q = 2: {} = {}", ev(&g[4][2], 1, 0), t.join(" + "), ev(&g[4][2], 2, 0));
    println!("== the quantum plane, yx = q xy ==");
    let e = power(4, 2); println!("q = 2: (x + y)^4 = {}", fe(&e));
    for k in 0..5 { assert!(e[&format!("{}{}", "x".repeat(k), "y".repeat(4 - k)).into_bytes()] == one(ev(&g[4][k], 2, 0))); }
    for n in [2, 4, 3] { println!("q = -1: (x + y)^{} = {}", n, fe(&power(n, -1))); }
    assert!(power(2, -1) == lin(&[(one(1), "xx"), (one(1), "yy")]) && power(4, -1)[&b"xxyy".to_vec()] == one(2));
    let rm: Rules = [(b"yx".to_vec(), vec![(one(-1), b"xy".to_vec())])].into_iter().collect();
    assert!(mul(&lin(&[(one(1), "y")]), &lin(&[(one(1), "xx")]), &rm) == lin(&[(one(1), "xxy")]));
    println!("q = -1: y x^2 = x^2 y, so x^2 commutes with both letters");
    let gi = |a: &P| { let (re, im) = a.iter().enumerate().fold((0, 0), |(r, s), (i, c)| (r + c * [1, 0, -1, 0][i % 4], s + c * [0, 1, 0, -1][i % 4])); format!("{} + {}i", re, im) };
    println!("q = -1 (order 2): [4 1], [4 2], [4 3] = {}", [1, 2, 3].map(|k| ev(&g[4][k], -1, 0).to_string()).join(", "));
    println!("q = i (order 4): [4 1], [4 2], [4 3] = {}", [1, 2, 3].map(|k| gi(&g[4][k])).join(", "));
    assert!([1, 2, 3].iter().all(|&k| gi(&g[4][k]) == "0 + 0i") && ev(&g[4][2], -1, 0) == 2);
    for (q, n) in [(2, 3), (3, 6), (1, 7), (-1, 14)] { let r: Vec<String> = (1..n).map(|k| ev(&g[n][k], q, 7).to_string()).collect();
        assert!(r.iter().all(|x| x == "0")); println!("q = {} in F_7 (order {}): [{} k] for 0 < k < {} = {}", q, (1..7).find(|&d| q.pow(d).rem_euclid(7) == 1).unwrap(), n, n, r.join(", ")); }
    println!("== subspaces of F_p^4 ==");
    for p in [2u8, 3] { let cnt = subspaces(p, 4);
        for k in 0..5 { let (a, b) = bases(p as i128, 4, k as u32); assert!(cnt[k] as i128 == ev(&g[4][k], p as i128, 0) && cnt[k] as i128 == a / b); }
        println!("F_{}^4: subspaces of dimension 0..4 = {}; all {}", p, cnt.iter().map(|c| c.to_string()).collect::<Vec<_>>().join(", "), cnt.iter().sum::<usize>()); }
    let (num, den) = bases(2, 4, 2); println!("ordered bases: 15 x 14 = {} pairs, each plane has 3 x 2 = {}, so {} planes", num, den, num / den);
    for n in 1..7usize { for k in 0..=n { let mut f = vec![0i128; k * (n - k) + 1];
        for m in 0..1u32 << n { if m.count_ones() as usize == k { let piv: Vec<usize> = (0..n).filter(|&i| m >> i & 1 == 1).collect(); f[free(n, &piv)] += 1; } }
        assert!(trim(f) == g[n][k]); } }
    let mut rr = vec![]; for a in 0..4 { for b in a + 1..4 { rr.push(format!("{}{}:{}", a + 1, b + 1, free(4, &[a, b]))); } }
    println!("row-reduced 2 x 4, free entries by pivot columns: {}", rr.join(" "));
    println!("q = 6: [4 2]_6 = {}, but no field has 6 elements", ev(&g[4][2], 6, 0));
    let q = one(2); let r = qm(q, q); let qi = fr(-1, 2);
    let gg: BTreeMap<u8, El> = "abcd".bytes().map(|c| (c, lin(&[(one(1), &(c as char).to_string())]))).collect();
    let rels = [lin(&[(one(1), "ba"), (one(-2), "ab")]), lin(&[(one(1), "ca"), (one(-2), "ac")]), lin(&[(one(1), "cb"), (one(-1), "bc")]),
        lin(&[(one(1), "db"), (one(-2), "bd")]), lin(&[(one(1), "dc"), (one(-2), "cd")]), lin(&[(one(1), "da"), (one(-1), "ad"), (fr(-3, 2), "bc")])];
    println!("== quantum matrices O_q(M_2), q = {} ==", fs(q));
    let rw = |w: &str, i: usize| -> El { let w = w.as_bytes(); r[&w[i..i + 2]].iter().map(|(c, v)| { let mut n = w[..i].to_vec(); n.extend(v); n.extend(&w[i + 2..]); (n, *c) }).collect() };
    assert!(["dcb", "dca", "dba", "cba"].iter().all(|t| nf(&rw(t, 0), &r) == nf(&rw(t, 1), &r)));
    println!("overlaps dcb, dca, dba, cba each rewrite to one normal form: basis a^i b^j c^k d^l");
    let qmove = |x: &El, y: &El, r: &Rules| comb(&mul(y, x, r), &mul(x, y, r), r, fr(-q.0, q.1));
    let (x, y) = (lin(&[(one(1), "ax"), (one(1), "by")]), lin(&[(one(1), "cx"), (one(1), "dy")]));
    let (x2, y2) = (lin(&[(one(1), "ax"), (one(1), "cy")]), lin(&[(one(1), "bx"), (one(1), "dy")]));
    assert!(qmove(&x, &y, &r).is_empty() && qmove(&x2, &y2, &r).is_empty());
    println!("columns and rows both keep yx = q xy: y'x' - q x'y' = 0");
    let dl: BTreeMap<u8, El> = [(b'a', lin(&[(one(1), "aA"), (one(1), "bC")])), (b'b', lin(&[(one(1), "aB"), (one(1), "bD")])),
        (b'c', lin(&[(one(1), "cA"), (one(1), "dC")])), (b'd', lin(&[(one(1), "cB"), (one(1), "dD")]))].into_iter().collect();
    assert!(rels.iter().all(|rl| sub(rl, &dl, &r, false).is_empty())); println!("Delta respects all six relations");
    let det = lin(&[(one(1), "ad"), (qi, "bc")]); assert!(nf(&lin(&[(one(1), "da"), (one(-2), "bc")]), &r) == det);
    assert!(gg.values().all(|z| comb(&mul(&det, z, &r), &mul(z, &det, &r), &r, one(-1)).is_empty()));
    println!("det_q = {} = da - {}bc; it commutes with a, b, c, d", fe(&det), fs(q));
    assert!(sub(&det, &dl, &r, false) == mul(&det, &lin(&[(one(1), "AD"), (qi, "BC")]), &r));
    let ep: BTreeMap<u8, El> = [(b'a', lin(&[(one(1), "")])), (b'b', El::new()), (b'c', El::new()), (b'd', lin(&[(one(1), "")]))].into_iter().collect();
    assert!(sub(&det, &ep, &r, false) == lin(&[(one(1), "")]));
    println!("Delta(det_q) = det_q (x) det_q and eps(det_q) = 1");
    let anti = |sb: Fr| { // S on the generators; the matrices S(T) T and T S(T)
        let s: BTreeMap<u8, El> = [(b'a', gg[&b'd'].clone()), (b'b', lin(&[(sb, "b")])), (b'c', lin(&[(qi, "c")])), (b'd', gg[&b'a'].clone())].into_iter().collect();
        let t = [[b'a', b'b'], [b'c', b'd']];
        let st = |i: usize, j: usize| comb(&mul(&s[&t[i][0]], &gg[&t[0][j]], &r), &mul(&s[&t[i][1]], &gg[&t[1][j]], &r), &r, one(1));
        let ts = |i: usize, j: usize| comb(&mul(&gg[&t[i][0]], &s[&t[0][j]], &r), &mul(&gg[&t[i][1]], &s[&t[1][j]], &r), &r, one(1));
        let (l, rt) = ([0, 1].map(|i| [0, 1].map(|j| st(i, j))), [0, 1].map(|i| [0, 1].map(|j| ts(i, j)))); (s, l, rt) };
    let (s, l, rt) = anti(one(-2)); let want = [[det.clone(), El::new()], [El::new(), det.clone()]];
    assert!(l == want && rt == want && rels.iter().all(|rl| sub(rl, &s, &r, true).is_empty()));
    println!("S(a) = d, S(b) = -qb, S(c) = -c/q, S(d) = a: S(T) T = T S(T) = det_q I; S reverses the relations");
    println!("q = 1: da = {} ; det_q = ad - bc; S(T) = adjugate", fe(&nf(&lin(&[(one(1), "da")]), &qm(one(1), one(1)))));
    println!("== what breaks ==");
    println!("commuting entries on the q = 2 plane: y'x' - 2x'y' = {}", fe(&qmove(&x, &y, &qm(one(1), q))));
    let wd = lin(&[(one(1), "ad"), (one(-1), "bc")]);
    println!("ad - bc in place of det_q: (ad - bc)a - a(ad - bc) = {}", fe(&comb(&mul(&wd, &gg[&b'a'], &r), &mul(&gg[&b'a'], &wd, &r), &r, one(-1))));
    println!("S(b) = -b: entry 1,2 of S(T) T = {}", fe(&anti(one(-1)).1[0][1]));
    println!("ALL CHECKS PASS");
}

// Weyl algebra A_1 -- the check behind the card.  Rust std only.
// An element maps (i, j) to c: the sum of c x^i d^j over normal words (x left of d).
// Roads: the product formula against rewriting dx -> xd + 1 letter by letter; products
// against composing actions on polynomials; the trace obstruction against an exhaustive
// search over F_2 and F_3; dim V^n built by multiplying against (n + 1)(n + 2)/2.
use std::collections::BTreeMap;
type El = BTreeMap<(usize, usize), i128>;
type Mat = Vec<Vec<i128>>;

fn clean(a: &El, p: i128) -> El {
    a.iter().map(|(k, &c)| (*k, if p > 0 { c.rem_euclid(p) } else { c })).filter(|(_, c)| *c != 0).collect()
}
fn fact(n: usize) -> i128 { (1..=n as i128).product() }
fn comb(n: usize, k: usize) -> i128 { fact(n) / (fact(k) * fact(n - k)) }
fn el(v: &[((usize, usize), i128)]) -> El { v.iter().cloned().collect() }

// (x^i d^j)(x^k d^l) = sum_t t! C(j,t) C(k,t) x^(i+k-t) d^(j+l-t)
fn mul(a: &El, b: &El, p: i128) -> El {
    let mut out = El::new();
    for (&(i, j), &u) in a { for (&(k, l), &v) in b { for t in 0..=j.min(k) {
        let c = u * v * fact(t) * comb(j, t) * comb(k, t);
        *out.entry((i + k - t, j + l - t)).or_insert(0) += if p > 0 { c % p } else { c };
    } } }
    clean(&out, p)
}
fn br(a: &El, b: &El, p: i128) -> El {
    let mut out = mul(a, b, p);
    for (k, c) in mul(b, a, p) { *out.entry(k).or_insert(0) -= c; }
    clean(&out, p)
}
// normal form of a word in the letters x, d, using only dx -> xd + 1
fn rewrite(word: &str) -> El {
    let (mut todo, mut out) = (BTreeMap::from([(word.to_string(), 1i128)]), El::new());
    while let Some((w, c)) = todo.pop_first() {
        match w.find("dx") {
            None => *out.entry((w.matches('x').count(), w.matches('d').count())).or_insert(0) += c,
            Some(s) => for nw in [format!("{}xd{}", &w[..s], &w[s + 2..]), format!("{}{}", &w[..s], &w[s + 2..])] {
                *todo.entry(nw).or_insert(0) += c;
            },
        }
    }
    clean(&out, 0)
}
// apply an operator to a polynomial f = [f_0, f_1, ...]
fn act(a: &El, f: &[i128], p: i128) -> Vec<i128> {
    let mut out = vec![0i128; f.len() + a.keys().map(|k| k.0).max().unwrap()];
    for (&(i, j), &c) in a {
        let mut g = f.to_vec();
        for _ in 0..j { g = (1..g.len()).map(|m| m as i128 * g[m]).collect(); }
        for (m, gm) in g.iter().enumerate() { out[m + i] += c * gm; }
    }
    if p > 0 { out = out.iter().map(|v| v.rem_euclid(p)).collect(); }
    while out.last() == Some(&0) { out.pop(); }
    out
}
fn mono(i: usize, j: usize, c: i128) -> String {
    let pt = |l: &str, e: usize| if e == 0 { String::new() } else if e == 1 { l.to_string() } else { format!("{}^{}", l, e) };
    let s = [pt("x", i), pt("d", j)].iter().filter(|t| !t.is_empty()).cloned().collect::<Vec<_>>().join(" ");
    let cs = if c != 1 || s.is_empty() { c.to_string() } else { String::new() };
    format!("{}{}{}", cs, if !s.is_empty() && c != 1 { " " } else { "" }, s)
}
// leading total degree first, then higher power of x first
fn fmt(a: &El) -> String {
    let mut ks: Vec<_> = a.keys().cloned().collect();
    ks.sort_by_key(|&(i, j)| (-((i + j) as i64), -(i as i64)));
    let s = ks.iter().map(|&(i, j)| mono(i, j, a[&(i, j)])).collect::<Vec<_>>().join(" + ").replace("+ -", "- ");
    if s.is_empty() { "0".to_string() } else { s }
}
fn poly(f: &[i128]) -> String { fmt(&f.iter().enumerate().filter(|(_, c)| **c != 0).map(|(m, c)| ((m, 0), *c)).collect()) }
fn mm(a: &Mat, b: &Mat, p: i128) -> Mat {
    (0..a.len()).map(|r| (0..b[0].len()).map(|c| (0..b.len()).map(|t| a[r][t] * b[t][c]).sum::<i128>() % p).collect()).collect()
}
fn eye(n: usize) -> Mat { (0..n).map(|r| (0..n).map(|c| (r == c) as i128).collect()).collect() }
fn sub(a: &Mat, b: &Mat, p: i128) -> Mat {
    a.iter().zip(b).map(|(r1, r2)| r1.iter().zip(r2).map(|(u, v)| (u - v).rem_euclid(p)).collect()).collect()
}
// pairs of n by n matrices over F_p with DX - XD = I
fn solutions(n: usize, p: i128) -> usize {
    let total = (p as usize).pow((n * n) as u32);
    let mats: Vec<Mat> = (0..total).map(|mut v| {
        let mut e = vec![0i128; n * n];
        for s in (0..n * n).rev() { e[s] = (v % p as usize) as i128; v /= p as usize; }
        (0..n).map(|r| e[r * n..(r + 1) * n].to_vec()).collect()
    }).collect();
    mats.iter().map(|dm| mats.iter().filter(|xm| sub(&mm(dm, xm, p), &mm(xm, dm, p), p) == eye(n)).count()).sum()
}
fn pw(m: &Mat, e: usize) -> Mat { if e == 0 { eye(3) } else { mm(m, &pw(m, e - 1), 3) } }
fn modpow(mut b: i128, mut e: i128, p: i128) -> i128 { let mut r = 1; while e > 0 { if e & 1 == 1 { r = r * b % p; } b = b * b % p; e >>= 1; } r }
// row reduction over F_p; returns the nonzero reduced rows
fn rank(mut rows: Mat, p: i128) -> Mat {
    let mut r = 0;
    for c in 0..rows.first().map_or(0, |row| row.len()) {
        let piv = match (r..rows.len()).find(|&k| rows[k][c] % p != 0) { Some(k) => k, None => continue };
        rows.swap(r, piv);
        let inv = modpow(rows[r][c].rem_euclid(p), p - 2, p);
        rows[r] = rows[r].iter().map(|v| v * inv % p).collect();
        for k in 0..rows.len() {
            let f = rows[k][c];
            if k != r && f % p != 0 { rows[k] = rows[k].iter().zip(&rows[r]).map(|(u, v)| (u - f * v).rem_euclid(p)).collect(); }
        }
        r += 1;
    }
    rows.truncate(r); rows
}
fn main() {
    let (x, d, one) = (el(&[((1, 0), 1)]), el(&[((0, 1), 1)]), el(&[((0, 0), 1)]));
    println!("d x^3 = {} | d^2 x^3 = {}", fmt(&mul(&d, &el(&[((3, 0), 1)]), 0)), fmt(&mul(&el(&[((0, 2), 1)]), &el(&[((3, 0), 1)]), 0)));
    let mut words = vec![String::new()];
    for n in 1..9 { for b in 0..(1usize << n) { words.push((0..n).map(|s| if b >> (n - 1 - s) & 1 == 0 { 'x' } else { 'd' }).collect()); } }
    for w in &words {
        let mut prod = one.clone();
        for ch in w.chars() { prod = mul(&prod, if ch == 'x' { &x } else { &d }, 0); }
        assert!(rewrite(w) == prod, "{}", w);
    }
    println!("rewriting ddxxx gives {} | formula = rewriting on {} words", fmt(&rewrite("ddxxx")), words.len());
    let f = vec![2i128, 1];
    let (lhs, rhs) = (act(&d, &act(&el(&[((3, 0), 1)]), &f, 0), 0), act(&el(&[((3, 1), 1), ((2, 0), 3)]), &f, 0));
    assert!(lhs == rhs && lhs == vec![0, 0, 6, 4]);
    println!("f = 2 + x: x^3 f = {} | d(x^3 f) = {} | 3x^2 f = {} | (x^3 d + 3x^2) f = {}", poly(&act(&el(&[((3, 0), 1)]), &f, 0)), poly(&lhs), poly(&act(&el(&[((2, 0), 3)]), &f, 0)), poly(&rhs));
    let test = vec![3i128, -1, 0, 2, 5, 0, 0, 1];
    let nw: Vec<(usize, usize)> = (0..4).flat_map(|i| (0..4).map(move |j| (i, j))).collect();
    for &a in &nw { for &b in &nw { let (ea, eb) = (el(&[(a, 1)]), el(&[(b, 1)])); assert!(act(&mul(&ea, &eb, 0), &test, 0) == act(&ea, &act(&eb, &test, 0), 0)); } }
    assert!(act(&br(&d, &x, 0), &test, 0) == test);
    println!("product = composition of actions on {} pairs of words; dx - xd acts as the identity", nw.len() * nw.len());
    let a = el(&[((2, 1), 1), ((1, 0), 1)]);
    let s1 = br(&d, &a, 0); let s2 = br(&d, &s1, 0); let s3 = br(&s2, &x, 0);
    println!("ideal descent from x^2 d + x: {} -> {} -> {} -> {}", fmt(&a), fmt(&s1), fmt(&s2), fmt(&s3));
    assert!(s3 == el(&[((0, 0), 2)]));
    let ks = [(0, 0), (1, 0), (0, 1), (1, 1)];
    let mut small: Vec<El> = Vec::new();
    for v in 0..81 { let e: El = (0..4).map(|s| (ks[s], (v / 3i128.pow(3 - s as u32)) % 3 - 1)).collect(); let e = clean(&e, 0); if !e.is_empty() { small.push(e); } }
    let zero = small.iter().map(|s| small.iter().filter(|t| mul(s, t, 0).is_empty()).count()).sum::<usize>();
    assert!(zero == 0);
    println!("zero products among {} pairs of nonzero elements: {}", small.len() * small.len(), zero);
    let counts: Vec<(usize, i128, usize)> = [(1, 2), (2, 2), (1, 3), (2, 3)].iter().map(|&(n, p)| (n, p, solutions(n, p))).collect();
    println!("pairs with DX - XD = I: {}", counts.iter().map(|(n, p, c)| format!("n={} over F_{}: {}", n, p, c)).collect::<Vec<_>>().join(", "));
    assert!(counts.iter().filter(|(n, p, _)| *n as i128 % p != 0).all(|c| c.2 == 0) && counts[1].2 > 0);
    let xm: Mat = vec![vec![0, 0, 0], vec![1, 0, 0], vec![0, 1, 0]]; // columns: images of 1, x, x^2 in F_3[x]/(x^3)
    let dm: Mat = vec![vec![0, 1, 0], vec![0, 0, 2], vec![0, 0, 0]];
    let comm = sub(&mm(&dm, &xm, 3), &mm(&xm, &dm, 3), 3);
    assert!(comm == eye(3) && pw(&xm, 3) == vec![vec![0; 3]; 3] && pw(&dm, 3) == vec![vec![0; 3]; 3]);
    println!("F_3 example on 1, x, x^2: DX - XD = I, X^3 = 0, D^3 = 0, trace of I = {}", (0..3).map(|r| eye(3)[r][r]).sum::<i128>() % 3);
    let flat: Mat = (0..3).flat_map(|i| (0..3).map(move |j| (i, j))).map(|(i, j)| mm(&pw(&xm, i), &pw(&dm, j), 3).concat()).collect();
    let r9 = rank(flat, 3).len(); assert!(r9 == 9);
    println!("the 9 matrices X^i D^j (i, j < 3) span a space of dimension {} in M_3(F_3)", r9);
    let (x3, d3) = (el(&[((3, 0), 1)]), el(&[((0, 3), 1)]));
    let c3 = [fmt(&br(&d, &x3, 0)), fmt(&br(&d3, &x, 0)), fmt(&br(&d, &x3, 3)), fmt(&br(&d3, &x, 3))];
    assert!(c3[0] == "3 x^2" && c3[1] == "3 d^2" && c3[2] == "0" && c3[3] == "0");
    println!("[d, x^3], [d^3, x] over Q: {} , {} | over F_3: {} , {}", c3[0], c3[1], c3[2], c3[3]);
    println!("d^3 on 1 + x + ... + x^9 over F_3: {} | over Q: {}", poly(&act(&d3, &[1; 10], 3)), poly(&act(&d3, &[1; 10], 0)));
    let pp: i128 = 1_000_003;
    let keys: Vec<(usize, usize)> = (0..11).flat_map(|i| (0..11).map(move |j| (i, j))).filter(|&(i, j)| i + j <= 10).collect();
    let (mut basis, mut dims) = (vec![one.clone()], vec![1usize]);
    for n in 1..11 {
        let prods: Vec<El> = basis.iter().flat_map(|b| [&one, &x, &d].map(|g| mul(b, g, pp))).collect();
        assert!(prods.iter().all(|q| q.keys().all(|&(i, j)| i + j <= n)));
        let rows: Mat = prods.iter().map(|q| keys.iter().map(|k| *q.get(k).unwrap_or(&0)).collect()).collect();
        basis = rank(rows, pp).iter().map(|row| keys.iter().zip(row).filter(|(_, v)| **v != 0).map(|(k, v)| (*k, *v)).collect()).collect();
        dims.push(basis.len());
    }
    assert!(dims == (0..11).map(|n| (n + 1) * (n + 2) / 2).collect::<Vec<usize>>());
    println!("dim V^n, n = 0..10: {:?} | log 66 / log 10 = {:.4}", dims, 66f64.ln() / 10f64.ln());
    let wrong = [act(&el(&[((3, 1), 1)]), &f, 0), act(&el(&[((3, 1), 1), ((2, 0), -3)]), &f, 0)];
    println!("what breaks, f = 2 + x: x^3 d alone gives {} | sign flipped: {}", poly(&wrong[0]), poly(&wrong[1]));
    assert!(wrong[0] == vec![0, 0, 0, 1] && wrong[1] == vec![0, 0, -6, -2]);
    println!("ALL CHECKS PASS");
}

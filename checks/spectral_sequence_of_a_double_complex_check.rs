// The spectral sequence of a double complex, on Tor(Z/4, Z/6): the same check in Rust.
// Standard library only, no crates.  Homology over Z comes from a Smith normal form
// written out below; homology of finite groups comes from listing every element.
use std::collections::{BTreeMap, HashSet};
type Mat = Vec<Vec<i64>>; type Cells = BTreeMap<(i64, i64), i64>;

fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn fdiv(a: i64, b: i64) -> i64 { let q = a / b; if a % b != 0 && ((a < 0) != (b < 0)) { q - 1 } else { q } }

fn snf(m: &Mat) -> Vec<i64> {
    let (mut a, mut d, mut t) = (m.clone(), vec![], 0);
    let (rows, cols) = (a.len(), if a.is_empty() { 0 } else { a[0].len() });
    while t < rows.min(cols) {
        let mut best: Option<(i64, usize, usize)> = None;
        for i in t..rows { for j in t..cols {
            let c = (a[i][j].abs(), i, j);
            if a[i][j] != 0 && best.map_or(true, |b| c < b) { best = Some(c); }
        } }
        let (_, i, j) = match best { Some(b) => b, None => break };
        a.swap(t, i); for r in a.iter_mut() { r.swap(t, j); }
        let mut clean = true;
        for i in t + 1..rows {
            let q = fdiv(a[i][t], a[t][t]);
            for c in 0..cols { a[i][c] -= q * a[t][c]; }
            clean = clean && a[i][t] == 0;
        }
        for j in t + 1..cols {
            let q = fdiv(a[t][j], a[t][t]);
            for r in a.iter_mut() { r[j] -= q * r[t]; }
            clean = clean && a[t][j] == 0;
        }
        if !clean { continue; }
        let bad = (t + 1..rows).find(|&i| (t + 1..cols).any(|j| a[i][j] % a[t][t] != 0));
        if let Some(i) = bad { for c in 0..cols { a[t][c] += a[i][c]; } continue; }
        d.push(a[t][t].abs()); t += 1;
    }
    d
}

// Free complex, ranks c[k], matrices d[k]: C_k -> C_(k-1).  Returns H_k as text.
fn homology(c: &[usize], d: &BTreeMap<usize, Mat>) -> Vec<String> {
    let s: BTreeMap<usize, Vec<i64>> = d.iter().filter(|(&k, _)| c[k] > 0 && c[k - 1] > 0).map(|(&k, m)| (k, snf(m))).collect();
    let len = |k: usize| s.get(&k).map_or(0, |v| v.len());
    (0..c.len()).map(|k| {
        let mut parts: Vec<String> = vec!["Z".to_string(); c[k] - len(k) - len(k + 1)];
        if let Some(v) = s.get(&(k + 1)) { for e in v { if *e > 1 { parts.push(format!("Z/{}", e)); } } }
        if parts.is_empty() { "0".to_string() } else { parts.join(" + ") }
    }).collect()
}

// Total complex of a double complex of copies of Z: d = dh + (-1)^p dv.
fn total(cells: &Cells, dh: &Cells, dv: &Cells) -> (Vec<usize>, BTreeMap<usize, Mat>) {
    let top = cells.keys().map(|&(p, q)| p + q).max().unwrap();
    let basis: Vec<Vec<(i64, i64)>> = (0..=top).map(|n| cells.keys().cloned().filter(|&(p, q)| p + q == n).collect()).collect();
    let mut dm = BTreeMap::new();
    for n in 1..=top as usize {
        let mut m = vec![vec![0i64; basis[n].len()]; basis[n - 1].len()];
        for (j, &(p, q)) in basis[n].iter().enumerate() { let sign = if p % 2 == 0 { 1 } else { -1 };
            for (tgt, a) in [((p - 1, q), *dh.get(&(p, q)).unwrap_or(&0)), ((p, q - 1), sign * *dv.get(&(p, q)).unwrap_or(&0))] {
                if let Some(i) = basis[n - 1].iter().position(|&b| b == tgt) { m[i][j] += a; }
            }
        }
        dm.insert(n, m);
    } (basis.iter().map(|b| b.len()).collect(), dm)
}

fn elems(mods: &[i64]) -> Vec<Vec<i64>> {
    let mut out = vec![vec![]];
    for &k in mods { out = out.iter().flat_map(|x| (0..k).map(move |v| { let mut y = x.clone(); y.push(v); y })).collect(); }
    out
}
fn app(m: &Mat, x: &[i64], mods: &[i64]) -> Vec<i64> {
    m.iter().zip(mods).map(|(r, &k)| r.iter().zip(x).map(|(a, b)| a * b).sum::<i64>().rem_euclid(k)).collect()
}
// Order of ker(B: mid -> tgt) / im(A: src -> mid); each group a product of Z/k.
fn finite_h(src: &[i64], mid: &[i64], tgt: &[i64], a: &Mat, b: &Mat) -> i64 {
    let ker = elems(mid).iter().filter(|x| app(b, x, tgt).iter().all(|&v| v == 0)).count();
    let img: HashSet<Vec<i64>> = elems(src).iter().map(|x| app(a, x, mid)).collect();
    (ker / img.len()) as i64
}

fn cells_of(v: &[((i64, i64), i64)]) -> Cells { v.iter().cloned().collect() }
fn square(m: i64, n: i64) -> (Cells, Cells, Cells) {
    (cells_of(&[((0, 0), 1), ((1, 0), 1), ((0, 1), 1), ((1, 1), 1)]), cells_of(&[((1, 0), m), ((1, 1), m)]), cells_of(&[((0, 1), n), ((1, 1), n)]))
}
fn tot_h(t: (Cells, Cells, Cells)) -> Vec<String> { let (c, d) = total(&t.0, &t.1, &t.2); homology(&c, &d) }
fn one(n: i64) -> BTreeMap<usize, Mat> { BTreeMap::from([(1, vec![vec![n]])]) }
fn pages(dh: &Cells, dv: &Cells) -> (Vec<Vec<String>>, Vec<Vec<String>>, (i64, i64), (i64, i64)) { // read off the square
    let (col, row, e) = ((0..2).map(|p| homology(&[1, 1], &one(dv[&(p, 1)]))).collect(), (0..2).map(|q| homology(&[1, 1], &one(dh[&(1, q)]))).collect(), vec![vec![]]);
    let e2c = (finite_h(&[dv[&(1, 1)]], &[dv[&(0, 1)]], &[], &vec![vec![dh[&(1, 0)]]], &vec![]), finite_h(&[], &[dv[&(1, 1)]], &[dv[&(0, 1)]], &e, &vec![vec![dh[&(1, 0)]]]));
    let e2r = (finite_h(&[dh[&(1, 1)]], &[dh[&(1, 0)]], &[], &vec![vec![dv[&(0, 1)]]], &vec![]), finite_h(&[], &[dh[&(1, 1)]], &[dh[&(1, 0)]], &e, &vec![vec![dv[&(0, 1)]]]));
    (col, row, e2c, e2r) // E2 orders: columns-first (0,0), (1,0); rows-first (0,0), (0,1)
}
fn kernel(k: i64, a: i64) -> Vec<i64> { (0..k).filter(|x| a * x % k == 0).collect() } // of times a on Z/k
fn image(k: i64, a: i64) -> Vec<i64> { (0..k).map(|x| a * x % k).collect::<std::collections::BTreeSet<_>>().into_iter().collect() }
fn sl(v: &[String]) -> String { format!("[{}]", v.iter().map(|s| format!("'{}'", s)).collect::<Vec<_>>().join(", ")) }

fn rank2(m0: &Vec<Vec<u8>>) -> usize {
    let (mut m, mut r) = (m0.clone(), 0);
    for j in 0..m.first().map_or(0, |x| x.len()) {
        let piv = match (r..m.len()).find(|&i| m[i][j] == 1) { Some(p) => p, None => continue };
        m.swap(r, piv); let pr = m[r].clone();
        for i in 0..m.len() { if i != r && m[i][j] == 1 { for c in 0..pr.len() { m[i][c] ^= pr[c]; } } }
        r += 1;
    }
    r
}
fn d_house(t: usize, h: bool) -> Vec<Vec<u8>> { // Tot_t: R at (p, t - p), basis 1, x; x sends 1 to x and x to 0
    let mut m = vec![vec![0u8; 2 * t + 2]; 2 * t]; // horizontal to (p-1, t-p) unless h is off, vertical to (p, t-p-1)
    for p in 0..=t { for s in [p as i64 - 1, p as i64] { if (h || s == p as i64) && s >= 0 && (s as usize) < t { m[2 * s as usize + 1][2 * p] ^= 1; } } } m
}
fn main() {
    let (m, n) = (4i64, 6i64);
    let (cells, dh, dv) = square(m, n); let (c, d) = total(&cells, &dh, &dv);
    let (h, g) = (homology(&c, &d), gcd(m, n));
    println!("example: M = Z/{m} resolved by Z --{m}--> Z, N = Z/{n} resolved by Z --{n}--> Z");
    println!("total complex ranks in degrees 0, 1, 2: {:?}; basis of degree 1: e(0,1), e(1,0)", c);
    println!("total d1 = {:?}, total d2 = {:?}, d1 d2 = {}", d[&1], d[&2], d[&1][0][0] * d[&2][0][0] + d[&1][0][1] * d[&2][1][0]);
    println!("road 1, total complex by Smith form: H0 = {}, H1 = {}, H2 = {}", h[0], h[1], h[2]);
    println!("H1 class: kernel of d1 spanned by ({}, {}); d2 is {} times it", m / g, -n / g, g);
    let (col, row, e2c, e2r) = pages(&dh, &dv);
    println!("road 2, column-first E1: column 0 rows 0, 1 = {}; column 1 rows 0, 1 = {}", sl(&col[0]), sl(&col[1]));
    println!("road 2, column-first E2 from Z/{n} --{m}--> Z/{n}: kernel {:?}, image {:?}: (0,0) order {}, (1,0) order {}", kernel(n, m), image(n, m), e2c.0, e2c.1);
    println!("road 3, row-first E1: row 0 columns 0, 1 = {}; row 1 columns 0, 1 = {}", sl(&row[0]), sl(&row[1]));
    println!("road 3, row-first E2 from Z/{m} --{n}--> Z/{m}: kernel {:?}, image {:?}: (0,0) order {}, (0,1) order {}", kernel(m, n), image(m, n), e2r.0, e2r.1);
    println!("road 4, gcd({m}, {n}) = {g}");
    assert!(h[..3] == [if g == 1 { "0".to_string() } else { format!("Z/{g}") }, if g == 1 { "0".to_string() } else { format!("Z/{g}") }, "0".to_string()]);
    assert!(e2c == (g, g) && e2r == (g, g) && col[0] == ["Z/6", "0"] && row[0] == ["Z/4", "0"]);
    let mut agree = 0;
    for a in 1..13 { for b in 1..13 {
        let gg = gcd(a, b); let want = if gg == 1 { "0".to_string() } else { format!("Z/{gg}") };
        let (hh, p) = (tot_h(square(a, b)), { let s = square(a, b); pages(&s.1, &s.2) });
        if hh[..2] == [want.clone(), want] && p.2 == (gg, gg) && p.3 == (gg, gg) { agree += 1; }
    } }
    println!("sweep m, n = 1..12: total, column-first and row-first agree with Z/gcd in {agree} of 144");
    assert!(agree == 144);
    for (a, b) in [(4, 9), (6, 6), (12, 18)] { println!("try: Z/{a}, Z/{b}: H0, H1 = {}", sl(&tot_h(square(a, b))[..2])); }
    // what breaks 1: a double complex whose diagonal 1 holds two E-infinity entries
    let k = 2i64;
    let ext = (cells_of(&[((0, 1), 1), ((0, 2), 1), ((1, 0), 1), ((1, 1), 1)]), cells_of(&[((1, 1), 1)]), cells_of(&[((0, 2), k), ((1, 1), k)]));
    let (ek, he) = (homology(&[1, 1], &one(k)), tot_h(ext)); // each column is Z --k--> Z
    println!("extension: E-infinity (0,1) = {}, (1,0) = {}; total H1 = {}", ek[0], ek[0], he[1]);
    assert!(he[1] == format!("Z/{}", k * k) && ek[0] == format!("Z/{k}"));
    // what breaks 2: resolve Z/4 by Z/3 --4--> Z/12 (not free), tensor with Z --6--> Z
    let row0 = finite_h(&[], &[3], &[6], &vec![vec![]], &vec![vec![4]]);
    let tot1 = finite_h(&[3], &[3, 12], &[12], &vec![vec![-6], vec![4]], &vec![vec![4, 6]]);
    println!("non-free: row 0 alone reads Tor1 order {row0}; total H1 order {tot1}");
    assert!(row0 == 1 && tot1 == 2);
    // what breaks 3 and 4: no sign on dv (cancel it); stopping at E1
    let (_, dn) = total(&cells, &cells_of(&[((1, 0), m), ((1, 1), m)]), &cells_of(&[((0, 1), n), ((1, 1), -n)]));
    let dd = dn[&1][0][0] * dn[&2][0][0] + dn[&1][0][1] * dn[&2][1][0];
    println!("no sign: d1 d2 = {dd}; stop at E1: H0 read as {}, H1 read as {}", col[0][0], col[1][0]);
    assert!(dd == 2 * m * n && col[0][0] != h[0]);
    // what breaks 5: a staircase where d2 is not zero; stopping at E2
    let (sh, sv) = (cells_of(&[((2, 0), 1), ((1, 1), 1)]), cells_of(&[((1, 1), 1)]));
    let hs = tot_h((cells_of(&[((2, 0), 1), ((1, 0), 1), ((1, 1), 1), ((0, 1), 1)]), sh.clone(), sv.clone()));
    let z = fdiv(sh[&(2, 0)], sv[&(1, 1)]); // lift: d(e(2,0) + z e(1,1)) has no (1,0) part
    println!("staircase: E1 column 1 = {}, so E2 holds Z at (2,0) and (0,1)", sl(&homology(&[1, 1], &one(sv[&(1, 1)]))));
    println!("staircase: zig-zag d2 from (2,0) to (0,1) = {}; total H0, H1, H2 = {}", sh[&(1, 1)] * z, sl(&hs));
    assert!(hs == ["0", "0", "0"]); assert!((sh[&(1, 1)] * z).abs() == 1);
    // house example: R = F2[x]/(x^2), M = N = F2, each resolved by ... R --x--> R --x--> R
    let dims: Vec<usize> = (0..6).map(|t| 2 * (t + 1) - rank2(&d_house(t, true)) - rank2(&d_house(t + 1, true))).collect();
    let e1: Vec<usize> = (0..6).map(|t| 2 * (t + 1) - rank2(&d_house(t, false)) - rank2(&d_house(t + 1, false))).collect(); // columns only
    let dd0 = (2..7).all(|t| { let (a, b) = (d_house(t - 1, true), d_house(t, true)); a.iter().all(|r| (0..b[0].len()).all(|j| r.iter().zip(&b).map(|(x, row)| x * row[j]).sum::<u8>() % 2 == 0)) });
    println!("house example over F2[x]/(x^2): page 1 (columns only), dimensions on diagonals 0..5 = {:?}", e1);
    println!("house example: total H0..H5 dimensions over F2 = {:?}; d o d = 0 mod 2: {}", dims, if dd0 { "yes" } else { "no" });
    assert!(dims == vec![1; 6] && e1 == dims && dd0);
    println!("ALL CHECKS PASS");
}

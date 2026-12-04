// Malcev algebras and G2 -- the check behind the card.  std only, exact fractions.
// Same roads as the Python check: the Jacobi sum against 4 x the cross product and -6 x the
// associator; Malcev on basis triples against its polarised form; the derivations from the
// 64-unknown Leibniz system against the 21-unknown so(7) system and Schafer's D(a, b);
// root lengths from a torus inside the derivations against G2's Cartan matrix.
use std::collections::BTreeMap;
use std::ops::{Add, Div, Mul, Neg, Sub};

#[derive(Clone, Copy, PartialEq, Debug)]
struct Q(i64, i64);
fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn q(n: i64, d: i64) -> Q { let g = gcd(n, d) * d.signum(); Q(n / g, d / g) }
impl Add for Q { type Output = Q; fn add(self, o: Q) -> Q { q(self.0 * o.1 + o.0 * self.1, self.1 * o.1) } }
impl Sub for Q { type Output = Q; fn sub(self, o: Q) -> Q { self + (-o) } }
impl Neg for Q { type Output = Q; fn neg(self) -> Q { Q(-self.0, self.1) } }
impl Mul for Q { type Output = Q; fn mul(self, o: Q) -> Q { q(self.0 * o.0, self.1 * o.1) } }
impl Div for Q { type Output = Q; fn div(self, o: Q) -> Q { q(self.0 * o.1, self.1 * o.0) } }
impl std::fmt::Display for Q { fn fmt(&self, f: &mut std::fmt::Formatter) -> std::fmt::Result {
    if self.1 == 1 { write!(f, "{}", self.0) } else { write!(f, "{}/{}", self.0, self.1) } } }
fn less(a: &Q, b: &Q) -> std::cmp::Ordering { (a.0 * b.1).cmp(&(b.0 * a.1)) }
fn z(n: i64) -> Q { Q(n, 1) }
type Tab = Vec<Vec<(i64, usize)>>;
type M = Vec<Vec<Q>>;
fn octonions() -> Tab { // t[i][j] = (sign, k): e_i e_j = sign e_k, e_0 = 1; Fano lines e_i e_(i+1) = e_(i+3)
    let mut t = vec![vec![(0i64, 0usize); 8]; 8];
    for i in 0..8 { t[0][i] = (1, i); t[i][0] = (1, i); if i > 0 { t[i][i] = (-1, 0); } }
    for s in 0..7 { let (a, b, c) = (s % 7 + 1, (s + 1) % 7 + 1, (s + 3) % 7 + 1);
        for (x, y, w) in [(a, b, c), (b, c, a), (c, a, b)] { t[x][y] = (1, w); t[y][x] = (-1, w); } }
    t
}
fn double(tab: &Tab) -> Tab { // Cayley-Dickson: (a, b)(c, d) = (ac - d*b, da + bc*)
    let n = tab.len(); let mut t = vec![vec![(0i64, 0usize); 2 * n]; 2 * n];
    for i in 0..n { for j in 0..n { let cj = if j == 0 { 1 } else { -1 };
        let (s, k) = tab[i][j]; t[i][j] = (s, k); t[i + n][j] = (s * cj, k + n);
        let (s, k) = tab[j][i]; t[i][j + n] = (s, k + n); t[i + n][j + n] = (-s * cj, k); } }
    t
}
fn mul(u: &[i64], v: &[i64], t: &Tab) -> Vec<i64> {
    let mut w = vec![0; u.len()];
    for i in 0..u.len() { for j in 0..u.len() { if u[i] != 0 && v[j] != 0 { let (s, k) = t[i][j]; w[k] += s * u[i] * v[j]; } } }
    w
}
fn add(a: &[i64], b: &[i64], c: i64) -> Vec<i64> { a.iter().zip(b).map(|(x, y)| x + c * y).collect() }
fn br(u: &[i64], v: &[i64], t: &Tab) -> Vec<i64> { add(&mul(u, v, t), &mul(v, u, t), -1) }
fn jac(x: &[i64], y: &[i64], w: &[i64], t: &Tab) -> Vec<i64> { add(&add(&br(x, &br(y, w, t), t), &br(y, &br(w, x, t), t), 1), &br(w, &br(x, y, t), t), 1) }
fn malcev(x: &[i64], y: &[i64], w: &[i64], t: &Tab) -> Vec<i64> { add(&jac(x, y, &br(x, w, t), t), &br(&jac(x, y, w, t), x, t), -1) } // J(x,y,[x,z]) - [J(x,y,z),x]
fn e(i: usize, n: usize) -> Vec<i64> { (0..n).map(|k| if k == i { 1 } else { 0 }).collect() }
fn nz(v: &[i64]) -> bool { v.iter().any(|&c| c != 0) }
fn show(v: &[i64]) -> String {
    let s: Vec<String> = v.iter().enumerate().filter(|p| *p.1 != 0).map(|(k, c)| format!("{} e{}", c, k)).collect();
    if s.is_empty() { "0".to_string() } else { s.join(" + ") }
}
fn tf(b: bool) -> &'static str { if b { "True" } else { "False" } }
fn nullspace(rows: &[Vec<Q>], n: usize) -> (M, Vec<usize>) { // exact Gauss-Jordan
    let mut m: M = rows.iter().filter(|r| r.iter().any(|x| x.0 != 0)).cloned().collect();
    let (mut piv, mut r) = (vec![], 0);
    for c in 0..n {
        let p = match (r..m.len()).find(|&i| m[i][c].0 != 0) { Some(p) => p, None => continue };
        m.swap(r, p); let lead = m[r][c]; m[r] = m[r].iter().map(|&x| x / lead).collect();
        for i in 0..m.len() { if i != r && m[i][c].0 != 0 { let f = m[i][c]; m[i] = (0..n).map(|k| m[i][k] - f * m[r][k]).collect(); } }
        piv.push(c); r += 1;
    }
    let free: Vec<usize> = (0..n).filter(|c| !piv.contains(c)).collect();
    let basis = free.iter().map(|&f| { let mut v = vec![z(0); n]; v[f] = z(1);
        for (i, &c) in piv.iter().enumerate() { v[c] = -m[i][f]; } v }).collect();
    (basis, free)
}
fn qs(rows: &[Vec<i64>]) -> M { rows.iter().map(|r| r.iter().map(|&x| z(x)).collect()).collect() }
fn leibniz(t: &Tab) -> Vec<Vec<i64>> { // unknown D[k][i] = coefficient of e_k in D(e_i), index 8k + i
    let mut rows = vec![];
    for i in 0..8 { for j in 0..8 { let (s, m) = t[i][j]; let mut eq = vec![vec![0i64; 64]; 8];
        for k in 0..8 { eq[k][8 * k + m] += s;
            let (s2, r2) = t[k][j]; eq[r2][8 * k + i] -= s2;
            let (s3, r3) = t[i][k]; eq[r3][8 * k + j] -= s3; }
        rows.extend(eq); } }
    rows
}
fn mm(a: &M, b: &M) -> M { (0..a.len()).map(|i| (0..b[0].len()).map(|j| (0..b.len()).fold(z(0), |s, k| s + a[i][k] * b[k][j])).collect()).collect() }
fn tr(a: &M) -> i64 { let t = (0..a.len()).fold(z(0), |s, i| s + a[i][i]); assert!(t.1 == 1); t.0 }
fn as_mat(d: &[Q]) -> M { (0..8).map(|k| (0..8).map(|i| d[8 * k + i]).collect()).collect() }
fn roots(a1: &M, a2: &M) -> BTreeMap<(i64, i64), usize> { // planes where A1 = p J, A2 = q J, J^2 = -1
    let (d, s1, s2, mut found) = (a1.len(), mm(a1, a1), mm(a2, a2), BTreeMap::new());
    for p in -4i64..5 { for qq in -4i64..5 { if !(p > 0 || (p == 0 && qq > 0)) { continue; }
        let mut rows: M = (0..d).map(|i| (0..d).map(|j| z(qq) * a1[i][j] - z(p) * a2[i][j]).collect()).collect();
        for (s, sq) in [(p, &s1), (qq, &s2)] { for i in 0..d { rows.push((0..d).map(|j| sq[i][j] + z(s * s * (i == j) as i64)).collect()); } }
        let k = nullspace(&rows, d).0.len();
        if k > 0 { found.insert((p, qq), k / 2); found.insert((-p, -qq), k / 2); } } }
    found
}
fn main() {
    let (t, o) = (octonions(), |i: usize| e(i, 8));
    println!("e1 e2 = {} ; e2 e3 = {} ; e3 e4 = {}", show(&mul(&o(1), &o(2), &t)), show(&mul(&o(2), &o(3), &t)), show(&mul(&o(3), &o(4), &t)));
    let j = jac(&o(1), &o(2), &o(3), &t);
    let a = add(&mul(&mul(&o(1), &o(2), &t), &o(3), &t), &mul(&o(1), &mul(&o(2), &o(3), &t), &t), -1);
    let cross = |u: &[i64], v: &[i64]| { let mut w = mul(u, v, &t); w[0] = 0; w };
    let x = add(&add(&cross(&o(1), &cross(&o(2), &o(3))), &cross(&o(2), &cross(&o(3), &o(1))), 1), &cross(&o(3), &cross(&o(1), &o(2))), 1);
    println!("[e1, e2] = {} ; [e1, e2] / (e1 x e2) = {}", show(&br(&o(1), &o(2), &t)), br(&o(1), &o(2), &t)[4] / cross(&o(1), &o(2))[4]);
    println!("Jacobi sum J(e1, e2, e3) = {} ; cross-product sum = {} ; associator = {}", show(&j), show(&x), show(&a));
    assert!(j == add(&vec![0; 8], &x, 4) && j == add(&vec![0; 8], &a, -6) && nz(&j));
    println!("Malcev at (e1, e2, e3): J(e1, e2, [e1, e3]) = {} ; [J(e1, e2, e3), e1] = {}", show(&jac(&o(1), &o(2), &br(&o(1), &o(3), &t), &t)), show(&br(&j, &o(1), &t)));
    let (mut bad_j, mut bad_m, mut pol, mut onl) = (0i64, 0i64, 0i64, 0i64);
    for i in 1..8 { for k in 1..8 { for l in 1..8 {
        bad_j += nz(&jac(&o(i), &o(k), &o(l), &t)) as i64; bad_m += nz(&malcev(&o(i), &o(k), &o(l), &t)) as i64;
        onl += (i != k && k != l && l != i && t[i][k].1 == l) as i64; // on a Fano line
        for b in 1..8 { let s = add(&malcev(&add(&o(i), &o(b), 1), &o(k), &o(l), &t), &malcev(&o(i), &o(k), &o(l), &t), -1);
            pol += nz(&add(&s, &malcev(&o(b), &o(k), &o(l), &t), -1)) as i64; } } } }
    println!("basis triples: 343; Jacobi fails on {} = 210 - {}; Malcev fails on {}; polarised Malcev fails on {} of 2401", bad_j, onl, bad_m, pol);
    assert!(bad_j == 7 * 6 * 5 - onl && bad_m == 0 && pol == 0);
    let (s16, mut bad_s) = (double(&t), 0);
    for i in 1..16 { for k in 1..16 { for l in 1..16 { bad_s += nz(&malcev(&e(i, 16), &e(k, 16), &e(l, 16), &s16)) as i64; } } }
    println!("sedenions, one more doubling: Malcev fails on {} of 3375 basis triples", bad_s);
    assert!(bad_s > 0);
    let l = leibniz(&t);
    let (der, free) = nullspace(&qs(&l), 64);
    println!("Leibniz system: {} equations, 64 unknowns, rank {}, derivations {}", l.len(), 64 - der.len(), der.len());
    let inso7 = der.iter().all(|d| (0..8).all(|k| d[8 * k].0 == 0 && d[k].0 == 0 && (0..8).all(|i| d[8 * k + i] == -d[8 * i + k])));
    let pairs: Vec<(usize, usize)> = (1..8).flat_map(|p| (p + 1..8).map(move |r| (p, r))).collect();
    let l21: Vec<Vec<i64>> = l.iter().map(|row| pairs.iter().map(|&(p, r)| row[8 * p + r] - row[8 * r + p]).collect()).collect();
    let der21 = nullspace(&qs(&l21), 21).0;
    println!("inside so(7): {}; so(7) has 21 maps, Leibniz leaves {} = 21 - {}", tf(inso7), der21.len(), 21 - der21.len());
    let schafer: Vec<Vec<i64>> = pairs.iter().map(|&(p, r)| {
        let f = |xx: &[i64]| add(&br(&br(&o(p), &o(r), &t), xx, &t), &add(&mul(&mul(&o(p), &o(r), &t), xx, &t), &mul(&o(p), &mul(&o(r), xx, &t), &t), -1), -3);
        let cols: Vec<Vec<i64>> = (0..8).map(|i| f(&o(i))).collect(); (0..64).map(|v| cols[v % 8][v / 8]).collect() }).collect();
    let ok_s = schafer.iter().all(|d| l.iter().all(|row| row.iter().zip(d).map(|(a, b)| a * b).sum::<i64>() == 0));
    let st: Vec<Vec<i64>> = (0..64).map(|v| schafer.iter().map(|d| d[v]).collect()).collect();
    let span_s = 21 - nullspace(&qs(&st), 21).0.len();
    println!("Schafer derivations D(e_a, e_b) = [[e_a, e_b], x] - 3 (e_a, e_b, x): Leibniz {}, span {}", tf(ok_s), span_s);
    assert!(der.len() == 14 && der21.len() == 14 && span_s == 14 && inso7 && ok_s);
    let blocks = [(4, 5), (5, 4), (2, 6), (6, 2), (1, 3), (3, 1)]; // planes that e7 turns: e7 e4 = e5, e7 e2 = e6, e7 e1 = e3
    let mut lp = qs(&l); for k in 0..8 { for i in 0..8 { if !blocks.contains(&(k, i)) { lp.push((0..64).map(|v| z((v == 8 * k + i) as i64)).collect()); } } }
    let h: Vec<M> = nullspace(&lp, 64).0.iter().map(|d| as_mat(d)).collect();
    let ang: Vec<String> = h.iter().enumerate().map(|(n, m)| format!("H{} = ({}, {}, {})", n + 1, m[5][4], m[6][2], m[3][1])).collect();
    println!("torus: {} commuting derivations; angles on (e4,e5), (e2,e6), (e1,e3): {}", h.len(), ang.join("; "));
    let mut l7 = qs(&l); for k in 0..8 { l7.push((0..64).map(|v| z((v == 8 * k + 7) as i64)).collect()); }
    let fix7 = nullspace(&l7, 64).0.len();
    println!("derivations that fix e7: {}, the dimension of sl(3), 3 x 3 - 1 = {}", fix7, 3 * 3 - 1);
    assert!(fix7 == 3 * 3 - 1 && h.len() == 2 && h.iter().all(|m| m[5][4] + m[6][2] + m[3][1] == z(0)));
    let g: Vec<M> = der.iter().map(|d| as_mat(d)).collect();
    let ad = |hm: &M| -> M { // ad h on g2, in the coordinates given by the free unknowns
        let cols: Vec<Vec<Q>> = g.iter().map(|gm| { let (p, r) = (mm(hm, gm), mm(gm, hm)); (0..64).map(|v| p[v / 8][v % 8] - r[v / 8][v % 8]).collect() }).collect();
        free.iter().map(|&f| cols.iter().map(|c| c[f]).collect()).collect() };
    let (a1, a2) = (ad(&h[0]), ad(&h[1]));
    let rt = roots(&a1, &a2);
    let zero = nullspace(&[a1.clone(), a2.clone()].concat(), 14).0.len();
    let w7 = roots(&h[0], &h[1]);
    let kf: Vec<Vec<i64>> = [&a1, &a2].iter().map(|p| [&a1, &a2].iter().map(|r| -tr(&mm(p, r))).collect()).collect();
    let tf7: Vec<Vec<i64>> = h.iter().map(|p| h.iter().map(|r| -tr(&mm(p, r))).collect()).collect();
    let det = kf[0][0] * kf[1][1] - kf[0][1] * kf[1][0];
    let ip = |a: &(i64, i64), b: &(i64, i64)| q(a.0 * kf[1][1] * b.0 - a.0 * kf[0][1] * b.1 - a.1 * kf[1][0] * b.0 + a.1 * kf[0][0] * b.1, det);
    let keys: Vec<(i64, i64)> = rt.keys().cloned().collect();
    let mut lens: Vec<Q> = keys.iter().map(|r| ip(r, r)).collect();
    lens.sort_by(less); lens.dedup();
    println!("roots of g2 (alpha(H1), alpha(H2)): {:?}; zero weight {}; {} + {} = {}", keys, zero, keys.len(), zero, keys.len() + zero);
    println!("minus Killing form on the torus {:?}; minus trace on the octonions {:?}; ratio {}", kf, tf7, q(kf[0][0], tf7[0][0]));
    let short: Vec<(i64, i64)> = keys.iter().filter(|r| ip(r, r) == lens[0]).cloned().collect();
    let w7k: Vec<(i64, i64)> = w7.keys().cloned().collect();
    println!("squared lengths {} and {}, long / short = {}; short roots = weights of e1..e7: {}", lens[0], lens[1], lens[1] / lens[0], tf(short == w7k));
    let k4: Vec<Vec<i64>> = tf7.iter().map(|r| r.iter().map(|x| 4 * x).collect()).collect();
    assert!(keys.len() == 12 && zero == 2 && short == w7k && kf == k4 && lens[1] / lens[0] == z(3));
    let mut c4: Vec<Q> = keys.iter().flat_map(|a| keys.iter().map(move |b| (a, b))).map(|(a, b)| z(4) * ip(a, b) * ip(a, b) / (ip(a, a) * ip(b, b))).collect();
    c4.sort_by(less); c4.dedup();
    let pos: Vec<(i64, i64)> = keys.iter().filter(|r| 10 * r.0 + r.1 > 0).cloned().collect();
    let mut simple: Vec<(i64, i64)> = pos.iter().filter(|r| !pos.iter().any(|a| pos.contains(&(r.0 - a.0, r.1 - a.1)))).cloned().collect();
    simple.sort_by(|a, b| less(&ip(a, a), &ip(b, b)));
    let c: Vec<Vec<i64>> = simple.iter().map(|a| simple.iter().map(|b| { let v = z(2) * ip(a, b) / ip(b, b); v.0 / v.1 }).collect()).collect();
    let c4s: Vec<String> = c4.iter().map(|x| x.to_string()).collect();
    println!("4 cos^2 between roots: {}; simple roots {:?}; Cartan matrix {:?}", c4s.join(", "), simple, c);
    assert!(c == vec![vec![2, -1], vec![-3, 2]] && pos.len() == 6);
    println!("ALL CHECKS PASS");
}

// Braided monoidal categories and Yang-Baxter -- the same check as the Python
// file, in Rust, std only.  Rust has no fractions, so an exact rational type Q
// is written out; every entry has a small denominator, so i64 never overflows.
use std::{collections::BTreeMap, fmt, ops::{Add, Div, Mul, Neg, Sub}};
#[derive(Clone, Copy, PartialEq, Eq, PartialOrd, Ord, Debug)]
struct Q(i64, i64);
fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn q(n: i64, d: i64) -> Q { let g = gcd(n, d).max(1); let s = if d < 0 { -1 } else { 1 }; Q(s * n / g, s * d / g) }
fn z(n: i64) -> Q { Q(n, 1) }
impl Add for Q { type Output = Q; fn add(self, o: Q) -> Q { q(self.0 * o.1 + o.0 * self.1, self.1 * o.1) } }
impl Sub for Q { type Output = Q; fn sub(self, o: Q) -> Q { q(self.0 * o.1 - o.0 * self.1, self.1 * o.1) } }
impl Mul for Q { type Output = Q; fn mul(self, o: Q) -> Q { q(self.0 * o.0, self.1 * o.1) } }
impl Div for Q { type Output = Q; fn div(self, o: Q) -> Q { q(self.0 * o.1, self.1 * o.0) } }
impl Neg for Q { type Output = Q; fn neg(self) -> Q { Q(-self.0, self.1) } }
impl fmt::Display for Q { fn fmt(&self, f: &mut fmt::Formatter) -> fmt::Result { if self.1 == 1 { write!(f, "{}", self.0) } else { write!(f, "{}/{}", self.0, self.1) } } }
fn pw(x: Q, e: i32) -> Q { let mut r = z(1); for _ in 0..e.abs() { r = r * x; } if e < 0 { z(1) / r } else { r } }
type M = Vec<Vec<Q>>;
fn rmat(x: Q) -> M { let o = z(0); vec![vec![x, o, o, o], vec![o, x - z(1) / x, z(1), o], vec![o, z(1), o, o], vec![o, o, o, x]] }
fn from(rows: &[[i64; 4]]) -> M { rows.iter().map(|r| r.iter().map(|&v| z(v)).collect()).collect() }
fn eye(n: usize) -> M { (0..n).map(|i| (0..n).map(|j| z((i == j) as i64)).collect()).collect() }
fn dot(a: &[Q], b: &[Q]) -> Q { let mut s = z(0); for k in 0..b.len() { s = s + a[k] * b[k]; } s }
fn mul(a: &M, b: &M) -> M { (0..a.len()).map(|i| (0..b[0].len()).map(|j| dot(&a[i], &b.iter().map(|r| r[j]).collect::<Vec<_>>())).collect()).collect() }
fn kron(a: &M, b: &M) -> M { let (n, m) = (a.len(), b.len()); (0..n * m).map(|i| (0..n * m).map(|j| a[i / m][j / m] * b[i % m][j % m]).collect()).collect() }
fn chain(ms: &[&M]) -> M { let mut out = ms[0].clone(); for m in &ms[1..] { out = mul(&out, m); } out }
fn agree(a: &M, b: &M) -> usize { a.iter().zip(b).map(|(ra, rb)| ra.iter().zip(rb).filter(|(x, y)| x == y).count()).sum() }
fn braid(r: &M) -> usize {
    let (r12, r23) = (kron(r, &eye(2)), kron(&eye(2), r));
    agree(&chain(&[&r12, &r23, &r12]), &chain(&[&r23, &r12, &r23]))
}
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn apply(m: &M, v: &[Q]) -> Vec<Q> { m.iter().map(|row| dot(row, v)).collect() }
type V = BTreeMap<String, Q>;
fn step(vec: &V, pos: usize, x: Q) -> V {                    // R on letters pos, pos + 1 of every word
    let mut out: V = BTreeMap::new();
    for (w, &c) in vec {
        let b: Vec<char> = w.chars().collect();
        let (a, bb) = (b[pos], b[pos + 1]);
        let mut sw = b.clone(); sw.swap(pos, pos + 1);
        let mut terms = vec![(sw.iter().collect::<String>(), if a == bb { x } else { z(1) })];
        if a < bb { terms.push((w.clone(), x - z(1) / x)); }
        for (t, k) in terms { let e = out.entry(t).or_insert(z(0)); *e = *e + c * k; }
    }
    out.into_iter().filter(|(_, c)| *c != z(0)).collect()
}
fn fmtv(v: &V) -> String { v.iter().map(|(t, c)| format!("{}*{}", c, t)).collect::<Vec<_>>().join(" + ") }
fn unit(w: &str) -> V { let mut v = BTreeMap::new(); v.insert(w.to_string(), z(1)); v }
fn det(m: &M) -> Q {                                         // determinant by elimination
    let (mut m, mut d) = (m.clone(), z(1));
    for c in 0..m.len() {
        let p = (c..m.len()).find(|&r| m[r][c] != z(0)).unwrap();
        if p != c { m.swap(c, p); d = -d; }
        d = d * m[c][c];
        for r in c + 1..m.len() {
            let f = m[r][c] / m[c][c];
            let rc = m[c].clone();
            for k in 0..rc.len() { m[r][k] = m[r][k] - f * rc[k]; }
        }
    }
    d
}
fn rows_str(m: &M) -> String { m.iter().map(|r| format!("[{}]", r.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(", "))).collect::<Vec<_>>().join(" ") }

fn main() {
    let (qq, e2, o) = (z(2), eye(2), z(0));
    let r = rmat(qq);
    println!("q = {}; q - 1/q = {}", qq, qq - z(1) / qq);
    println!("R at q = 2, rows: {}", rows_str(&r));
    let on: Vec<String> = ["11", "12", "21", "22"].iter().map(|w| format!("{} -> {}", w, fmtv(&step(&unit(w), 0, qq)))).collect();
    println!("R on words: {}", on.join("; "));
    let n1 = braid(&r);
    println!("road 1, 8 x 8 matrices: R12 R23 R12 and R23 R12 R23 agree on {} of 64 entries", n1);
    let pts = [z(2), z(3), q(1, 2), z(-1), z(1), z(4), z(-2)];
    let n7 = pts.iter().filter(|&&x| braid(&rmat(x)) == 64).count();
    println!("braid relation at q = {}: all 64 entries at {} of 7", pts.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(", "), n7);
    let words3: Vec<String> = (0..8).map(|i| format!("{}{}{}", 1 + i / 4, 1 + (i / 2) % 2, 1 + i % 2)).collect();
    let left = chain(&[&kron(&r, &e2), &kron(&e2, &r), &kron(&r, &e2)]);
    let (mut same, mut matched) = (0, 0);
    for (j, w) in words3.iter().enumerate() {
        let lhs = step(&step(&step(&unit(w), 0, qq), 1, qq), 0, qq);
        let rhs = step(&step(&step(&unit(w), 1, qq), 0, qq), 1, qq);
        if lhs == rhs { same += 1; }
        let col: V = (0..8).filter(|&i| left[i][j] != z(0)).map(|i| (words3[i].clone(), left[i][j])).collect();
        if lhs == col { matched += 1; }
    }
    println!("road 2, words: both sides agree on {} of 8 basis words; {} of 8 match road 1", same, matched);
    for (name, order) in [("R12 R23 R12", [0, 1, 0]), ("R23 R12 R23", [1, 0, 1])] {
        let (mut v, mut trail) = (unit("112"), vec![]);
        for pos in order { v = step(&v, pos, qq); trail.push(fmtv(&v)); }
        println!("word 112 through {}: {}", name, trail.join(" | "));
    }
    let p = from(&[[1, 0, 0, 0], [0, 0, 1, 0], [0, 1, 0, 0], [0, 0, 0, 1]]);
    let rf = mul(&p, &r);                                    // the unflipped R-matrix
    let (f12, f23, p23) = (kron(&rf, &e2), kron(&e2, &rf), kron(&e2, &p));
    let f13 = chain(&[&p23, &f12, &p23]);
    let n3 = agree(&chain(&[&f12, &f13, &f23]), &chain(&[&f23, &f13, &f12]));
    println!("road 3, unflipped R' = P R: R'12 R'13 R'23 = R'23 R'13 R'12 on {} of 64 entries", n3);
    let vecs = [(vec![z(1), o, o, o], "11"), (vec![o, o, o, z(1)], "22"), (vec![o, qq, z(1), o], "2*12 + 21"), (vec![o, z(-1), qq, o], "-12 + 2*21")];
    let mut lams = vec![];
    for (v, _) in &vecs {
        let rv = apply(&r, v);
        let k = (0..4).find(|&i| v[i] != z(0)).unwrap();
        let lam = rv[k] / v[k];
        assert!(rv == v.iter().map(|&x| lam * x).collect::<Vec<_>>(), "not an eigenvector");
        lams.push(lam);
    }
    println!("eigenvectors of R: {}", vecs.iter().zip(&lams).map(|((_, n), l)| format!("{} -> {}", n, l)).collect::<Vec<_>>().join(", "));
    let r2 = mul(&r, &r);
    let sq: Vec<Q> = lams.iter().map(|&l| l * l).collect();
    println!("R^2 eigenvalues: {} (three times), {}", sq[0], sq[3]);
    let tr2 = (0..4).fold(z(0), |s, i| s + r2[i][i]);
    let ev_tr = sq.iter().fold(z(0), |s, &x| s + x);
    let (d2, ev_d) = (det(&r2), sq[0] * sq[1] * sq[2] * sq[3]);
    println!("trace of R^2: matrix {}, eigenvalues {}; determinant: elimination {}, eigenvalues {}", tr2, ev_tr, d2, ev_d);
    println!("R^2 equals the identity: {} (entries differing: {})", yn(r2 == eye(4)), 16 - agree(&r2, &eye(4)));
    let h = qq - z(1) / qq;
    let rinv: M = (0..4).map(|i| (0..4).map(|j| r[i][j] - if i == j { h } else { z(0) }).collect()).collect();
    println!("under-crossing R^-1 = R - ({}) id; R R^-1 = id: {}", h, yn(mul(&r, &rinv) == eye(4)));
    println!("over and under on 11: R gives {}*11, R^-1 gives {}*11", r[0][0], rinv[0][0]);
    let r1 = rmat(z(1));
    println!("q = 1: R equals the plain swap P: {}; R^2 = id: {}", yn(r1 == p), yn(mul(&r1, &r1) == eye(4)));
    let (si, pi) = ([[1, 0, 0, 0], [0, 0, 1, 0], [0, 1, 0, 0], [0, 0, 0, -1]], [[1, 0, 0, 0], [0, 0, 1, 0], [0, 1, 0, 0], [0, 0, 0, 1]]);
    let s = from(&si);                                       // e1 even, e2 odd
    let mod2 = (0..4).all(|i| (0..4).all(|j| (si[i][j] - pi[i][j]) % 2 == 0));
    println!("super swap S: braid relation {} of 64; S^2 = id: {}; S = P: {}; S = P mod 2: {}", braid(&s), yn(mul(&s, &s) == eye(4)), yn(s == p), yn(mod2));
    let (s1, s2, s3) = (kron(&kron(&r, &e2), &e2), kron(&kron(&e2, &r), &e2), kron(&eye(4), &r));
    println!("B_4 on 16 dimensions: s1 s3 = s3 s1 on {} of 256 entries; s1 s2 s1 = s2 s1 s2 on {} of 256",
        agree(&mul(&s1, &s3), &mul(&s3, &s1)), agree(&chain(&[&s1, &s2, &s1]), &chain(&[&s2, &s1, &s2])));
    let w1 = vec![vec![z(1) / qq, o], vec![o, qq]];
    let mu = kron(&w1, &w1);                                 // weights 1/q, q: the quantum trace
    let closure = |m: &M, w: i32| -> Q { let x = mul(&mu, m); (0..4).fold(z(0), |s, i| s + x[i][i]) / pw(qq * qq, w) / (qq + z(1) / qq) };
    let (t, tref, mirror) = (z(1) / (qq * qq), closure(&chain(&[&r, &r, &r]), 3), closure(&chain(&[&rinv, &rinv, &rinv]), -3));
    let jones = t + pw(t, 3) - pw(t, 4);
    println!("closing: weights {} and {}, divide by {} per crossing and by the loop {}", z(1) / qq, qq, qq * qq, qq + z(1) / qq);
    println!("trefoil, closure of s1^3: {}; t + t^3 - t^4 at t = 1/4: {}", tref, jones);
    println!("mirror trefoil, from R^-1: {}; at t = 4: {}; unknot, closure of s1: {}", mirror, pw(t, -1) + pw(t, -3) - pw(t, -4), closure(&r, 1));
    let part = |m: &M, w: [Q; 2]| -> M { (0..2).map(|a| (0..2).map(|c| (0..2).fold(z(0), |s, b| s + w[b] * m[2 * a + b][2 * c + b])).collect()).collect() }; // close strand 2
    let (wq, wi, wu) = (part(&r, [z(1) / qq, qq]), part(&rinv, [z(1) / qq, qq]), part(&r, [z(1), z(1)]));
    let st = mul(&kron(&mu, &w1), &chain(&[&kron(&r, &e2), &kron(&r, &e2), &kron(&r, &e2), &kron(&e2, &r)])); // weighted s1^3 s2, 3 strands
    let stab = (0..8).fold(z(0), |s, i| s + st[i][i]) / pw(qq * qq, 4) / (qq + z(1) / qq);
    println!("closing strand 2: with weights R gives {}, R^-1 gives {}; without, R gives {}", rows_str(&wq), rows_str(&wi), rows_str(&wu));
    println!("unweighted unknot {}, not 1; weights commute with R: {}; s1^3 s2 on 3 strands closes to {}",
        (0..4).fold(z(0), |s, i| s + r[i][i]) / (qq * qq) / z(2), yn(mul(&mu, &r) == mul(&r, &mu)), stab);
    let (nf, mut typo) = (braid(&rf), rmat(qq));
    typo[1][1] = qq - z(1);
    let nt = braid(&typo);
    let block: M = (0..8).map(|i| (0..8).map(|j| z((i == (j % 4) * 2 + j / 4) as i64)).collect()).collect();   // abc -> bca
    let hexa = mul(&kron(&e2, &r), &kron(&r, &e2));          // move a past b, then past c
    println!("mistake, unflipped R' in the braid relation: agree on {} of 64", nf);
    println!("mistake, q - 1 in place of q - 1/q: agree on {} of 64", nt);
    println!("mistake, plain block swap for V past V (x) V: hexagon agrees on {} of 64", agree(&block, &hexa));
    println!("mistake, over = under: R^2 sends 11 to {}*11, not 1*11", r2[0][0]);
    for (x, rr) in [z(3), q(1, 2), z(-1)].map(|x| (x, rmat(x))) {
        println!("try q = {}: q - 1/q = {}; braid {} of 64; R^2 eigenvalues {} and {}; R^2 = id: {}", x, x - z(1) / x, braid(&rr), x * x, z(1) / (x * x), yn(mul(&rr, &rr) == eye(4)));
    }
    let cross = |i: i64, row: i64| (40 + 40 * (i - 1) + 20, 40 + 40 * row + 20);
    let f = |v: Vec<(i64, i64)>| v.iter().map(|(x, y)| format!("({}, {})", x, y)).collect::<Vec<_>>().join(" ");
    println!("figure, crossings left {}; right {}; twist {}",
        f([1, 2, 1].iter().enumerate().map(|(r, &i)| cross(i, r as i64)).collect()),
        f([2, 1, 2].iter().enumerate().map(|(r, &i)| { let (x, y) = cross(i, r as i64); (x + 200, y) }).collect()),
        f([0, 1].iter().map(|&r| { let (x, y) = cross(1, r); (x + 380, y + 20) }).collect()));

    assert!(n1 == 64 && same == 8 && matched == 8 && n7 == 7, "braid relation, two roads, and for every q");
    assert!(n3 == 64, "unflipped R satisfies the quantum Yang-Baxter equation");
    assert!(tr2 == ev_tr && ev_tr == q(49, 4) && d2 == ev_d && d2 == z(16), "eigenvalues of R^2 against trace and determinant");
    assert!(r2 != eye(4) && mul(&r1, &r1) == eye(4), "braided at q = 2, symmetric at q = 1");
    assert!(tref == jones && jones == stab && mirror == z(-188), "trefoil against the Jones polynomial, on 2 strands and on 3");
    assert!(wq == vec![vec![qq * qq, o], vec![o, qq * qq]] && wi == vec![vec![t, o], vec![o, t]] && wu != wq, "weights close a strand of R to q^2 id");
    assert!(nf < 64 && nt < 64 && agree(&block, &hexa) < 64, "each mistake must break something");
    println!("ALL CHECKS PASS");
}

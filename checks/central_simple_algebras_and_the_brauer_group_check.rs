// Central simple algebras and the Brauer group -- the check behind the card.  std only.
// A quaternion algebra (a, b) has basis 1, i, j, k = ij with i^2 = a, j^2 = b, ij = -ji.
// Road 1: 2 by 2 matrices obeying the relations, or a norm that never vanishes.  Road 2: the
// Hilbert symbol formula at each place.  Road 3: brute-force search for local solutions.
const P: i64 = 1000003; // a large prime: rank mod P equal to the size means full rank over Q
type Q4 = Vec<i64>;
type M2 = [[i64; 2]; 2];

fn qmul(x: &[i64], y: &[i64], a: i64, b: i64) -> Q4 {
    let (x0, x1, x2, x3) = (x[0], x[1], x[2], x[3]);
    let (y0, y1, y2, y3) = (y[0], y[1], y[2], y[3]);
    vec![x0*y0 + a*x1*y1 + b*x2*y2 - a*b*x3*y3, x0*y1 + x1*y0 - b*x2*y3 + b*x3*y2,
         x0*y2 + x2*y0 + a*x1*y3 - a*x3*y1, x0*y3 + x3*y0 + x1*y2 - x2*y1]
}
fn mmul(a: &M2, b: &M2, m: i64) -> M2 {
    let mut c = [[0i64; 2]; 2];
    for r in 0..2 { for k in 0..2 { c[r][k] = (a[r][0]*b[0][k] + a[r][1]*b[1][k]).rem_euclid(m); } }
    c
}
fn powm(mut b: i64, mut e: i64, m: i64) -> i64 {
    let mut r = 1; b = b.rem_euclid(m);
    while e > 0 { if e & 1 == 1 { r = r * b % m; } b = b * b % m; e >>= 1; }
    r
}
fn rank(rows: &Vec<Vec<i64>>, p: i64) -> usize { // rank of an integer matrix modulo the prime p
    let mut m: Vec<Vec<i64>> = rows.iter().map(|r| r.iter().map(|x| x.rem_euclid(p)).collect()).collect();
    let mut rk = 0;
    for c in 0..m[0].len() {
        let piv = match (rk..m.len()).find(|&r| m[r][c] != 0) { Some(r) => r, None => continue };
        m.swap(rk, piv);
        let inv = powm(m[rk][c], p - 2, p);
        m[rk] = m[rk].iter().map(|x| x * inv % p).collect();
        for r in 0..m.len() {
            if r != rk && m[r][c] != 0 {
                let f = m[r][c]; let base = m[rk].clone();
                m[r] = m[r].iter().zip(base.iter()).map(|(x, y)| (x - f * y).rem_euclid(p)).collect();
            }
        }
        rk += 1;
    }
    rk
}
fn flat(a: &M2) -> Vec<i64> { vec![a[0][0], a[0][1], a[1][0], a[1][1]] }
fn matrix_split(a: i64, b: i64, i: &M2, j: &M2, m: i64) -> (&'static str, usize) {
    let (ij, ji) = (mmul(i, j, m), mmul(j, i, m));
    let rel = mmul(i, i, m) == [[a.rem_euclid(m), 0], [0, a.rem_euclid(m)]]
        && mmul(j, j, m) == [[b.rem_euclid(m), 0], [0, b.rem_euclid(m)]]
        && (0..2).all(|r| (0..2).all(|c| (ij[r][c] + ji[r][c]) % m == 0));
    (if rel { "yes" } else { "no" }, rank(&vec![vec![1, 0, 0, 1], flat(i), flat(j), flat(&ij)], m))
}
fn val(mut x: i64, p: i64) -> (i64, i64) {
    let mut v = 0;
    while x % p == 0 { x /= p; v += 1; }
    (v, x)
}
fn hilbert(a: i64, b: i64, p: i64) -> i64 { // p = 0 is the real place
    if p == 0 { return if a < 0 && b < 0 { -1 } else { 1 }; }
    let ((al, u), (be, w)) = (val(a, p), val(b, p));
    if p == 2 {
        let e = |t: i64| ((t - 1) / 2).rem_euclid(2);
        let o = |t: i64| ((t * t - 1) / 8).rem_euclid(2);
        return if (e(u) * e(w) + al * o(w) + be * o(u)) % 2 == 0 { 1 } else { -1 };
    }
    let leg = |t: i64| -> i64 { if powm(t, (p - 1) / 2, p) == 1 { 1 } else { -1 } };
    let s = if (al * be * (p - 1) / 2) % 2 == 0 { 1 } else { -1 };
    s * leg(u).pow(be as u32) * leg(w).pow(al as u32)
}
fn local_search(a: i64, b: i64, p: i64) -> i64 { // a primitive solution of z^2 = a x^2 + b y^2 mod p^2 (mod 32 at 2)
    if p == 0 { return if a > 0 || b > 0 { 1 } else { -1 }; }
    let m = if p == 2 { 32 } else { p * p };
    let mut roots: Vec<Vec<i64>> = vec![vec![]; m as usize];
    for z in 0..m { roots[(z * z % m) as usize].push(z); }
    for x in 0..m { for y in 0..m {
        for &z in &roots[(a * x * x + b * y * y).rem_euclid(m) as usize] {
            if x % p != 0 || y % p != 0 || z % p != 0 { return 1; }
        }
    } }
    -1
}
fn cc_mul(p: &[i64], q: &[i64]) -> Q4 { // C (x)_R C as a + b x + c y + d xy with x^2 = y^2 = -1
    let (a, b, c, d) = (p[0], p[1], p[2], p[3]); let (e, f, g, h) = (q[0], q[1], q[2], q[3]);
    vec![a*e - b*f - c*g + d*h, a*f + b*e - c*h - d*g, a*g + c*e - b*h - d*f, a*h + d*e + b*g + c*f]
}
fn join(v: &[i64]) -> String { v.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(" ") }

fn main() {
    // ---- (1, 3) over Q ----
    let (rel, span) = matrix_split(1, 3, &[[1, 0], [0, -1]], &[[0, 3], [1, 0]], P);
    let zd = qmul(&[1, 1, 0, 0], &[1, -1, 0, 0], 1, 3);
    println!("(1, 3) over Q: relations {}, span of 1, I, J, IJ = {}; (1 + i)(1 - i) = {:?}", rel, span, zd);
    assert!(rel == "yes" && span == 4);
    assert_eq!(zd, vec![0, 0, 0, 0]);
    // ---- (-1, -1) over Q ----
    let (q, qbar) = (vec![1i64, 1, 1, 1], vec![1i64, -1, -1, -1]);
    let nq = qmul(&q, &qbar, -1, -1);
    println!("(-1, -1): (1 + i + j + k)(1 - i - j - k) = {:?}, so the inverse is (1 - i - j - k)/4", nq);
    assert_eq!(nq, vec![q.iter().map(|t| t * t).sum::<i64>(), 0, 0, 0]);
    // ---- (-1, -1) over F_p ----
    for p in [3i64, 5, 7, 11, 13, 17] {
        let (x, y) = (0..p).flat_map(|x| (0..p).map(move |y| (x, y))).find(|&(x, y)| (x*x + y*y + 1) % p == 0).unwrap();
        let (rel, span) = matrix_split(-1, -1, &[[0, -1], [1, 0]], &[[x, y], [y, -x]], p);
        println!("(-1, -1) over F_{}: x = {}, y = {}, relations {}, span {}", p, x, y, rel, span);
        assert!(rel == "yes" && span == 4 && hilbert(-1, -1, p) == 1);
    }
    // ---- invariants at the places inf, 2, 3, 5, 7 ----
    let places = [0i64, 2, 3, 5, 7];
    for (a, b) in [(-1i64, -1i64), (-1, 3), (-1, -3), (2, 5)] {
        let hs: Vec<i64> = places.iter().map(|&p| hilbert(a, b, p)).collect();
        let ls: Vec<i64> = places.iter().map(|&p| local_search(a, b, p)).collect();
        let inv: Vec<&str> = hs.iter().map(|&h| if h == -1 { "1/2" } else { "0" }).collect();
        let halves = hs.iter().filter(|&&h| h == -1).count();
        println!("({}, {}) at places inf 2 3 5 7", a, b);
        println!("  Hilbert symbol formula: {}", join(&hs));
        println!("  local search:           {}", join(&ls));
        println!("  invariants:             {}; sum {}, which is 0 mod 1", inv.join(" "), halves / 2);
        assert!(hs == ls && halves % 2 == 0 && hs == places.iter().map(|&p| hilbert(b, a, p)).collect::<Vec<_>>()); // symmetric
    }
    assert_eq!(places.iter().map(|&p| hilbert(-1, -1, p)).collect::<Vec<_>>(), vec![-1, -1, 1, 1, 1]);
    // ---- Skolem-Noether ----
    let (i, j, k) = (vec![0i64, 1, 0, 0], vec![0i64, 0, 1, 0], vec![0i64, 0, 0, 1]);
    let mut us: Vec<Q4> = vec![];
    for s in -1..=1 { for t in -1..=1 { for u in -1..=1 { for v in -1..=1 {
        let w = vec![s, t, u, v];
        if w != vec![0; 4] && qmul(&w, &i, -1, -1) == qmul(&j, &w, -1, -1) && qmul(&w, &j, -1, -1) == qmul(&k, &w, -1, -1) { us.push(w); }
    } } } }
    let third = us.iter().all(|u| qmul(u, &k, -1, -1) == qmul(&i, u, -1, -1));
    println!("u with u i = j u and u j = k u, entries in -1, 0, 1: {:?}; u k = i u: {}", us, if third { "yes" } else { "no" });
    assert_eq!(us, vec![vec![-1, -1, -1, -1], vec![1, 1, 1, 1]]);
    assert!(third);
    // ---- [H] + [H] = 0 ----
    let e4: Vec<Q4> = (0..4).map(|r| (0..4).map(|c| if r == c { 1 } else { 0 }).collect()).collect();
    let rows = |n: usize, b: i64| -> Vec<Vec<i64>> {
        let mut out = vec![];
        for s in 0..n { for t in 0..n {
            let mut row = vec![];
            for r in 0..n { for c in 0..n { row.push(qmul(&qmul(&e4[s], &e4[c], -1, b), &e4[t], -1, b)[r]); } }
            out.push(row);
        } }
        out
    };
    let (rh, rc) = (rank(&rows(4, -1), P), rank(&rows(2, 0), P));
    println!("H (x) H^op -> End_R(H): rank {} of 16;  C (x) C^op -> End_R(C): rank {} of 4", rh, rc);
    assert!(rh == 16 && rc == 2);
    // ---- Br(F_p) = 0 ----
    for p in [3i64, 5, 7, 11] {
        let split = (1..p).flat_map(|a| (1..p).map(move |b| (a, b)))
            .filter(|&(a, b)| (0..p).any(|x| (0..p).any(|y| (a*x*x + b*y*y) % p == 1))).count() as i64;
        let n = (2..p).find(|&t| powm(t, (p - 1) / 2, p) == p - 1).unwrap();
        let mut norms = std::collections::BTreeSet::new();
        for x in 0..p { for y in 0..p { let v = (x*x - n*y*y).rem_euclid(p); if v != 0 { norms.insert(v); } } }
        println!("F_{}: quaternion algebras split {} of {}; norms from F_{} hit {} of {}", p, split, (p - 1) * (p - 1), p * p, norms.len(), p - 1);
        assert!(split == (p - 1) * (p - 1) && norms.len() as i64 == p - 1);
    }
    // ---- what breaks ----
    let j2 = mmul(&[[0, 1], [0, 0]], &[[0, 1], [0, 0]], P);
    println!("house T: dimension 3, a square: {}; J^2 = {:?}", if (0..4).any(|n| n * n == 3) { "yes" } else { "no" }, j2);
    let prod = cc_mul(&[1, 0, 0, 1], &[1, 0, 0, -1]);
    println!("C over R: dimension 2, a square: {}; (1 + xy)(1 - xy) in C (x) C = {:?}", if (0..3).any(|n| n * n == 2) { "yes" } else { "no" }, prod);
    assert!(j2 == [[0, 0], [0, 0]] && prod == vec![0, 0, 0, 0]);
    let ram: Vec<i64> = places[1..].iter().cloned().filter(|&p| hilbert(-1, 3, p) == -1).collect();
    println!("(-1, 3) judged at the real place alone: {}; ramified at {:?}", hilbert(-1, 3, 0), ram);
    assert_eq!(places.iter().cloned().filter(|&p| hilbert(-1, 3, p) == -1).collect::<Vec<_>>(), vec![2, 3]);
    println!("ALL CHECKS PASS");
}

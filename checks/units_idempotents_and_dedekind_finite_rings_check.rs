// Units and idempotents -- the same check as the Python, in Rust.  No crates; every
// number is an exact integer.  An operator on sequences is an infinite matrix; the code
// keeps a 16 by 16 window and compares only its top 8 by 8 corner, which no product here
// reaches past.  Roads: matrix products against acting on a sequence directly; brute
// force over finite rings against the determinant and against counting formulas.
use std::collections::HashSet;
type Mat = Vec<Vec<i64>>;
type Tri = (i64, i64, i64);
const M: usize = 16;
const N: usize = 8;
const P: i64 = 5;

fn mat(n: usize, f: impl Fn(usize, usize) -> i64) -> Mat {
    (0..n).map(|i| (0..n).map(|j| f(i, j)).collect()).collect()
}
fn mul(a: &Mat, b: &Mat, m: i64) -> Mat {           // do b first, then a; mod m if m > 0
    let n = a.len();
    mat(n, |i, j| {
        let s: i64 = (0..n).map(|k| a[i][k] * b[k][j]).sum();
        if m > 0 { s.rem_euclid(m) } else { s }
    })
}
fn add(a: &Mat, b: &Mat, s: i64) -> Mat { mat(a.len(), |i, j| a[i][j] + s * b[i][j]) }
fn top(a: &Mat) -> Mat { mat(N, |i, j| a[i][j]) }
fn power(a: &Mat, k: usize) -> Mat {
    let mut out = mat(M, |i, j| (i == j) as i64);
    for _ in 0..k { out = mul(&out, a, 0) }
    out
}
fn act(a: &Mat, v: &[i64]) -> Vec<i64> {             // the first N entries of a applied to v
    (0..N).map(|i| (0..M).map(|j| a[i][j] * v[j]).sum()).collect()
}
fn yn(claim: bool) -> &'static str { if claim { "yes" } else { "no" } }
fn tm(u: Tri, v: Tri) -> Tri {
    ((u.0 * v.0).rem_euclid(P), (u.0 * v.1 + u.1 * v.2).rem_euclid(P), (u.2 * v.2).rem_euclid(P))
}
fn det(a: &Mat) -> i64 { a[0][0] * a[1][1] - a[0][1] * a[1][0] }

fn main() {
    let i_m = mat(M, |i, j| (i == j) as i64);
    let l = mat(M, |i, j| (j == i + 1) as i64);      // (Lx)_i = x_(i+1): drop the first entry
    let s = mat(M, |i, j| (i == j + 1) as i64);      // (Sx)_0 = 0, (Sx)_i = x_(i-1): push right
    let e00 = mat(M, |i, j| (i == 0 && j == 0) as i64); // keeps x_0 only, written down directly
    let e = add(&i_m, &mul(&s, &l, 0), -1);          // e = 1 - SL, computed
    let x: Vec<i64> = (0..M as i64).map(|n| (n + 1) * (n + 1)).collect();
    let (ls, sl) = (mul(&l, &s, 0), mul(&s, &l, 0));
    println!("x = {:?}", &x[..N]);
    println!("Lx = {:?}; Sx = {:?}", act(&l, &x), act(&s, &x));
    println!("L(Sx) = {:?}; S(Lx) = {:?}", act(&ls, &x), act(&sl, &x));
    println!("LS = 1: {}; SL = 1 - e with e keeping x_0 only: {}; Le = 0: {}", yn(top(&ls) == top(&i_m)),
             yn(top(&e) == top(&e00)), yn(top(&mul(&l, &e, 0)) == mat(N, |_, _| 0)));
    let mut inverses: Vec<Mat> = Vec::new();
    for k in 0..4 {
        let b = add(&s, &mul(&e, &power(&l, k), 0), 1); // Jacobson's b_k = S + e L^k
        let mut direct = vec![x[k]];                    // (x_k, x_0, x_1, ...), from the definition
        direct.extend_from_slice(&x[..N - 1]);
        assert!(act(&b, &x) == direct && top(&mul(&l, &b, 0)) == top(&i_m));
        println!("b_{} = S + e L^{}: b_{} x = {:?}; L b_{} = 1: yes", k, k, k, act(&b, &x), k);
        inverses.push(b);
    }
    let distinct = inverses.iter().map(|b| format!("{:?}", top(b))).collect::<HashSet<_>>().len();
    println!("distinct right inverses among b_0..b_3: {}", distinct);
    let mut units_ok = true;
    for i in 0..4 {
        for j in 0..4 {
            let eij = mul(&mul(&power(&s, i), &e, 0), &power(&l, j), 0);
            units_ok &= top(&eij) == mat(N, |r, c| (r == i && c == j) as i64);
        }
    }
    println!("S^i e L^j is the one-entry matrix E_ij for i, j < 4: {}", yn(units_ok));
    // Matrices over the commutative ring Z/4: every one-sided inverse is two-sided.
    let mut mats: Vec<Mat> = Vec::new();
    for a in 0..4 { for b in 0..4 { for c in 0..4 { for d in 0..4 { mats.push(vec![vec![a, b], vec![c, d]]) } } } }
    let one: Mat = vec![vec![1, 0], vec![0, 1]];
    let mut pairs: Vec<(usize, usize)> = Vec::new();
    for (ia, a) in mats.iter().enumerate() {
        for (ib, b) in mats.iter().enumerate() { if mul(a, b, 4) == one { pairs.push((ia, ib)) } }
    }
    let two_sided = pairs.iter().all(|&(ia, ib)| mul(&mats[ib], &mats[ia], 4) == one);
    let odd_det = mats.iter().map(|a| det(a).rem_euclid(2)).sum::<i64>();
    println!("M_2(Z/4): {} matrices, {} pairs with AB = 1, all with BA = 1: {}", mats.len(), pairs.len(), yn(two_sided));
    println!("matrices with odd determinant: {}; formula 256 x (1/2) x (3/4) = {}", odd_det, 256 * 3 / 8);
    let (a, b): (Mat, Mat) = (vec![vec![1, 2], vec![3, 3]], vec![vec![3, 2], vec![1, 1]]);
    println!("A = {:?}, det {}, B = {:?}: AB = {:?}, BA = {:?}", a, det(&a).rem_euclid(4), b,
             mul(&a, &b, 4), mul(&b, &a, 4));
    // The upper triangular ring T_2(F_5): members (a, b, c) mean [[a, b], [0, c]].
    let mut t: Vec<Tri> = Vec::new();
    for a in 0..P { for b in 0..P { for c in 0..P { t.push((a, b, c)) } } }
    let idem: Vec<Tri> = t.iter().copied().filter(|&u| tm(u, u) == u).collect();
    let cent_idem: Vec<Tri> = idem.iter().copied()
        .filter(|&u| t.iter().all(|&v| tm(u, v) == tm(v, u))).collect();
    println!("T_2(F_{}): {} members, {} idempotents (formula 2 + 2 x {} = {}), central idempotents {:?}",
             P, t.len(), idem.len(), P, 2 + 2 * P, cent_idem);
    let f: Tri = (1, 3, 0);
    let g: Tri = ((1 - f.0).rem_euclid(P), (-f.1).rem_euclid(P), (1 - f.2).rem_euclid(P));
    let mut corners: Vec<usize> = Vec::new();
    for &p in &[f, g] {
        for &q in &[f, g] { corners.push(t.iter().map(|&r| tm(tm(p, r), q)).collect::<HashSet<_>>().len()) }
    }
    println!("Peirce corners for e = [[1, 3], [0, 0]] over F_{}: sizes {:?}, product {}", P, corners,
             corners.iter().product::<usize>());
    let (r, ez): (Mat, Mat) = (vec![vec![2, 5], vec![0, 7]], vec![vec![1, 3], vec![0, 0]]);
    let fz = add(&one, &ez, -1);
    let mut pieces: Vec<Mat> = Vec::new();
    for p in [&ez, &fz] { for q in [&ez, &fz] { pieces.push(mul(&mul(p, &r, 0), q, 0)) } }
    let total = add(&add(&pieces[0], &pieces[1], 1), &add(&pieces[2], &pieces[3], 1), 1);
    println!("over Q, e = {:?}, 1 - e = {:?}, r = {:?}", ez, fz, r);
    println!("ere = {:?}, er(1-e) = {:?}", pieces[0], pieces[1]);
    println!("(1-e)re = {:?}, (1-e)r(1-e) = {:?}; the four add to {:?}", pieces[2], pieces[3], total);
    // Z/6 splits by its central idempotents 3 and 4.
    let z6: Vec<i64> = (0..6).filter(|u| u * u % 6 == *u).collect();
    let mut crt: Vec<i64> = Vec::new();
    for sm in 0..2 { for tm3 in 0..2 { for u in 0..6 { if u % 2 == sm && u % 3 == tm3 { crt.push(u) } } } }
    crt.sort();
    let image: HashSet<(i64, i64)> = (0..6).map(|u| (3 * u % 6, 4 * u % 6)).collect();
    let hom = (0..6).all(|u: i64| (0..6).all(|v: i64|      // products go to products, part by part
        (3 * u * v % 6, 4 * u * v % 6) == (3 * u * 3 * v % 6, 4 * u * 4 * v % 6)));
    println!("Z/6 idempotents {:?}; by remainders mod 2 and mod 3: {:?}", z6, crt);
    println!("r -> (3r, 4r): {} distinct pairs in {{0, 3}} x {{0, 2, 4}}, products kept: {}", image.len(), yn(hom));
    // Q[C_2]: a + bg with g^2 = 1, stored as (a, b); e = (1 + g)/2 is handled as 2e = 1 + g.
    let gm = |u: (i64, i64), v: (i64, i64)| (u.0 * v.0 + u.1 * v.1, u.0 * v.1 + u.1 * v.0);
    let sq = gm((1, 1), (1, 1));
    let grid: Vec<(i64, i64)> = (-3..4).flat_map(|a| (-3..4).map(move |b| (a, b))).collect();
    let split = grid.iter().all(|&u| grid.iter().all(|&v| { let w = gm(u, v);
        ((u.0 + u.1) * (v.0 + v.1), (u.0 - u.1) * (v.0 - v.1)) == (w.0 + w.1, w.0 - w.1) }));
    println!("Q[C_2]: (1 + g)^2 = {} + {}g, twice 1 + g, so e = (1 + g)/2 is idempotent; \
              a + bg -> (a + b, a - b) keeps products: {}", sq.0, sq.1, yn(split));
    // What breaks.
    let (e11, e22): (Mat, Mat) = (vec![vec![1, 0], vec![0, 0]], vec![vec![0, 0], vec![0, 1]]); // keep only E_11 r E_11, E_22 r E_22
    let naive: Vec<(i64, i64)> = [vec![vec![2, 5], vec![0, 7]], vec![vec![2, 0], vec![0, 7]]].iter()
        .map(|m: &Mat| (mul(&mul(&e11, m, 0), &e11, 0)[0][0], mul(&mul(&e22, m, 0), &e22, 0)[1][1])).collect();
    println!("mistake 1: S(Lx) = {:?}, not x: the entry {} is lost", act(&sl, &x), x[0]);
    println!("mistake 2: b_0 x and b_1 x start {} and {}", act(&inverses[0], &x)[0], act(&inverses[1], &x)[0]);
    println!("mistake 3: splitting T by E_11 sends [[2, 5], [0, 7]] and [[2, 0], [0, 7]] to {:?}", naive);
    println!("mistake 4: E_12 squared = {:?}; E_11 E_12 = {:?}, E_12 E_11 = {:?}", tm((0, 1, 0), (0, 1, 0)),
             tm((1, 0, 0), (0, 1, 0)), tm((0, 1, 0), (1, 0, 0)));
    assert!(top(&ls) == top(&i_m) && top(&e) == top(&e00) && distinct == 4);
    assert!(units_ok && two_sided && pairs.len() as i64 == odd_det && odd_det == 96);
    assert!(idem.len() as i64 == 2 + 2 * P && cent_idem == vec![(0, 0, 0), (1, 0, 1)]);
    assert!(corners == vec![5, 5, 1, 5] && total == r && naive[0] == naive[1] && naive[0] == (2, 7));
    assert!(z6 == crt && crt == vec![0, 1, 3, 4] && image.len() == 6 && hom);
    assert!(sq == (2, 2) && split);
    println!("ALL CHECKS PASS");
}

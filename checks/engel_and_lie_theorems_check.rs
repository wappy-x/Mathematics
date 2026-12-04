// Engel's and Lie's theorems -- the same check as the Python, in Rust.  No crates.  Matrices are
// flat vectors of whole numbers; p = 0 is exact arithmetic over the rationals, p = 2 is mod 2.
// Road 1: bracket chains, by exact rank.  Road 2: a common flag found by search, then the family
// conjugated into triangular form.  Road 3: ad v tested on a grid, and products counted.
type M = Vec<i64>;
fn e_(n: usize, i: usize, j: usize) -> M { (0..n * n).map(|k| (k == (i - 1) * n + j - 1) as i64).collect() }  // E_ij
fn mul(a: &M, b: &M, n: usize) -> M { (0..n * n).map(|k| (0..n).map(|t| a[k / n * n + t] * b[t * n + k % n]).sum()).collect() }
fn red(v: &M, p: i64) -> M { if p > 0 { v.iter().map(|x| x.rem_euclid(p)).collect() } else { v.clone() } }
fn br(a: &M, b: &M, n: usize, p: i64) -> M {         // the bracket ab - ba
    red(&mul(a, b, n).iter().zip(&mul(b, a, n)).map(|(x, y)| x - y).collect(), p)
}
fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn zero(v: &M) -> bool { v.iter().all(|&x| x == 0) }
fn rank(vs: &[M], p: i64) -> usize {                 // exact row reduction, never dividing
    let mut rows: Vec<M> = vs.iter().map(|v| red(v, p)).collect();
    let mut r = 0;
    let cols = if rows.is_empty() { 0 } else { rows[0].len() };
    for c in 0..cols {
        let piv = match (r..rows.len()).find(|&i| rows[i][c] != 0) { Some(i) => i, None => continue };
        rows.swap(r, piv);
        for i in r + 1..rows.len() {
            let (a, b) = (rows[r][c], rows[i][c]);
            let row = red(&rows[i].iter().zip(&rows[r]).map(|(x, y)| a * x - b * y).collect(), p);
            let g = row.iter().fold(0, |g, &x| gcd(g, x));
            rows[i] = if g != 0 && p == 0 { row.iter().map(|x| x / g).collect() } else { row };
        }
        r += 1;
    }
    r
}
fn basis(vs: &[M], p: i64) -> Vec<M> {               // keep each vector that adds to the span
    let mut out: Vec<M> = Vec::new();
    for v in vs {
        let mut t = out.clone();
        t.push(v.clone());
        if rank(&t, p) > out.len() { out = t }
    }
    out
}
fn series(g: &[M], n: usize, p: i64, lower: bool) -> Vec<usize> {   // lower central or derived
    let (mut dims, mut cur) = (vec![g.len()], g.to_vec());
    loop {
        let left = if lower { g.to_vec() } else { cur.clone() };
        let all: Vec<M> = left.iter().flat_map(|a| cur.iter().map(move |b| br(a, b, n, p))).collect();
        let nxt = basis(&all, p);
        dims.push(nxt.len());
        if nxt.is_empty() || nxt.len() == cur.len() { return dims }
        cur = nxt;
    }
}
fn ad_power(v: &M, w: &M, n: usize, k: usize) -> M { (0..k).fold(w.clone(), |w, _| br(v, &w, n, 0)) }  // (ad v)^k w
fn grid(len: usize, hi_first: bool) -> Vec<M> {      // every vector with entries -2 to 2
    let mut out: Vec<M> = vec![vec![]];
    let vals: Vec<i64> = if hi_first { vec![2, 1, 0, -1, -2] } else { vec![-2, -1, 0, 1, 2] };
    for _ in 0..len {
        out = out.iter().flat_map(|v| vals.iter().map(move |&c| { let mut u = v.clone(); u.push(c); u })).collect();
    }
    out
}
fn engel_count(g: &[M], n: usize) -> usize {         // grid: coefficients -2 to 2 on the basis
    grid(g.len(), false).iter().filter(|cs| {
        let v: M = (0..n * n).map(|i| cs.iter().zip(g).map(|(c, m)| c * m[i]).sum()).collect();
        g.iter().all(|w| zero(&ad_power(&v, w, n, g.len())))
    }).count()
}
fn minor(m: &M, n: usize, r: usize, c: usize) -> M { (0..n * n).filter(|k| k / n != r && k % n != c).map(|k| m[k]).collect() }
fn det(m: &M, n: usize) -> i64 {                     // cofactor expansion
    if n == 1 { return m[0] }
    (0..n).map(|j| if j % 2 == 0 { 1 } else { -1 } * m[j] * det(&minor(m, n, 0, j), n - 1)).sum()
}
fn adj(m: &M, n: usize) -> M {                       // adjugate = inverse times determinant
    if n == 1 { return vec![1] }
    (0..n * n).map(|k| if (k / n + k % n) % 2 == 0 { 1 } else { -1 } * det(&minor(m, n, k % n, k / n), n - 1)).collect()
}
fn apply(m: &M, v: &M, n: usize) -> M { (0..n).map(|i| (0..n).map(|k| m[i * n + k] * v[k]).sum()).collect() }
fn prim(cs: &[M], n: usize) -> i64 {                // gcd of the k by k minors; 1 = extends to det 1 or -1
    let k = cs.len();
    (0..1usize << n).filter(|r| r.count_ones() as usize == k).map(|r| {
        let rs: Vec<usize> = (0..n).filter(|i| r >> i & 1 == 1).collect();
        det(&(0..k * k).map(|t| cs[t % k][rs[t / k]]).collect(), k)
    }).fold(0, |g, d| gcd(g, d))
}
fn flag(fam: &[M], n: usize, strict: bool) -> (Vec<M>, Vec<M>) {   // Engel (strict) or Lie
    let mut prev: Vec<M> = Vec::new();
    for _ in 0..n {
        for v in &grid(n, true) {
            let with = [prev.clone(), vec![v.clone()]].concat();
            let span = if strict { prev.clone() } else { with.clone() };
            if prim(&with, n) == 1
                && fam.iter().all(|x| rank(&[span.clone(), vec![apply(x, v, n)]].concat(), 0) == rank(&span, 0)) {
                prev.push(v.clone());
                break;
            }
        }
    }
    let q: M = (0..n * n).map(|k| prev[k % n][k / n]).collect();   // columns v1, ..., vn
    let s = det(&q, n);                              // s = 1 or -1, so Q^-1 = s adj(Q)
    let ts = fam.iter().map(|x| mul(&mul(&adj(&q, n), x, n), &q, n).iter().map(|y| s * y).collect()).collect();
    (prev, ts)
}
fn rows(m: &M, n: usize) -> String { format!("{:?}", m.chunks(n).collect::<Vec<_>>()) }
fn upper(t: &M, n: usize, d: usize) -> bool { (0..n * n).all(|k| k % n >= k / n + d || t[k] == 0) }
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn conj(p: &M, m: &M, n: usize) -> M { mul(&mul(p, m, n), &adj(p, n), n) }
fn main() {
    // The Heisenberg algebra n: x = E12, y = E23, z = E13, then disguised by P (det 1).
    let n3 = vec![e_(3, 1, 2), e_(3, 2, 3), e_(3, 1, 3)];
    let p: M = vec![1, 1, 0, 1, 2, 1, 0, 1, 2];
    let (x, y, z) = (conj(&p, &n3[0], 3), conj(&p, &n3[1], 3), conj(&p, &n3[2], 3));
    let fam = vec![x.clone(), y.clone(), z.clone()];
    println!("det P = {}; X = {}, Y = {}, Z = {}", det(&p, 3), rows(&x, 3), rows(&y, 3), rows(&z, 3));
    println!("[X, Y] = Z: {}; [X, Z] = 0: {}; [Y, Z] = 0: {}", yn(br(&x, &y, 3, 0) == z),
             yn(zero(&br(&x, &z, 3, 0))), yn(zero(&br(&y, &z, 3, 0))));
    let (lc_n, dr_n) = (series(&fam, 3, 0, true), series(&fam, 3, 0, false));
    println!("road 1, Heisenberg: lower central dims {:?}, derived dims {:?}", lc_n, dr_n);
    let (fl, ts) = flag(&fam, 3, true);
    println!("road 2, Engel flag: v1 = {:?}, v2 = {:?}, v3 = {:?}", fl[0], fl[1], fl[2]);
    for (name, t) in ["X", "Y", "Z"].iter().zip(&ts) { println!("  {} in the basis v1, v2, v3: {}", name, rows(t, 3)) }
    let strict = ts.iter().all(|t| upper(t, 3, 1));
    let triples = fam.iter().map(|a| fam.iter().map(|b| fam.iter().filter(|c| zero(&mul(&mul(a, b, 3), c, 3))).count()).sum::<usize>()).sum::<usize>();
    let eng_n = engel_count(&n3, 3);
    println!("  all three strictly upper triangular: {}; products of three that vanish: {} of 27", yn(strict), triples);
    println!("road 3, Engel test: ad v nilpotent for {} of 125 grid elements", eng_n);
    // The 2-dimensional algebra [x, y] = y: x = E11, y = E12, disguised by P2 (det 1).
    let p2: M = vec![2, 1, 1, 1];
    let (x2, y2) = (conj(&p2, &e_(2, 1, 1), 2), conj(&p2, &e_(2, 1, 2), 2));
    let fam2 = vec![x2.clone(), y2.clone()];
    println!("[x, y] = y: X = {}, Y = {}; [X, Y] = Y: {}", rows(&x2, 2), rows(&y2, 2), yn(br(&x2, &y2, 2, 0) == y2));
    let (lc_r, dr_r) = (series(&fam2, 2, 0, true), series(&fam2, 2, 0, false));
    println!("road 1: lower central dims {:?} (stuck), derived dims {:?}; (ad X)^5 Y = Y: {}", lc_r, dr_r,
             yn(ad_power(&x2, &y2, 2, 5) == y2));
    let (fl2, t2) = flag(&fam2, 2, false);
    let eng_r = engel_count(&[e_(2, 1, 1), e_(2, 1, 2)], 2);
    println!("road 2, Lie: common eigenvector v1 = {:?}, v2 = {:?}", fl2[0], fl2[1]);
    println!("  X becomes {}, Y becomes {}; weight on v1: x -> {}, y -> {}", rows(&t2[0], 2), rows(&t2[1], 2), t2[0][0], t2[1][0]);
    println!("road 3, Engel test: ad v nilpotent for {} of 25 grid elements", eng_r);
    // House example: sl(3), its upper triangular part b, and the corollary [b, b] nilpotent.
    let mut sl3: Vec<M> = Vec::new();
    for i in 1..4 { for j in 1..4 { if i != j { sl3.push(e_(3, i, j)) } } }
    for k in 1..3 { sl3.push(e_(3, k, k).iter().zip(&e_(3, k + 1, k + 1)).map(|(a, b)| a - b).collect()) }
    let b3: Vec<M> = sl3.iter().filter(|m| upper(m, 3, 0)).cloned().collect();
    let all: Vec<M> = b3.iter().flat_map(|a| b3.iter().map(move |c| br(a, c, 3, 0))).collect();
    let bb = basis(&all, 0);
    let (d_sl3, d_b, l_b, l_bb) = (series(&sl3, 3, 0, false), series(&b3, 3, 0, false), series(&b3, 3, 0, true), series(&bb, 3, 0, true));
    println!("sl(3): derived dims {:?}; b: derived dims {:?}, lower central dims {:?}", d_sl3, d_b, l_b);
    println!("[b, b]: dim {}, strictly upper: {}, lower central dims {:?}", bb.len(), yn(bb.iter().all(|m| upper(m, 3, 1))), l_bb);
    // Traps: a basis of nilpotent matrices; characteristic 2; the real numbers.
    let (e, f, m): (M, M, M) = (e_(2, 1, 2), e_(2, 2, 1), vec![1, 1, -1, -1]);
    let h = br(&e, &f, 2, 0);
    let d_sl2 = series(&[e.clone(), f.clone(), m.clone()], 2, 0, false);
    let sq = zero(&mul(&e, &e, 2)) && zero(&mul(&f, &f, 2)) && zero(&mul(&m, &m, 2));
    println!("sl(2) basis e, f, m = {}: all square to zero: {}", rows(&m, 2), yn(sq));
    println!("  yet derived dims {:?}; (e + f)^2 = {}", d_sl2, rows(&mul(&vec![0, 1, 1, 0], &vec![0, 1, 1, 0], 2), 2));
    println!("  Engel test on sl(2): ad v nilpotent for {} of 125 grid elements", engel_count(&[e.clone(), f.clone(), h.clone()], 2));
    let lc2 = series(&[e.clone(), f.clone(), h.clone()], 2, 2, true);
    let eig: Vec<M> = vec![vec![1, 0], vec![0, 1], vec![1, 1]].into_iter()
        .filter(|v| [&e, &f, &h].iter().all(|mm| rank(&[v.clone(), apply(mm, v, 2)], 2) == 1)).collect();
    println!("sl(2) over F2: h mod 2 = {}; lower central dims {:?}; common eigenvectors: {} of 3", rows(&red(&h, 2), 2), lc2, eig.len());
    println!("  f sends (1, 0), the only eigenvector line of e, to {:?}", apply(&f, &vec![1, 0], 2));
    let j: M = vec![0, -1, 1, 0];
    println!("so(2) over R: J^2 = {}; eigenvalue equation t^2 + 1 = 0, discriminant {}", rows(&mul(&j, &j, 2), 2), 0 - 4 * det(&j, 2));
    assert!(lc_n == vec![3, 1, 0] && dr_n == vec![3, 1, 0] && br(&x, &y, 3, 0) == z);   // road 1: step 2
    assert!(strict && triples == 27 && eng_n == 125 && ts[1] == vec![0, 0, 3, 0, 0, -1, 0, 0, 0]);
    assert!(lc_r == vec![2, 1, 1] && dr_r == vec![2, 1, 0] && eng_r == 5 && ad_power(&x2, &y2, 2, 5) == y2);
    assert!(upper(&t2[0], 2, 0) && upper(&t2[1], 2, 0) && t2[0][0] == 1 && t2[1][0] == 0);
    assert!(d_sl3 == vec![8, 8] && d_b == vec![5, 3, 1, 0] && l_b == vec![5, 3, 3] && l_bb == vec![3, 1, 0]);
    assert!(d_sl2 == vec![3, 3] && zero(&mul(&m, &m, 2)) && lc2 == vec![3, 1, 0] && eig.is_empty() && engel_count(&[e.clone(), f.clone(), h.clone()], 2) == 17);
    println!("ALL CHECKS PASS");
}

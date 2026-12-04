// Semisimple rings and Artin-Wedderburn -- the same check as the Python, in Rust.
// No crates, every number an exact fraction (i128, checked, so overflow stops
// the run).  A member of Q[G] is a list of coefficients, one per group member.
use std::fmt;
#[derive(Clone, Copy, PartialEq, Debug)]
struct Q { n: i128, d: i128 }
fn gcd(a: i128, b: i128) -> i128 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn q(n: i128, d: i128) -> Q {
    let g = gcd(n, d).max(1);
    let s = if d < 0 { -1 } else { 1 };
    Q { n: s * n / g, d: s * d / g }
}
fn qi(n: i64) -> Q { q(n as i128, 1) }
impl std::ops::Add for Q { type Output = Q; fn add(self, o: Q) -> Q {
    q(self.n.checked_mul(o.d).unwrap().checked_add(o.n.checked_mul(self.d).unwrap()).unwrap(), self.d.checked_mul(o.d).unwrap()) } }
impl std::ops::Sub for Q { type Output = Q; fn sub(self, o: Q) -> Q { self + Q { n: -o.n, d: o.d } } }
impl std::ops::Mul for Q { type Output = Q; fn mul(self, o: Q) -> Q {
    q(self.n.checked_mul(o.n).unwrap(), self.d.checked_mul(o.d).unwrap()) } }
impl std::ops::Div for Q { type Output = Q; fn div(self, o: Q) -> Q { self * Q { n: o.d, d: o.n } } }
impl fmt::Display for Q { fn fmt(&self, f: &mut fmt::Formatter) -> fmt::Result {
    if self.d == 1 { write!(f, "{}", self.n) } else { write!(f, "{}/{}", self.n, self.d) } } }
type V = Vec<Q>;
type Table = Vec<Vec<usize>>;
fn rank(mut rows: Vec<V>) -> usize {                  // Gaussian elimination over Q
    let mut r = 0;
    for c in 0..rows[0].len() {
        let Some(p) = (r..rows.len()).find(|&i| rows[i][c].n != 0) else { continue };
        rows.swap(r, p);
        for i in 0..rows.len() {
            if i != r && rows[i][c].n != 0 {
                let f = rows[i][c] / rows[r][c];
                let pivot = rows[r].clone();
                for (a, b) in rows[i].iter_mut().zip(pivot) { *a = *a - f * b }
            }
        }
        r += 1;
    }
    r
}
fn mul(t: &Table, x: &V, y: &V) -> V {                // product in Q[G]
    let mut z = vec![qi(0); t.len()];
    for i in 0..t.len() { for j in 0..t.len() { z[t[i][j]] = z[t[i][j]] + x[i] * y[j] } }
    z
}
fn basis(n: usize) -> Vec<V> { (0..n).map(|i| (0..n).map(|j| qi((i == j) as i64)).collect()).collect() }
fn add(xs: &[&V]) -> V { (0..xs[0].len()).map(|c| xs.iter().fold(qi(0), |s, x| s + x[c])).collect() }
fn scale(c: Q, x: &V) -> V { x.iter().map(|&a| c * a).collect() }
fn zero(x: &V) -> bool { x.iter().all(|a| a.n == 0) }
fn piece_dim(t: &Table, e: &V) -> usize { rank(basis(t.len()).iter().map(|b| mul(t, e, b)).collect()) }
fn centre_dim(t: &Table) -> usize {                   // x with x*g = g*x for every g: solve for x
    let bs = basis(t.len());
    let mut rows = vec![];
    for g in &bs { for c in 0..t.len() { rows.push(bs.iter().map(|b| mul(t, b, g)[c] - mul(t, g, b)[c]).collect()) } }
    t.len() - rank(rows)
}
fn cyclic(n: usize) -> Table { (0..n).map(|i| (0..n).map(|j| (i + j) % n).collect()).collect() }
type M2 = [[i64; 2]; 2];
fn mm(a: &M2, b: &M2) -> M2 { [0, 1].map(|i| [0, 1].map(|j| a[i][0] * b[0][j] + a[i][1] * b[1][j])) }
fn flat(m: &M2) -> V { vec![qi(m[0][0]), qi(m[0][1]), qi(m[1][0]), qi(m[1][1])] }
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn qu(a: usize, b: usize) -> (i64, usize) {           // units 1, i, j, k as 0..3: (sign, unit)
    if a == 0 || b == 0 { return (1, a + b) }
    if a == b { return (-1, 0) }
    (if [(1, 2), (2, 3), (3, 1)].contains(&(a, b)) { 1 } else { -1 }, 6 - a - b)
}
fn main() {
    // ---- C[S3]: three roads to C x C x M_2(C) ----
    let p: [[usize; 3]; 6] = [[0, 1, 2], [1, 2, 0], [2, 0, 1], [1, 0, 2], [0, 2, 1], [2, 1, 0]];
    let s3: Table = p.iter().map(|a| p.iter().map(|b| p.iter().position(|c| (0..3).all(|x| c[x] == a[b[x]])).unwrap()).collect()).collect();
    let sign: Vec<i64> = p.iter().map(|a| { let mut s = 1; for i in 0..3 { for j in i + 1..3 { if a[i] > a[j] { s = -s } } } s }).collect();
    let m: Vec<M2> = p.iter().map(|a| {                // a on the plane x + y + z = 0, basis e0-e1, e1-e2
        let mut cols = vec![];
        for v in [[1, -1, 0], [0, 1, -1]] { let mut w = [0i64; 3]; for x in 0..3 { w[a[x]] += v[x] } cols.push((w[0], -w[2])) }
        [[cols[0].0, cols[1].0], [cols[0].1, cols[1].1]]
    }).collect();
    let phi: Vec<V> = (0..6).map(|g| [1, sign[g], m[g][0][0], m[g][0][1], m[g][1][0], m[g][1][1]].iter().map(|&x| qi(x)).collect()).collect();
    let hom = (0..6).all(|g| (0..6).all(|h| sign[s3[g][h]] == sign[g] * sign[h] && m[s3[g][h]] == mm(&m[g], &m[h])));
    let zc = centre_dim(&s3);
    let mut splits = vec![];
    for a in 1..3 { for b in a..3 { for c in b..3 { if a * a + b * b + c * c == 6 { splits.push((a, b, c)) } } } }
    let inv: Vec<usize> = s3.iter().map(|row| row.iter().position(|&x| x == 0).unwrap()).collect();
    let chis: Vec<Vec<i64>> = vec![vec![1; 6], sign.clone(), (0..6).map(|g| m[g][0][0] + m[g][1][1]).collect()];
    let e: Vec<V> = chis.iter().map(|c| (0..6).map(|g| q((c[0] * c[inv[g]]) as i128, 6)).collect()).collect();
    let b6 = basis(6);
    let idem = (0..3).all(|a| (0..3).all(|b| { let pr = mul(&s3, &e[a], &e[b]); if a == b { pr == e[a] } else { zero(&pr) } }))
        && add(&[&e[0], &e[1], &e[2]]) == b6[0];
    let dims: Vec<usize> = e.iter().map(|x| piece_dim(&s3, x)).collect();
    let fs3 = q((0..6).map(|g| chis[2][s3[g][g]]).sum::<i64>() as i128, 6);
    println!("C[S3]: dimension 6; the turn and the swap commute: {}", yn(s3[1][3] == s3[3][1]));
    println!("road 1, centre of Q[S3] has dimension {}; sums of {} squares making 6: {:?}", zc, zc, splits);
    println!("road 2, trivial x sign x 2-by-2 respects all 36 products: {}; rank of the 6 x 6 map: {}", yn(hom), rank(phi.clone()));
    println!("road 3, characters {:?}", chis);
    println!("  central idempotents square to themselves, multiply to 0, add to 1: {}; degree-2 one: {}", yn(idem), e[2].iter().map(|x| x.to_string()).collect::<Vec<_>>().join(", "));
    println!("  pieces e * Q[S3] have dimensions {:?} = squares of the degrees {:?}", dims, chis.iter().map(|c| c[0]).collect::<Vec<_>>());
    // ---- R[Z/3] = R x C and Q[Z/4] = Q x Q x Q(i) ----
    let c3 = cyclic(3);
    let b3 = basis(3);
    let e1 = vec![q(1, 3); 3];
    let e2 = add(&[&b3[0], &scale(qi(-1), &e1)]);
    let y = mul(&c3, &b3[1], &e2);
    let ok3 = mul(&c3, &e1, &e1) == e1 && mul(&c3, &e2, &e2) == e2 && zero(&add(&[&mul(&c3, &y, &y), &y, &e2]));
    let disc: i64 = 1 - 4 * 1 * 1;
    let real_roots = 1 + if disc > 0 { 2 } else if disc == 0 { 1 } else { 0 };
    println!("Q[Z/3]: pieces {:?}; y = x*e2 obeys y^2 + y + 1 = 0: {}", [piece_dim(&c3, &e1), piece_dim(&c3, &e2)], yn(ok3));
    println!("  discriminant of t^2 + t + 1: {}; real roots of x^3 - 1: {}; over R: R x C", disc, real_roots);
    let c4 = cyclic(4);
    let b4 = basis(4);
    let e4: Vec<V> = vec![vec![q(1, 4); 4], vec![q(1, 4), q(-1, 4), q(1, 4), q(-1, 4)], vec![q(1, 2), qi(0), q(-1, 2), qi(0)]];
    let w = mul(&c4, &b4[1], &e4[2]);
    let ok4 = e4.iter().all(|x| mul(&c4, x, x) == *x) && add(&[&e4[0], &e4[1], &e4[2]]) == b4[0] && mul(&c4, &w, &w) == scale(qi(-1), &e4[2]);
    println!("Q[Z/4]: pieces {:?}; w = x*e3 obeys w^2 = -1: {}; Q x Q x Q(i)", e4.iter().map(|x| piece_dim(&c4, x)).collect::<Vec<_>>(), yn(ok4));
    // ---- R[Q8] = R^4 x H, against the tile group D4 with the same character table ----
    let q8: Table = (0..8).map(|g| (0..8).map(|h| { let (s, u) = qu(g % 4, h % 4); u + 4 * ((g / 4 + h / 4 + (s < 0) as usize) % 2) }).collect()).collect();
    let d4: Table = (0..8).map(|g| (0..8).map(|h| {
        let r = if g < 4 { (g % 4 + h % 4) % 4 } else { (g % 4 + 4 - h % 4) % 4 };
        r + 4 * ((g / 4 + h / 4) % 2) }).collect()).collect();
    let mut res = vec![];
    for (name, t, z, part) in [("Q8", &q8, 4usize, [0usize, 1, 2, 3]), ("D4", &d4, 2, [0, 1, 4, 5])] {
        let bg = basis(8);
        let em = scale(q(1, 2), &add(&[&bg[0], &scale(qi(-1), &bg[z])]));
        let ep = add(&[&bg[0], &scale(qi(-1), &em)]);
        let qs: Vec<V> = part.iter().map(|&g| mul(t, &em, &bg[g])).collect();
        let mut small: Vec<V> = vec![];
        for k in 0..81 {
            let cs = [k / 27 % 3, k / 9 % 3, k / 3 % 3, k % 3].map(|d| d as i64 - 1);
            if cs.iter().any(|&c| c != 0) { small.push((0..8).map(|i| (0..4).fold(qi(0), |s, j| s + qi(cs[j]) * qs[j][i])).collect()) }
        }
        let zeros = small.iter().map(|x| small.iter().filter(|v| zero(&mul(t, x, v))).count()).sum::<usize>();
        let ind = q((0..8).map(|g| { let s = t[g][g]; if s == 0 { 2 } else if s == z { -2 } else { 0 } }).sum::<i64>() as i128, 8);
        let quat = mul(t, &qs[1], &qs[1]) == scale(qi(-1), &qs[0]) && mul(t, &qs[2], &qs[2]) == scale(qi(-1), &qs[0]) && mul(t, &qs[1], &qs[2]) == qs[3];
        println!("R[{}]: centre {}; pieces (1+z)/2, (1-z)/2: {} + {}; indicator {}; i^2 = j^2 = -1, ij = k: {}",
                 name, centre_dim(t), piece_dim(t, &ep), piece_dim(t, &em), ind, yn(quat));
        println!("  zero products xy = 0 among {} x {} small nonzero x, y in the 4-dim part: {}", small.len(), small.len(), zeros);
        res.push((zeros, ind, quat));
    }
    println!("indicator of the 2-dim character of S3: {}; so R[Q8] = R^4 x H, R[D4] = R^4 x M_2(R)", fs3);
    // ---- the house example: T = upper triangular 2 x 2 over Q, beside M_2(Q) ----
    let u: Vec<M2> = vec![[[1, 0], [0, 0]], [[0, 1], [0, 0]], [[0, 0], [0, 1]]];   // E11, E12, E22
    let m2: Vec<M2> = u.iter().copied().chain([[[0, 0], [1, 0]]]).collect();       // add E21
    let mut lines: Vec<(i64, i64)> = vec![];
    for a in -3i64..4 { for b in -3i64..4 { if a != 0 || b != 0 {
        let g = gcd(a as i128, b as i128) as i64;
        let s = if (a, b) > (0, 0) { 1 } else { -1 };
        if !lines.contains(&(s * a / g, s * b / g)) { lines.push((s * a / g, s * b / g)) }
    } } }
    lines.sort();
    let kept = |bs: &Vec<M2>| -> Vec<(i64, i64)> { lines.iter().copied().filter(|v| bs.iter().all(|a|
        v.0 * (a[1][0] * v.0 + a[1][1] * v.1) == v.1 * (a[0][0] * v.0 + a[0][1] * v.1))).collect() };
    let ideal = |bs: &Vec<M2>, x: &M2| -> usize { rank(bs.iter().flat_map(|a| bs.iter().map(move |c| flat(&mm(&mm(a, x), c)))).collect()) };
    let j2 = mm(&u[1], &u[1]);
    let tj = rank(u.iter().map(flat).collect()) - rank(vec![flat(&u[1])]);   // dim T - dim J
    let col: Vec<usize> = [0, 2].iter().map(|&k| rank(u.iter().map(|a| flat(&mm(a, &u[k]))).collect())).collect();
    let (x, y2) = (mm(&u[0], &u[1]), mm(&u[1], &u[0]));
    let comm = [[x[0][0] - y2[0][0], x[0][1] - y2[0][1]], [x[1][0] - y2[1][0], x[1][1] - y2[1][1]]];
    println!("T: of {} lines in Q^2 searched, kept by T: {:?}; kept by M_2(Q): {:?}", lines.len(), kept(&u), kept(&m2));
    println!("T: two-sided ideal made by E12 has dimension {}; in M_2(Q): {}", ideal(&u, &u[1]), ideal(&m2, &u[1]));
    println!("T: J = Q*E12, J^2 = {:?}; T/J has dimension {}; columns T*E11, T*E22 have dimensions {:?}", j2, tj, col);
    println!("T: E11*E12 - E12*E11 = {:?}", comm);
    println!("mistake 1, R[Q8] read as R^4 x M_2(R): zero products {} in its 4-dim part, {} in D4's", res[0].0, res[1].0);
    println!("mistake 2, R[Z/3] taken as R x R x R: real roots of x^3 - 1 are {}, not 3", real_roots);
    println!("mistake 3, T taken as Q x Q: dimension {}, not 3; complements of the line (1, 0): {}", tj, kept(&u).len() - 1);
    assert!(zc == 3 && splits == vec![(1, 1, 2)] && fs3 == qi(1));          // road 1: centre and squares
    assert!(hom && rank(phi) == 6);                                         // road 2: an explicit isomorphism
    assert!(idem && dims == vec![1, 1, 4] && ok3 && ok4);                   // road 3: idempotents from characters
    assert!(res[0].2 && res[0].0 == 0 && res[0].1 == qi(-1));               // H: no zero divisors
    assert!(res[1].0 > 0 && res[1].1 == qi(1));                             // M_2: zero divisors
    assert!(kept(&u) == vec![(1, 0)] && kept(&m2).is_empty() && j2 == [[0, 0], [0, 0]]);
    assert!(ideal(&u, &u[1]) == 1 && ideal(&m2, &u[1]) == 4 && col == vec![1, 2] && tj == 2);
    println!("ALL CHECKS PASS");
}

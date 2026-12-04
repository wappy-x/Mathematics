// Borel subgroups and the flag variety -- the same check as the Python, in Rust.
// No crates.  Matrices over F_p are vectors of rows.  A vector is coded as one
// integer (its base-p digits), and a subspace as a bitmask of the vectors in it.
// A full flag is the list of its proper subspaces: (line, plane) when n = 3.
use std::collections::BTreeSet;
type Mat = Vec<Vec<i64>>;
type Flag = Vec<u64>;

fn code(v: &[i64], p: i64) -> u32 { v.iter().rev().fold(0, |a, &c| a * p as u32 + c as u32) }
fn decode(x: u32, n: usize, p: i64) -> Vec<i64> { (0..n).map(|i| (x as i64 / p.pow(i as u32)) % p).collect() }
fn tuples(n: usize, p: i64) -> Vec<Vec<i64>> {    // every list of n digits, last digit fastest
    (0..p.pow(n as u32)).map(|x| (0..n).map(|i| x / p.pow((n - 1 - i) as u32) % p).collect()).collect()
}
fn apply(a: &Mat, v: &[i64], p: i64) -> Vec<i64> { a.iter().map(|r| r.iter().zip(v).map(|(x, y)| x * y).sum::<i64>() % p).collect() }
fn mul(a: &Mat, b: &Mat, p: i64) -> Mat {
    let n = a.len();
    (0..n).map(|i| (0..n).map(|j| (0..n).map(|k| a[i][k] * b[k][j]).sum::<i64>() % p).collect()).collect()
}
fn det(a: &Mat, p: i64) -> i64 {                    // Laplace expansion along the top row
    if a.len() == 1 { return a[0][0] % p }
    let mut s = 0;
    for j in 0..a.len() {
        let minor: Mat = a[1..].iter().map(|r| [&r[..j], &r[j + 1..]].concat()).collect();
        s += if j % 2 == 0 { 1 } else { -1 } * a[0][j] * det(&minor, p);
    }
    s.rem_euclid(p)
}
fn group(n: usize, p: i64) -> Vec<Mat> {           // every invertible n x n matrix over F_p
    tuples(n * n, p).into_iter().map(|e| e.chunks(n).map(|c| c.to_vec()).collect::<Mat>()).filter(|m| det(m, p) != 0).collect()
}
fn diag_only(m: &Mat, below: bool) -> bool {
    (0..m.len()).all(|i| (0..m.len()).all(|j| m[i][j] == 0 || j >= i && (!below || i == j)))
}
fn upper(g: &[Mat]) -> Vec<Mat> { g.iter().filter(|m| diag_only(m, false)).cloned().collect() }
fn diagonal(g: &[Mat]) -> Vec<Mat> { g.iter().filter(|m| diag_only(m, true)).cloned().collect() }
fn inv(a: &Mat, p: i64) -> Mat {                   // a has finite order, so a power of a undoes it
    let id: Mat = (0..a.len()).map(|i| (0..a.len()).map(|j| (i == j) as i64).collect()).collect();
    let mut x = a.clone();
    while mul(&x, a, p) != id { x = mul(&x, a, p) }
    x
}
fn span(gens: &[Vec<i64>], n: usize, p: i64) -> u64 {
    let mut s: BTreeSet<Vec<i64>> = [vec![0; n]].into_iter().collect();
    for g in gens {
        s = s.iter().flat_map(|x| (0..p).map(move |c| x.iter().zip(g).map(|(a, b)| (a + c * b) % p).collect())).collect();
    }
    s.iter().map(|x| 1u64 << code(x, p)).sum()
}
fn members(m: u64, n: usize, p: i64) -> Vec<Vec<i64>> { (0..p.pow(n as u32) as u32).filter(|i| m >> i & 1 == 1).map(|i| decode(i, n, p)).collect() }
fn grow(gens: Vec<Vec<i64>>, n: usize, p: i64, out: &mut BTreeSet<Flag>) {   // road two: build every chain
    if gens.len() == n - 1 { out.insert((0..n - 1).map(|k| span(&gens[..k + 1], n, p)).collect()); return }
    let s = span(&gens, n, p);
    for v in tuples(n, p) {
        if s >> code(&v, p) & 1 == 0 { let mut g2 = gens.clone(); g2.push(v); grow(g2, n, p, out) }
    }
}
fn flags(n: usize, p: i64) -> Vec<Flag> { let mut o = BTreeSet::new(); grow(vec![], n, p, &mut o); o.into_iter().collect() }
fn mv(a: &Mat, f: &Flag, n: usize, p: i64) -> Flag {
    f.iter().map(|&m| members(m, n, p).iter().map(|v| 1u64 << code(&apply(a, v, p), p)).sum()).collect()
}
fn fixed(h: &[Mat], fl: &[Flag], n: usize, p: i64) -> Vec<Flag> { fl.iter().filter(|f| h.iter().all(|x| mv(x, f, n, p) == **f)).cloned().collect() }
fn orbits(h: &[Mat], fl: &[Flag], n: usize, p: i64) -> Vec<usize> {
    let os: BTreeSet<BTreeSet<Flag>> = fl.iter().map(|f| h.iter().map(|x| mv(x, f, n, p)).collect()).collect();
    let mut s: Vec<usize> = os.iter().map(|o| o.len()).collect(); s.sort(); s
}
fn vs(v: &[i64]) -> String { format!("({})", v.iter().map(|c| c.to_string()).collect::<Vec<_>>().join(", ")) }
fn conj(g: &Mat, b: &[Mat], p: i64) -> Vec<Mat> { let gi = inv(g, p); let mut c: Vec<Mat> = b.iter().map(|x| mul(&mul(g, x, p), &gi, p)).collect(); c.sort(); c }
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }

fn main() {
    let (g2, f2) = (group(3, 2), flags(3, 2));
    let b2 = upper(&g2);
    let std: Flag = vec![span(&[vec![1, 0, 0]], 3, 2), span(&[vec![1, 0, 0], vec![0, 1, 0]], 3, 2)];
    let pts: Vec<Vec<i64>> = tuples(3, 2).into_iter().filter(|v| v.iter().any(|&c| c != 0)).collect();
    let incident = pts.iter().flat_map(|x| pts.iter().map(move |y| (x, y))).filter(|(x, y)| x.iter().zip(y.iter()).map(|(a, b)| a * b).sum::<i64>() % 2 == 0).count();
    let orbit: BTreeSet<Flag> = g2.iter().map(|g| mv(g, &std, 3, 2)).collect();
    let mut stab: Vec<Mat> = g2.iter().filter(|g| mv(g, &std, 3, 2) == std).cloned().collect();
    stab.sort();
    let mut b2s = b2.clone(); b2s.sort();
    let poly = [1i64, 2, 2, 1];                      // (1 + q)(1 + q + q^2), coefficients by hand
    let at = |q: i64| -> i64 { poly.iter().enumerate().map(|(i, c)| c * q.pow(i as u32)).sum() };
    let lines: BTreeSet<u64> = f2.iter().map(|f| f[0]).collect();
    let planes: BTreeSet<u64> = f2.iter().map(|f| f[1]).collect();
    println!("field F_2, n = 3");
    println!("|GL_3(F_2)| by enumeration = {}; |B(F_2)| upper triangular = {}", g2.len(), b2.len());
    println!("road 1, quotient: {} / {} = {}", g2.len(), b2.len(), g2.len() / b2.len());
    println!("road 2, flags listed one by one: {} lines x {} planes each = {}", lines.len(), f2.iter().filter(|f| f[0] == std[0]).count(), f2.len());
    println!("road 3, point count (1 + 2)(1 + 2 + 4) = {}", at(2));
    println!("road 4, incident pairs in P^2 x P^2, x0y0 + x1y1 + x2y2 = 0: {}", incident);
    println!("road 5, orbit of the standard flag: {} flags; stabiliser = B: {}", orbit.len(), yn(stab == b2s));
    println!("dimension: {} - {} = {}; count over F_q = 1 + 2q + 2q^2 + q^3, top power q^{}", 3 * 3, 3 * 4 / 2, 3 * 3 - 3 * 4 / 2, poly.len() - 1);
    let (g3, f3) = (group(3, 3), flags(3, 3));
    let b3 = upper(&g3);
    println!("field F_3: |GL_3| = {}; |B| = {}; {} / {} = {}; flags listed = {}; (1 + 3)(1 + 3 + 9) = {}",
             g3.len(), b3.len(), g3.len(), b3.len(), g3.len() / b3.len(), f3.len(), at(3));
    let conjs: BTreeSet<Vec<Mat>> = g2.iter().map(|g| conj(g, &b2, 2)).collect();
    let norm = g2.iter().filter(|g| conj(g, &b2, 2) == b2s).count();
    let stabs: BTreeSet<Vec<Mat>> = f2.iter().map(|f| { let mut s: Vec<Mat> = g2.iter().filter(|g| mv(g, f, 3, 2) == *f).cloned().collect(); s.sort(); s }).collect();
    println!("conjugates g B g^-1: {} distinct; g with g B g^-1 = B: {}", conjs.len(), norm);
    println!("the 21 flag stabilisers are exactly those conjugates: {}", yn(stabs == conjs));
    let borb = orbits(&b2, &f2, 3, 2);
    let perms: Vec<[usize; 3]> = vec![[0, 1, 2], [0, 2, 1], [1, 0, 2], [1, 2, 0], [2, 0, 1], [2, 1, 0]];
    let mut invs: Vec<usize> = perms.iter().map(|w| 1 << (0..3).flat_map(|i| (i + 1..3).map(move |j| (i, j))).filter(|&(i, j)| w[i] > w[j]).count()).collect();
    invs.sort();
    println!("B(F_2)-orbits on the flags: sizes {:?}; fixed flags: {}", borb, fixed(&b2, &f2, 3, 2).len());
    println!("2 to the inversions of the 6 orderings of 3: {:?}", invs);
    let (borb3, dim) = (orbits(&b3, &f3, 3, 3), 3 * 3 - 3 * 4 / 2);   // largest B-orbit: the big cell, an affine space
    let (m2, m3) = (*borb.iter().max().unwrap(), *borb3.iter().max().unwrap());
    let (d2, d3) = ((0..10).find(|&d| 2usize.pow(d) == m2).unwrap(), (0..10).find(|&d| 3usize.pow(d) == m3).unwrap());
    println!("largest B-orbit, the big cell: {} = 2^{} over F_2, {} = 3^{} over F_3; dimension {}", m2, d2, m3, d3, dim);
    println!("flag count mod 2 = {}; mod 3 over F_3 = {}", f2.len() % 2, f3.len() % 3);
    let t3 = diagonal(&b3);
    let t3fix = fixed(&t3, &f3, 3, 3).len();
    println!("torus T(F_3) = diagonal, {} elements: fixed flags {}; orderings of 3 = {}", t3.len(), t3fix, perms.len());
    let par: Vec<Mat> = g2.iter().filter(|g| mv(g, &std, 3, 2)[0] == std[0]).cloned().collect();
    println!("parabolic Q = stabiliser of the line <e1>: |Q(F_2)| = {}; {} / {} = {}; points of P^2(F_2) = {}", par.len(), g2.len(), par.len(), g2.len() / par.len(), pts.len());
    let (g22, l3) = (group(2, 3), flags(2, 3));
    let (b22, s): (Vec<Mat>, Mat) = (upper(&g22), vec![vec![0, 1], vec![1, 0]]);
    let bsb: BTreeSet<Mat> = b22.iter().flat_map(|a| b22.iter().map(|b| mul(&mul(a, &s, 3), b, 3)).collect::<Vec<_>>()).collect();
    let horb = orbits(&b22, &l3, 2, 3);
    println!("house example GL_2(F_3): {} / {} = {} lines; B-orbits {:?}; |B| + |BsB| = {} + {} = {}",
             g22.len(), b22.len(), l3.len(), horb, b22.len(), bsb.len(), b22.len() + bsb.len());
    let g: Mat = vec![vec![1, 1, 0], vec![0, 1, 1], vec![1, 1, 1]];   // the disguise, hidden from the search below
    let gi = inv(&g, 2);
    let h: Vec<Mat> = b2.iter().map(|u| mul(&mul(&g, u, 2), &gi, 2)).collect();
    let fx = fixed(&h, &f2, 3, 2);
    let (line, plane) = (fx[0][0], fx[0][1]);
    let v1 = members(line, 3, 2)[1].clone();
    let v2 = members(plane, 3, 2).into_iter().find(|v| line >> code(v, 2) & 1 == 0).unwrap();
    let v3 = tuples(3, 2).into_iter().find(|v| plane >> code(v, 2) & 1 == 0).unwrap();
    let pm: Mat = (0..3).map(|i| vec![v1[i], v2[i], v3[i]]).collect();
    let pi = inv(&pm, 2);
    let tri: Vec<Mat> = h.iter().map(|x| mul(&mul(&pi, x, 2), &pm, 2)).collect();
    let all_tri = tri.iter().all(|t| b2.contains(t));
    println!("Lie-Kolchin: H = g B g^-1 with g = {:?}, {} elements, given as a list", g, h.len());
    println!("H-fixed flags: {}; line through {}, plane spanned by {} and {}", fx.len(), vs(&v1), vs(&v1), vs(&v2));
    println!("new basis P = {:?}; P^-1 h P upper triangular for all {}: {}", pm, h.len(), yn(all_tri));
    let (gl22, l2) = (group(2, 2), flags(2, 2));
    let b1 = fixed(&gl22, &l2, 2, 2).len();
    println!("break 1, GL_2(F_2): {} elements, solvable, not connected; fixed lines {} of {}", gl22.len(), b1, l2.len());
    let tr: Mat = vec![vec![1, 1], vec![0, 1]];
    let trfix = fixed(&[tr], &l3, 2, 3).len();
    println!("break 2, x -> x + 1 on A^1(F_3): fixed points {}; on P^1(F_3): {}, the point at infinity", (0..3).filter(|x| (x + 1) % 3 == *x).count(), trfix);
    let r: Mat = vec![vec![0, 2], vec![1, 0]];
    let rfix = fixed(&[r.clone()], &l3, 2, 3).len();
    println!("break 3, rotation {:?} over F_3, x^2 + 1 has {} roots: fixed lines {} of {}", r, (0..3).filter(|x| (x * x + 1) % 3 == 0).count(), rfix, l3.len());
    println!("break 3, rotation (3/5, 4/5) over the reals: x^2 - (6/5)x + 1 has discriminant {}/25", 6 * 6 - 4 * 25);
    println!("mistake 4, lines times planes: {} x {} = {}, not 21", lines.len(), planes.len(), lines.len() * planes.len());
    let t2 = diagonal(&b2);
    println!("mistake 5, dividing by the torus: {} / {} = {}, and 9 - 3 = 6", g2.len(), t2.len(), g2.len() / t2.len());
    let n21 = g2.len() / b2.len();
    assert!(n21 == f2.len() && n21 == incident && n21 == orbit.len() && at(2) == n21 as i64 && n21 == 21);
    assert!(stab == b2s && stabs == conjs && norm == b2.len());
    assert!(g3.len() / b3.len() == f3.len() && f3.len() == 52 && g3.len() % b3.len() == 0);
    assert!(borb == invs && t3fix == 6 && d2 == dim && d3 == dim);
    assert!(fx.len() == 1 && all_tri && g2.len() / par.len() == pts.len());
    assert!(b22.len() + bsb.len() == g22.len() && horb == vec![1, 3]);
    assert!(b1 == 0 && rfix == 0 && trfix == 1);
    println!("ALL CHECKS PASS");
}

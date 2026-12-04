// The Lie algebra of an algebraic group -- the same check as the Python, in
// Rust.  No crates.  A number in k[eps, eta], with eps^2 = eta^2 = 0, is four
// coefficients, of 1, eps, eta and eps eta; a dual number a + b eps uses the
// first two.  All arithmetic is in whole numbers, or mod a prime p when p is
// not 0: exact.
type R = [i64; 4];
type M = Vec<Vec<R>>;
type I = Vec<Vec<i64>>;
fn red(a: R, p: i64) -> R { if p == 0 { a } else { a.map(|x| x.rem_euclid(p)) } }
fn add(a: R, b: R, p: i64) -> R { red([a[0] + b[0], a[1] + b[1], a[2] + b[2], a[3] + b[3]], p) }
fn mul(a: R, b: R, p: i64) -> R {
    red([a[0] * b[0], a[0] * b[1] + a[1] * b[0], a[0] * b[2] + a[2] * b[0],
         a[0] * b[3] + a[1] * b[2] + a[2] * b[1] + a[3] * b[0]], p)
}
fn det(m: &M, p: i64) -> R {                      // Laplace expansion along the top row
    if m.len() == 1 { return m[0][0] }
    let mut out = [0; 4];
    for j in 0..m.len() {
        let minor: M = m[1..].iter().map(|r| [&r[..j], &r[j + 1..]].concat()).collect();
        let t = mul(m[0][j], det(&minor, p), p);
        out = add(out, if j % 2 == 0 { t } else { t.map(|x| -x) }, p);
    }
    out
}
fn mm(a: &M, b: &M, p: i64) -> M {                // matrix product, entries in k[eps, eta]
    let n = a.len();
    let mut out = vec![vec![[0; 4]; n]; n];
    for i in 0..n { for j in 0..n { for k in 0..n { out[i][j] = add(out[i][j], mul(a[i][k], b[k][j], p), p) } } }
    out
}
fn lift(g: &I, x: &I, s: usize, p: i64) -> M {    // G + eps X (s = 1) or G + eta X (s = 2)
    (0..g.len()).map(|i| (0..g.len()).map(|j| {
        let mut r = [g[i][j], 0, 0, 0];
        if s == 1 || s == 2 { r[s] = x[i][j] }
        red(r, p)
    }).collect()).collect()
}
fn part(m: &M, s: usize) -> I { m.iter().map(|r| r.iter().map(|x| x[s]).collect()).collect() }
fn tp<T: Copy>(m: &Vec<Vec<T>>) -> Vec<Vec<T>> { (0..m.len()).map(|j| m.iter().map(|r| r[j]).collect()).collect() }
fn ident(n: usize) -> I { (0..n).map(|i| (0..n).map(|j| (i == j) as i64).collect()).collect() }
fn imul(a: &I, b: &I, p: i64) -> I { part(&mm(&lift(a, a, 0, p), &lift(b, b, 0, p), p), 0) }
fn neg(a: &I) -> I { a.iter().map(|r| r.iter().map(|x| -x).collect()).collect() }
fn sub(a: &I, b: &I) -> I { a.iter().zip(b).map(|(r, s)| r.iter().zip(s).map(|(x, y)| x - y).collect()).collect() }
fn br(a: &I, b: &I) -> I { sub(&imul(a, b, 0), &imul(b, a, 0)) }
fn tr(a: &I) -> i64 { (0..a.len()).map(|i| a[i][i]).sum() }
fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn mats(n: usize, p: i64) -> Vec<I> {
    (0..p.pow((n * n) as u32)).map(|k| (0..n).map(|i| (0..n).map(|j| k / p.pow((n * i + j) as u32) % p).collect()).collect()).collect()
}
fn tangents(g: &I, p: i64) -> Vec<I> {            // every X with det(G + eps X) = 1 in F_p[eps]
    mats(g.len(), p).into_iter().filter(|x| det(&lift(g, x, 1, p), p) == [1, 0, 0, 0]).collect()
}
fn by_group(a: &I, b: &I) -> I {                  // the group commutator in Z[eps, eta]
    let (i2, z2) = (ident(2), vec![vec![0; 2]; 2]);
    let (g, gi, h, hi) = (lift(&i2, a, 1, 0), lift(&i2, &neg(a), 1, 0), lift(&i2, b, 2, 0), lift(&i2, &neg(b), 2, 0));
    assert!(part(&mm(&g, &gi, 0), 0) == i2 && part(&mm(&g, &gi, 0), 1) == z2);   // I - eps A undoes I + eps A
    let c = mm(&mm(&mm(&g, &h, 0), &gi, 0), &hi, 0);
    assert!(part(&c, 0) == i2 && part(&c, 1) == z2 && part(&c, 2) == z2);
    part(&c, 3)
}
fn yn(b: bool) -> &'static str { if b { "yes" } else { "no" } }
fn f9(s: [i64; 2], t: [i64; 2]) -> [i64; 2] { [(s[0] * t[0] - s[1] * t[1]).rem_euclid(3), (s[0] * t[1] + s[1] * t[0]).rem_euclid(3)] }   // F_9 = F_3[i], i^2 = -1
fn cube(t: [i64; 2]) -> [i64; 2] { f9(f9(t, t), t) }
fn main() {
    let (i2, z2): (I, I) = (ident(2), vec![vec![0; 2]; 2]);
    let (x, w, s): (I, I, I) = (vec![vec![1, 2], vec![3, -1]], vec![vec![1, 2], vec![3, 0]], vec![vec![0, 1], vec![1, 0]]);
    let (h, e, f): (I, I, I) = (vec![vec![1, 0], vec![0, -1]], vec![vec![0, 1], vec![0, 0]], vec![vec![0, 0], vec![1, 0]]);
    println!("field: Q, exact, unless F_p is named; eps and eta are dual symbols, eps^2 = eta^2 = 0");
    for (name, y) in [("X", &x), ("W", &w)] {
        let big: I = (0..2).map(|i| (0..2).map(|j| 100 * i2[i][j] + y[i][j]).collect()).collect();
        let (d, num) = (det(&lift(&i2, y, 1, 0), 0), det(&lift(&big, y, 0, 0), 0)[0]);
        println!("{} = {:?}, trace {}: det(I + {}/100) = {}/{}; det(I + eps {}) = {} + {} eps",
                 name, y, tr(y), name, num / gcd(num, 10000), 10000 / gcd(num, 10000), name, d[0], d[1]);
    }
    println!("-- Lie(SL_n): three roads --");
    let same = [(2, 5), (3, 3)].iter().all(|&(n, p)| mats(n, p).iter().all(|y| {
        let d = det(&lift(&ident(n), y, 1, p), p);
        d[0] == 1 && d[1] == tr(y).rem_euclid(p) }));
    println!("road 1, det(I + eps Y) = 1 + eps tr Y for all 625 Y over F_5 and all 19683 3x3 Y over F_3: {}", yn(same));
    let counts: Vec<(usize, i64, usize)> = [(2, 3), (2, 5), (3, 3)].iter().map(|&(n, p)| (n, p, tangents(&ident(n), p).len())).collect();
    println!("road 2, dual-number count at I: {}", counts.iter().map(|(n, p, c)| format!("SL_{} over F_{}: {}", n, p, c)).collect::<Vec<_>>().join("; "));
    let grad = vec![i2[1][1], -i2[1][0], -i2[0][1], i2[0][0]];        // d(ad - bc) = (d, -c, -b, a)
    let ker = mats(2, 3).iter().filter(|y| (grad[0] * y[0][0] + grad[1] * y[0][1] + grad[2] * y[1][0] + grad[3] * y[1][1]).rem_euclid(3) == 0).count();
    let dim = (0..5u32).find(|&k| 3usize.pow(k) == ker).unwrap();
    println!("road 3, gradient of ad - bc at I: {:?}; its kernel over F_3 has {} = 3^{} members, so rank {} and dimension {}", grad, ker, dim, 4 - dim, dim);
    println!("-- the bracket, from the group commutator in Q[eps, eta] --");
    for ((a, ma), (b, mb)) in [(("h", &h), ("e", &e)), (("h", &h), ("f", &f)), (("e", &e), ("f", &f))] {
        println!("[{}, {}]: commutator gives I + eps eta {:?}; {}{} - {}{} = {:?}", a, b, by_group(ma, mb), a, b, b, a, br(ma, mb));
    }
    let t = [&h, &e, &f, &x, &w];
    let agree = t.iter().all(|a| t.iter().all(|b| by_group(a, b) == br(a, b)));
    let anti = t.iter().all(|a| t.iter().all(|b| br(a, b) == neg(&br(b, a)) && br(a, a) == z2));
    let jac = t.iter().all(|a| t.iter().all(|b| t.iter().all(|c| {
        let (u, v, q) = (br(a, &br(b, c)), br(b, &br(c, a)), br(c, &br(a, b)));
        (0..2).all(|i| (0..2).all(|j| u[i][j] + v[i][j] + q[i][j] == 0)) })));
    let mut traces: Vec<i64> = t.iter().flat_map(|a| t.iter().map(move |b| tr(&br(a, b)))).collect();
    traces.sort(); traces.dedup();
    println!("5 test matrices h, e, f, X, W: commutator = XY - YX on all 25 pairs: {}", yn(agree));
    println!("antisymmetry: {}; Jacobi on all 125 triples: {}; traces of brackets: {:?}", yn(anti), yn(jac), traces);
    let (sh, si): (I, I) = (vec![vec![1, 1], vec![0, 1]], vec![vec![1, -1], vec![0, 1]]);
    let adh = imul(&imul(&sh, &h, 0), &si, 0);
    println!("adjoint: Ad(shear) h = {:?}, trace {}", adh, tr(&adh));
    let ads: Vec<I> = [&e, &h, &f].iter().map(|y| part(&mm(&mm(&lift(&i2, &h, 1, 0), &lift(y, y, 0, 0), 0), &lift(&i2, &neg(&h), 1, 0), 0), 1)).collect();
    println!("(I + eps h) Y (I - eps h), eps part, for Y = e, h, f: {:?}, {:?}, {:?}: ad(h) = {}, {}, {} times Y",
             ads[0], ads[1], ads[2], ads[0][0][1], ads[1][0][0], ads[2][1][0]);
    println!("-- Lie(O_n): (I + eps Y)^T (I + eps Y) = I + eps (Y^T + Y) --");
    let mut orth: Vec<(usize, i64, i64)> = Vec::new();
    for (n, p) in [(2, 3), (2, 5), (3, 3), (2, 2)] {
        let id = ident(n);
        let sols: Vec<I> = mats(n, p).into_iter().filter(|y| mm(&tp(&lift(&id, y, 1, p)), &lift(&id, y, 1, p), p) == lift(&id, &id, 0, p)).collect();
        let skew: Vec<I> = mats(n, p).into_iter().filter(|y| (0..n).all(|i| (0..n).all(|j| (y[i][j] + y[j][i]) % p == 0))).collect();
        orth.push((n, p, if sols == skew { sols.len() as i64 } else { -1 }));
    }
    println!("dual-number count = count of Y with Y^T = -Y: {}", orth.iter().map(|(n, p, c)| format!("O_{} over F_{}: {}", n, p, c)).collect::<Vec<_>>().join("; "));
    let naive = mats(2, 2).iter().filter(|y| y[0][0] == 0 && y[1][1] == 0 && (y[0][1] + y[1][0]) % 2 == 0).count();
    println!("O_2 over F_2, skew with zero diagonal (the multiples of J): {}, against {} dual-number solutions", naive, orth[3].2);
    println!("-- smooth by translation: every point of SL_2(F_p) looks like I --");
    let mut smooth: Vec<(usize, usize, bool)> = Vec::new();
    for p in [3, 5] {
        let pts: Vec<I> = mats(2, p).into_iter().filter(|g| det(&lift(g, g, 0, p), p)[0] == 1).collect();
        let sl = tangents(&i2, p);
        let ok = pts.iter().all(|g| {
            let mut a = tangents(g, p); a.sort();
            let mut b: Vec<I> = sl.iter().map(|y| imul(g, y, p)).collect(); b.sort();
            let mut c: Vec<I> = mats(2, p).into_iter().filter(|y| (g[1][1] * y[0][0] - g[1][0] * y[0][1] - g[0][1] * y[1][0] + g[0][0] * y[1][1]).rem_euclid(p) == 0).collect(); c.sort();
            a == b && b == c });
        smooth.push((pts.len(), sl.len(), ok));
        println!("SL_2(F_{}): {} points; at each, dual count = G times sl_2 = gradient kernel, {} directions: {}", p, pts.len(), sl.len(), yn(ok));
    }
    let (g5, j): (I, I) = (vec![vec![3, -4], vec![4, 3]], vec![vec![0, -1], vec![1, 0]]);
    let gj = imul(&g5, &j, 0);
    let on = mm(&tp(&lift(&g5, &gj, 1, 0)), &lift(&g5, &gj, 1, 0), 0) == lift(&vec![vec![25, 0], vec![0, 25]], &z2, 0, 0);
    println!("figure, circle radius 1; I = (1, 0) tangent (0, 1); g = ({}/5, {}/5) tangent ({}/5, {}/5); gJ tangent: {}", g5[0][0], g5[1][0], gj[0][0], gj[1][0], yn(on));
    println!("-- characteristic p --");
    let mut mu: Vec<(Vec<i64>, usize)> = Vec::new();
    for p in [2, 3] {
        let sq: Vec<(i64, i64)> = (0..p).flat_map(|a| (0..p).map(move |b| (a, b))).filter(|&(a, b)| mul([a, b, 0, 0], [a, b, 0, 0], p) == [1, 0, 0, 0]).collect();
        let mut pts: Vec<i64> = sq.iter().map(|&(a, _)| a).collect(); pts.dedup();
        mu.push((pts, sq.iter().filter(|&&(a, _)| a == 1).count()));
        println!("mu_2 over F_{}: points {:?}; solutions 1 + b eps: {}", p, mu[mu.len() - 1].0, mu[mu.len() - 1].1);
    }
    let f9s: Vec<[i64; 2]> = (0..3).flat_map(|a| (0..3).map(move |b| [a, b])).collect();
    let addit = f9s.iter().all(|s| f9s.iter().all(|t| { let (cs, ct) = (cube(*s), cube(*t));
        cube([(s[0] + t[0]) % 3, (s[1] + t[1]) % 3]) == [(cs[0] + ct[0]) % 3, (cs[1] + ct[1]) % 3] }));
    let pairs: Vec<(i64, i64)> = (0..3).flat_map(|a| (0..3).map(move |b| (a, b))).collect();
    let axis: Vec<(i64, i64)> = pairs.iter().copied().filter(|&(_, b)| [0, b, 0, 0] == [0; 4]).collect();
    let tang: Vec<(i64, i64)> = pairs.iter().copied().filter(|&(a, b)| {
        let c = mul(mul([0, a, 0, 0], [0, a, 0, 0], 0), [0, a, 0, 0], 0);
        add([0, b, 0, 0], c.map(|x| -x), 3) == [0; 4] }).collect();
    println!("C = (t, t^3) in F_9^2 closed under +: {} (81 pairs); over Z (1 + 1)^3 = {}, 1^3 + 1^3 = 2", yn(addit), 2i64.pow(3));
    println!("dual points (a eps, b eps) on y = x^3 over F_3: {:?}; on the x-axis y = 0: {:?}", tang, axis);
    println!("t = i puts (i, {}i) on C, off the x-axis: C and the axis are different groups", cube([0, 1])[1]);
    println!("-- house example: GL_2 over F_3 --");
    let gl: Vec<I> = mats(2, 3).into_iter().filter(|g| det(&lift(g, g, 0, 3), 3)[0] != 0).collect();
    let nb = gl.iter().filter(|g| g[1][0] == 0).count();
    println!("|GL_2(F_3)| = {}, |B| = {}; directions at I: GL_2 {}, B {}, T {}", gl.len(), nb,
             3i64.pow(4), mats(2, 3).iter().filter(|y| y[1][0] == 0).count(), mats(2, 3).iter().filter(|y| y[1][0] == 0 && y[0][1] == 0).count());
    println!("mistake 1, trace-zero S = {:?} used as a group element: det(I + S) = {}, not 1", s, det(&lift(&vec![vec![1, 1], vec![1, 1]], &s, 0, 0), 0)[0]);
    let hh = imul(&h, &h, 0);
    println!("mistake 2, the product for the bracket: h h = {:?}, trace {}, outside sl_2", hh, tr(&hh));
    let two = |m: &I, c: i64| -> I { m.iter().map(|r| r.iter().map(|v| c * v).collect()).collect() };
    assert!(same && counts.iter().map(|c| c.2).collect::<Vec<_>>() == vec![27, 125, 6561] && ker == 27);   // three roads agree with n^2 - 1
    assert!(by_group(&h, &e) == two(&e, 2) && by_group(&e, &f) == h && agree && anti && jac);
    assert!(traces == vec![0] && ads == vec![two(&e, 2), z2.clone(), two(&f, -2)]);
    assert!(orth == vec![(2, 3, 3), (2, 5, 5), (3, 3, 27), (2, 2, 8)] && naive == 2 && on && addit && tang == axis && axis == vec![(0, 0), (1, 0), (2, 0)]);
    assert!(smooth == [3usize, 5].iter().map(|&p| (p * (p * p - 1), p.pow(3), true)).collect::<Vec<_>>() && mu == vec![(vec![1], 2), (vec![1, 2], 1)]);
    assert!(gl.len() == (9 - 1) * (9 - 3) && nb == 2 * 2 * 3 && det(&lift(&vec![vec![1, 1], vec![1, 1]], &s, 0, 0), 0)[0] == 0 && tr(&hh) == 2);
    println!("ALL CHECKS PASS");
}

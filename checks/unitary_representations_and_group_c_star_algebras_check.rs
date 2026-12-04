// Unitary representations and group C*-algebras -- the same check as the
// Python, in Rust.  No crates.  The group is Z, with phi(n) = (1/2)^|n| and its
// density w(t) = (3/4)/(5/4 - cos t) on the circle; then the clock Z/12, and S3
// as a group that is not abelian.  Every eigenvalue comes from the Jacobi
// solver written out below.  Complex numbers are a two-field struct.
use std::f64::consts::PI;

#[derive(Clone, Copy)]
struct C { re: f64, im: f64 }
impl C {
    fn add(self, o: C) -> C { C { re: self.re + o.re, im: self.im + o.im } }
    fn sub(self, o: C) -> C { C { re: self.re - o.re, im: self.im - o.im } }
    fn mul(self, o: C) -> C { C { re: self.re * o.re - self.im * o.im, im: self.re * o.im + self.im * o.re } }
    fn abs(self) -> f64 { (self.re * self.re + self.im * self.im).sqrt() }
}

fn phi(n: i64) -> f64 { 0.5f64.powi(n.abs() as i32) }      // the positive-definite function on Z
fn flat(n: i64) -> f64 { if n.abs() <= 1 { 1.0 } else { 0.0 } }  // a candidate that fails
fn w(t: f64) -> f64 { 0.75 / (1.25 - t.cos()) }              // density against dt / (2 pi)

fn jacobi(m: &Vec<Vec<f64>>) -> Vec<f64> {                   // eigenvalues of a real symmetric matrix
    let mut a = m.clone(); let n = a.len();
    for _ in 0..60 {
        let mut off = 0.0;
        for i in 0..n { for j in 0..n { if i != j { off += a[i][j] * a[i][j] } } }
        if off < 1e-26 { break }
        for p in 0..n - 1 { for q in p + 1..n {
            let th = 0.5 * (2.0 * a[p][q]).atan2(a[q][q] - a[p][p]);
            let (c, s) = (th.cos(), th.sin());
            for k in 0..n { let (x, y) = (a[k][p], a[k][q]); a[k][p] = c * x - s * y; a[k][q] = s * x + c * y; }
            for k in 0..n { let (x, y) = (a[p][k], a[q][k]); a[p][k] = c * x - s * y; a[q][k] = s * x + c * y; }
        } }
    }
    let mut e: Vec<f64> = (0..n).map(|i| a[i][i]).collect();
    e.sort_by(|x, y| x.partial_cmp(y).unwrap());
    e
}

fn toeplitz(g: &dyn Fn(i64) -> f64, n: usize) -> Vec<Vec<f64>> {
    (0..n).map(|j| (0..n).map(|k| g(k as i64 - j as i64)).collect()).collect()
}

fn pivots(m: &Vec<Vec<f64>>) -> Vec<f64> {                   // Gaussian elimination, no pivoting
    let mut a = m.clone(); let n = a.len(); let mut out = vec![];
    for i in 0..n {
        out.push(a[i][i]);
        for r in i + 1..n { let f = a[r][i] / a[i][i]; for c in i..n { a[r][c] -= f * a[i][c] } }
    }
    out
}

fn coeff(n: i64, m: usize) -> (f64, f64) {                   // trapezoid rule for e^{int} w(t) dt/2pi
    let (mut re, mut im) = (0.0, 0.0);
    for j in 0..m {
        let t = 2.0 * PI * j as f64 / m as f64;
        let a = 2.0 * PI * (j as i64 * n) as f64 / m as f64;
        re += w(t) * a.cos(); im += w(t) * a.sin();
    }
    (re / m as f64, im / m as f64)
}

fn gns_norm_sq(n: usize) -> f64 {                            // largest <pi(f)c, pi(f)c> / <c, c>
    let t = toeplitz(&phi, n);
    let a = toeplitz(&|m| 3.0 * phi(m) - phi(m - 2) - phi(m + 2), n);
    let mut low = vec![vec![0.0; n]; n];                     // Cholesky: t = low low^T
    for i in 0..n { for j in 0..=i {
        let s = t[i][j] - (0..j).map(|k| low[i][k] * low[j][k]).sum::<f64>();
        low[i][j] = if i == j { s.sqrt() } else { s / low[j][j] };
    } }
    let solve = |b: Vec<f64>| -> Vec<f64> {                  // low x = b, forward substitution
        let mut x: Vec<f64> = vec![];
        for i in 0..n { let s: f64 = (0..i).map(|k| low[i][k] * x[k]).sum(); x.push((b[i] - s) / low[i][i]); }
        x
    };
    let x: Vec<Vec<f64>> = (0..n).map(|c| solve((0..n).map(|r| a[r][c]).collect())).collect();
    let m: Vec<Vec<f64>> = (0..n).map(|r| solve((0..n).map(|c| x[c][r]).collect())).collect();
    *jacobi(&m).last().unwrap()
}

fn yn(b: bool) -> &'static str { if b { "yes" } else { "no" } }
fn join(v: &[f64], sep: &str) -> String { v.iter().map(|x| format!("{:.6}", x)).collect::<Vec<_>>().join(sep) }

fn main() {
    println!("Z, phi(n) = (1/2)^|n|, density w(t) = (3/4)/(5/4 - cos t)");
    println!("phi(0..4): {}", join(&(0..5).map(phi).collect::<Vec<_>>(), " "));
    let q: Vec<(f64, f64)> = (0..5).map(|n| coeff(n, 64)).collect();
    println!("trapezoid, 64 points: {}", join(&q.iter().map(|x| x.0).collect::<Vec<_>>(), " "));
    let err = q.iter().enumerate().map(|(n, &(r, i))| (r - phi(n as i64)).abs().max(i.abs())).fold(0.0, f64::max);
    println!("largest gap, real and imaginary parts, below 1e-12: {}", yn(err < 1e-12));
    println!("w at 0 and at pi: {:.6} and {:.6}", w(0.0), w(PI));
    println!("chart, w every 30 degrees: {}", join(&(0..13).map(|d| w(PI * (30 * d) as f64 / 180.0)).collect::<Vec<_>>(), ", "));
    let ev = jacobi(&toeplitz(&phi, 8));
    println!("Toeplitz [phi(j - k)], size 8, eigenvalues: {}", join(&ev, " "));
    let pv = pivots(&toeplitz(&phi, 8)); let det: f64 = pv.iter().product();
    println!("elimination pivots: {:.6} then {:.6} seven times; determinant {:.6}", pv[0], pv[1], det);
    let pe: f64 = ev.iter().product();
    println!("product of the eigenvalues {:.6}; (3/4)^7 = {:.6}", pe, 0.75f64.powi(7));
    let evf = jacobi(&toeplitz(&flat, 8));
    let mut sq = 0.0;
    for j in 0..8i64 { for k in 0..8i64 { sq += (-1f64).powi(j as i32) * (-1f64).powi(k as i32) * flat(k - j) } }
    println!("flat top, size 8: smallest eigenvalue {:.6}; 1 + 2 cos(8 pi/9) = {:.6}", evf[0], 1.0 + 2.0 * (8.0 * PI / 9.0).cos());
    println!("flat top: squared length of (1, -1, 1, ..., -1) = {:.6}; density 1 + 2 cos t at pi = {:.6}", sq, 1.0 + 2.0 * PI.cos());
    let s = 0.01; let gaps: Vec<f64> = (1..1001).map(|k| 2.0 * (k as f64 * s / 2.0).sin().abs()).collect();
    let mut kmax = 1; for k in 1..=1000 { if gaps[k - 1] > gaps[kmax - 1] { kmax = k } }
    println!("rotation by s = {}: |lambda(s)e_1 - e_1| = {:.6}; worst k up to 1000 is {}, gap {:.6}", s, gaps[0], kmax, gaps[kmax - 1]);
    let f: [(i64, i64); 3] = [(0, 1), (1, 1), (2, -1)];
    let mut ff = [0i64; 5];                                  // f* convolved with f, lags -2..2
    for &(a, x) in &f { for &(b, y) in &f { ff[(b - a + 2) as usize] += x * y } }
    let ffs: Vec<String> = (0..5).map(|i| format!("{}: {}", i as i64 - 2, ff[i])).collect();
    println!("f = d0 + d1 - d2: L1 size {}; f*f = {{{}}}, L1 size {}", f.iter().map(|p| p.1.abs()).sum::<i64>(), ffs.join(", "), ff.iter().map(|v| v.abs()).sum::<i64>());
    let fhat = |t: f64| C { re: f.iter().map(|&(n, v)| v as f64 * (n as f64 * t).cos()).sum(), im: f.iter().map(|&(n, v)| v as f64 * (n as f64 * t).sin()).sum() };
    let sup = (0..3600).map(|j| fhat(2.0 * PI * j as f64 / 3600.0).abs()).fold(0.0, f64::max);
    println!("largest |f^(t)| over 3600 angles {:.6}, squared {:.6}; at t = pi/2: {:.6}", sup, sup * sup, fhat(PI / 2.0).abs());
    let (g8, g32) = (gns_norm_sq(8), gns_norm_sq(32));
    let ffg = |m: i64| if m.abs() <= 2 { ff[(m + 2) as usize] as f64 } else { 0.0 };
    let (r8, r32) = (*jacobi(&toeplitz(&ffg, 8)).last().unwrap(), *jacobi(&toeplitz(&ffg, 32)).last().unwrap());
    println!("|pi(f)|^2 in the GNS space of phi, 8 and 32 vectors: {:.6}, {:.6}", g8, g32);
    println!("|pi(f)|^2 in the regular representation, 8 and 32: {:.6}, {:.6}; 3 + 2 cos(pi/17) = {:.6}", r8, r32, 3.0 + 2.0 * (PI / 17.0).cos());
    const N: usize = 12;
    let p12: Vec<f64> = (0..N).map(|n| (0.5f64.powi(n as i32) + 0.5f64.powi((N - n) as i32)) / (1.0 - 0.5f64.powi(N as i32))).collect();
    let c12 = jacobi(&(0..N).map(|j| (0..N).map(|k| p12[(k + N - j) % N]).collect()).collect());
    let mut d12: Vec<f64> = (0..N).map(|j| w(2.0 * PI * j as f64 / N as f64)).collect();
    d12.sort_by(|x, y| x.partial_cmp(y).unwrap());
    println!("Z/12: wrapped phi(0..3): {}", join(&p12[0..4], " "));
    let shown: Vec<f64> = (0..N).step_by(2).map(|i| c12[i]).chain([c12[N - 1]]).collect();
    println!("circulant eigenvalues, each twice but the ends: {}", join(&shown, " "));
    let gap12 = c12.iter().zip(&d12).map(|(x, y)| (x - y).abs()).fold(0.0, f64::max);
    println!("same as w at the 12 hour angles: {}", yn(gap12 < 1e-9));
    let f12: Vec<f64> = (0..N).map(|i| [1.0, 1.0, -1.0].get(i).copied().unwrap_or(0.0)).collect();
    let conv = |u: &Vec<f64>, v: &Vec<f64>| -> Vec<f64> { (0..N).map(|x| (0..N).map(|y| u[y] * v[(x + N - y) % N]).sum()).collect() };
    let read = |u: &Vec<f64>, j: usize| -> C {
        (0..N).fold(C { re: 0.0, im: 0.0 }, |acc, x| { let a = 2.0 * PI * (j * x) as f64 / N as f64; acc.add(C { re: u[x] * a.cos(), im: u[x] * a.sin() }) })
    };
    let hom = (0..N).map(|j| read(&conv(&f12, &p12), j).sub(read(&f12, j).mul(read(&p12, j))).abs()).fold(0.0, f64::max);
    println!("each of the 12 characters turns convolution into a product, gap below 1e-12: {}", yn(hom < 1e-12));
    let mut v: Vec<f64> = (0..N).map(|i| 1.0 + (i % 5) as f64).collect(); let mut nv = 0.0;
    for _ in 0..300 {
        let u = conv(&f12, &v);
        let u: Vec<f64> = (0..N).map(|x| (0..N).map(|y| f12[(y + N - x) % N] * u[y]).sum()).collect();
        nv = u.iter().map(|x| x * x).sum::<f64>().sqrt(); v = u.iter().map(|x| x / nv).collect();
    }
    let best = (0..N).map(|j| read(&f12, j).abs()).fold(0.0, f64::max);
    println!("convolution by f on Z/12: largest stretch {:.6}; largest |character reading| {:.6}", nv.sqrt(), best);
    let s3: Vec<[usize; 3]> = vec![[0, 1, 2], [0, 2, 1], [1, 0, 2], [1, 2, 0], [2, 0, 1], [2, 1, 0]];
    let mul = |a: [usize; 3], b: [usize; 3]| [a[b[0]], a[b[1]], a[b[2]]];
    let inv = |a: [usize; 3]| { let mut r = [0; 3]; for i in 0..3 { r[a[i]] = i } r };
    let mut comm: Vec<[usize; 3]> = vec![]; let mut classes: Vec<Vec<[usize; 3]>> = vec![];
    for &a in &s3 { for &b in &s3 { let c = mul(mul(a, b), mul(inv(a), inv(b))); if !comm.contains(&c) { comm.push(c) } } }
    for &a in &s3 {
        let mut cl: Vec<[usize; 3]> = s3.iter().map(|&g| mul(mul(g, a), inv(g))).collect(); cl.sort(); cl.dedup();
        if !classes.contains(&cl) { classes.push(cl) }
    }
    let commutes = s3.iter().all(|&a| s3.iter().all(|&b| mul(a, b) == mul(b, a)));
    println!("S3: {} members, commutators {}, so {} characters; {} classes; 1 + 1 + 2*2 = 6; commutative: {}", s3.len(), comm.len(), s3.len() / comm.len(), classes.len(), yn(commutes));
    assert!(err < 1e-12 && ev.iter().all(|&e| 1.0 / 3.0 < e && e < 3.0));        // Herglotz: phi is positive-definite
    assert!((det - 0.75f64.powi(7)).abs() < 1e-12 && (pe - det).abs() < 1e-12);  // elimination against eigenvalues
    assert!((evf[0] - (1.0 + 2.0 * (8.0 * PI / 9.0).cos())).abs() < 1e-9 && sq == -6.0); // the flat top fails
    assert!((sup * sup - 5.0).abs() < 1e-12 && r8 < g8 && g8 < 5.0 && r32 < g32 && g32 < 5.0 && 5.0 - g32 < 0.05);
    assert!(gap12 < 1e-9 && hom < 1e-12 && (nv - 5.0).abs() < 1e-9);
    assert!(classes.len() == 3 && comm.len() == 3 && kmax == 314);
    assert!(ff.iter().map(|v| v.abs()).sum::<i64>() == 5 && (r32 - 3.0 - 2.0 * (PI / 17.0).cos()).abs() < 1e-9); // regular road, closed form
    println!("ALL CHECKS PASS");
}

// The Kronecker quiver -- the check behind the card, in Rust with std only.
// A representation of a quiver with r arrows 1 -> 2 and dimension vector (m, n) over F_p is
// r matrices of size n by m; a pair (P, Q) of invertible matrices sends each M to Q M P.
// Same roads as the Python: classes against Kronecker's list, the Jordan bridge, Tits forms.
use std::collections::{HashMap, HashSet};
type Mat = Vec<u32>;
fn mul(x: &[u32], y: &[u32], a: usize, b: usize, c: usize, p: u32) -> Mat {
    let mut out = Vec::with_capacity(a * c);
    for i in 0..a { for j in 0..c { out.push((0..b).map(|k| x[i * b + k] * y[k * c + j]).sum::<u32>() % p); } }
    out
}
fn tuples(p: u32, l: usize) -> Vec<Mat> {
    let mut out: Vec<Mat> = vec![vec![]];
    for _ in 0..l { out = out.iter().flat_map(|t| (0..p).map(move |v| { let mut s = t.clone(); s.push(v); s })).collect(); }
    out
}
fn pw(b: u32, e: u32, p: u32) -> u32 { (0..e).fold(1, |acc, _| acc * b % p) }
fn rank(x: &[u32], r: usize, c: usize, p: u32) -> usize {
    let (mut rows, mut rk): (Vec<Vec<u32>>, usize) = ((0..r).map(|i| x[i * c..(i + 1) * c].to_vec()).collect(), 0);
    for j in 0..c {
        let piv = match (rk..r).find(|&i| rows[i][j] != 0) { Some(i) => i, None => continue };
        rows.swap(rk, piv);
        let inv = pw(rows[rk][j], p - 2, p);
        rows[rk] = rows[rk].iter().map(|v| v * inv % p).collect();
        for i in 0..r {
            let f = rows[i][j];
            if i != rk && f != 0 { rows[i] = (0..c).map(|t| (rows[i][t] + p * p - f * rows[rk][t] % p) % p).collect(); }
        }
        rk += 1;
    }
    rk
}
fn gl(n: usize, p: u32) -> Vec<Mat> { tuples(p, n * n).into_iter().filter(|x| rank(x, n, n, p) == n).collect() }
fn nilpotent(pm: &[u32], n: usize, p: u32) -> bool {
    let mut x: Mat = (0..n * n).map(|k| (k / n == k % n) as u32).collect();
    for _ in 0..n { x = mul(&x, pm, n, n, n, p); }
    x.iter().all(|&v| v == 0)
}
fn classify(r: usize, m: usize, n: usize, p: u32) -> Vec<Vec<Mat>> {
    let (l, gm, gn) = (n * m, gl(m, p), gl(n, p));
    let (mut seen, mut classes): (HashSet<Mat>, Vec<Vec<Mat>>) = (HashSet::new(), vec![]);
    for rep in tuples(p, r * l) {
        if seen.contains(&rep) { continue; }
        let ms: Vec<Mat> = (0..r).map(|i| rep[i * l..(i + 1) * l].to_vec()).collect();
        for pm in &gm { for q in &gn {
            seen.insert(ms.iter().flat_map(|mm| mul(&mul(q, mm, n, n, m, p), pm, n, m, m, p)).collect());
        } }
        classes.push(ms);
    }
    classes
}
fn indecomposable(ms: &[Mat], m: usize, n: usize, p: u32) -> bool {
    let (um, un): (HashSet<Mat>, HashSet<Mat>) = (gl(m, p).into_iter().collect(), gl(n, p).into_iter().collect());
    for pm in tuples(p, m * m) {
        let mp: Vec<Mat> = ms.iter().map(|mm| mul(mm, &pm, n, m, m, p)).collect();
        for q in tuples(p, n * n) {
            if ms.iter().zip(&mp).all(|(mm, x)| &mul(&q, mm, n, n, m, p) == x) {
                if !((um.contains(&pm) && un.contains(&q)) || (nilpotent(&pm, m, p) && nilpotent(&q, n, p))) { return false; }
            }
        }
    }
    true
}
fn kronecker_list(m: usize, n: usize, p: u32) -> usize {
    if m.abs_diff(n) == 1 { return 1; } else if m != n || n == 0 { return 0; }
    let quad = (0..p).flat_map(|c1| (0..p).map(move |c0| (c1, c0)))
        .filter(|&(c1, c0)| (0..p).all(|x| (x * x + c1 * x + c0) % p != 0)).count();
    p as usize + 1 + if n == 2 { quad } else { 0 }
}
fn tits(x: i64, y: i64, r: i64) -> i64 { x * x + y * y - r * x * y }
fn list(v: &[i64]) -> String { format!("[{}]", v.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(", ")) }
fn det(c: &[Vec<i64>]) -> i64 {
    let (mut a, n, mut sign, mut prev) = (c.to_vec(), c.len(), 1, 1);
    for k in 0..n - 1 {
        let piv = match (k..n).find(|&i| a[i][k] != 0) { Some(i) => i, None => return 0 };
        if piv != k { a.swap(k, piv); sign = -sign; }
        for i in k + 1..n { for j in k + 1..n { a[i][j] = (a[i][j] * a[k][k] - a[i][k] * a[k][j]) / prev; } }
        prev = a[k][k];
    }
    sign * a[n - 1][n - 1]
}
fn cartan(nv: usize, edges: &[(usize, usize)]) -> Vec<Vec<i64>> {
    let mut c: Vec<Vec<i64>> = (0..nv).map(|i| (0..nv).map(|j| 2 * (i == j) as i64).collect()).collect();
    for &(i, j) in edges { c[i][j] -= 1; c[j][i] -= 1; }
    c
}
fn arms(lengths: &[usize]) -> (usize, Vec<(usize, usize)>) {
    let (mut edges, mut v) = (vec![], 1);
    for &l in lengths {
        for k in 0..l { edges.push((if k == 0 { 0 } else { v + k - 1 }, v + k)); }
        v += l;
    }
    (v, edges)
}
fn main() {
    println!("Kronecker quiver: two arrows 1 -> 2; a representation is a pair (A, B) of n by m matrices");
    let f2: Vec<(usize, usize)> = (0..4).flat_map(|a| (0..4).map(move |b| (a, b))).filter(|&(a, b)| a + b > 0 && a + b <= 5).collect();
    let f3: Vec<(usize, usize)> = (0..3).flat_map(|a| (0..3).map(move |b| (a, b))).filter(|&(a, b)| a + b > 0).collect();
    for (p, dims) in [(2u32, f2), (3u32, f3)] {
        for (m, n) in dims {
            let cls = classify(2, m, n, p);
            let ind: Vec<&Vec<Mat>> = cls.iter().filter(|ms| indecomposable(ms, m, n, p)).collect();
            let (q, pred) = (tits(m as i64, n as i64, 2), kronecker_list(m, n, p));
            println!("F_{} ({}, {}): pairs {}, classes {}, indecomposable {}, Kronecker's list {}, q = {}",
                p, m, n, p.pow((2 * m * n) as u32), cls.len(), ind.len(), pred, q);
            assert!(ind.len() == pred && q == (m as i64 - n as i64).pow(2) && (ind.len() > 0) == (q == 0 || q == 1));   // q: the gap squared
            if (m, n) == (1, 1) && p == 3 { println!("F_3 (1, 1) points (a : b): {}",
                ind.iter().map(|ms| format!("({} : {})", ms[0][0], ms[1][0])).collect::<Vec<_>>().join(" ")); }
            if (m, n) == (2, 2) {
                let mut forms: Vec<Vec<u32>> = ind.iter().map(|ms| {
                    let (a, b, pp) = (&ms[0], &ms[1], p * p * 4);
                    let f = vec![(b[0] * b[3] + pp - b[1] * b[2]) % p,
                                 (a[1] * b[2] + b[1] * a[2] + 2 * pp - a[0] * b[3] - b[0] * a[3]) % p,
                                 (a[0] * a[3] + pp - a[1] * a[2]) % p];
                    let inv = pw(*f.iter().find(|&&v| v != 0).unwrap(), p - 2, p);
                    f.iter().map(|v| v * inv % p).collect()
                }).collect();
                forms.sort(); let fs: Vec<String> = forms.iter().map(|f| format!("({}, {}, {})", f[0], f[1], f[2])).collect();
                println!("F_{} (2, 2) det(tA - sB), coefficients of s^2, st, t^2: [{}]", p, fs.join(", "));
                let (with_b, mut seen, mut sim) = (cls.iter().filter(|ms| rank(&ms[1], 2, 2, p) == 2).count(), HashSet::<Mat>::new(), 0usize);
                let g2 = gl(2, p);
                let mut inverse: HashMap<Mat, Mat> = HashMap::new();
                for g in &g2 { for h in &g2 { if mul(g, h, 2, 2, 2, p) == vec![1, 0, 0, 1] { inverse.insert(g.clone(), h.clone()); } } }
                for x in tuples(p, 4) {
                    if !seen.contains(&x) { sim += 1; for g in &g2 { seen.insert(mul(&mul(g, &x, 2, 2, 2, p), &inverse[g], 2, 2, 2, p)); } }
                }
                println!("F_{} (2, 2) classes with B invertible {}, similarity classes of 2 by 2 matrices {}, p^2 + p = {}", p, with_b, sim, p * p + p);
                assert!(with_b == sim && sim == (p * p + p) as usize);
                if p == 2 { assert_eq!(forms, vec![vec![0, 0, 1], vec![1, 0, 0], vec![1, 0, 1], vec![1, 1, 1]]); }
            }
        }
    }
    println!("dimension (1, 1): indecomposables with 2 arrows against 3 arrows");
    for p in [2u32, 3, 5, 7] {
        let two = classify(2, 1, 1, p).iter().filter(|ms| indecomposable(ms, 1, 1, p)).count();
        let three = classify(3, 1, 1, p).iter().filter(|ms| indecomposable(ms, 1, 1, p)).count();
        println!("F_{}: two arrows {} (p + 1 = {}), three arrows {} (p^2 + p + 1 = {})", p, two, p + 1, three, p * p + p + 1);
        assert!(two == (p + 1) as usize && three == (p * p + p + 1) as usize);
    }
    let ext: Vec<(&str, (usize, Vec<(usize, usize)>), Vec<i64>, usize, i64)> = vec![
        ("A~1 (Kronecker)", (2, vec![(0, 1), (0, 1)]), vec![1, 1], 1, 2),
        ("A~3", (4, vec![(0, 1), (1, 2), (2, 3), (3, 0)]), vec![1, 1, 1, 1], 3, 4),
        ("D~4", arms(&[1, 1, 1, 1]), vec![2, 1, 1, 1, 1], 4, 4),
        ("E~6", arms(&[2, 2, 2]), vec![3, 2, 1, 2, 1, 2, 1], 2, 3),
        ("E~7", arms(&[3, 3, 1]), vec![4, 3, 2, 1, 3, 2, 1, 2], 3, 2),
        ("E~8", arms(&[5, 2, 1]), vec![6, 5, 4, 3, 2, 1, 4, 2, 3], 5, 1)];
    println!("extended Dynkin diagrams: null root d, C d, det C, and the Dynkin diagram left by one vertex");
    for (name, (nv, edges), d, cut, dynkin_det) in ext {
        let c = cartan(nv, &edges);
        let cd: Vec<i64> = (0..nv).map(|i| (0..nv).map(|j| c[i][j] * d[j]).sum()).collect();
        let dd: Vec<Vec<i64>> = (0..nv).filter(|&i| i != cut).map(|i| (0..nv).filter(|&j| j != cut).map(|j| c[i][j]).collect()).collect();
        let minors: Vec<i64> = (1..nv).map(|k| det(&dd[..k].iter().map(|row| row[..k].to_vec()).collect::<Vec<_>>())).collect();
        let zero = cd.iter().all(|&v| v == 0);
        println!("{}: d = {}, sum {}, C d = 0: {}, det C = {}, minors after cutting a 1: {}",
            name, list(&d), d.iter().sum::<i64>(), if zero { "True" } else { "False" }, det(&c), list(&minors));
        assert!(zero && det(&c) == 0 && minors.iter().all(|&v| v > 0) && minors[nv - 2] == dynkin_det);
    }
    let k3 = cartan(2, &[(0, 1), (0, 1), (0, 1)]);
    println!("three arrows: q(1, 1) = {}, det C = {}: indefinite, wild", tits(1, 1, 3), det(&k3));
    assert!(tits(1, 1, 3) == -1 && det(&k3) < 0);
    let (kv, mv, g1, g2) = (vec![2i64, -1, -1, 1], vec![1i64, 0, 0, 0], vec![1i64, 0, 1, 1], vec![1i64, 1, 0, 1]);   // vibration; g1 is g1^-1
    let pen: Vec<i64> = [(1i64, 1i64), (1, 0), (0, 1)].iter().map(|&(s, t)| (0..4).map(|k| t * kv[k] - s * mv[k]).collect::<Vec<i64>>())
        .map(|w| w[0] * w[3] - w[1] * w[2]).collect();   // det(tK - sM) at three points
    let m22 = |x: &[i64], y: &[i64]| -> Vec<i64> { (0..4).map(|k| x[k / 2 * 2] * y[k % 2] + x[k / 2 * 2 + 1] * y[k % 2 + 2]).collect() };   // exact
    let bc: Vec<Vec<i64>> = [&kv, &mv].iter().map(|x| m22(&m22(&g2, x), &g1)).collect();
    println!("vibration K = {}, M = {}, row by row: det(tK - sM) at (1 : 1), (1 : 0), (0 : 1) = {}", list(&kv), list(&mv), list(&pen));
    println!("vibration g2 K g1^-1, g2 M g1^-1 = [{}, {}]", list(&bc[0]), list(&bc[1]));
    assert!(pen == vec![0, 0, 1] && bc == vec![vec![1, 0, 0, 1], vec![1, 0, 0, 0]]);
    println!("ALL CHECKS PASS");
}

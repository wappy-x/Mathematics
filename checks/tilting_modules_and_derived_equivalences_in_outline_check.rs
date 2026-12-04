// Tilting in outline -- the same check as the Python, in Rust.  No crates.  Field Q.
// A representation of a quiver is a dimension per vertex and a matrix per arrow.  Hom and
// Ext^1 come from one linear map (Ringel's exact sequence), its rank found by exact integer
// row reduction in i128 with checked_mul and checked_sub, so an overflow stops the run.
use std::collections::HashMap;
type Mat = Vec<Vec<i64>>;
type Rep = (Vec<usize>, Vec<Mat>);
type Ar = Vec<(usize, usize)>;
fn gcd(mut a: i128, mut b: i128) -> i128 {
    while b != 0 { (a, b) = (b, a % b) }
    a.abs()
}
fn rank(input: &[Vec<i64>]) -> usize {          // exact rank over Q, integer arithmetic only
    let mut rows: Vec<Vec<i128>> = input.iter().filter(|x| x.iter().any(|&v| v != 0))
        .map(|x| x.iter().map(|&v| v as i128).collect()).collect();
    let mut r = 0;
    let ncols = if rows.is_empty() { 0 } else { rows[0].len() };
    for c in 0..ncols {
        let piv = match (r..rows.len()).find(|&i| rows[i][c] != 0) { Some(p) => p, None => continue };
        rows.swap(r, piv);
        for i in 0..rows.len() {
            if i != r && rows[i][c] != 0 {
                let (a, b) = (rows[r][c], rows[i][c]);
                let new: Vec<i128> = rows[i].iter().zip(&rows[r])
                    .map(|(&x, &y)| a.checked_mul(x).unwrap().checked_sub(b.checked_mul(y).unwrap()).unwrap()).collect();
                let g = new.iter().fold(0, |g, &x| gcd(g, x));
                rows[i] = if g != 0 { new.iter().map(|&x| x / g).collect() } else { new };
            }
        }
        r += 1;
    }
    r
}
fn rep(arrows: &Ar, d: &[usize]) -> Rep {      // 0/1 dimension vector, identity on each arrow
    let m = arrows.iter().map(|&(i, j)| (0..d[j]).map(|_| vec![if d[i] > 0 && d[j] > 0 { 1 } else { 0 }; d[i]]).collect()).collect();
    (d.to_vec(), m)
}
fn hom_ext(arrows: &Ar, m: &Rep, n: &Rep) -> (usize, usize) {
    let ((d, ma), (e, na)) = (m, n);
    let mut var = HashMap::new();
    for i in 0..d.len() { for r in 0..e[i] { for c in 0..d[i] { let k = var.len(); var.insert((i, r, c), k); } } }
    let mut eqs: Vec<Vec<i64>> = Vec::new();
    for (a, &(i, j)) in arrows.iter().enumerate() {
        for r in 0..e[j] {
            for c in 0..d[i] {
                let mut row = vec![0i64; var.len()];
                for k in 0..d[j] { row[var[&(j, r, k)]] += ma[a][k][c]; }
                for k in 0..e[i] { row[var[&(i, k, c)]] -= na[a][r][k]; }
                eqs.push(row);
            }
        }
    }
    let rk = rank(&eqs);
    (var.len() - rk, eqs.len() - rk)
}
fn v(s: &str) -> Vec<usize> { s.chars().map(|c| c.to_digit(10).unwrap() as usize).collect() }
fn st<T: std::fmt::Display>(x: &[T]) -> String { x.iter().map(|a| a.to_string()).collect() }
fn tup(x: &[i64]) -> String { format!("({})", x.iter().map(|a| a.to_string()).collect::<Vec<_>>().join(", ")) }
fn lst<T: std::fmt::Display>(x: &[T]) -> String { format!("[{}]", x.iter().map(|a| a.to_string()).collect::<Vec<_>>().join(", ")) }
fn lst2(x: &[Vec<usize>]) -> String { format!("[{}]", x.iter().map(|r| lst(r)).collect::<Vec<_>>().join(", ")) }
fn euler(arrows: &Ar, x: &[i64], y: &[i64]) -> i64 {
    x.iter().zip(y).map(|(a, b)| a * b).sum::<i64>() - arrows.iter().map(|&(i, j)| x[i] * y[j]).sum::<i64>()
}
fn matmul(a: &Mat, b: &Mat) -> Mat {
    (0..a.len()).map(|i| (0..b[0].len()).map(|j| (0..b.len()).map(|k| a[i][k] * b[k][j]).sum()).collect()).collect()
}
fn ident(n: usize) -> Mat { (0..n).map(|i| (0..n).map(|j| (i == j) as i64).collect()).collect() }
fn coxeter_poly(n: usize, arrows: &Ar) -> (Vec<i64>, i64) {  // char poly of -C E^T; checks E C = I
    let cnt = |i: usize, j: usize| arrows.iter().filter(|&&a| a == (i, j)).count() as i64;
    let e: Mat = (0..n).map(|i| (0..n).map(|j| (i == j) as i64 - cnt(i, j)).collect()).collect();
    let adj: Mat = (0..n).map(|i| (0..n).map(|j| cnt(i, j)).collect()).collect();
    let (mut c, mut p) = (ident(n), ident(n));
    for _ in 0..n {
        p = matmul(&p, &adj);
        c = (0..n).map(|i| (0..n).map(|j| c[i][j] + p[i][j]).collect()).collect();
    }
    assert!(matmul(&e, &c) == ident(n));
    let et: Mat = (0..n).map(|i| (0..n).map(|j| e[j][i]).collect()).collect();
    let a: Mat = matmul(&c, &et).iter().map(|r| r.iter().map(|x| -x).collect()).collect();
    let (mut co, mut mk) = (vec![1i64], vec![vec![0i64; n]; n]);
    for k in 1..=n {                             // Faddeev-LeVerrier, exact in integers
        let last = *co.last().unwrap();
        mk = matmul(&a, &mk).iter().enumerate().map(|(i, r)| r.iter().enumerate().map(|(j, x)| x + if i == j { last } else { 0 }).collect()).collect();
        let am = matmul(&a, &mk);
        co.push(-(0..n).map(|i| am[i][i]).sum::<i64>() / k as i64);
    }
    (co, c.iter().flatten().sum())
}
fn box_vectors(n: usize) -> Vec<Vec<i64>> {
    let mut out = vec![vec![]];
    for _ in 0..n { out = out.iter().flat_map(|w: &Vec<i64>| (-2..3).map(move |k| { let mut u = w.clone(); u.push(k); u })).collect(); }
    out
}
fn study(name: &str, arrows: &Ar, b: &Ar, t: &[&str], inds: &[&str], refl: &dyn Fn(&[i64]) -> Vec<i64>) -> (Vec<Vec<usize>>, Vec<String>) {
    let n = t[0].len();
    let r: Vec<Rep> = t.iter().map(|x| rep(arrows, &v(x))).collect();
    let homt: Vec<Vec<usize>> = r.iter().map(|a| r.iter().map(|bb| hom_ext(arrows, a, bb).0).collect()).collect();
    let selfext: usize = r.iter().map(|a| r.iter().map(|bb| hom_ext(arrows, a, bb).1).sum::<usize>()).sum();
    println!("{}: T = {}; summands {} = vertices {}; Ext^1(T, T) total {}", name, t.join(" + "), t.len(), n, selfext);
    println!("  Hom(T_a, T_b): {}; dim End(T) = {}", lst2(&homt), homt.iter().flatten().sum::<usize>());
    let (mut images, mut torsion): (Vec<Vec<usize>>, Vec<String>) = (vec![], vec![]);
    for m in inds {
        let mm = rep(arrows, &v(m));
        let h: Vec<usize> = r.iter().map(|x| hom_ext(arrows, x, &mm).0).collect();
        let x: Vec<usize> = r.iter().map(|y| hom_ext(arrows, y, &mm).1).collect();
        let kind = if x.iter().all(|&a| a == 0) { "torsion" } else if h.iter().all(|&a| a == 0) { "torsion-free" } else { "neither" };
        let phi: Vec<i64> = h.iter().zip(&x).map(|(&a, &bb)| a as i64 - bb as i64).collect();
        let dm: Vec<i64> = v(m).iter().map(|&a| a as i64).collect();
        assert!(phi == refl(&dm) && kind != "neither");   // Hom - Ext against the reflection formula
        images.push(if kind == "torsion" { h.clone() } else { x.clone() });
        if kind == "torsion" { torsion.push(m.to_string()) }
        println!("  M = {}: Hom(T, M) = {}, Ext^1(T, M) = {}, {}; reflection gives {}", m, st(&h), st(&x), kind, tup(&phi));
    }
    let mut bricks: Vec<(usize, usize)> = images.iter().map(|w| hom_ext(b, &rep(b, w), &rep(b, w))).collect();
    bricks.sort(); bricks.dedup();
    let bx = box_vectors(n);
    let iso = bx.iter().all(|x| bx.iter().all(|y| euler(b, &refl(x), &refl(y)) == euler(arrows, x, y)));
    let mut names: Vec<String> = images.iter().map(|w| format!("'{}'", st(w))).collect();
    names.sort();
    let bs: Vec<String> = bricks.iter().map(|(p, q)| format!("({}, {})", p, q)).collect();
    println!("  B-modules made: {}; End over B of each: {}", lst(&names), lst(&bs));
    println!("  Euler form kept, <s x, s y>_B = <x, y>_A, on all {} pairs in [-2, 2]^{}: {}", bx.len() * bx.len(), n, if iso { "True" } else { "False" });
    let mut uniq = images.clone(); uniq.sort(); uniq.dedup();
    assert!(uniq.len() == inds.len() && bricks == vec![(1, 0)] && iso && selfext == 0);
    (homt, torsion)
}
fn main() {
    let (a2, b2): (Ar, Ar) = (vec![(0, 1)], vec![(1, 0)]);
    let (a3, b3): (Ar, Ar) = (vec![(0, 1), (1, 2)], vec![(0, 1), (2, 1)]);
    let s2 = |d: &[i64]| vec![d[0], d[0] - d[1]];
    let s3 = |d: &[i64]| vec![d[0], d[1], d[1] - d[2]];
    let roots3 = ["100", "010", "001", "110", "011", "111"];
    let (h2, tor2) = study("A_2, 1 -> 2", &a2, &b2, &["11", "10"], &["10", "01", "11"], &s2);
    let xy = hom_ext(&b2, &rep(&b2, &[0, 1]), &rep(&b2, &[1, 0])).0 + hom_ext(&b2, &rep(&b2, &[0, 1]), &rep(&b2, &[1, 1])).0;
    println!("  over B: Hom(01, 10) + Hom(01, 11) = {}: torsion 01 maps to nothing torsion-free", xy);
    let (h3, tor3) = study("A_3, 1 -> 2 -> 3", &a3, &b3, &["111", "011", "010"], &roots3, &s3);
    let tilt: Vec<Rep> = ["001", "111", "100"].iter().map(|x| rep(&a3, &v(x))).collect();
    let ht: Vec<Vec<usize>> = tilt.iter().map(|a| tilt.iter().map(|b| hom_ext(&a3, a, b).0).collect()).collect();
    let et: usize = tilt.iter().map(|a| tilt.iter().map(|b| hom_ext(&a3, a, b).1).sum::<usize>()).sum();
    println!("tilted: T = 001 + 111 + 100 over A_3; Ext^1(T, T) total {}; Hom(T_a, T_b): {}; dim End = {}", et, lst2(&ht), ht.iter().flatten().sum::<usize>());
    let cox: Vec<(&str, usize, Ar)> = vec![("A_2: 1 -> 2", 2, a2.clone()), ("A_2: 2 -> 1", 2, b2.clone()), ("k x k", 2, vec![]),
        ("A_3: 1 -> 2 -> 3", 3, a3.clone()), ("A_3: 1 -> 2 <- 3", 3, b3.clone()), ("A_3: 1 <- 2 -> 3", 3, vec![(1, 0), (1, 2)])];
    for (nm, n, ar) in &cox {
        let (c, paths) = coxeter_poly(*n, ar);
        println!("Coxeter polynomial of {}: coefficients {}; dim of path algebra {}", nm, lst(&c), paths);
    }
    let p1 = hom_ext(&a2, &rep(&a2, &[1, 0]), &rep(&a2, &[0, 1]));
    let p2 = hom_ext(&a3, &rep(&a3, &[1, 1, 0]), &rep(&a3, &[0, 0, 1]));
    let s2h: Vec<(usize, usize)> = ["11", "10"].iter().map(|t| hom_ext(&a2, &rep(&a2, &v(t)), &rep(&a2, &[0, 1]))).collect();
    println!("mistake 1, T = S1 + S2: Ext^1(S1, S2) = {}, so T is not tilting", p1.1);
    println!("mistake 2, APR at the non-simple P2 = 011: T = 111 + 001 + 110 has Ext^1(110, 001) = {}", p2.1);
    println!("mistake 3, T = P1 alone: summands 1 against 2 vertices; End(T) = Q, dim {}", h2[0][0]);
    let hs: Vec<usize> = s2h.iter().map(|p| p.0).collect();
    let xs: Vec<usize> = s2h.iter().map(|p| p.1).collect();
    println!("mistake 4, Hom(T, -) alone: Hom(T, 01) = {}; Ext^1(T, 01) = {}", st(&hs), st(&xs));
    assert!(h2 == vec![vec![1, 1], vec![0, 1]] && tor2 == vec!["10", "11"] && xy == 0);
    assert!(h3 == vec![vec![1, 0, 0], vec![1, 1, 1], vec![0, 0, 1]] && tor3 == vec!["100", "010", "110", "011", "111"]);
    assert!(et == 0 && ht == vec![vec![1, 1, 0], vec![0, 1, 1], vec![0, 0, 1]] && p1 == (0, 1) && p2 == (0, 1));
    let (ca, cb, ck) = (coxeter_poly(2, &a2).0, coxeter_poly(2, &b2).0, coxeter_poly(2, &vec![]).0);
    assert!(ca == cb && cb != ck);
    let c3: Vec<Vec<i64>> = cox[3..6].iter().map(|(_, n, ar)| coxeter_poly(*n, ar).0).collect();
    assert!(c3.iter().all(|c| *c == c3[0]));
    assert!(ca == vec![1; 3] && c3[0] == vec![1; 4]);    // A_n: (x^(n+1) - 1)/(x - 1)
    println!("ALL CHECKS PASS");
}

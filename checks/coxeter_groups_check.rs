// Coxeter groups -- the same check as the Python, in Rust.  No crates.  M[i][j] is the m
// with (s_i s_j)^m = 1, and 0 stands for infinity.  The Tits representation turns M into
// reflection matrices; lengths, walls, orders and finiteness are each reached two ways.
use std::collections::{HashMap, HashSet};
type Mat = Vec<Vec<f64>>;
type El = (Mat, Mat, usize); // matrix, inverse, length
const N: usize = 4; // S_N, the Coxeter group A_(N-1)
const W0: [usize; 4] = [3, 1, 4, 2]; // the permutation 3142, one-line form
const TRIANGLES: [(i64, i64, i64); 9] = [(2, 3, 3), (2, 3, 4), (2, 3, 5), (3, 3, 3), (2, 4, 4), (2, 3, 6), (2, 3, 7), (2, 3, 0), (0, 3, 3)];
const CAP: usize = 3000; // a closure still growing here is called infinite
fn bmat(m: &[Vec<i64>]) -> Mat { // the cosine matrix: 1 on the diagonal, -cos(pi/m) off it
    (0..m.len()).map(|i| (0..m.len()).map(|j| if i == j { 1.0 } else if m[i][j] == 0 { -1.0 }
        else { -(std::f64::consts::PI / m[i][j] as f64).cos() }).collect()).collect()
}
fn det(a: &Mat) -> f64 { // Gaussian elimination with row swaps
    let (mut a, mut d, n) = (a.clone(), 1.0, a.len());
    for k in 0..n {
        let mut p = k; for r in k..n { if a[r][k].abs() > a[p][k].abs() { p = r; } }
        if a[p][k].abs() < 1e-12 { return 0.0; }
        if p != k { a.swap(k, p); d = -d; } d *= a[k][k];
        for r in k + 1..n { let f = a[r][k] / a[k][k]; for c in k..n { a[r][c] -= f * a[k][c]; } }
    }
    d
}
fn posdef(b: &Mat) -> bool { (1..=b.len()).all(|k| det(&b[..k].iter().map(|r| r[..k].to_vec()).collect()) > 1e-9) }
fn mul(a: &Mat, c: &Mat) -> Mat { (0..a.len()).map(|i| (0..c[0].len()).map(|j| (0..c.len()).map(|k| a[i][k] * c[k][j]).sum()).collect()).collect() }
fn key(a: &Mat) -> Vec<i64> { a.iter().flatten().map(|x| (x * 1e6).round() as i64).collect() }
fn eye(n: usize) -> Mat { (0..n).map(|i| (0..n).map(|j| if i == j { 1.0 } else { 0.0 }).collect()).collect() }
fn f6(x: f64) -> String { format!("{:.6}", x + 0.0) }
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn word(w: &[usize]) -> String { if w.is_empty() { "e".into() } else { w.iter().map(|i| format!("s{}", i)).collect::<Vec<_>>().join(" ") } }
fn gens(m: &[Vec<i64>]) -> Vec<Mat> { // sigma_i(v) = v - 2 B(e_i, v) e_i, as a matrix
    let (b, n) = (bmat(m), m.len()); (0..n).map(|i| { let mut g = eye(n); for j in 0..n { g[i][j] -= 2.0 * b[i][j]; } g }).collect() }
fn power(g: &Mat, k: usize) -> Mat { if k == 1 { g.clone() } else { mul(&power(g, k - 1), g) } }
fn order(g: &Mat) -> usize { (1..99).find(|&k| key(&power(g, k)) == key(&eye(g.len()))).unwrap() }
fn closure(m: &[Vec<i64>], cap: usize) -> (Vec<El>, bool) { // breadth first
    let (s, id) = (gens(m), eye(m.len()));
    let (mut els, mut seen, mut level) = (vec![(id.clone(), id.clone(), 0)], HashMap::from([(key(&id), 0)]), vec![0usize]);
    while !level.is_empty() && els.len() < cap {
        let nxt: Vec<El> = level.iter().flat_map(|&g| s.iter().map(|t| (mul(&els[g].0, t), mul(t, &els[g].1), els[g].2 + 1)).collect::<Vec<_>>()).collect();
        level.clear();
        for e in nxt { if !seen.contains_key(&key(&e.0)) { seen.insert(key(&e.0), els.len()); level.push(els.len()); els.push(e); } }
    }
    (els, level.is_empty()) // the elements, and whether the closure finished
}
fn walls(els: &[(&Mat, &Mat)]) -> (usize, Vec<usize>) { // positive roots, and mirrors between C and wC:
    let n = els[0].0.len(); // a mirror separates them when w^-1 sends its root negative
    let roots: HashMap<Vec<i64>, Vec<f64>> = els.iter().flat_map(|(g, _)| (0..n).map(|j| (0..n).map(|i| g[i][j]).collect::<Vec<f64>>()))
        .map(|r| (r.iter().map(|x| (x * 1e6).round() as i64).collect(), r)).collect();
    let pos: Vec<&Vec<f64>> = roots.values().filter(|r| r.iter().cloned().fold(f64::MAX, f64::min) > -1e-9).collect();
    (pos.len(), els.iter().map(|(_, gi)| pos.iter().filter(|a| (0..n).map(|i| (0..n).map(|j| gi[i][j] * a[j]).sum::<f64>()).sum::<f64>() < 0.0).count()).collect())
}
fn tri(p: i64, q: i64, r: i64) -> Vec<Vec<i64>> { vec![vec![1, q, p], vec![q, 1, r], vec![p, r, 1]] }
fn show(m: i64) -> String { if m == 0 { "inf".to_string() } else { m.to_string() } }
fn main() {
    // Part 1: S_4 as the Coxeter group A_3, three roads to every length.
    let a: Vec<Vec<i64>> = (0..N - 1).map(|i| (0..N - 1).map(|j| if i == j { 1 } else if i.abs_diff(j) == 1 { 3 } else { 2 }).collect()).collect();
    let s = gens(&a);
    let mut perms: Vec<(Vec<usize>, Mat, Mat, Vec<usize>)> = vec![((1..=N).collect(), eye(N - 1), eye(N - 1), vec![])];
    let (mut index, mut at): (HashMap<Vec<usize>, usize>, usize) = (HashMap::from([((1..=N).collect(), 0)]), 0);
    while at < perms.len() { // s_i on the right swaps places i and i + 1
        for i in 0..N - 1 {
            let mut q = perms[at].0.clone(); q.swap(i, i + 1);
            if index.contains_key(&q) { continue; }
            let mut wd = perms[at].3.clone(); wd.push(i + 1);
            index.insert(q.clone(), perms.len()); perms.push((q, mul(&perms[at].1, &s[i]), mul(&s[i], &perms[at].2), wd));
        }
        at += 1;
    }
    let inv = |p: &Vec<usize>| -> Vec<(usize, usize)> { (0..N).flat_map(|i| (i + 1..N).map(move |j| (i, j))).filter(|&(i, j)| p[i] > p[j]).map(|(i, j)| (p[i], p[j])).collect() };
    let (npos, wall) = walls(&perms.iter().map(|p| (&p.1, &p.2)).collect::<Vec<_>>());
    let (top, longest, w0): (usize, Vec<usize>, Vec<usize>) = (N * (N - 1) / 2, (1..=N).rev().collect(), W0.to_vec());
    let by_len: Vec<usize> = (0..=top).map(|l| perms.iter().filter(|p| p.3.len() == l).count()).collect();
    let by_inv: Vec<usize> = (0..=top).map(|l| perms.iter().filter(|p| inv(&p.0).len() == l).count()).collect();
    let mut poly = vec![1usize]; // (1 + t)(1 + t + t^2)...: multiply the coefficient lists
    for k in 2..=N { poly = (0..poly.len() + k - 1).map(|d| (d.saturating_sub(k - 1)..=d.min(poly.len() - 1)).map(|j| poly[j]).sum()).collect(); }
    let (mut cyc, mut seen) = (0, HashSet::new()); // cycles of the longest element, for "any two places"
    for i0 in 1..=N { let mut i = i0; if !seen.contains(&i) { cyc += 1; } while seen.insert(i) { i = longest[i - 1]; } }
    let digits = |p: &[usize]| -> String { p.iter().map(|d| d.to_string()).collect() };
    let b2: Vec<Vec<i64>> = bmat(&a).iter().map(|r| r.iter().map(|x| (2.0 * x).round() as i64).collect()).collect();
    println!("diagram A{}: m = 3 for neighbours, m = 2 otherwise; 2B = {:?}", N - 1, b2);
    let ords: Vec<String> = (0..N - 1).flat_map(|i| (i + 1..N - 1).map(move |j| (i, j))).map(|(i, j)| format!("s{}s{} {}", i + 1, j + 1, order(&mul(&s[i], &s[j])))).collect();
    println!("order of s_i s_j in the matrices: {}", ords.join(", "));
    let distinct: HashSet<Vec<i64>> = perms.iter().map(|p| key(&p.1)).collect();
    println!("S{}: {} permutations, {} distinct matrices, {} mirrors", N, perms.len(), distinct.len(), npos);
    let (w, p0) = (digits(&w0), index[&w0]);
    println!("{}: inversions {:?}: {}", w, inv(&w0), inv(&w0).len());
    println!("{}: shortest word {}, length {}; walls crossed {}", w, word(&perms[p0].3), perms[p0].3.len(), wall[p0]);
    let same = perms.iter().enumerate().all(|(k, p)| p.3.len() == inv(&p.0).len() && p.3.len() == wall[k]);
    println!("length = inversions = walls for all {}: {}", perms.len(), yn(same));
    println!("elements by length, breadth first: {:?}", by_len);
    println!("elements by inversions:            {:?}", by_inv);
    println!("coefficients of the product:       {:?}", poly);
    println!("longest {}: length {}; swaps of any two places {}", digits(&longest), perms[index[&longest]].3.len(), N - cyc);
    // Part 2: the figure, A2 drawn in the plane: six chambers, three mirrors.
    let h = 3f64.sqrt() / 2.0;
    let (al, x0) = ([(1.0, 0.0), (-0.5, h)], (0.5, h)); // simple roots; centre of the chamber C, on the unit circle
    let proots = [al[0], al[1], (0.5, h)];
    let (mut pts, mut at): (Vec<((f64, f64), Vec<usize>)>, usize) = (vec![(x0, vec![])], 0);
    while at < pts.len() { // reflect each centre in both simple mirrors
        let (x, wd) = pts[at].clone();
        for (i, a) in al.iter().enumerate() {
            let d = 2.0 * (x.0 * a.0 + x.1 * a.1); let y = (x.0 - d * a.0, x.1 - d * a.1);
            if pts.iter().all(|(z, _)| (y.0 - z.0).abs() + (y.1 - z.1).abs() > 1e-9) { let mut nw = vec![i + 1]; nw.extend(&wd); pts.push((y, nw)); }
        }
        at += 1;
    }
    let fig: Vec<(usize, usize)> = pts.iter().map(|(y, wd)| (wd.len(), proots.iter().filter(|a| (y.0 * a.0 + y.1 * a.1) * (x0.0 * a.0 + x0.1 * a.1) < 0.0).count())).collect();
    for ((y, wd), (l, k)) in pts.iter().zip(&fig) { println!("figure, chamber {:8} centre ({}, {}): length {}, walls {}", word(wd), f6(y.0), f6(y.1), l, k); }
    // Part 3: two mirrors.  I2(m) is finite with 2m elements; m = inf is not.
    let dih: Vec<(i64, f64, (Vec<El>, bool))> = [3, 4, 5, 6, 8].iter().map(|&m| (m, det(&bmat(&[vec![1, m], vec![m, 1]])), closure(&[vec![1, m], vec![m, 1]], CAP))).collect();
    let ds: Vec<String> = dih.iter().map(|(m, d, c)| format!("m = {}: {}, {}", m, f6(*d), c.0.len())).collect();
    println!("I2(m), det B and elements: {}", ds.join("; "));
    let ainf = vec![vec![1, 0], vec![0, 1]]; let at2 = gens(&ainf);
    let r5: Vec<Vec<i64>> = power(&mul(&at2[0], &at2[1]), 5).iter().map(|r| r.iter().map(|x| x.round() as i64).collect()).collect();
    let (inf_el, inf_done) = closure(&ainf, CAP);
    println!("A~1 (m = inf): det B {}; (s1 s2)^5 = {:?}; length <= 10: {} elements, finished: {}", f6(det(&bmat(&ainf))), r5,
        inf_el.iter().filter(|e| e.2 <= 10).count(), yn(inf_done));
    // Part 4: three mirrors.  Finite exactly when the triangle's angles sum past pi.
    let mut rows = vec![];
    for &(p, q, r) in TRIANGLES.iter() {
        let (b, ex) = (bmat(&tri(p, q, r)), (([p, q, r].iter().fold(0.0, |s, &m| s + if m == 0 { 0.0 } else { 1.0 / m as f64 }) - 1.0) * 1e12).round() / 1e12);
        let (els3, done) = closure(&tri(p, q, r), CAP);
        let head = format!("({}, {}, {}): det B {}, 1/p + 1/q + 1/r - 1 = {}, ", show(p), show(q), show(r), f6(det(&b)), f6(ex));
        let mut ok = true;
        if done {
            let (np3, wl3) = walls(&els3.iter().map(|e| (&e.0, &e.1)).collect::<Vec<_>>());
            let mx = *wl3.iter().max().unwrap();
            ok = els3.iter().zip(&wl3).all(|(e, &k)| e.2 == k) && mx == np3;
            println!("{}finite: {} elements, 4 / excess {}, longest {} = {} mirrors, length = walls: {}", head, els3.len(), f6(4.0 / ex), mx, np3, yn(ok));
        } else if ex.abs() < 1e-12 { println!("{}flat, still growing at {}", head, CAP); }
        else { println!("{}hyperbolic, area {}, still growing at {}", head, f6(-std::f64::consts::PI * ex), CAP); }
        rows.push((posdef(&b), ex > 1e-12, done, els3.len(), ex, ok));
    }
    // Part 5: every connected positive-definite diagram of rank 3 and 4, labels 2 to 7.
    let deg: [(&str, Vec<usize>); 8] = [("A3", vec![2, 3, 4]), ("B3", vec![2, 4, 6]), ("H3", vec![2, 6, 10]), ("A4", vec![2, 3, 4, 5]),
        ("D4", vec![2, 4, 4, 6]), ("B4", vec![2, 4, 6, 8]), ("F4", vec![2, 6, 8, 12]), ("H4", vec![2, 12, 20, 30])];
    let mut found = vec![];
    for n in [3usize, 4] {
        let pairs: Vec<(usize, usize)> = (0..n).flat_map(|i| (i + 1..n).map(move |j| (i, j))).collect();
        let mut kinds: HashMap<Vec<Vec<i64>>, Vec<Vec<i64>>> = HashMap::new();
        for code in 0..6usize.pow(pairs.len() as u32) {
            let mut m = vec![vec![1i64; n]; n];
            for (t, &(i, j)) in pairs.iter().enumerate() { let v = (code / 6usize.pow(t as u32) % 6) as i64 + 2; m[i][j] = v; m[j][i] = v; }
            let (mut comp, mr) = (HashSet::from([0usize]), &m);
            for _ in 0..n { let add: Vec<usize> = comp.iter().flat_map(|&i| (0..n).filter(move |&j| mr[i][j] > 2)).collect(); comp.extend(add); }
            if comp.len() == n && posdef(&bmat(&m)) { // a renumbered diagram has the same shape key
                let mut shape: Vec<Vec<i64>> = (0..n).map(|i| { let mut v: Vec<i64> = m[i].iter().cloned().filter(|&x| x > 2).collect(); v.sort(); v }).collect();
                shape.sort(); kinds.insert(shape, m);
            }
        }
        let mut orders: Vec<usize> = kinds.values().map(|m| closure(m, 20000).0.len()).collect();
        let mut names: Vec<(usize, &str)> = deg.iter().filter(|(_, d)| d.len() == n).map(|(k, d)| (d.iter().product(), *k)).collect();
        orders.sort(); names.sort();
        let nm: Vec<String> = names.iter().map(|(o, k)| format!("{} {}", k, o)).collect();
        println!("rank {}: {} diagrams; orders by closure {:?}; product of degrees {}", n, kinds.len(), orders, nm.join(", "));
        found.push((orders, names.iter().map(|x| x.0).collect::<Vec<usize>>()));
    }
    assert!(by_len == by_inv && by_inv == poly && perms.len() == (1..=N).product::<usize>()); // three counts of S_N
    assert!(same && npos == top && top == perms[index[&longest]].3.len()); // length = walls
    assert!(dih.iter().all(|(m, _, c)| c.0.len() == 2 * *m as usize && c.1) && !inf_done);
    assert!(r5 == vec![vec![11, -10], vec![10, -9]]); // closed form [[2c+1, -2c], [2c, 1-2c]]
    assert!(rows.iter().all(|&(pd, sph, dn, _, _, _)| pd == sph && sph == dn)); // positive definite <=> finite
    assert!(rows.iter().filter(|r| r.2).all(|&(_, _, _, n3, ex, ok)| n3 as f64 == (4.0 / ex).round() && ok));
    assert!(found.iter().all(|(f, d)| f == d));
    let mut ls: Vec<usize> = fig.iter().map(|x| x.0).collect(); ls.sort();
    assert!(fig.iter().all(|&(l, k)| l == k) && ls == vec![0, 1, 1, 2, 2, 3]);
    println!("ALL CHECKS PASS");
}

// Lie algebra cohomology: the Chevalley-Eilenberg complex in degrees 0 to 3, derivations
// counted directly, a central extension built and tested, and Weyl's complement found by the Casimir.
type Br = Vec<Vec<Vec<i64>>>; // br[i][j] = coordinates of [x_i, x_j]
type Mat = Vec<Vec<i64>>;
fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn rank(rows: &Mat, p: i64) -> usize { // exact rank: over the rationals (p = 0) or the integers mod p
    let mut m: Mat = rows.iter().map(|r| r.iter().map(|&x| if p > 0 { x.rem_euclid(p) } else { x }).collect()).collect();
    let (mut rk, nc) = (0, if m.is_empty() { 0 } else { m[0].len() });
    for c in 0..nc {
        let piv = match (rk..m.len()).find(|&i| m[i][c] != 0) { Some(i) => i, None => continue };
        m.swap(rk, piv); let a = m[rk][c];
        for i in rk + 1..m.len() {
            let b = m[i][c];
            if b != 0 {
                let row: Vec<i64> = m[i].iter().zip(&m[rk]).map(|(x, y)| a * x - b * y).collect();
                let g = row.iter().fold(0, |g, &x| gcd(g, x)).max(1);
                m[i] = row.iter().map(|&x| if p > 0 { x.rem_euclid(p) } else { x / g }).collect();
            }
        }
        rk += 1;
    }
    rk
}
fn combos(n: usize, k: usize) -> Vec<Vec<usize>> {
    if k == 0 { return vec![vec![]]; }
    let mut out = vec![];
    for last in k - 1..n { for mut c in combos(last, k - 1) { c.push(last); out.push(c); } }
    out.sort();
    out
}
fn sign(s: &[usize], idx: &[usize]) -> i64 { // the basic alternating cochain on s, at the arguments idx
    let mut srt = idx.to_vec(); srt.sort();
    if srt != s { return 0; }
    let inv = (0..idx.len()).flat_map(|a| (a + 1..idx.len()).map(move |b| (a, b))).filter(|&(a, b)| idx[a] > idx[b]).count();
    if inv % 2 == 1 { -1 } else { 1 }
}
fn pm(e: usize) -> i64 { if e % 2 == 1 { -1 } else { 1 } }
fn d_matrix(br: &Br, act: &Br, k: usize) -> Mat { // the Chevalley-Eilenberg map d: C^k -> C^(k+1)
    let (n, dm) = (br.len(), act[0].len());
    let (src, mut rows) = (combos(n, k), vec![]);
    for t in combos(n, k + 1) { for out in 0..dm {
        let mut row = vec![];
        for s in &src { for m in 0..dm {
            let mut v = 0;
            for i in 0..=k { let mut r = t.clone(); r.remove(i); if r == *s { v += pm(i) * act[t[i]][out][m]; } }
            if out == m { for i in 0..=k { for j in i + 1..=k {
                let rest: Vec<usize> = t.iter().cloned().filter(|&x| x != t[i] && x != t[j]).collect();
                for (q, &c) in br[t[i]][t[j]].iter().enumerate() {
                    if c != 0 { let mut a = vec![q]; a.extend(&rest); v += pm(i + j) * c * sign(s, &a); }
                }
            } } }
            row.push(v);
        } }
        rows.push(row);
    } }
    rows
}
fn matmul(a: &Mat, b: &Mat) -> Mat {
    (0..a.len()).map(|i| (0..b[0].len()).map(|j| (0..b.len()).map(|t| a[i][t] * b[t][j]).sum()).collect()).collect()
}
fn binom(n: usize, k: usize) -> usize { if k > n { 0 } else { (0..k).fold(1, |acc, i| acc * (n - i) / (i + 1)) } }
fn cohomology(br: &Br, act: &Br, p: i64, top: usize) -> Vec<usize> {
    let (n, dm) = (br.len(), act[0].len());
    let ds: Vec<Mat> = (0..top + 2).map(|k| d_matrix(br, act, k)).collect();
    for k in 0..top { if !ds[k].is_empty() && !ds[k + 1].is_empty() {
        assert!(matmul(&ds[k + 1], &ds[k]).iter().all(|r| r.iter().all(|&x| x == 0)), "d d must vanish");
    } }
    let r: Vec<usize> = ds.iter().map(|d| rank(d, p)).collect();
    (0..=top).map(|k| binom(n, k) * dm - r[k] - if k > 0 { r[k - 1] } else { 0 }).collect()
}
fn make(n: usize, pairs: &[((usize, usize), Vec<i64>)]) -> Br {
    let mut br = vec![vec![vec![0; n]; n]; n];
    for ((i, j), v) in pairs { br[*i][*j] = v.clone(); br[*j][*i] = v.iter().map(|x| -x).collect(); }
    br
}
fn triv(n: usize) -> Br { vec![vec![vec![0]]; n] }
fn adj(br: &Br) -> Br { let n = br.len(); (0..n).map(|i| (0..n).map(|o| (0..n).map(|m| br[i][m][o]).collect()).collect()).collect() }
fn derivations(br: &Br, p: i64) -> (usize, usize) { // D[x, y] = [Dx, y] + [x, Dy], solved for the n*n entries of D
    let (n, mut eqs) = (br.len(), vec![]);
    for i in 0..n { for j in 0..n { for o in 0..n {
        let mut row = vec![0; n * n];
        for q in 0..n { row[o * n + q] += br[i][j][q]; row[q * n + i] -= br[q][j][o]; row[q * n + j] -= br[i][q][o]; }
        eqs.push(row);
    } } }
    let ad: Mat = (0..n).map(|i| (0..n).flat_map(|o| (0..n).map(move |m| (o, m))).map(|(o, m)| br[i][m][o]).collect()).collect();
    (n * n - rank(&eqs, p), rank(&ad, p))
}
fn show(w: &[f64]) -> String { format!("({})", w.iter().map(|x| format!("{:.3}", x + 0.0)).collect::<Vec<_>>().join(", ")) }
fn main() {
    let ab2 = make(2, &[]);
    let heis = make(3, &[((0, 1), vec![0, 0, 1])]);
    let sl2 = make(3, &[((0, 1), vec![0, 2, 0]), ((0, 2), vec![0, 0, -2]), ((1, 2), vec![1, 0, 0])]);
    let so3 = make(3, &[((0, 1), vec![0, 0, 1]), ((1, 2), vec![1, 0, 0]), ((2, 0), vec![0, 1, 0])]);
    let units: Vec<(usize, usize)> = (0..3).flat_map(|i| (0..3).map(move |j| (i, j))).filter(|(i, j)| i != j).collect();
    let mut basis3: Vec<Mat> = units.iter().map(|&u| (0..3).map(|r| (0..3).map(|c| ((r, c) == u) as i64).collect()).collect()).collect();
    basis3.extend([vec![vec![1, 0, 0], vec![0, -1, 0], vec![0, 0, 0]], vec![vec![0, 0, 0], vec![0, 1, 0], vec![0, 0, -1]]]);
    let coords = |m: &Mat| -> Vec<i64> { let mut v: Vec<i64> = units.iter().map(|&(i, j)| m[i][j]).collect(); v.push(m[0][0]); v.push(m[0][0] + m[1][1]); v };
    let sl3: Br = basis3.iter().map(|x| basis3.iter().map(|y| {
        let (a, b) = (matmul(x, y), matmul(y, x));
        coords(&(0..3).map(|r| (0..3).map(|c| a[r][c] - b[r][c]).collect()).collect())
    }).collect()).collect();
    let rows: Vec<(&str, &Br, Br, usize)> = vec![("abelian plane R^2, trivial R", &ab2, triv(2), 2), ("Heisenberg h, trivial R", &heis, triv(3), 3),
        ("Heisenberg h, adjoint h", &heis, adj(&heis), 3), ("sl(2), trivial", &sl2, triv(3), 3),
        ("sl(2), adjoint", &sl2, adj(&sl2), 3), ("so(3), on R^3 (rigid motions)", &so3, adj(&so3), 3),
        ("sl(3), trivial (gluons)", &sl3, triv(8), 3)];
    let line = |name: &str, h: &[usize]| println!("{:<38}{}", name, h.iter().map(|x| format!("{:>4}", x)).collect::<String>());
    println!("Chevalley-Eilenberg dimensions          H^0 H^1 H^2 H^3");
    let mut res = vec![];
    for (name, br, act, top) in &rows { let h = cohomology(br, act, 0, *top); line(name, &h); res.push(h); }
    let eh = cohomology(&make(1, &[]), &triv(1), 0, 1);
    line("span(E), on C^2 by E: Hom(U, W)", &eh);
    line("sl(2), adjoint, integers mod 2", &cohomology(&sl2, &adj(&sl2), 2, 1));
    println!("\nderivations, solved directly          Der inner outer");
    let mut der = vec![]; for (name, br, p) in [("Heisenberg h", &heis, 0), ("sl(2)", &sl2, 0), ("sl(3)", &sl3, 0), ("sl(2) mod 2", &sl2, 2)] {
        let d = derivations(br, p);
        println!("{:<38}{:>4}{:>6}{:>6}", name, d.0, d.1, d.0 - d.1);
        der.push(d);
    }
    println!("mistake: every derivation of h called outer   H^1 = {}", der[0].0);
    println!("mistake: inner counted as dim h, ad z kept    H^1 = {}", der[0].0 - heis.len());
    println!("try: plane Der, inner {:?}; sl(2) mod 3 Der, inner {:?}", derivations(&ab2, 0), derivations(&sl2, 3));
    // the central extension of R^2 by the cocycle c(x, y) = 1: the bracket ([u, v], c(u, v)) on x, y, z
    let cc = [[0, 1], [-1, 0]];
    let ext: Br = (0..3).map(|a| (0..3).map(|b| if a < 2 && b < 2 { let mut v = ab2[a][b].clone(); v.push(cc[a][b]); v } else { vec![0, 0, 0] }).collect()).collect();
    let mut jac = true;
    for a in 0..3 { for b in 0..3 { for c in 0..3 { for o in 0..3 {
        let s: i64 = (0..3).map(|q| ext[a][b][q] * ext[q][c][o] + ext[b][c][q] * ext[q][a][o] + ext[c][a][q] * ext[q][b][o]).sum();
        if s != 0 { jac = false; }
    } } } }
    let derived = rank(&(0..9).map(|t| ext[t / 3][t % 3].clone()).collect(), 0);
    let tf = |b: bool| if b { "True" } else { "False" };
    println!("\nextension of R^2 by c(x,y)=1: Jacobi holds {}, dim [g^, g^] = {} (split would give 0), equals h: {}", tf(jac), derived, tf(ext == heis));
    // Weyl's theorem on V = C^2 (x) C^2 for sl(2): W = symmetric part, U = V/W trivial; basis e11, e12, e21, e22
    let s1: [Mat; 3] = [vec![vec![1, 0], vec![0, -1]], vec![vec![0, 1], vec![0, 0]], vec![vec![0, 0], vec![1, 0]]];
    let v4: Vec<Mat> = s1.iter().map(|m| (0..4).map(|r| (0..4).map(|c| {
        let (a, b, cc, d) = (r / 2, r % 2, c / 2, c % 2);
        m[a][cc] * (b == d) as i64 + m[b][d] * (a == cc) as i64
    }).collect()).collect()).collect();
    let g: Mat = (0..3).map(|a| (0..3).map(|b| { let p = matmul(&v4[a], &v4[b]); (0..4).map(|i| p[i][i]).sum() }).collect()).collect();
    let cof = |r: usize, c: usize| -> f64 {
        let mi: Vec<Vec<i64>> = (0..3).filter(|&a| a != r).map(|a| (0..3).filter(|&b| b != c).map(|b| g[a][b]).collect()).collect();
        (pm(r + c) * (mi[0][0] * mi[1][1] - mi[0][1] * mi[1][0])) as f64
    };
    let det_g: f64 = (0..3).map(|c| g[0][c] as f64 * cof(0, c)).sum();
    let mut cas = vec![vec![0.0; 4]; 4];
    for i in 0..3 { for j in 0..3 { let p = matmul(&v4[i], &v4[j]); for r in 0..4 { for c in 0..4 { cas[r][c] += cof(j, i) / det_g * p[r][c] as f64; } } } }
    let act = |a: &Vec<Vec<f64>>, v: &[f64]| -> Vec<f64> { (0..4).map(|r| (0..4).map(|c| a[r][c] * v[c]).sum()).collect() };
    let fl: Vec<Vec<Vec<f64>>> = v4.iter().map(|m| m.iter().map(|r| r.iter().map(|&x| x as f64).collect()).collect()).collect();
    let s = [0.0, 1.0, 0.0, 0.0]; // a careless section: 1 -> e12
    let f: Vec<Vec<f64>> = fl.iter().map(|m| act(m, &s)).collect(); // the 1-cocycle f(x) = x.s(1), lands in W
    let lam = act(&cas, &f[1])[0] / f[1][0];
    let v: Vec<f64> = act(&cas, &s).iter().map(|x| x / lam).collect(); // (1/lam) sum x_i f(y_i) = (1/lam) c.s
    let fix: Vec<f64> = s.iter().zip(&v).map(|(a, b)| a - b).collect();
    println!("trace-form Gram on H, E, F: {:?}", g);
    println!("cocycle f(H), f(E), f(F): {} {} {}", show(&f[0]), show(&f[1]), show(&f[2]));
    println!("Casimir value lambda = {:.3}, dim g / dim W = {:.3}", lam, 3.0 / 3.0);
    println!("correction v = {}, complement s - v = {}", show(&v), show(&fix));
    let killed: Vec<Vec<f64>> = fl.iter().map(|m| act(m, &fix)).collect();
    let kernel_dim = 4 - rank(&v4.iter().flat_map(|m| m.iter().cloned()).collect(), 0);
    println!("H, E, F on s - v: {}; vectors killed by all three: {} dimension", killed.iter().map(|w| show(w)).collect::<Vec<_>>().join(" "), kernel_dim);
    assert!(res[0][..3] == [1, 2, 1], "H^2(R^2, R) is one-dimensional");
    assert!(der[0] == (6, 2) && res[2][1] == 4, "two roads to H^1(h, h) = 4");
    assert!(der[1] == (3, 3) && res[4][1] == 0, "two roads to H^1(sl2, sl2) = 0");
    assert!(res[3] == [1, 0, 0, 1] && res[6] == [1, 0, 0, 1], "Whitehead, and H^3 survives");
    assert!(der[2] == (8, 8) && der[3] == (6, 2), "char 0 matters");
    assert!(res[5] == [0, 0, 0, 0] && eh[1] == 1);
    assert!(jac && derived == 1 && ext == heis, "the extension is a Lie algebra and is not split");
    assert!(killed.iter().all(|w| w.iter().all(|&x| x == 0.0)) && fix.iter().any(|&x| x != 0.0) && kernel_dim == 1 && lam == 1.0, "Weyl complement");
    println!("ALL CHECKS PASS");
}

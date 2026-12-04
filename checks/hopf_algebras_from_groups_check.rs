// Hopf algebras from groups -- the check behind the card, std only.  Field Q; group-likes also over F_5 and F_7.  H keeps names,
// m[i][j][l] (e_l in e_i e_j), the unit u, c[i][j][k] (e_j (x) e_k in Delta e_i), the counit e and s[i][l] (e_l in S(e_i)).
type V = Vec<i64>; type Mat = Vec<V>; type T3 = Vec<Mat>;
const P: i64 = 1_000_000_007;
#[derive(Clone)] struct H { names: Vec<String>, m: T3, u: V, c: T3, e: V, s: Mat }
fn eye(n: usize) -> Mat { (0..n).map(|i| (0..n).map(|j| (i == j) as i64).collect()).collect() }
fn z3(n: usize) -> T3 { vec![vec![vec![0; n]; n]; n] }
fn names(v: &[&str]) -> Vec<String> { v.iter().map(|s| s.to_string()).collect() }
fn group(t: &Vec<Vec<usize>>, nm: Vec<String>) -> H { // k[G]: Delta g = g (x) g, eps g = 1, S g = g^-1
    let (n, one) = (t.len(), (0..t.len()).find(|&i| (0..t.len()).all(|h| t[i][h] == h)).unwrap());
    let (mut m, mut c, mut s) = (z3(n), z3(n), vec![vec![0; n]; n]);
    for i in 0..n { c[i][i][i] = 1; s[i][(0..n).find(|&j| t[i][j] == one).unwrap()] = 1; for j in 0..n { m[i][j][t[i][j]] = 1; } }
    H { names: nm, m, u: eye(n)[one].clone(), c, e: vec![1; n], s }
}
fn functions(t: &Vec<Vec<usize>>, nm: Vec<String>) -> H { // k^G: d_x d_y = [x = y] d_x, Delta d_x = sum over yz = x
    let (n, one) = (t.len(), (0..t.len()).find(|&i| (0..t.len()).all(|h| t[i][h] == h)).unwrap());
    let m = (0..n).map(|x| (0..n).map(|y| (0..n).map(|z| (x == y && y == z) as i64).collect()).collect()).collect();
    let c = (0..n).map(|x| (0..n).map(|y| (0..n).map(|z| (t[y][z] == x) as i64).collect()).collect()).collect();
    H { names: nm, m, u: vec![1; n], c, e: (0..n).map(|x| (x == one) as i64).collect(), s: (0..n).map(|x| (0..n).map(|y| (t[x][y] == one) as i64).collect()).collect() }
}
fn tmul(h: &H, t: &Mat, w: &Mat) -> Mat { // product in H (x) H
    let (n, mut r) = (h.u.len(), vec![vec![0; h.u.len()]; h.u.len()]);
    for p in 0..n { for q in 0..n { for s in 0..n { for v in 0..n { if t[p][q] * w[s][v] == 0 { continue; }
        for a in 0..n { for b in 0..n { r[a][b] += t[p][q] * w[s][v] * h.m[p][s][a] * h.m[q][v][b]; } } } } } }
    r
}
fn conv(h: &H, f: &Mat, g: &Mat, i: usize) -> V { // sum f(h1) g(h2) for h = e_i
    let n = h.u.len();
    (0..n).map(|l| { let mut t = 0; for j in 0..n { for k in 0..n { if h.c[i][j][k] == 0 { continue; }
        for p in 0..n { for q in 0..n { t += h.c[i][j][k] * f[j][p] * g[k][q] * h.m[p][q][l]; } } } } t }).collect()
}
fn fails(h: &H) -> (i64, i64) { // failed basis identities: the axioms, then S's three properties
    let (n, m, u, c, e, s) = (h.u.len(), &h.m, &h.u, &h.c, &h.e, &h.s);
    let (id, mut ax, mut th) = (eye(n), 0, 0);
    let sm = |f: &dyn Fn(usize) -> i64| -> i64 { (0..n).map(|p| f(p)).sum() };
    for i in 0..n {
        let eu: V = u.iter().map(|x| e[i] * x).collect();
        ax += ((0..n).map(|l| sm(&|p| u[p] * m[p][i][l])).collect::<V>() != id[i] || (0..n).map(|l| sm(&|p| u[p] * m[i][p][l])).collect::<V>() != id[i]) as i64;
        ax += ((0..n).map(|j| sm(&|k| c[i][j][k] * e[k])).collect::<V>() != id[i] || (0..n).map(|k| sm(&|j| c[i][j][k] * e[j])).collect::<V>() != id[i]) as i64;
        ax += (conv(h, s, &id, i) != eu || conv(h, &id, s, i) != eu) as i64;
        th += (sm(&|p| s[i][p] * e[p]) != e[i]) as i64;
        for j in 0..n {
            ax += ((0..n).map(|a| (0..n).map(|b| sm(&|p| m[i][j][p] * c[p][a][b])).collect()).collect::<Mat>() != tmul(h, &c[i], &c[j])) as i64;
            ax += (sm(&|p| m[i][j][p] * e[p]) != e[i] * e[j]) as i64;
            let (l1, l2): (V, V) = ((0..n).map(|l| sm(&|p| m[i][j][p] * s[p][l])).collect(), (0..n).map(|l| sm(&|p| sm(&|q| s[j][p] * s[i][q] * m[p][q][l]))).collect());
            th += (l1 != l2) as i64;
            for k in 0..n { for l in 0..n { ax += (sm(&|p| m[i][j][p] * m[p][k][l]) != sm(&|p| m[j][k][p] * m[i][p][l])) as i64
                + (sm(&|p| c[i][p][l] * c[p][j][k]) != sm(&|p| c[i][j][p] * c[p][k][l])) as i64; } }
        }
    }
    let (du, uu): (Mat, Mat) = ((0..n).map(|a| (0..n).map(|b| sm(&|p| u[p] * c[p][a][b])).collect()).collect(), u.iter().map(|x| u.iter().map(|y| x * y).collect()).collect());
    ax += (du != uu || sm(&|p| u[p] * e[p]) != 1) as i64;
    th += ((0..n).map(|l| sm(&|p| u[p] * s[p][l])).collect::<V>() != *u) as i64;
    (ax, th)
}
fn compose(a: &Mat, b: &Mat, md: i64) -> Mat { // the linear map "a, then b", entries reduced mod md
    let n = a.len(); (0..n).map(|i| (0..n).map(|l| (0..n).map(|p| a[i][p] * b[p][l]).sum::<i64>().rem_euclid(md)).collect()).collect()
}
fn order(h: &H, md: i64) -> usize {
    let (mut t, mut k) = (h.s.clone(), 1);
    while compose(&eye(t.len()), &t, md) != eye(t.len()) && k < 99 { t = compose(&t, &h.s, md); k += 1; } // 99: no finite order
    k
}
fn solve_antipode(h: &H) -> (usize, Mat) { // unknowns S[j][p]; equations sum S(h1) h2 = eps(h) 1, mod P
    let (n, pp, mut rk) = (h.u.len(), P as i128, 0);
    let mut a: Vec<Vec<i128>> = (0..n * n).map(|il| { let (i, l) = (il / n, il % n);
        (0..n * n).map(|jp| ((0..n).map(|k| h.c[i][jp / n][k] * h.m[jp % n][k][l]).sum::<i64>() as i128).rem_euclid(pp))
            .chain(std::iter::once(((h.e[i] * h.u[l]) as i128).rem_euclid(pp))).collect() }).collect();
    for c in 0..n * n {
        let piv = match (rk..a.len()).find(|&r| a[r][c] != 0) { Some(p) => p, None => continue };
        let (mut inv, mut b, mut ex) = (1i128, a[piv][c], pp - 2);
        while ex > 0 { if ex & 1 == 1 { inv = inv * b % pp; } b = b * b % pp; ex >>= 1; }
        let row: Vec<i128> = a[piv].iter().map(|x| x * inv % pp).collect();
        a[piv] = a[rk].clone(); a[rk] = row;
        for r in 0..a.len() { if r != rk && a[r][c] != 0 { let f = a[r][c]; for q in 0..=n * n { a[r][q] = (a[r][q] - f * a[rk][q]).rem_euclid(pp); } } }
        rk += 1;
    }
    let sol: V = (0..n * n).map(|r| { let x = a[r][n * n] as i64; if x < P / 2 { x } else { x - P } }).collect();
    (rk, (0..n).map(|j| sol[j * n..(j + 1) * n].to_vec()).collect())
}
fn show(nm: &[String], v: &V) -> String {
    let t: Vec<String> = v.iter().enumerate().filter(|(_, c)| **c != 0).map(|(i, &c)|
        format!("{}{}", if c == 1 { "".to_string() } else if c == -1 { "-".to_string() } else { format!("{}·", c) }, nm[i])).collect();
    if t.is_empty() { "0".to_string() } else { t.join(" + ").replace("+ -", "- ") }
}
fn showt(nm: &[String], t: &Mat) -> String {
    let pairs: Vec<String> = nm.iter().flat_map(|a| nm.iter().map(move |b| format!("{}⊗{}", a, b))).collect();
    show(&pairs, &t.concat())
}
fn tf(b: bool) -> &'static str { if b { "True" } else { "False" } }
fn report(h: &H, name: &str) -> (bool, bool) {
    let ((ax, th), (rk, sol), n) = (fails(h), solve_antipode(h), h.u.len());
    let (com, coc) = ((0..n).all(|i| (0..n).all(|j| h.m[i][j] == h.m[j][i])), (0..n).all(|i| (0..n).all(|j| (0..n).all(|k| h.c[i][j][k] == h.c[i][k][j]))));
    println!("{}: dim {}; axioms failing {}; S-properties failing {}; commutative {}; cocommutative {}; order of S {}", name, n, ax, th, tf(com), tf(coc), order(h, P));
    println!("  antipode as unknowns: {} unknowns, rank {}, only solution = S: {}", n * n, rk, tf(sol == h.s));
    assert!(ax == 0 && th == 0 && rk == n * n && sol == h.s);
    (com, coc)
}
fn grouplikes(h: &H, p: i64) -> Vec<V> { // every c over F_p with Delta c = c (x) c and eps c = 1
    let (n, mut found) = (h.u.len(), Vec::new());
    for code in 0..p.pow(n as u32) {
        let c: V = (0..n).map(|i| code / p.pow(i as u32) % p).collect();
        if (0..n).map(|i| c[i] * h.e[i]).sum::<i64>() % p == 1
            && (0..n).all(|a| (0..n).all(|b| ((0..n).map(|i| c[i] * h.c[i][a][b]).sum::<i64>() - c[a] * c[b]).rem_euclid(p) == 0)) { found.push(c); }
    }
    found
}
fn act(h: &H, r1: &V, r2: &V) -> V { // each basis element on V (x) W, both 1-dimensional
    let n = h.u.len(); h.c.iter().map(|c| (0..n).map(|j| (0..n).map(|k| c[j][k] * r1[j] * r2[k]).sum::<i64>()).sum()).collect()
}
fn roots(p: i64, d: u32) -> usize { (1..p).filter(|&x| x.pow(d) % p == 1).count() }
fn cyc(n: usize) -> Vec<Vec<usize>> { (0..n).map(|a| (0..n).map(|b| (a + b) % n).collect()).collect() }
fn main() {
    let (z2, f2) = (group(&cyc(2), names(&["1", "g"])), functions(&cyc(2), names(&["d0", "d1"])));
    println!("Q[Z/2]: Delta(g) = {}; eps(g) = {}; S(g) = {}", showt(&z2.names, &z2.c[1]), z2.e[1], show(&z2.names, &z2.s[1]));
    report(&z2, "Q[Z/2]");
    println!("Q^(Z/2): unit {}; Delta(d1) = {}; eps(d1) = {}; S(d1) = {}", show(&f2.names, &f2.u), showt(&f2.names, &f2.c[1]), f2.e[1], show(&f2.names, &f2.s[1]));
    report(&f2, "Q^(Z/2)");
    let (sg, od) = (act(&z2, &vec![1, -1], &vec![1, -1]), act(&f2, &vec![0, 1], &vec![0, 1]));
    println!("sign ⊗ sign over Q[Z/2]: 1 acts by {}, g by {}; odd ⊗ odd over Q^(Z/2): d0 acts by {}, d1 by {}, so even", sg[0], sg[1], od[0], od[1]);
    assert!(sg == vec![1, 1] && od == vec![1, 0]);
    let s3: [[usize; 3]; 6] = [[0, 1, 2], [0, 2, 1], [1, 0, 2], [1, 2, 0], [2, 0, 1], [2, 1, 0]];
    let t6: Vec<Vec<usize>> = (0..6).map(|a| (0..6).map(|b| { let c: Vec<usize> = (0..3).map(|i| s3[a][s3[b][i]]).collect();
        (0..6).find(|&k| s3[k].to_vec() == c).unwrap() }).collect()).collect();
    let (g, f) = (group(&t6, (0..6).map(|i| format!("s{}", i)).collect()), functions(&t6, (0..6).map(|i| format!("d{}", i)).collect()));
    assert!(report(&g, "Q[S3]") == (false, true) && report(&f, "Q^(S3)") == (true, false));
    let mut pair: Vec<bool> = (0..216).map(|x| f.m[x / 36][x / 6 % 6][x % 6] == g.c[x % 6][x / 36][x / 6 % 6]).collect();
    pair.extend((0..216).map(|x| f.c[x / 36][x / 6 % 6][x % 6] == g.m[x / 6 % 6][x % 6][x / 36]));
    pair.extend((0..6).map(|i| f.u[i] == g.e[i] && f.e[i] == g.u[i]));
    pair.extend((0..36).map(|x| f.s[x / 6][x % 6] == g.s[x % 6][x / 6]));
    let agree = pair.iter().filter(|&&b| b).count();
    println!("duality Q[S3]* = Q^(S3): {} pairings checked, {} agree", pair.len(), agree);
    assert!(agree == pair.len());
    let (gg, gf) = (grouplikes(&g, 7), grouplikes(&f, 7));
    println!("group-likes over F_7: in F_7[S3] {}, the 6 basis elements {}; in F_7^(S3) {}; characters S3 -> F_7^x: {}", gg.len(), tf(gg == eye(6)), gf.len(), roots(7, 2));
    assert!(gg == eye(6) && gf.len() == roots(7, 2));
    let zf3 = |p: i64| grouplikes(&functions(&cyc(3), names(&["d0", "d1", "d2"])), p).len();
    println!("group-likes of k^(Z/3): over F_7 {} (cube roots of 1: {}); over F_5 {} (cube roots of 1: {})", zf3(7), roots(7, 3), zf3(5), roots(5, 3));
    assert!(zf3(7) == roots(7, 3) && roots(7, 3) == 3 && zf3(5) == roots(5, 3) && roots(5, 3) == 1);
    let n4 = names(&["1", "g", "x", "gx"]); // Sweedler's H4: g^a x^b at index a + 2b
    let mut m4 = z3(4);
    for i in 0..4 { for j in 0..4 { let (b, c, d) = (i / 2, j % 2, j / 2);
        if b + d < 2 { m4[i][j][(i + j) % 2 + 2 * (b + d)] = if b * c == 1 { -1 } else { 1 }; } } }
    let mut h = H { names: n4.clone(), m: m4.clone(), u: vec![1, 0, 0, 0], c: z3(4), e: vec![1, 1, 0, 0],
        s: vec![vec![1, 0, 0, 0], vec![0, 1, 0, 0], vec![0, 0, 0, -1], vec![0, 0, 1, 0]] };
    let (dg, dx): (Mat, Mat) = ((0..4).map(|p| (0..4).map(|q| ((p, q) == (1, 1)) as i64).collect()).collect(), (0..4).map(|p| (0..4).map(|q| ((p, q) == (2, 0) || (p, q) == (1, 2)) as i64).collect()).collect());
    h.c = vec![eye(4)[0..1].iter().cloned().chain(vec![vec![0; 4]; 3]).collect(), dg.clone(), dx.clone(), tmul(&h, &dg, &dx)];
    println!("H4: xg = {}; Delta(x) = {}; Delta(gx) = {}; S(x) = {}; S(gx) = {}", show(&n4, &m4[2][1]), showt(&n4, &dx), showt(&n4, &h.c[3]), show(&n4, &h.s[2]), show(&n4, &h.s[3]));
    assert!(report(&h, "H4") == (false, false) && order(&h, P) == 4);
    let s2: Mat = compose(&h.s, &h.s, P).iter().map(|r| r.iter().map(|&x| if x < P / 2 { x } else { x - P }).collect()).collect();
    let gcj: Mat = (0..4).map(|i| (0..4).map(|l| (0..4).map(|p| m4[1][i][p] * m4[p][1][l]).sum()).collect()).collect();
    let js = |m: &Mat| m.iter().map(|r| show(&n4, r)).collect::<Vec<_>>().join(", ");
    println!("H4: S^2 on the basis = {}; g h g^-1 = {}; equal {}", js(&s2), js(&gcj), tf(s2 == gcj));
    println!("what breaks:");
    let bad: Mat = vec![vec![0, 1], vec![1, 0]];
    println!("  Delta(g) = g⊗1 + 1⊗g: Delta(g)Delta(g) = {}, but Delta(g^2) = Delta(1) = 1⊗1", showt(&z2.names, &tmul(&z2, &bad, &bad)));
    let mut zb = z2.clone(); zb.c[1] = bad.clone();
    let gb = act(&zb, &vec![1, -1], &vec![1, -1])[1];
    println!("  with it, sign ⊗ sign: g acts by {}, so g^2 by {}, yet g^2 = 1 acts by 1; axioms failing {}", gb, gb * gb, fails(&zb).0);
    let mut sb = h.s.clone(); sb[3] = (0..4).map(|l| (0..4).map(|p| (0..4).map(|q| h.s[1][p] * h.s[2][q] * m4[p][q][l]).sum::<i64>()).sum()).collect();
    println!("  S(gx) = S(g)S(x) = {}: sum S(h1)h2 at gx = {}, should be eps(gx)1 = 0", show(&n4, &sb[3]), show(&n4, &conv(&h, &sb, &eye(4), 3)));
    let mut sc = h.s.clone(); sc[2] = vec![0, 0, -1, 0];
    println!("  S(x) = -x: sum S(h1)h2 at x = {}, should be 0", show(&n4, &conv(&h, &sc, &eye(4), 2)));
    let df: V = (0..4).map(|l| (m4[2][1][l] - m4[1][2][l]).rem_euclid(2)).collect();
    println!("  H4 over F_2: xg - gx = {}, order of S {}", show(&n4, &df), order(&h, 2));
    assert!(s2 == gcj && fails(&zb).0 > 0 && gb == -2 && conv(&h, &sb, &eye(4), 3) == vec![0, 0, 0, 2] && conv(&h, &sc, &eye(4), 2) == vec![0, 0, -1, 1] && order(&h, 2) == 2);
    println!("ALL CHECKS PASS");
}

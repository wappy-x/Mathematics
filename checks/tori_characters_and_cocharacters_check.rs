// Tori: characters, cocharacters and weights -- the same check as the Python, in Rust.  No crates.
// T is the diagonal torus of SL_3: diag(t1, t2, t3) with t1 t2 t3 = 1.  A character is an exponent
// vector m in Z^3, read modulo (1, 1, 1); a cocharacter is a vector a in Z^3 with a1 + a2 + a3 = 0.
#[derive(Clone, Copy, PartialEq, Debug)]
struct Q { n: i128, d: i128 }
fn gcd(a: i128, b: i128) -> i128 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn q(n: i128, d: i128) -> Q { let g = gcd(n, d) * d.signum(); Q { n: n / g, d: d / g } }
fn qmul(a: Q, b: Q) -> Q { q(a.n.checked_mul(b.n).unwrap(), a.d.checked_mul(b.d).unwrap()) }
fn qadd(a: Q, b: Q) -> Q { q(a.n.checked_mul(b.d).unwrap() + b.n.checked_mul(a.d).unwrap(), a.d.checked_mul(b.d).unwrap()) }
fn qinv(a: Q) -> Q { q(a.d, a.n) }
fn qpow(a: Q, e: i64) -> Q { let b = if e < 0 { qinv(a) } else { a }; (0..e.abs()).fold(q(1, 1), |r, _| qmul(r, b)) }
fn fr(x: Q) -> String { if x.d > 1 { format!("{}/{}", x.n, x.d) } else { format!("{}", x.n) } }
fn chr(m: [i64; 3], t: &[Q; 3]) -> Q { (0..3).fold(q(1, 1), |r, i| qmul(r, qpow(t[i], m[i]))) }
fn mat(a: &[[Q; 3]; 3], b: &[[Q; 3]; 3]) -> [[Q; 3]; 3] {
    let mut c = [[q(0, 1); 3]; 3];
    for i in 0..3 { for j in 0..3 { for l in 0..3 { c[i][j] = qadd(c[i][j], qmul(a[i][l], b[l][j])); } } }
    c
}
fn pw(b: i64, e: i64, m: i64) -> i64 { let mut r = 1; for _ in 0..e { r = r * b % m; } r }
fn tup(w: [i64; 3]) -> String { format!("({}, {}, {})", w[0], w[1], w[2]) }
fn rank_mod(rows: &Vec<Vec<i64>>, qq: i64) -> usize {   // Gaussian elimination mod a prime
    let mut rows = rows.clone(); let mut r = 0;
    for c in 0..rows[0].len() {
        let piv = (r..rows.len()).find(|&k| rows[k][c] % qq != 0);
        let Some(piv) = piv else { continue };
        rows.swap(r, piv); let inv = pw(rows[r][c], qq - 2, qq);
        for k in 0..rows.len() {
            if k != r && rows[k][c] % qq != 0 {
                let f = rows[k][c] * inv % qq;
                let rr = rows[r].clone();
                for (x, y) in rows[k].iter_mut().zip(rr.iter()) { *x = ((*x - f * y) % qq + qq) % qq; }
            }
        }
        r += 1;
    }
    r
}
fn mul9(u: (i64, i64), v: (i64, i64)) -> (i64, i64) {
    (((u.0 * v.0 - u.1 * v.1) % 3 + 3) % 3, ((u.0 * v.1 + u.1 * v.0) % 3 + 3) % 3)
}
fn pow9(u: (i64, i64), n: i64) -> (i64, i64) { (0..n).fold((1, 0), |r, _| mul9(r, u)) }
fn normaliser(n: usize) -> (usize, usize) {
    let (mut inv, mut good) = (0, 0);
    for code in 0..3usize.pow((n * n) as u32) {
        let mut e = vec![0i64; n * n]; let mut c = code;
        for k in (0..n * n).rev() { e[k] = (c % 3) as i64; c /= 3; }
        let m: Vec<Vec<i64>> = (0..n).map(|i| e[i * n..(i + 1) * n].to_vec()).collect();
        let cols: Vec<Vec<i64>> = (0..n).map(|j| (0..n).map(|i| m[i][j]).collect()).collect();
        if rank_mod(&cols, 3) < n { continue; }
        inv += 1;                                   // m normalises iff each m d has the pattern d' m
        let ok = (0..n).all(|k| (0..1usize << n).any(|sb| {
            let s: Vec<i64> = (0..n).map(|i| if sb >> (n - 1 - i) & 1 == 1 { 2 } else { 1 }).collect();
            (0..n).all(|i| (0..n).all(|j| {
                let dj = if j == k { -1 } else { 1 };
                (m[i][j] * dj - s[i] * m[i][j]).rem_euclid(3) == 0
            }))
        }));
        if ok { good += 1; }
    }
    (inv, good)
}
fn main() {
    let t = [q(2, 1), q(3, 1), q(1, 6)];
    let e = [[1, 0, 0], [0, 1, 0], [0, 0, 1]];
    let sub = |u: [i64; 3], v: [i64; 3]| [u[0] - v[0], u[1] - v[1], u[2] - v[2]];
    println!("t = diag(2, 3, 1/6), det = {}", fr(qmul(qmul(t[0], t[1]), t[2])));
    println!("character e1 - e2 at t: {}; its other name (2, 0, 1): {}", fr(chr([1, -1, 0], &t)), fr(chr([2, 0, 1], &t)));
    println!("character (1, 1, 1) at t: {}, so it is zero in X*(T) = Z^3 / Z(1, 1, 1)", fr(chr([1, 1, 1], &t)));
    let lam = [1i64, -1, 0]; let s = q(5, 1);
    let pair = 1 * lam[0] - 1 * lam[1];
    let ls = [qpow(s, lam[0]), qpow(s, lam[1]), qpow(s, lam[2])];
    println!("cocharacter (1, -1, 0): s -> diag(s, 1/s, 1); e1 - e2 after it at s = 5: {} = 5^{}", fr(chr([1, -1, 0], &ls)), pair);
    println!("pairing <e1 - e2, (1, -1, 0)> = {}; <(2, 0, 1), (1, -1, 0)> = {}", pair, 2 * lam[0] + 0 * lam[1] + 1 * lam[2]);
    // Road 1: conjugate each matrix unit E_ij by t, exactly, and read off the scalar
    let mut dm = [[q(0, 1); 3]; 3]; let mut dinv = [[q(0, 1); 3]; 3];
    for i in 0..3 { dm[i][i] = t[i]; dinv[i][i] = qinv(t[i]); }
    let mut weights: Vec<([i64; 3], usize)> = Vec::new(); let mut adj = Vec::new();
    for i in 0..3 { for j in 0..3 {
        let mut u = [[q(0, 1); 3]; 3]; u[i][j] = q(1, 1);
        let c = mat(&mat(&dm, &u), &dinv); let scal = c[i][j];
        assert!((0..3).all(|r| (0..3).all(|k| c[r][k] == if (r, k) == (i, j) { scal } else { q(0, 1) })));
        assert!(scal == chr(sub(e[i], e[j]), &t));               // the scalar is chi_{e_i - e_j}(t)
        adj.push(fr(scal)); let w = sub(e[i], e[j]);
        match weights.iter_mut().find(|x| x.0 == w) { Some(x) => x.1 += 1, None => weights.push((w, 1)) }
    } }
    println!("Ad(t) on the 9 matrix units E_11, E_12, ..., E_33: {}", adj.join(", "));
    println!("weight 0 has dimension {}; nonzero weights: {} lines", weights.iter().find(|x| x.0 == [0, 0, 0]).unwrap().1,
             weights.iter().filter(|x| x.0 != [0, 0, 0]).count());
    // Road 2: weight multiplicities from character orthogonality on the finite torus T(F_7), 36 points
    let (p, g) = (7i64, 3i64);
    let coords = |w: [i64; 3]| ((w[0] - w[2]).rem_euclid(6), (w[1] - w[2]).rem_euclid(6));
    let mut mult: Vec<((i64, i64), i64)> = Vec::new();
    for a in 0..6 { for b in 0..6 {
        let mut total = 0;
        for x in 0..6 { for y in 0..6 {
            let tt = [pw(g, x, p), pw(g, y, p), pw(g, (-x - y).rem_euclid(6), p)];
            let trace: i64 = (0..3).map(|i| (0..3).map(|j| tt[i] * pw(tt[j], p - 2, p)).sum::<i64>()).sum();
            total += pw(g, (-a * x - b * y).rem_euclid(6), p) * trace;
        } }
        if total % p != 0 { mult.push(((a, b), total * pw(36, p - 2, p) % p)); }
    } }
    println!("multiplicities over F_7 by orthogonality: [{}]",
             mult.iter().map(|((a, b), k)| format!("(({}, {}), {})", a, b, k)).collect::<Vec<_>>().join(", "));
    let mut from_road1: Vec<((i64, i64), i64)> = weights.iter().map(|(w, k)| (coords(*w), *k as i64)).collect();
    from_road1.sort();
    assert!(mult == from_road1);                                                  // two roads agree
    // Road 3: every character of G_m^2 is a monomial: test f(st) = f(s) f(t) on (F_13^*)^2
    let pp = 13i64;
    let exps: Vec<(i64, i64)> = (-1..=1).flat_map(|a| (-1..=1).map(move |b| (a, b))).collect();
    let pts: Vec<(i64, i64)> = (1..pp).flat_map(|x| (1..pp).map(move |y| (x, y))).collect();
    let ev = |f: &[i64], u: (i64, i64)| -> i64 { f.iter().zip(exps.iter())
        .map(|(c, ex)| c * pw(u.0, ex.0.rem_euclid(12), pp) * pw(u.1, ex.1.rem_euclid(12), pp)).sum::<i64>() % pp };
    let mut found: Vec<Vec<(i64, i64)>> = Vec::new();
    for code in 1..3usize.pow(9) {
        let mut f = [0i64; 9]; let mut c = code;
        for k in (0..9).rev() { f[k] = (c % 3) as i64; c /= 3; }
        let ok = pts.iter().all(|&u| pts.iter().all(|&v| ev(&f, (u.0 * v.0 % pp, u.1 * v.1 % pp)) == ev(&f, u) * ev(&f, v) % pp));
        if ok { found.push((0..9).filter(|&k| f[k] != 0).map(|k| exps[k]).collect()); }
    }
    println!("characters among the {} Laurent polynomials tried: {}, each a single monomial: {}", 3i64.pow(9) - 1,
             found.len(), if found.iter().all(|m| m.len() == 1) { "yes" } else { "NO" });
    let mut fm: Vec<(i64, i64)> = found.iter().map(|m| m[0]).collect(); fm.sort();
    assert!(fm == exps);
    let chars36: Vec<Vec<i64>> = (0..36).map(|ab| (0..36).map(|xy| pw(g, ((ab / 6) * (xy / 6) + (ab % 6) * (xy % 6)) % 6, p)).collect()).collect();
    let r36 = rank_mod(&chars36, p);                                   // Dedekind: distinct characters are independent
    println!("the 36 characters of (F_7^*)^2 as vectors: rank {} ({})", r36, if r36 == 36 { "linearly independent" } else { "DEPENDENT" }); assert!(r36 == 36);
    // mu_6 and characteristic 3: points of x^6 = 1 over F_7, F_13 and F_9 = F_3[i], i^2 = -1
    let mu7: Vec<i64> = (1..7).filter(|&x| pw(x, 6, 7) == 1).collect();
    let mu9: Vec<(i64, i64)> = (0..3).flat_map(|a| (0..3).map(move |b| (a, b))).filter(|&u| pow9(u, 6) == (1, 0)).collect();
    let mut fun7: Vec<Vec<i64>> = (0..12).map(|j| mu7.iter().map(|&x| pw(x, j, 7)).collect()).collect();
    fun7.sort(); fun7.dedup();
    let mut fun9: Vec<Vec<(i64, i64)>> = (0..12).map(|j| mu9.iter().map(|&u| pow9(u, j)).collect()).collect();
    fun9.sort(); fun9.dedup();
    let mu13 = (1..13).filter(|&x| pw(x, 6, 13) == 1).count(); println!("mu_6: points over F_7 {}, over F_13 {}, over F_9 {}", mu7.len(), mu13, mu9.len());
    println!("distinct characters x -> x^j on those points: F_7 {} (Z/6), F_9 {} (Z/2: the 3-part is lost)", fun7.len(), fun9.len());
    assert!((mu7.len(), mu13, mu9.len()) == (6, 6, 2) && fun7.len() == 6 && fun9.len() == 2);   // char 3: x^6 - 1 = (x^2 - 1)^3
    // Rigidity: the normaliser of the diagonal torus over F_3, by brute force
    for n in [2usize, 3] {
        let (inv, nt) = normaliser(n);
        println!("GL_{}(F_3): {} matrices; normaliser of the diagonal torus: {}; torus {}; quotient {}", n, inv, nt, 1 << n, nt / (1 << n));
        assert!(nt / (1 << n) == if n == 2 { 2 } else { 6 });
    }
    // The circle x^2 + y^2 = 1 over R: complex conjugation sends u = x + iy to x - iy = 1/u
    let (x, y) = (q(3, 5), q(4, 5));
    println!("point (3/5, 4/5): u = 3/5 + 4/5 i, u times its conjugate = {}", fr(qadd(qmul(x, x), qmul(y, y))));
    let fixed: Vec<String> = (-5i64..6).filter(|&m| m == -m).map(|m| m.to_string()).collect();
    println!("characters u^m with m in -5..5 fixed by conjugation (m -> -m): [{}]", fixed.join(", "));
    let mut circle3 = 0;
    for qq in [3i64, 5, 7, 11, 13] {
        let pc = (0..qq).flat_map(|a| (0..qq).map(move |b| (a, b))).filter(|&(a, b)| (a * a + b * b) % qq == 1).count() as i64;
        if qq == 3 { circle3 = pc; }
        let eps = if pw(qq - 1, (qq - 1) / 2, qq) == 1 { 1 } else { -1 };
        println!("circle over F_{}: {} points; Frobenius acts on X* by {:+}; q - ({:+}) = {}", qq, pc, eps, eps, qq - eps);
        assert!(pc == qq - eps);
    }
    // Figure: the weights of Ad on sl_3, drawn in the plane perpendicular to (1, 1, 1), e1 - e2 at (100, 0)
    let plane = |w: [i64; 3]| (50.0 * (w[0] - w[1]) as f64, 50.0 * (w[0] + w[1] - 2 * w[2]) as f64 / 3f64.sqrt());
    let mut roots: Vec<[i64; 3]> = weights.iter().map(|x| x.0).filter(|w| *w != [0, 0, 0]).collect();
    roots.sort_by(|a, b| { let (pa, pb) = (plane(*a), plane(*b));
        (pa.1 * 1000.0 + pa.0).partial_cmp(&(pb.1 * 1000.0 + pb.0)).unwrap() });
    println!("figure, roots: {}", roots.iter().map(|w| format!("{} ({:.2}, {:.2})", tup(*w), plane(*w).0, plane(*w).1)).collect::<Vec<_>>().join("; "));
    println!("figure, weights of k^3: {}", (0..3).map(|i| format!("e{} ({:.2}, {:.2})", i + 1, plane(e[i]).0, plane(e[i]).1)).collect::<Vec<_>>().join("; "));
    // What breaks
    println!("mistake 1, X*(T) taken as Z^3: (1, 1, 1) looks nonzero, but at t it is {}", fr(chr([1, 1, 1], &t)));
    let bad = [qpow(s, 1), qpow(s, 0), qpow(s, 0)]; assert!(chr([1, 1, 1], &bad) == q(5, 1));   // (1, 0, 0) at s = 5; det = character (1, 1, 1)
    println!("mistake 2, (1, 0, 0) as a cocharacter: s = 5 gives diag({}, {}, {}) with det {}, not in SL_3", fr(bad[0]), fr(bad[1]), fr(bad[2]), fr(chr([1, 1, 1], &bad)));
    println!("mistake 3, the circle called split over F_3: q - 1 = {} points, but it has {}", 3 - 1, circle3);
    println!("mistake 4, mu_6 read off its points in characteristic 3: {} points, order 6", mu9.len());
    println!("ALL CHECKS PASS");
}

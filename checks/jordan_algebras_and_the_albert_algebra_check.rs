// Jordan algebras and the Albert algebra -- the same check as the Python, in
// Rust.  No crates.  Every number is a whole number: J(x, y) = xy + yx is twice
// the Jordan product x o y, so each identity is tested exactly, with no rounding.
type Oct = [i64; 8];
type Mat = Vec<Vec<Oct>>;

struct Rng(u64);
impl Rng {
    fn small(&mut self) -> i64 {           // SplitMix64, then a whole number from -3 to 3
        self.0 = self.0.wrapping_add(0x9E3779B97F4A7C15);
        let mut z = self.0;
        z = (z ^ (z >> 30)).wrapping_mul(0xBF58476D1CE4E5B9);
        z = (z ^ (z >> 27)).wrapping_mul(0x94D049BB133111EB);
        ((z ^ (z >> 31)) % 7) as i64 - 3
    }
}

fn table() -> [[(i64, usize); 8]; 8] {     // e_i e_(i+1) = e_(i+3), indices mod 7
    let mut t = [[(-1i64, 0usize); 8]; 8];
    for a in 0..8 { for b in 0..8 { if a == 0 || b == 0 { t[a][b] = (1, a + b) } } }
    for i in 0..7 {
        let (a, b, c) = (i + 1, (i + 1) % 7 + 1, (i + 3) % 7 + 1);
        for (p, q, r) in [(a, b, c), (b, c, a), (c, a, b)] { t[p][q] = (1, r); t[q][p] = (-1, r) }
    }
    t
}

fn omul(t: &[[(i64, usize); 8]; 8], x: &Oct, y: &Oct) -> Oct {
    let mut out = [0i64; 8];
    for a in 0..8 { for b in 0..8 { let (s, c) = t[a][b]; out[c] += s * x[a] * y[b] } }
    out
}

fn conj(x: &Oct) -> Oct { let mut o = *x; for v in o.iter_mut().skip(1) { *v = -*v } o }

fn mmul(t: &[[(i64, usize); 8]; 8], x: &Mat, y: &Mat) -> Mat {
    let n = x.len();
    let mut out = vec![vec![[0i64; 8]; n]; n];
    for i in 0..n { for j in 0..n { for k in 0..n {
        let p = omul(t, &x[i][k], &y[k][j]);
        for c in 0..8 { out[i][j][c] += p[c] }
    } } }
    out
}

fn jj(t: &[[(i64, usize); 8]; 8], x: &Mat, y: &Mat) -> Mat {   // J(X, Y) = XY + YX = 2 (X o Y)
    let (a, b) = (mmul(t, x, y), mmul(t, y, x));
    let mut out = a.clone();
    for i in 0..x.len() { for j in 0..x.len() { for c in 0..8 { out[i][j][c] += b[i][j][c] } } }
    out
}

fn real(rows: &[[i64; 2]; 2]) -> Mat {
    rows.iter().map(|r| r.iter().map(|&v| { let mut o = [0i64; 8]; o[0] = v; o }).collect()).collect()
}

fn show(m: &Mat, scale: i64) -> Vec<Vec<i64>> {   // real parts, divided exactly by scale
    assert!(m.iter().flatten().all(|e| e[0] % scale == 0 && e[1..].iter().all(|&v| v == 0)));
    m.iter().map(|r| r.iter().map(|e| e[0] / scale).collect()).collect()
}

fn hermitian(g: &mut Rng, n: usize) -> Mat {
    let mut x = vec![vec![[0i64; 8]; n]; n];
    for i in 0..n {
        x[i][i][0] = g.small();
        for j in i + 1..n {
            for c in 0..8 { x[i][j][c] = g.small() }
            x[j][i] = conj(&x[i][j]);
        }
    }
    x
}

fn gaps(a: &Mat, b: &Mat) -> usize {
    a.iter().flatten().zip(b.iter().flatten()).map(|(p, q)| (0..8).filter(|&c| p[c] != q[c]).count()).sum()
}

fn jordan_gap(t: &[[(i64, usize); 8]; 8], x: &Mat, y: &Mat) -> usize {
    let xx = jj(t, x, x);
    gaps(&jj(t, &jj(t, x, y), &xx), &jj(t, x, &jj(t, y, &xx)))
}

fn rank(mut rows: Vec<Vec<i64>>) -> usize {       // exact rank by whole-number elimination
    let mut r = 0;
    for col in 0..rows[0].len() {
        let piv = match (r..rows.len()).find(|&k| rows[k][col] != 0) { Some(p) => p, None => continue };
        rows.swap(r, piv);
        for k in 0..rows.len() {
            if k != r && rows[k][col] != 0 {
                let (f, g) = (rows[k][col], rows[r][col]);
                rows[k] = rows[k].iter().zip(rows[r].iter()).map(|(u, w)| g * u - f * w).collect();
            }
        }
        r += 1;
    }
    r
}

fn spin(x: &(i64, Vec<i64>), y: &(i64, Vec<i64>)) -> (i64, Vec<i64>) {
    (x.0 * y.0 + x.1.iter().zip(&y.1).map(|(p, q)| p * q).sum::<i64>(),
     x.1.iter().zip(&y.1).map(|(p, q)| x.0 * q + y.0 * p).collect())
}

fn flat(s: &(i64, Vec<i64>)) -> Vec<i64> { let mut v = vec![s.0]; v.extend(&s.1); v }
fn sub(a: &[Vec<i64>], b: &[Vec<i64>]) -> Vec<Vec<i64>> {
    a.iter().zip(b).map(|(r, s)| r.iter().zip(s).map(|(p, q)| p - q).collect()).collect()
}

fn main() {
    let t = table();
    let mut g = Rng(20261130);
    let (x, y, z) = (real(&[[1, 2], [2, 3]]), real(&[[0, 1], [1, 0]]), real(&[[1, 0], [0, 0]]));
    let (xy, yx) = (show(&mmul(&t, &x, &y), 1), show(&mmul(&t, &y, &x), 1));
    println!("x = {:?}, y = {:?}; xy = {:?}, yx = {:?}", show(&x, 1), show(&y, 1), xy, yx);
    println!("x o y = (xy + yx)/2 = {:?}; xy symmetric: {}", show(&jj(&t, &x, &y), 2), if xy[0][1] == xy[1][0] { "yes" } else { "no" });
    let (a, v) = spin(&(2, vec![-1, 2]), &(0, vec![0, 1]));
    let spin_mat = vec![vec![a + v[0], v[1]], vec![v[1], a - v[0]]];
    println!("spin factor road: (2, (-1, 2)) o (0, (0, 1)) = ({}, ({}, {})) -> {:?}", a, v[0], v[1], spin_mat);
    println!("x o x = {:?} = x squared {:?}", show(&jj(&t, &x, &x), 2), show(&mmul(&t, &x, &x), 1));
    let xx = jj(&t, &x, &x);
    let (left, right) = (show(&jj(&t, &jj(&t, &x, &y), &xx), 8), show(&jj(&t, &x, &jj(&t, &y, &xx)), 8));
    println!("Jordan identity: (x o y) o (x o x) = {:?}, x o (y o (x o x)) = {:?}", left, right);
    let (asl, asr) = (show(&jj(&t, &jj(&t, &x, &y), &z), 4), show(&jj(&t, &x, &jj(&t, &y, &z)), 4));
    println!("z = {:?}: (x o y) o z = {:?}, x o (y o z) = {:?}", show(&z, 1), asl, asr);
    println!("flexible: (x o y) o x = {:?} = x o (y o x) = {:?}",
             show(&jj(&t, &jj(&t, &x, &y), &x), 4), show(&jj(&t, &x, &jj(&t, &y, &x)), 4));
    println!("commutator xy - yx = {:?}", sub(&xy, &yx));
    let u = (g.small(), (0..5).map(|_| g.small()).collect::<Vec<i64>>());
    let w = (g.small(), (0..5).map(|_| g.small()).collect::<Vec<i64>>());
    let uu = spin(&u, &u);
    let gap: Vec<i64> = flat(&spin(&spin(&u, &w), &uu)).iter()
        .zip(flat(&spin(&u, &spin(&w, &uu)))).map(|(p, q)| p - q).collect();
    println!("spin factor R + R^5, u = {}, {:?}: Jordan identity gap {:?}", u.0, u.1, gap);
    let norm = u.0 * u.0 - u.1.iter().map(|t| t * t).sum::<i64>();
    let quad: Vec<i64> = flat(&uu).iter().zip(flat(&u)).map(|(p, q)| p - 2 * u.0 * q).collect();
    println!("u o u - 2a u = {:?}, which is -(a^2 - |v|^2) = {} times 1", quad, -norm);
    let mut dims = vec![];
    for d in [1usize, 2, 4, 8] {                     // Hermitian 3-by-3 over R, C, H, O
        let mut vecs = vec![];
        for i in 0..3 { for j in 0..3 { for k in 0..d {
            let mut e = vec![vec![vec![0i64; d]; 3]; 3];
            e[i][j][k] += 1;
            e[j][i][k] += if k == 0 { 1 } else { -1 };
            vecs.push(e.into_iter().flatten().flatten().collect::<Vec<i64>>());
        } } }
        dims.push(rank(vecs));
        println!("Hermitian 3-by-3 over dimension {}: rank count {}, formula 3 + 3 x {} = {}", d, dims[dims.len() - 1], d, 3 + 3 * d);
    }
    let trials: Vec<usize> = (0..4).map(|_| { let a = hermitian(&mut g, 3); let b = hermitian(&mut g, 3); jordan_gap(&t, &a, &b) }).collect();
    println!("Albert algebra, 4 random pairs, entries -3..3: Jordan identity gaps {:?} of 72 coordinates", trials);
    let xa = hermitian(&mut g, 3);
    let (x2, x3) = (jj(&t, &xa, &xa), jj(&t, &xa, &jj(&t, &xa, &xa)));      // 2 x^2 and 4 x^3
    let pw = gaps(&jj(&t, &x2, &x3), &jj(&t, &xa, &jj(&t, &xa, &x3)));   // degree 5: 16 (x^2 o x^3), 16 (x o x^4)
    let tr = (0..3).map(|i| x2[i][i][0]).sum::<i64>() / 2;
    let mut sq: i64 = (0..3).map(|i| xa[i][i][0] * xa[i][i][0]).sum();
    for i in 0..3 { for j in i + 1..3 { sq += 2 * xa[i][j].iter().map(|v| v * v).sum::<i64>() } }
    println!("Albert powers: x^2 o x^3 against x o x^4, gaps {}; trace(x o x) = {}, sum of squares = {}", pw, tr, sq);
    let bad: Vec<usize> = (0..4).map(|_| { let a = hermitian(&mut g, 4); let b = hermitian(&mut g, 4); jordan_gap(&t, &a, &b) }).collect();
    println!("Hermitian 4-by-4 octonion matrices, 4 random pairs: Jordan identity gaps {:?} of 128", bad);
    let s = real(&[[0, 1], [-1, 0]]); let ss = show(&jj(&t, &s, &s), 2); // s o s = -1
    println!("not formally real: s = {:?}, s o s + 1 o 1 = {:?}", show(&s, 1), sub(&ss, &[vec![-1, 0], vec![0, -1]]));
    println!("wrong counts: all 9 entries octonions {}; both triangles counted {}; right {}", 9 * 8, 3 + 6 * 8, 3 + 3 * 8);
    println!("house example: sl(3) has 9 - 1 = {} dimensions; F4, the Albert algebra's symmetry group, has 52 (stated)", 9 - 1);
    assert!(show(&jj(&t, &x, &y), 2) == spin_mat);                  // matrix road = spin road
    assert!(left == right && asl != asr && xy != yx);               // identity holds, association fails
    assert!(gap == vec![0; 6] && quad == vec![-norm, 0, 0, 0, 0, 0]); // u o u = 2a u - N(u) 1
    assert!(dims == vec![6, 9, 15, 27] && trials == vec![0; 4] && pw == 0 && tr == sq);
    assert!(bad.iter().all(|&b| b > 0));                            // 4-by-4 octonion fails
    println!("ALL CHECKS PASS");
}

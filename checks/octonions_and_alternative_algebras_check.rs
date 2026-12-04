// Octonions: doubling the quaternions gives an 8-dimensional real algebra with division that is
// alternative but not associative -- the check behind the card.  Standard library only, integers only.
// An element of the n-th doubling is a list of 2^n integers, on the doubling's own units u0..u(2^n - 1).
// Doubling rule: (a, b)(c, d) = (ac - d'b, da + bc'), where ' is the conjugate.  The octonion units e1..e7
// follow the Fano rule e_i e_(i+1) = e_(i+3), indices mod 7.  Roads: the doubling against the Fano table;
// the inverse from the conjugate against Gauss-Jordan elimination; associating unit triples counted one
// by one against a count from the seven Fano lines.
type V = Vec<i64>;
fn add(x: &V, y: &V) -> V { x.iter().zip(y).map(|(p, q)| p + q).collect() }
fn sub(x: &V, y: &V) -> V { x.iter().zip(y).map(|(p, q)| p - q).collect() }
fn conj(x: &V) -> V { let mut z: V = x.iter().map(|v| -v).collect(); z[0] = x[0]; z }
fn norm(x: &V) -> i64 { x.iter().map(|v| v * v).sum() }
fn scale(k: i64, x: &V) -> V { x.iter().map(|v| k * v).collect() }
fn neg(x: &V) -> V { scale(-1, x) }
fn nz(x: &V) -> bool { x.iter().any(|&v| v != 0) }
fn mulg(x: &V, y: &V, naive: bool) -> V {   // the Cayley-Dickson doubling, applied recursively
    if x.len() == 1 { return vec![x[0] * y[0]]; }
    let h = x.len() / 2;
    let (a, b, c, d) = (x[..h].to_vec(), x[h..].to_vec(), y[..h].to_vec(), y[h..].to_vec());
    let (dc, cc) = if naive { (d.clone(), c.clone()) } else { (conj(&d), conj(&c)) };
    let mut lo = sub(&mulg(&a, &c, naive), &mulg(&dc, &b, naive));
    lo.extend(add(&mulg(&d, &a, naive), &mulg(&b, &cc, naive)));
    lo
}
fn mul(x: &V, y: &V) -> V { mulg(x, y, false) }
fn unit(k: usize, n: usize) -> V { (0..n).map(|i| (i == k) as i64).collect() }
fn table() -> [[(i64, usize); 8]; 8] {
    let mut t = [[(0i64, 0usize); 8]; 8];
    for i in 0..8 { t[0][i] = (1, i); t[i][0] = (1, i); if i > 0 { t[i][i] = (-1, 0); } }
    for i in 1..8usize {
        let (a, b, c) = (i, i % 7 + 1, (i + 2) % 7 + 1);   // (1,2,4), (2,3,5), ..., (7,1,3)
        for (p, q, r) in [(a, b, c), (b, c, a), (c, a, b)] { t[p][q] = (1, r); t[q][p] = (-1, r); }
    }
    t
}
fn fmul(t: &[[(i64, usize); 8]; 8], x: &V, y: &V) -> V {   // product straight from the Fano table
    let mut z = vec![0i64; 8];
    for i in 0..8 { for j in 0..8 { let (s, k) = t[i][j]; z[k] += s * x[i] * y[j]; } }
    z
}
fn fmt(v: &V, e: &str) -> String {
    let mut out = String::new();
    for (k, &c) in v.iter().enumerate() {
        if c == 0 { continue; }
        let mag = if c.abs() != 1 || k == 0 { c.abs().to_string() } else { String::new() };
        out += if out.is_empty() { if c < 0 { "-" } else { "" } } else if c < 0 { " - " } else { " + " };
        out += &mag;
        if k > 0 { out += &format!("{}{}", e, k); }
    }
    if out.is_empty() { "0".to_string() } else { out }
}
fn assoc(x: &V, y: &V, z: &V) -> V { sub(&mul(&mul(x, y), z), &mul(x, &mul(y, z))) }
fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a } else { gcd(b, a % b) } }
struct Rng(u64);
impl Rng {
    fn next(&mut self) -> i64 {   // SplitMix64, mapped to an integer from -3 to 3
        self.0 = self.0.wrapping_add(0x9E3779B97F4A7C15);
        let mut z = self.0;
        z = (z ^ (z >> 30)).wrapping_mul(0xBF58476D1CE4E5B9);
        z = (z ^ (z >> 27)).wrapping_mul(0x94D049BB133111EB);
        ((z ^ (z >> 31)) % 7) as i64 - 3
    }
}
fn main() {
    let mut rng = Rng(20261130);
    println!("1. The doubling, level by level: failures in 100 random triples");
    println!("algebra,dim,commutative,associative,alternative,norm,moufang,artin");
    let mut fails = Vec::new();
    for (name, n) in [("C", 2usize), ("H", 4), ("O", 8), ("S", 16)] {
        let mut f = [0i64; 6];
        for _ in 0..100 {
            let mut v: Vec<V> = (0..3).map(|_| (0..n).map(|_| rng.next()).collect()).collect();
            let (z, y, x) = (v.pop().unwrap(), v.pop().unwrap(), v.pop().unwrap());
            f[0] += (mul(&x, &y) != mul(&y, &x)) as i64;
            f[1] += nz(&assoc(&x, &y, &z)) as i64;
            f[2] += (nz(&assoc(&x, &x, &y)) || nz(&assoc(&y, &x, &x))) as i64;
            f[3] += (norm(&mul(&x, &y)) != norm(&x) * norm(&y)) as i64;
            f[4] += (mul(&z, &mul(&x, &mul(&z, &y))) != mul(&mul(&mul(&z, &x), &z), &y)
                || mul(&x, &mul(&z, &mul(&y, &z))) != mul(&mul(&mul(&x, &z), &y), &z)
                || mul(&mul(&z, &x), &mul(&y, &z)) != mul(&mul(&z, &mul(&x, &y)), &z)) as i64;
            f[5] += nz(&assoc(&mul(&x, &y), &mul(&y, &x), &x)) as i64;   // Artin: words in x and y alone
        }
        println!("{},{},{},{},{},{},{},{}", name, n, f[0], f[1], f[2], f[3], f[4], f[5]);
        fails.push(f);
    }
    assert!(fails[1][1] == 0 && fails[1][0] > 0, "quaternions must be associative, not commutative");
    assert!(fails[2][1] > 0 && fails[2][2..] == [0, 0, 0, 0], "octonions: not associative, but alternative");
    assert!(fails[3][2] > 0 && fails[3][3] > 0 && fails[3][5] > 0, "one more doubling loses the alternative law");
    println!("2. The Fano table against the doubling");
    let t = table();
    let mut f = vec![unit(0, 8), unit(1, 8), unit(2, 8), unit(4, 8)];   // e1, e2, e3 sent to u1, u2, u4
    for (p, q) in [(1, 2), (2, 3), (3, 4), (4, 5)] { let w = mul(&f[p], &f[q]); f.push(w); }
    let phi = |v: &V| -> V { (0..8).map(|i| (0..8).map(|k| v[k] * f[k][i]).sum()).collect() };
    let back = |w: &V| -> V { (0..8).map(|k| (0..8).map(|i| w[i] * f[k][i]).sum()).collect() };
    let mut agree = 0;
    for i in 0..8 { for j in 0..8 { agree += (phi(&fmul(&t, &unit(i, 8), &unit(j, 8))) == mul(&f[i], &f[j])) as i64; } }
    let names: Vec<String> = (1..8).map(|k| format!("e{}={}", k, fmt(&f[k], "u"))).collect();
    println!("Fano units on the doubling's units: {}", names.join(", "));
    println!("unit products agreeing: {} of 64", agree);
    assert!(agree == 64, "the Fano table is the doubled quaternions, relabelled");
    println!("doubling's own labels: u1 u2 = {}", fmt(&mul(&unit(1, 8), &unit(2, 8)), "u"));
    let e: Vec<V> = (0..8).map(|k| unit(k, 8)).collect();
    let l = fmul(&t, &fmul(&t, &e[1], &e[2]), &e[3]);
    let r = fmul(&t, &e[1], &fmul(&t, &e[2], &e[3]));
    println!("(e1 e2) e3 = {} ; e1 (e2 e3) = {}", fmt(&l, "e"), fmt(&r, "e"));
    assert!(l == vec![0, 0, 0, 0, 0, 0, -1, 0] && r == neg(&l));
    let mut same = 0;
    for i in 1..8 { for j in 1..8 { for k in 1..8 {
        same += (fmul(&t, &fmul(&t, &e[i], &e[j]), &e[k]) == fmul(&t, &e[i], &fmul(&t, &e[j], &e[k]))) as i64;
    } } }
    println!("unit triples that associate: {} of 343; regroup with a sign flip: {}", same, 343 - same);
    println!("by the Fano lines: {} with a repeated unit + {} on one line = {}", 343 - 210, 6 * 7, 133 + 6 * 7);
    assert!(same == 343 - 7 * 6 * 5 + 6 * 7, "repeats, plus distinct triples on one Fano line");
    println!("3. The example x = 1 + e1 + 2e2, y = e3");
    let (x, y): (V, V) = (vec![1, 1, 2, 0, 0, 0, 0, 0], e[3].clone());
    let (xy, xx) = (fmul(&t, &x, &y), fmul(&t, &x, &x));
    println!("x y = {} ; x x = {}", fmt(&xy, "e"), fmt(&xx, "e"));
    println!("x (x y) = {} ; (x x) y = {}", fmt(&fmul(&t, &x, &xy), "e"), fmt(&fmul(&t, &xx, &y), "e"));
    let yx = fmul(&t, &y, &x);
    println!("(y x) x = {} ; y (x x) = {}", fmt(&fmul(&t, &yx, &x), "e"), fmt(&fmul(&t, &y, &xx), "e"));
    assert!(fmul(&t, &x, &xy) == fmul(&t, &xx, &y) && fmul(&t, &yx, &x) == fmul(&t, &y, &xx));
    let via = back(&mul(&phi(&x), &mul(&phi(&x), &phi(&y))));
    println!("x (x y) through the doubling = {}", fmt(&via, "e"));
    assert!(via == fmul(&t, &x, &xy));
    println!("|x|^2 = {} ; x xbar = {}", norm(&x), fmt(&fmul(&t, &x, &conj(&x)), "e"));
    let z6 = fmul(&t, &conj(&x), &y);   // z = x^-1 y = xbar y / |x|^2, held as 6 z
    println!("6 z = xbar y = {} ; x (6 z) = {}", fmt(&z6, "e"), fmt(&fmul(&t, &x, &z6), "e"));
    assert!(fmul(&t, &x, &z6) == scale(norm(&x), &y));
    // solve x z = y by elimination
    let mut m: Vec<V> = (0..8).map(|i| (0..9).map(|j| if j < 8 { fmul(&t, &x, &e[j])[i] } else { y[i] }).collect()).collect();
    for c in 0..8 {
        let p = (c..8).find(|&r| m[r][c] != 0).unwrap(); m.swap(c, p);
        for r in 0..8 {
            if r != c && m[r][c] != 0 {
                let (g0, f0) = (m[c][c], m[r][c]);
                m[r] = (0..9).map(|k| g0 * m[r][k] - f0 * m[c][k]).collect();
                let g = m[r].iter().fold(0, |g, &a| gcd(g, a.abs()));
                m[r] = m[r].iter().map(|a| a / g).collect();
            }
        }
    }
    assert!((0..8).all(|i| 6 * m[i][8] % m[i][i] == 0));
    let ge: V = (0..8).map(|i| 6 * m[i][8] / m[i][i]).collect();
    println!("6 z by Gauss-Jordan = {}", fmt(&ge, "e"));
    assert!(ge == z6, "elimination agrees with the conjugate formula");
    println!("4. What breaks");
    let w6 = fmul(&t, &y, &conj(&x));
    println!("wrong side, 6 z = y xbar: {} ; x (6 z) = {}", fmt(&w6, "e"), fmt(&fmul(&t, &x, &w6), "e"));
    let tt = fmul(&t, &conj(&x), &fmul(&t, &xy, &e[4]));
    let six = scale(6, &fmul(&t, &y, &e[4]));
    println!("cancel x past a third unit: xbar((x e3) e4) = {} ; 6 e3 e4 = {}", fmt(&tt, "e"), fmt(&six, "e"));
    assert!(tt != six);
    let w = mulg(&unit(1, 4), &unit(2, 4), true);
    let (p, q) = (add(&unit(0, 4), &w), sub(&unit(0, 4), &w));
    let pq = mulg(&p, &q, true);
    println!("no conjugates: w = u1 u2 = {} ; w w = {} ; (1 + w)(1 - w) = {} ; norms {} vs {}",
        fmt(&w, "u"), fmt(&mulg(&w, &w, true), "u"), fmt(&pq, "u"), norm(&p) * norm(&q), norm(&pq));
    let mut hit = (0, 0, 0);
    'search: for a in 1..16 { for b in a + 1..16 { for c in 1..16 {
        let xs = add(&unit(a, 16), &unit(b, 16));
        if nz(&assoc(&xs, &xs, &unit(c, 16))) { hit = (a, b, c); break 'search; }
    } } }
    let xs = add(&unit(hit.0, 16), &unit(hit.1, 16));
    println!("sedenions: x = u{} + u{}, y = u{}: x(xy) - (xx)y = {}", hit.0, hit.1, hit.2,
        fmt(&neg(&assoc(&xs, &xs, &unit(hit.2, 16))), "u"));
    let s3 = 3f64.sqrt();
    println!("figure,top,210.00,50.00,left,60.00,{:.2},right,360.00,{:.2},centre,210.00,{:.2},radius,{:.2}",
        50.0 + 150.0 * s3, 50.0 + 150.0 * s3, 50.0 + 100.0 * s3, 50.0 * s3);
    println!("ALL CHECKS PASS");
}

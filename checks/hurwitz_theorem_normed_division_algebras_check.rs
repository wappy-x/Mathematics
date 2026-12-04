// Hurwitz's theorem -- the same check as the Python, in Rust.  No crates.
// Every algebra is built by Cayley-Dickson doubling from the real numbers: a
// pair (a, b) times (c, d) is (ac - conj(d) b, d a + b conj(c)).  Entries are
// whole numbers, so every norm comparison below is exact.

fn conj(x: &[i64]) -> Vec<i64> {             // (a, b) -> (conj a, -b), written flat
    let mut out = vec![x[0]];
    out.extend(x[1..].iter().map(|t| -t));
    out
}

fn mul_with(x: &[i64], y: &[i64], sign: i64, bar: bool) -> Vec<i64> { // the doubling rule
    if x.len() == 1 { return vec![x[0] * y[0]]; }
    let h = x.len() / 2;
    let (a, b, c, d) = (&x[..h], &x[h..], &y[..h], &y[h..]);
    let (db, cc) = if bar { (conj(d), conj(c)) } else { (d.to_vec(), c.to_vec()) };
    let (ac, dbb) = (mul(a, c), mul(&db, b));
    let (da, bcc) = (mul(d, a), mul(b, &cc));
    let mut out: Vec<i64> = ac.iter().zip(&dbb).map(|(p, q)| p + sign * q).collect();
    out.extend(da.iter().zip(&bcc).map(|(p, q)| p + q));
    out
}

fn mul(x: &[i64], y: &[i64]) -> Vec<i64> { mul_with(x, y, -1, true) }
fn norm(x: &[i64]) -> i64 { x.iter().map(|t| t * t).sum() }     // N(x): the sum of the squares
fn dot(x: &[i64], y: &[i64]) -> i64 { x.iter().zip(y).map(|(p, q)| p * q).sum() }

fn hamilton(p: &[i64], q: &[i64]) -> Vec<i64> { // road two: i^2 = j^2 = k^2 = -1, ij = k
    vec![p[0]*q[0] - p[1]*q[1] - p[2]*q[2] - p[3]*q[3],
         p[0]*q[1] + p[1]*q[0] + p[2]*q[3] - p[3]*q[2],
         p[0]*q[2] - p[1]*q[3] + p[2]*q[0] + p[3]*q[1],
         p[0]*q[3] + p[1]*q[2] - p[2]*q[1] + p[3]*q[0]]
}

struct Rng(u64);                                // SplitMix64, seed 2026, written out
impl Rng {
    fn entry(&mut self) -> i64 {
        self.0 = self.0.wrapping_add(0x9E3779B97F4A7C15);
        let mut z = self.0;
        z = (z ^ (z >> 30)).wrapping_mul(0xBF58476D1CE4E5B9);
        z = (z ^ (z >> 27)).wrapping_mul(0x94D049BB133111EB);
        ((z ^ (z >> 31)) % 7) as i64 - 3
    }
    fn vec(&mut self, n: usize) -> Vec<i64> { (0..n).map(|_| self.entry()).collect() }
}

fn show(v: &[i64]) -> String {
    format!("[{}]", v.iter().map(|t| t.to_string()).collect::<Vec<_>>().join(", "))
}
fn squares(v: &[i64]) -> String { v.iter().map(|t| (t * t).to_string()).collect::<Vec<_>>().join(" + ") }
fn cat(a: &[i64], b: &[i64]) -> Vec<i64> { [a, b].concat() }
fn unit2(i: usize, j: usize, s: i64) -> Vec<i64> {
    let mut e = vec![0; 16];
    e[i] = 1;
    e[j] = s;
    e
}

fn main() {
    let (x, y) = (vec![1, 1, 1, 1], vec![1, 2, 3, 4]);
    let (q1, q2) = (mul(&x, &y), hamilton(&x, &y));
    println!("Euler: N(x) = {}, N(y) = {}, N(x) N(y) = {}", norm(&x), norm(&y), norm(&x) * norm(&y));
    println!("(1 + i + j + k)(1 + 2i + 3j + 4k) by doubling: {}", show(&q1));
    println!("the same product by Hamilton's rules:           {}", show(&q2));
    println!("squares of the product: {} = {}", squares(&q1), norm(&q1));
    let s4: Vec<i64> = x.iter().zip(&y).map(|(p, q)| p + q).collect();
    println!("<x, y> = (N(x + y) - N(x) - N(y)) / 2 = ({} - {} - {}) / 2 = {}", norm(&s4), norm(&x), norm(&y), dot(&x, &y));
    let (a, b, c, d) = (&x[..2], &x[2..], &y[..2], &y[2..]);
    println!("halves over C: ac = {}, conj(d) b = {}, da = {}, b conj(c) = {}",
             show(&mul(a, c)), show(&mul(&conj(d), b)), show(&mul(d, a)), show(&mul(b, &conj(c))));
    let (bx, by): (Vec<i64>, Vec<i64>) = (vec![1; 8], (1..9).collect());
    let o = mul(&bx, &by);
    println!("Degen: N(x) = {}, N(y) = {}, N(x) N(y) = {}", norm(&bx), norm(&by), norm(&bx) * norm(&by));
    println!("octonion product of (1,...,1) and (1,...,8): {}", show(&o));
    println!("squares of the product: {} = {}", squares(&o), norm(&o));
    let mut three = vec![false; 433];
    for a in 0..13 { for b in 0..13 { for c in 0..13 { three[a * a + b * b + c * c] = true; } } }
    let mut p3 = (i64::MAX, 0, 0);
    for m in 1..41usize { for n in m..41usize {
        if three[m] && three[n] && m * n <= 150 && !three[m * n] && ((m * n) as i64, m, n) < p3 {
            p3 = ((m * n) as i64, m, n);
        }
    } }
    println!("three squares: smallest product of two sums of three squares that is not one: {} x {} = {}, and {} mod 8 = {}",
             p3.1, p3.2, p3.0, p3.0, p3.0 % 8);
    let mut rng = Rng(2026);
    let (mut mism, mut holds, mut assoc) = (0, Vec::new(), Vec::new());
    for n in [1usize, 2, 4, 8, 16] {
        let (mut bn, mut ba, mut bc) = (0, 0, 0);
        for _ in 0..200 {
            let (u, v, w) = (rng.vec(n), rng.vec(n), rng.vec(n));
            if norm(&mul(&u, &v)) != norm(&u) * norm(&v) { bn += 1; }
            if mul(&mul(&u, &v), &w) != mul(&u, &mul(&v, &w)) { ba += 1; }
            if mul(&u, &v) != mul(&v, &u) { bc += 1; }
            if n == 4 && mul(&u, &v) != hamilton(&u, &v) { mism += 1; }
        }
        holds.push((n, bn == 0));
        assoc.push((n, ba == 0));
        println!("dimension {:2}: of 200 random pairs, norm fails {:3}, associativity fails {:3}, commutativity fails {:3}", n, bn, ba, bc);
    }
    println!("doubling and Hamilton's rules disagree on {} of 200 quaternion pairs", mism);
    let works: Vec<i64> = holds.iter().filter(|h| h.1).map(|h| h.0 as i64).collect();
    let rule = (0..4).all(|i| holds[i + 1].1 == assoc[i].1);
    println!("dimensions where the norm multiplies: {}", show(&works));
    println!("the double keeps the norm exactly when the half is associative: {}", if rule { "yes" } else { "no" });
    let (mut fails, mut first) = (0, None);
    for _ in 0..200 {
        let (a, b, c, d) = (rng.vec(8), rng.vec(8), rng.vec(8), rng.vec(8));
        let gap = norm(&mul(&cat(&a, &b), &cat(&c, &d))) - norm(&cat(&a, &b)) * norm(&cat(&c, &d));
        let (l, r) = (mul(&mul(&d, &a), &c), mul(&d, &mul(&a, &c)));
        let ass: Vec<i64> = l.iter().zip(&r).map(|(p, q)| p - q).collect();
        if gap != 2 * dot(&ass, &b) { fails += 1; }
        if first.is_none() { first = Some((gap, 2 * dot(&ass, &b))); }
    }
    let first = first.unwrap();
    println!("sedenion norm gap N(xy) - N(x)N(y) against 2<(da)c - d(ac), b>: first pair {} and {}, failures in 200: {}", first.0, first.1, fails);
    let mut zd = Vec::new();
    for a in 1..16 { for b in a + 1..16 { for c in 1..16 { for d in c + 1..16 { for s in [1, -1] {
        if mul(&unit2(a, b, 1), &unit2(c, d, s)) == vec![0; 16] { zd.push((a, b, c, d, s)); }
    } } } } }
    let (a, b, c, d, s) = zd[0];
    println!("sedenion zero products (u_a + u_b)(u_c +- u_d) = 0: {} found; first (u{} + u{})(u{} {} u{}) = 0, though each side has N = 2",
             zd.len(), a, b, c, if s > 0 { "+" } else { "-" }, d);
    let split = mul_with(&[1, 1], &[1, -1], 1, true);
    let nobar = mul_with(&[0, 1, 1, 0], &[0, 1, 1, 0], -1, false);
    println!("mistake, l^2 = +1 in the doubling: (1 + l)(1 - l) = {}, N = {}, not 2 x 2 = 4", show(&split), norm(&split));
    println!("mistake, conjugates dropped: (i + l)(i + l) = {}, N = {}, not 2 x 2 = 4", show(&nobar), norm(&nobar));
    assert!(q1 == q2 && q1 == vec![-8, 4, 2, 6] && norm(&q1) == 120 && norm(&x) * norm(&y) == 120);
    assert!(norm(&o) == 1632 && norm(&bx) * norm(&by) == 1632 && mism == 0);
    assert!(works == vec![1, 2, 4, 8] && rule && p3 == (15, 3, 5));
    assert!(fails == 0 && first.0 != 0 && !zd.is_empty());
    assert!(norm(&split) == 0 && norm(&nobar) == 8);
    println!("ALL CHECKS PASS");
}

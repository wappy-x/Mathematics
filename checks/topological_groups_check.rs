// Topological groups -- the same check as the Python, in Rust.  No crates.
// Three groups are tested: GL(2,R) (2 by 2 tables with nonzero determinant),
// the 2-adic integers Z_2 kept to 12 binary digits, and the subgroup
// H = Z + sqrt2 Z of the real line.
type Mat = [[f64; 2]; 2];

fn det(a: &Mat) -> f64 { a[0][0] * a[1][1] - a[0][1] * a[1][0] }
fn mul(a: &Mat, b: &Mat) -> Mat {
    let mut c = [[0.0; 2]; 2];
    for i in 0..2 { for j in 0..2 { c[i][j] = a[i][0] * b[0][j] + a[i][1] * b[1][j] } }
    c
}
fn inv(a: &Mat) -> Mat { let d = det(a); [[a[1][1] / d, -a[0][1] / d], [-a[1][0] / d, a[0][0] / d]] }
fn rot(t: f64) -> Mat { [[t.cos(), -t.sin()], [t.sin(), t.cos()]] }
fn big(a: &Mat) -> f64 { a.iter().flatten().fold(0.0, |m, x| m.max(x.abs())) }
fn mix(a: &Mat, b: &Mat, s: f64, t: f64) -> Mat {
    let mut c = [[0.0; 2]; 2];
    for i in 0..2 { for j in 0..2 { c[i][j] = s * a[i][j] + t * b[i][j] } }
    c
}
fn f6(x: f64) -> String { format!("{:.6}", x) }

struct SplitMix(u64);
impl SplitMix {                                // SplitMix64, written out; uniform in [-1, 1)
    fn rand(&mut self) -> f64 {
        self.0 = self.0.wrapping_add(0x9E3779B97F4A7C15);
        let mut z = (self.0 ^ (self.0 >> 30)).wrapping_mul(0xBF58476D1CE4E5B9);
        z = (z ^ (z >> 27)).wrapping_mul(0x94D049BB133111EB);
        ((z ^ (z >> 31)) >> 11) as f64 / 2f64.powi(53) * 2.0 - 1.0
    }
}

const N: u32 = 12;
const M: i64 = 4096;
fn val(x: i64) -> u32 {                        // how many 2s divide x; 0 counts as 12
    let mut x = x.rem_euclid(M);
    if x == 0 { return N }
    let mut v = 0;
    while x % 2 == 0 { x /= 2; v += 1 }
    v
}

fn main() {
    println!("part 1: GL(2,R), split by the sign of the determinant");
    let (g, m): (Mat, Mat) = ([[2.0, 1.0], [1.0, 1.0]], [[0.0, 1.0], [1.0, 0.0]]);
    println!("g = [[2, 1], [1, 1]]: det {:.0}, trace {:.0}; mirror m = [[0, 1], [1, 0]]: det {:.0}", det(&g), g[0][0] + g[1][1], det(&m));
    let (mut lo, mut hi) = (0.0f64, 1.0f64);   // road one: bisection on the straight line g -> m
    for _ in 0..60 {
        let mid = (lo + hi) / 2.0;
        if det(&mix(&g, &m, 1.0 - mid, mid)) > 0.0 { lo = mid } else { hi = mid }
    }
    let root = 1.0 - 1.0 / 2f64.sqrt();
    println!("straight line g -> m hits det 0 at t = {}; road two, 1 - 1/sqrt2 = {}", f6(lo), f6(root));
    let th = g[1][0].atan2(g[0][0]);           // g = rot(th) * r, with r upper triangular
    let r = mul(&rot(-th), &g);
    println!("g = turn by {} rad times [[{}, {}], [{}, {}]]", f6(th), f6(r[0][0]), f6(r[0][1]), f6(r[1][0] + 0.0), f6(r[1][1]));
    let (mut low, mut sl) = (9.0f64, 0.0f64);
    for s in 0..1001 {                         // unwind the turn, slide the triangle to I
        let t = s as f64 / 1000.0;
        let p = mul(&rot((1.0 - t) * th), &[[(1.0 - t) * r[0][0] + t, (1.0 - t) * r[0][1]], [0.0, (1.0 - t) * r[1][1] + t]]);
        low = low.min(det(&p));
        let c = 0.5 / det(&p).sqrt();
        sl = sl.max((det(&mix(&p, &p, c, c)) - 1.0).abs());
    }
    println!("path g -> I through 1001 points: smallest det {}; rescaled to det 1, worst |det - 1| {}", f6(low), f6(sl));
    println!("house example: g in SL(2,R) stretches its geodesic by 2 arccosh(3/2) = {}", f6(2.0 * 1.5f64.acosh()));
    let (mut rng, mut pos, mut agree) = (SplitMix(2026), 0, 0);
    for _ in 0..2000 {                         // cosets of GL+: same piece iff a^-1 b has det > 0
        let a: Mat = [[rng.rand(), rng.rand()], [rng.rand(), rng.rand()]];
        let b: Mat = [[rng.rand(), rng.rand()], [rng.rand(), rng.rand()]];
        if det(&a) > 0.0 { pos += 1 }
        if (det(&mul(&inv(&a), &b)) > 0.0) == ((det(&a) > 0.0) == (det(&b) > 0.0)) { agree += 1 }
    }
    println!("2000 random tables: {} with det > 0, {} with det < 0; a^-1 b in GL+ exactly when signs agree: {} of 2000, so 2 cosets", pos, 2000 - pos, agree);
    let (e0, gi): (Mat, Mat) = ([[1.0, -1.0], [2.0, 1.0]], inv(&g));
    let (d_inv, d_mul) = (big(&mul(&mul(&gi, &e0), &gi)), big(&mix(&mul(&g, &e0), &mul(&e0, &g), 1.0, 1.0)));
    println!("g^-1 = [[{:.0}, {:.0}], [{:.0}, {:.0}]]; slopes from the derivative: inverse {}, square {}", gi[0][0], gi[0][1], gi[1][0], gi[1][1], f6(d_inv), f6(d_mul));
    let mut rates = vec![];
    for (lab, eps) in [("1e-2", 1e-2), ("1e-4", 1e-4), ("1e-6", 1e-6)] {
        let ge = mix(&g, &e0, 1.0, eps);
        let ri = big(&mix(&inv(&ge), &gi, 1.0, -1.0)) / eps;
        let rm = big(&mix(&mul(&ge, &ge), &mul(&g, &g), 1.0, -1.0)) / eps;
        rates.push((ri, rm));
        println!("nudge g by {} * E: inverse moves {} * nudge, square moves {} * nudge", lab, f6(ri), f6(rm));
    }

    println!("part 2: the 2-adic integers Z_2, kept to 12 binary digits (4096 points)");
    let mut counts = vec![];
    for k in 1..5u32 {
        let ball: Vec<i64> = (0..M).filter(|&x| val(x) >= k).collect();   // the ball |x|_2 <= 2^-k
        let mut res: Vec<i64> = (0..M).map(|x| x % (1 << k)).collect();
        res.sort();
        res.dedup();
        counts.push((M as usize / ball.len(), res.len(), 1usize << k));
        println!("ball 2^{} Z_2: {} points, index {}; reduction mod 2^{} takes {} values", k, ball.len(), M as usize / ball.len(), k, res.len());
    }
    let ball: Vec<i64> = (0..M).filter(|&x| val(x) >= 3).collect();
    let mut cosets: Vec<Vec<i64>> = (0..M).map(|y| {
        let mut c: Vec<i64> = ball.iter().map(|b| (y + b) % M).collect();
        c.sort();
        c
    }).collect();
    cosets.sort();
    cosets.dedup();
    let sub = ball.iter().all(|a| ball.iter().all(|b| val(a - b) >= 3));
    let outside: Vec<i64> = (0..M).filter(|&y| val(y) < 3).collect();
    let apart = outside.iter().filter(|&&y| ball.iter().all(|b| val(y + b) < 3)).count();
    println!("2^3 Z_2 closed under subtraction: {}; distinct cosets {}", if sub { "yes" } else { "no" }, cosets.len());
    println!("points outside 2^3 Z_2: {}; each one's own coset misses the ball: {} of {}", outside.len(), apart, outside.len());
    let mut split = 0;
    for x in 0..256i64 {
        for y in x + 1..256 {                  // y in x + 2^v Z_2, not in x + 2^(v+1) Z_2
            let (d, v) = (y - x, val(y - x));
            if d % (1 << v) == 0 && d % (1 << (v + 1)) != 0 { split += 1 }
        }
    }
    println!("pairs below 256 split by the clopen ball x + 2^(v+1) Z_2, v = 2s dividing y - x: {} of {}", split, 256 * 255 / 2);
    println!("sizes |2^j|_2 for j = 4, 8, 11: {}, {}, {}; smallest ball kept, 2^11 Z_2, still has {} points",
             f6(2f64.powi(-4)), f6(2f64.powi(-8)), f6(2f64.powi(-11)), M >> 11);

    println!("part 3: the subgroup H = Z + sqrt2 Z of the real line");
    let s2 = 2f64.sqrt();
    let (mut pell, mut p, mut q): (Vec<(i64, i64)>, i64, i64) = (vec![], 1, 1);
    while q < 20000 { pell.push((p, q)); (p, q) = (p + 2 * q, p + q) }   // road one: Pell steps
    let shown: Vec<(i64, i64)> = pell.iter().copied().filter(|&(_, q)| q <= 408).collect();
    let row = |f: &dyn Fn(f64, f64) -> String| shown.iter().map(|&(p, q)| f(p as f64, q as f64)).collect::<Vec<_>>().join(" ");
    println!("b:             {}", row(&|_, q| format!("{:>8}", q)));
    println!("|b sqrt2 - a|: {}", row(&|p, q| f6((q * s2 - p).abs())));
    println!("1/(a + b s2):  {}", row(&|p, q| f6(1.0 / (p + q * s2))));
    let (mut best, mut records) = (1.0f64, vec![]);   // road two: every n up to 408, keep the records
    for n in 1..409i64 {
        let d = (n as f64 * s2 - (n as f64 * s2).round()).abs();
        if d < best { best = d; records.push(n) }
    }
    println!("brute force over n = 1..408: record holders {:?}, smallest gap {}", records, f6(best));
    let mut near = vec![];
    for rad in [0.01f64, 0.001, 0.0001] {
        let &(p, q) = pell.iter().find(|&&(p, q)| 1.0 / (p as f64 + q as f64 * s2) < rad).unwrap();
        let d = (if p * p - 2 * q * q < 0 { 1.0 } else { -1.0 }) / (p as f64 + q as f64 * s2);
        let k = (0.5 / d).round() as i64;
        let (a, b) = (-k * p, k * q);           // the member a + b sqrt2 that is printed
        near.push(((a * a - 2 * b * b) as f64 / (a as f64 - b as f64 * s2) - 0.5).abs());   // rebuilt from a and b alone
        println!("within {} of 1/2: {} + ({}) sqrt2, off by {:.9}", rad, a, b, near[near.len() - 1]);
    }
    let dz = (-3..4).map(|z: i64| (0.5 - z as f64).abs()).fold(9.0f64, f64::min);
    println!("for contrast, the closed subgroup Z: distance from 1/2 to Z = {}", f6(dz));

    println!("what breaks");
    let yes: Vec<&str> = [0.1f64, 0.01, 0.001].iter().map(|e| if !(-0.5 < e / 2.0 && e / 2.0 <= 0.0) { "yes" } else { "no" }).collect();
    println!("Sorgenfrey line: negation pulls [0, 0.5) back to (-0.5, 0]; d/2 in [0, d) but outside it for d = 0.1, 0.01, 0.001: {}", yes.join(", "));
    println!("R/H: the cosets of 0 and 1/2 come within {:.9}, so no two open sets part them", near[2]);
    println!("Z_2 read as discrete: the ball around 0 of size 2^-11 still holds {} points; true Z_2 holds infinitely many", M >> 11);
    println!("det < 0 piece read as a subgroup: m * m = I has det {:.0}, back in GL+", det(&mul(&m, &m)));
    assert!((lo - root).abs() < 1e-12);                                   // bisection against the formula
    assert!((low - det(&g)).abs() < 1e-12);   // det on the path is concave in t, so its least value is at the ends
    assert!((2.0 * 1.5f64.acosh() - 2.0 * ((3.0 + 5f64.sqrt()) / 2.0).ln()).abs() < 1e-12); // stretch = 2 log(top eigenvalue)
    assert!(agree == 2000 && 900 < pos && pos < 1100);
    assert!((rates[2].0 - d_inv).abs() < 1e-4 && (rates[2].1 - d_mul).abs() < 1e-4);
    assert!(cosets.len() == M as usize / ball.len() && cosets.len() == 8 && sub && apart == outside.len());
    assert!(counts.iter().all(|&(i, r, t)| i == r && r == t) && split == 256 * 255 / 2); // 2-adic size against remainders
    assert!(records == shown.iter().map(|&(_, q)| q).collect::<Vec<i64>>()); // brute force against Pell
    assert!(shown.iter().all(|&(p, q)| ((q as f64 * s2 - p as f64).abs() - 1.0 / (p as f64 + q as f64 * s2)).abs() < 1e-9));
    assert!(near[0] < 0.01 && near[1] < 0.001 && near[2] < 0.0001);
    println!("ALL CHECKS PASS");
}

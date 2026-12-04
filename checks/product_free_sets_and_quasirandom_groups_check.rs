// Product-free sets and quasirandom groups -- the same check as the Python, in
// Rust.  No crates.  Sum-free sets in Z mod n and among ten Fibonacci numbers are
// found by formula, by Erdos's dilation and by exhaustive search.  PSL(2, p) is
// built as 2 by 2 matrices mod p up to sign, and the operator bound behind
// Gowers's theorem is tested by power iteration.
use std::collections::{HashMap, HashSet};
type M = [i64; 4];

fn yn(claim: bool) -> &'static str { if claim { "yes" } else { "no" } }

fn sum_free(s: &[i64], n: i64) -> bool {           // no a + b = c inside s (a = b allowed)
    s.iter().all(|&a| s.iter().all(|&b| !s.contains(&(if n > 0 { (a + b) % n } else { a + b }))))
}

fn best(u: &[i64], n: i64) -> Vec<i64> {           // exhaustive search over every subset
    let mut top: Vec<i64> = Vec::new();
    for mask in 0u32..(1 << u.len()) {
        let s: Vec<i64> = (0..u.len()).filter(|&i| mask >> i & 1 == 1).map(|i| u[i]).collect();
        if s.len() > top.len() && sum_free(&s, n) { top = s }
    }
    top
}

fn middle(n: i64) -> Vec<i64> { (0..n).filter(|&x| n <= 3 * x && 3 * x < 2 * n).collect() }

fn norm(m: M, p: i64) -> M {                       // a matrix and its negative are one element
    let neg = [(-m[0]).rem_euclid(p), (-m[1]).rem_euclid(p), (-m[2]).rem_euclid(p), (-m[3]).rem_euclid(p)];
    if m < neg { m } else { neg }
}

fn mul(x: M, y: M, p: i64) -> M {
    let [a, b, c, d] = x; let [e, f, g, h] = y;
    norm([(a*e + b*g) % p, (a*f + b*h) % p, (c*e + d*g) % p, (c*f + d*h) % p], p)
}

fn psl(p: i64) -> Vec<M> {                         // every determinant-1 matrix mod p, up to sign
    let mut s = HashSet::new();
    for a in 0..p { for b in 0..p { for c in 0..p { for d in 0..p {
        if (a*d - b*c).rem_euclid(p) == 1 { s.insert(norm([a, b, c, d], p)); }
    }}}}
    let mut v: Vec<M> = s.into_iter().collect();
    v.sort();
    v
}

fn inv(x: M, p: i64) -> M { norm([x[3], (-x[1]).rem_euclid(p), (-x[2]).rem_euclid(p), x[0]], p) }

fn top_ratio(n: usize, diff: &[Vec<usize>], ind: &[i64]) -> (f64, i64) {  // top eigenvalue of K K^T over its trace
    let size: i64 = ind.iter().sum();
    let f: Vec<i64> = (0..n).map(|i| n as i64 * ind[i] - size).collect();   // f = n 1_A - |A|, mean 0
    let k: Vec<Vec<f64>> = (0..n).map(|x| (0..n).map(|z| f[diff[x][z]] as f64).collect()).collect();
    let mut v: Vec<f64> = (0..n).map(|i| 1.0 + ((i * 37) % 101) as f64).collect();
    let mut lam = 0.0;
    for _ in 0..200 {                              // power iteration on v -> K (K^T v)
        let w: Vec<f64> = (0..n).map(|z| (0..n).map(|x| k[x][z] * v[x]).sum()).collect();
        let u: Vec<f64> = (0..n).map(|x| (0..n).map(|z| k[x][z] * w[z]).sum()).collect();
        lam = w.iter().map(|a| a * a).sum::<f64>() / v.iter().map(|a| a * a).sum::<f64>();
        let s = u.iter().map(|a| a * a).sum::<f64>().sqrt();
        v = u.iter().map(|a| a / s).collect();
    }
    let trace = n as f64 * f.iter().map(|a| (a * a) as f64).sum::<f64>();
    let tr = (0..n).map(|x| (0..n).map(|z| f[diff[x][z]] * f[diff[x][z]]).sum::<i64>()).sum::<i64>();  // trace of K^T K, entry by entry
    (lam / trace, tr)
}

fn combos(lo: i64, hi: i64, len: usize, target: i64, cur: &mut Vec<i64>, out: &mut Vec<Vec<i64>>) {
    if cur.len() == len { if target == 0 { out.push(cur.clone()) } return }
    for d in lo..hi { if d * d <= target { cur.push(d); combos(d, hi, len, target - d * d, cur, out); cur.pop(); } }
}

fn commas(x: f64, places: usize) -> String {       // thousands commas, as Python's {:,.1f}
    let s = format!("{:.*}", places, x);
    let (int, frac) = match s.find('.') { Some(i) => (&s[..i], &s[i..]), None => (&s[..], "") };
    let mut out = String::new();
    for (i, ch) in int.chars().enumerate() {
        if i > 0 && (int.len() - i) % 3 == 0 { out.push(',') }
        out.push(ch);
    }
    out + frac
}

fn modinv(a: i64, p: i64) -> i64 { (1..p).find(|&b| a * b % p == 1).unwrap() }

fn main() {
    let z9 = middle(9);
    let sums: Vec<String> = z9.iter().flat_map(|&a| z9.iter().filter(move |&&b| a <= b)
        .map(move |&b| format!("{}+{}={}", a, b, (a + b) % 9))).collect();
    println!("Z mod 9 middle third {:?}: sums {}; sum-free {}; 3/9 = {:.1}%", z9, sums.join(", "),
             yn(sum_free(&z9, 9)), 100.0 * z9.len() as f64 / 9.0);
    let rows: Vec<(i64, usize, usize)> = (4..13).map(|n| (n, middle(n).len(),
        best(&(0..n).collect::<Vec<i64>>(), n).len())).collect();
    let r: Vec<String> = rows.iter().map(|(n, a, b)| format!("{}: {}, {}", n, a, b)).collect();
    println!("n, middle third, exhaustive best: {}", r.join("; "));
    let (bset, p, k): (Vec<i64>, i64, i64) = (vec![1, 2, 3, 5, 8, 13, 21, 34, 55, 89], 101, 33);
    let in_block = |v: i64| k + 1 <= v && v <= 2 * k + 1;
    let counts: Vec<usize> = (1..p).map(|x| bset.iter().filter(|&&b| in_block(x * b % p)).count()).collect();
    let total: usize = counts.iter().sum();
    let top = *counts.iter().max().unwrap();
    let xb = counts.iter().position(|&c| c == top).unwrap() as i64 + 1;
    let a: Vec<i64> = bset.iter().copied().filter(|&b| in_block(xb * b % p)).collect();
    println!("Erdos on {:?} with p = {}, block {}..{}: counts for x = 1..100 total {}", bset, p, k + 1, 2 * k + 1, total);
    println!("average {}/{} = {} > 10/3; best count {}, first at x = {}, keeps {:?}, sum-free {}",
             total, p - 1, total as f64 / (p - 1) as f64, top, xb, a, yn(sum_free(&a, 0)));
    let bb = best(&bset, 0);
    println!("exhaustive best subset of the ten: {:?}, size {}", bb, bb.len());
    let perms: Vec<[usize; 4]> = (0..256).map(|i| [i & 3, i >> 2 & 3, i >> 4 & 3, i >> 6 & 3])
        .filter(|q| (0..4).all(|a| (0..a).all(|b| q[a] != q[b]))).collect();    // S4, house example
    let odd: Vec<[usize; 4]> = perms.iter().copied()
        .filter(|q| (0..4).map(|a| (0..a).filter(|&b| q[b] > q[a]).count()).sum::<usize>() % 2 == 1).collect();
    let pf4 = odd.iter().all(|x| odd.iter().all(|y| !odd.contains(&[x[y[0]], x[y[1]], x[y[2]], x[y[3]]])));
    println!("S4: {} odd permutations of {}, product-free {}", odd.len(), perms.len(), yn(pf4));
    let m97 = middle(97);
    let c97: usize = (1..97).map(|x| bset.iter().filter(|&&b| m97.contains(&(x * b % 97))).count()).sum();
    for p in [5i64, 7] {
        let g = psl(p); let n = g.len();
        let idx: HashMap<M, usize> = g.iter().enumerate().map(|(i, &x)| (x, i)).collect();
        let classes: HashSet<Vec<M>> = g.iter().map(|&x| {
            let mut c: Vec<M> = g.iter().map(|&h| mul(mul(h, x, p), inv(h, p), p)).collect();
            c.sort(); c.dedup(); c }).collect();
        let lo = std::cmp::max(2, (p - 1) / 2);
        let mut sols: Vec<Vec<i64>> = Vec::new();
        let hi = (1..).find(|&d: &i64| d * d > n as i64).unwrap();
        combos(lo, hi, classes.len() - 1, n as i64 - 1, &mut Vec::new(), &mut sols);
        let coset: Vec<M> = g.iter().filter(|x| x[2] == 0).map(|&b| mul([0, p - 1, 1, 0], b, p)).collect();
        let pf = coset.iter().all(|&x| coset.iter().all(|&y| !coset.contains(&mul(x, y, p))));
        let diff: Vec<Vec<usize>> = (0..n).map(|x| (0..n).map(|z| idx[&mul(g[x], inv(g[z], p), p)]).collect()).collect();
        let ind: Vec<i64> = g.iter().map(|x| coset.contains(x) as i64).collect();
        let (ratio, tr) = top_ratio(n, &diff, &ind);
        let m_min = *sols.iter().map(|s| s.iter().min().unwrap()).min().unwrap();
        println!("PSL(2,{}): order {} = p(p^2-1)/2 = {}; {} classes; degree lists {:?}",
                 p, n, p * (p * p - 1) / 2, classes.len(), sols);
        println!("  coset of the upper-triangular subgroup: {} = {}/{}, product-free {}; top/trace {:.4}, 1/m {:.4}",
                 coset.len(), n, p + 1, yn(pf), ratio, 1.0 / sols[0].iter().min().copied().unwrap() as f64);
        assert!(n as i64 == p * (p * p - 1) / 2 && pf && coset.len() as i64 * (p + 1) == n as i64);
        let a: i64 = ind.iter().sum(); assert!(tr == (n * n) as i64 * a * (n as i64 - a));   // Step 4's trace, f scaled by n
        assert!(ratio <= 1.0 / m_min as f64 + 1e-9);
        if p == 5 { assert!(sols == vec![vec![3, 3, 4, 5]]) }             // A5: m = 3
    }
    let zdiff: Vec<Vec<usize>> = (0..9).map(|x: i64| (0..9).map(|z: i64| (x - z).rem_euclid(9) as usize).collect()).collect();
    let (zr, _) = top_ratio(9, &zdiff, &(0..9).map(|x| z9.contains(&x) as i64).collect::<Vec<i64>>());
    let four = 81.0 * (1.0 + 2.0 * (2.0 * std::f64::consts::PI / 9.0).cos()).powi(2) / (9.0 * (3.0 * 36.0 + 6.0 * 9.0));
    println!("Z mod 9 middle third: top/trace {:.4} by iteration, {:.4} by Fourier; m = 1", zr, four);
    let p = 101;
    let uni = (1..p).all(|a| { let ai = modinv(a, p);
        mul(mul([a, 0, 0, ai], [1, 1, 0, 1], p), [ai, 0, 0, a], p) == norm([1, a * a % p, 0, 1], p) });
    let sq = (1..p).map(|a| a * a % p).collect::<HashSet<i64>>().len();
    println!("PSL(2,101): t u t^-1 = u^(a^2) for all a: {}; distinct a^2 mod 101: {}", yn(uni), sq);
    println!("p, order, m >= (p-1)/2, cap n/m^(1/3), share; exact m (quoted) and cap; coset n/(p+1)");
    for p in [5i64, 7, 101, 1009, 10007] {
        let (n, m) = (p * (p * p - 1) / 2, (p - 1) / 2);
        let me = if p % 4 == 1 { m + 1 } else { m };
        let cube = |x: i64| (x as f64).powf(1.0 / 3.0);
        println!("{}: {}, {}, {}, {:.1}%; {}, {}; {} ({:.2}%)", p, commas(n as f64, 0), m,
                 commas(n as f64 / cube(m), 1), 100.0 / cube(m), me, commas(n as f64 / cube(me), 1),
                 commas((n / (p + 1)) as f64, 0), 100.0 / (p + 1) as f64);
    }
    println!("mistake 1, closed middle third [3, 4, 5, 6] in Z mod 9: sum-free {}", yn(sum_free(&[3, 4, 5, 6], 9)));
    println!("mistake 2, middle third of Z mod 10: {}; odd residues [1, 3, 5, 7, 9] sum-free {}",
             middle(10).len(), yn(sum_free(&[1, 3, 5, 7, 9], 10)));
    println!("mistake 3, Gowers on Z mod 9 with m = 1: cap 9 / 1 = {:.1}, the whole group", 9.0 / 1f64.powf(1.0 / 3.0));
    println!("mistake 4, prime 97 = 3*32 + 1: average {}/96 = {:.4}, exactly a third", c97, c97 as f64 / 96.0);
    assert!(best(&(0..9).collect::<Vec<i64>>(), 9).len() == 3 && sum_free(&z9, 9) && !sum_free(&[3, 4, 5, 6], 9));
    assert!(total == bset.len() * (k as usize + 1) && sum_free(&(1..101).filter(|&v| in_block(v)).collect::<Vec<i64>>(), 101)
            && sum_free(&a, 0) && 3 * a.len() > bset.len());
    assert!(bb.len() == 7 && rows[6] == (10, 3, 5));    // exhaustive search beats both
    assert!((zr - four).abs() < 1e-9 && uni && sq == 50); // iteration meets Fourier exactly
    assert!(pf4 && 2 * odd.len() == perms.len() && perms.len() == 24);
    println!("ALL CHECKS PASS");
}

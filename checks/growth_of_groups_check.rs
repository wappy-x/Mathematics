// Growth of groups -- the same check as the Python, in Rust.  No crates.
// Every ball is counted by breadth-first search on the Cayley graph: start at the
// identity, multiply on one generator at a time, keep each element the first time
// it appears.  The counts are then met by formulas, boxes and recurrences.
use std::collections::HashMap;
use std::hash::Hash;

fn balls<T: Copy + Eq + Hash>(gens: &[T], mul: fn(T, T) -> T, e: T, big_n: usize)
    -> (Vec<i64>, HashMap<T, usize>) {   // sizes of the balls of radius 0..N, and word lengths
    let mut length: HashMap<T, usize> = HashMap::new();
    length.insert(e, 0);
    let (mut front, mut sizes) = (vec![e], vec![1i64]);
    for n in 1..=big_n {
        let mut new = Vec::new();
        for &g in &front {
            for &s in gens {
                let h = mul(g, s);
                if !length.contains_key(&h) { length.insert(h, n); new.push(h); }
            }
        }
        sizes.push(sizes[n - 1] + new.len() as i64);
        front = new;
    }
    (sizes, length)
}

type M2 = (i64, i64, i64, i64);           // 2-by-2 integer matrices, stored row by row
type H3 = (i64, i64, i64);                // [[1,a,c],[0,1,b],[0,0,1]] stored as (a, b, c)
fn add(p: (i64, i64), q: (i64, i64)) -> (i64, i64) { (p.0 + q.0, p.1 + q.1) }
fn mat(p: M2, q: M2) -> M2 {
    (p.0 * q.0 + p.1 * q.2, p.0 * q.1 + p.1 * q.3, p.2 * q.0 + p.3 * q.2, p.2 * q.1 + p.3 * q.3)
}
fn heis(p: H3, q: H3) -> H3 { (p.0 + q.0, p.1 + q.1, p.2 + q.2 + p.0 * q.1) }
fn hinv(p: H3) -> H3 { (-p.0, -p.1, -p.2 + p.0 * p.1) }
fn hcomm(g: H3, h: H3) -> H3 { heis(heis(g, h), heis(hinv(g), hinv(h))) }
fn dih(p: (i64, i64), q: (i64, i64)) -> (i64, i64) { (p.0 * q.0, p.0 * q.1 + p.1) } // x -> sign*x + shift
fn dinv(p: (i64, i64)) -> (i64, i64) { (p.0, -p.0 * p.1) }
fn dcomm(g: (i64, i64), h: (i64, i64)) -> (i64, i64) { dih(dih(g, h), dih(dinv(g), dinv(h))) }
fn show<T: ToString>(v: &[T]) -> String { v.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(", ") }
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn boxsize(m: i64) -> i64 { (2 * m + 1) * (2 * m + 1) * (2 * m * m + 1) }
fn rank(vs: &[H3]) -> usize {            // rank of integer vectors (a, b, c), by exact elimination
    let mut rows: Vec<[i64; 3]> = vs.iter().map(|v| [v.0, v.1, v.2]).filter(|v| v.iter().any(|&x| x != 0)).collect();
    let mut r = 0;
    for j in 0..3 {
        if let Some(p) = (r..rows.len()).find(|&i| rows[i][j] != 0) {
            rows.swap(r, p);
            let piv = rows[r];
            for i in r + 1..rows.len() { let f = rows[i][j]; for k in 0..3 { rows[i][k] = rows[i][k] * piv[j] - piv[k] * f; } }
            r += 1;
        }
    }
    r
}

fn main() {
    let i2: M2 = (1, 0, 0, 1);
    let (z2, _) = balls(&[(1, 0), (-1, 0), (0, 1), (0, -1)], add, (0, 0), 12);
    let (hexa, _) = balls(&[(1, 0), (-1, 0), (0, 1), (0, -1), (1, 1), (-1, -1)], add, (0, 0), 12);
    let diamond: Vec<i64> = (0..13i64).map(|n| (-n..=n).map(|x: i64| (-n..=n)
        .filter(|y: &i64| x.abs() + y.abs() <= n).count() as i64).sum()).collect();
    let fg: [M2; 4] = [(1, 2, 0, 1), (1, -2, 0, 1), (1, 0, 2, 1), (1, 0, -2, 1)];
    let (f2, _) = balls(&fg, mat, i2, 12);
    let ab = mat(fg[0], fg[2]);
    let (f2x, _) = balls(&[fg[0], fg[1], fg[2], fg[3], ab, (ab.3, -ab.1, -ab.2, ab.0)], mat, i2, 8);
    let (hz, hlen) = balls(&[(1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0)], heis, (0, 0, 0), 12);
    let (sl, _) = balls(&[(0, -1, 1, 0), (0, 1, -1, 0), (1, 1, 0, 1), (1, -1, 0, 1)], mat, i2, 14);
    let (dinf, _) = balls(&[(-1, 0), (-1, 1)], dih, (1, 0), 12);
    let form = |f: &dyn Fn(i64) -> i64, k: i64| (0..k).map(|n| f(n)).collect::<Vec<i64>>();

    println!("Z2, steps (+-1,0),(0,+-1), balls n = 0..12: {}", show(&z2));
    let z2f = form(&|n| 2 * n * n + 2 * n + 1, 13);
    println!("  formula 2n^2+2n+1: {}; points with |x|+|y| <= n: {}", yn(z2 == z2f), yn(z2 == diamond));
    println!("Z2, add the steps +-(1,1), balls n = 0..12: {}", show(&hexa));
    let sand = (0..13).all(|n| z2[n] <= hexa[n] && (n > 6 || hexa[n] <= z2[2 * n]));
    let hexf = form(&|n| 3 * n * n + 3 * n + 1, 13);
    println!("  formula 3n^2+3n+1: {}; old(n) <= new(n) <= old(2n): {}, at n = 6: {} <= {} <= {}",
             yn(hexa == hexf), yn(sand), z2[6], hexa[6], z2[12]);
    println!("F2 as the matrices [[1,2],[0,1]], [[1,0],[2,1]], balls n = 0..12: {}", show(&f2));
    let f2f = form(&|n| 2 * 3i64.pow(n as u32) - 1, 13);
    let rec = (2..13).all(|n| f2[n] == 4 * f2[n - 1] - 3 * f2[n - 2]);
    println!("  formula 2*3^n-1: {}; recurrence b(n) = 4b(n-1) - 3b(n-2), roots 3 and 1: {}", yn(f2 == f2f), yn(rec));
    println!("F2, add the letter ab, balls n = 0..8: {}", show(&f2x));
    let f2xf = form(&|n| 2i64.pow(2 * n as u32 + 1) - 1, 9);
    println!("  ratio b(8)/b(7) {:.6} (rate 4, was 3); formula 2^(2n+1)-1: {}",
             f2x[8] as f64 / f2x[7] as f64, yn(f2x == f2xf));
    println!("Heisenberg group, generators x, y, balls n = 0..12: {}", show(&hz));
    let upper = hlen.iter().all(|(p, &l)| { let l = l as i64;
        p.0.abs() <= l && p.1.abs() <= l && p.2.abs() <= l * l / 4 });
    let mut lower = true;
    for n in 0..13usize {
        let m = (n / 4) as i64;
        for a in -m..=m { for b in -m..=m { for c in -m * m..=m * m {
            if *hlen.get(&(a, b, c)).unwrap_or(&99) > n { lower = false; }
        } } }
    }
    println!("  ball n inside the box |a|,|b| <= n, |c| <= n^2/4: {}; box m = floor(n/4), |c| <= m^2, inside ball n: {}",
             yn(upper), yn(lower));
    let cmax = hlen.keys().map(|p| p.2.abs()).max().unwrap();
    println!("  n = 12: box(3) {} <= ball {} <= box(12) {}; largest |c| in the ball {}", boxsize(3), hz[12], boxsize(12), cmax);
    let zl: Vec<usize> = [1, 4, 9].iter().map(|&k| hlen[&(0, 0, k)]).collect();
    println!("  word length of z^1, z^4, z^9 (z = [x, y]): {}", show(&zl));
    let (x, y): (H3, H3) = ((1, 0, 0), (0, 1, 0));
    let z = hcomm(x, y);
    let ball2: Vec<H3> = hlen.iter().filter(|(_, &l)| l <= 2).map(|(p, _)| *p).collect(); // the layers, from commutators in the ball
    let mut lay2: Vec<H3> = ball2.iter().flat_map(|&g| ball2.iter().map(move |&h| hcomm(g, h))).collect(); // generators of G_2 = [G, G]
    lay2.sort(); lay2.dedup();
    let lay3: Vec<H3> = ball2.iter().flat_map(|&g| lay2.iter().map(move |&h| hcomm(g, h))).collect(); // generators of G_3 = [G, G_2]
    let (r2, r3) = (rank(&lay2), rank(&lay3));
    let r1 = rank(&[lay2.clone(), ball2.clone()].concat()) - r2; // rank of G / G_2
    let deg = 1 * r1 + 2 * r2;
    println!("  [x, y] = {:?}; [x, z] = {:?}; [y, z] = {:?}", z, hcomm(x, z), hcomm(y, z));
    println!("  layer ranks from commutators in the ball of radius 2: r1 = {}, r2 = {}, r3 = {}", r1, r2, r3);
    println!("  Bass-Guivarc'h: 1 x {} + 2 x {} = {}", r1, r2, deg);
    println!("doubling exponent log2(b(n)/b(n/2)):   n = 4     n = 8    n = 12");
    for (name, b) in [("Z2", &z2), ("Heisenberg", &hz), ("F2", &f2)] {
        let row: String = [4, 8, 12].iter().map(|&n| format!("{:10.6}", (b[n] as f64 / b[n / 2] as f64).log2())).collect();
        println!("  {:<12}{}", name, row);
    }
    let sph: Vec<i64> = (1..15).map(|n| sl[n] - sl[n - 1]).collect();
    println!("SL(2,Z), generators S, T and inverses, balls n = 0..14: {}", show(&sl));
    println!("  spheres n = 1..14: {}", show(&sph));
    let fib = (4..14).all(|k| sph[k] == sph[k - 1] + sph[k - 2]);
    let (ratio, phi) = (sph[13] as f64 / sph[12] as f64, (1.0 + 5f64.sqrt()) / 2.0);
    println!("  each sphere from n = 5 is the sum of the two before: {}; s(14)/s(13) = {:.6}, golden ratio {:.6}",
             yn(fib), ratio, phi);
    let fol = |b: &Vec<i64>| (b[12] - b[11]) as f64 / b[12] as f64;
    println!("sphere over ball at the last radius, a Folner test: Z2 {:.6}, Heisenberg {:.6}, F2 {:.6}",
             fol(&z2), fol(&hz), fol(&f2));
    println!("chart, log10 of ball size n = 0..12");
    for (name, b) in [("Z2", &z2), ("Heisenberg", &hz), ("F2", &f2)] {
        let row: Vec<String> = b.iter().map(|&v| format!("{:.2}", (v as f64).log10())).collect();
        println!("  {:<12}{}", name, row.join(", "));
    }
    let (s, t) = ((-1i64, 0i64), (-1i64, 1i64)); // two reflections of the line: x -> -x, x -> 1 - x
    let (mut chain, mut g) = (Vec::new(), t);
    for _ in 0..4 { g = dcomm(s, g); chain.push(g.1); }
    println!("infinite dihedral group, balls n = 0..12: {}", show(&dinf));
    let dfm = form(&|n| 2 * n + 1, 13);
    println!("  formula 2n+1: {}; [s,t], [s,[s,t]], ... shift by {}: never the identity", yn(dinf == dfm), show(&chain));
    println!("mistake: words of length <= 10 in Z2 {}, elements {}", (4i64.pow(11) - 1) / 3, z2[10]);
    println!("mistake: generators of the Heisenberg group {}, its degree {}", r1, deg);
    let (mut lo, mut hi) = (2.0f64, 3.0f64); // X0: the root of X^3 - X^2 - 2X - 4 between 2 and 3, by bisection
    for _ in 0..60 {
        let mid = (lo + hi) / 2.0;
        if mid * mid * mid - mid * mid - 2.0 * mid - 4.0 < 0.0 { lo = mid; } else { hi = mid; }
    }
    let alpha = 2f64.ln() / lo.ln();
    println!("Grigorchuk's upper exponent log 31 / log 32 = {:.6}; exponent proved in 2020, log 2 / log X0 with X0^3 - X0^2 - 2 X0 - 4 = 0: {:.6}",
             31f64.ln() / 32f64.ln(), alpha);
    assert!(z2 == diamond && z2 == z2f);                              // search = lattice count
    assert!(sand && hexa == hexf);                                    // change of generators
    assert!(f2 == f2f);                                               // matrices = reduced words
    assert!(upper && lower && hz[12] > boxsize(3) && hz[12] < boxsize(12)); // the box sandwich
    assert!(z == (0, 0, 1) && hcomm(x, z) == (0, 0, 0) && hcomm(y, z) == (0, 0, 0));
    assert!((r1, r2, r3) == (2, 1, 0));                               // two layers, ranks 2 and 1
    assert!(((hz[12] as f64 / hz[6] as f64).log2() - deg as f64).abs() < 0.15); // degree 4, two ways
    assert!(fib && (ratio - phi).abs() < 1e-5);                       // SL(2,Z) grows like phi^n
    assert!(dinf == dfm && chain.iter().all(|&c| c != 0));
    assert!((alpha - 0.7674).abs() < 1e-4);                           // the value stated in the 2020 paper
    println!("ALL CHECKS PASS");
}

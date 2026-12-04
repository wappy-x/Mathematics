// Braid groups -- the same check as the Python, in Rust.  No crates.
// A Laurent polynomial in t is a map {power: whole-number coefficient}; a matrix is
// a list of rows; a braid word is a list of letters, i standing for sigma_i.
use std::collections::{BTreeMap, BTreeSet};
use std::f64::consts::PI;
type P = BTreeMap<i32, i64>;
type M = Vec<Vec<P>>;

fn poly(t: &[(i32, i64)]) -> P { t.iter().cloned().filter(|x| x.1 != 0).collect() }
fn padd(p: &P, q: &P) -> P {
    let mut r = p.clone();
    for (e, c) in q { *r.entry(*e).or_insert(0) += c }
    r.into_iter().filter(|x| x.1 != 0).collect()
}
fn pneg(p: &P) -> P { p.iter().map(|(e, c)| (*e, -c)).collect() }
fn pmul(p: &P, q: &P) -> P {
    let mut r = P::new();
    for (e, c) in p { for (f, d) in q { *r.entry(e + f).or_insert(0) += c * d } }
    r.into_iter().filter(|x| x.1 != 0).collect()
}
fn mmul(m: &M, n: &M) -> M {
    m.iter().map(|row| (0..n[0].len()).map(|j| {
        (0..n.len()).fold(P::new(), |s, k| padd(&s, &pmul(&row[k], &n[k][j])))
    }).collect()).collect()
}
fn show(p: &P) -> String {
    if p.is_empty() { return "0".to_string() }
    let mut s = String::new();
    for (&e, &c) in p {
        let x = if e == 0 { String::new() } else if e == 1 { "t".to_string() } else { format!("t^{}", e) };
        let mag = if c.abs() != 1 || x.is_empty() { c.abs().to_string() } else { String::new() };
        s += &format!("{}{}{} ", if c < 0 { "- " } else { "+ " }, mag, x);
    }
    let s = s.trim_end().to_string();
    if s.starts_with('+') { s[2..].to_string() } else { format!("-{}", &s[2..]) }
}
fn mshow(m: &M) -> String {
    let rows: Vec<String> = m.iter().map(|r| format!("[{}]", r.iter().map(show).collect::<Vec<_>>().join(", "))).collect();
    format!("[{}]", rows.join(", "))
}
fn at(m: &M, t: i64) -> Vec<Vec<i64>> {
    m.iter().map(|r| r.iter().map(|p| p.iter().map(|(e, c)| c * t.pow(*e as u32)).sum()).collect()).collect()
}
fn ident(n: usize) -> M { (0..n).map(|i| (0..n).map(|j| if i == j { poly(&[(0, 1)]) } else { P::new() }).collect()).collect() }
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }

fn red_gen(i: usize) -> M {                                     // reduced Burau of B_3
    let (one, t, nt, z) = (poly(&[(0, 1)]), poly(&[(1, 1)]), poly(&[(1, -1)]), P::new());
    if i == 1 { vec![vec![nt, one.clone()], vec![z, one]] } else { vec![vec![one, z], vec![t, nt]] }
}
fn burau(i: usize, n: usize) -> M {                             // unreduced Burau of B_n
    let mut m = ident(n);
    m[i - 1][i - 1] = poly(&[(0, 1), (1, -1)]); m[i - 1][i] = poly(&[(1, 1)]);
    m[i][i - 1] = poly(&[(0, 1)]); m[i][i] = P::new();
    m
}
fn red(w: &[usize]) -> M { w.iter().fold(ident(2), |m, &i| mmul(&m, &red_gen(i))) }
fn b4(w: &[usize]) -> M { w.iter().fold(ident(4), |m, &i| mmul(&m, &burau(i, 4))) }
fn perm(w: &[usize], n: usize) -> Vec<usize> {                  // where each strand ends: the map to S_n
    let mut p: Vec<usize> = (1..=n).collect();
    for &i in w { p.swap(i - 1, i) } p
}
fn rep(w: &[usize], k: usize) -> Vec<usize> { w.iter().cycle().take(w.len() * k).cloned().collect() }

fn fred(w: Vec<i32>) -> Vec<i32> {                              // free reduction of a word in a_1, a_2, ...
    let mut out: Vec<i32> = Vec::new();
    for x in w { if out.last() == Some(&-x) { out.pop(); } else { out.push(x) } } out
}
fn artin(word: &[usize], n: usize) -> Vec<Vec<i32>> {           // Artin's action on the free group F_n
    let mut img: Vec<Vec<i32>> = (0..=n as i32).map(|g| vec![g]).collect();
    for &i in word {
        let mut a: Vec<Vec<i32>> = (0..=n as i32).map(|g| vec![g]).collect();
        a[i] = vec![i as i32, i as i32 + 1, -(i as i32)]; a[i + 1] = vec![i as i32];
        let sub = |x: i32| -> Vec<i32> { if x > 0 { img[x as usize].clone() } else { img[(-x) as usize].iter().rev().map(|y| -y).collect() } };
        img = (0..=n).map(|g| fred(a[g].iter().flat_map(|&x| sub(x)).collect())).collect();
    }
    img
}

fn motion(th: f64) -> [(f64, f64); 3] {                         // three points in the plane at angle th
    [(-th.cos(), -th.sin()), (0.3 * th.sin(), 0.0), (th.cos(), th.sin())]
}
fn sorted_by_x(pts: &[(f64, f64); 3]) -> Vec<usize> {
    let mut o = vec![0, 1, 2];
    o.sort_by(|&a, &b| pts[a].0.partial_cmp(&pts[b].0).unwrap()); o
}
fn read_braid(turn: f64) -> (Vec<i64>, Vec<usize>) {           // a loop of points -> a braid word
    let (steps, mut word, mut order) = (3600, Vec::new(), sorted_by_x(&motion(0.0)));
    for s in 1..=steps {
        let pts = motion(turn * s as f64 / steps as f64);
        let new = sorted_by_x(&pts);
        let diff: Vec<usize> = (0..3).filter(|&i| new[i] != order[i]).collect();
        assert!(diff.len() == 0 || diff.len() == 2);
        if !diff.is_empty() {                                   // right: the point moving right
            let (i, right, left) = (diff[0], order[diff[0]], order[diff[0] + 1]);
            word.push((i as i64 + 1) * if pts[right].1 < pts[left].1 { 1 } else { -1 });
        }
        order = new;
    }
    (word, order.iter().map(|k| k + 1).collect())
}

fn alexander(m: &M, n: i32) -> P {                              // det(I - M) (1 - t) / (1 - t^n)
    let id = ident(m.len());
    let a: M = (0..m.len()).map(|i| (0..m.len()).map(|j| padd(&id[i][j], &pneg(&m[i][j]))).collect()).collect();
    let d = if m.len() == 1 { a[0][0].clone() } else { padd(&pmul(&a[0][0], &a[1][1]), &pmul(&a[0][1], &pneg(&a[1][0]))) };
    let p = pmul(&d, &poly(&[(0, 1), (1, -1)]));
    let mut q = P::new();
    for k in 0..=(*p.keys().max().unwrap() - n) { let v = p.get(&k).unwrap_or(&0) + q.get(&(k - n)).unwrap_or(&0); q.insert(k, v); }
    let q: P = q.into_iter().filter(|x| x.1 != 0).collect();
    let q: P = q.iter().map(|(e, c)| (e - q.keys().min().unwrap(), *c)).collect();
    if q[&0] > 0 { q } else { pneg(&q) }
}

fn main() {
    let (a, b) = (at(&red(&[1]), -1), at(&red(&[2]), -1));
    let id2 = vec![vec![1i64, 0], vec![0, 1]];
    println!("Burau at t = -1: sigma_1 -> {:?}, sigma_2 -> {:?}", a, b);
    println!("s1 s2 s1 -> {:?}, s2 s1 s2 -> {:?}", at(&red(&[1, 2, 1]), -1), at(&red(&[2, 1, 2]), -1));
    println!("s1 s2 -> {:?}, s2 s1 -> {:?}", at(&red(&[1, 2]), -1), at(&red(&[2, 1]), -1));
    println!("full twist (s1 s2)^3 -> {:?}", at(&red(&rep(&[1, 2], 3)), -1));
    let order = |w: &[usize]| (1..13).find(|&k| at(&red(&rep(w, k)), -1) == id2).unwrap();
    println!("orders in SL(2, Z): x = s1 s2 s1 has {}, y = s1 s2 has {}", order(&[1, 2, 1]), order(&[1, 2]));
    println!("reduced Burau: sigma_1 -> {}, sigma_2 -> {}", mshow(&red(&[1])), mshow(&red(&[2])));
    println!("s1 s2 s1 -> {}", mshow(&red(&[1, 2, 1])));
    println!("s2 s1 s2 -> {}", mshow(&red(&[2, 1, 2])));
    println!("x^2 -> {}, y^3 -> {}", mshow(&red(&rep(&[1, 2, 1], 2))), mshow(&red(&rep(&[1, 2], 3))));
    println!("at t = 1: sigma_1 -> {:?}, squared -> {:?}", at(&red(&[1]), 1), at(&red(&[1, 1]), 1));
    let rel = [b4(&[1, 2, 1]) == b4(&[2, 1, 2]), b4(&[2, 3, 2]) == b4(&[3, 2, 3]), b4(&[1, 3]) == b4(&[3, 1])];
    println!("B_4 unreduced Burau, as polynomials in t: s1s2s1 = s2s1s2 {}, s2s3s2 = s3s2s3 {}, s1s3 = s3s1 {}, s1s2 = s2s1 {}",
             yn(rel[0]), yn(rel[1]), yn(rel[2]), yn(b4(&[1, 2]) == b4(&[2, 1])));
    println!("B_4 Burau at t = 1 is a permutation matrix: s1 s2 s3 -> {:?}", at(&b4(&[1, 2, 3]), 1));
    let fr = [artin(&[1, 2, 1], 3) == artin(&[2, 1, 2], 3), artin(&[1, 3], 4) == artin(&[3, 1], 4)];
    println!("Artin's action on the free group: s1s2s1 = s2s1s2 {}, s1s3 = s3s1 {}", yn(fr[0]), yn(fr[1]));
    println!("  s1 sends a1 to {:?}; s1^2 sends a1 to {:?}", artin(&[1], 3)[1], artin(&[1, 1], 3)[1]);
    println!("  full twist sends a1 to {:?}", artin(&rep(&[1, 2], 3), 3)[1]);
    let ((half, end_half), (full, end_full)) = (read_braid(PI), read_braid(2.0 * PI));
    println!("half turn of the points: word {:?}, points end in order {:?}", half, end_half);
    println!("full turn of the points: word {:?}, points end in order {:?}", full, end_full);
    let (hw, fw): (Vec<usize>, Vec<usize>) = (half.iter().map(|&x| x as usize).collect(), full.iter().map(|&x| x as usize).collect());
    println!("half turn at t = -1 -> {:?}; full turn -> {:?}", at(&red(&hw), -1), at(&red(&fw), -1));
    println!("full turn in Burau -> {}", mshow(&red(&fw)));
    let (mut seen, mut todo) = (BTreeSet::from([vec![1, 2, 3]]), vec![vec![1, 2, 3]]);
    while let Some(p) = todo.pop() {
        for i in 1..3 {
            let mut q = p.clone(); q.swap(i - 1, i);
            if seen.insert(q.clone()) { todo.push(q) }
        }
    }
    println!("permutations reached from s1, s2: {}; s1^2 ends strands at {:?}", seen.len(), perm(&[1, 1], 3));
    println!("pure braid s1^2 at t = 2 -> {:?}, at t = -1 -> {:?}", at(&red(&[1, 1]), 2), at(&red(&[1, 1]), -1));
    println!("(s1 s2)^6 at t = -1 -> {:?}, at t = 2 -> {:?}", at(&red(&rep(&[1, 2], 6)), -1), at(&red(&rep(&[1, 2], 6)), 2));
    let (tre2, tre3) = (alexander(&vec![vec![poly(&[(3, -1)])]], 2), alexander(&red(&[1, 1, 1, 2]), 3));
    println!("trefoil from s1^3 in B_2: {}; from s1^3 s2 in B_3: {}", show(&tre2), show(&tre3));
    let cross = |w: &[usize]| w.iter().enumerate().map(|(k, i)| format!("({:.1}, {:.1})", *i as f64 + 0.5, k as f64 + 0.5)).collect::<Vec<_>>().join(" ");
    println!("figure, crossings of s1 s2 s1 at {}; of s2 s1 s2 at {}", cross(&[1, 2, 1]), cross(&[2, 1, 2]));
    assert!(a == vec![vec![1, 1], vec![0, 1]] && b == vec![vec![1, 0], vec![-1, 1]]);    // the spec's matrices
    assert!(red(&[1, 2, 1]) == red(&[2, 1, 2]) && red(&[1, 2]) != red(&[2, 1]));        // braid relation, all t
    assert!(rel.iter().all(|&x| x) && b4(&[1, 2]) != b4(&[2, 1]) && fr.iter().all(|&x| x)); // two more roads
    let minus = vec![vec![-1i64, 0], vec![0, -1]];
    assert!(at(&red(&rep(&[1, 2], 3)), -1) == minus && at(&red(&fw), -1) == minus);     // algebra = motion
    assert!(red(&fw) == vec![vec![poly(&[(3, 1)]), P::new()], vec![P::new(), poly(&[(3, 1)])]]
            && perm(&hw, 3) == end_half && end_half == vec![3, 2, 1]);
    assert!(seen.len() == 6 && perm(&[1, 1], 3) == vec![1, 2, 3] && at(&red(&[1, 1]), 2) != id2);
    assert!(tre2 == tre3 && tre2 == poly(&[(0, 1), (1, -1), (2, 1)]));                  // Markov: same knot
    println!("ALL CHECKS PASS");
}

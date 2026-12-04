// The word problem: free reduction, Dehn's algorithm, van Kampen area.  Rust std only, no crates.
type W = Vec<i32>; // letter -x is the inverse of letter x
type M2 = [[i64; 2]; 2];
#[derive(Clone, Copy)]
struct C { re: f64, im: f64 }
type H2 = [[C; 2]; 2];

fn reduce(w: &[i32]) -> W {
    let mut out: W = vec![];
    for &x in w { if out.last() == Some(&-x) { out.pop(); } else { out.push(x); } }
    out
}
fn inv(w: &[i32]) -> W { w.iter().rev().map(|x| -x).collect() }
fn cat(parts: &[&[i32]]) -> W { parts.concat() }
fn show(w: &[i32], names: &[&str]) -> String {
    let s: Vec<String> = w.iter().map(|&x| if x > 0 { names[(x - 1) as usize].to_string() } else { names[(-x - 1) as usize].to_uppercase() }).collect();
    if s.is_empty() { "(empty)".to_string() } else { s.join(if names[0].len() > 1 { " " } else { "" }) }
}
fn conjugates(rel: &[i32]) -> Vec<W> { [rel.to_vec(), inv(rel)].iter().flat_map(|r| (0..r.len()).map(move |k| cat(&[&r[k..], &r[..k]]))).collect() }
// replace more than half of a relator by the inverse of the rest; returns the final word and the steps (i, k, R)
fn dehn(w: &[i32], rel: &[i32], keep: usize) -> (W, Vec<(usize, usize, W)>) {
    let conj = conjugates(rel);
    let (mut w, mut trace) = (reduce(w), vec![]);
    while trace.len() < 50 {
        let mut hit = None;
        'scan: for i in 0..w.len() {
            for r in &conj {
                let k = (0..r.len()).find(|&j| i + j >= w.len() || w[i + j] != r[j]).unwrap_or(r.len());
                if k >= keep { hit = Some((i, k, r.clone())); break 'scan; }
            }
        }
        match hit {
            None => break,
            Some((i, k, r)) => { w = reduce(&cat(&[&w[..i], &inv(&r[k..]), &w[i + k..]])); trace.push((i, k, r)); }
        }
    }
    (w, trace)
}
fn mul(a: &M2, b: &M2) -> M2 { [0, 1].map(|i| [0, 1].map(|j| a[i][0] * b[0][j] + a[i][1] * b[1][j])) }
fn prod(w: &[i32], m: &dyn Fn(i32) -> M2) -> M2 { w.iter().fold([[1, 0], [0, 1]], |p, &x| mul(&p, &m(x))) }
fn fmt(m: &M2) -> String { format!("[[{}, {}], [{}, {}]]", m[0][0], m[0][1], m[1][0], m[1][1]) }
fn cm(a: C, b: C) -> C { C { re: a.re * b.re - a.im * b.im, im: a.re * b.im + a.im * b.re } }
fn ca(a: C, b: C) -> C { C { re: a.re + b.re, im: a.im + b.im } }
fn hmul(a: &H2, b: &H2) -> H2 { [0, 1].map(|i| [0, 1].map(|j| ca(cm(a[i][0], b[0][j]), cm(a[i][1], b[1][j])))) }
fn product_words(letters: &[i32], n: usize) -> Vec<W> {
    let mut out: Vec<W> = vec![vec![]];
    for _ in 0..n { out = out.iter().flat_map(|w| letters.iter().map(move |&l| cat(&[w, &[l]]))).collect(); }
    out
}
fn swaps(w: &[i32]) -> (usize, W) { // rewrite with ab = ba, one relator each, until a-letters precede b-letters
    let (mut w, mut n) = (reduce(w), 0);
    while let Some(i) = (0..w.len().saturating_sub(1)).find(|&i| w[i].abs() == 2 && w[i + 1].abs() == 1) {
        w.swap(i, i + 1); n += 1; w = reduce(&w);
    }
    (n, w)
}
fn area_up(w: &[i32]) -> usize { let f: W = w.iter().map(|c| c.signum() * (3 - c.abs())).collect(); swaps(w).0.min(swaps(&f).0) }
fn signed_area(w: &[i32]) -> i64 { // sum of x * dy along the walk; a relator changes it by exactly 1
    let (mut x, mut s) = (0i64, 0i64);
    for &c in w { if c.abs() == 1 { x += c as i64; } else { s += x * (c / 2) as i64; } }
    s
}

fn main() {
    let (ab, g2) = (["a", "b"], ["a1", "b1", "a2", "b2"]);
    // 1. Free group F2: free reduction against the integer matrices a = [[1,2],[0,1]], b = [[1,0],[2,1]]
    let m = |x: i32| -> M2 { match x { 1 => [[1, 2], [0, 1]], 2 => [[1, 0], [2, 1]], -1 => [[1, -2], [0, 1]], _ => [[1, 0], [-2, 1]] } };
    for w in [vec![1, 2, -2, 1, -1, -1], vec![1, 2, -1, -2]] {
        println!("F2: {} reduces to {}; matrix {}", show(&w, &ab), show(&reduce(&w), &ab), fmt(&prod(&w, &m)));
    }
    let (mut agree, mut triv) = (0usize, [0usize; 9]);
    for n in 1..9 {
        for w in product_words(&[1, 2, -1, -2], n) {
            let t = reduce(&w).is_empty();
            if t == (prod(&w, &m) == [[1, 0], [0, 1]]) { agree += 1; }
            if t { triv[n] += 1; }
        }
    }
    assert_eq!(agree, (1..9).map(|n| 4usize.pow(n)).sum::<usize>());
    assert_eq!([triv[2], triv[4], triv[6], triv[8]], [4, 28, 232, 2092]); // closed walks on the 4-regular tree
    println!("F2, all {} words of 1 to 8 letters: reduction and matrices agree on every one", agree);
    println!("F2 trivial words of length 2, 4, 6, 8: {}, {}, {}, {}", triv[2], triv[4], triv[6], triv[8]);

    // 2. Z^2 = <a, b | abAB>: area of a^n b^n A^n B^n, upper road by swaps, lower road by signed area
    let grid = |n: usize| -> W { cat(&[&vec![1; n], &vec![2; n], &vec![-1; n], &vec![-2; n]]) };
    println!("Z2: n, word length N = 4n, swaps used, signed area, N^2/16, N^2/4");
    for n in 1..7 {
        let (k, rest) = swaps(&grid(n));
        assert!(rest.is_empty() && k as i64 == signed_area(&grid(n)) && k == n * n);
        println!("  n {}: N {}, swaps {}, signed area {}, {}, {}", n, 4 * n, k, signed_area(&grid(n)), (4 * n) * (4 * n) / 16, (4 * n) * (4 * n) / 4);
    }
    for big_n in [4usize, 6, 8] {
        let trivial: Vec<W> = product_words(&[1, 2, -1, -2], big_n).into_iter()
            .filter(|w| w.iter().filter(|c| c.abs() == 1).sum::<i32>() == 0 && w.iter().filter(|c| c.abs() == 2).sum::<i32>() == 0).collect();
        let lo = trivial.iter().map(|w| signed_area(w).abs()).max().unwrap() as usize;
        let hi = trivial.iter().map(|w| area_up(w)).max().unwrap();
        assert!(trivial.iter().all(|w| swaps(w).1.is_empty()) && lo == hi && hi == big_n * big_n / 16);
        println!("Z2 Dehn function, all {} trivial words of length {}: lower {}, upper {}", trivial.len(), big_n, lo, hi);
    }

    // 3. Genus 2: <a1, b1, a2, b2 | a1 b1 A1 B1 a2 b2 A2 B2>, Dehn's algorithm against the octagon's matrices
    let r: W = vec![1, 2, -1, -2, 3, 4, -3, -4];
    let w: W = vec![1, 2, -1, -2, 3, 4, 4, -3, -4, 1, 2, -1, -2, -4];
    let mut cur = reduce(&w);
    let trace = dehn(&w, &r, 5).1;
    for (i, k, rr) in &trace {
        println!("Dehn step: {} ({}): {} letters {} -> {}", show(&cur, &g2), cur.len(), k, show(&rr[..*k], &g2), show(&inv(&rr[*k..]), &g2));
        cur = reduce(&cat(&[&cur[..*i], &inv(&rr[*k..]), &cur[i + k..]]));
    }
    println!("Dehn result: {}, area at most {}", show(&cur, &g2), trace.len());
    let (c, s) = (1.0 + 2f64.sqrt(), (2.0 + 2.0 * 2f64.sqrt()).sqrt()); // cosh and sinh of the octagon's inradius
    let pi = std::f64::consts::PI;
    let side = |phi: f64, psi: f64| -> H2 {
        [[C { re: c * phi.cos(), im: c * phi.sin() }, C { re: s * psi.cos(), im: s * psi.sin() }],
         [C { re: s * psi.cos(), im: -s * psi.sin() }, C { re: c * phi.cos(), im: -c * phi.sin() }]]
    };
    let gens = [side(pi / 4.0, -pi / 4.0), side(3.0 * pi / 4.0, 0.0), side(pi / 4.0, 3.0 * pi / 4.0), side(3.0 * pi / 4.0, pi)];
    let neg = |z: C| C { re: -z.re, im: -z.im };
    let h = |x: i32| -> H2 { let g = gens[(x.abs() - 1) as usize]; if x > 0 { g } else { [[g[1][1], neg(g[0][1])], [neg(g[1][0]), g[0][0]]] } };
    let hprod = |w: &[i32]| -> H2 { w.iter().fold([[C { re: 1.0, im: 0.0 }, C { re: 0.0, im: 0.0 }], [C { re: 0.0, im: 0.0 }, C { re: 1.0, im: 0.0 }]], |p, &x| hmul(&p, &h(x))) };
    let moved = |w: &[i32]| -> f64 { let p = hprod(w); p[0][1].re.hypot(p[0][1].im) / p[1][1].re.hypot(p[1][1].im) }; // where the centre lands
    let p = hprod(&r);
    let dev = (0..4).map(|q| { let z = p[q / 2][q % 2]; let d = if q / 2 == q % 2 { 1.0 } else { 0.0 }; (z.re - d).hypot(z.im) }).fold(0.0, f64::max);
    assert!(dev < 1e-9);
    println!("octagon: c = {:.6}, s = {:.6}; each generator moves the centre to radius {:.6}; relator matrix = I", c, s, moved(&[1]));
    let conj = conjugates(&r);
    let letters = [1, 2, 3, 4, -1, -2, -3, -4];
    let short: Vec<W> = (0..3).flat_map(|n| product_words(&letters, n)).filter(|g| reduce(g) == *g).collect();
    let set_a: Vec<W> = short.iter().flat_map(|g| conj.iter().map(move |q| reduce(&cat(&[g, q, &inv(g)])))).collect();
    let mut set_b: Vec<W> = vec![];
    for x in &set_a { for i in 0..x.len() { for &y in &letters { if y != x[i] { let mut z = x.clone(); z[i] = y; set_b.push(z); } } } }
    let mut set_c: Vec<W> = vec![];
    for g in &short[..9] { for q in &conj { for hh in &short[..9] { for q2 in &conj { set_c.push(reduce(&cat(&[g, q, &inv(g), hh, q2, &inv(hh)]))); } } } }
    for (name, ws) in [("one conjugate u R U, |u| <= 2", &set_a), ("set A with one letter changed", &set_b), ("two conjugates, |u|, |v| <= 1", &set_c)] {
        let (mut nd, mut nm) = (0, 0);
        for x in ws.iter() {
            let (e, mv) = (dehn(x, &r, 5), moved(x));
            assert_eq!(e.0.is_empty(), mv < 0.5);
            assert!(mv < 1e-6 || mv > 0.9); // the identity, or a whole tile away
            assert!(2 * e.1.len() <= reduce(x).len()); // steps <= N/2: a linear Dehn function
            if e.0.is_empty() { nd += 1; }
            if mv < 0.5 { nm += 1; }
        }
        println!("genus 2, {}: {} words, {} trivial by Dehn, {} by matrices, all agree", name, ws.len(), nd, nm);
    }

    // 4. What breaks
    let t: W = vec![1, 1, 2, 2, -1, -1, -2, -2];
    println!("torus: Dehn on {} (signed area {}) stops at {}", show(&t, &ab), signed_area(&t), show(&dehn(&t, &[1, 2, -1, -2], 3).0, &ab));
    println!("genus 2, free reduction only: {} stays at {} letters", show(&r, &g2), reduce(&r).len());
    let x1 = inv(&r[4..]);
    let cyc = dehn(&[1, 2, -1, -2], &r, 4);
    assert!(cyc.1.len() == 50 && cyc.0.len() == 4 && dehn(&[1, 2, -1, -2], &r, 5).0 == vec![1, 2, -1, -2]);
    println!("exactly half allowed: {} -> {} -> {}, still 4 letters after 50 steps", show(&r[..4], &g2), show(&x1, &g2), show(&r[..4], &g2));
    println!("length bound N/2 used on Z2 at n = 6: N 24, bound {}, true area {}", 24 / 2, signed_area(&grid(6)));

    // 5. SL(2, Z), the shelf's house example: a matrix group answers by multiplying
    let (sm, tm): (M2, M2) = ([[0, -1], [1, 0]], [[1, 1], [0, 1]]);
    let st3 = prod(&[1, 2, 1, 2, 1, 2], &|x: i32| if x == 1 { sm } else { tm });
    assert!(st3 == mul(&sm, &sm) && st3 == [[-1, 0], [0, -1]]);
    println!("SL(2,Z): (ST)^3 = {} = S^2, so the word STSTSTSS is trivial", fmt(&st3));
    println!("figure, grid 3 x 3 cells of side 80, corner (60, 300); boundary {}; signed area {}, swaps {}", show(&grid(3), &ab), signed_area(&grid(3)), swaps(&grid(3)).0);
    println!("ALL CHECKS PASS");
}

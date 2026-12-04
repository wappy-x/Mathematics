// Amenable groups -- the same check as the Python, in Rust.  No crates.
// Z2 = the grid of whole-number points; F2 = the free group on a, b, whose picture is
// the 4-regular tree.  Letters 0, 1, 2, 3 stand for a, A, b, B, where A is the undo
// of a and B of b, so a letter's undo is the letter XOR 1.
use std::collections::HashSet;
const STEPS: [(i64, i64); 4] = [(1, 0), (-1, 0), (0, 1), (0, -1)];
type Word = Vec<u8>;

fn box_boundary(n: i64) -> (usize, usize, usize) {   // road one: count the edges leaving
    let mut bx = HashSet::new();
    for x in -n..=n { for y in -n..=n { bx.insert((x, y)); } }
    let (mut out, mut moved) = (0, 0);
    for &(x, y) in &bx {
        for &(dx, dy) in &STEPS { if !bx.contains(&(x + dx, y + dy)) { out += 1; } }
        if !bx.contains(&(x + 1, y)) { moved += 1; }      // shift the box by a
    }
    (bx.len(), out, moved)
}

fn left(s: u8, w: &Word) -> Word {                   // the letter s written in front of w
    if w.first() == Some(&(s ^ 1)) { w[1..].to_vec() } else { [vec![s], w.clone()].concat() }
}

fn ball(r: usize) -> Vec<Word> {                     // every reduced word of length <= r
    let (mut words, mut layer): (Vec<Word>, Vec<Word>) = (vec![vec![]], vec![vec![]]);
    for _ in 0..r {
        let mut next = Vec::new();
        for w in &layer { for s in 0..4u8 { if w.first() != Some(&(s ^ 1)) { next.push(left(s, w)); } } }
        words.extend(next.iter().cloned()); layer = next;
    }
    words
}

fn boundary(f: &[Word]) -> usize {                   // edges of the tree leaving the set F
    let set: HashSet<&Word> = f.iter().collect();
    f.iter().map(|w| (0..4u8).filter(|&s| !set.contains(&left(s, w))).count()).sum()
}

fn reduce(word: &[u8]) -> usize {                    // length after cancelling pairs
    let mut st: Vec<u8> = Vec::new();
    for &s in word { if st.last() == Some(&(s ^ 1)) { st.pop(); } else { st.push(s); } }
    st.len()
}

fn tree_walks(l: usize, first: f64, down: f64, up: f64) -> Vec<f64> {   // road two
    let (mut c, mut out) = (vec![0.0; l + 1], Vec::new());
    c[0] = 1.0;
    for _ in 0..l {
        let mut n = vec![0.0; l + 1];
        n[1] = first * c[0];
        for k in 1..=l {
            n[k - 1] += down * c[k];
            if k < l { n[k + 1] += up * c[k]; }
        }
        c = n; out.push(c[0]);
    }
    out
}

fn top_eigen(r: usize) -> f64 {                      // road three: radial walk on a ball
    let mut b = vec![0.5];
    for _ in 1..r { b.push(3f64.powf(0.5) / 4.0); }
    let below = |x: f64| -> usize {                  // Sturm count of eigenvalues below x
        let (mut q, mut cnt) = (-x, 0);
        for i in 0..=r {
            if i > 0 { q = -x - b[i - 1].powi(2) / (if q != 0.0 { q } else { 1e-300 }); }
            if q < 0.0 { cnt += 1; }
        }
        cnt
    };
    let (mut lo, mut hi) = (0.0f64, 1.0f64);
    for _ in 0..60 { let mid = (lo + hi) / 2.0; if below(mid) == r + 1 { hi = mid; } else { lo = mid; } }
    (lo + hi) / 2.0
}

fn main() {
    println!("Z2 boxes [-n, n]^2   n  points  edges out  4(2n+1)  edges/points  moved by a");
    for n in [1i64, 2, 5, 10, 50] {
        let (pts, out, moved) = box_boundary(n);
        assert!(out as i64 == 4 * (2 * n + 1) && moved as i64 == 2 * n + 1);
        println!("{:>23}{:>8}{:>11}{:>9}{:>14.6}{:>12.6}", n, pts, out, 4 * (2 * n + 1),
                 out as f64 / pts as f64, moved as f64 / pts as f64);
    }
    println!("F2 balls, the tree   r   words  edges out    4*3^r  edges/points  2|F|+2");
    for r in [1usize, 2, 3, 6] {
        let bl = ball(r);
        let out = boundary(&bl);
        let p3 = 3usize.pow(r as u32);
        assert!(bl.len() == 2 * p3 - 1 && out == 4 * p3 && out >= 2 * bl.len() + 2);
        println!("{:>23}{:>8}{:>11}{:>9}{:>14.6}{:>8}", r, bl.len(), out, 4 * p3,
                 out as f64 / bl.len() as f64, 2 * bl.len() + 2);
    }
    let seg: Vec<Word> = (0..10).map(|k| vec![0u8; k]).collect();
    println!("segment e, a, ..., a^9: {} words, {} edges out, bound {}", seg.len(), boundary(&seg), 2 * seg.len() + 2);
    let (mut x, b3, mut least) = (2026u64, ball(3), 1_000_000_000i64);
    for _ in 0..1000 {                               // SplitMix64, seed 2026: subsets of B3
        let mut f: Vec<Word> = Vec::new();
        for w in &b3 {
            x = x.wrapping_add(0x9E3779B97F4A7C15);
            let mut z = (x ^ (x >> 30)).wrapping_mul(0xBF58476D1CE4E5B9);
            z = (z ^ (z >> 27)).wrapping_mul(0x94D049BB133111EB);
            if (z ^ (z >> 31)) >> 63 == 1 { f.push(w.clone()); }
        }
        if !f.is_empty() { least = least.min(boundary(&f) as i64 - 2 * f.len() as i64); }
    }
    assert!(least >= 2);
    println!("1000 random subsets of the radius-3 ball: least (edges out - 2|F|) = {}", least);
    let b6 = ball(6);
    let pieces: Vec<usize> = (0..4u8).map(|s| b6.iter().filter(|w| !w.is_empty() && w[0] == s).count()).collect();
    let b5 = ball(5);
    let in_a: HashSet<&Word> = b6.iter().filter(|w| !w.is_empty() && w[0] == 1).collect();
    let split = b5.iter().all(|w| (!w.is_empty() && w[0] == 0) || in_a.contains(&left(1, w)));
    assert!(pieces == vec![364; 4] && pieces.iter().sum::<usize>() + 1 == b6.len() && b6.len() == 1457 && split);
    println!("radius-6 ball: W(a), W(A), W(b), W(B) hold {} each, plus e: {}", pieces[0], b6.len());
    println!("each of the {} words of length <= 5 lies in W(a) or in a.W(A): {}", b5.len(), if split { "yes" } else { "no" });
    let tw = tree_walks(10, 4.0, 1.0, 3.0);
    let tp = tree_walks(2000, 1.0, 0.25, 0.75);
    let mut zcount: Vec<(usize, u64)> = Vec::new();  // Z2 walks home, by brute force
    for l in [2usize, 4, 6, 8] {
        let (mut zb, mut fb) = (0u64, 0u64);
        for code in 0..4u64.pow(l as u32) {
            let w: Vec<u8> = (0..l).map(|i| ((code >> (2 * i)) & 3) as u8).collect();
            let (sx, sy) = w.iter().fold((0, 0), |(a, b), &i| (a + STEPS[i as usize].0, b + STEPS[i as usize].1));
            if sx == 0 && sy == 0 { zb += 1; }
            if reduce(&w) == 0 { fb += 1; }
        }
        let mut zf = 1u64;
        for k in 0..(l as u64 / 2) { zf = zf * (l as u64 - k) / (k + 1); }
        assert!(zb == zf * zf && fb == tw[l - 1] as u64);
        zcount.push((l, zb));
        println!("closed walks of length {}: Z2 {} (formula {}), F2 {} (distance walk {}), of {}",
                 l, zb, zf * zf, fb, tw[l - 1] as u64, 4u64.pow(l as u32));
    }
    let (mut q, mut zq, mut bq) = (1.0f64, vec![0.0f64; 2001], vec![0.0f64; 2001]);
    for n in 1..=1000usize {                         // Z2: (C(2n,n)/4^n)^2; biased Z
        q *= (2 * n - 1) as f64 / (2 * n) as f64;
        zq[2 * n] = q * q;
        bq[2 * n] = q * 0.75f64.powf(n as f64);
    }
    assert!(zcount.iter().all(|&(l, c)| (zq[l] - c as f64 / 4f64.powi(l as i32)).abs() < 1e-12));   // formula against the count
    println!("  2n  F2 root  F2 ratio root  Z2 root  biased-Z ratio root");
    let (mut rr, mut br) = (0.0, 0.0);
    for l in [2usize, 4, 10, 20, 50, 100, 200, 1000, 2000] {
        let rt = tp[l - 1].powf(1.0 / l as f64);
        rr = if l > 2 { (tp[l - 1] / tp[l - 3]).powf(0.5) } else { tp[1].powf(0.5) };
        br = if l > 2 { (bq[l] / bq[l - 2]).powf(0.5) } else { bq[2].powf(0.5) };
        println!("{:>4}{:>9.6}{:>15.6}{:>9.6}{:>21.6}", l, rt, rr, zq[l].powf(1.0 / l as f64), br);
    }
    let eig: Vec<f64> = [10usize, 100, 1000].iter().map(|&r| top_eigen(r)).collect();
    let kesten = 3f64.powf(0.5) / 2.0;
    assert!((rr - kesten).abs() < 1e-3 && (eig[2] - kesten).abs() < 1e-4 && eig[0] < eig[1] && eig[1] < eig[2] && eig[2] < kesten);
    println!("top eigenvalue on the radius-R ball, R = 10, 100, 1000: {:.6}, {:.6}, {:.6}", eig[0], eig[1], eig[2]);
    assert!(zq[2000].powf(1.0 / 2000.0) > 0.99 && (br - kesten).abs() < 1e-3);   // Z2 tends to 1
    println!("Kesten's value sqrt(3)/2 = {:.6}; walk counts' root tends to 4 times it: {:.6}", kesten, 4.0 * kesten);
    for n in [10i64, 50] {
        let (pts, out, _) = box_boundary(n);             // <P 1_F, 1_F>/|F|: P averages over 4 neighbours
        let kept: usize = (-n..=n).map(|x| (-n..=n).map(|y| STEPS.iter().filter(|&&(dx, dy)| (x + dx).abs() <= n && (y + dy).abs() <= n).count()).sum::<usize>()).sum();
        let ray = kept as f64 / (4 * pts) as f64;
        assert!((ray - (1.0 - out as f64 / (4 * pts) as f64)).abs() < 1e-12 && [2usize, 20, 200, 2000].iter().all(|&l| zq[l] >= ray.powi(l as i32) / pts as f64));
        println!("Z2 box n = {}: Rayleigh quotient <P 1_F, 1_F>/|F| = {:.6} = 1 - {}/(4*{}), so rho >= it", n, ray, out, pts);
    }
    println!("averaging element (a + A + b + B)/4: trivial rep 1.000000, regular rep of F2 {:.6}", kesten);
    println!("mistake: Z2's return probability at 2n = 200 is {:.6}, near 0, yet Z2 is amenable", zq[200]);
    println!("mistake: root of the raw F2 count at 2n = 10: {:.6}, not a probability", tw[9].powf(0.1));
    println!("mistake: F2 root at 2n = 20 read as rho: {:.6}", tp[19].powf(1.0 / 20.0));
    println!("mistake: F2 balls as Folner sets, r = 6: edges/points {:.6}", boundary(&b6) as f64 / b6.len() as f64);
    println!("ALL CHECKS PASS");
}

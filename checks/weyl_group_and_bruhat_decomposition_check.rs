// The Weyl group and the Bruhat decomposition -- the same check as the Python,
// in Rust.  No crates.  Matrices over F_p (p prime) are vectors of rows.  Road
// one puts every invertible matrix in its cell by row reduction with B on both
// sides; road two builds each double coset B w B as the set of products b1 w b2;
// road three counts flags from |G|/|B| and from the q-count sum over permutations.
use std::collections::{HashMap, HashSet};
type M = Vec<Vec<i64>>;

fn mul(x: &M, y: &M, p: i64) -> M {
    let n = x.len();
    (0..n).map(|i| (0..n).map(|j| (0..n).map(|k| x[i][k] * y[k][j]).sum::<i64>() % p).collect()).collect()
}
fn pw(b: i64, e: i64, p: i64) -> i64 { let mut r = 1; for _ in 0..e { r = r * b % p } r }
fn inv(x: &M, p: i64) -> Option<M> {                // Gauss-Jordan mod p; None if singular
    let n = x.len();
    let mut m: M = (0..n).map(|i| { let mut r = x[i].clone(); r.extend((0..n).map(|j| (i == j) as i64)); r }).collect();
    for c in 0..n {
        let r = (c..n).find(|&r| m[r][c] != 0)?;
        m.swap(c, r);
        let f = pw(m[c][c], p - 2, p);
        m[c] = m[c].iter().map(|v| v * f % p).collect();
        for i in 0..n {
            if i != c && m[i][c] != 0 {
                let g = m[i][c];
                m[i] = (0..2 * n).map(|k| (m[i][k] - g * m[c][k]).rem_euclid(p)).collect();
            }
        }
    }
    Some(m.iter().map(|r| r[n..].to_vec()).collect())
}
fn mats(n: usize, p: i64) -> Vec<M> {               // every n x n matrix over F_p
    let mut out: Vec<Vec<i64>> = vec![vec![]];
    for _ in 0..n * n {
        out = out.iter().flat_map(|m| (0..p).map(move |x| { let mut v = m.clone(); v.push(x); v })).collect();
    }
    out.iter().map(|m| m.chunks(n).map(|c| c.to_vec()).collect()).collect()
}
fn perms(n: usize) -> Vec<Vec<usize>> {             // permutations of 0..n-1 in lexicographic order
    if n == 0 { return vec![vec![]] }
    let mut out = vec![];
    for a in 0..n { for r in perms(n - 1) {
        let mut v = vec![a]; v.extend(r.iter().map(|&b| if b < a { b } else { b + 1 })); out.push(v);
    } }
    out
}
fn pmat(w: &[usize]) -> M {                         // permutation matrix: column j has its 1 in row w[j]
    (0..w.len()).map(|i| (0..w.len()).map(|j| (w[j] == i) as i64).collect()).collect()
}
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn name(w: &[usize]) -> String { w.iter().map(|x| (x + 1).to_string()).collect() }
fn inversions(w: &[usize]) -> u32 {
    let mut s = 0; for j in 0..w.len() { for k in j + 1..w.len() { if w[j] > w[k] { s += 1 } } } s
}
fn roots_flipped(w: &[usize]) -> u32 {              // positive roots e_j - e_k (j < k) that w makes negative
    let n = w.len();                                // w sends e_j - e_k to the vector e_w(j) - e_w(k)
    let img: Vec<Vec<i64>> = (0..n).flat_map(|j| (j + 1..n).map(move |k|
        (0..n).map(|i| (i == w[j]) as i64 - (i == w[k]) as i64).collect())).collect();
    img.iter().filter(|v| *v.iter().find(|&&x| x != 0).unwrap() < 0).count() as u32   // first nonzero is -1
}
fn bubble(w: &[usize]) -> u32 {                     // adjacent swaps needed to sort w
    let (mut w, mut s) = (w.to_vec(), 0);
    for _ in 0..w.len() { for i in 0..w.len() - 1 { if w[i] > w[i + 1] { w.swap(i, i + 1); s += 1 } } }
    s
}
fn cell(g: &M, p: i64) -> (Vec<usize>, M) {         // road one: row ops from B on the left, column ops on the right
    let (mut m, n, mut w) = (g.clone(), g.len(), vec![]);
    for j in 0..n {
        let r = (0..n).filter(|&i| m[i][j] != 0).max().unwrap();   // lowest nonzero entry in column j
        for i in 0..r {                                             // clear above it
            let f = m[i][j] * pw(m[r][j], p - 2, p) % p;
            m[i] = (0..n).map(|k| (m[i][k] - f * m[r][k]).rem_euclid(p)).collect();
        }
        for c in j + 1..n {                                         // clear right of it
            let f = m[r][c] * pw(m[r][j], p - 2, p) % p;
            for i in 0..n { m[i][c] = (m[i][c] - f * m[i][j]).rem_euclid(p) }
        }
        w.push(r);
    }
    assert!(m.iter().flatten().filter(|&&x| x != 0).count() == n); // what is left is monomial
    (w, m)
}
fn upper(g: &M) -> bool { (0..g.len()).all(|i| (0..i).all(|j| g[i][j] == 0)) }
fn diag(g: &M) -> bool { (0..g.len()).all(|i| (0..g.len()).all(|j| i == j || g[i][j] == 0)) }
fn study(n: usize, p: i64) -> (Vec<M>, Vec<M>, Vec<M>, Vec<M>, HashMap<Vec<usize>, usize>, HashMap<Vec<usize>, usize>) {
    let g: Vec<M> = mats(n, p).into_iter().filter(|m| inv(m, p).is_some()).collect();
    let b: Vec<M> = g.iter().filter(|m| upper(m)).cloned().collect();
    let t: Vec<M> = b.iter().filter(|m| diag(m)).cloned().collect();
    let nt: Vec<M> = g.iter().filter(|m| { let mi = inv(m, p).unwrap();
        t.iter().all(|x| diag(&mul(&mul(m, x, p), &mi, p))) }).cloned().collect();
    let mut by_rows = HashMap::new();
    for m in &g { *by_rows.entry(cell(m, p).0).or_insert(0) += 1 }
    let mut by_sets = HashMap::new();
    for w in perms(n) {
        let set: HashSet<M> = b.iter().flat_map(|b1| b.iter().map(|b2| mul(&mul(b1, &pmat(&w), p), b2, p))).collect();
        by_sets.insert(w, set.len());
    }
    (g, b, t, nt, by_rows, by_sets)
}
fn monomial(g: &M) -> bool { g.iter().flatten().filter(|&&x| x != 0).count() == g.len() }

fn main() {
    let mut keep: Option<(Vec<M>, Vec<M>, Vec<M>, HashMap<M, Vec<usize>>)> = None;
    for (n, p) in [(2usize, 3i64), (3, 2)] {
        let (g, b, t, nt, by_rows, by_sets) = study(n, p);
        println!("GL_{}(F_{}): |G| = {}, |B| = {}, |T| = {}, |N(T)| = {}", n, p, g.len(), b.len(), t.len(), nt.len());
        println!("  w    length  |BwB| by rows  |BwB| by sets  flags |BwB|/|B|  q^length");
        for w in perms(n) {
            let l = inversions(&w);
            println!("  {:4} {:6}  {:13}  {:13}  {:15}  {:8}", name(&w), l, by_rows[&w], by_sets[&w], by_rows[&w] / b.len(), p.pow(l));
            assert!(by_rows[&w] == by_sets[&w] && by_sets[&w] == b.len() * p.pow(l) as usize);
            assert!(l == roots_flipped(&w) && l == bubble(&w));
        }
        let total: usize = perms(n).iter().map(|w| by_sets[w]).sum();
        assert!(total == g.len());                                  // the cells cover G, no overlap
        let parts: Vec<String> = perms(n).iter().map(|w| by_sets[w].to_string()).collect();
        println!("  cells add up: {} = {}; flags |G|/|B| = {}", parts.join(" + "), g.len(), g.len() / b.len());
        if (n, p) == (2, 3) {
            println!("  lower-left entry nonzero: {} matrices; row reduction of [[2, 1], [1, 1]] -> {:?}",
                     g.iter().filter(|m| m[1][0] != 0).count(), cell(&vec![vec![2, 1], vec![1, 1]], 3).1);
        }
        if (n, p) == (3, 2) { let c = g.iter().map(|m| (m.clone(), cell(m, 2).0)).collect(); keep = Some((t, b, nt, c)) }
    }
    let (t32, b32, nt32, cells32) = keep.unwrap();
    let (_, _, t, nt, _, _) = study(3, 3);
    let allmono = nt.iter().all(monomial);
    println!("Weyl group: GL_3(F_3) |N(T)|/|T| = {}/{} = {}; every member of N(T) monomial: {}", nt.len(), t.len(), nt.len() / t.len(), yn(allmono));
    assert!(nt.len() / t.len() == 6 && allmono);
    let a = [2i64, 1, 0];
    let mut orbit = vec![];
    for w in perms(3) {                                             // (w.chi)(t) = chi(w^-1 t w)
        let pos = |i: usize| w.iter().position(|&x| x == i).unwrap();
        let wa = [a[pos(0)], a[pos(1)], a[pos(2)]];
        for t0 in 1..7 { for t1 in 1..7 { for t2 in 1..7 {
            let t = [t0, t1, t2];
            assert!(pw(t[w[0]], a[0], 7) * pw(t[w[1]], a[1], 7) * pw(t[w[2]], a[2], 7) % 7
                    == pw(t[0], wa[0], 7) * pw(t[1], wa[1], 7) * pw(t[2], wa[2], 7) % 7);
        } } }
        orbit.push((wa[0], wa[1], wa[2]));
    }
    println!("W on characters of T, chi = t1^2 t2 over F_7: orbit {:?}", orbit);
    println!("q-count: n  q  sum q^length  product of (1 + ... + q^(i-1))  |GL_n|/|B|");
    for n in [2u32, 3, 4] { for q in [2i64, 3, 7] {
        let s: i64 = perms(n as usize).iter().map(|w| q.pow(inversions(w))).sum();
        let prod: i64 = (1..=n).map(|i| (0..i).map(|k| q.pow(k)).sum::<i64>()).product();
        let gl: i64 = (0..n).map(|i| q.pow(n) - q.pow(i)).product();
        let ratio = gl / ((q - 1).pow(n) * q.pow(n * (n - 1) / 2));
        println!("         {}  {}  {:12}  {:31}  {:10}", n, q, s, prod, ratio);
        assert!(s == prod && prod == ratio);
    } }
    let bylen: Vec<usize> = (0..4).map(|l| perms(3).iter().filter(|w| inversions(w) == l).count()).collect();
    println!("cells of GL_3 by length 0, 1, 2, 3: {:?}", bylen);
    let ss = [vec![1usize, 0, 2], vec![0, 2, 1]];                  // the simple swaps s1, s2
    let ok = ss.iter().all(|s| perms(3).iter().all(|w| b32.iter().all(|b| {
        let c = &cells32[&mul(&mul(&pmat(s), b, 2), &pmat(w), 2)];
        let sw: Vec<usize> = w.iter().map(|&x| s[x]).collect();
        *c == *w || *c == sw })));
    let fix = |s: &Vec<usize>| b32.iter().all(|b| upper(&mul(&mul(&pmat(s), b, 2), &pmat(s), 2)));
    println!("BN axiom sBw inside BwB or BswB, GL_3(F_2), 2 x 6 pairs x 8 b: {}; s1 B s1 = B: {}, s2 B s2 = B: {}", yn(ok), yn(fix(&ss[0])), yn(fix(&ss[1])));
    assert!(ok && !fix(&ss[0]) && !fix(&ss[1]));
    println!("mistake 1, Weyl group read in GL_3(F_2): |N(T)|/|T| = {}/{} = {}, not 6", nt32.len(), t32.len(), nt32.len() / t32.len());
    println!("mistake 2, every cell taken as |B|^2 = {}: {} x {} = {}, not {}", b32.len().pow(2), perms(3).len(), b32.len().pow(2), perms(3).len() * b32.len().pow(2), cells32.len());
    let wrong: i64 = perms(3).iter().map(|w| 2i64.pow(if *w == vec![2, 1, 0] { 1 } else { inversions(w) })).sum();
    println!("mistake 3, the swap (1 3) given length 1: flags {}, not 21", wrong);
    let (bz, z): (Vec<M>, i64) = ([1i64, -1].iter().flat_map(|&a| [1i64, -1].iter().flat_map(move |&d| (-3..4).map(move |x| vec![vec![a, x], vec![0, d]]))).collect(), i64::MAX);
    let mut low: Vec<i64> = bz.iter().flat_map(|b1| bz.iter().map(|b2| mul(&mul(b1, &pmat(&[1, 0]), z), b2, z)[1][0]).collect::<Vec<i64>>()).chain(bz.iter().map(|b| b[1][0])).collect();
    low.sort(); low.dedup(); let g = [[5i64, 2], [2, 1]];        // B and BsB over Z, corner -3..3; % i64::MAX leaves small integers alone
    println!("mistake 4, over the integers [[5, 2], [2, 1]]: det {}, lower-left {}; B and BsB over Z, corners -3..3: lower-left entries {:?}", g[0][0] * g[1][1] - g[0][1] * g[1][0], g[1][0], low);
    assert!(!low.contains(&g[1][0]) && low == vec![-1, 0, 1]);                    // 2 is no product of two units +-1
    println!("ALL CHECKS PASS");
}

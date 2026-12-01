// Group homology and the Schur multiplier -- the same check as the Python, in Rust.  No crates.
// Every group is a multiplication table, element 0 the identity.  Roads: (1) the bar complex over Z,
// (2) Hopf's formula by words, (3) extensions by brute force, (4) Fox derivatives mod p and SL(2,5).
use std::collections::{BTreeMap, BTreeSet}; type Tab = Vec<Vec<usize>>; type Word = Vec<(usize, i64)>;
fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn fdiv(a: i64, b: i64) -> i64 { let q = a / b; if a % b != 0 && ((a < 0) != (b < 0)) { q - 1 } else { q } }
fn span<E: Copy + PartialEq>(gens: &[E], mul: &dyn Fn(E, E) -> E, e: E) -> Vec<E> {
    let (mut els, mut i) = (vec![e], 0);
    while i < els.len() { for &g in gens { let b = mul(els[i], g); if !els.contains(&b) { els.push(b) } } i += 1 }
    els
}
fn table<E: Copy + PartialEq>(gens: &[E], mul: &dyn Fn(E, E) -> E, e: E) -> (Tab, Vec<usize>) {
    let els = span(gens, mul, e);
    let ix = |x: E| els.iter().position(|&y| y == x).unwrap();
    (els.iter().map(|&g| els.iter().map(|&h| ix(mul(g, h))).collect()).collect(), gens.iter().map(|&g| ix(g)).collect())
}
fn inv(t: &Tab, g: usize) -> usize { t[g].iter().position(|&x| x == 0).unwrap() }
fn value(t: &Tab, gens: &[usize], w: &[(usize, i64)]) -> usize {
    w.iter().fold(0, |v, &(s, ex)| t[v][if ex == 1 { gens[s] } else { inv(t, gens[s]) }])
}
fn power(t: &Tab, g: usize, k: usize) -> usize { value(t, &[g], &vec![(0, 1); k]) }
fn order(t: &Tab, g: usize) -> usize { (1..=t.len()).find(|&k| power(t, g, k) == 0).unwrap() }
fn tally(o: &[usize], div: usize) -> String {
    o.iter().copied().collect::<BTreeSet<usize>>().iter().map(|&k| format!("{}:{}", k, o.iter().filter(|&&x| x == k).count() / div)).collect::<Vec<_>>().join(" ")
}
fn orders(t: &Tab) -> String { tally(&(0..t.len()).map(|g| order(t, g)).collect::<Vec<_>>(), 1) }
fn derived(t: &Tab) -> Vec<usize> {
    let n = t.len(); let gens: BTreeSet<usize> = (0..n * n).map(|c| { let (x, y) = (c / n, c % n); t[t[x][y]][t[inv(t, x)][inv(t, y)]] }).collect();
    span(&gens.into_iter().collect::<Vec<_>>(), &|a, g| t[a][g], 0)
}
fn centre(t: &Tab) -> Vec<usize> { (0..t.len()).filter(|&z| (0..t.len()).all(|g| t[z][g] == t[g][z])).collect() }
fn invariants(mut m: Vec<Vec<i64>>) -> (usize, Vec<i64>) {   // Z^rows / column span: rank, torsion
    let mut diag: Vec<i64> = Vec::new();
    while !m.is_empty() && !m[0].is_empty() && m.iter().any(|r| r.iter().any(|&x| x != 0)) {
        let (mut i, mut j, mut best) = (0, 0, i64::MAX);
        for a in 0..m.len() { for b in 0..m[0].len() { if m[a][b] != 0 && m[a][b].abs() < best { best = m[a][b].abs(); i = a; j = b } } }
        let p = m[i][j];
        let rows: Vec<usize> = (0..m.len()).filter(|&k| k != i && m[k][j] != 0).collect();
        let cols: Vec<usize> = (0..m[0].len()).filter(|&l| l != j && m[i][l] != 0).collect();
        for &k in &rows { let q = fdiv(m[k][j], p); for c in 0..m[0].len() { m[k][c] -= q * m[i][c] } }
        if rows.is_empty() { for &l in &cols { let q = fdiv(m[i][l], p); for r in 0..m.len() { m[r][l] -= q * m[r][j] } } }
        if rows.is_empty() && cols.is_empty() { diag.push(p.abs()); m.remove(i); for r in m.iter_mut() { r.remove(j); } }
    }
    let n = diag.len();
    for i in 0..n { for j in i + 1..n { let g = gcd(diag[i], diag[j]); let l = diag[i] * diag[j] / g; diag[i] = g; diag[j] = l } }
    let mut tors: Vec<i64> = diag.into_iter().filter(|&d| d > 1).collect(); tors.sort();
    (n, tors)
}
fn name(free: usize, tors: &[i64]) -> String {
    let parts: Vec<String> = (0..free).map(|_| "Z".to_string()).chain(tors.iter().map(|d| format!("Z/{}", d))).collect();
    if parts.is_empty() { "0".to_string() } else { parts.join(" + ") }
}
fn bar(t: &Tab, top: usize) -> Vec<(usize, Vec<i64>)> {   // H_1 (and H_2) of Z (x)_G (bar resolution)
    let n = t.len();
    let mut d2 = vec![vec![0i64; n * n]; n];
    for c in 0..n * n { let (g, h) = (c / n, c % n); d2[h][c] += 1; d2[t[g][h]][c] -= 1; d2[g][c] += 1 }
    let (r2, t1) = invariants(d2); let mut out = vec![(n - r2, t1)];
    if top == 2 {
        let mut d3 = vec![vec![0i64; n * n * n]; n * n];
        for c in 0..n * n * n { let (g, h, k) = (c / (n * n), c / n % n, c % n);
            d3[h * n + k][c] += 1; d3[t[g][h] * n + k][c] -= 1; d3[g * n + t[h][k]][c] += 1; d3[g * n + h][c] -= 1 }
        let (r3, t2) = invariants(d3); out.push((n * n - r2 - r3, t2));
    }
    out
}
fn rank_mod(rows: &[Vec<i64>], p: i64) -> usize {   // rank over F_p, by row reduction
    let mut rows: Vec<Vec<i64>> = rows.iter().map(|r| r.iter().map(|x| x.rem_euclid(p)).collect()).collect();
    let mut rank = 0;
    for c in 0..rows[0].len() {
        let s = match (rank..rows.len()).find(|&i| rows[i][c] != 0) { Some(s) => s, None => continue };
        rows.swap(rank, s);
        let iv = (0..p).find(|&x| x * rows[rank][c] % p == 1).unwrap();
        for i in rank + 1..rows.len() { let f = rows[i][c] * iv % p;
            for k in 0..rows[i].len() { rows[i][k] = (rows[i][k] - f * rows[rank][k]).rem_euclid(p) } }
        rank += 1;
    }
    rank
}
fn fox_h2(t: &Tab, gens: &[usize], rels: &[Word], p: i64) -> usize {   // dim H_2(G; F_p) from a presentation
    let (n, d, r) = (t.len(), gens.len(), rels.len());
    let mut a = vec![vec![0i64; r * n]; d * n];   // Fox derivatives, as a matrix over Z
    for (j, w) in rels.iter().enumerate() {
        for g in 0..n {
            let mut pre = g;
            for &(s, ex) in w {
                if ex == 1 { a[s * n + pre][j * n + g] += 1; pre = t[pre][gens[s]] }
                else { pre = t[pre][inv(t, gens[s])]; a[s * n + pre][j * n + g] -= 1 }
            }
        }
    }
    let aug: Vec<Vec<i64>> = (0..r).map(|j| (0..r * n).map(|c| (c / n == j) as i64).collect()).collect();
    let e: Vec<Vec<i64>> = (0..d).map(|i| rels.iter().map(|w| w.iter().filter(|x| x.0 == i).map(|x| x.1).sum()).collect()).collect();
    r - rank_mod(&e, p) - (rank_mod(&[a.clone(), aug].concat(), p) - rank_mod(&a, p))
}
fn reduce(w: &[(usize, i64)]) -> Word {   // free reduction of a word
    let mut out: Word = Vec::new();
    for &x in w { if out.last() == Some(&(x.0, -x.1)) { out.pop(); } else { out.push(x) } }
    out
}
fn main() {
    let (x, y, xi, yi) = ((0usize, 1i64), (1usize, 1i64), (0usize, -1i64), (1usize, -1i64));
    let cw: Word = vec![x, y, xi, yi];   // the commutator [x, y]
    let pm4 = |p: [usize; 4], q: [usize; 4]| q.map(|i| p[i]);
    let pm5 = |p: [usize; 5], q: [usize; 5]| q.map(|i| p[i]);
    let qm = |a: [i64; 4], b: [i64; 4]| [a[0]*b[0]-a[1]*b[1]-a[2]*b[2]-a[3]*b[3], a[0]*b[1]+a[1]*b[0]+a[2]*b[3]-a[3]*b[2],
                                         a[0]*b[2]-a[1]*b[3]+a[2]*b[0]+a[3]*b[1], a[0]*b[3]+a[1]*b[2]-a[2]*b[1]+a[3]*b[0]];
    let sm = |u: [i64; 4], v: [i64; 4]| [(u[0]*v[0]+u[1]*v[2]) % 5, (u[0]*v[1]+u[1]*v[3]) % 5, (u[2]*v[0]+u[3]*v[2]) % 5, (u[2]*v[1]+u[3]*v[3]) % 5];
    let (z4, _) = table(&[1usize], &|a, b| (a + b) % 4, 0);
    let (v4, gv) = table(&[1usize, 2], &|a, b| a ^ b, 0);
    let (d4, gd) = table(&[[1, 2, 3, 0], [0, 3, 2, 1]], &pm4, [0, 1, 2, 3]);          // quarter turn, diagonal flip
    let (q8, gq) = table(&[[0, 1, 0, 0], [0, 0, 1, 0]], &qm, [1, 0, 0, 0]);          // quaternions i, j
    let (a5, ga) = table(&[[1, 0, 3, 2, 4], [0, 2, 4, 3, 1]], &pm5, [0, 1, 2, 3, 4]); // a = (01)(23), b = (124)
    let (sl, _) = table(&[[1, 1, 0, 1], [0, 4, 1, 0]], &sm, [1, 0, 0, 1]);           // det-1 matrices mod 5
    let mut res: BTreeMap<&str, Vec<(usize, Vec<i64>)>> = BTreeMap::new();
    for (nm, t, top) in [("Z/4", &z4, 2), ("Z/2 x Z/2", &v4, 2), ("D4", &d4, 1)] {
        let hs = bar(t, top);
        let h2 = if top == 2 { format!(", H_2 = {}", name(hs[1].0, &hs[1].1)) } else { String::new() };
        let dl = derived(t).len();
        println!("bar complex, {}: H_1 = {}{}; |G| / |[G,G]| = {} / {} = {}", nm, name(hs[0].0, &hs[0].1), h2, t.len(), dl, t.len() / dl);
        res.insert(nm, hs);
    }
    let (h1v, h2v) = (res["Z/2 x Z/2"][0].clone(), res["Z/2 x Z/2"][1].clone());
    assert!(res["Z/4"] == vec![(0, vec![4]), (0, vec![])] && h1v == (0, vec![2, 2]) && h2v == (0, vec![2]) && res["D4"] == vec![(0, vec![2, 2])]);
    let same = reduce(&[x, x, y, xi, xi, yi]) == reduce(&[vec![x], cw.clone(), vec![xi], cw.clone()].concat());
    println!("Hopf, upper bound: [x^2, y] = x [x,y] x^-1 [x,y] in the free group: {}", if same { "yes" } else { "no" });
    for (nm, t, gens) in [("D4", &d4, vec![gd[1], d4[gd[1]][gd[0]]]), ("Q8", &q8, gq.clone())] {
        let im: Vec<usize> = [vec![x, x], vec![y, y], cw.clone()].iter().map(|w| value(t, &gens, w)).collect();
        let cen = im.iter().all(|z| centre(t).contains(z));
        println!("Hopf, lower bound via {}: orders of the images of x^2, y^2, [x,y]: {:?}, all central: {}",
                 nm, im.iter().map(|&z| order(t, z)).collect::<Vec<_>>(), if cen { "yes" } else { "no" });
        assert!(same && cen && im[2] != 0);   // road 2: Hopf's formula
    }
    let bit = |f: u32, g: usize, h: usize| ((f >> (4 * g + h)) & 1) as usize;
    let cocycles: Vec<u32> = (0..1u32 << 16).filter(|&f| (0..64).all(|c| { let (g, h, k) = (c / 16, c / 4 % 4, c % 4);
        bit(f, h, k) ^ bit(f, g, h ^ k) ^ bit(f, g ^ h, k) ^ bit(f, g, h) == 0 })).collect();
    let cobound: BTreeSet<u32> = (0..16u32).map(|c| (0..16).map(|i| { let (g, h) = (i / 4, i % 4);
        (((c >> g) ^ (c >> h) ^ (c >> (g ^ h))) & 1) << (4 * g + h) }).sum()).collect();
    let (mut reps, mut seen, mut kinds) = (Vec::new(), BTreeSet::new(), BTreeMap::new());
    for &f in &cocycles {
        if seen.contains(&f) { continue }
        reps.push(f); for &b in &cobound { seen.insert(f ^ b); }
        let all: Vec<(usize, usize)> = (0..8).map(|i| (i / 4, i % 4)).collect();
        let (e, _) = table(&all, &|u: (usize, usize), v: (usize, usize)| ((u.0 + v.0 + bit(f, u.1, v.1)) % 2, u.1 ^ v.1), (bit(f, 0, 0), 0));
        let (ab, o4) = (centre(&e).len() == 8, (0..8).filter(|&u| order(&e, u) == 4).count());
        let k = match (ab, o4) { (true, 0) => "Z/2 x Z/2 x Z/2", (true, 4) => "Z/4 x Z/2", (false, 2) => "D4", (false, 6) => "Q8", _ => panic!() };
        *kinds.entry(k).or_insert(0) += 1;
    }
    let (hom, ext) = (gcd(h2v.1[0], 2), gcd(h1v.1[0], 2) * gcd(h1v.1[1], 2));
    println!("Z/2 x Z/2 by Z/2: {} cocycles / {} coboundaries = {} classes; Hom(H_2, Z/2) x Ext(H_1, Z/2) = {} x {} = {}",
             cocycles.len(), cobound.len(), reps.len(), hom, ext, hom * ext);
    println!("  classes by group: {}", kinds.iter().map(|(k, v)| format!("{} {}", k, v)).collect::<Vec<_>>().join(", "));
    assert!(reps.len() as i64 == hom * ext && hom * ext == 8 && kinds["D4"] + kinds["Q8"] == 4);   // road 3
    let rels: Vec<Word> = vec![vec![x, x], vec![y, y, y], [x, y].repeat(5)];
    let dims: Vec<usize> = [2, 3, 5].iter().map(|&p| fox_h2(&a5, &ga, &rels, p)).collect();
    let dimv = fox_h2(&v4, &gv, &[vec![x, x], vec![y, y], cw.clone()], 2);
    println!("A5 = <a, b | a^2, b^3, (ab)^5>: {} elements; dim H_2(A5; F_p) for p = 2, 3, 5: {:?}", a5.len(), dims);
    println!("A5: commutator subgroup {} elements, so H_1(A5) = 0; element orders {}", derived(&a5).len(), orders(&a5));
    let z = centre(&sl);
    let quot = tally(&(0..sl.len()).map(|g| (1..11).find(|&k| z.contains(&power(&sl, g, k))).unwrap()).collect::<Vec<_>>(), 2);
    println!("SL(2,5): {} elements, commutator subgroup {}, centre {} elements", sl.len(), derived(&sl).len(), z.len());
    println!("SL(2,5) element orders {}; mod the centre {}", orders(&sl), quot);
    let (inv_sl, inv_a5) = ((0..120).filter(|&g| order(&sl, g) == 2).count(), (0..60).filter(|&g| order(&a5, g) == 2).count());
    println!("involutions: SL(2,5) {}, A5 {}, A5 x Z/2 {}", inv_sl, inv_a5, 2 * inv_a5 + 1);
    assert!(dims == vec![1, 0, 0] && dimv == 3 && derived(&a5).len() == 60 && derived(&sl).len() == 120 && z.len() == 2);
    assert!(quot == orders(&a5) && inv_sl == 1);   // road 4: SL(2,5) realises Z/2
    println!("mistake 1, H_2 with F_2 coefficients read as H_2: dimension {}, truth Z/2 (dimension 1)", dimv);
    println!("mistake 2, central extensions of Z/2 x Z/2 counted by H_2 alone: {}, truth {}", hom, reps.len());
    println!("mistake 3, A5 x Z/2 taken for the extension: {} involutions, SL(2,5) has {}", 2 * inv_a5 + 1, inv_sl);
    println!("ALL CHECKS PASS");
}

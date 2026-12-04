// Local rings and Krull-Schmidt -- the same check as the Python, in Rust.  No
// crates.  Every group, ring and map is finite or exact and searched in full.
// G = Z/4 + Z/2 + Z/2 is stored as 0..16, element (a, b, c) at 4a + 2b + c, and
// a subgroup is a 16-bit mask of the elements it holds.
type Q = (i64, i64); // (a, b) is a + b sqrt(-5)
type M = Vec<Vec<i32>>; // a matrix over F_2
fn fitting(f: &[usize], zero: usize) -> (usize, Vec<usize>, Vec<usize>) {
    let all: Vec<usize> = (0..f.len()).collect();
    let (mut g, mut n) = (all.clone(), 0);
    let ki = |h: &Vec<usize>| -> (Vec<usize>, Vec<usize>) {
        let ker: Vec<usize> = all.iter().cloned().filter(|&x| h[x] == zero).collect();
        let mut im: Vec<usize> = h.clone(); im.sort(); im.dedup(); (ker, im) };
    loop {
        g = all.iter().map(|&x| f[g[x]]).collect(); n += 1;
        let g2: Vec<usize> = all.iter().map(|&x| g[g[x]]).collect();
        let (k1, i1) = ki(&g); if (k1.clone(), i1.clone()) == ki(&g2) { return (n, k1, i1); }
    }
}
fn add(x: usize, y: usize) -> usize { ((x / 4 + y / 4) % 4) * 4 + (((x / 2) % 2 + (y / 2) % 2) % 2) * 2 + (x % 2 + y % 2) % 2 }
fn times(n: usize, x: usize) -> usize { ((n * (x / 4)) % 4) * 4 + ((n * ((x / 2) % 2)) % 2) * 2 + (n * (x % 2)) % 2 }
fn span(gens: &[usize]) -> u32 {
    let mut s: u32 = 1;
    loop { let mut t = s;
        for x in 0..16 { if s >> x & 1 == 1 { for &g in gens { t |= 1 << add(x, g); } } }
        if t == s { return s; } s = t; }
}
fn sz(h: u32) -> usize { h.count_ones() as usize }
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn search(indec: &[u32], start: usize, chosen: &mut Vec<u32>, order: usize, decs: &mut Vec<Vec<usize>>) {
    if order == 16 {
        let gens: Vec<usize> = (0..16).filter(|&x| chosen.iter().any(|&h| h >> x & 1 == 1)).collect();
        if sz(span(&gens)) == 16 { let mut d: Vec<usize> = chosen.iter().map(|&h| sz(h)).collect(); d.sort(); d.reverse(); decs.push(d); } }
    for i in start..indec.len() { if order * sz(indec[i]) <= 16 {
        chosen.push(indec[i]); search(indec, i + 1, chosen, order * sz(indec[i]), decs); chosen.pop(); } }
}
fn mm(x: &M, y: &M) -> M { let n = x.len();
    (0..n).map(|i| (0..n).map(|j| (0..n).map(|t| x[i][t] * y[t][j]).sum::<i32>() % 2).collect()).collect() }
fn madd(x: &M, y: &M) -> M { x.iter().zip(y).map(|(r, s)| r.iter().zip(s).map(|(a, b)| (a + b) % 2).collect()).collect() }
fn local(ring: &[M]) -> (usize, usize, bool) { let n = ring[0].len();
    let one: M = (0..n).map(|i| (0..n).map(|j| (i == j) as i32).collect()).collect();
    let units: Vec<&M> = ring.iter().filter(|x| ring.iter().any(|y| mm(x, y) == one)).collect();
    let non: Vec<&M> = ring.iter().filter(|x| !units.contains(x)).collect();
    let ideal = non.iter().all(|x| non.iter().all(|y| non.contains(&&madd(x, y)))
        && ring.iter().all(|r| non.contains(&&mm(x, r)) && non.contains(&&mm(r, x))));
    (units.len(), non.len(), ideal) }
fn lr(t: (usize, usize, bool)) -> String { format!("units {}, non-units {}, non-units an ideal: {}", t.0, t.1, yn(t.2)) }
fn qm(x: Q, y: Q) -> Q { (x.0 * y.0 - 5 * x.1 * y.1, x.0 * y.1 + x.1 * y.0) }
fn qa(xs: &[Q]) -> Q { (xs.iter().map(|x| x.0).sum(), xs.iter().map(|x| x.1).sum()) }
const S: Q = (1, 1); const T: Q = (2, 0); const SB: Q = (1, -1);
fn phi(r: Q, u: Q) -> (Q, Q) { (qa(&[qm(r, S), qm(u, T)]), qa(&[qm(r, T), qm(u, SB)])) }
fn psi(x: Q, y: Q) -> (Q, Q) { let p = qa(&[qm(x, SB), qm(y, (-2, 0))]); let q = qa(&[qm(x, (-2, 0)), qm(y, S)]);
    assert!([p.0, p.1, q.0, q.1].iter().all(|c| c % 2 == 0)); ((p.0 / 2, p.1 / 2), (q.0 / 2, q.1 / 2)) }
fn main() {
    let z12: Vec<usize> = (0..12).collect();
    let dbl: Vec<usize> = z12.iter().map(|x| 2 * x % 12).collect();
    println!("Fitting on Z/12 = Z/4 + Z/3, f(x) = 2x; Z/4 sits as [0, 3, 6, 9], Z/3 as [0, 4, 8]");
    for k in 1..4u32 { let m = 2usize.pow(k) % 12;
        let ker: Vec<usize> = z12.iter().cloned().filter(|x| m * x % 12 == 0).collect();
        let mut im: Vec<usize> = z12.iter().map(|x| m * x % 12).collect(); im.sort(); im.dedup();
        let ov: Vec<usize> = ker.iter().cloned().filter(|x| im.contains(x)).collect();
        println!("f^{} = {}x: kernel {:?}, image {:?}, overlap {:?}", k, m, ker, im, ov); }
    let (n2, ker2, im2) = fitting(&dbl, 0);
    println!("stable from n = {}: f on the kernel 3 -> {} -> {}; on the image 4 -> {} -> {}", n2, dbl[3], dbl[dbl[3]], dbl[4], dbl[8]);
    let sizes: Vec<(usize, usize)> = (0..12).map(|k| (k, fitting(&z12.iter().map(|x| k * x % 12).collect::<Vec<_>>(), 0).1.len())).collect();
    println!("all 12 maps x -> kx, size of the nilpotent part: {}", sizes.iter().map(|(k, s)| format!("{}:{}", k, s)).collect::<Vec<_>>().join(" "));
    fn chain(n: usize) -> usize { (1..n).filter(|d| n % d == 0).map(|d| 1 + chain(d)).max().unwrap_or(0) } // subgroups of Z/n <-> divisors
    println!("length of Z/12: the longest chain of subgroups 0 < ... < Z/12 has {} steps (12 = 2 x 2 x 3)", chain(12));
    let mut subs: Vec<u32> = Vec::new();
    for x in 0..16 { for y in 0..16 { for z in 0..16 { let h = span(&[x, y, z]); if !subs.contains(&h) { subs.push(h); } } } }
    subs.sort_by_key(|&h| sz(h));
    let splits = |h: u32| subs.iter().any(|&a| subs.iter().any(|&b| sz(a) > 1 && sz(b) > 1 && sz(a) * sz(b) == sz(h)
        && a & b == 1 && a & h == a && b & h == b && a != h && b != h));
    let indec: Vec<u32> = subs.iter().cloned().filter(|&h| sz(h) > 1 && !splits(h)).collect();
    let cyclic = indec.iter().all(|&h| (0..16).any(|x| h >> x & 1 == 1 && span(&[x]) == h));
    let mut decs: Vec<Vec<usize>> = Vec::new();
    search(&indec, 0, &mut Vec::new(), 1, &mut decs);
    println!("G = Z/4 + Z/2 + Z/2: 16 elements, {} subgroups, {} indecomposable, all cyclic: {}", subs.len(), indec.len(), yn(cyclic));
    println!("ways to split G into indecomposables: {}; piece orders {:?} in every one: {}", decs.len(), decs[0], yn(decs.iter().all(|d| *d == decs[0])));
    let alt = [span(&[4]), span(&[10]), span(&[3])];
    let ag: Vec<usize> = (0..16).filter(|&x| alt.iter().any(|&h| h >> x & 1 == 1)).collect();
    println!("one of them: <(1,0,0)> + <(2,1,0)> + <(0,1,1)>, orders {:?}, builds G: {}", alt.iter().map(|&h| sz(h)).collect::<Vec<_>>(), yn(sz(span(&ag)) == 16));
    let g2: Vec<usize> = (0..16).filter(|&x| add(x, x) == 0).collect();
    let mut two_g: Vec<usize> = (0..16).map(|x| add(x, x)).collect(); two_g.sort(); two_g.dedup();
    let mut four_g: Vec<usize> = (0..16).map(|x| add(add(x, x), add(x, x))).collect(); four_g.sort(); four_g.dedup();
    println!("road two, sizes: |G[2]| = {} so 3 pieces; |2G| = {} so 1 piece of order 4 or more; |4G| = {}", g2.len(), two_g.len(), four_g.len());
    let (mut count, mut allok) = ([0usize; 3], true);
    for u in 0..16 { for &v in &g2 { for &w in &g2 {
        let f: Vec<usize> = (0..16).map(|x| add(add(times(x / 4, u), times((x / 2) % 2, v)), times(x % 2, w))).collect();
        let (_, ker, im) = fitting(&f, 0);
        let mut fi: Vec<usize> = im.iter().map(|&x| f[x]).collect(); fi.sort();
        allok &= ker.len() * im.len() == 16 && ker.iter().filter(|x| im.contains(x)).count() == 1 && fi == im;
        count[if ker.len() == 1 { 0 } else if im.len() == 1 { 1 } else { 2 }] += 1; } } }
    println!("endomorphisms of G: {}; automorphisms {}, nilpotent {}, split both ways {}; kernel + image = G every time: {}; splittings again, by orbits: {} / (2 x 2) = {}",
        16 * g2.len() * g2.len(), count[0], count[1], count[2], yn(allok), count[0], count[0] / 4);
    let units4: Vec<i32> = (0..4).filter(|a| (0..4).any(|b| a * b % 4 == 1)).collect();
    let non4: Vec<i32> = (0..4).filter(|a| !units4.contains(a)).collect();
    let nilp4: Vec<i32> = (0..4).filter(|&a: &i32| a.pow(4) % 4 == 0).collect();
    println!("End(Z/4) = Z/4: units {:?}, non-units {:?} = nilpotents {:?}, 2 + 2 = {}, closed: {}", units4, non4, nilp4, (2 + 2) % 4,
        yn(non4.iter().all(|a| non4.iter().all(|b| non4.contains(&((a + b) % 4))))));
    let non6: Vec<usize> = (0..6).filter(|a| (0..6).all(|b| a * b % 6 != 1)).collect();
    println!("Z/6: non-units {:?}; 2 + 3 = {}, a unit: {}, so Z/6 is not local", non6, (2 + 3) % 6, yn(!non6.contains(&((2 + 3) % 6))));
    let mut m2: Vec<M> = Vec::new(); let mut l3: Vec<M> = Vec::new();
    for a in 0..2 { for b in 0..2 { for c in 0..2 { for d in 0..2 {
        m2.push(vec![vec![a, b], vec![c, d]]); l3.push(vec![vec![a, b, c], vec![0, a, d], vec![0, 0, a]]); } } } }
    let t2: Vec<M> = m2.iter().filter(|x| x[1][0] == 0).cloned().collect();
    let (e11, e22): (M, M) = (vec![vec![1, 0], vec![0, 0]], vec![vec![0, 0], vec![0, 1]]);
    println!("End(Z/2 + Z/2) = 2 by 2 over F_2: {}; E11 + E22 = {:?}", lr(local(&m2)), madd(&e11, &e22));
    println!("T over F_2, upper triangular: {}", lr(local(&t2)));
    println!("L, 3 by 3 over F_2 with equal diagonal: {}", lr(local(&l3)));
    let e12: M = vec![vec![0, 1, 0], vec![0, 0, 0], vec![0, 0, 0]]; let e23: M = vec![vec![0, 0, 0], vec![0, 0, 1], vec![0, 0, 0]];
    let nil_l = l3.iter().filter(|x| x[0][0] == 0).all(|x| mm(&mm(x, x), x).iter().all(|r| r.iter().all(|&e| e == 0)));
    println!("in L: E12 E23 = {:?}, E23 E12 = {:?}; every non-unit cubes to 0: {}", mm(&e12, &e23), mm(&e23, &e12), yn(nil_l));
    let nrm = |x: Q| x.0 * x.0 + 5 * x.1 * x.1; // the norm a^2 + 5b^2; a unit has norm 1
    let norm2: Vec<Q> = (-3..4).flat_map(|a| (-3..4).map(move |b| (a, b))).filter(|&ab| nrm(ab) == 2).collect();
    let imod2: std::collections::BTreeSet<Q> = (0..2).flat_map(|a| (0..2).map(move |b| (a, b))) // I mod 2R, as R = Z + Z sqrt(-5)
        .map(|ab| { let p = qm(S, ab); (p.0.rem_euclid(2), p.1.rem_euclid(2)) }).collect();
    let sq: Vec<Q> = vec![qm(T, T), qm(T, S), qm(S, S)];
    println!("Z[sqrt(-5)], I = (2, 1 + sqrt(-5)): R/I has 4 / {} = {} elements; elements of norm 2 = {:?}, so I is not principal", imod2.len(), 4 / imod2.len(), norm2);
    println!("I^2 generators 4, 2 + 2sqrt(-5), -4 + 2sqrt(-5): {:?}; 2 = {:?}", sq, qa(&[sq[1], qm((-1, 0), sq[2]), qm((-1, 0), sq[0])]));
    let det = qa(&[qm(S, SB), qm((-1, 0), qm(T, T))]);
    println!("matrix [[1 + sqrt(-5), 2], [2, 1 - sqrt(-5)]]: determinant {:?} - {:?} = {:?}", qm(S, SB), qm(T, T), det);
    let rb: [(Q, Q); 4] = [((1, 0), (0, 0)), ((0, 1), (0, 0)), ((0, 0), (1, 0)), ((0, 0), (0, 1))];
    let ib: [(Q, Q); 4] = [(T, (0, 0)), (S, (0, 0)), ((0, 0), T), ((0, 0), S)];
    let back = rb.iter().all(|&(r, u)| { let (x, y) = phi(r, u); psi(x, y) == (r, u) })
        && ib.iter().all(|&(x, y)| { let (r, u) = psi(x, y); phi(r, u) == (x, y) });
    println!("R + R -> I + I: (1, 0) -> {:?}, (0, 1) -> {:?}; inverse lands in R + R, both round trips the identity: {}",
        phi((1, 0), (0, 0)), phi((0, 0), (1, 0)), yn(back));
    println!("End(R) = R is not local: 3 and -2 have norms {} and {}, not 1, so are non-units; 3 + (-2) = {}", nrm((3, 0)), nrm((-2, 0)), 3 - 2);
    let f1: Vec<usize> = z12.iter().cloned().filter(|&x| dbl[x] == 0).collect();
    let sh: Vec<usize> = f1.iter().cloned().filter(|x| dbl.contains(x)).collect();
    println!("mistake 1, stop at n = 1: kernel {:?} and image share {:?}, not a split", f1, sh);
    println!("mistake 2, a decomposable piece: Z/2 + Z/2 has non-units E11, E22 adding to the unit {:?}", madd(&e11, &e22));
    println!("mistake 3, infinite length: R + R = I + I with I not R, since norm-2 elements = {:?}", norm2);
    assert!(ker2 == vec![0, 3, 6, 9] && im2 == vec![0, 4, 8] && n2 == 2);
    let mut ss: Vec<usize> = sizes.iter().map(|p| p.1).collect(); ss.sort(); ss.dedup();
    assert!(ss == vec![1, 3, 4, 12] && allok);
    assert!(!decs.is_empty() && decs.iter().all(|d| *d == vec![4, 2, 2]) && 1usize << decs[0].len() == g2.len());
    assert!(cyclic && two_g.len() == 2 && four_g.len() == 1 && non4 == nilp4 && non4 == vec![0, 2]);
    assert!(nil_l && local(&l3) == (8, 8, true) && !local(&m2).2 && !local(&t2).2);
    assert!(det == (2, 0) && norm2.is_empty() && sq.iter().all(|x| x.0 % 2 == 0 && x.1 % 2 == 0) && back);
    assert!(count == [192, 128, 704] && decs.len() == 48 && decs.len() == count[0] / 4); // orbit count: |Aut G| / (2 x 2)
    assert!(chain(12) == 3 && non6 == vec![0, 2, 3, 4] && 4 / imod2.len() == 2 && nrm((3, 0)) == 9 && nrm((-2, 0)) == 4);
    println!("ALL CHECKS PASS");
}

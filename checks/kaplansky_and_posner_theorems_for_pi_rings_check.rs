// Kaplansky's and Posner's theorems -- the check behind the card.  std only, no crates.  Exact integers, SplitMix64 inputs.
// Roads: random inputs vs a matrix-unit formula, quaternions vs complex 2 by 2 matrices, adjugate vs Cayley-Hamilton.
use std::collections::BTreeMap;
type M = Vec<Vec<i128>>; type Q = [i128; 4]; type Gr = BTreeMap<u32, i128>;
struct Rng(u64);
impl Rng {
    fn next(&mut self) -> i128 {                // SplitMix64, mapped to -2..2
        self.0 = self.0.wrapping_add(0x9E3779B97F4A7C15); let mut z = (self.0 ^ (self.0 >> 30)).wrapping_mul(0xBF58476D1CE4E5B9);
        z = (z ^ (z >> 27)).wrapping_mul(0x94D049BB133111EB);
        ((z ^ (z >> 31)) % 5) as i128 - 2
    }
    fn mat(&mut self, n: usize) -> M { (0..n).map(|_| (0..n).map(|_| self.next()).collect()).collect() }
}
fn mm(a: &M, b: &M) -> M { (0..a.len()).map(|i| (0..b[0].len()).map(|j| (0..b.len()).map(|k| a[i][k] * b[k][j]).sum()).collect()).collect() }
fn ad(a: &M, b: &M) -> M { a.iter().zip(b).map(|(r, s)| r.iter().zip(s).map(|(x, y)| x + y).collect()).collect() }
fn sc(c: i128, a: &M) -> M { a.iter().map(|r| r.iter().map(|x| c * x).collect()).collect() }
fn eye(n: usize) -> M { (0..n).map(|i| (0..n).map(|j| (i == j) as i128).collect()).collect() }
fn e(n: usize, i: usize, j: usize) -> M { (0..n).map(|r| (0..n).map(|c| (r + 1 == i && c + 1 == j) as i128).collect()).collect() }
fn scal(a: &M) -> Option<i128> { if *a == sc(a[0][0], &eye(a.len())) { Some(a[0][0]) } else { None } }
fn join<T: ToString>(v: &[T]) -> String { v.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(", ") }
fn show(a: &M) -> String { format!("[{}]", join(&a.iter().map(|r| format!("[{}]", join(r))).collect::<Vec<_>>())) }
fn com(x: &M, y: &M) -> M { ad(&mm(x, y), &sc(-1, &mm(y, x))) }
fn perms(k: usize) -> Vec<(Vec<usize>, i128)> {
    if k == 0 { return vec![(vec![], 1)]; }
    perms(k - 1).into_iter().flat_map(|(p, s)| (0..k).map(move |pos| {  // insert k-1 at pos
        let mut q = p.clone(); q.insert(pos, k - 1); (q, if (k - 1 - pos) % 2 == 0 { s } else { -s }) })).collect()
}
fn s_k<T: Clone>(xs: &[T], mul: &dyn Fn(&T, &T) -> T, add: &dyn Fn(&T, &T) -> T, neg: &dyn Fn(&T) -> T) -> T {
    let mut tot: Option<T> = None;
    for (p, s) in perms(xs.len()) {
        let t = p[1..].iter().fold(xs[p[0]].clone(), |t, &i| mul(&t, &xs[i]));
        let t = if s < 0 { neg(&t) } else { t };
        tot = Some(match tot { None => t, Some(u) => add(&u, &t) });
    }
    tot.unwrap()
}
fn smat(xs: &[M]) -> M { s_k(xs, &|a, b| mm(a, b), &|a, b| ad(a, b), &|a| sc(-1, a)) }
fn gpoly(n: usize) -> BTreeMap<Vec<usize>, i128> {  // Formanek's polynomial in t_1..t_(n+1)
    let mut fac: Vec<(usize, usize)> = (1..n).map(|i| (0, i)).chain((1..n).map(|i| (n, i))).collect();
    for _ in 0..2 { for i in 1..n { for j in i + 1..n { fac.push((i, j)); } } }
    let mut poly = BTreeMap::from([(vec![0; n + 1], 1i128)]);
    for (a, b) in fac {
        let mut new = BTreeMap::new();             // multiply by (t_a - t_b)
        for (ex, cf) in &poly { for (v, s) in [(a, 1), (b, -1)] { let mut f = ex.clone(); f[v] += 1; *new.entry(f).or_insert(0) += s * cf; } }
        poly = new.into_iter().filter(|(_, c)| *c != 0).collect();
    }
    poly
}
fn g(x: &M, ys: &[M], poly: &BTreeMap<Vec<usize>, i128>) -> M {
    let n = x.len(); let (mut p, mut tot) = (vec![eye(n)], sc(0, &eye(n)));
    for _ in 0..2 * n { let nx = mm(p.last().unwrap(), x); p.push(nx); }
    for j in 0..n {
        let y: Vec<M> = ys[j..].iter().chain(ys[..j].iter()).cloned().collect();
        for (ex, cf) in poly {
            let mut m = p[ex[0]].clone();
            for (yy, &k) in y.iter().zip(&ex[1..]) { m = mm(&mm(&m, yy), &p[k]); }
            tot = ad(&tot, &sc(*cf, &m));
        }
    }
    tot
}
fn qm(a: &Q, b: &Q) -> Q {
    [a[0]*b[0] - a[1]*b[1] - a[2]*b[2] - a[3]*b[3], a[0]*b[1] + a[1]*b[0] + a[2]*b[3] - a[3]*b[2],
     a[0]*b[2] - a[1]*b[3] + a[2]*b[0] + a[3]*b[1], a[0]*b[3] + a[1]*b[2] - a[2]*b[1] + a[3]*b[0]]
}
fn phi(q: &Q) -> M {                           // a + bi becomes the real block [[a, -b], [b, a]]
    let z = [[(q[0], q[1]), (q[2], q[3])], [(-q[2], q[3]), (q[0], -q[1])]];
    (0..4).map(|r| (0..4).map(|s| { let (a, b) = z[r / 2][s / 2]; [[a, -b], [b, a]][r % 2][s % 2] }).collect()).collect()
}
fn crows(us: &[Q], xs: &[Q]) -> M { us.iter().flat_map(|u| (0..4).map(move |t| xs.iter().map(|x| qm(u, x)[t] - qm(x, u)[t]).collect())).collect() }
fn rank(m0: &M) -> usize {                     // fraction-free elimination on integers
    let (mut m, mut r) = (m0.clone(), 0);
    for col in 0..m[0].len() {
        let Some(p) = (r..m.len()).find(|&i| m[i][col] != 0) else { continue };
        m.swap(r, p);
        for i in (0..m.len()).filter(|&i| i != r) {
            let (a, b) = (m[r][col], m[i][col]);
            m[i] = m[i].iter().zip(&m[r]).map(|(x, y)| a * x - b * y).collect();
        }
        r += 1;
    }
    r
}
fn gm(a: &Gr, b: &Gr) -> Gr {                  // Grassmann algebra on e1..e4, basis = bitmasks
    let mut out = Gr::new(); for (&x, &u) in a { for (&y, &v) in b.iter().filter(|(y, _)| *y & x == 0) {
        let n = (0..4).flat_map(|i| (0..i).map(move |j| (i, j))).filter(|&(i, j)| x >> i & 1 == 1 && y >> j & 1 == 1).count();
        *out.entry(x | y).or_insert(0) += if n % 2 == 0 { u * v } else { -u * v };
    } }
    out.into_iter().filter(|(_, v)| *v != 0).collect()
}
fn gadd(a: &Gr, b: &Gr) -> Gr {
    let mut out = a.clone(); for (k, v) in b { *out.entry(*k).or_insert(0) += v; }
    out.into_iter().filter(|(_, v)| *v != 0).collect()
}
fn gneg(a: &Gr) -> Gr { a.iter().map(|(k, v)| (*k, -v)).collect() }
fn gs(a: &Gr) -> String {
    a.iter().map(|(k, v)| format!("{}e{}", match v { 1 => String::new(), -1 => "-".into(), _ => format!("{} ", v) },
        (0..4).filter(|i| k >> i & 1 == 1).map(|i| (i + 1).to_string()).collect::<Vec<_>>().join("e"))).collect::<Vec<_>>().join(" + ")
}
fn main() {
    let mut rng = Rng(2026); println!("1. The commutator square in M_2(Q)");
    let c = com(&e(2, 1, 2), &e(2, 2, 1)); println!("[e12, e21] = {}, its square = {}", show(&c), show(&mm(&c, &c)));
    assert!(mm(&c, &c) == eye(2));
    let cs: Vec<M> = (0..200).map(|_| { let x = rng.mat(2); let y = rng.mat(2); com(&x, &y) }).collect();
    let vals: Vec<Option<i128>> = cs.iter().map(|q| scal(&mm(q, q))).collect();
    assert!(vals.iter().zip(&cs).all(|(v, q)| *v == Some(q[1][0] * q[0][1] - q[0][0] * q[1][1])));
    println!("[x, y]^2 on 200 random pairs: {} scalar, {} nonzero", vals.iter().filter(|v| v.is_some()).count(),
        vals.iter().filter(|v| **v != Some(0)).count());
    println!("2. Formanek's central polynomial");
    for (n, trials, diag, cyc) in [(2usize, 100, vec![1i128, 3], vec![(1, 2), (2, 1)]), (3, 20, vec![1, 2, 4], vec![(1, 2), (2, 3), (3, 1)])] {
        let poly = gpoly(n); let deg = poly.keys().next().unwrap().iter().sum::<usize>() + n;
        let vals: Vec<Option<i128>> = (0..trials).map(|_| { let x = rng.mat(n);
            let ys: Vec<M> = (0..n).map(|_| rng.mat(n)).collect(); scal(&g(&x, &ys, &poly)) }).collect();
        println!("n = {}: G has {} terms, g has degree {}; {} random inputs: {} scalar, {} nonzero", n, poly.len(), deg, trials,
            vals.iter().filter(|v| v.is_some()).count(), vals.iter().filter(|v| matches!(v, Some(c) if *c != 0)).count());
        let x: M = (0..n).map(|i| (0..n).map(|j| if i == j { diag[i] } else { 0 }).collect()).collect();
        let val = g(&x, &cyc.iter().map(|&(i, j)| e(n, i, j)).collect::<Vec<M>>(), &poly);
        let disc: i128 = (0..n).flat_map(|i| (i + 1..n).map(move |j| (i, j))).map(|(i, j)| (diag[i] - diag[j]).pow(2)).product();
        println!("  X = diag({}), cycle of matrix units: g = {} I, discriminant {}", join(&diag), scal(&val).unwrap(), disc);
        assert!(deg == n * n && vals.iter().all(|v| v.is_some()) && val == sc(disc, &eye(n)));
    }
    let p2 = gpoly(2);
    println!("g(e11, e12, e21) = {}", show(&g(&e(2, 1, 1), &[e(2, 1, 2), e(2, 2, 1)], &p2)));
    println!("3. Kaplansky's bound");
    let bq: Vec<Q> = (0..4).map(|i| { let mut q = [0; 4]; q[i] = 1; q }).collect();
    let sq = |xs: &[Q]| s_k(xs, &|a, b| qm(a, b), &|a, b| [a[0] + b[0], a[1] + b[1], a[2] + b[2], a[3] + b[3]], &|a| a.map(|x| -x));
    let hom = bq.iter().map(|x| bq.iter().filter(|y| phi(&qm(x, y)) == mm(&phi(x), &phi(y))).count()).sum::<usize>();
    let (mut nz_h, mut nz_m) = (0, 0);
    for t in 0..256usize {
        let xs: Vec<Q> = (0..4).map(|p| bq[t >> (2 * (3 - p)) & 3]).collect();
        if sq(&xs).iter().any(|v| *v != 0) { nz_h += 1; }
        if smat(&xs.iter().map(phi).collect::<Vec<M>>()).iter().flatten().any(|v| *v != 0) { nz_m += 1; }
    }
    println!("complex matrices respect {} of {} basis products; s_4 on all 256 basis 4-tuples: {} nonzero, on the matrices: {}", hom, bq.len().pow(2), nz_h, nz_m);
    println!("s_3(i, j, k) = {}", sq(&bq[1..])[0]);
    let (rows, rc) = (crows(&bq[1..3], &bq), crows(&bq[..2], &bq[..2]));   // rc: C = R + Ri inside H
    println!("centre of H: commuting with i and j has rank {}, so the centre has dimension {}; H has dimension {} over it, the cap (4/2)^2 = {}",
        rank(&rows), 4 - rank(&rows), bq.len() / (4 - rank(&rows)), (4 / 2) * (4 / 2));
    assert!(hom == 16 && nz_h == 0 && nz_m == 0 && sq(&bq[1..]) == [-6, 0, 0, 0] && rank(&rows) == 3);
    println!("4. Posner's fractions");
    let c6 = com(&sc(6, &e(2, 1, 2)), &sc(6, &e(2, 2, 1))); let g6 = g(&sc(6, &e(2, 1, 1)), &[sc(6, &e(2, 1, 2)), sc(6, &e(2, 2, 1))], &p2);
    println!("in 6M_2(Z): [6e12, 6e21]^2 = {} I, g(6e11, 6e12, 6e21) = {} I", scal(&mm(&c6, &c6)).unwrap(), scal(&g6).unwrap());
    let s: M = vec![vec![2, 1], vec![0, 3]]; let (det, tr) = (s[0][0] * s[1][1] - s[0][1] * s[1][0], s[0][0] + s[1][1]);
    let adj: M = vec![vec![s[1][1], -s[0][1]], vec![-s[1][0], s[0][0]]];
    println!("s = {}: det {}, adjugate {}, s * adj = {} I", show(&s), det, show(&adj), scal(&mm(&s, &adj)).unwrap());
    assert!(adj == ad(&sc(tr, &eye(2)), &sc(-1, &s)) && mm(&s, &adj) == sc(det, &eye(2)) && mm(&adj, &s) == sc(det, &eye(2)));
    let (q, qb): (Q, Q) = ([1, 1, 1, 1], [1, -1, -1, -1]);
    println!("q = 1+i+j+k: q * conj(q) = {}, conj(q) * q = {}, as matrices {} I", qm(&q, &qb)[0], qm(&qb, &q)[0],
        scal(&mm(&phi(&q), &phi(&qb))).unwrap());
    assert!(qm(&q, &qb) == [4, 0, 0, 0] && qm(&qb, &q) == [4, 0, 0, 0] && mm(&phi(&q), &phi(&qb)) == sc(4, &eye(4)));
    println!("5. What breaks");
    let ge: Vec<Gr> = (0..4).map(|i| Gr::from([(1u32 << i, 1)])).collect();
    let gc = |x: &Gr, y: &Gr| gadd(&gm(x, y), &gneg(&gm(y, x)));
    let nz = (0..4096u32).filter(|t| !gc(&gc(&Gr::from([(t >> 8, 1)]), &Gr::from([(t >> 4 & 15, 1)])), &Gr::from([(t & 15, 1)])).is_empty()).count();
    let s4 = s_k(&ge, &|a, b| gm(a, b), &|a, b| gadd(a, b), &|a| gneg(a));
    println!("Grassmann: [[x, y], z] nonzero on {} of 4096 basis triples; e1e2 = {}, e2e1 = {}; s_4(e1, e2, e3, e4) = {}",
        nz, gs(&gm(&ge[0], &ge[1])), gs(&gm(&ge[1], &ge[0])), gs(&s4));
    assert!(nz == 0 && gm(&ge[1], &ge[0]) == Gr::from([(3, -1)]) && s4 == Gr::from([(15, 24)]));
    println!("[x, y]^2 read as an identity: at (e12, e21) it gives {}, not 0", show(&mm(&c, &c)));
    let dc = rank(&bq[..2].iter().map(|q| q.to_vec()).collect()); println!("C over R: commuting with 1 and i has rank {}, so [x, y] vanishes; dimension {} over R exceeds (2/2)^2 = {}; over its centre C, {}",
        rank(&rc), dc, (2 / 2) * (2 / 2), dc / (dc - rank(&rc)));
    let (e1, ei) = (e(3, 1, 1), ad(&eye(3), &sc(-1, &e(3, 1, 1))));  // Z x M_2(Z) as block matrices diag(a, A): (1, 0) and (0, I)
    let zb: Vec<M> = std::iter::once(e1.clone()).chain((2..4).flat_map(|i| (2..4).map(move |j| e(3, i, j)))).collect();
    let (cen, pr) = (zb.iter().filter(|w| [&e1, &ei].iter().all(|u| mm(u, w) == mm(w, u))).count(), mm(&e1, &ei));
    let ideal = zb.iter().filter(|w| mm(w, &e1) == sc(w[0][0], &e1) && mm(&e1, w) == sc(w[0][0], &e1)).count();  // stays in Q x 0
    println!("Z x M_2(Z): (1, 0) and (0, I) commute with {} of {} basis elements; their product = ({}, {}), not a domain; Q x 0 absorbs {} of {}, a proper ideal of the fractions",
        cen, zb.len(), pr[0][0], show(&pr[1..].iter().map(|r| r[1..].to_vec()).collect()), ideal, zb.len());
    assert!(rank(&rc) == 0 && dc == 2 && cen == 5 && ideal == 5 && pr == sc(0, &eye(3)) && ei != sc(ei[0][0], &e1));
    println!("ALL CHECKS PASS");
}

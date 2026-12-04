// Quasitriangular Hopf algebras and the Drinfeld double -- the check behind the card.
// std only.  k[Z/2] is checked over F_p; D(G) has whole-number structure constants,
// and its modules are built over F_7, which holds 1/2 and the cube roots of 1.
use std::collections::HashMap;
type T = HashMap<Vec<usize>, i64>;
type Mat = Vec<Vec<i64>>;
fn rank(mut rows: Mat, p: i64) -> usize {                  // Gaussian elimination mod p
    for row in rows.iter_mut() { for v in row.iter_mut() { *v = v.rem_euclid(p); } }
    let mut r = 0;
    for c in 0..rows[0].len() {
        let Some(piv) = (r..rows.len()).find(|&i| rows[i][c] != 0) else { continue };
        rows.swap(r, piv); let iv = pw(rows[r][c], p - 2, p);
        rows[r] = rows[r].iter().map(|v| v * iv % p).collect(); let rr = rows[r].clone();
        for i in (0..rows.len()).filter(|&i| i != r) { let f = rows[i][c]; rows[i] = rows[i].iter().zip(&rr).map(|(a, b)| (a - f * b).rem_euclid(p)).collect(); }
        r += 1;
    } r
}
fn pw(b: i64, e: i64, p: i64) -> i64 { (0..e).fold(1, |r, _| r * b % p) }
fn sg(v: i64, p: i64) -> i64 { if v > p / 2 { v - p } else { v } }            // a residue as a signed number
fn tf(b: bool) -> &'static str { if b { "True" } else { "False" } }
fn join<X: std::fmt::Display>(v: &[X], s: &str) -> String { v.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(s) }
// ---- part 1: k[Z/2] = span(1, g); a tensor is a list indexed by the bits of the g-powers ----
fn zmul(a: &[i64], b: &[i64], p: i64) -> Vec<i64> { let mut c = vec![0; a.len()]; for i in 0..a.len() { for j in 0..a.len() { c[i ^ j] = (c[i ^ j] + a[i] * b[j]) % p; } } c }
fn emb(r: &[i64], l0: &[usize], l1: &[usize]) -> Vec<i64> {      // leg 1 of R on slots l0, leg 2 on slots l1
    let mask = |l: &[usize]| l.iter().map(|s| 1usize << (2 - s)).sum::<usize>(); let mut t = vec![0; 8]; for i in 0..2 { for j in 0..2 { t[i * mask(l0) + j * mask(l1)] = r[2 * i + j]; } } t
}
fn unit(i: usize) -> Vec<i64> { (0..4).map(|k| (k == i) as i64).collect() }
fn qt(r: &[i64], p: i64) -> [bool; 4] {    // invertible?  (Delta x id)R = R13 R23?  (id x Delta)R = R13 R12?  Yang-Baxter?
    let (r12, r13, r23) = (emb(r, &[0], &[1]), emb(r, &[0], &[2]), emb(r, &[1], &[2]));
    [rank((0..4).map(|i| zmul(r, &unit(i), p)).collect(), p) == 4,
     emb(r, &[0, 1], &[2]) == zmul(&r13, &r23, p), emb(r, &[0], &[1, 2]) == zmul(&r13, &r12, p),
     zmul(&zmul(&r12, &r13, p), &r23, p) == zmul(&zmul(&r23, &r13, p), &r12, p)]
}
// ---- part 2: the Drinfeld double D(G); basis element b = x*n + g stands for delta_x g ----
struct D { n: usize, m: Vec<Vec<usize>>, e: usize, inv: Vec<usize>, g: Vec<Vec<usize>> }
fn perms(pool: Vec<usize>) -> Vec<Vec<usize>> {                   // lexicographic order
    if pool.is_empty() { return vec![vec![]]; }
    (0..pool.len()).flat_map(|i| { let mut rest = pool.clone(); let f = rest.remove(i);
        perms(rest).into_iter().map(move |mut q| { q.insert(0, f); q }) }).collect()
}
impl D {
    fn new(nn: usize) -> D {
        let g = perms((0..nn).collect()); let n = g.len();
        let m: Vec<Vec<usize>> = (0..n).map(|a| (0..n).map(|b| { let c: Vec<usize> = (0..nn).map(|k| g[a][g[b][k]]).collect(); g.iter().position(|h| *h == c).unwrap() }).collect()).collect();
        let e = g.iter().position(|h| *h == (0..nn).collect::<Vec<_>>()).unwrap();
        let inv = (0..n).map(|a| m[a].iter().position(|&v| v == e).unwrap()).collect();
        D { n, m, e, inv, g }
    }
    fn cj(&self, g: usize, y: usize) -> usize { self.m[self.m[g][y]][self.inv[g]] }
    // (delta_x g)(delta_y k) = [x = g y g^-1] delta_x gk
    fn bmul(&self, a: usize, b: usize) -> Option<usize> { let n = self.n; if a / n == self.cj(a % n, b / n) { Some(a / n * n + self.m[a % n][b % n]) } else { None } }
    fn tmul(&self, a: &T, b: &T) -> T {
        let mut c = T::new(); for (ka, va) in a { for (kb, vb) in b {
            if let Some(k) = ka.iter().zip(kb).map(|(&x, &y)| self.bmul(x, y)).collect::<Option<Vec<usize>>>() { *c.entry(k).or_insert(0) += va * vb; }
        } } c
    }
    fn dl(&self, b: usize) -> T { let n = self.n;               // Delta(delta_x g) = sum over yz = x of delta_y g (x) delta_z g
        (0..n * n).filter(|&k| self.m[k / n][k % n] == b / n).map(|k| (vec![k / n * n + b % n, k % n * n + b % n], 1)).collect()
    }
    fn module(&self, x: usize, rep: &dyn Fn(usize) -> Mat, d: usize) -> Vec<Mat> {   // k[G] (x)_{k[Z(x)]} rho
        let n = self.n; let mut tk: Vec<(usize, usize)> = vec![];
        for g in (0..n).rev() { let k = self.cj(g, x); match tk.iter().position(|p| p.0 == k) { Some(i) => tk[i].1 = g, None => tk.push((k, g)) } }
        let t: Vec<usize> = tk.iter().map(|p| p.1).collect(); let s = t.len() * d;
        (0..n * n).map(|b| {
            let (y, g) = (b / n, b % n); let mut mm = vec![vec![0; s]; s];
            for (i, &ti) in t.iter().enumerate() {
                let j = (0..t.len()).find(|&j| self.cj(t[j], x) == self.cj(self.m[g][ti], x)).unwrap();
                let z = rep(self.m[self.inv[t[j]]][self.m[g][ti]]);           // g t_i = t_j z with z in Z(x)
                for a in 0..d { for c in 0..d { mm[j * d + a][i * d + c] = z[a][c] * (self.cj(t[j], x) == y) as i64; } }
            }
            mm }).collect()
    }
    fn simples(&self) -> Vec<(usize, Vec<Mat>)> {                  // one module per (class rep x, simple module of Z(x))
        let (n, m, e) = (self.n, &self.m, self.e); let mut out = vec![];
        for x in (0..n).filter(|&x| (0..x).all(|y| (0..n).all(|g| self.cj(g, y) != x))) {
            let z: Vec<usize> = (0..n).filter(|&z| m[z][x] == m[x][z]).collect();
            let mut reps: Vec<(Box<dyn Fn(usize) -> Mat>, usize)> = vec![];
            if z.iter().all(|&a| z.iter().all(|&b| m[a][b] == m[b][a])) {   // Z(x) is cyclic here: characters
                let mut pp = vec![];
                for &c in &z { pp = vec![e]; while m[*pp.last().unwrap()][c] != e { pp.push(m[*pp.last().unwrap()][c]); } if pp.len() == z.len() { break; } }
                let w = pw(3, 6 / z.len() as i64, 7);
                for k in 0..z.len() { let pp = pp.clone(); reps.push((Box::new(move |q| vec![vec![pw(w, (k * pp.iter().position(|&v| v == q).unwrap()) as i64, 7)]]), 1)); }
            } else {                                                        // Z(x) = S_3: trivial, sign, standard
                let (g1, g2) = (self.g.clone(), self.g.clone());
                reps.push((Box::new(|_| vec![vec![1]]), 1));
                reps.push((Box::new(move |q| { let s = (0..3).map(|i| (i + 1..3).filter(|&j| g1[q][i] > g1[q][j]).count()).sum::<usize>(); vec![vec![if s % 2 == 0 { 1 } else { 6 }]] }), 1));
                reps.push((Box::new(move |q| (0..2).map(|r| (0..2).map(|i| ((g2[q][i] == r) as i64 - (g2[q][2] == r) as i64).rem_euclid(7)).collect()).collect()), 2));
            }
            for (r, d) in &reps { out.push((x, self.module(x, r.as_ref(), *d))); }
        } out
    }
}
fn mat(a: &Mat, b: &Mat) -> Mat { (0..a.len()).map(|i| (0..b[0].len()).map(|j| (0..b.len()).map(|k| a[i][k] * b[k][j]).sum::<i64>() % 7).collect()).collect() }
fn kron(a: &Mat, b: &Mat) -> Mat { let l = b.len(); (0..a.len() * l).map(|i| (0..a[0].len() * l).map(|j| a[i / l][j / l] * b[i % l][j % l] % 7).collect()).collect() }
fn summ(ms: &[Mat], d: usize) -> Mat { (0..d).map(|i| (0..d).map(|j| ms.iter().map(|m| m[i][j]).sum::<i64>() % 7).collect()).collect() }
fn hom(a1: &[Mat], a2: &[Mat]) -> usize {                          // dimension of {X : X A1(b) = A2(b) X for all b}
    let (d1, d2) = (a1[0].len(), a2[0].len());
    d1 * d2 - rank(a1.iter().zip(a2).flat_map(|(p, q)| (0..d2 * d1).map(move |rc| { let (r, c) = (rc / d1, rc % d1);
        (0..d1 * d2).map(|v| p[v % d1][c] * (v / d1 == r) as i64 - q[r][v / d1] * (v % d1 == c) as i64).collect() })).collect(), 7)
}
fn braid(a: &[Mat], b: &[Mat], r: &T) -> (Mat, Mat) {              // c = flip . R on A (x) B, and the plain flip
    let (da, db) = (a[0].len(), b[0].len());
    let p: Mat = (0..da * db).map(|i| (0..da * db).map(|j| (j == (i % da) * db + i / da) as i64).collect()).collect();
    (mat(&p, &summ(&r.keys().map(|k| kron(&a[k[0]], &b[k[1]])).collect::<Vec<_>>(), da * db)), p)
}
fn main() {
    println!("k[Z/2]: 2R on (1x1, 1xg, gx1, gxg) = (1, 1, 1, -1)");
    let mut r = vec![];
    for p in [3i64, 5, 7] {
        let h = pw(2, p - 2, p); r = vec![h, h, h, p - h]; let q = qt(&r, p);
        println!("F_{}: R R = 1 {}, invertible/QT2/QT3/Yang-Baxter ({})", p, tf(zmul(&r, &r, p) == vec![1, 0, 0, 0]), join(&q.iter().map(|&b| tf(b)).collect::<Vec<_>>(), ", "));
        assert!(zmul(&r, &r, p) == vec![1, 0, 0, 0] && q.iter().all(|&b| b));
    }
    let (p, h) = (7i64, 4i64);
    let mut vals = vec![]; for s in [1i64, -1] { for t in [1i64, -1] { vals.push(sg((0..2).map(|i| (0..2).map(|j| r[2 * i + j] * s.pow(i as u32) * t.pow(j as u32)).sum::<i64>()).sum::<i64>().rem_euclid(p), p)); } }
    println!("R on triv x triv, triv x sign, sign x triv, sign x sign: {}", join(&vals, " "));
    let u: Vec<i64> = (0..2).map(|t| (0..4).filter(|&k| (k / 2) ^ (k % 2) == t).map(|k| r[k]).sum::<i64>() % p).collect();
    println!("Drinfeld element u = sum S(b_i) a_i = {}", if u == vec![0, 1] { "g".to_string() } else { format!("{:?}", u) });
    let cnt: Vec<usize> = [2i64, 3, 5, 7].iter().map(|&q| (0..q.pow(4)).filter(|k| { let z = qt(&(0..4).map(|i| k / q.pow(3 - i) % q).collect::<Vec<_>>(), q); z[0] && z[1] && z[2] }).count()).collect();
    println!("R-matrices of k[Z/2] by search over all p^4: F_2 F_3 F_5 F_7 = {}", join(&cnt, " "));
    let bad = rank((0..4).map(|i| zmul(&[h; 4], &unit(i), p)).collect(), p);
    println!("wrong sign 2R' = (1, 1, 1, 1): rank {} of 4, not invertible", bad);
    assert!(vals == vec![1, 1, 1, -1] && u == vec![0, 1] && cnt == vec![1, 2, 2, 2] && bad == 1);
    for (nn, name) in [(3usize, "S_3"), (2, "Z/2")] {
        let dd = D::new(nn); let (n, e) = (dd.n, dd.e); let one: Vec<usize> = (0..n).map(|x| x * n + e).collect();
        let mk = |f: &dyn Fn(usize) -> usize| -> T { let mut t = T::new(); for g in 0..n { for x in 0..n { t.insert(vec![g * n + e, x * n + f(g)], 1); } } t };
        let (r, ri) = (mk(&|g| g), mk(&|g| dd.inv[g]));
        let inv_ok = dd.tmul(&r, &ri) == one.iter().flat_map(|&a| one.iter().map(move |&b| (vec![a, b], 1))).collect::<T>();
        let qt1 = (0..n * n).all(|b| { let op: T = dd.dl(b).keys().map(|k| (vec![k[1], k[0]], 1)).collect(); dd.tmul(&r, &dd.dl(b)) == dd.tmul(&op, &r) });
        let leg = |s: usize| -> T { r.keys().flat_map(|k| one.iter().map(move |&u| { let mut v = k.clone(); v.insert(s, u); (v, 1) })).collect() };
        let (r12, r13, r23) = (leg(2), leg(1), leg(0));
        let qt2 = r.keys().flat_map(|k| dd.dl(k[0]).into_keys().map(move |a| (vec![a[0], a[1], k[1]], 1))).collect::<T>() == dd.tmul(&r13, &r23);
        let qt3 = r.keys().flat_map(|k| dd.dl(k[1]).into_keys().map(move |b| (vec![k[0], b[0], b[1]], 1))).collect::<T>() == dd.tmul(&r13, &r12);
        let ybe = dd.tmul(&dd.tmul(&r12, &r13), &r23) == dd.tmul(&dd.tmul(&r23, &r13), &r12);
        println!("D({}): dimension {} = |G|^2, R R^-1 = 1 {}; QT1 on all {} basis elements {}", name, n * n, tf(inv_ok), n * n, tf(qt1));
        println!("D({}): QT2 {}, QT3 {}, Yang-Baxter R12 R13 R23 = R23 R13 R12 {}", name, tf(qt2), tf(qt3), tf(ybe));
        assert!(inv_ok && qt1 && qt2 && qt3 && ybe);
        let s = dd.simples(); let dims: Vec<usize> = s.iter().map(|(_, m)| m[0].len()).collect();
        let ok = s.iter().all(|(_, m)| (0..n * n).all(|a| (0..n * n).all(|b| mat(&m[a], &m[b]) == match dd.bmul(a, b) { Some(c) => m[c].clone(), None => vec![vec![0; m[0].len()]; m[0].len()] })));
        let schur = s.iter().enumerate().all(|(i, (_, a))| s.iter().enumerate().all(|(j, (_, b))| hom(a, b) == (i == j) as usize));
        assert!(ok && schur);
        let mut sizes: Vec<(usize, usize)> = vec![];
        for (x, _) in &s { if !sizes.iter().any(|p| p.0 == *x) { let mut c: Vec<usize> = (0..n).map(|g| dd.cj(g, *x)).collect(); c.sort(); c.dedup(); sizes.push((*x, c.len())); } }
        for &(x, cl) in &sizes { println!("class size {}, centraliser order {}: simple dimensions {}", cl, n / cl, join(&s.iter().filter(|(y, _)| *y == x).map(|(_, m)| m[0].len()).collect::<Vec<_>>(), " ")); }
        let sq: usize = dims.iter().map(|d| d * d).sum();
        println!("{} simples, modules {}, Hom table = identity True; squares {} = {}", s.len(), tf(ok), join(&dims.iter().map(|d| d * d).collect::<Vec<_>>(), " + "), sq);
        let gens: Vec<T> = (0..n).map(|y| [(vec![y * n + e], 1)].into_iter().collect()).chain((0..n).map(|g| (0..n).map(|x| (vec![x * n + g], 1)).collect())).collect();
        let cols: Mat = (0..n * n).map(|b| { let bb: T = [(vec![b], 1)].into_iter().collect(); gens.iter().flat_map(|h| { let (l, rr) = (dd.tmul(&bb, h), dd.tmul(h, &bb)); (0..n * n).map(move |c| l.get(&vec![c]).unwrap_or(&0) - rr.get(&vec![c]).unwrap_or(&0)) }).collect() }).collect();
        let pairs: Vec<(usize, usize)> = (0..n).flat_map(|a| (0..n).map(move |b| (a, b))).filter(|&(a, b)| dd.m[a][b] == dd.m[b][a]).collect();
        let mut orb: Vec<(usize, usize)> = pairs.iter().map(|&(a, b)| (0..n).map(|g| (dd.cj(g, a), dd.cj(g, b))).min().unwrap()).collect(); orb.sort(); orb.dedup();
        let cen = n * n - rank(cols, 7);
        println!("centre dimension {}, commuting pairs {}, orbits {}", cen, pairs.len(), orb.len());
        assert!(sq == n * n && cen == s.len() && cen == orb.len());
        if nn == 2 {
            let (c1, _) = braid(&s[1].1, &s[2].1, &r); let (c2, _) = braid(&s[2].1, &s[1].1, &r);
            println!("toric code e x m: double braid c(m,e) c(e,m) = {}", sg(mat(&c2, &c1)[0][0], 7));
            assert!(mat(&c2, &c1) == vec![vec![6]]); continue;
        }
        let v = &s[3].1; let (c, pf) = braid(v, v, &r); let dv = c.len(); let id: Mat = (0..dv).map(|i| (0..dv).map(|j| (i == j) as i64).collect()).collect();
        let rt: Vec<Mat> = (0..36).map(|b| summ(&dd.dl(b).keys().map(|k| kron(&v[k[0]], &v[k[1]])).collect::<Vec<_>>(), dv)).collect();
        let lin = rt.iter().all(|x| mat(&c, x) == mat(x, &c));
        let (mut order, mut cc) = (1, c.clone()); while cc != id { cc = mat(&cc, &c); order += 1; }
        let flip = rt.iter().filter(|x| mat(&pf, x) == mat(x, &pf)).count();
        println!("V = (transpositions, trivial), dim {}: c module map {}, invertible {}, order of c on V x V {}", v[0].len(), tf(lin), tf(rank(c.clone(), 7) == dv), order);
        println!("plain flip commutes with {} of 36 basis elements", flip);
        println!("wrong pairing (class with all irreps of G): squares sum to {}", sizes.iter().map(|p| p.1 * p.1).sum::<usize>() * n);
        assert!(lin && rank(c, 7) == dv && order == 3 && flip == 24);
    }
    println!("ALL CHECKS PASS");
}

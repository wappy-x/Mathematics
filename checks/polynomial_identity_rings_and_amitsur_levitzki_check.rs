// Polynomial identities -- the check behind the card.  std only, no crates.
// Matrices are vectors of integer rows.  Three roads: exact evaluation on a spanning set
// (enough for a multilinear polynomial), the rank of the evaluation map on all multilinear
// words of one degree, and seeded random integer matrices (SplitMix64, the same in Python).
use std::collections::{BTreeMap, BTreeSet};
type M = Vec<Vec<i64>>;
type V = BTreeMap<usize, u64>;
const P: u64 = 1_000_003;

fn mul(a: &M, b: &M) -> M {
    let n = a.len();
    (0..n).map(|i| (0..n).map(|j| (0..n).map(|k| a[i][k] * b[k][j]).sum()).collect()).collect()
}
fn lin(a: &M, b: &M, t: i64) -> M {
    a.iter().zip(b).map(|(r, s)| r.iter().zip(s).map(|(x, y)| x + t * y).collect()).collect()
}
fn unit(i: usize, j: usize, n: usize) -> M {
    (0..n).map(|r| (0..n).map(|c| ((r, c) == (i, j)) as i64).collect()).collect()
}
fn word(ms: &[&M]) -> M { ms[1..].iter().fold(ms[0].clone(), |acc, m| mul(&acc, m)) }
fn sign(p: &[usize]) -> i64 {
    let inv: usize = (0..p.len()).map(|i| (i + 1..p.len()).filter(|&j| p[i] > p[j]).count()).sum();
    1 - 2 * (inv % 2) as i64
}
fn perms(n: usize) -> Vec<Vec<usize>> {                // lexicographic, as itertools gives them
    if n == 0 { return vec![vec![]]; }
    (0..n).flat_map(|f| perms(n - 1).into_iter().map(move |rest| {
        std::iter::once(f).chain(rest.into_iter().map(|r| if r >= f { r + 1 } else { r })).collect() })).collect()
}
fn tuples(m: usize, d: usize) -> Vec<Vec<usize>> {
    if d == 0 { return vec![vec![]]; }
    tuples(m, d - 1).into_iter().flat_map(|t| (0..m).map(move |i| { let mut u = t.clone(); u.push(i); u })).collect()
}
fn zero(a: &M) -> bool { a.iter().all(|r| r.iter().all(|&x| x == 0)) }
fn s(ms: &[M]) -> M {                                  // standard polynomial s_k
    perms(ms.len()).iter().fold(vec![vec![0; ms[0].len()]; ms[0].len()],
        |acc, p| lin(&acc, &word(&p.iter().map(|&i| &ms[i]).collect::<Vec<_>>()), sign(p)))
}
fn br(a: &M, b: &M) -> M { lin(&mul(a, b), &mul(b, a), -1) }
fn tb(b: bool) -> &'static str { if b { "True" } else { "False" } }
fn pw(b: u64, e: u64) -> u64 { if e == 0 { 1 } else { pw(b * b % P, e / 2) * (if e % 2 == 1 { b } else { 1 }) % P } }
fn insert(basis: &mut BTreeMap<usize, V>, v: &BTreeMap<usize, i64>) -> bool {
    let mut v: V = v.iter().map(|(k, c)| (*k, c.rem_euclid(P as i64) as u64)).filter(|(_, c)| *c != 0).collect();
    while let Some((&k, &c)) = v.iter().next() {
        match basis.get(&k) {
            None => { let inv = pw(c, P - 2); basis.insert(k, v.iter().map(|(kk, x)| (*kk, x * inv % P)).collect()); return true; }
            Some(b) => for (kk, x) in b {
                let e = v.entry(*kk).or_insert(0);
                *e = (*e + P - c * x % P) % P;
                if *e == 0 { v.remove(kk); }
            },
        }
    }
    false
}
fn rank(vs: &[BTreeMap<usize, i64>]) -> usize { let mut b = BTreeMap::new(); vs.iter().filter(|v| insert(&mut b, v)).count() }
fn ident_dim(bs: &[M], d: usize) -> usize {           // d! minus the rank of evaluation on basis tuples
    let (ps, n) = (perms(d), bs[0].len());
    let mut rows = Vec::new();
    for t in tuples(bs.len(), d) {
        let ws: Vec<M> = ps.iter().map(|p| word(&p.iter().map(|&i| &bs[t[i]]).collect::<Vec<_>>())).collect();
        for (r, c) in (0..n * n).map(|k| (k / n, k % n)) {
            rows.push(ws.iter().enumerate().filter(|(_, w)| w[r][c] != 0).map(|(j, w)| (j, w[r][c])).collect()); }
    }
    ps.len() - rank(&rows)
}
struct Rng(u64);
impl Rng {
    fn next(&mut self) -> u64 {
        self.0 = self.0.wrapping_add(0x9E3779B97F4A7C15);
        let mut z = (self.0 ^ (self.0 >> 30)).wrapping_mul(0xBF58476D1CE4E5B9);
        z = (z ^ (z >> 27)).wrapping_mul(0x94D049BB133111EB);
        z ^ (z >> 31)
    }
    fn mat(&mut self, n: usize, upper: bool) -> M {
        (0..n).map(|r| (0..n).map(|c| if c >= r || !upper { (self.next() % 19) as i64 - 9 } else { 0 }).collect()).collect()
    }
}

fn main() {
    // Road 1: the staircase e11, e12, e22, e23, ... has exactly one ordering that multiplies to nonzero.
    let stair = |n: usize| -> Vec<M> { (0..2 * n - 1).map(|k| unit(k / 2, (k + 1) / 2, n)).collect() };
    let st = stair(2);
    println!("staircase in M_2: e11, e12, e22");
    for p in perms(3) {
        println!("order {} sign {:+} product {:?}", p.iter().map(|i| (i + 1).to_string()).collect::<String>(),
                 sign(&p), word(&p.iter().map(|&i| &st[i]).collect::<Vec<_>>()));
    }
    println!("s_3(e11, e12, e22) = {:?}; dimension bound s_{}, Amitsur-Levitzki s_4", s(&st), 2 * 2 + 1);
    assert_eq!(s(&st), unit(0, 1, 2));
    for n in [3usize, 4] {
        let (st, ps) = (stair(n), perms(2 * n - 1));
        let nz = ps.iter().filter(|p| !zero(&word(&p.iter().map(|&i| &st[i]).collect::<Vec<_>>()))).count();
        println!("staircase in M_{}: {} orderings, {} nonzero, s_{} = e1{}: {}; dimension bound s_{}, Amitsur-Levitzki s_{}",
                 n, ps.len(), nz, 2 * n - 1, n, tb(s(&st) == unit(0, n - 1, n)), n * n + 1, 2 * n);
        assert!(nz == 1 && s(&st) == unit(0, n - 1, n));
    }
    // Road 2: a multilinear polynomial vanishes on an algebra iff it vanishes on a basis.
    let e2: Vec<M> = (0..4).map(|m| unit(m / 2, m % 2, 2)).collect();
    let t2: Vec<M> = vec![unit(0, 0, 2), unit(0, 1, 2), unit(1, 1, 2)];
    let tup = tuples(4, 4);
    let rep = tup.iter().filter(|t| t.iter().collect::<BTreeSet<_>>().len() < 4).count();
    assert!(tup.iter().all(|t| zero(&s(&t.iter().map(|&i| e2[i].clone()).collect::<Vec<_>>()))));
    println!("s_4 on the M_2 basis: {} tuples, {} with a repeat, {} without, all zero", tup.len(), rep, tup.len() - rep);
    let dm: Vec<usize> = (1..=4).map(|d| ident_dim(&e2, d)).collect();
    let dt: Vec<usize> = (1..=4).map(|d| ident_dim(&t2, d)).collect();
    println!("multilinear identities, degree 1 to 4: M_2 {:?}, T_2 {:?}", dm, dt);
    assert!(dm == vec![0, 0, 0, 1] && dt == vec![0, 0, 0, 6]);
    let p4 = perms(4);
    let idx = |q: [usize; 4]| p4.iter().position(|p| p[..] == q[..]).unwrap();
    let pairs: Vec<[usize; 4]> = (0..4).flat_map(|a| (a + 1..4).map(move |b| {
        let r: Vec<usize> = (0..4).filter(|x| *x != a && *x != b).collect(); [a, b, r[0], r[1]] })).collect();
    let vecs: Vec<BTreeMap<usize, i64>> = pairs.iter().map(|&[a, b, c, d]| [(a, b, 1), (b, a, -1)].iter().flat_map(|&(p, q, g)|
        [(c, d, 1), (d, c, -1)].map(|(r, t, h)| (idx([p, q, r, t]), g * h))).collect()).collect();
    let s4: BTreeMap<usize, i64> = p4.iter().enumerate().map(|(j, p)| (j, sign(p))).collect();
    let both: Vec<_> = vecs.iter().cloned().chain([s4]).collect();
    let van = tuples(3, 4).iter().all(|t| pairs.iter().all(|&[a, b, c, d]| zero(&mul(&br(&t2[t[a]], &t2[t[b]]), &br(&t2[t[c]], &t2[t[d]])))));
    println!("T_2: {} products [x_a, x_b][x_c, x_d], rank {}, rank with s_4 {}, all zero on T_2: {}", pairs.len(), rank(&vecs), rank(&both), tb(van));
    assert!(rank(&vecs) == 6 && rank(&both) == 6 && van);
    // Multilinearising [x, y]^2 = 0 on T_2, and setting the copies equal again.
    let f = |x1: &M, x2: &M, y1: &M, y2: &M| -> M {
        lin(&lin(&mul(&br(x1, y1), &br(x2, y2)), &mul(&br(x1, y2), &br(x2, y1)), 1),
            &lin(&mul(&br(x2, y1), &br(x1, y2)), &mul(&br(x2, y2), &br(x1, y1)), 1), 1)
    };
    let lz = tuples(3, 4).iter().all(|t| zero(&f(&t2[t[0]], &t2[t[1]], &t2[t[2]], &t2[t[3]])));
    let (e12, e21) = (&e2[1], &e2[2]);
    let sq = mul(&br(e12, e21), &br(e12, e21));
    println!("linearised [x, y]^2 zero on all 81 T_2 basis tuples: {}; on M_2 f(e12, e12, e21, e21) = {:?}, [e12, e21]^2 = {:?}", tb(lz), f(e12, e12, e21, e21), sq);
    assert!(lz && f(e12, e12, e21, e21) == vec![vec![4, 0], vec![0, 4]]);
    // The Wagner-Hall identity: a 2 by 2 commutator squares to a scalar.
    let (x, y): (M, M) = (vec![vec![1, 2], vec![3, 4]], vec![vec![0, 1], vec![1, 0]]);
    let c = br(&x, &y);
    let det = c[0][0] * c[1][1] - c[0][1] * c[1][0];
    println!("x = {:?}, y = {:?}, xy = {:?}, yx = {:?}, c = {:?}, trace {}, det {}, c^2 = {:?}", x, y, mul(&x, &y), mul(&y, &x), c, c[0][0] + c[1][1], det, mul(&c, &c));
    assert_eq!(mul(&c, &c), vec![vec![-det, 0], vec![0, -det]]);
    // Road 3: seeded random integer matrices, entries -9 to 9.
    let mut rng = Rng(2026);
    let (n, mut tally) = (200usize, [0usize; 4]);
    for _ in 0..n {
        let (a, b, cc, d) = (rng.mat(2, false), rng.mat(2, false), rng.mat(2, false), rng.mat(2, false));
        tally[0] += zero(&s(&[a.clone(), b.clone(), cc.clone(), d])) as usize;
        tally[1] += zero(&s(&[a.clone(), b.clone(), cc.clone()])) as usize;
        tally[2] += zero(&br(&mul(&br(&a, &b), &br(&a, &b)), &cc)) as usize;
        let u: Vec<M> = (0..4).map(|_| rng.mat(2, true)).collect();
        tally[3] += zero(&mul(&br(&u[0], &u[1]), &br(&u[2], &u[3]))) as usize;
    }
    let s6 = (0..20).filter(|_| zero(&s(&(0..6).map(|_| rng.mat(3, false)).collect::<Vec<_>>()))).count();
    println!("random 2 by 2, {} trials: s_4 zero {}, s_3 zero {}, [[x, y]^2, z] zero {}", n, tally[0], tally[1], tally[2]);
    println!("random T_2, {} trials: [x, y][z, w] zero {}; random 3 by 3, 20 trials: s_6 zero {}", n, tally[3], s6);
    assert!(tally == [n, 0, n, n] && s6 == 20);
    // What breaks.
    let g = |m: &M| lin(&word(&[m, m, m]), &mul(m, m), -1);
    let two: M = vec![vec![2, 0], vec![0, 2]];
    let gz = e2.iter().filter(|e| zero(&g(e))).count();
    println!("mistake, x^3 - x^2 on the 4 units: zero {} of 4; at 2I: {:?}", gz, g(&two));
    let hall3 = br(&mul(&br(&unit(0, 1, 3), &unit(1, 0, 3)), &br(&unit(0, 1, 3), &unit(1, 0, 3))), &unit(0, 2, 3));
    println!("mistake, [[x, y]^2, z] on M_3 at e12, e21, e13: {:?}", hall3);
    assert!(gz == 4 && g(&two) == vec![vec![4, 0], vec![0, 4]] && hall3 == unit(0, 2, 3));
    let qmul = |a: [i64; 4], b: [i64; 4]| -> [i64; 4] {
        [a[0] * b[0] - a[1] * b[1] - a[2] * b[2] - a[3] * b[3], a[0] * b[1] + a[1] * b[0] + a[2] * b[3] - a[3] * b[2],
         a[0] * b[2] - a[1] * b[3] + a[2] * b[0] + a[3] * b[1], a[0] * b[3] + a[1] * b[2] - a[2] * b[1] + a[3] * b[0]]
    };
    let (qi, qj) = ([0, 1, 0, 0], [0, 0, 1, 0]);
    let qc: Vec<i64> = (0..4).map(|k| qmul(qi, qj)[k] - qmul(qj, qi)[k]).collect();
    println!("mistake, s_2 = xy - yx on the quaternions at i, j: {:?}", qc);
    println!("mistake, [x, y][z, w] on M_2 at e12, e21, e12, e21: {:?}", sq);
    assert!(qc == vec![0, 0, 0, 2] && sq == vec![vec![1, 0], vec![0, 1]]);
    println!("ALL CHECKS PASS");
}

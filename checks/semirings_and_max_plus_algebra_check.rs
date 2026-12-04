// Semirings and max-plus algebra -- the check behind the card.  std only, no crates.
// A semiring is a type with zero, one, add and mul.  Max-plus: add = max, mul = +, zero = None
// (minus infinity), one = 0.  Entry A[i][j] is the arrow from j to i.  Roads to the eigenvalue:
// every cycle's mean, Karp's formula, the periodic regime of x(k+1) = A x(k).  Roads to the
// eigenvector and best paths: the star as I + A + ... + A^(n-1) against Floyd-Warshall,
// and the three semirings against each other through homomorphisms.
use std::cmp::Ordering;
use std::collections::BTreeSet;

#[derive(Clone, Copy, PartialEq, Eq, Debug)]
struct Q(i128, i128); // exact fraction, denominator positive, lowest terms
fn gcd(a: i128, b: i128) -> i128 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn q(n: i128, d: i128) -> Q { let g = gcd(n, d) * d.signum(); Q(n / g, d / g) }
impl Q {
    fn add(self, o: Q) -> Q {
        q(self.0.checked_mul(o.1).unwrap() + o.0.checked_mul(self.1).unwrap(), self.1.checked_mul(o.1).unwrap())
    }
    fn sub(self, o: Q) -> Q { self.add(Q(-o.0, o.1)) }
    fn div(self, k: i128) -> Q { q(self.0, self.1.checked_mul(k).unwrap()) }
    fn f(self) -> f64 { self.0 as f64 / self.1 as f64 }
    fn s(self) -> String { if self.1 == 1 { self.0.to_string() } else { format!("{}/{}", self.0, self.1) } }
}
impl PartialOrd for Q { fn partial_cmp(&self, o: &Q) -> Option<Ordering> { Some(self.cmp(o)) } }
impl Ord for Q { fn cmp(&self, o: &Q) -> Ordering { self.0.checked_mul(o.1).unwrap().cmp(&o.0.checked_mul(self.1).unwrap()) } }

trait Semiring: Copy + PartialEq {
    fn zero() -> Self; fn one() -> Self; fn add(self, o: Self) -> Self; fn mul(self, o: Self) -> Self; fn s(self) -> String;
}
impl Semiring for u64 {
    fn zero() -> u64 { 0 } fn one() -> u64 { 1 } fn add(self, o: u64) -> u64 { self + o }
    fn mul(self, o: u64) -> u64 { self * o } fn s(self) -> String { self.to_string() }
}
#[derive(Clone, Copy, PartialEq)] struct Bo(u8);
impl Semiring for Bo {
    fn zero() -> Bo { Bo(0) } fn one() -> Bo { Bo(1) } fn add(self, o: Bo) -> Bo { Bo(self.0.max(o.0)) }
    fn mul(self, o: Bo) -> Bo { Bo(self.0.min(o.0)) } fn s(self) -> String { self.0.to_string() }
}
#[derive(Clone, Copy, PartialEq, Debug)] struct Mp(Option<Q>);
impl Semiring for Mp {
    fn zero() -> Mp { Mp(None) } fn one() -> Mp { Mp(Some(q(0, 1))) }
    fn add(self, o: Mp) -> Mp { match (self.0, o.0) { (None, _) => o, (_, None) => self, (Some(a), Some(b)) => Mp(Some(a.max(b))) } }
    fn mul(self, o: Mp) -> Mp { match (self.0, o.0) { (Some(a), Some(b)) => Mp(Some(a.add(b))), _ => Mp(None) } }
    fn s(self) -> String { match self.0 { None => "-inf".to_string(), Some(a) => a.s() } }
}
type M<T> = Vec<Vec<T>>;
fn mm<T: Semiring>(a: &M<T>, b: &M<T>) -> M<T> {
    (0..a.len()).map(|i| (0..b[0].len()).map(|j| (0..b.len()).fold(T::zero(), |t, k| t.add(a[i][k].mul(b[k][j])))).collect()).collect()
}
fn eye<T: Semiring>(n: usize) -> M<T> { (0..n).map(|i| (0..n).map(|j| if i == j { T::one() } else { T::zero() }).collect()).collect() }
fn madd<T: Semiring>(a: &M<T>, b: &M<T>) -> M<T> { a.iter().zip(b).map(|(r, t)| r.iter().zip(t).map(|(x, y)| x.add(*y)).collect()).collect() }
fn star_sum<T: Semiring>(a: &M<T>) -> M<T> {
    let (mut p, mut t) = (eye(a.len()), eye(a.len()));
    for _ in 1..a.len() { p = mm(&p, a); t = madd(&t, &p); }
    t
}
fn star_fw<T: Semiring>(a: &M<T>) -> M<T> {
    let (mut t, n) = (a.clone(), a.len());
    for k in 0..n { t = (0..n).map(|i| (0..n).map(|j| t[i][j].add(t[i][k].mul(t[k][j]))).collect()).collect(); }
    madd(&eye(n), &t)
}
fn row<T: Semiring>(r: &[T]) -> String { format!("[{}]", r.iter().map(|x| x.s()).collect::<Vec<_>>().join(", ")) }
fn rows<T: Semiring>(m: &M<T>) -> String { m.iter().map(|r| row(r)).collect::<Vec<_>>().join(", ") }
fn mp(x: i64) -> Mp { Mp(Some(q(x as i128, 1))) }
fn apply(a: &M<Mp>, x: &[Mp]) -> Vec<Mp> { a.iter().map(|r| r.iter().zip(x).fold(Mp(None), |t, (p, y)| t.add(p.mul(*y)))).collect() }
fn plus(c: Q, m: &M<Mp>) -> M<Mp> { m.iter().map(|r| r.iter().map(|x| Mp(Some(c)).mul(*x)).collect()).collect() }
fn cycles(n: usize, path: &mut Vec<usize>, out: &mut Vec<Vec<usize>>) {
    if !path.is_empty() { out.push(path.clone()); }
    for v in 0..n { if !path.contains(&v) && path.first().map_or(true, |&f| v > f) { path.push(v); cycles(n, path, out); path.pop(); } }
}

fn main() {
    println!("== the shuttle: A = [[1, 3], [2, 0]] over max-plus ==");
    let n = 2;
    let a: M<Mp> = vec![vec![mp(1), mp(3)], vec![mp(2), mp(0)]];
    let w = |i: usize, j: usize| a[i][j].0.unwrap();
    let mut cs = Vec::new();
    cycles(n, &mut Vec::new(), &mut cs);
    cs.sort_by_key(|c| c.len());
    let mut lam = q(-1000, 1);
    for c in &cs {
        let l = c.len();
        let wt = (0..l).fold(q(0, 1), |t, k| t.add(w(c[(k + 1) % l], c[k])));
        lam = lam.max(wt.div(l as i128));
        let names: Vec<String> = c.iter().chain([c[0]].iter()).map(|v| (v + 1).to_string()).collect();
        println!("cycle {}: weight {}, mean {}", names.join(" -> "), wt.s(), wt.div(l as i128).s());
    }
    let mut d: Vec<Vec<Q>> = vec![vec![q(0, 1); n]];
    for k in 0..n { let nx: Vec<Q> = apply(&a, &d[k].iter().map(|x| Mp(Some(*x))).collect::<Vec<_>>()).iter().map(|x| x.0.unwrap()).collect(); d.push(nx); }
    let karp = (0..n).map(|i| (0..n).map(|k| d[n][i].sub(d[k][i]).div((n - k) as i128)).min().unwrap()).max().unwrap();
    let mut x: Vec<Vec<Mp>> = vec![vec![mp(0), mp(0)]];
    for _ in 0..8 { let nx = apply(&a, &x[x.len() - 1]); x.push(nx); }
    let g = |k: usize, i: usize| x[k][i].0.unwrap();
    for k in 0..9 { println!("chart,{},{:.1},{:.1},{:.1}", k, g(k, 0).f(), g(k, 1).f(), lam.f() * k as f64); }
    let per: Vec<Q> = (1..7).filter(|&k| g(k + 2, 0).sub(g(k, 0)) == g(k + 2, 1).sub(g(k, 1))).map(|k| g(k + 2, 0).sub(g(k, 0)).div(2)).collect();
    println!("eigenvalue: largest cycle mean {}, Karp {}, periodic regime {} per step", lam.s(), karp.s(), per[0].s());
    assert!(lam == karp && karp == per[0] && lam == q(5, 2) && per.len() == 6);
    let b: M<Mp> = a.iter().map(|r| r.iter().map(|y| Mp(Some(y.0.unwrap().sub(lam)))).collect()).collect();
    println!("A - 5/2 = {}", rows(&b));
    let (bs, bf) = (star_sum(&b), star_fw(&b));
    println!("star of A - 5/2: {}", rows(&bs));
    let v: Vec<Mp> = bs.iter().map(|r| r[0]).collect();
    let av = apply(&a, &v);
    let lv: Vec<Mp> = v.iter().map(|y| Mp(Some(lam)).mul(*y)).collect();
    println!("v = {}, A v = {}, 5/2 + v = {}", row(&v), row(&av), row(&lv));
    assert!(bs == bf && av == lv && bs.iter().map(|r| r[1]).collect::<Vec<_>>() == v.iter().map(|y| Mp(Some(q(1, 2))).mul(*y)).collect::<Vec<_>>());
    let mut p = vec![eye::<Mp>(n)];
    for k in 1..9 { let nx = mm(&p[k - 1], &a); p.push(nx); }
    let kk = (1..7).find(|&k| p[k + 2] == plus(q(5, 1), &p[k])).unwrap();
    for k in 1..5 { println!("A^{} = {}", k, rows(&p[k])); }
    println!("cyclicity: A^(k+2) = 5 + A^k from k = {} on", kk);
    assert!(kk == 2 && p[3] != plus(q(5, 1), &p[1]));

    println!("== the project: Design 3, Order 2, Build 5, Test 1 days ==");
    let (dur, arrows, names) = ([3i64, 2, 5, 1], [(0, 1), (0, 2), (1, 2), (2, 3), (1, 3)], ["Design", "Order", "Build", "Test"]);
    let (mut mn, mut mb, mut mx) = (vec![vec![0u64; 4]; 4], vec![vec![Bo(0); 4]; 4], vec![vec![Mp(None); 4]; 4]);
    for &(j, i) in &arrows { mn[i][j] = 1; mb[i][j] = Bo(1); mx[i][j] = mp(dur[j]); }
    let (sn, sb, sm) = (star_sum(&mn), star_sum(&mb), star_sum(&mx));
    assert!(sn == star_fw(&mn) && sb == star_fw(&mb) && sm == star_fw(&mx));
    let lab = |m: Vec<String>| m.iter().enumerate().map(|(i, r)| format!("{}{}", names[i], r)).collect::<Vec<_>>().join(", ");
    println!("routes (N): {}", lab(sn.iter().map(|r| row(r)).collect()));
    println!("reach (B): {}", lab(sb.iter().map(|r| row(r)).collect()));
    println!("heaviest (max-plus): {}", lab(sm.iter().map(|r| row(r)).collect()));
    let hb: M<Bo> = sn.iter().map(|r| r.iter().map(|&y| Bo((y > 0) as u8)).collect()).collect();
    let hm: M<Bo> = sm.iter().map(|r| r.iter().map(|y| Bo(y.0.is_some() as u8)).collect()).collect();
    assert!(sb == hb && sb == hm);
    let start: Vec<Mp> = (0..4).map(|i| sm[i][0]).collect();
    println!("start days {}, finish day {}, routes D to T {}", row(&start), start[3].mul(mp(dur[3])).s(), sn[3][0]);
    assert!(start == vec![mp(0), mp(3), mp(5), mp(10)] && sn[3][0] == 3);

    println!("== homomorphisms, congruences and differences ==");
    let h = |m: u64| (m > 0) as u64;
    for a1 in 0..30u64 { for b1 in 0..30u64 { assert!(h(a1 + b1) == h(a1).max(h(b1)) && h(a1 * b1) == h(a1).min(h(b1))); } }
    let zc: Vec<String> = (0..30u64).filter(|&m| h(m) == 0).map(|m| m.to_string()).collect();
    println!("n -> [n > 0] from N to B: zero class [{}], h(1) = h(2) = {}", zc.join(", "), h(1));
    let z: Vec<(i64, i64)> = (0..7).flat_map(|a1| (0..7).map(move |b1| (a1, b1))).collect();
    let eq = |p: (i64, i64), r: (i64, i64)| p.0 + r.1 == p.1 + r.0;
    let pm = |p: (i64, i64), r: (i64, i64)| (p.0 * r.0 + p.1 * r.1, p.0 * r.1 + p.1 * r.0);
    for &(a1, b1) in &z { for &(c, d1) in z.iter().step_by(5) { for &(e, f) in &z { if eq((a1, b1), (e, f)) {
        assert!(eq((a1 + c, b1 + d1), (e + c, f + d1)) && eq(pm((a1, b1), (c, d1)), pm((e, f), (c, d1)))); } } } }
    for &p1 in &z { for &r in &z { assert!(eq(p1, r) == (p1.0 - p1.1 == r.0 - r.1)); } }
    let pr = pm((0, 3), (0, 2));
    println!("N to Z: (2, 5) and (0, 3) both stand for {}; (0, 3)(0, 2) = {:?}, standing for {}", 2 - 5, pr, pr.0 - pr.1);
    assert!(eq((2, 5), (0, 3)) && pr.0 - pr.1 == (-3) * (-2));
    let p2 = [(0u8, 0u8), (0, 1), (1, 0), (1, 1)];
    let beq = |p: (u8, u8), r: (u8, u8)| p.0.max(r.1) == p.1.max(r.0);
    let mut bad = Vec::new();
    for &p1 in &p2 { for &r in &p2 { for &t in &p2 { if beq(p1, r) && beq(r, t) && !beq(p1, t) { bad.push((p1, r, t)); } } } }
    println!("B with a + d = b + c: {:?} ~ {:?} ~ {:?} but not {:?} ~ {:?}", bad[0].0, bad[0].1, bad[0].2, bad[0].0, bad[0].2);
    let cls: BTreeSet<(u8, u8)> = p2.iter().map(|&p1| *p2.iter().filter(|&&r| [0u8, 1].iter().any(|&t| p1.0.max(r.1).max(t) == p1.1.max(r.0).max(t))).min().unwrap()).collect();
    println!("B with a + d + t = b + c + t: {} class, the zero ring", cls.len());
    assert!(!bad.is_empty() && cls.len() == 1);

    println!("== what breaks ==");
    let (tr, det) = (w(0, 0).add(w(1, 1)), w(0, 0).0 * w(1, 1).0 - w(0, 1).0 * w(1, 0).0);
    let root = ((tr.0 * tr.0 - 4 * det) as f64).sqrt() as i128;
    let ev = [q(tr.0 + root, 2), q(tr.0 - root, 2)];
    let big = (0..2).flat_map(|i| (0..2).map(move |j| (i, j))).map(|(i, j)| w(i, j)).max().unwrap();
    println!("largest entry {}, largest diagonal {}, ordinary eigenvalues {} and {}, max-plus {}", big.s(), w(0, 0).max(w(1, 1)).s(), ev[0].s(), ev[1].s(), lam.s());
    assert!(ev.iter().all(|e| e.0 * e.0 - tr.0 * e.0 + det == 0 && e.1 == 1) && !ev.contains(&lam));
    println!("star of A itself: (A^k)[1][1] at k = 2, 4, 6, 8: {}", [2, 4, 6, 8].iter().map(|&k| p[k][0][0].s()).collect::<Vec<_>>().join(", "));
    let r: M<Mp> = vec![vec![mp(2), Mp(None)], vec![mp(0), mp(1)]];
    for (lm, wv) in [(q(2, 1), vec![mp(0), mp(-2)]), (q(1, 1), vec![Mp(None), mp(0)])] {
        assert!(apply(&r, &wv) == wv.iter().map(|y| Mp(Some(lm)).mul(*y)).collect::<Vec<_>>());
        println!("reducible [[2, -inf], [0, 1]]: eigenvalue {} with v = {}", lm.s(), row(&wv));
    }
    println!("ALL CHECKS PASS");
}

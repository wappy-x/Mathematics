// Ore localisation and Goldie's theorem -- the same check as the Python, in Rust.
// No crates.  Fr is an exact fraction on i128 with checked arithmetic, so overflow stops the run.
// Matrices are 2 by 2 arrays of rows.  Free-algebra elements are maps word -> coefficient.
use std::collections::BTreeMap;

#[derive(Clone, Copy, PartialEq, Debug)]
struct Fr { n: i128, d: i128 }
fn gcd(a: i128, b: i128) -> i128 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
impl Fr {
    fn new(n: i128, d: i128) -> Fr {
        let g = gcd(n, d) * d.signum();
        Fr { n: n / g, d: d / g }
    }
    fn i(n: i128) -> Fr { Fr { n, d: 1 } }
    fn add(self, o: Fr) -> Fr {
        Fr::new(self.n.checked_mul(o.d).unwrap() + o.n.checked_mul(self.d).unwrap(), self.d.checked_mul(o.d).unwrap())
    }
    fn mul(self, o: Fr) -> Fr { Fr::new(self.n.checked_mul(o.n).unwrap(), self.d.checked_mul(o.d).unwrap()) }
    fn neg(self) -> Fr { Fr { n: -self.n, d: self.d } }
    fn div(self, o: Fr) -> Fr { self.mul(Fr::new(o.d, o.n)) }
}
fn fs(x: Fr) -> String { if x.d == 1 { format!("{}", x.n) } else { format!("{}/{}", x.n, x.d) } }

type M = [[Fr; 2]; 2];
fn m(a: [[i128; 2]; 2]) -> M { [[Fr::i(a[0][0]), Fr::i(a[0][1])], [Fr::i(a[1][0]), Fr::i(a[1][1])]] }
fn mul(a: &M, b: &M) -> M {
    let e = |i: usize, j: usize| a[i][0].mul(b[0][j]).add(a[i][1].mul(b[1][j]));
    [[e(0, 0), e(0, 1)], [e(1, 0), e(1, 1)]]
}
fn det(a: &M) -> Fr { a[0][0].mul(a[1][1]).add(a[0][1].mul(a[1][0]).neg()) }
fn adj(a: &M) -> M { [[a[1][1], a[0][1].neg()], [a[1][0].neg(), a[0][0]]] }   // adj(A) A = det(A) I
fn sc(c: Fr, a: &M) -> M { [[c.mul(a[0][0]), c.mul(a[0][1])], [c.mul(a[1][0]), c.mul(a[1][1])]] }
fn inv(a: &M) -> M { sc(Fr::i(1).div(det(a)), &adj(a)) }
fn show(a: &M) -> String { format!("[[{}, {}], [{}, {}]]", fs(a[0][0]), fs(a[0][1]), fs(a[1][0]), fs(a[1][1])) }
fn integral(a: &M) -> bool { a.iter().flatten().all(|x| x.d == 1) }
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }

fn rank(rows: Vec<Vec<i128>>) -> usize {                 // Gaussian elimination over Q, exact
    let mut rows: Vec<Vec<Fr>> = rows.iter().map(|r| r.iter().map(|&x| Fr::i(x)).collect()).collect();
    let mut r = 0;
    for c in 0..rows[0].len() {
        let p = match (r..rows.len()).find(|&i| rows[i][c].n != 0) { Some(p) => p, None => continue };
        rows.swap(r, p);
        for i in 0..rows.len() {
            if i != r && rows[i][c].n != 0 {
                let f = rows[i][c].div(rows[r][c]);
                let piv = rows[r].clone();
                for (u, v) in rows[i].iter_mut().zip(piv) { *u = u.add(f.mul(v).neg()) }
            }
        }
        r += 1;
    }
    r
}

type P = BTreeMap<String, i128>;
fn pmul(f: &P, g: &P, commute: bool) -> P {                // multiply free-algebra elements
    let mut out = P::new();
    for (u, a) in f {
        for (v, b) in g {
            let mut w = format!("{}{}", u, v);
            if commute { let mut cs: Vec<char> = w.chars().collect(); cs.sort(); w = cs.into_iter().collect() }
            *out.entry(w).or_insert(0) += a * b;
        }
    }
    out.retain(|_, c| *c != 0);
    out
}
fn words(n: usize) -> Vec<String> {                       // all words in x, y of length <= n, shortest first
    let (mut out, mut layer) = (vec![String::new()], vec![String::new()]);
    for _ in 0..n {
        layer = layer.iter().flat_map(|w| ["x", "y"].map(|c| format!("{}{}", w, c))).collect();
        out.extend(layer.clone());
    }
    out
}
fn one(w: String, c: i128) -> P { P::from([(w, c)]) }
fn matrix(cols: &[P], rows: &[String]) -> Vec<Vec<i128>> {
    rows.iter().map(|w| cols.iter().map(|c| *c.get(w).unwrap_or(&0)).collect()).collect()
}
fn solutions(w1: &[String], coef: &[[i128; 3]], commute: bool, right: bool) -> usize {
    let (x, y) = (one("x".into(), 1), one("y".into(), 1));
    let mut n = 0;
    for ca in coef {
        for cb in coef {
            let mk = |c: &[i128; 3]| -> P { w1.iter().cloned().zip(c.iter().copied()).filter(|p| p.1 != 0).collect() };
            let (f, g) = (mk(ca), mk(cb));
            let (l, r) = if right { (pmul(&x, &f, commute), pmul(&y, &g, commute)) } else { (pmul(&f, &x, commute), pmul(&g, &y, commute)) };
            if l == r { n += 1 }
        }
    }
    n
}

fn main() {
    // 1. M_2(Z) inside M_2(Q): move a denominator from the right to the left
    let (s, a) = (m([[2, 1], [0, 3]]), m([[1, 0], [1, 2]]));
    let d = det(&s);
    let (s1, a1) = (sc(d, &m([[1, 0], [0, 1]])), mul(&a, &adj(&s)));  // road one: s' = det(s) I, a' = a adj(s)
    let q = mul(&a, &inv(&s));
    println!("s = {}, det s = {}; a = {}", show(&s), fs(d), show(&a));
    println!("a s^-1 = {};  s^-1 a = {}", show(&q), show(&mul(&inv(&s), &a)));
    println!("road one: s' = {}, a' = {}; s'a = {}, a's = {}", show(&s1), show(&a1), show(&mul(&s1, &a)), show(&mul(&a1, &s)));
    let (mut key, mut best): (Option<(i128, i128, bool, usize, [i128; 4])>, M) = (None, s1);  // road two: search s' in -6..6
    for e0 in -6..7 { for e1 in -6..7 { for e2 in -6..7 { for e3 in -6..7 {
        let e = [e0, e1, e2, e3];
        let t = m([[e0, e1], [e2, e3]]);
        let dt = det(&t).n;
        if dt != 0 && integral(&mul(&t, &q)) {
            let k = (dt.abs(), e.iter().map(|x: &i128| x.abs()).max().unwrap(), dt < 0, e.iter().filter(|&&x| x < 0).count(), e);
            if key.map_or(true, |kk| k < kk) { key = Some(k); best = t }
        }
    }}}}
    let a2 = mul(&best, &q);
    println!("road two, search: s' = {}, det {}, a' = {}; s'a = {}, a's = {}", show(&best), fs(det(&best)), show(&a2), show(&mul(&best, &a)), show(&mul(&a2, &s)));
    let (t, b) = (m([[1, 1], [-1, 1]]), m([[0, 1], [1, 0]]));      // product of two left fractions
    let (u, c) = (sc(det(&t), &m([[1, 0], [0, 1]])), mul(&a, &adj(&t)));
    let ore_prod = mul(&inv(&mul(&u, &s)), &mul(&c, &b));
    let direct = mul(&mul(&inv(&s), &a), &mul(&inv(&t), &b));
    println!("(s^-1 a)(t^-1 b) with t = {}, b = {}: Ore rewrite u = {}, c = {}", show(&t), show(&b), show(&u), show(&c));
    println!("  (us)^-1 (cb) = {};  direct over Q = {}", show(&ore_prod), show(&direct));
    let qq = [[Fr::new(1, 2), Fr::new(1, 3)], [Fr::i(0), Fr::i(1)]];  // every rational matrix is a left fraction
    println!("{} = (6I)^-1 {}", show(&qq), show(&sc(Fr::i(6), &qq)));
    let mut bx: Vec<M> = Vec::new();
    for e0 in -2..3 { for e1 in -2..3 { for e2 in -2..3 { for e3 in -2..3 { bx.push(m([[e0, e1], [e2, e3]])) }}}}
    let zero = m([[0, 0], [0, 0]]);
    let is_zd = |mm: &M, set: &Vec<M>| set.iter().any(|x| *x != zero && (mul(x, mm) == zero || mul(mm, x) == zero));
    let zd: Vec<M> = bx.iter().filter(|mm| is_zd(mm, &bx)).cloned().collect();
    let sing: Vec<M> = bx.iter().filter(|mm| det(mm).n == 0).cloned().collect();
    println!("M_2(Z), entries -2..2: {} matrices, {} with det 0, {} zero divisors in the box", bx.len(), sing.len(), zd.len());
    let r3 = rank(vec![vec![1, 0], vec![0, 1], vec![1, 1]]);       // (1, 1) = (1, 0) + (0, 1)
    println!("left ideals R A, A with one row (1,0), (0,1), (1,1): rows have rank {}, so these three do not sum directly", r3);
    // 2. The free algebra Q<x, y>: x R and y R meet only in 0
    let (w2, w3) = (words(2), words(3));
    let right: Vec<P> = w2.iter().map(|w| one(format!("x{}", w), 1)).chain(w2.iter().map(|w| one(format!("y{}", w), -1))).collect();
    let left: Vec<P> = w2.iter().map(|w| one(format!("{}x", w), 1)).chain(w2.iter().map(|w| one(format!("{}y", w), -1))).collect();
    let (rr, rl) = (rank(matrix(&right, &w3)), rank(matrix(&left, &w3)));
    println!("(a, b) -> xa - yb on words of length <= 2: {} unknowns, rank {}", 2 * w2.len(), rr);
    println!("(a, b) -> ax - by on words of length <= 2: {} unknowns, rank {}", 2 * w2.len(), rl);
    let w1 = words(1);
    let mut coef: Vec<[i128; 3]> = Vec::new();
    for c0 in -1..2 { for c1 in -1..2 { for c2 in -1..2 { coef.push([c0, c1, c2]) }}}
    let (sr, sl, scm) = (solutions(&w1, &coef, false, true), solutions(&w1, &coef, false, false), solutions(&w1, &coef, true, true));
    println!("brute force, coefficients -1..1 on 1, x, y: {} pairs; xa = yb {}, ax = by {}; commuting x, y: {}", coef.len() * coef.len(), sr, sl, scm);
    let chain: Vec<P> = (0..5).flat_map(|i| w1.iter().map(move |w| one(format!("{}y{}", w, "x".repeat(i)), 1))).collect();
    let rc = rank(matrix(&chain, &words(6)));
    println!("left ideals R y x^i, i = 0..4, sampled by w y x^i with w = 1, x, y: {} words, rank {}, no word shared", chain.len(), rc);
    // 3. The house example T: upper triangular, Artinian, not semiprime
    let mut tri: Vec<M> = Vec::new();
    for e0 in -2..3 { for e1 in -2..3 { for e2 in -2..3 { tri.push(m([[e0, e1], [0, e2]])) }}}
    let regular = tri.iter().filter(|mm| !is_zd(mm, &tri)).count();
    let unit = tri.iter().filter(|mm| mm[0][0].n * mm[1][1].n != 0).count();
    let j = m([[0, 1], [0, 0]]);
    let jtj = [m([[1, 0], [0, 0]]), j, m([[0, 0], [0, 1]])].iter().all(|e| mul(&mul(&j, e), &j) == zero);
    println!("T, entries -2..2: {} matrices, {} regular, {} invertible in T", tri.len(), regular, unit);
    println!("J = {}: J^2 = {}; J T J = 0 on the basis: {}", show(&j), show(&mul(&j, &j)), yn(jtj));
    println!("mistake, take s' = s and a' = a: s a = {}, a s = {}", show(&mul(&s, &a)), show(&mul(&a, &s)));
    println!("mistake, invert E11 = [[1, 0], [0, 0]]: E22 E11 = {}, so E22 would be 0", show(&mul(&m([[0, 0], [0, 1]]), &m([[1, 0], [0, 0]]))));

    assert!(mul(&s1, &a) == mul(&a1, &s) && integral(&a2) && mul(&best, &a) == mul(&a2, &s));
    assert!(det(&best).n.abs() == d.n.abs());                                   // search finds |det s'| = |det s|
    assert!(r3 == 2);                                                           // three rows in a plane: not direct
    assert!(ore_prod == direct);                                                // Ore product = rational product
    assert!(zd == sing);                                                        // regular <=> det != 0
    assert!(rr == 2 * w2.len() && rl == 2 * w2.len());
    assert!(sr == 1 && sl == 1 && scm == 3);                                    // free: only zero; commuting: 3
    assert!(rc == chain.len());
    assert!(regular == unit && unit == 80 && mul(&j, &j) == zero);
    println!("ALL CHECKS PASS");
}

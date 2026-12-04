// Noetherian rings and Hopkins-Levitzki -- the same check as the Python, in Rust.  No crates.
// Part 1: R = [[Z, Q], [0, Q]] in exact fractions, one side at a time.  Part 2: every one-sided
// ideal of T_2(F_2), T_2(F_3), T_3(F_2), listed, against the Hopkins-Levitzki layer count.
// Part 3: leading coefficients of a left ideal of T_2(F_2)[x], two roads.  Part 4: what breaks.
#[derive(Clone, Copy, PartialEq)]
struct Fr { n: i128, d: i128 }
fn gcd(a: i128, b: i128) -> i128 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn fr(n: i128, d: i128) -> Fr { let g = gcd(n, d) * d.signum(); Fr { n: n / g, d: d / g } }
fn add(a: Fr, b: Fr) -> Fr { fr(a.n.checked_mul(b.d).unwrap() + b.n.checked_mul(a.d).unwrap(), a.d.checked_mul(b.d).unwrap()) }
fn mul(a: Fr, b: Fr) -> Fr { fr(a.n.checked_mul(b.n).unwrap(), a.d.checked_mul(b.d).unwrap()) }
fn div(a: Fr, b: Fr) -> Fr { mul(a, fr(b.d, b.n)) }
impl std::fmt::Display for Fr { fn fmt(&self, f: &mut std::fmt::Formatter) -> std::fmt::Result {
    if self.d == 1 { write!(f, "{}", self.n) } else { write!(f, "{}/{}", self.n, self.d) } } }
type T = (Fr, Fr, Fr);                           // [[a, b], [0, c]]
fn tmul(p: T, q: T) -> T { (mul(p.0, q.0), add(mul(p.0, q.1), mul(p.1, q.2)), mul(p.2, q.2)) }
fn in_zspan(q: Fr, g: Fr) -> bool { div(q, g).d == 1 }   // is q in the subgroup gZ of Q?
fn show(v: T) -> String { format!("({}, {}, {})", v.0, v.1, v.2) }
fn yn(claim: bool) -> &'static str { if claim { "yes" } else { "no" } }
fn z(n: i128) -> Fr { fr(n, 1) }
struct Ring { n: usize, p: usize, pos: Vec<(usize, usize)> }
impl Ring {                                      // T_n(F_p); an element is coded in base p
    fn dec(&self, c: usize) -> Vec<usize> { (0..self.pos.len()).map(|k| c / self.p.pow(k as u32) % self.p).collect() }
    fn enc(&self, v: &[usize]) -> usize { v.iter().enumerate().map(|(k, x)| x * self.p.pow(k as u32)).sum() }
    fn at(&self, i: usize, j: usize) -> usize { self.pos.iter().position(|&q| q == (i, j)).unwrap() }
    fn mul(&self, x: usize, y: usize) -> usize {
        let (a, b) = (self.dec(x), self.dec(y));
        self.enc(&self.pos.iter().map(|&(i, j)| (i..=j).map(|k| a[self.at(i, k)] * b[self.at(k, j)]).sum::<usize>() % self.p).collect::<Vec<_>>())
    }
    fn span(&self, vs: &[usize]) -> u128 {       // every F_p-combination, as a bit set of codes
        let mut cur: u128 = 1;
        for &v in vs { for w in self.members(cur) { for c in 0..self.p {
            let (a, b) = (self.dec(w), self.dec(v));
            cur |= 1u128 << self.enc(&a.iter().zip(&b).map(|(x, y)| (x + c * y) % self.p).collect::<Vec<_>>());
        } } }
        cur
    }
    fn members(&self, m: u128) -> Vec<usize> { (0..128).filter(|c| m >> c & 1 == 1).collect() }
    fn ideals(&self, left: bool) -> Vec<u128> {  // grow ideals one element at a time
        let basis: Vec<usize> = (0..self.pos.len()).map(|k| self.p.pow(k as u32)).collect();
        let close = |gens: &[usize]| {
            let prods: Vec<usize> = basis.iter().flat_map(|&b| gens.iter().map(move |&s| (b, s)))
                .map(|(b, s)| if left { self.mul(b, s) } else { self.mul(s, b) }).collect();
            self.span(&prods)
        };
        let all = self.span(&basis);
        let (mut seen, mut todo) = (vec![close(&[])], vec![close(&[])]);
        while let Some(i) = todo.pop() { for e in self.members(all & !i) {
            let k = close(&[self.members(i), vec![e]].concat());
            if !seen.contains(&k) { seen.push(k); todo.push(k) }
        } }
        seen.sort_by_key(|m| m.count_ones());
        seen
    }
}
fn longest(ids: &[u128]) -> usize {              // longest strict chain 0 < ... < whole ring
    let mut best: Vec<usize> = Vec::new();
    for (a, &i) in ids.iter().enumerate() {
        best.push((0..a).filter(|&k| ids[k] & i == ids[k] && ids[k] != i).map(|k| best[k] + 1).max().unwrap_or(0));
    }
    best[ids.len() - 1]
}
fn pmul(mut a: u64, mut b: u64) -> u64 {         // polynomials over F_2 as bit masks
    let mut out = 0;
    while b != 0 { if b & 1 == 1 { out ^= a } a <<= 1; b >>= 1 }
    out
}
fn pstr(m: u64) -> String {                      // a mask written out, lowest power first
    let t: Vec<String> = (0..64 - m.leading_zeros()).filter(|d| m >> d & 1 == 1)
        .map(|d| match d { 0 => "1".to_string(), 1 => "x".to_string(), _ => format!("x^{}", d) }).collect();
    if t.is_empty() { "0".to_string() } else { t.join(" + ") }
}
type P = (u64, u64, u64);
fn tpoly(p: P, q: P) -> P { (pmul(p.0, q.0), pmul(p.0, q.1) ^ pmul(p.1, q.2), pmul(p.2, q.2)) }
fn bmul(a: &[u32], b: &[u32]) -> Vec<u32> {      // F_2[x_1, x_2, ...] / (x_i^2); a monomial is a bit set
    let mut out: Vec<u32> = Vec::new();
    for &s in a { for &t in b { if s & t == 0 {
        if let Some(k) = out.iter().position(|&u| u == s | t) { out.remove(k); } else { out.push(s | t) } } } }
    out
}
fn m2(a: [i64; 4], b: [i64; 4]) -> [i64; 4] {
    [a[0] * b[0] + a[1] * b[2], a[0] * b[1] + a[1] * b[3], a[2] * b[0] + a[3] * b[2], a[2] * b[1] + a[3] * b[3]]
}
fn mat(a: [i64; 4]) -> String { format!("[[{}, {}], [{}, {}]]", a[0], a[1], a[2], a[3]) }
fn main() {
    println!("Part 1: R = [[Z, Q], [0, Q]], written (a, b, c), a in Z, b and c in Q");
    let all_strict = (1..7).all(|k| !in_zspan(fr(1, 1 << (k + 1)), fr(1, 1 << k)) && in_zspan(fr(1, 1 << k), fr(1, 1 << (k + 1))));
    println!("left chain I_1 < I_2 < ... < I_7, corners (1/2)Z ... (1/128)Z, every step strict: {}", yn(all_strict));
    let (r, g3, half, third) = ((z(3), fr(5, 7), fr(-2, 9)), (z(0), fr(1, 8), z(0)), (z(0), fr(1, 2), z(0)), (z(0), z(0), fr(1, 3)));
    println!("left multiple stays in I_3: {} * {} = {}", show(r), show(g3), show(tmul(r, g3)));
    let side = tmul(half, third);
    println!("right multiple leaves I_1: {} * {} = {}, in (1/2)Z: {}", show(half), show(third), show(side), yn(in_zspan(side.1, fr(1, 2))));
    let c = div(fr(5, 11), fr(3, 7));
    let reach = tmul((z(0), fr(3, 7), z(0)), (z(0), z(0), c));
    println!("right ideal from 3/7 reaches 5/11: (0, 3/7, 0) * (0, 0, {}) = {}", c, show(reach));
    let frs = [fr(1, 2), fr(3, 4), fr(5, 6)];
    let d = frs.iter().fold(1, |l, q| l / gcd(l, q.d) * q.d);
    let nums: Vec<i128> = frs.iter().map(|q| q.n * (d / q.d)).collect();
    let gen = fr(nums.iter().fold(0, |g, &x| gcd(g, x)), d);
    let diff = add(frs[2], fr(-frs[1].n, frs[1].d));
    println!("Z-span of 1/2, 3/4, 5/6: over {} they are {:?}, gcd {}, so the span is ({})Z; 5/6 - 3/4 = {}", d, nums, nums.iter().fold(0, |g, &x| gcd(g, x)), gen, diff);
    println!("1/{} in that span: {}", 2 * d, yn(in_zspan(fr(1, 2 * d), gen)));
    assert!(all_strict && tmul(r, g3) == (z(0), fr(3, 8), z(0)) && !in_zspan(side.1, fr(1, 2)));
    assert!(reach == (z(0), fr(5, 11), z(0)) && gen == diff && gen == fr(1, 12));
    println!("Part 2: T_n(F_p), every one-sided ideal listed");
    for (n, p) in [(2usize, 2usize), (2, 3), (3, 2)] {
        let ring = Ring { n, p, pos: (0..n).flat_map(|i| (i..n).map(move |j| (i, j))).collect() };
        let (l, rt) = (ring.ideals(true), ring.ideals(false));
        let whole = l[l.len() - 1];
        let j = ring.members(whole).into_iter().filter(|&x| { let v = ring.dec(x); (0..ring.n).all(|i| v[ring.at(i, i)] == 0) })
            .fold(0u128, |m, c| m | 1u128 << c);
        let nilpotent = |x: usize| { let mut y = x; for _ in 0..n - 1 { y = ring.mul(y, x) } y == 0 };
        let nil: Vec<Vec<u128>> = [&l, &rt].iter().map(|side| side.iter().copied()
            .filter(|&i| ring.members(i).into_iter().all(|x| nilpotent(x))).collect()).collect();
        let (mut jk, mut layers) = (whole, Vec::<usize>::new());
        while jk.count_ones() > 1 {                  // T, J, J^2, ... and the size of each step
            let prods: Vec<usize> = ring.members(jk).iter().flat_map(|&a| ring.members(j).into_iter().map(move |b| (a, b)))
                .map(|(a, b)| ring.mul(a, b)).collect();
            let nxt = ring.span(&prods);
            layers.push((0..9).find(|&k| p.pow(k as u32) * nxt.count_ones() as usize == jk.count_ones() as usize).unwrap());
            jk = nxt;
        }
        let chains = (longest(&l), longest(&rt));
        let inside = [&l, &rt].iter().zip(&nil).all(|(side, n)| side.iter().copied().filter(|&i| i & j == i).collect::<Vec<_>>() == *n);
        let sum: usize = layers.iter().sum();
        println!("T_{}(F_{}): {} left ideals, {} right ideals; longest chain {} left, {} right", n, p, l.len(), rt.len(), chains.0, chains.1);
        println!("  layers T/J, J/J^2, ...: {:?}, sum {}; J^{} = 0; nil ideals {} left, {} right, exactly those inside J: {}",
                 layers, sum, layers.len(), nil[0].len(), nil[1].len(), yn(inside));
        assert!(chains.0 == chains.1 && chains.0 == sum && sum == n * (n + 1) / 2 && inside);
    }
    let (f, g, x, dg): (P, P, P, u64) = ((1, 2, 0), (0, 0, 4), (2, 0, 2), 8);
    println!("Part 3: left ideal of T_2(F_2)[x] generated by f = E11 + E12 x and g = E22 x^2");
    let (a, b) = (tpoly(x, f), tpoly((0, 1, 0), g));
    let w = (a.0 ^ b.0, a.1 ^ b.1, a.2 ^ b.2);
    println!("x f - E12 g: entries (u, v, w) = ({}, {}, {}), so E11 x lies in the ideal", pstr(w.0), pstr(w.1), pstr(w.2));
    let mut rows: Vec<u64> = Vec::new();             // road 1: echelon form of all r x^i f, r x^i g
    for bb in [(1, 0, 0), (0, 1, 0), (0, 0, 1)] {
        for (h, deg) in [(f, 1), (g, 2)] {
            for i in 0..=dg - deg {
                let t = tpoly(tpoly(bb, (1 << i, 0, 1 << i)), h);
                let mut v: u64 = (0..=dg).flat_map(|d| [t.0, t.1, t.2].into_iter().enumerate().map(move |(e, te)| ((te >> d) & 1) << (3 * d + e as u64))).sum();
                for &row in &rows { v = v.min(v ^ row) }
                if v != 0 { rows.push(v) }
            }
        }
    }
    let span_dims: Vec<u32> = (0..4).map(|n| rows.iter().filter(|r| 64 - r.leading_zeros() <= 3 * (n + 1)).count() as u32).collect();
    let member = |u: u64, v: u64, w: u64| w & 3 == 0 && (v ^ pmul(2, u)) & 3 == 0;   // road 2: x^2 divides w and v - x u
    let enum_dims: Vec<u32> = (0..4u64).map(|n| {
        let m = (1u64 << (n + 1)) - 1;
        let cnt = (0..1u64 << (3 * n + 3)).filter(|&t| member(t & m, (t >> (n + 1)) & m, t >> (2 * n + 2))).count() as u64;
        63 - cnt.leading_zeros()
    }).collect();
    let lead: Vec<u32> = (0..4).map(|n| if n == 0 { enum_dims[0] } else { enum_dims[n] - enum_dims[n - 1] }).collect();
    println!("dim of degree <= n part, n = 0..3: spans {:?}; divisibility test {:?}", span_dims, enum_dims);
    println!("dim of leading coefficients L_0, L_1, L_2, L_3: {:?}", lead);
    assert!(w == (2, 0, 0) && span_dims == enum_dims && lead == vec![0, 2, 3, 3]);
    println!("Part 4: what breaks");
    let zstep = (1..6).all(|k| (1i64 << k) % (1i64 << (k + 1)) != 0);
    println!("Z: 2Z > 4Z > ... > 64Z, each strict: {}", yn(zstep));
    assert!(zstep);                                  // 2^k is not a multiple of 2^(k+1): each step is strict
    let fpoly: Vec<u32> = vec![0b10, 0b100, 0b1010, 0b110100];      // f = x1 + x2 + x1x3 + x2x4x5
    let mut prod: Vec<u32> = vec![0];
    for i in 1..7 { prod = bmul(&prod, &[1 << i]) }
    let sq = bmul(&fpoly, &fpoly);
    println!("f = x1 + x2 + x1x3 + x2x4x5: f^2 has {} terms; x1x2x3x4x5x6 has {}", sq.len(), prod.len());
    let (e12, e21, s) = ([0, 1, 0, 0], [0, 0, 1, 0], [0, 1, 1, 0]);
    println!("M_2(Q): E12^2 = {}, (E12 + E21)^2 = {}, E21 E12 = {}", mat(m2(e12, e12)), mat(m2(s, s)), mat(m2(e21, e12)));
    assert!(sq.is_empty() && prod.len() == 1 && m2(s, s) == [1, 0, 0, 1]);
    println!("ALL CHECKS PASS");
}

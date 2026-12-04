// Orders in quaternion algebras -- the same check as the Python, in Rust.  No
// crates.  Hamilton's quaternions over Q: i^2 = j^2 = -1, ij = k.  A quaternion
// is [a, b, c, d] of exact fractions (i128, checked_mul), meaning a + bi + cj + dk.
#[derive(Clone, Copy, PartialEq, Eq, Debug)]
struct Fr { n: i128, d: i128 }
fn g(a: i128, b: i128) -> i128 { if b == 0 { a.abs() } else { g(b, a % b) } }
fn fr(n: i128, d: i128) -> Fr { let s = if d < 0 { -1 } else { 1 }; let k = g(n, d); Fr { n: s * n / k, d: s * d / k } }
fn m(a: i128, b: i128) -> i128 { a.checked_mul(b).expect("overflow") }
impl std::ops::Add for Fr { type Output = Fr; fn add(self, o: Fr) -> Fr { fr(m(self.n, o.d) + m(o.n, self.d), m(self.d, o.d)) } }
impl std::ops::Sub for Fr { type Output = Fr; fn sub(self, o: Fr) -> Fr { fr(m(self.n, o.d) - m(o.n, self.d), m(self.d, o.d)) } }
impl std::ops::Mul for Fr { type Output = Fr; fn mul(self, o: Fr) -> Fr { fr(m(self.n, o.n), m(self.d, o.d)) } }
impl std::ops::Div for Fr { type Output = Fr; fn div(self, o: Fr) -> Fr { fr(m(self.n, o.d), m(self.d, o.n)) } }
impl std::ops::Neg for Fr { type Output = Fr; fn neg(self) -> Fr { fr(-self.n, self.d) } }
impl PartialOrd for Fr { fn partial_cmp(&self, o: &Fr) -> Option<std::cmp::Ordering> { m(self.n, o.d).partial_cmp(&m(o.n, self.d)) } }
impl std::fmt::Display for Fr { fn fmt(&self, f: &mut std::fmt::Formatter) -> std::fmt::Result {
    if self.d == 1 { write!(f, "{}", self.n) } else { write!(f, "{}/{}", self.n, self.d) } } }
type Qt = [Fr; 4];
fn z(n: i128) -> Fr { fr(n, 1) }
fn q(v: [i128; 4]) -> Qt { v.map(z) }
fn mul(x: Qt, y: Qt) -> Qt {
    let ([a, b, c, d], [e, f, g, h]) = (x, y);
    [a*e - b*f - c*g - d*h, a*f + b*e + c*h - d*g, a*g - b*h + c*e + d*f, a*h + b*g - c*f + d*e]
}
fn sub(x: Qt, y: Qt) -> Qt { [x[0] - y[0], x[1] - y[1], x[2] - y[2], x[3] - y[3]] }
fn bar(x: Qt) -> Qt { [x[0], -x[1], -x[2], -x[3]] }
fn nrd(x: Qt) -> Fr { x.iter().fold(z(0), |s, &t| s + t * t) }      // reduced norm
fn trd(x: Qt) -> Fr { z(2) * x[0] }                                 // reduced trace
fn whole(t: Fr) -> bool { t.d == 1 }
fn allw(x: Qt) -> bool { x.iter().all(|&t| whole(t)) }
fn in_hur(x: Qt) -> bool { allw(x) || x.iter().all(|&t| whole(t - fr(1, 2))) }
fn show(x: Qt) -> String { format!("({}, {}, {}, {})", x[0], x[1], x[2], x[3]) }
fn comb(v: &[Fr], b: &[Qt]) -> Qt { let mut o = q([0; 4]); for k in 0..4 { for n in 0..4 { o[n] = o[n] + v[k] * b[k][n] } } o }
fn det(mut a: Vec<Vec<Fr>>) -> Fr {                                  // exact Gaussian elimination
    let n = a.len(); let mut s = z(1);
    for c in 0..n {
        let p = (c..n).find(|&r| a[r][c] != z(0)).unwrap();
        if p != c { a.swap(c, p); s = -s }
        s = s * a[c][c];
        for r in c + 1..n { let f = a[r][c] / a[c][c]; for k in 0..n { let t = a[c][k]; a[r][k] = a[r][k] - f * t } }
    }
    s
}
fn ceil(t: Fr) -> i128 { -((-t.n).div_euclid(t.d)) }
fn rnd(t: Fr) -> Fr { if t < z(0) { -rnd(-t) } else { z(ceil(t - fr(1, 2))) } }   // halves toward 0
fn near_lip(x: Qt) -> Qt { x.map(rnd) }
fn near_hur(x: Qt) -> Qt {                                           // best of the two cosets of Z^4
    let (a, h) = (near_lip(x), x.map(|t| rnd(t - fr(1, 2)) + fr(1, 2)));
    if nrd(sub(x, a)) <= nrd(sub(x, h)) { a } else { h }
}
fn divide(a: Qt, b: Qt, near: fn(Qt) -> Qt) -> (Qt, Qt, Qt) {      // a = q b + r, q near a b^-1
    let exact = mul(a, bar(b)).map(|t| t / nrd(b));
    let qq = near(exact); (exact, qq, sub(a, mul(qq, b)))
}
fn order<T: PartialEq + Copy>(u: T, one: T, times: fn(T, T) -> T) -> i64 {
    let (mut n, mut p) = (1, u); while p != one && n < 100 { p = times(p, u); n += 1 } n
}
fn profile(os: Vec<i64>) -> Vec<(i64, i64)> {
    let mut d: Vec<i64> = os.clone(); d.sort(); d.dedup();
    d.iter().map(|&o| (o, os.iter().filter(|&&x| x == o).count() as i64)).collect()
}
fn mmul(x: [i64; 4], y: [i64; 4]) -> [i64; 4] {
    let e = |r: usize, c: usize| (x[r] * y[c] + x[r + 1] * y[c + 2]) % 3;
    [e(0, 0), e(0, 1), e(2, 0), e(2, 1)]
}
fn isqrt(n: i128) -> i128 { let mut r = 0; while (r + 1) * (r + 1) <= n { r += 1 } r }
fn gcd(mut x: Qt, mut y: Qt, chain: &mut Vec<i128>) -> Qt {
    while nrd(y) != z(0) && chain.len() < 40 { let r = divide(x, y, near_hur).2; x = y; y = r; chain.push(nrd(y).n) } x
}
fn four(p: i128, units: &[Qt]) -> (Qt, i128, i128, Qt, Vec<i128>) {
    if p == 2 { return (q([1, 1, 0, 0]), 0, 0, q([1, 1, 0, 0]), vec![]) }
    let (u, v) = (0..p).flat_map(|u| (0..p).map(move |v| (u, v))).find(|&(u, v)| (u * u + v * v + 1) % p == 0).unwrap();
    let mut chain = vec![]; let gg = gcd(q([p, 0, 0, 0]), q([1, u, v, 0]), &mut chain);
    let e = std::iter::once(q([1, 0, 0, 0])).chain(units.iter().copied()).map(|w| mul(w, gg)).find(|&e| allw(e)).unwrap();
    (e, u, v, gg, chain)
}
fn ints(m: &Vec<Vec<Fr>>) -> Vec<Vec<i128>> { m.iter().map(|r| r.iter().map(|t| t.n).collect()).collect() }
fn main() {
    let (one, i, j, k) = (q([1, 0, 0, 0]), q([0, 1, 0, 0]), q([0, 0, 1, 0]), q([0, 0, 0, 1]));
    let w = [fr(1, 2); 4];
    let (lip, hur) = ([one, i, j, k], [one, i, j, w]);
    // 1. units: by enumeration, and as the group that i and omega generate
    let mut units: Vec<Qt> = vec![];
    for a in -2..3i128 { for b in -2..3 { for c in -2..3 { for d in -2..3 {
        let par: Vec<i128> = vec![a, b, c, d].iter().map(|t| t.rem_euclid(2)).collect();
        let u = [fr(a, 2), fr(b, 2), fr(c, 2), fr(d, 2)];
        if par.iter().all(|&t| t == par[0]) && nrd(u) == z(1) { units.push(u) }
    } } } }
    let lip_units = units.iter().filter(|&&u| allw(u)).count();
    let (mut group, mut edge) = (vec![one], vec![one]);
    while !edge.is_empty() && group.len() < 100 {
        let mut nxt: Vec<Qt> = vec![];
        for &e in &edge { for s in [i, w] { let p = mul(e, s); if !group.contains(&p) && !nxt.contains(&p) { nxt.push(p) } } }
        group.extend(nxt.iter().copied()); edge = nxt;
    }
    let mut sl23: Vec<[i64; 4]> = vec![];
    for a in 0..3 { for b in 0..3 { for c in 0..3 { for d in 0..3 { if (a * d - b * c as i64).rem_euclid(3) == 1 { sl23.push([a, b, c, d]) } } } } }
    let up = profile(units.iter().map(|&u| order(u, one, mul)).collect());
    let sp = profile(sl23.iter().map(|&s| order(s, [1, 0, 0, 1], mmul)).collect());
    println!("Hurwitz units by enumeration: {}; Lipschitz units: {}", units.len(), lip_units);
    println!("group generated by i and omega: {} elements", group.len());
    println!("unit orders (order, count): {:?}", up);
    println!("SL(2,3) as 2x2 matrices mod 3: {} elements, orders {:?}", sl23.len(), sp);
    // 2. discriminants from the trace form trd(e_m e_n)
    let gram = |b: &[Qt; 4]| -> Vec<Vec<Fr>> { b.iter().map(|&x| b.iter().map(|&y| trd(mul(x, y))).collect()).collect() };
    let (gl, gh) = (gram(&lip), gram(&hur));
    let (dl, dh, change) = (det(gl.clone()), det(gh.clone()), det(hur.iter().map(|e| e.to_vec()).collect()));
    println!("Lipschitz trace matrix {:?}: det {}, reduced disc {}", ints(&gl), dl, isqrt(-dl.n));
    println!("Hurwitz trace matrix {:?}: det {}, reduced disc {}", ints(&gh), dh, isqrt(-dh.n));
    let closed = hur.iter().map(|&x| hur.iter().filter(|&&y| in_hur(mul(x, y))).count()).sum::<usize>();
    println!("products of two Hurwitz basis elements that stay in Hurwitz: {} of 16; omega^2 = {}", closed, show(mul(w, w)));
    println!("basis-change det {}; index {}; det ratio {} = index squared", change, z(1) / change, dl / dh);
    // 3. maximality: a bigger order lies in the dual lattice; one dual class has whole norms
    let mut vecs: Vec<[Fr; 4]> = vec![];
    for p in 0..4 { for r in 0..4 { for s in 0..4 { for t in 0..4 { vecs.push([fr(p, 4), fr(r, 4), fr(s, 4), fr(t, 4)]) } } } }
    let dual: Vec<Qt> = vecs.iter().map(|v| comb(v, &hur)).filter(|&x| hur.iter().all(|&y| whole(trd(mul(x, bar(y)))))).collect();
    let dw = dual.iter().filter(|&&x| whole(nrd(x))).count();
    println!("classes of the dual lattice mod Hurwitz: {}; with whole norm: {}", dual.len(), dw);
    let mut par: Vec<(i32, i32, i32, i32)> = vec![];
    for a in 0..2 { for b in 0..2 { for c in 0..2 { for d in 0..2 { if (a * a + b * b + c * c + d * d) % 4 == 0 { par.push((a, b, c, d)) } } } } }
    println!("halves (A,B,C,D)/2 mod 1 with whole norm: {:?}", par);
    println!("omega {}: trace {}, norm {}, outside Lipschitz", show(w), trd(w), nrd(w));
    // 4. the division example and the covering radius
    let (a, b) = (q([7, 3, 0, 0]), q([1, 1, 1, 1]));
    let (exact, qq, r) = divide(a, b, near_hur);
    println!("(7+3i)(1-i-j-k) = {}; exact quotient {}", show(mul(a, bar(b))), show(exact));
    println!("rounded q {}; distance^2 {}; r = {}; nrd(r) {} < {}", show(qq), nrd(sub(exact, qq)), show(r), nrd(r), nrd(b));
    let far = |near: fn(Qt) -> Qt| vecs.iter().map(|&x| nrd(sub(x, near(x)))).fold(z(0), |m, t| if t > m { t } else { m });
    let (cov_h, cov_l) = (far(near_hur), far(near_lip));
    println!("farthest a quarter-grid point lies: from Hurwitz {}, from Lipschitz {}", cov_h, cov_l);
    let (_, ql, rl) = divide(q([1, 1, 1, 1]), q([2, 0, 0, 0]), near_lip);
    let (_, qh, rh) = divide(q([1, 1, 1, 1]), q([2, 0, 0, 0]), near_hur);
    println!("(1+i+j+k) by 2: Lipschitz q {} leaves nrd {}; Hurwitz q {} leaves {}", show(ql), nrd(rl), show(qh), nrd(rh));
    let qs = near_hur(mul(bar(b), a).map(|t| t / nrd(b)));               // wrong side: b^-1 a
    println!("wrong side, q from b^-1 a = {}: remainder norm {}", show(qs), nrd(sub(a, mul(qs, b))));
    // 5. Hurwitz's four squares: gcd of p and 1 + u i + v j in the Euclidean order
    let mut xp = one;
    for p in [7, 47] {
        let (e, u, v, gp, chain) = four(p, &units);
        println!("p = {}: x = 1 + {}i + {}j, norm {}; remainder norms {:?}; gcd {}", p, u, v, 1 + u * u + v * v, chain, show(gp));
        let sq: Vec<String> = e.iter().map(|&t| (t * t).to_string()).collect();
        println!("  integer associate {}: {} = {}", show(e), p, sq.join(" + "));
        xp = e;
    }
    let primes: Vec<i128> = (2..100).filter(|&p| (2..p).all(|d| p % d != 0)).collect();
    let brute: Vec<i128> = primes.iter().copied().filter(|&p| (0..10).any(|a: i128| (0..10).any(|b: i128| (0..10).any(|c: i128| {
        let r = p - a * a - b * b - c * c; r >= 0 && isqrt(r) * isqrt(r) == r })))).collect();
    let hu: Vec<i128> = primes.iter().copied().filter(|&p| nrd(four(p, &units).0) == z(p)).collect();
    println!("primes below 100: {}; four squares by the Hurwitz gcd: {}; by search: {}", primes.len(), hu.len(), brute.len());
    let h7 = [fr(1, 2), fr(1, 2), fr(1, 2), fr(5, 2)]; let w7 = *units.iter().find(|&&u| allw(mul(u, h7))).unwrap();
    println!("halves {}, norm {}: unit {} times it = {}", show(h7), nrd(h7), show(w7), show(mul(w7, h7)));
    // 6. Eichler orders, the mass, and integral elements that are not a ring
    for n in [1, 6] {
        let e = [[[1, 0], [0, 0]], [[0, 1], [0, 0]], [[0, 0], [n, 0]], [[0, 0], [0, 1]]];
        let tr: Vec<Vec<Fr>> = e.iter().map(|x| e.iter().map(|y| z((0..2).map(|r| (0..2).map(|s| x[r][s] * y[s][r]).sum::<i128>()).sum())).collect()).collect();
        let dt = det(tr); println!("Eichler order of level {} in M_2(Z): det {}, reduced disc {}", n, dt, isqrt(-dt.n));
    }
    println!("Eichler mass for discriminant 2: (2 - 1)/24 = {}; Hurwitz alone gives 1/{}", fr(1, 24), units.len());
    let x = [z(0), fr(3, 5), fr(4, 5), z(0)];
    println!("x = {}: trace {}, norm {}; x + i has norm {}", show(x), trd(x), nrd(x), nrd(sub(x, q([0, -1, 0, 0]))));
    assert!(units.len() == 24 && group.len() == 24 && sl23.len() == 24 && lip_units == 8);   // enumeration = closure
    assert!(up == sp);
    assert!(dl == z(-16) && dh == z(-4) && dl / dh == (z(1) / change) * (z(1) / change)); // det ratio = index^2
    assert!(closed == 16 && dual.len() == 4 && dw == 1 && par.len() == 2);
    assert!(qq == q([2, -1, -1, -2]) && r == q([1, 1, 0, 0]));                           // the hand division
    assert!(nrd(r) == nrd(b) * nrd(sub(exact, qq)) && nrd(r) < nrd(b));                  // norm is multiplicative
    assert!(cov_h == fr(1, 2) && cov_l == z(1) && nrd(rl) == z(4) && nrd(rh) == z(0));
    assert!(hu == brute && brute == primes && nrd(xp) == z(47) && nrd(mul(w7, h7)) == z(7));
    println!("ALL CHECKS PASS");
}

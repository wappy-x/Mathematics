// Ore extensions -- the same check as the Python, in Rust.  No crates.
// Fr is an exact fraction on i128 with checked arithmetic, so overflow stops the run.
// Base ring: polynomials in t over Q(i).  A twist Tw = (conjugate?, sigma(t), delta mode),
// delta mode 0 = zero, 1 = d/dt, 2 = the identity map (not a sigma-derivation).
// An element of R[x; sigma, delta] is a Vec: entry k is the left coefficient of x^k.
#[derive(Clone, Copy, PartialEq, Debug)]
struct Fr { n: i128, d: i128 }
fn gcd(a: i128, b: i128) -> i128 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
impl Fr {
    fn new(n: i128, d: i128) -> Fr { let g = gcd(n, d) * d.signum(); Fr { n: n / g, d: d / g } }
    fn i(n: i128) -> Fr { Fr { n, d: 1 } }
    fn add(self, o: Fr) -> Fr { Fr::new(self.n.checked_mul(o.d).unwrap() + o.n.checked_mul(self.d).unwrap(), self.d.checked_mul(o.d).unwrap()) }
    fn mul(self, o: Fr) -> Fr { Fr::new(self.n.checked_mul(o.n).unwrap(), self.d.checked_mul(o.d).unwrap()) }
    fn neg(self) -> Fr { Fr { n: -self.n, d: self.d } }
}
fn fs(x: Fr) -> String { if x.d == 1 { format!("{}", x.n) } else { format!("{}/{}", x.n, x.d) } }
type C = (Fr, Fr); type P = Vec<C>; type O = Vec<P>;
struct Tw { conj: bool, s: P, dm: u8 }
const Z: C = (Fr { n: 0, d: 1 }, Fr { n: 0, d: 1 });
fn g(a: i128, b: i128) -> C { (Fr::i(a), Fr::i(b)) }
fn cad(a: C, b: C) -> C { (a.0.add(b.0), a.1.add(b.1)) }
fn cmu(a: C, b: C) -> C { (a.0.mul(b.0).add(a.1.mul(b.1).neg()), a.0.mul(b.1).add(a.1.mul(b.0))) }
fn ptrim(mut p: P) -> P { while p.last() == Some(&Z) { p.pop(); } p }
fn otrim(mut f: O) -> O { while f.last().map_or(false, |p| p.is_empty()) { f.pop(); } f }
fn padd(p: &P, q: &P) -> P {
    ptrim((0..p.len().max(q.len())).map(|i| cad(*p.get(i).unwrap_or(&Z), *q.get(i).unwrap_or(&Z))).collect())
}
fn oadd(f: &O, h: &O) -> O {
    let e = vec![];
    otrim((0..f.len().max(h.len())).map(|i| padd(f.get(i).unwrap_or(&e), h.get(i).unwrap_or(&e))).collect())
}
fn pmul(p: &P, q: &P) -> P {
    let mut r = vec![Z; p.len() + q.len()];
    for (i, a) in p.iter().enumerate() { for (j, b) in q.iter().enumerate() { r[i + j] = cad(r[i + j], cmu(*a, *b)); } }
    ptrim(r)
}
fn sig(p: &P, r: &Tw) -> P {   // sigma(p): conjugate the coefficients if asked, then put sigma(t) for t
    let mut out: P = vec![];
    for c in p.iter().rev() { out = padd(&pmul(&out, &r.s), &vec![if r.conj { (c.0, c.1.neg()) } else { *c }]); }
    out
}
fn dlt(p: &P, r: &Tw) -> P {
    match r.dm { 0 => vec![], 2 => p.clone(), _ => ptrim((1..p.len()).map(|k| cmu(g(k as i128, 0), p[k])).collect()) }
}
fn xtimes(h: &O, r: &Tw) -> O {   // x * h, by the one rule  x b = sigma(b) x + delta(b)
    let mut out: O = vec![vec![]; h.len() + 1];
    for (n, b) in h.iter().enumerate() { out[n + 1] = padd(&out[n + 1], &sig(b, r)); out[n] = padd(&out[n], &dlt(b, r)); }
    otrim(out)
}
fn omul(f: &O, h: &O, r: &Tw) -> O {   // road 1: rewrite every word into the normal form
    let (mut res, mut h): (O, O) = (vec![], h.clone());
    for a in f { res = oadd(&res, &h.iter().map(|c| pmul(a, c)).collect()); h = xtimes(&h, r); }
    res
}
fn act(f: &O, m: &P, r: &Tw) -> P {   // road 2: x acts on R by T = delta (or sigma when delta = 0)
    let (mut out, mut m): (P, P) = (vec![], m.clone());
    for a in f { out = padd(&out, &pmul(a, &m)); m = if r.dm > 0 { dlt(&m, r) } else { sig(&m, r) }; }
    out
}
fn e(ts: &[(C, usize, usize)]) -> O {
    let mut f: O = vec![];
    for &(c, j, k) in ts { let mut t: O = vec![vec![]; k]; let mut p = vec![Z; j]; p.push(c); t.push(p); f = oadd(&f, &t); }
    f
}
fn cs(c: C) -> String {
    let (a, b) = c;
    if b.n == 0 { return fs(a); }
    let bi = format!("{}i", if b.n.abs() == 1 && b.d == 1 { String::new() } else { fs(Fr { n: b.n.abs(), d: b.d }) });
    if a.n == 0 { return format!("{}{}", if b.n < 0 { "-" } else { "" }, bi); }
    format!("({}{}{})", fs(a), if b.n < 0 { "-" } else { "+" }, bi)
}
fn pw(n: &str, e: usize) -> String { if e == 0 { String::new() } else if e == 1 { n.to_string() } else { format!("{}^{}", n, e) } }
fn show(f: &O, tn: &str, xn: &str) -> String {
    let mut ts: Vec<String> = vec![];
    for k in (0..f.len()).rev() {
        for j in (0..f[k].len()).rev() {
            if f[k][j] == Z { continue; }
            let m = [pw(tn, j), pw(xn, k)].iter().filter(|s| !s.is_empty()).cloned().collect::<Vec<_>>().join(" ");
            let c = cs(f[k][j]);
            ts.push(format!("{}{}", if (c == "1" || c == "-1") && !m.is_empty() { c[..c.len() - 1].to_string() } else { c }, m));
        }
    }
    let mut s = if ts.is_empty() { "0".to_string() } else { ts[0].clone() };
    for t in ts.iter().skip(1) { if t.starts_with('-') { s += &format!(" - {}", &t[1..]); } else { s += &format!(" + {}", t); } }
    s
}
type Q = [Fr; 4];
fn quat(f: &O) -> Q {   // C[x; conj] modulo x^2 + 1, read as a + bi + cj + dk with j = x, k = ix
    let mut q = [Fr::i(0); 4];
    for (k, p) in f.iter().enumerate() {
        let c = *p.first().unwrap_or(&Z); let s = Fr::i(if k % 4 >= 2 { -1 } else { 1 }); let o = 2 * (k % 2);
        q[o] = q[o].add(s.mul(c.0)); q[o + 1] = q[o + 1].add(s.mul(c.1));
    }
    q
}
fn ham(p: Q, q: Q) -> Q {   // the quaternion product, written out from i^2 = j^2 = k^2 = ijk = -1
    let [a, b, c, d] = p; let [e, f, h, k] = q;
    let s = |t: &[(Fr, Fr, i128)]| t.iter().fold(Fr::i(0), |acc, &(x, y, sg)| acc.add(x.mul(y).mul(Fr::i(sg))));
    [s(&[(a, e, 1), (b, f, -1), (c, h, -1), (d, k, -1)]), s(&[(a, f, 1), (b, e, 1), (c, k, 1), (d, h, -1)]),
     s(&[(a, h, 1), (b, k, -1), (c, e, 1), (d, f, 1)]), s(&[(a, k, 1), (b, h, 1), (c, f, -1), (d, e, 1)])]
}
fn qel(a: i128, b: i128, c: i128, d: i128) -> O { e(&[(g(a, b), 0, 0), (g(c, d), 0, 1)]) }
fn qs(q: &Q) -> String { q.iter().map(|&v| fs(v)).collect::<Vec<_>>().join(" ") } fn nrm(q: &Q) -> Fr { q.iter().fold(Fr::i(0), |a, &v| a.add(v.mul(v))) }
fn odd(f: &O) -> usize { f.iter().map(|p| p.iter().enumerate().filter(|(j, c)| **c != Z && j % 2 == 1).count()).sum() } fn nz(f: &O) -> usize { f.iter().map(|p| p.iter().filter(|c| **c != Z).count()).sum() }
fn main() {
    let (x, t, t2) = (e(&[(g(1, 0), 0, 1)]), e(&[(g(1, 0), 1, 0)]), e(&[(g(1, 0), 2, 0)]));
    let tw = |conj: bool, s: P, dm: u8| Tw { conj, s, dm };
    println!("== C[x; conj]: x z = conj(z) x =="); let cj = tw(true, vec![Z, g(1, 0)], 0);
    let ix = e(&[(g(0, 1), 0, 1)]); println!("x i = {} ; (i x)(i x) = {}", show(&omul(&x, &e(&[(g(0, 1), 0, 0)]), &cj), "", "x"), show(&omul(&ix, &ix, &cj), "", "x"));
    let z = e(&[(g(2, 3), 0, 0)]); let xx = omul(&x, &x, &cj);
    println!("x^2 (2+3i) = {} ; (2+3i) x^2 = {}", show(&omul(&xx, &z, &cj), "", "x"), show(&omul(&z, &xx, &cj), "", "x"));
    assert!(omul(&xx, &z, &cj) == omul(&z, &xx, &cj));
    let (p, q) = (qel(1, 2, 3, 4), qel(2, -1, 1, -3)); let pq = omul(&p, &q, &cj);
    println!("p = {} ; q = {}", show(&p, "", "x"), show(&q, "", "x"));
    println!("p q in C[x; conj] = {}", show(&pq, "", "x")); let lc = cmu(g(3, 4), g(1, 3));
    let pc = |a: C, i: usize, b: C, k: usize| show(&omul(&e(&[(a, 0, i)]), &e(&[(b, 0, k)]), &cj), "", "x");
    println!("the four pieces: {}", [pc(g(1, 2), 0, g(2, -1), 0), pc(g(1, 2), 0, g(1, -3), 1), pc(g(3, 4), 1, g(2, -1), 0), pc(g(3, 4), 1, g(1, -3), 1)].join(" | "));
    println!("degree {} = 1 + 1; leading coefficient {} = (3+4i) conj(1-3i) = {}", pq.len() - 1, cs(pq[pq.len() - 1][0]), cs(lc));
    assert!(pq.len() - 1 == 2 && pq[pq.len() - 1][0] == lc);
    println!("p q mod x^2 + 1 = {} ; Hamilton's table: {}", qs(&quat(&pq)), qs(&ham(quat(&p), quat(&q))));
    assert!(quat(&pq) == ham(quat(&p), quat(&q)));
    println!("norms: {} * {} = {}", fs(nrm(&quat(&p))), fs(nrm(&quat(&q))), fs(nrm(&quat(&pq))));
    assert!(nrm(&quat(&p)).mul(nrm(&quat(&q))) == nrm(&quat(&pq)));
    let (r3, m0) = (qel(0, 5, -2, 1), vec![g(2, 3), g(1, -1)]);
    let ok = omul(&omul(&p, &q, &cj), &r3, &cj) == omul(&p, &omul(&q, &r3, &cj), &cj) && act(&pq, &m0, &cj) == act(&p, &act(&q, &m0, &cj), &cj);
    println!("(p q) r = p (q r), and the operator road agrees: {}", if ok { "True" } else { "False" }); assert!(ok);
    println!("== a quarter turn about the k axis: v -> u v conj(u) / |u|^2, u = 1 + k = 1 + ix ==");
    let (u, v, ub) = (qel(1, 0, 0, 1), qel(0, 2, 1, 5), qel(1, 0, 0, -1));
    let rot = quat(&omul(&omul(&u, &v, &cj), &ub, &cj));
    let nu = nrm(&quat(&u)); let w: Q = rot.map(|c| c.mul(Fr::new(nu.d, nu.n)));
    println!("v = 2i + j + 5k -> u v conj(u) = {} -> divided by 2: {}", qs(&rot), qs(&w));
    assert!(w == ham(ham(quat(&u), quat(&v)), quat(&ub)).map(|c| c.mul(Fr::new(1, 2))) && w == [0, -1, 2, 5].map(Fr::i));
    let id = tw(false, vec![Z, g(1, 0)], 0);
    println!("no twist (x commutes): u conj(u) = {} ; image of v: {}", qs(&quat(&omul(&u, &ub, &id))), qs(&quat(&omul(&omul(&u, &v, &id), &ub, &id))));
    println!("== quantum plane Q[y][x; sigma], sigma(y) = 2y =="); let (qp, y) = (tw(false, vec![Z, g(2, 0)], 0), t.clone());
    let (yx, xy) = (omul(&y, &x, &qp), omul(&x, &y, &qp));
    let yxyx = omul(&yx, &yx, &qp); let xyxy = omul(&xy, &xy, &qp);
    let x2y2 = omul(&omul(&x, &x, &qp), &omul(&y, &y, &qp), &qp);
    for (name, f) in [("x y", &xy), ("(y x)(y x)", &yxyx), ("(x y)(x y)", &xyxy), ("x^2 y^2", &x2y2)] { println!("{} = {}", name, show(f, "y", "x")); }
    assert!(yxyx == e(&[(g(2, 0), 2, 2)]) && xyxy == e(&[(g(8, 0), 2, 2)]));
    println!("so (x y)(x y) = {} x^2 y^2", fs(xyxy[2][2].0.mul(Fr::new(x2y2[2][2].0.d, x2y2[2][2].0.n))));
    let m1 = vec![g(1, 0), g(1, 0), Z, g(1, 0)]; assert!(act(&yxyx, &m1, &qp) == act(&yx, &act(&yx, &m1, &qp), &qp));
    println!("on f(y) = 1 + y + y^3, (y x)(y x) gives {}", show(&vec![act(&yxyx, &m1, &qp)], "y", ""));
    println!("== Weyl algebra Q[x][d; id, d/dx]: d x = x d + 1 =="); let wa = tw(false, vec![Z, g(1, 0)], 1);
    let d3 = omul(&x, &e(&[(g(1, 0), 3, 0)]), &wa);
    println!("d x^3 = {}", show(&d3, "x", "d")); assert!(d3 == e(&[(g(1, 0), 3, 1), (g(3, 0), 2, 0)]));
    let m2 = vec![g(2, 0), Z, Z, Z, Z, g(1, 0)];
    println!("on f = x^5 + 2: (d x^3) f = {} ; (x^3 f)' by hand = 8x^7 + 6x^2", show(&vec![act(&d3, &m2, &wa)], "x", ""));
    assert!(act(&d3, &m2, &wa) == vec![Z, Z, g(6, 0), Z, Z, Z, Z, g(8, 0)]);
    let (lhs, rhs) = (omul(&t2, &x, &wa), omul(&e(&[(g(1, 0), 1, 1), (g(-1, 0), 0, 0)]), &t, &wa));
    println!("left Ore witness: x^2 d = {} ; (x d - 1) x = {}", show(&lhs, "x", "d"), show(&rhs, "x", "d")); assert!(lhs == rhs);
    println!("== what breaks =="); let bd = tw(false, vec![Z, g(1, 0)], 2);
    let (a1, a2) = (omul(&x, &t2, &bd), omul(&omul(&x, &t, &bd), &t, &bd));
    let gap = oadd(&a2, &a1.iter().map(|p| p.iter().map(|&c| cmu(g(-1, 0), c)).collect()).collect());
    println!("delta(r) = r: x (t t) = {} ; (x t) t = {} ; gap {}", show(&a1, "t", "x"), show(&a2, "t", "x"), show(&gap, "t", "x")); assert!(a1 != a2);
    let s0 = tw(false, vec![], 0); println!("sigma(t) = 0: x t = {} ; degrees 1 + 0 but the product is 0", show(&omul(&x, &t, &s0), "t", "x"));
    assert!(omul(&x, &t, &s0).is_empty());
    let sq = tw(false, vec![Z, Z, g(1, 0)], 0);
    println!("sigma(t) = t^2: x t = {} ; t x = {}", show(&omul(&x, &t, &sq), "t", "x"), show(&omul(&t, &x, &sq), "t", "x"));
    let smp = [e(&[(g(1, 0), 1, 0), (g(3, 0), 0, 1)]), e(&[(g(2, 0), 3, 0), (g(-1, 0), 1, 2), (g(5, 0), 0, 0)])];
    let xs: Vec<O> = smp.iter().map(|s| omul(&x, s, &sq)).collect();
    let txs: Vec<O> = smp.iter().map(|s| omul(&omul(&t, &x, &sq), s, &sq)).collect();
    println!("x g:   {}", xs.iter().map(|f| show(f, "t", "x")).collect::<Vec<_>>().join(" | "));
    println!("t x g: {}", txs.iter().map(|f| show(f, "t", "x")).collect::<Vec<_>>().join(" | "));
    assert!(xs.iter().all(|f| odd(f) == 0) && txs.iter().all(|f| odd(f) == nz(f)));
    println!("x S has only even powers of t, t x S only odd ones, so they meet only in 0");
    let (qp3, x3) = (tw(false, vec![Z, g(3, 0)], 0), omul(&xx, &x, &cj)); let yx3 = omul(&y, &x, &qp3); let vk = quat(&omul(&omul(&u, &qel(0, 0, 0, 1), &cj), &ub, &cj));
    println!("try: sigma(y) = 3y: (y x)(y x) = {} ; x^3 (2+3i) = {} ; k turns to {} ; (d x^3) 1 = {}", show(&omul(&yx3, &yx3, &qp3), "y", "x"), show(&omul(&x3, &z, &cj), "", "x"), qs(&vk.map(|c| c.mul(Fr::new(1, 2)))), show(&vec![act(&d3, &vec![g(1, 0)], &wa)], "x", ""));
    println!("ALL CHECKS PASS");
}

// The Heisenberg group and Stone-von Neumann -- the same check as the Python,
// in Rust.  No crates: complex numbers are a struct, every matrix product is
// written out.  The group is triples (a, b, c) of whole numbers mod n with
// (a,b,c)(x,y,z) = (a+x, b+y, c+z+a*y); X shifts, Z is the clock.
use std::f64::consts::PI;
use std::ops::{Add, Div, Mul, Sub};

#[derive(Clone, Copy, PartialEq)]
struct C { re: f64, im: f64 }
impl Add for C { type Output = C; fn add(self, o: C) -> C { C { re: self.re + o.re, im: self.im + o.im } } }
impl Sub for C { type Output = C; fn sub(self, o: C) -> C { C { re: self.re - o.re, im: self.im - o.im } } }
impl Mul for C { type Output = C;
    fn mul(self, o: C) -> C { C { re: self.re * o.re - self.im * o.im, im: self.re * o.im + self.im * o.re } } }
impl Div for C { type Output = C;
    fn div(self, o: C) -> C { let d = o.re * o.re + o.im * o.im; self * C { re: o.re / d, im: -o.im / d } } }
fn re(x: f64) -> C { C { re: x, im: 0.0 } }
fn cis(t: f64) -> C { C { re: t.cos(), im: t.sin() } }
impl C {
    fn conj(self) -> C { C { re: self.re, im: -self.im } }
    fn abs(self) -> f64 { (self.re * self.re + self.im * self.im).sqrt() }
    fn pow(self, k: i64) -> C { let mut o = re(1.0); for _ in 0..k { o = o * self } o }
}
type M = Vec<Vec<C>>;
type G = (i64, i64, i64);

fn mul(a: &M, b: &M) -> M {
    (0..a.len()).map(|i| (0..b[0].len()).map(|j| (0..b.len()).fold(re(0.0), |s, k| s + a[i][k] * b[k][j])).collect()).collect()
}
fn eye(n: usize) -> M { (0..n).map(|i| (0..n).map(|j| re((i == j) as i64 as f64)).collect()).collect() }
fn mpow(a: &M, k: i64) -> M { let mut o = eye(a.len()); for _ in 0..k { o = mul(&o, a) } o }
fn scale(s: C, a: &M) -> M { a.iter().map(|r| r.iter().map(|&x| s * x).collect()).collect() }
fn close(a: &M, b: &M) -> bool { a.iter().zip(b).all(|(ra, rb)| ra.iter().zip(rb).all(|(&x, &y)| (x - y).abs() < 1e-12)) }
fn tr(a: &M) -> C { (0..a.len()).fold(re(0.0), |s, i| s + a[i][i]) }
fn r6(x: f64) -> f64 { (x * 1e6).round() / 1e6 + 0.0 }
fn c(z: C) -> String { format!("{:+.6}{:+.6}i", r6(z.re), r6(z.im)) }
fn yn(b: bool) -> &'static str { if b { "yes" } else { "no" } }
fn group(n: i64) -> Vec<G> { let mut v = vec![]; for a in 0..n { for b in 0..n { for k in 0..n { v.push((a, b, k)) } } } v }
fn op(n: i64, g: G, h: G) -> G { ((g.0 + h.0) % n, (g.1 + h.1) % n, (g.2 + h.2 + g.0 * h.1) % n) }
fn inv(n: i64, g: G) -> G { ((n - g.0) % n, (n - g.1) % n, (g.0 * g.1 - g.2).rem_euclid(n)) }
fn is_rep(rep: &dyn Fn(G) -> M, els: &[G], n: i64) -> bool {
    els.iter().all(|&g| els.iter().all(|&h| close(&rep(op(n, g, h)), &mul(&rep(g), &rep(h)))))
}
fn pairing(r1: &dyn Fn(G) -> M, r2: &dyn Fn(G) -> M, els: &[G]) -> C {
    els.iter().fold(re(0.0), |s, &g| s + tr(&r1(g)) * tr(&r2(g)).conj()) / re(els.len() as f64)
}
fn is_identity(gram: &[Vec<C>]) -> bool {
    (0..gram.len()).all(|i| (0..gram.len()).all(|j| (gram[i][j] - re((i == j) as i64 as f64)).abs() < 1e-12))
}
fn intertwiner(xp: &M, zp: &M) -> (i64, M) {                 // the proof as an algorithm
    let n = xp.len();
    let pw: Vec<M> = (0..3).map(|k| mpow(zp, k)).collect();
    let proj: M = (0..n).map(|i| (0..n).map(|j| (pw[0][i][j] + pw[1][i][j] + pw[2][i][j]) / re(3.0)).collect()).collect();
    let m = tr(&proj).re.round() as i64;                     // multiplicity: the eigenvalue-1 space's size
    let col = (0..n).find(|&j| (0..n).any(|i| proj[i][j].abs() > 1e-9)).unwrap();
    let mut v: Vec<C> = (0..n).map(|i| proj[i][col]).collect();
    let norm = v.iter().map(|x| x.abs() * x.abs()).sum::<f64>().sqrt();
    v = v.iter().map(|&x| x / re(norm)).collect();
    let cols: Vec<Vec<C>> = (0..3).map(|j| { let xj = mpow(xp, j);
        (0..n).map(|i| (0..n).fold(re(0.0), |s, k| s + xj[i][k] * v[k])).collect() }).collect();
    (m, (0..n).map(|i| (0..3).map(|j| cols[j][i]).collect()).collect())
}
fn dsum(a: &M, b: &M) -> M {
    let z = vec![re(0.0); 3];
    a.iter().map(|r| [r.clone(), z.clone()].concat()).chain(b.iter().map(|r| [z.clone(), r.clone()].concat())).collect()
}

fn main() {
    let w = cis(2.0 * PI / 3.0);
    let x: M = (0..3).map(|i| (0..3).map(|j| re((i == (j + 1) % 3) as i64 as f64)).collect()).collect();
    let z: M = (0..3).map(|i| (0..3).map(|j| if i == j { w.pow(j as i64) } else { re(0.0) }).collect()).collect();
    let g3 = group(3);
    let rho_k = |g: G, k: i64| scale(w.pow(k * g.2), &mul(&mpow(&x, g.1), &mpow(&z, (k * g.0) % 3)));
    let rho = |g: G| rho_k(g, 1);
    let rho2 = |g: G| rho_k(g, 2);                                // the complex conjugate
    println!("omega = {}; group size {}", c(w), g3.len());
    println!("ZX = omega XZ: {}", yn(close(&mul(&z, &x), &scale(w, &mul(&x, &z)))));
    let (ok_a, ok_b) = (is_rep(&rho, &g3, 3), is_rep(&rho2, &g3, 3));
    println!("rho and its conjugate respect all {} products: {} {}", g3.len() * g3.len(), yn(ok_a), yn(ok_b));
    let (n11, n12) = (pairing(&rho, &rho, &g3), pairing(&rho, &rho2, &g3));
    println!("<chi,chi> = {:.6} (irreducible); <chi,conj chi> = {:.6} (different)", r6(n11.re), r6(n12.abs()));
    let centre: Vec<G> = g3.iter().copied().filter(|&g| g3.iter().all(|&h| op(3, g, h) == op(3, h, g))).collect();
    let mut comms: Vec<G> = vec![];
    for &g in &g3 { for &h in &g3 { let k = op(3, op(3, g, h), op(3, inv(3, g), inv(3, h))); if !comms.contains(&k) { comms.push(k) } } }
    comms.sort();
    let mut classes: Vec<Vec<G>> = vec![];
    for &g in &g3 {
        let mut cl: Vec<G> = g3.iter().map(|&h| op(3, op(3, h, g), inv(3, h))).collect();
        cl.sort(); cl.dedup();
        if !classes.contains(&cl) { classes.push(cl) }
    }
    let fmt_g = |v: &[G]| format!("[{}]", v.iter().map(|g| format!("({}, {}, {})", g.0, g.1, g.2)).collect::<Vec<_>>().join(", "));
    println!("centre {}; commutators {}", fmt_g(&centre), fmt_g(&comms));
    let one_dim = g3.len() / comms.len();
    println!("conjugacy classes {}; one-dimensional characters {}", classes.len(), one_dim);
    let big = ((g3.len() / centre.len()) as f64).sqrt().round() as usize;   // sizes from counts, Step 4: d^2 = |G| / |centre|
    let dims: Vec<usize> = [vec![1; one_dim], vec![big; classes.len() - one_dim]].concat();
    let sq: usize = dims.iter().map(|d| d * d).sum();
    println!("irreducibles {} = classes {}; sum of squares {}", dims.len(), classes.len(), sq);
    let a_len = g3.iter().filter(|g| g.1 == 0).count();          // maximal abelian subgroup
    let induced = |g: G| g3.iter().fold(re(0.0), |s, &h| { let k = op(3, op(3, inv(3, h), g), h);
        if k.1 == 0 { s + w.pow(k.2) } else { s } }) / re(a_len as f64);
    let ind_ok = g3.iter().all(|&g| (induced(g) - tr(&rho(g))).abs() < 1e-12);
    println!("induced from A = (a, 0, c), {} elements: character agrees on all 27: {}", a_len, yn(ind_ok));
    for g in [(0, 0, 0), (0, 0, 1), (0, 0, 2), (1, 0, 0), (0, 1, 0)] {
        println!("  trace of rho({}, {}, {}) = {}", g.0, g.1, g.2, c(tr(&rho(g))));
    }
    let xinv = mpow(&x, 2);
    let (m, u) = intertwiner(&z, &xinv);                          // a second pair: X' = Z, Z' = X^-1
    let ustar: M = (0..3).map(|i| (0..3).map(|j| u[j][i].conj()).collect()).collect();
    let f: M = (0..3).map(|i| (0..3).map(|j| w.pow((i * j) as i64) / re(3f64.sqrt())).collect()).collect();
    println!("second pair X' = Z, Z' = X^-1 obeys Z'X' = omega X'Z': {}", yn(close(&mul(&xinv, &z), &scale(w, &mul(&z, &xinv)))));
    println!("intertwiner U, multiplicity {}; U*U = I: {}", m, yn(close(&mul(&ustar, &u), &eye(3))));
    let (ux, uz) = (close(&mul(&u, &x), &mul(&z, &u)), close(&mul(&u, &z), &mul(&xinv, &u)));
    println!("U X = X' U: {}; U Z = Z' U: {}", yn(ux), yn(uz));
    println!("U equals the discrete Fourier transform: {}; U[1][1] = {}", yn(close(&u, &f)), c(u[1][1]));
    let (zg, xg) = (rho((2, 1, 0)), rho((1, 1, 0)));   // house matrix [[2, 1], [1, 1]] moves (1,0), (0,1)
    let (mg, ug) = intertwiner(&xg, &zg);
    let ugs: M = (0..3).map(|i| (0..3).map(|j| ug[j][i].conj()).collect()).collect();
    let okg = close(&mul(&zg, &xg), &scale(w, &mul(&xg, &zg))) && close(&mul(&ug, &x), &mul(&xg, &ug)) && close(&mul(&ug, &z), &mul(&zg, &ug));
    let unig = close(&mul(&ugs, &ug), &eye(3));
    println!("house matrix [[2, 1], [1, 1]] mod 3, det {}: new pair obeys the rule and is intertwined: {}; multiplicity {}; unitary: {}",
             (2 * 1 - 1 * 1) % 3, yn(okg), mg, yn(unig));
    let (x6, z6) = (dsum(&x, &x), dsum(&z, &z));
    let eig: Vec<i64> = (0..3).map(|e| { let pz: Vec<M> = (0..3).map(|k| scale(w.conj().pow(e * k), &mpow(&z6, k))).collect();
        ((0..6).fold(re(0.0), |s, i| s + pz[0][i][i] + pz[1][i][i] + pz[2][i][i]).re / 3.0).round() as i64 }).collect();
    let rr = |g: G| dsum(&rho(g), &rho(g));
    println!("breaks 1, rho + rho: <chi,chi> = {:.6}; eigenspaces of Z {:?}; multiplicity {}",
             r6(pairing(&rr, &rr, &g3).re), eig, intertwiner(&x6, &z6).0);
    let chars1: Vec<Box<dyn Fn(G) -> M>> = (0..3).flat_map(|e| (0..3).map(move |f2| {
        Box::new(move |g: G| vec![vec![w.pow(e * g.0 + f2 * g.1)]]) as Box<dyn Fn(G) -> M> })).collect();
    let gram1: Vec<Vec<C>> = chars1.iter().map(|s| chars1.iter().map(|t| pairing(&**s, &**t, &g3)).collect()).collect();
    let ok1 = chars1.iter().all(|t| is_rep(&**t, &g3, 3));
    println!("breaks 2, hbar = 0 (ZX = XZ): {} one-dimensional representations: {}; Gram matrix is I: {}",
             chars1.len(), yn(ok1), yn(is_identity(&gram1)));
    let g4 = group(4);
    let (x2, z2): (M, M) = (vec![vec![re(0.0), re(1.0)], vec![re(1.0), re(0.0)]], vec![vec![re(1.0), re(0.0)], vec![re(0.0), re(-1.0)]]);
    let base = |g: G| scale(re(-1.0).pow(g.2), &mul(&mpow(&x2, g.1), &mpow(&z2, g.0)));
    let twists: Vec<Box<dyn Fn(G) -> M + '_>> = (0..2).flat_map(|e| (0..2).map(move |f2| e * 2 + f2)).map(|ef: i64| {
        let base = &base; Box::new(move |g: G| scale(C { re: 0.0, im: 1.0 }.pow((ef / 2) * g.0 + (ef % 2) * g.1), &base(g))) as Box<dyn Fn(G) -> M> }).collect();
    let gram: Vec<Vec<C>> = twists.iter().map(|s| twists.iter().map(|t| pairing(&**s, &**t, &g4)).collect()).collect();
    let ok4 = twists.iter().all(|t| is_rep(&**t, &g4, 4));
    println!("breaks 3, mod 4, centre acting by (-1)^c: 4 two-dimensional representations: {}; Gram matrix is I: {}",
             yn(ok4), yn(is_identity(&gram)));
    println!("  trace at (2,0,0): {} vs {}", c(tr(&twists[0]((2, 0, 0)))), c(tr(&twists[2]((2, 0, 0)))));
    let (hb, s, t, xx, h) = (1.0f64, 0.5f64, 2.0f64, 0.3f64, 1e-4f64);   // the real line, hbar = 1
    let fun = |y: f64| re((-y * y / 2.0).exp());
    type Wave = Box<dyn Fn(f64) -> C>;
    let slide = move |g: Wave| -> Wave { Box::new(move |y: f64| g(y + s * hb)) };          // e^{isP}: slide by s hbar
    let modulate = move |g: Wave| -> Wave { Box::new(move |y: f64| cis(t * y) * g(y)) };   // e^{itQ}: times e^{ity}
    let (vu, uv) = (slide(modulate(Box::new(fun)))(xx), modulate(slide(Box::new(fun)))(xx));   // both orders, at x
    let pf = |g: &dyn Fn(f64) -> C, y: f64| C { re: 0.0, im: -hb } * (g(y + h) - g(y - h)) / re(2.0 * h);
    let (qpf, pqf) = (re(xx) * pf(&fun, xx), pf(&|y: f64| re(y) * fun(y), xx));
    let comm = (qpf - pqf) / fun(xx);
    println!("Weyl: ratio {}; e^(i hbar s t) = {}", c(vu / uv), c(cis(hb * s * t)));
    println!("[Q,P]f / f at x = 0.3 by differences: {}; i hbar = {}", c(comm), c(C { re: 0.0, im: hb }));
    assert!(close(&mul(&z, &x), &scale(w, &mul(&x, &z))) && ok_a && ok_b);
    assert!((n11 - re(1.0)).abs() < 1e-12 && n12.abs() < 1e-12);         // irreducible, inequivalent
    assert!(centre.len() == 3 && comms == centre && classes.len() == 11 && dims.len() == 11);
    assert!(sq == g3.len() && big == x.len());                           // 9 x 1 + 2 x 9 = 27
    assert!(ind_ok);                                                     // induced = Schrodinger
    assert!(m == 1 && ux && uz && close(&u, &f));
    assert!(okg && mg == 1 && unig);
    assert!(eig == vec![2, 2, 2] && ok1 && ok4 && is_identity(&gram));
    assert!((vu / uv - cis(hb * s * t)).abs() < 1e-12 && (comm - C { re: 0.0, im: hb }).abs() < 1e-6);
    println!("ALL CHECKS PASS");
}

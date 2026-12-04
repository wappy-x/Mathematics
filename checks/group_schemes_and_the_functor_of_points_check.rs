// Group schemes by their points and by their coordinate rings: mu_n, alpha_p, G_a, G_m, GL_2.
// Std only, exact integers. A group scheme is (f, D, unit, S): coordinate ring Z[x]/(f),
// f monic (None: no equation); comultiplication x -> D(X, Y), with X = x (x) 1 and Y = 1 (x) x;
// counit x -> unit; antipode x -> S(x). Arithmetic is mod p, or over Z when p = 0.
use std::collections::{BTreeMap, HashSet};
type P = BTreeMap<[usize; 3], i64>;
type D = (i64, i64); // dual number a + b e, e^2 = 0
#[derive(Clone)]
struct G { f: Option<Vec<i64>>, d: P, u: i64, s: P }

fn mono(e: [usize; 3], c: i64) -> P { let mut r = P::new(); if c != 0 { r.insert(e, c); } r }
fn md(c: i64, p: i64) -> i64 { if p == 0 { c } else { c.rem_euclid(p) } }
fn clean(a: &P, p: i64) -> P { a.iter().map(|(e, c)| (*e, md(*c, p))).filter(|(_, c)| *c != 0).collect() }
fn add(a: &P, b: &P, p: i64) -> P { let mut r = a.clone(); for (e, c) in b { *r.entry(*e).or_insert(0) += c; } clean(&r, p) }
fn mul(a: &P, b: &P, p: i64) -> P {
    let mut r = P::new();
    for (ea, ca) in a { for (eb, cb) in b {
        *r.entry([ea[0] + eb[0], ea[1] + eb[1], ea[2] + eb[2]]).or_insert(0) += ca * cb; } }
    clean(&r, p)
}
fn compose(g: &P, subs: [&P; 3], p: i64) -> P {
    let mut r = P::new();
    for (e, c) in g {
        let mut t = mono([0, 0, 0], *c);
        for v in 0..3 { for _ in 0..e[v] { t = mul(&t, subs[v], p); } }
        r = add(&r, &t, p);
    }
    r
}
fn red(a: &P, f: &Option<Vec<i64>>, p: i64) -> P {
    let f = match f { None => return clean(a, p), Some(f) => f };
    let n = f.len() - 1; let mut a = a.clone();
    loop {
        let big = a.keys().flat_map(|e| (0..3).map(move |v| (*e, v))).find(|(e, v)| e[*v] >= n);
        let (e, v) = match big { None => return clean(&a, p), Some(b) => b };
        let c = a.remove(&e).unwrap();
        for (i, fi) in f[..n].iter().enumerate() {
            let mut e2 = e; e2[v] = e2[v] + i - n; let x = a.get(&e2).copied().unwrap_or(0) - c * fi; a.insert(e2, md(x, p));
        }
        a = clean(&a, p);
    }
}
fn poly1(cs: &[i64]) -> P { cs.iter().enumerate().filter(|(_, c)| **c != 0).map(|(i, c)| ([i, 0, 0], *c)).collect() }
fn xv() -> P { mono([1, 0, 0], 1) }
fn yv() -> P { mono([0, 1, 0], 1) }
fn zv() -> P { mono([0, 0, 1], 1) }
fn mu(n: usize) -> G { let mut f = vec![0; n + 1]; f[0] = -1; f[n] = 1; let mut s = vec![0; n]; s[n - 1] = 1;
    G { f: Some(f), d: mul(&xv(), &yv(), 0), u: 1, s: poly1(&s) } }
fn alpha(q: usize) -> G { let mut f = vec![0; q + 1]; f[q] = 1; G { f: Some(f), d: add(&xv(), &yv(), 0), u: 0, s: mono([1, 0, 0], -1) } }
fn ga() -> G { G { f: None, d: add(&xv(), &yv(), 0), u: 0, s: mono([1, 0, 0], -1) } }
fn bad() -> G { G { f: Some(vec![-1, 0, 1]), d: add(&xv(), &yv(), 0), u: 0, s: mono([1, 0, 0], -1) } }
fn hopf(g: &G, p: i64) -> [bool; 4] {
    let (f, d, e) = (&g.f, &g.d, P::new()); let uu = mono([0, 0, 0], g.u);
    let ok = match f { None => true, Some(fv) => red(&compose(&poly1(fv), [d, &e, &e], p), f, p).is_empty() };
    let co = red(&compose(d, [d, &zv(), &e], p), f, p) == red(&compose(d, [&xv(), &compose(d, [&yv(), &zv(), &e], p), &e], p), f, p);
    let cu = red(&compose(d, [&xv(), &uu, &e], p), f, p) == red(&xv(), f, p);
    let an = red(&compose(d, [&g.s, &xv(), &e], p), f, p) == clean(&uu, p);
    [ok, co, cu, an]
}
fn dm(a: D, b: D, p: i64) -> D { (a.0 * b.0 % p, (a.0 * b.1 + a.1 * b.0) % p) }
fn ev(g: &P, xs: [D; 2], p: i64) -> D {
    let mut r = (0, 0);
    for (e, c) in g {
        let mut t = (c.rem_euclid(p), 0);
        for v in 0..2 { for _ in 0..e[v] { t = dm(t, xs[v], p); } }
        r = ((r.0 + t.0) % p, (r.1 + t.1) % p);
    }
    r
}
fn points(g: &G, p: i64, dual: bool) -> Vec<D> {
    let mut out = vec![];
    for a in 0..p { for b in 0..(if dual { p } else { 1 }) {
        if match &g.f { None => true, Some(f) => ev(&poly1(f), [(a, b), (0, 0)], p) == (0, 0) } { out.push((a, b)); } } }
    out
}
fn group_ok(g: &G, pts: &[D], p: i64) -> bool {
    let u = (g.u.rem_euclid(p), 0);
    let cl = pts.iter().all(|r| pts.iter().all(|s| pts.contains(&ev(&g.d, [*r, *s], p))));
    cl && pts.contains(&u) && pts.iter().all(|r| ev(&g.d, [ev(&g.s, [*r, (0, 0)], p), *r], p) == u)
}
fn tangent_dim(g: &G, p: i64) -> u32 {
    match &g.f { None => 1, Some(f) => {
        let s: i64 = f.iter().enumerate().skip(1).map(|(i, c)| i as i64 * c * g.u.pow(i as u32 - 1)).sum();
        if s.rem_euclid(p) == 0 { 1 } else { 0 } } }
}
fn yn(b: bool) -> &'static str { if b { "yes" } else { "NO" } }
fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a } else { gcd(b, a % b) } }
type M = [i64; 4];
fn mm(g: &M, h: &M) -> M { [(g[0] * h[0] + g[1] * h[2]) % 3, (g[0] * h[1] + g[1] * h[3]) % 3, (g[2] * h[0] + g[3] * h[2]) % 3, (g[2] * h[1] + g[3] * h[3]) % 3] }
fn det(g: &M) -> i64 { (g[0] * g[3] - g[1] * g[2]).rem_euclid(3) }

fn main() {
    println!("rings: F_p = integers mod p; F_p[e] = dual numbers a + b e with e^2 = 0; Z exact");
    for (nm, g, p) in [("mu_2", mu(2), 0), ("mu_2", mu(2), 2), ("mu_3", mu(3), 3), ("alpha_2", alpha(2), 2), ("alpha_3", alpha(3), 3), ("G_a", ga(), 0)] {
        let h = hopf(&g, p); assert!(h.iter().all(|b| *b));
        let name = if p == 0 { "Z".to_string() } else { format!("F_{}", p) };
        println!("{} over {}: Delta well defined {}, coassociative {}, counit {}, antipode {}", nm, name, yn(h[0]), yn(h[1]), yn(h[2]), yn(h[3]));
    }
    let mut rows = vec![];
    for (nm, g, p) in [("mu_2", mu(2), 3), ("mu_2", mu(2), 5), ("mu_2", mu(2), 2), ("alpha_2", alpha(2), 2), ("mu_3", mu(3), 3), ("alpha_3", alpha(3), 3), ("G_a", ga(), 3)] {
        let (p0, p1) = (points(&g, p, false), points(&g, p, true)); assert!(group_ok(&g, &p1, p));
        let ker: Vec<D> = p1.iter().filter(|r| r.0 == g.u.rem_euclid(p)).copied().collect();
        let d = tangent_dim(&g, p); assert_eq!(ker.len() as i64, p.pow(d));
        rows.push((nm, p, p0.len(), p1.len()));
        let show: Vec<String> = ker.iter().map(|&(a, b)| if b == 0 { a.to_string() } else {
            format!("{}{}", if a != 0 { format!("{} + ", a) } else { String::new() }, if b > 1 { format!("{}e", b) } else { "e".to_string() }) }).collect();
        println!("{} over F_{}: |G(F_{})| = {}, |G(F_{}[e])| = {}; above the unit: {}; tangent dim {}", nm, p, p, p0.len(), p, p1.len(), show.join(", "), d);
    }
    let (ee, tt) = (ev(&mu(2).d, [(1, 1), (1, 1)], 2), ev(&mu(2).d, [(2, 0), (2, 0)], 3)); assert!(ee == (1, 0) && tt == (1, 0));
    println!("products read off Delta: in mu_2(F_3), 2 x 2 = {}; in mu_2(F_2[e]), (1 + e)(1 + e) = 1 + 2e = {}", tt.0, ee.0);
    for p in [2i64, 3, 5] {
        let c: Vec<usize> = (2..7).map(|n| points(&mu(n), p, false).len()).collect();
        let t: Vec<u32> = (2..7).map(|n| tangent_dim(&mu(n), p)).collect();
        let tb: Vec<i64> = (2..7).map(|n| points(&mu(n), p, true).iter().filter(|r| r.0 == 1).count() as i64).collect();
        assert!(c.iter().zip(2..7).all(|(c, n)| *c as i64 == gcd(n, p - 1)) && tb.iter().zip(&t).all(|(b, d)| *b == p.pow(*d)));
        println!("mu_n over F_{}, n = 2..6: points {:?} = gcd(n, {}); tangent dims {:?}; 1 exactly when {} divides n", p, c, p - 1, t, p);
    }
    println!("mu_n over Q, n = 2..6: f'(1) = n = {:?}, never 0, so tangent dims {:?} (Cartier)", (2..7).collect::<Vec<i32>>(), [0; 5]);
    for (nm, g, p) in [("mu_2", mu(2), 2i64), ("mu_3", mu(3), 3), ("alpha_2", alpha(2), 2), ("alpha_3", alpha(3), 3)] {
        let mut gl = vec![]; // characters G -> G_m are the grouplike g in A: Delta(g) = g (x) g and counit(g) = 1
        for k in 0..p.pow(p as u32) {
            let cs: Vec<i64> = (0..p as u32).map(|i| k / p.pow(i) % p).collect(); let gg = poly1(&cs); let e = P::new();
            let cnt: i64 = cs.iter().enumerate().map(|(i, c)| c * g.u.pow(i as u32)).sum();
            if red(&compose(&gg, [&g.d, &e, &e], p), &g.f, p) == mul(&gg, &compose(&gg, [&yv(), &e, &e], p), p) && cnt % p == 1 {
                let s: Vec<String> = cs.iter().enumerate().filter(|(_, c)| **c != 0)
                    .map(|(i, _)| if i == 0 { "1".to_string() } else if i == 1 { "x".to_string() } else { format!("x^{}", i) }).collect();
                gl.push(s.join(" + "));
            }
        }
        assert_eq!(gl.len() as i64, if nm.starts_with('m') { p } else { 1 });
        println!("characters of {} over F_{}: {}: {}", nm, p, gl.len(), gl.join(", "));
    }
    let all: Vec<M> = (0..81).map(|k| [k / 27 % 3, k / 9 % 3, k / 3 % 3, k % 3]).collect();
    let gl2: Vec<M> = all.iter().filter(|g| det(g) != 0).copied().collect(); let id = [1, 0, 0, 1];
    let sg: HashSet<M> = gl2.iter().copied().collect();
    let s2 = |g: &M| { let di = if det(g) == 1 { 1 } else { 2 }; [g[3] * di % 3, (-g[1] * di).rem_euclid(3), (-g[2] * di).rem_euclid(3), g[0] * di % 3] };
    assert!(gl2.iter().all(|g| mm(&s2(g), g) == id && gl2.iter().all(|h| sg.contains(&mm(g, h)))));
    assert!(gl2.iter().all(|g| gl2.iter().all(|h| gl2.iter().step_by(4).all(|k| mm(&mm(g, h), k) == mm(g, &mm(h, k))))));
    let b: Vec<M> = gl2.iter().filter(|g| g[2] == 0).copied().collect(); let s = [0, 1, 1, 0];
    let bsb: HashSet<M> = b.iter().flat_map(|x| b.iter().map(move |y| mm(&mm(x, &s), y))).collect();
    assert!(gl2.len() == 8 * 6 && b.len() == 2 * 2 * 3 && b.iter().all(|x| !bsb.contains(x)) && bsb.len() + b.len() == gl2.len());
    println!("GL_2 over F_3: {} points = (9 - 1)(9 - 3); |B| = {}, |BsB| = {}, B and BsB fill GL_2: yes", gl2.len(), b.len(), bsb.len());
    let dd = |g: &M, h: &M| (det(g), (g[0] * h[3] + h[0] * g[3] - g[1] * h[2] - h[1] * g[2]).rem_euclid(3)); // det(g + e h)
    let dmm = |a: (M, M), b: (M, M)| { let (x, y) = (mm(&a.0, &b.1), mm(&a.1, &b.0)); (mm(&a.0, &b.0), [0, 1, 2, 3].map(|i| (x[i] + y[i]) % 3)) };
    let dual: Vec<(M, M)> = all.iter().flat_map(|g| all.iter().map(move |h| (*g, *h))).collect(); // g + e h over F_3[e]
    let units: Vec<(M, M)> = dual.iter().filter(|(g, h)| dd(g, h).0 != 0).copied().collect(); // unit: nonzero real part of det
    let kd: Vec<M> = dual.iter().filter(|(g, _)| *g == id).map(|(_, h)| *h).collect(); // inverse: S(g) - e S(g) h S(g)
    assert!(units.iter().all(|(g, h)| { let w = s2(g); dmm((*g, *h), (w, mm(&mm(&w, h), &w).map(|x| (3 - x) % 3))) == (id, [0; 4]) }));
    assert!(units.len() == gl2.len() * 81 && kd.iter().all(|h| dd(&id, h) == (1, (h[0] + h[3]) % 3))); // det(I + e h) = 1 + e tr h
    println!("GL_2 over F_3[e]: {} points = 48 x 81; above the identity: {} = 3^4, tangent dim 4 = dim GL_2", units.len(), kd.len());
    let bd = bad(); let e = P::new();
    let f2 = red(&compose(&poly1(bd.f.as_ref().unwrap()), [&bd.d, &e, &e], 0), &bd.f, 0);
    println!("mistake 1, additive law on mu_2: f(X + Y) mod (X^2 - 1, Y^2 - 1) = {}XY + {}, not 0", f2.get(&[1, 1, 0]).unwrap_or(&0), f2.get(&[0, 0, 0]).unwrap_or(&0));
    let p3 = points(&bd, 3, false);
    let bads: Vec<(i64, i64)> = p3.iter().flat_map(|r| p3.iter().map(move |s| (*r, *s))).filter(|(r, s)| !p3.contains(&ev(&bd.d, [*r, *s], 3))).map(|(r, s)| (r.0, s.0)).collect();
    assert!(!hopf(&bd, 0)[0] && !bads.is_empty());
    println!("   over F_3 the points are {:?}, but {} + {} = {} is not one", p3.iter().map(|r| r.0).collect::<Vec<_>>(), bads[0].0, bads[0].1, (bads[0].0 + bads[0].1) % 3);
    let lin = poly1(&[-1, 1]); assert!(mul(&lin, &lin, 2) == clean(&poly1(mu(2).f.as_ref().unwrap()), 2));
    println!("mistake 2, mu_2 over F_2, where x^2 - 1 = (x - 1)^2: {} point, looks trivial; over F_2[e]: {}", rows[2].2, rows[2].3);
    let a2 = alpha(2); let a2z = red(&compose(&poly1(a2.f.as_ref().unwrap()), [&a2.d, &e, &e], 0), &a2.f, 0);
    assert!(!a2z.is_empty() && !hopf(&a2, 0)[0]);
    println!("mistake 3, alpha_2 over Z: x^2 = 0 with the additive law: (X + Y)^2 reduces to {}XY, not 0", a2z[&[1, 1, 0]]);
    println!("mistake 4, all 2 x 2 matrices over F_3: {}, of which {} have no inverse: no antipode", all.len(), all.len() - gl2.len());
    let bars: Vec<String> = rows.iter().map(|(nm, p, a, b)| format!("{}/F_{} {} {}", nm, p, a, b)).collect();
    println!("bars: {}", bars.join("; "));
    println!("ALL CHECKS PASS");
}

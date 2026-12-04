// The quantum group U_q(sl_2) -- the check behind the card.  Rust std only, no crates.
// Jantzen's convention: K E K^-1 = q^2 E, K F K^-1 = q^-2 F, EF - FE = (K - K^-1)/(q - q^-1).
// Roads: the relations on explicit matrices at q = 2; the diamond lemma on words with q kept
// symbolic; the rank of the PBW words acting on modules; the Casimir against its formula.
use std::collections::BTreeMap;
use std::ops::{Add, Div, Mul, Neg, Sub};
#[derive(Clone, Copy, PartialEq, Debug)]
struct Q(i128, i128); // a fraction in lowest terms; checked_mul stops the run on overflow
fn gcd(a: i128, b: i128) -> i128 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn qq(n: i128, d: i128) -> Q { let g = gcd(n, d) * d.signum(); Q(n / g, d / g) }
fn cm(a: i128, b: i128) -> i128 { a.checked_mul(b).expect("overflow") }
impl Add for Q { type Output = Q; fn add(self, o: Q) -> Q { qq(cm(self.0, o.1) + cm(o.0, self.1), cm(self.1, o.1)) } }
impl Neg for Q { type Output = Q; fn neg(self) -> Q { Q(-self.0, self.1) } }
impl Sub for Q { type Output = Q; fn sub(self, o: Q) -> Q { self + -o } }
impl Mul for Q { type Output = Q; fn mul(self, o: Q) -> Q { qq(cm(self.0, o.0), cm(self.1, o.1)) } }
impl Div for Q { type Output = Q; fn div(self, o: Q) -> Q { qq(cm(self.0, o.1), cm(self.1, o.0)) } }
impl std::fmt::Display for Q { fn fmt(&self, f: &mut std::fmt::Formatter) -> std::fmt::Result { if self.1 == 1 { write!(f, "{}", self.0) } else { write!(f, "{}/{}", self.0, self.1) } } }
fn z(n: i128) -> Q { Q(n, 1) }
fn qp(k: i64) -> Q { let r = (0..k.abs()).fold(z(1), |r, _| r * z(2)); if k < 0 { z(1) / r } else { r } } // q^k at q = 2
fn qint(n: i64) -> Q { (0..n).fold(z(0), |s, j| s + qp(n - 1 - 2 * j)) } // the q-integer [n]
type M = Vec<Vec<Q>>; type V = (M, M, M); // a matrix; a module is the triple (E, F, K)
fn mm(a: &M, b: &M) -> M { (0..a.len()).map(|i| (0..b[0].len()).map(|j| (0..b.len()).fold(z(0), |s, k| s + a[i][k] * b[k][j])).collect()).collect() }
fn lin(a: Q, x: &M, b: Q, y: &M) -> M { x.iter().zip(y).map(|(r, s)| r.iter().zip(s).map(|(&u, &v)| a * u + b * v).collect()).collect() }
fn eye(d: usize) -> M { (0..d).map(|i| (0..d).map(|j| z((i == j) as i128)).collect()).collect() }
fn kron(a: &M, b: &M) -> M { let m = b.len(); (0..a.len() * m).map(|i| (0..a.len() * m).map(|j| a[i / m][j / m] * b[i % m][j % m]).collect()).collect() }
fn dinv(k: &M) -> M { (0..k.len()).map(|i| (0..k.len()).map(|j| if i == j { z(1) / k[i][i] } else { z(0) }).collect()).collect() }
fn diag(a: &M) -> String { format!("diag({})", (0..a.len()).map(|i| a[i][i].to_string()).collect::<Vec<_>>().join(", ")) }
fn mpow(a: &M, k: usize) -> M { if k == 0 { eye(a.len()) } else { mm(a, &mpow(a, k - 1)) } }
fn module(n: usize, s: i128, quantum: bool) -> V { // V(n, s): K v_i = s q^(n-2i) v_i, E v_i = s[n-i+1] v_(i-1), F v_i = [i+1] v_(i+1)
    let zero = vec![vec![z(0); n + 1]; n + 1];
    let (mut e, mut f, mut k) = (zero.clone(), zero.clone(), zero);
    for i in 0..=n {
        k[i][i] = z(s) * qp(n as i64 - 2 * i as i64);
        if i > 0 { e[i - 1][i] = z(s) * if quantum { qint((n - i + 1) as i64) } else { z((n - i + 1) as i128) }; }
        if i < n { f[i + 1][i] = if quantum { qint(i as i64 + 1) } else { z(i as i128 + 1) }; }
    }
    (e, f, k)
}
fn qmq() -> Q { z(2) - z(1) / z(2) } // q - q^-1
fn bracket(e: &M, f: &M) -> M { lin(z(1), &mm(e, f), z(-1), &mm(f, e)) }
fn cartan(k: &M) -> M { lin(z(1) / qmq(), k, z(-1) / qmq(), &dinv(k)) }
fn holds(v: &V) -> bool { let (e, f, k) = v; mm(&mm(k, e), &dinv(k)) == lin(z(4), e, z(0), e) && mm(&mm(k, f), &dinv(k)) == lin(z(1) / z(4), f, z(0), f) && bracket(e, f) == cartan(k) }
fn delta(v: &V, w: &V, classical: bool) -> V { // the coproduct, acting on V tensor W
    let ((e1, f1, k1), (e2, f2, k2), i1, i2) = (v, w, eye(v.2.len()), eye(w.2.len()));
    if classical { return (lin(z(1), &kron(e1, &i2), z(1), &kron(&i1, e2)), lin(z(1), &kron(f1, &i2), z(1), &kron(&i1, f2)), kron(k1, k2)); }
    (lin(z(1), &kron(e1, k2), z(1), &kron(&i1, e2)), lin(z(1), &kron(f1, &i2), z(1), &kron(&dinv(k1), f2)), kron(k1, k2))
}
fn casimir(v: &V) -> M { let (e, f, k) = v; lin(z(1), &mm(e, f), z(1) / (qmq() * qmq()), &lin(z(1) / z(2), k, z(2), &dinv(k))) }
fn cas_val(n: i64, s: i128) -> Q { z(s) * (qp(n + 1) + qp(-n - 1)) / (qmq() * qmq()) }
const P: i128 = 2147483647;
fn pw(b: i128, e: i128) -> i128 { if e == 0 { 1 } else { let h = pw(b, e / 2); h * h % P * if e % 2 == 1 { b.rem_euclid(P) } else { 1 } % P } }
fn rank(rows: &M) -> usize { // rank modulo the prime P; equal to the row count, it proves independence over Q
    let mut m: Vec<Vec<i128>> = rows.iter().map(|r| r.iter().map(|x| x.0.rem_euclid(P) * pw(x.1, P - 2) % P).collect()).collect();
    let mut rk = 0;
    for c in 0..m[0].len() {
        let Some(piv) = (rk..m.len()).find(|&i| m[i][c] != 0) else { continue };
        m.swap(rk, piv);
        let row = m[rk].clone();
        for i in (0..m.len()).filter(|&i| i != rk) { let f = m[i][c] * pw(row[c], P - 2) % P; for (a, b) in m[i].iter_mut().zip(&row) { *a = (*a - f * b).rem_euclid(P); } }
        rk += 1;
    }
    rk
}
fn commutant_dim(v: &V) -> usize { // unknown X; one row per entry of XA - AX
    let (d, mut rows) = (v.0.len(), M::new());
    for a in [&v.0, &v.1, &v.2] { for (i, j) in (0..d * d).map(|ij| (ij / d, ij % d)) {
        rows.push((0..d * d).map(|kl| { let (k, l) = (kl / d, kl % d); (if k == i { a[l][j] } else { z(0) }) - (if l == j { a[i][k] } else { z(0) }) }).collect()); } }
    d * d - rank(&rows)
}
type C = BTreeMap<(i64, i64), i64>; // a coefficient is a sum of n q^qe t^te, with t = 1/(q - q^-1)
type Poly = BTreeMap<String, C>;
type Rules = Vec<(&'static str, Vec<(&'static str, C)>)>;
const ALPH: &str = "FKLE"; // F < K < K^-1 (written L) < E; words ordered by length, then letter by letter
fn key(w: &str) -> (usize, Vec<usize>) { (w.len(), w.chars().map(|a| ALPH.find(a).unwrap()).collect()) }
fn one(qe: i64, te: i64, n: i64) -> C { BTreeMap::from([((qe, te), n)]) }
fn sorted_desc(p: &Poly) -> Vec<String> { let mut ws: Vec<String> = p.keys().cloned().collect(); ws.sort_by_key(|w| key(w)); ws.reverse(); ws }
fn rewrite(p: &Poly, w: &str, i: usize, rl: &Rules) -> Poly { // replace the leading word at position i of the word w in p
    let mut out = p.clone();
    let cw = out.remove(w).unwrap();
    for (v, a) in &rl.iter().find(|r| r.0 == &w[i..i + 2]).unwrap().1 {
        let c = out.entry(format!("{}{}{}", &w[..i], v, &w[i + 2..])).or_default();
        for (&(x, y), n) in a { for (&(s, t), m) in &cw { *c.entry((x + s, y + t)).or_default() += n * m; } }
    }
    out.into_iter().map(|(u, c)| (u, c.into_iter().filter(|e| e.1 != 0).collect::<C>())).filter(|(_, c)| !c.is_empty()).collect()
}
fn hit(w: &str, rl: &Rules) -> Option<usize> { (0..w.len().saturating_sub(1)).find(|&i| rl.iter().any(|r| r.0 == &w[i..i + 2])) }
fn nf(mut p: Poly, rl: &Rules) -> Poly { // rewrite the largest reducible word at its leftmost clash, until none is left
    loop { match sorted_desc(&p).iter().find_map(|w| hit(w, rl).map(|i| (w.clone(), i))) { Some((w, i)) => p = rewrite(&p, &w, i, rl), None => return p } }
}
fn show(p: &Poly) -> String {
    let mut out = String::new();
    for w in sorted_desc(p) { for (&(a, b), &n) in p[&w].iter().rev() {
        let parts = [if n.abs() == 1 { String::new() } else { n.abs().to_string() }, if a != 0 { format!("q^{}", a) } else { String::new() }, "t".repeat(b as usize), w.clone()];
        let f = parts.iter().filter(|x| !x.is_empty()).cloned().collect::<Vec<_>>().join(" ");
        out += &format!("{}{}", if n < 0 { " - " } else { " + " }, if f.is_empty() { "1".to_string() } else { f });
    } }
    if out.is_empty() { "0".into() } else if &out[1..2] == "+" { out[3..].to_string() } else { format!("-{}", &out[3..]) }
}
fn words(l: usize) -> Vec<String> { if l == 0 { vec![String::new()] } else { words(l - 1).iter().flat_map(|w| ALPH.chars().map(move |a| format!("{}{}", w, a))).collect() } }
fn pbw_shape(w: &str) -> bool { let s = w.trim_start_matches('F').trim_end_matches('E'); s.chars().all(|c| c == 'K') || s.chars().all(|c| c == 'L') }
fn fq(n: i32, x: f64) -> f64 { (0..n).fold(0.0, |s, j| s + x.powi(n - 1 - 2 * j)) }
fn join<T: ToString>(v: &[T]) -> String { v.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(", ") }
fn main() {
    println!("q = 2: [1], [2], [3], [4] = {} ; 1 + q + ... + q^(n-1) = {}", join(&(1..5).map(qint).collect::<Vec<_>>()), join(&(1..5).map(|n| (1 << n) - 1).collect::<Vec<i64>>()));
    assert!(qint(2) == z(2) + qq(1, 2) && qint(3) == z(4) + z(1) + qq(1, 4) && (1..5).all(|n| qint(n) == qp(1 - n) * (0..n).fold(z(0), |s, j| s + qp(2 * j))));
    for n in [1, 2] {
        let (e, f, k) = module(n, 1, true);
        println!("V({}): K = {}, EF = {}, FE = {}", n, diag(&k), diag(&mm(&e, &f)), diag(&mm(&f, &e)));
        println!("V({}): EF - FE = {}, (K - K^-1)/(q - q^-1) = {}", n, diag(&bracket(&e, &f)), diag(&cartan(&k)));
    }
    let mods: Vec<(usize, i128, V)> = [1, -1].iter().flat_map(|&s| (0..5).map(move |n| (n, s, module(n, s, true)))).collect();
    assert!(mods.iter().all(|m| holds(&m.2)));
    println!("relations hold on V(n, +-), n = 0..4: {} of 10 modules", mods.len());
    let dims: Vec<usize> = mods.iter().map(|m| commutant_dim(&m.2)).collect();
    assert!(dims == vec![1; 10]);
    println!("only scalars commute with E, F, K: commutant dimensions {}", join(&dims));
    let cs: Vec<M> = mods.iter().map(|m| casimir(&m.2)).collect();
    assert!(cs.iter().zip(&mods).all(|(c, (n, s, _))| *c == lin(cas_val(*n as i64, *s), &eye(n + 1), z(0), c)));
    let cas: Vec<Q> = cs.iter().map(|c| c[0][0]).collect();
    assert!((0..10).all(|i| (0..i).all(|j| cas[i] != cas[j])));
    println!("Casimir on V(n, +), n = 0..4: {} (formula agrees)", join(&cas[..5]));
    println!("Casimir on V(n, -), n = 0..4: {} (all 10 distinct)", join(&cas[5..]));
    let pairs = [(module(1, 1, true), module(1, 1, true)), (module(1, 1, true), module(2, -1, true)), (module(2, 1, true), module(1, 1, true))];
    assert!(pairs.iter().all(|(v, w)| holds(&delta(v, w, false))));
    println!("Delta respects the relations on V(1)xV(1), V(1)xV(2,-), V(2)xV(1): yes");
    let c = casimir(&delta(&module(1, 1, true), &module(1, 1, true), false));
    let (a2, a0) = (lin(z(1), &c, -cas_val(2, 1), &eye(4)), lin(z(1), &c, -cas_val(0, 1), &eye(4)));
    assert!(mm(&a2, &a0) == lin(z(0), &c, z(0), &c) && rank(&a0) == 3 && rank(&a2) == 1);
    println!("V(1)xV(1): Casimir {} on 3 dimensions, {} on 1: V(2) + V(0)", cas_val(2, 1), cas_val(0, 1));
    let rl: Rules = vec![("KL", vec![("", one(0, 0, 1))]), ("LK", vec![("", one(0, 0, 1))]), ("KF", vec![("FK", one(-2, 0, 1))]), ("LF", vec![("FL", one(2, 0, 1))]),
        ("EK", vec![("KE", one(-2, 0, 1))]), ("EL", vec![("LE", one(2, 0, 1))]), ("EF", vec![("FE", one(0, 0, 1)), ("K", one(0, 1, 1)), ("L", one(0, 1, -1))])];
    let amb: Vec<String> = rl.iter().flat_map(|a| rl.iter().filter(move |b| a.0[1..] == b.0[..1]).map(move |b| format!("{}{}", a.0, &b.0[1..]))).collect();
    println!("diamond lemma: {} rules, {} ambiguities, coefficients in Z[q, q^-1, t]", rl.len(), amb.len());
    for w in &amb {
        let start = Poly::from([(w.clone(), one(0, 0, 1))]);
        let (a, b) = (nf(rewrite(&start, w, 0, &rl), &rl), nf(rewrite(&start, w, 1, &rl), &rl));
        assert!(a == b);
        println!("  {}: both routes end at {}", w, show(&a));
    }
    let irr: Vec<Vec<String>> = (0..4).map(|l| words(l).into_iter().filter(|w| hit(w, &rl).is_none()).collect()).collect();
    assert!((0..4).all(|l| words(l).iter().all(|w| pbw_shape(w) == irr[l].contains(w))));
    assert!((0..4).all(|l| irr[l].len() == (l + 1) * (l + 1)));
    println!("irreducible words of length 0..3: {} -- all F^a K^b E^c", join(&irr.iter().map(|x| x.len()).collect::<Vec<_>>()));
    let mons: Vec<(usize, i32, usize)> = (0..3).flat_map(|a| [-1, 0, 1].into_iter().flat_map(move |b| (0..3).map(move |c| (a, b, c)))).collect();
    let act = |a: usize, b: i32, c: usize, v: &V| mm(&mpow(&v.1, a), &mm(&mpow(&if b > 0 { v.2.clone() } else { dinv(&v.2) }, b.unsigned_abs() as usize), &mpow(&v.0, c)));
    let rows: M = mons.iter().map(|&(a, b, c)| (0..5).flat_map(|n| act(a, b, c, &module(n, 1, true)).concat()).collect()).collect();
    assert!(rank(&rows) == mons.len());
    println!("PBW words F^a K^b E^c, a, c in 0..2, b in -1..1: {} operators on V(0)+...+V(4), rank {}", mons.len(), rank(&rows));
    assert!(fq(3, 2.0) == 5.25 && (1..5).all(|n| (fq(n, 1.001) - n as f64).abs() < 1e-4));
    for n in [2, 3] { println!("chart [{}] at q = 1, 1.25, 1.5, 1.75, 2: {}", n, (0..5).map(|i| format!("{:.4}", fq(n, 1.0 + i as f64 / 4.0))).collect::<Vec<_>>().join(", ")); }
    let x: f64 = 1.001;
    let shift: Vec<f64> = (0..4).map(|n| (x.powi(n + 1) + x.powi(-n - 1) - 2.0) / (x - 1.0 / x).powi(2)).collect();
    assert!((0..4).all(|n| (shift[n] - ((n + 1) * (n + 1)) as f64 / 4.0).abs() < 1e-4));
    println!("q = 1.001: Casimir - 2/(q - q^-1)^2 on V(0..3): {} vs (n+1)^2/4", shift.iter().map(|v| format!("{:.4}", v)).collect::<Vec<_>>().join(", "));
    let (e, f, k) = module(2, 1, false);
    assert!(bracket(&e, &f) != cartan(&k));
    println!("mistake: integer entries on V(2): EF - FE = {}, needs {}", diag(&bracket(&e, &f)), diag(&cartan(&k)));
    let (e, f, k) = delta(&module(1, 1, true), &module(1, 1, true), true);
    assert!(bracket(&e, &f) != cartan(&k));
    println!("mistake: Delta(E) = E x 1 + 1 x E on V(1)xV(1): EF - FE = {}, needs {}", diag(&bracket(&e, &f)), diag(&cartan(&k)));
    // q = e^(i pi/3): [n] = sin(n pi/3)/sin(pi/3); exactly, [3] = q^2 + 1 + q^-2 = 0 since q^2 is a cube root of 1
    let pi3 = std::f64::consts::PI / 3.0;
    let root: Vec<f64> = (1..7).map(|n| (n as f64 * pi3).sin() / pi3.sin()).collect();
    assert!(root.iter().all(|r| (r - r.round()).abs() < 1e-12) && root[2].abs() < 1e-12);
    println!("mistake: q = e^(i pi/3): [1..6] = {} -- in V(3), E v1 = F v2 = 0: span(v1, v2) is a submodule", join(&root.iter().map(|r| r.round() as i64).collect::<Vec<_>>()));
    let v1m = module(1, -1, true);
    assert!(!cas[..5].contains(&casimir(&v1m)[0][0]));
    println!("mistake: only V(n, +): V(1, -) has K = {}, Casimir {}, matching no V(n, +)", diag(&v1m.2), casimir(&v1m)[0][0]);
    println!("ALL CHECKS PASS");
}

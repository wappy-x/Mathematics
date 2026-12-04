// Jordan decomposition and unipotent groups -- the same check as the Python, in Rust.
// No crates.  Exact i128 fractions over Q (overflow stops the run), whole numbers mod p over
// F_p.  The split g = g_s g_u comes from Newton's iteration on the squarefree part of the
// characteristic polynomial: no eigenvalues are looked up or guessed.
#[derive(Clone, Copy, PartialEq)]
struct Q { n: i128, d: i128 }
fn gcd(a: i128, b: i128) -> i128 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn q(n: i128, d: i128) -> Q { let g = gcd(n, d) * d.signum(); Q { n: n / g, d: d / g } }
fn add(a: Q, b: Q) -> Q { q(a.n.checked_mul(b.d).unwrap() + b.n.checked_mul(a.d).unwrap(), a.d.checked_mul(b.d).unwrap()) }
fn mulq(a: Q, b: Q) -> Q { q(a.n.checked_mul(b.n).unwrap(), a.d.checked_mul(b.d).unwrap()) }
fn divq(a: Q, b: Q) -> Q { q(a.n.checked_mul(b.d).unwrap(), a.d.checked_mul(b.n).unwrap()) }
fn fs(a: Q) -> String { if a.d == 1 { format!("{}", a.n) } else { format!("{}/{}", a.n, a.d) } }
fn z(n: i128) -> Q { q(n, 1) }
type M = Vec<Vec<Q>>;
type I = Vec<Vec<i64>>;
fn mat(m: &M) -> String { format!("[{}]", m.iter().map(|r| format!("[{}]", r.iter().map(|x| fs(*x)).collect::<Vec<_>>().join(", "))).collect::<Vec<_>>().join(", ")) }
fn row(r: &[i64]) -> String { format!("[{}]", r.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(", ")) }
fn mati(m: &I) -> String { format!("[{}]", m.iter().map(|r| row(r)).collect::<Vec<_>>().join(", ")) }
fn mm(rows: &[&[i128]]) -> M { rows.iter().map(|r| r.iter().map(|&x| z(x)).collect()).collect() }
fn eye(n: usize) -> M { (0..n).map(|i| (0..n).map(|j| z((i == j) as i128)).collect()).collect() }
fn eyei(n: usize) -> I { (0..n).map(|i| (0..n).map(|j| (i == j) as i64).collect()).collect() }
fn mul(a: &M, b: &M) -> M { (0..a.len()).map(|i| (0..b[0].len()).map(|j| (0..b.len()).fold(z(0), |s, k| add(s, mulq(a[i][k], b[k][j])))).collect()).collect() }
fn muli(a: &I, b: &I, p: i64) -> I { (0..a.len()).map(|i| (0..b[0].len()).map(|j| (0..b.len()).map(|k| a[i][k] * b[k][j]).sum::<i64>().rem_euclid(p)).collect()).collect() }
fn lin(a: &M, b: &M, c: Q) -> M { a.iter().zip(b).map(|(r, s)| r.iter().zip(s).map(|(x, y)| add(*x, mulq(c, *y))).collect()).collect() }
fn mpow(a: &M, k: usize) -> M { let mut r = eye(a.len()); for _ in 0..k { r = mul(&r, a) } r }
fn mpowi(a: &I, k: usize, p: i64) -> I { let mut r = eyei(a.len()); for _ in 0..k { r = muli(&r, a, p) } r }
fn order(a: &I, p: i64) -> usize { (1..50).find(|&k| mpowi(a, k, p) == eyei(a.len())).unwrap() }
fn zero(m: &M) -> bool { m.iter().all(|r| r.iter().all(|x| x.n == 0)) }
fn inv(a: &M) -> M {                                   // Gauss-Jordan over Q
    let n = a.len();
    let mut m: M = a.iter().zip(eye(n)).map(|(r, e)| r.iter().cloned().chain(e).collect()).collect();
    for c in 0..n {
        let piv = (c..n).find(|&i| m[i][c].n != 0).unwrap();
        m.swap(c, piv);
        let pv = m[c][c]; m[c] = m[c].iter().map(|x| divq(*x, pv)).collect();
        for i in 0..n { if i != c { let f = m[i][c]; let rc = m[c].clone(); m[i] = m[i].iter().zip(rc).map(|(x, y)| add(*x, mulq(z(-1), mulq(f, y)))).collect() } }
    }
    m.iter().map(|r| r[n..].to_vec()).collect()
}
fn charpoly(a: &M) -> Vec<Q> {                         // Faddeev-LeVerrier; coefficients, top first
    let (n, mut c) = (a.len(), vec![z(1)]);
    let mut m = vec![vec![z(0); n]; n];
    for k in 1..=n { m = lin(&mul(a, &m), &eye(n), c[c.len() - 1]); let am = mul(a, &m); c.push(divq((0..n).fold(z(0), |s, i| add(s, am[i][i])), z(-(k as i128)))); }
    c
}
fn pdivmod(a: &[Q], b: &[Q]) -> (Vec<Q>, Vec<Q>) {      // quotient and remainder, leading zeros dropped
    let (mut a, mut qt) = (a.to_vec(), vec![]);
    while a.len() >= b.len() {
        let f = divq(a[0], b[0]); qt.push(f); a = (1..a.len()).map(|i| add(a[i], mulq(z(-1), mulq(f, if i < b.len() { b[i] } else { z(0) })))).collect();
    }
    while !a.is_empty() && a[0].n == 0 { a.remove(0); }
    (qt, a)
}
fn pgcd(a: &[Q], b: &[Q]) -> Vec<Q> {                   // monic greatest common divisor
    let (mut a, mut b) = (a.to_vec(), b.to_vec());
    while !b.is_empty() { let r = pdivmod(&a, &b).1; a = b; b = r; }
    a.iter().map(|x| divq(*x, a[0])).collect()
}
fn deriv(a: &[Q]) -> Vec<Q> { (0..a.len() - 1).map(|i| mulq(a[i], z((a.len() - 1 - i) as i128))).collect() }
fn peval(c: &[Q], a: &M) -> M {                         // Horner, with a square matrix for t
    c.iter().fold(vec![vec![z(0); a.len()]; a.len()], |r, x| lin(&mul(&r, a), &eye(a.len()), *x))
}
fn ptxt(c: &[Q]) -> String {                            // t^2 - 4t + 4, leading term first
    let mut out = String::new();
    for (i, x) in c.iter().enumerate() {
        let (e, a) = (c.len() - 1 - i, Q { n: x.n.abs(), d: x.d });
        if x.n == 0 { continue }
        let body = format!("{}{}{}", if a.n == 1 && a.d == 1 && e > 0 { String::new() } else { fs(a) }, if e > 0 { "t" } else { "" }, if e > 1 { format!("^{}", e) } else { String::new() });
        out += &if out.is_empty() { format!("{}{}", if x.n < 0 { "-" } else { "" }, body) } else { format!("{}{}", if x.n < 0 { " - " } else { " + " }, body) };
    }
    out
}
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn split(a: &M) -> (M, M, Vec<Q>, Vec<Q>, usize) {     // Newton: s <- s - p(s) p'(s)^-1
    let chi = charpoly(a);
    let p = pdivmod(&chi, &pgcd(&chi, &deriv(&chi))).0;
    let (mut s, mut steps) = (a.clone(), 0);
    while !zero(&peval(&p, &s)) { s = lin(&s, &mul(&peval(&p, &s), &inv(&peval(&deriv(&p), &s))), z(-1)); steps += 1; assert!(steps <= 12, "no convergence"); }
    (s.clone(), mul(&inv(&s), a), chi, p, steps)
}
fn unip(u: &M) -> bool { zero(&mpow(&lin(u, &eye(u.len()), z(-1)), u.len())) }
fn rep(a: &M) -> M {                                    // a faithful 3-dim representation: P (a + det a) P^-1
    let (pm, d) = (mm(&[&[1, 0, 1], &[0, 1, 1], &[0, 0, 1]]), add(mulq(a[0][0], a[1][1]), mulq(z(-1), mulq(a[0][1], a[1][0]))));
    let b = vec![vec![a[0][0], a[0][1], z(0)], vec![a[1][0], a[1][1], z(0)], vec![z(0), z(0), d]];
    mul(&mul(&pm, &b), &inv(&pm))
}
fn sym2(a: &M) -> M {                                   // the action on x^2, xy, y^2
    let (x, y, zz, w) = (a[0][0], a[0][1], a[1][0], a[1][1]);
    vec![vec![mulq(x, x), mulq(x, y), mulq(y, y)], vec![mulq(z(2), mulq(x, zz)), add(mulq(x, w), mulq(y, zz)), mulq(z(2), mulq(y, w))], vec![mulq(zz, zz), mulq(zz, w), mulq(w, w)]]
}
fn inv2(a: &I) -> I {                                   // inverse over F_2, by search
    (0..512).map(|c: i64| (0..3).map(|i| (0..3).map(|j| (c >> (8 - 3 * i - j)) & 1).collect()).collect::<I>()).find(|m| muli(m, a, 2) == eyei(3)).unwrap()
}
fn main() {
    let g = mm(&[&[2, 1], &[0, 2]]);
    let (gs, gu, chi, p, _) = split(&g);
    println!("g = {}; characteristic polynomial {}; squarefree part {}", mat(&g), ptxt(&chi), ptxt(&p));
    println!("g_s = {}, g_u = {}, g_n = g - g_s = {}", mat(&gs), mat(&gu), mat(&lin(&g, &gs, z(-1))));
    println!("g_s g_u = {}, g_u g_s = {}; g_u unipotent: {}", mat(&mul(&gs, &gu)), mat(&mul(&gu, &gs)), yn(unip(&gu)));
    assert!(gs == mm(&[&[2, 0], &[0, 2]]) && gu == vec![vec![z(1), q(1, 2)], vec![z(0), z(1)]] && mul(&gs, &gu) == g && mul(&gu, &gs) == g);
    println!("g^10 = {} = 1024 x {}", mat(&mpow(&g, 10)), mat(&mpow(&gu, 10)));
    assert!(mpow(&g, 10) == mm(&[&[1024, 5120], &[0, 1024]]));
    let r = rep(&g); let (rs, ru, chir, pr, str_) = split(&r);
    let fr = peval(&[q(1, 2), z(-2), z(4)], &r);         // f(t) = 2 + (t - 2)^2 / 2, by hand
    println!("rep(g) = {}; characteristic polynomial {}; squarefree part {}", mat(&r), ptxt(&chir), ptxt(&pr));
    println!("Newton steps: {}; rep(g)_s = {}; rep(g)_u = {}", str_, mat(&rs), mat(&ru));
    println!("f(rep(g)) = rep(g)_s: {}; rep(g_s) = rep(g)_s: {}; rep(g_u) = rep(g)_u: {}", yn(fr == rs), yn(rep(&gs) == rs), yn(rep(&gu) == ru));
    assert!(fr == rs && rep(&gs) == rs && rep(&gu) == ru && unip(&ru) && mul(&rs, &ru) == mul(&ru, &rs) && str_ == 1);
    let s = sym2(&g); let (ss, su, _, _, _) = split(&s);
    println!("Sym2(g) = {}; its split: {} times {}", mat(&s), mat(&ss), mat(&su));
    println!("Sym2(g_s) = its g_s: {}; Sym2(g_u) = its g_u: {}; det g = {} = 4 x 1", yn(sym2(&gs) == ss), yn(sym2(&gu) == su), fs(mulq(g[0][0], g[1][1])));
    let lo = mm(&[&[1, 0], &[1, 1]]); assert!(sym2(&gs) == ss && sym2(&gu) == su && sym2(&mul(&g, &lo)) == mul(&s, &sym2(&lo)));
    let (h, d) = (mm(&[&[1, 1], &[0, 2]]), mm(&[&[1, 0], &[0, 2]]));
    let (hs, hu, _, _, _) = split(&h); let du = mul(&inv(&d), &h);
    println!("h = {}: h_s = {}, h_u = {}; diagonal guess d u = {}, u d = {}", mat(&h), mat(&hs), mat(&hu), mat(&mul(&d, &du)), mat(&mul(&du, &d)));
    assert!(hs == h && hu == eye(2) && mul(&d, &du) != mul(&du, &d));
    let (s2, u2) = (mm(&[&[1, 1], &[-2, 2]]), mm(&[&[1, 0], &[1, 1]]));
    println!("non-commuting split s' u' = {}: trace s' = {}, u' s' = {}", mat(&mul(&s2, &u2)), fs(add(s2[0][0], s2[1][1])), mat(&mul(&u2, &s2)));
    assert!(mul(&s2, &u2) == g && unip(&u2) && split(&s2).0 == s2 && mul(&u2, &s2) != g);
    let (a, b) = (mm(&[&[1, 1], &[0, 1]]), mm(&[&[1, 0], &[1, 1]])); let ab = mul(&a, &b);
    let st: M = lin(&a, &eye(2), z(-1)).into_iter().chain(lin(&b, &eye(2), z(-1))).collect();   // a - I over b - I
    let rk = if st.iter().any(|r| st.iter().any(|t| add(mulq(r[0], t[1]), mulq(z(-1), mulq(r[1], t[0]))).n != 0)) { 2 } else if zero(&st) { 0 } else { 1 };
    println!("a b = {}, trace {}; unipotent: {}; common fixed space dimension {}", mat(&ab), fs(add(ab[0][0], ab[1][1])), yn(unip(&ab)), 2 - rk);
    assert!(!unip(&ab) && rk == 2);
    let ordp: Vec<usize> = [2, 3, 5, 7].iter().map(|&p| order(&vec![vec![1, 1], vec![0, 1]], p)).collect();
    println!("over F_2, F_3, F_5, F_7: [[1, 1], [0, 1]] has order {}, {}, {}, {}", ordp[0], ordp[1], ordp[2], ordp[3]);
    assert!(ordp == vec![2, 3, 5, 7]);
    let g3: I = vec![vec![2, 1], vec![0, 2]]; let o = order(&g3, 3);
    println!("over F_3: g has order {}; g^3 = {}, g^4 = {}", o, mati(&mpowi(&g3, 3, 3)), mati(&mpowi(&g3, 4, 3)));
    assert!(o == 6 && mpowi(&g3, 3, 3) == vec![vec![2, 0], vec![0, 2]] && mpowi(&g3, 4, 3) == vec![vec![1, 2], vec![0, 1]]);
    let all: Vec<I> = (0..81).map(|c: i64| vec![vec![c / 27, c / 9 % 3], vec![c / 3 % 3, c % 3]]).collect();
    let gl: Vec<I> = all.into_iter().filter(|m| (m[0][0] * m[1][1] - m[0][1] * m[1][0]).rem_euclid(3) != 0).collect();
    let ss3: Vec<&I> = gl.iter().filter(|m| (m[0][1] == 0 && m[1][0] == 0 && m[0][0] == m[1][1]) || ((m[0][0] + m[1][1]).pow(2) - 4 * (m[0][0] * m[1][1] - m[0][1] * m[1][0])).rem_euclid(3) != 0).collect();
    let uu: Vec<&I> = gl.iter().filter(|m| { let n: I = vec![vec![m[0][0] - 1, m[0][1]], vec![m[1][0], m[1][1] - 1]]; muli(&n, &n, 3) == vec![vec![0, 0], vec![0, 0]] }).collect();
    let pairs: Vec<usize> = gl.iter().map(|m| ss3.iter().map(|s| uu.iter().filter(|u| muli(s, u, 3) == *m && muli(u, s, 3) == *m).count()).sum()).collect();
    let neither = gl.iter().filter(|m| !ss3.contains(m) && !uu.contains(m)).count();
    println!("GL_2(F_3): {} elements, {} semisimple, {} unipotent, {} neither", gl.len(), ss3.len(), uu.len(), neither);
    let (oks, oku) = (gl.iter().all(|m| (order(m, 3) % 3 != 0) == ss3.contains(&m)), gl.iter().all(|m| [1, 3, 9].contains(&order(m, 3)) == uu.contains(&m)));
    println!("exactly one split for each element: {}; semisimple = order prime to 3: {}", yn(pairs.iter().all(|&c| c == 1)), yn(oks));
    let nb = (uu.iter().filter(|m| m[1][0] == 0).count(), gl.iter().filter(|m| m[1][0] == 0).count()); println!("unipotent = order a power of 3: {}; unipotent members of B: {} of {}", yn(oku), nb.0, nb.1);
    assert!(gl.len() == 48 && ss3.len() == 32 && uu.len() == 9 && pairs.iter().all(|&c| c == 1) && oks && oku && nb == (3, 12));
    let un: Vec<I> = (0..8).map(|c: i64| vec![vec![1, c >> 2 & 1, c >> 1 & 1], vec![0, 1, c & 1], vec![0, 0, 1]]).collect();
    let mut ords: Vec<usize> = un.iter().map(|m| order(m, 2)).collect(); ords.sort();
    let cent = un.iter().filter(|m| un.iter().all(|n| muli(m, n, 2) == muli(n, m, 2))).count();
    let ab2 = muli(&un[4], &un[1], 2); let comm = muli(&ab2, &ab2, 2);   // I + E12, I + E23: own inverses
    println!("U_3(F_2): {} elements, orders [{}], centre {}, commutator of I + E12 and I + E23 = {}", un.len(), ords.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(", "), cent, mati(&comm));
    assert!(ords == vec![1, 2, 2, 2, 2, 2, 4, 4] && cent == 2 && comm == vec![vec![1, 0, 1], vec![0, 1, 0], vec![0, 0, 1]]);
    let qm: I = vec![vec![0, 1, 1], vec![1, 0, 1], vec![1, 1, 1]];
    let vecs: Vec<Vec<i64>> = (1..8).map(|c: i64| vec![c >> 2 & 1, c >> 1 & 1, c & 1]).collect();
    let col = |v: &Vec<i64>| -> I { v.iter().map(|&x| vec![x]).collect() };
    let g2: Vec<I> = un.iter().map(|m| muli(&muli(&qm, m, 2), &inv2(&qm), 2)).collect();   // U_3(F_2) in a hidden basis
    let v1: Vec<Vec<i64>> = vecs.iter().filter(|v| g2.iter().all(|m| muli(m, &col(v), 2) == col(v))).cloned().collect();
    let plus = |v: &Vec<i64>, w: &Vec<i64>| -> Vec<i64> { v.iter().zip(w).map(|(x, y)| (x + y) % 2).collect() };
    let v2: Vec<Vec<i64>> = vecs.iter().filter(|v| **v != v1[0] && g2.iter().all(|m| { let gv = muli(m, &col(v), 2); gv == col(v) || gv == col(&plus(v, &v1[0])) })).cloned().collect();
    let v3 = vecs.iter().find(|v| !v1.contains(v) && !v2.contains(v) && **v != plus(&v1[0], &v2[0])).unwrap().clone();
    let p3: I = (0..3).map(|i| vec![v1[0][i], v2[0][i], v3[i]]).collect();
    let p3i = inv2(&p3);
    let tri = g2.iter().all(|m| { let t = muli(&muli(&p3i, m, 2), &p3, 2); t[1][0] == 0 && t[2][0] == 0 && t[2][1] == 0 && t[0][0] == 1 && t[1][1] == 1 && t[2][2] == 1 });
    println!("conjugated group: fixed vectors [{}], second flag vectors [{}]; basis v1, v2, v3 = {}, {}, {}", v1.iter().map(|v| row(v)).collect::<Vec<_>>().join(", "), v2.iter().map(|v| row(v)).collect::<Vec<_>>().join(", "), row(&v1[0]), row(&v2[0]), row(&v3));
    println!("in that basis every member is upper unitriangular: {}", yn(tri));
    assert!(v1.len() == 1 && tri && v1[0] == vec![0, 1, 1] && v1[0] == qm.iter().map(|r| r[0]).collect::<Vec<i64>>());   // where qm sends e1
    let u5 = mm(&[&[1, 1, 0], &[0, 1, 1], &[0, 0, 1]]); let x = lin(&u5, &eye(3), z(-1));
    let logu = lin(&x, &mul(&x, &x), q(-1, 2));          // log(I + X) = X - X^2/2 when X^3 = 0
    let l = vec![vec![z(0), z(1), q(-1, 2)], vec![z(0), z(0), z(1)], vec![z(0), z(0), z(0)]];
    let back = lin(&lin(&eye(3), &logu, z(1)), &mul(&logu, &logu), q(1, 2));
    println!("log {} = {}; exp of it gives the matrix back: {}", mat(&u5), mat(&logu), yn(back == u5));
    assert!(logu == l && lin(&lin(&eye(3), &l, z(1)), &mul(&l, &l), q(1, 2)) == u5);
    println!("ALL CHECKS PASS");
}

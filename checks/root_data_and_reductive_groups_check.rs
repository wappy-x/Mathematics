// Root data -- the same check as the Python, in Rust.  No crates.
// Exact arithmetic: an i128 fraction for torus points (overflow stops the run),
// whole numbers for the lattices, whole numbers mod q for the finite-field counts.
use std::collections::HashSet;

#[derive(Clone, Copy, PartialEq, Debug)]
struct Q { n: i128, d: i128 }
fn g128(a: i128, b: i128) -> i128 { if b == 0 { a.abs() } else { g128(b, a % b) } }
fn q(n: i128, d: i128) -> Q { let g = g128(n, d) * d.signum(); Q { n: n / g, d: d / g } }
fn qi(n: i128) -> Q { Q { n, d: 1 } }  fn qinv(a: Q) -> Q { q(a.d, a.n) }
fn qmul(a: Q, b: Q) -> Q { q(a.n.checked_mul(b.n).unwrap(), a.d.checked_mul(b.d).unwrap()) }
fn qadd(a: Q, b: Q) -> Q { q(a.n.checked_mul(b.d).unwrap() + b.n.checked_mul(a.d).unwrap(), a.d.checked_mul(b.d).unwrap()) }
fn qpow(a: Q, e: i64) -> Q { let mut r = qi(1); for _ in 0..e.abs() { r = qmul(r, a); } if e < 0 { qinv(r) } else { r } }
type M = Vec<Vec<Q>>;
fn mmul(a: &M, b: &M) -> M {
    (0..a.len()).map(|i| (0..b[0].len()).map(|j| (0..b.len()).fold(qi(0), |s, k| qadd(s, qmul(a[i][k], b[k][j])))).collect()).collect()
}
fn unit(n: usize, i: usize, j: usize) -> M { (0..n).map(|r| (0..n).map(|c| qi(((r, c) == (i, j)) as i128)).collect()).collect() }
fn diag(d: &[Q]) -> M { (0..d.len()).map(|i| (0..d.len()).map(|j| if i == j { d[i] } else { qi(0) }).collect()).collect() }
fn sub(a: &M, b: &M) -> M { a.iter().zip(b).map(|(r, s)| r.iter().zip(s).map(|(x, y)| qadd(*x, qmul(qi(-1), *y))).collect()).collect() }
fn scale(a: &M, c: Q) -> M { a.iter().map(|r| r.iter().map(|x| qmul(*x, c)).collect()).collect() }
fn expo(c: Q, primes: &[i128]) -> Vec<i64> {
    primes.iter().map(|&p| { let (mut m, mut num, mut den) = (0i64, c.n, c.d);
        while num % p == 0 { num /= p; m += 1; } while den % p == 0 { den /= p; m -= 1; } m }).collect()
}
fn e2(x: Q) -> i64 { expo(x, &[2])[0] }  type V = Vec<i64>;
fn dot(x: &[i64], y: &[i64]) -> i64 { x.iter().zip(y).map(|(a, b)| a * b).sum() }
fn refl(x: &[i64], a: &[i64], av: &[i64]) -> V { let k = dot(x, av); x.iter().zip(a).map(|(xi, ai)| xi - k * ai).collect() } // s_a(x) = x - <x, a^v> a
fn offdiag(n: usize) -> Vec<(usize, usize)> { let mut v = vec![]; for i in 0..n { for j in 0..n { if i != j { v.push((i, j)); } } } v }
fn fmt(v: &[i64]) -> String { if v.len() == 1 { v[0].to_string() } else { format!("({})", v.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(", ")) } }
struct G { t: Vec<Q>, ps: Vec<i128>, pos: Vec<(usize, usize)>, coread: fn(&[Q]) -> V }
fn co_sl2(d: &[Q]) -> V { vec![e2(d[0])] }  fn co_pgl2(d: &[Q]) -> V { vec![e2(qmul(d[0], qinv(d[1])))] }
fn co_slgm(d: &[Q]) -> V { vec![e2(d[0]), e2(d[2])] }  fn co_gl(d: &[Q]) -> V { d.iter().map(|x| e2(*x)).collect() }
fn group(name: &str) -> G {
    match name {
        "SL_2" => G { t: vec![qi(2), q(1, 2)], ps: vec![2], pos: offdiag(2), coread: co_sl2 },
        "PGL_2" => G { t: vec![qi(2), qi(1)], ps: vec![2], pos: offdiag(2), coread: co_pgl2 },
        "SL_2 x G_m" => G { t: vec![qi(2), q(1, 2), qi(3)], ps: vec![2, 3], pos: offdiag(2), coread: co_slgm },
        "B in GL_2" => G { t: vec![qi(2), qi(3)], ps: vec![2, 3], pos: vec![(0, 1)], coread: co_gl },
        _ => { let n: usize = name[3..].parse().unwrap(); let p = [2i128, 3, 5, 7][..n].to_vec();
               G { t: p.iter().map(|&x| qi(x)).collect(), ps: p, pos: offdiag(n), coread: co_gl } }
    }
}
fn datum(name: &str) -> (Vec<V>, Vec<V>) { // roots and coroots, read off matrices
    let g = group(name); let n = g.t.len(); let (mut r, mut rv) = (vec![], vec![]);
    for &(i, j) in &g.pos {
        let (e, f) = (unit(n, i, j), unit(n, j, i));
        let ad = mmul(&mmul(&diag(&g.t), &e), &diag(&g.t.iter().map(|x| qinv(*x)).collect::<Vec<_>>())); // Ad(t) E_ij = c E_ij
        let c = ad[i][j];
        assert!(ad == scale(&e, c));
        let mut s = vec![qi(1); n]; s[i] = qi(2); s[j] = q(1, 2); // the root's SL_2 sends diag(2, 1/2) here
        r.push(expo(c, &g.ps)); rv.push((g.coread)(&s));
        let ad2 = mmul(&mmul(&diag(&s), &e), &diag(&s.iter().map(|x| qinv(*x)).collect::<Vec<_>>()));
        assert!(ad2[i][j] == qpow(qi(2), dot(r.last().unwrap(), rv.last().unwrap()))); // root on its coroot
        let h = sub(&mmul(&e, &f), &mmul(&f, &e)); // Lie bracket road: h = [e, f], [h, e] = 2e
        assert!(sub(&mmul(&h, &e), &mmul(&e, &h)) == scale(&e, qi(dot(r.last().unwrap(), rv.last().unwrap()) as i128)));
    }
    (r, rv) }
fn stable(r: &[V], rv: &[V]) -> bool { r.iter().zip(rv).all(|(a, av)| r.iter().zip(rv).all(|(b, bv)| r.contains(&refl(b, a, av)) && rv.contains(&refl(bv, av, a)))) }
fn weyl(r: &[V], rv: &[V], n: usize) -> usize { // closure of the reflections; a map is the list of basis images
    let basis: Vec<V> = (0..n).map(|m| (0..n).map(|k| (k == m) as i64).collect()).collect();
    let gens: Vec<Vec<V>> = r.iter().zip(rv).map(|(a, av)| basis.iter().map(|b| refl(b, a, av)).collect()).collect();
    let mut seen: HashSet<Vec<V>> = HashSet::new(); seen.insert(basis.clone()); let mut todo = vec![basis];
    while let Some(f) = todo.pop() {
        for g in &gens {
            let h: Vec<V> = (0..n).map(|m| (0..n).map(|l| (0..n).map(|k| f[m][k] * g[k][l]).sum()).collect()).collect();
            if seen.insert(h.clone()) { todo.push(h); }
        }
    }
    seen.len() }
fn det(m: &[V]) -> i64 {
    if m.len() == 1 { return m[0][0]; } (0..m.len()).map(|j| { let minor: Vec<V> = m[1..].iter().map(|r| [&r[..j], &r[j + 1..]].concat()).collect();
        (if j % 2 == 0 { 1 } else { -1 }) * m[0][j] * det(&minor) }).sum()
}
fn normaliser_count(n: usize, t: &[i64]) -> usize { // 0/1 invertible P with P t P^-1 diagonal
    (0..1u32 << (n * n)).filter(|bits| {
        let p: Vec<V> = (0..n).map(|r| (0..n).map(|c| ((bits >> (n * n - 1 - (r * n + c))) & 1) as i64).collect()).collect();
        det(&p) != 0 && (0..n).all(|r| (0..n).all(|a| (0..n).all(|b| p[r][a] * p[r][b] * t[b] == p[r][b] * p[r][a] * t[a])))
    }).count()
}
fn combos(m: usize, r: usize) -> Vec<Vec<usize>> {
    if r == 0 { return vec![vec![]]; } (r - 1..m).flat_map(|last| combos(last, r - 1).into_iter().map(move |mut c| { c.push(last); c })).collect()
}
fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn quotient(vecs: &[V], n: usize) -> (u32, i64) { // Z^n / span(vecs): (free rank, torsion size), by gcds of minors
    for r in (1..=n.min(vecs.len())).rev() {
        let mut g = 0;
        for rows in combos(vecs.len(), r) { for cols in combos(n, r) {
            g = gcd(g, det(&rows.iter().map(|&i| cols.iter().map(|&c| vecs[i][c]).collect()).collect::<Vec<V>>())); } }
        if g != 0 { return ((n - r) as u32, g); }
    } (n as u32, 1) }
fn qfmt(fd: (u32, i64)) -> String {
    let mut parts = vec![]; if fd.0 == 1 { parts.push("Z".to_string()) } else if fd.0 > 1 { parts.push(format!("Z^{}", fd.0)) }
    if fd.1 > 1 { parts.push(format!("Z/{}", fd.1)) } if parts.is_empty() { "0".to_string() } else { parts.join(" + ") }
}
type E = [i64; 4];  fn mul(g: &E, h: &E, q: i64) -> E { [(g[0] * h[0] + g[1] * h[2]) % q, (g[0] * h[1] + g[1] * h[3]) % q, (g[2] * h[0] + g[3] * h[2]) % q, (g[2] * h[1] + g[3] * h[3]) % q] }
fn pred(fd: (u32, i64), q: i64) -> i64 { (q - 1).pow(fd.0) * gcd(fd.1, q - 1) }
fn main() {
    let names = ["SL_2", "PGL_2", "GL_2", "GL_3", "GL_4", "SL_2 x G_m", "B in GL_2"];
    let d: std::collections::HashMap<&str, (Vec<V>, Vec<V>)> = names.iter().map(|&nm| (nm, datum(nm))).collect();
    for name in &names[..6] {
        let (r, rv) = &d[name]; let n = r[0].len();
        assert!(r.iter().zip(rv).all(|(a, av)| dot(a, av) == 2) && stable(r, rv) && r.iter().all(|a| !r.contains(&a.iter().map(|x| 2 * x).collect::<V>())));
        let w = weyl(r, rv, n);
        let roots = if r.len() <= 2 { format!("{}; coroots {}", r.iter().map(|v| fmt(v)).collect::<Vec<_>>().join(", "), rv.iter().map(|v| fmt(v)).collect::<Vec<_>>().join(", ")) }
                    else { format!("{}, e.g. {}; coroots equal to the roots", r.len(), fmt(&r[0])) };
        println!("{}: roots {}; pairings 2; reflection-stable; reduced; |W| = {}", name, roots, w);
        if name.starts_with("GL") {
            let fact: usize = (1..=n).product(); let t: Vec<i64> = [2, 3, 5, 7][..n].to_vec();
            assert!(w == fact && (n > 3 || normaliser_count(n, &t) == w) && r == rv);
        }
    }
    let keys = ["SL_2", "PGL_2", "GL_2", "SL_2 x G_m"]; let mut inv = std::collections::HashMap::new();
    for name in ["SL_2", "PGL_2", "GL_2", "GL_3", "SL_2 x G_m"] {
        let (r, rv) = &d[name]; let iv = (quotient(r, r[0].len()), quotient(rv, r[0].len())); inv.insert(name, iv);
        println!("{}: X/ZR = {} (centre), X_*/ZR^v = {} (fundamental group)", name, qfmt(iv.0), qfmt(iv.1));
    }
    assert!(inv["SL_2"] == ((0, 2), (0, 1)) && inv["PGL_2"] == ((0, 1), (0, 2)) && inv["GL_2"] == ((1, 1), (1, 1)));
    // finite instances over F_q: brute-force centres against (q - 1)^f * gcd(d, q - 1) for X/ZR = Z^f + Z/d
    let (mut c3, mut orders) = (vec![], vec![]);
    for q in [3i64, 5] {
        let mut gl: Vec<E> = vec![];
        for a in 0..q { for b in 0..q { for c in 0..q { for e in 0..q { if (a * e - b * c).rem_euclid(q) != 0 { gl.push([a, b, c, e]); } } } } }
        let sl: Vec<E> = gl.iter().cloned().filter(|g| (g[0] * g[3] - g[1] * g[2]).rem_euclid(q) == 1).collect();
        let zs = sl.iter().filter(|g| sl.iter().all(|h| mul(g, h, q) == mul(h, g, q))).count() as i64;
        let zg = gl.iter().filter(|g| gl.iter().all(|h| mul(g, h, q) == mul(h, g, q))).count() as i64;
        let zp = gl.iter().filter(|g| gl.iter().all(|h| (1..q).any(|c| mul(g, h, q) == mul(h, g, q).map(|x| c * x % q)))).count() as i64 / (q - 1);
        let got = vec![zs, zp, zg, zs * (q - 1)]; let want: Vec<i64> = keys.iter().map(|k| pred(inv[k].0, q)).collect();
        assert!(got == want);
        println!("centres over F_{}: SL_2 {}, PGL_2 {}, GL_2 {}, SL_2 x G_m {} (predicted {:?})", q, got[0], got[1], got[2], got[3], want);
        if q == 3 {
            orders = vec![sl.len() as i64, gl.len() as i64 / (q - 1), gl.len() as i64, sl.len() as i64 * (q - 1)]; c3 = got;
            let kern = sl.iter().filter(|g| g[1] == 0 && g[2] == 0 && g[0] == g[3]).count() as i64;
            println!("orders over F_3: SL_2 {}, PGL_2 {}, GL_2 {}, SL_2 x G_m {}", orders[0], orders[1], orders[2], orders[3]);
            println!("SL_2(F_3) -> PGL_2(F_3): kernel {}, image {} of {}", kern, sl.len() as i64 / kern, orders[1]);
            assert!(kern == (inv["PGL_2"].1).1 / (inv["SL_2"].1).1 && orders == vec![24, 24, 48, 48]);
        }
    }
    let p7: Vec<i64> = keys.iter().map(|k| pred(inv[k].0, 7)).collect();
    println!("predicted centres over F_7: SL_2 {}, PGL_2 {}, GL_2 {}, SL_2 x G_m {}", p7[0], p7[1], p7[2], p7[3]);
    // every rank-1 root datum with a root, by search: X = Z, root a, coroot b
    let mut rank1 = vec![];
    for a in -12i64..13 { for b in -12i64..13 { if a != 0 && b != 0 && a * b == 2 && [a, -a].iter().all(|&x| { let y = refl(&[x], &[a], &[b])[0]; y == a || y == -a }) { rank1.push(vec![a, b]); } } }
    assert!(rank1 == vec![vec![-2, -1], vec![-1, -2], vec![1, 2], vec![2, 1]] && (d["SL_2"].0[0][0], d["SL_2"].1[0][0], d["PGL_2"].0[0][0], d["PGL_2"].1[0][0]) == (2, 1, 1, 2));
    println!("rank-1 data (root, coroot), entries up to 12: {}", rank1.iter().map(|v| fmt(v)).collect::<Vec<_>>().join(" "));
    println!("up to sign: (2, 1) is SL_2, (1, 2) is PGL_2; with no root: G_m");
    let srt = |v: &Vec<V>| { let mut w = v.clone(); w.sort(); w };
    assert!(srt(&d["SL_2"].1) == srt(&d["PGL_2"].0) && srt(&d["SL_2"].0) == srt(&d["PGL_2"].1));
    assert!(["GL_2", "GL_3", "GL_4"].iter().all(|k| srt(&d[k].1) == srt(&d[k].0)));
    println!("dual of SL_2 is PGL_2; GL_2, GL_3, GL_4 self-dual; dual of SL_2 x G_m: roots {}, coroots {}", fmt(&d["SL_2 x G_m"].1[0]), fmt(&d["SL_2 x G_m"].0[0]));
    // the house example: the Weyl element s = [[0, 1], [1, 0]] of GL_2 acting on characters
    let s = vec![vec![qi(0), qi(1)], vec![qi(1), qi(0)]];
    let st = mmul(&mmul(&s, &diag(&group("GL_2").t)), &s); // s^-1 t s, a diagonal matrix
    for x in [vec![1i64, 0], vec![0, 1]] {
        let conj = expo(qmul(qpow(st[0][0], x[0]), qpow(st[1][1], x[1])), &[2, 3]);
        assert!(conj == refl(&x, &d["GL_2"].0[0], &d["GL_2"].1[0]));
        println!("house, s on X(GL_2): {} -> {} by conjugation and by the reflection", fmt(&x), fmt(&conj));
    }
    let (r, rv) = &d["B in GL_2"]; assert!(!stable(r, rv));
    println!("mistake 1, Borel B: roots {} only; s_a sends it to {}, not a root", fmt(&r[0]), fmt(&refl(&r[0], &r[0], &rv[0])));
    println!("mistake 2, SL_2 and PGL_2 over F_3: {} and {} members, centres {} and {}", orders[0], orders[1], c3[0], c3[1]);
    println!("mistake 3, GL_2 and SL_2 x G_m over F_3: {} and {} members, centres {} and {}", orders[2], orders[3], c3[2], c3[3]);
    let bad = refl(&[2], &[2], &[2]);
    assert!(dot(&[2], &[2]) != 2 && bad[0] != 2 && bad[0] != -2);
    println!("mistake 4, SL_2 root 2 with coroot 2: pairing {}, s_a(2) = {}, not a root", dot(&[2], &[2]), bad[0]);
    let (nr, nrv): (Vec<V>, Vec<V>) = (vec![vec![1], vec![-1], vec![2], vec![-2]], vec![vec![2], vec![-2], vec![1], vec![-1]]); // roots 1 and 2 together, coroots 2 and 1
    assert!(nr.iter().zip(&nrv).all(|(a, av)| dot(a, av) == 2) && stable(&nr, &nrv) && nr.iter().any(|a| nr.contains(&a.iter().map(|x| 2 * x).collect::<V>())));
    println!("mistake 5, roots {}; coroots {}: pairings 2, reflection-stable, but 2 = 2 x 1 is a root", nr.iter().map(|v| fmt(v)).collect::<Vec<_>>().join(", "), nrv.iter().map(|v| fmt(v)).collect::<Vec<_>>().join(", "));
    println!("ALL CHECKS PASS");
}

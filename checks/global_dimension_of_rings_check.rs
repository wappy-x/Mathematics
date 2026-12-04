// Global dimension -- the check behind the card.  Rust std only, no crates.
// Road 1: resolutions written out (Z/4, the triangular ring T, Z[x], the Weyl algebra).
// Road 2: Ext and Tor computed from them, Hom spaces solved as exact linear systems over Q, Koszul complexes by rank.
// Road 3: brute force on finite cases: Baer's test on Z/4, every left ideal of T over F_3, syzygies of (2, x).
use std::collections::{BTreeMap, BTreeSet};

#[derive(Clone, Copy, PartialEq, Debug)]
struct Q { n: i128, d: i128 }
fn gcd(a: i128, b: i128) -> i128 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn q(n: i128, d: i128) -> Q { let g = gcd(n, d).max(1); let s = if d < 0 { -1 } else { 1 }; Q { n: s * n / g, d: s * d / g } }
fn add(a: Q, b: Q) -> Q { q(a.n.checked_mul(b.d).unwrap() + b.n.checked_mul(a.d).unwrap(), a.d.checked_mul(b.d).unwrap()) }
fn mulq(a: Q, b: Q) -> Q { q(a.n.checked_mul(b.n).unwrap(), a.d.checked_mul(b.d).unwrap()) }
fn divq(a: Q, b: Q) -> Q { q(a.n.checked_mul(b.d).unwrap(), a.d.checked_mul(b.n).unwrap()) }
fn neg(a: Q) -> Q { Q { n: -a.n, d: a.d } }
const Z0: Q = Q { n: 0, d: 1 };
type Mat = Vec<Vec<Q>>;
type Module = Vec<Mat>;

fn nullspace(mut rows: Vec<Vec<Q>>, n: usize) -> Vec<Vec<Q>> {
    let mut piv = vec![]; let mut r = 0;
    for c in 0..n {
        let p = match (r..rows.len()).find(|&i| rows[i][c] != Z0) { Some(p) => p, None => continue };
        rows.swap(r, p); let lead = rows[r][c]; rows[r] = rows[r].iter().map(|&v| divq(v, lead)).collect();
        for i in 0..rows.len() {
            let f = rows[i][c];
            if i != r && f != Z0 { let rr = rows[r].clone(); for k in 0..n { rows[i][k] = add(rows[i][k], neg(mulq(f, rr[k]))); } }
        }
        piv.push(c); r += 1;
    }
    (0..n).filter(|c| !piv.contains(c)).map(|f| { let mut v = vec![Z0; n]; v[f] = q(1, 1); for (i, &c) in piv.iter().enumerate() { v[c] = neg(rows[i][f]); } v }).collect()
}
fn rank(vs: &Vec<Vec<Q>>) -> usize { if vs.is_empty() { 0 } else { vs.len() - nullspace((0..vs[0].len()).map(|i| vs.iter().map(|v| v[i]).collect()).collect(), vs.len()).len() } }
fn hom(m_: &Module, n_: &Module) -> Vec<Mat> { // X (dim N by dim M) with N(t) X = X M(t)
    let (m, k) = (m_[0].len(), n_[0].len()); let mut eqs = vec![];
    for t in 0..3 { for i in 0..k { for j in 0..m {
        let mut row = vec![Z0; k * m];
        for l in 0..k { row[l * m + j] = add(row[l * m + j], n_[t][i][l]); }
        for l in 0..m { row[i * m + l] = add(row[i * m + l], neg(m_[t][l][j])); }
        eqs.push(row);
    } } }
    nullspace(eqs, k * m).into_iter().map(|v| (0..k).map(|i| v[i * m..(i + 1) * m].to_vec()).collect()).collect()
}
fn mul(a: &Mat, b: &Mat) -> Mat { (0..a.len()).map(|i| (0..b[0].len()).map(|j| (0..b.len()).fold(Z0, |s, l| add(s, mulq(a[i][l], b[l][j])))).collect()).collect() }
fn flat(a: &Mat) -> Vec<Q> { a.iter().flatten().cloned().collect() }
fn md(rows: &[&[i128]]) -> Mat { rows.iter().map(|r| r.iter().map(|&v| q(v, 1)).collect()).collect() }
fn span(gens: &[[i64; 3]], p: i64) -> BTreeSet<[i64; 3]> { // all combinations of the vectors gens, mod p
    gens.iter().fold(BTreeSet::from([[0i64; 3]]), |s, g| s.iter().flat_map(|v| (0..p).map(move |c| [0, 1, 2].map(|i| (v[i] + c * g[i]) % p))).collect()) }
fn left(v: [i64; 3]) -> [[i64; 3]; 3] { [[v[0], v[1], 0], [0, v[2], 0], [0, 0, v[2]]] }
// M = U/W projective <=> e12 one-to-one on e22 M <=> e12 M and e22 M the same size, both computed by multiplying
fn isproj(u: &[[i64; 3]], w: &[[i64; 3]], p: i64) -> bool {
    let img = |t: usize| span(&u.iter().map(|&v| left(v)[t]).chain(w.iter().cloned()).collect::<Vec<_>>(), p).len(); img(1) == img(2) }
// Koszul complex of n generators: basis e_S for subsets S (bitmasks), d(e_S) = sum over j in S of (-1)^(place of j in S) g_j e_(S - j)
fn kd(n: u32, i: u32) -> Vec<(u32, u32, i128, usize)> { (0..1u32 << n).filter(|s| s.count_ones() == i).flat_map(|s| (0..n).filter(move |&j| s >> j & 1 == 1)
    .map(move |j| (s ^ 1 << j, s, if (s & ((1 << j) - 1)).count_ones() % 2 == 0 { 1 } else { -1 }, j as usize))).collect() }
fn act(i: usize, j: usize, mut p: Vec<i64>) -> Vec<i64> { // x^i d^j on the polynomial p (coefficient list)
    for _ in 0..j { p = (1..p.len()).map(|k| k as i64 * p[k]).collect(); if p.is_empty() { p = vec![0]; } }
    let mut out = vec![0; i]; out.extend(p); out
}
fn poly(p: &[i64]) -> String {
    let t: Vec<String> = p.iter().enumerate().filter(|(_, &c)| c != 0).map(|(k, c)| if k > 0 { format!("{}x^{}", c, k) } else { c.to_string() }).collect();
    if t.is_empty() { "0".to_string() } else { t.join(" + ") }
}
fn show(xs: &[usize]) -> String { format!("{{{}}}", xs.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(", ")) }

fn main() {
    // Z/4: resolve Z/2 by multiplication by 2 again and again; over Z/6 the same idea stops at once
    for (n, m) in [(4usize, 2usize), (6, 3)] {
        let ker: Vec<usize> = (0..n).filter(|a| m * a % n == 0).collect();
        let im: Vec<usize> = (0..n).map(|a| m * a % n).collect::<BTreeSet<_>>().into_iter().collect();
        println!("Z/{}: kernel of times {} = {}  image of times {} = {}", n, m, show(&ker), m, show(&im));
        assert!((ker == im) == (n == 4) && ker[1] * ker.len() == n);
    }
    // every step is the same map: Hom(times 2, Z/2) sends phi(1) = h to phi(2) = 2h; tensor with Z/2 sends a to 2a
    let dstar: Vec<usize> = (0..2).map(|h| 2 * h % 2).collect();
    let ext = dstar.iter().filter(|&&v| v == 0).count() / dstar.iter().collect::<BTreeSet<_>>().len();
    let tor = (0..2).filter(|a| 2 * a % 2 == 0).count() / (0..2).map(|a| 2 * a % 2).collect::<BTreeSet<_>>().len();
    println!("Z/4: for every n >= 1, Ext^n(Z/2, Z/2) has {} elements and Tor_n(Z/2, Z/2) has {}", ext, tor);
    assert!(ext == 2 && tor == 2);
    let sections: Vec<usize> = (0..4).filter(|t| 2 * t % 4 == 0 && t % 2 == 1).collect();
    println!("Z/4: maps Z/2 -> Z/4 splitting Z/4 -> Z/2: {}", sections.len());
    assert!(sections.is_empty());
    let phis: Vec<usize> = (0..4).filter(|u| 2 * u % 4 == 0).collect();
    let ext_ok = phis.iter().filter(|&&u| (0..4).any(|r| 2 * r % 4 == u)).count();
    println!("Z/4: Baer test, maps {{0, 2}} -> Z/4 that extend: {} of {}", ext_ok, phis.len());
    assert!(ext_ok == phis.len() && ext_ok == 2);
    let ideals: Vec<Vec<usize>> = vec![vec![0], vec![0, 2], vec![0, 1, 2, 3]];
    let primes: Vec<&Vec<usize>> = ideals.iter().filter(|i| i.len() < 4 && (0..4).all(|a| (0..4).all(|b|
        !i.contains(&(a * b % 4)) || i.contains(&a) || i.contains(&b)))).collect();
    println!("Z/4: prime ideals: {}  Krull dimension 0, global dimension infinite", primes.len());
    assert!(primes.len() == 1 && *primes[0] == vec![0, 2]);
    // over Z/4: cover Z/m by Z/4, keep the kernel (a copy of Z/(4/m)), repeat; stop when one-to-one, and a repeat cycles forever
    let pd4 = |mut m: usize| { let mut seen = vec![]; while m != 4 && !seen.contains(&m) { seen.push(m); m = (0..4).filter(|a| a % m == 0).count(); } if m == 4 { seen.len().to_string() } else { "infinite".to_string() } };
    println!("Z/4: projective dimension by repeated covers: Z/4 {}  Z/2 {}  so testing only free modules gives gldim Z/4 = {}", pd4(4), pd4(2), pd4(4));
    assert!(pd4(4) == "0" && pd4(2) == "infinite");

    // T = upper triangular 2 by 2 matrices over Q, left modules given by the actions of e11, e12, e22
    let p1: Module = vec![md(&[&[1]]), md(&[&[0]]), md(&[&[0]])];
    let p2: Module = vec![md(&[&[1, 0], &[0, 0]]), md(&[&[0, 1], &[0, 0]]), md(&[&[0, 0], &[0, 1]])];
    let s2: Module = vec![md(&[&[0]]), md(&[&[0]]), md(&[&[1]])];
    let mods = [("P1", &p1), ("P2", &p2), ("S2", &s2)];
    for (a, m) in mods.iter() {
        let d: Vec<String> = mods.iter().map(|(_, n)| hom(m, n).len().to_string()).collect();
        println!("T: dim Hom({}, N) for N = P1, P2, S2: {}", a, d.join(" "));
    }
    let (iota, pi) = (hom(&p1, &p2)[0].clone(), hom(&p2, &s2)[0].clone());
    assert!(mul(&pi, &iota) == md(&[&[0]]) && rank(&vec![flat(&iota)]) + rank(&vec![flat(&pi)]) == 2);
    assert!(hom(&s2, &p2).is_empty());
    let ext1: Vec<usize> = mods.iter().map(|(_, n)| hom(&p1, n).len() - rank(&hom(&p2, n).iter().map(|x| flat(&mul(x, &iota))).collect())).collect();
    println!("T: dim Ext^1(S2, N) for N = P1, P2, S2: {} {} {}", ext1[0], ext1[1], ext1[2]);
    assert!(ext1 == vec![1, 0, 0]);

    // T over F_p: every left ideal I, is it a summand of T, and is it projective?
    for p in [2i64, 3] {
        let vecs: Vec<[i64; 3]> = (0..p * p * p).map(|c| [c / (p * p), c / p % p, c % p]).collect(); // (a, b, c) = [[a, b], [0, c]]
        let mut spaces = BTreeSet::from([span(&[], p)]);
        for &a in &vecs { spaces.insert(span(&[a], p)); for &b in &vecs { spaces.insert(span(&[a, b], p)); for &c in &vecs { spaces.insert(span(&[a, b, c], p)); } } }
        let lideals: Vec<&BTreeSet<[i64; 3]>> = spaces.iter().filter(|i| i.iter().all(|&v| left(v).iter().all(|w| i.contains(w)))).collect();
        let summands: Vec<bool> = lideals.iter().map(|i| lideals.iter().any(|j| i.intersection(j).count() == 1 && (i.len() * j.len()) as i64 == p * p * p)).collect();
        let els = |i: &BTreeSet<[i64; 3]>| i.iter().cloned().collect::<Vec<_>>();
        let proj = lideals.iter().filter(|i| isproj(&els(i), &[], p)).count();
        let quot: Vec<bool> = lideals.iter().map(|i| isproj(&vecs, &els(i), p)).collect(); // T/I
        let s2 = isproj(&[[0, 1, 0], [0, 0, 1]], &[[0, 1, 0]], p); // S2 = P2 / (line of e12)
        let (ns, nq) = (summands.iter().filter(|&&b| b).count(), quot.iter().filter(|&&b| b).count());
        println!("T over F_{}: left ideals {}  summands {}  projective {}  T/I projective {}  S2 projective {}", p, lideals.len(), ns, proj, nq, if s2 { "yes" } else { "no" });
        assert!(proj == lideals.len() && lideals.len() as i64 == p + 5 && ns as i64 == p + 3 && quot == summands && !s2);
    }

    // Z[x]: syzygies of (2, x), coefficients -2..2 up to degree 2, all multiples h (-x, 2)
    let polys: Vec<[i64; 3]> = (0..125).map(|c| [c / 25 - 2, c / 5 % 5 - 2, c % 5 - 2]).collect();
    let mut syz: Vec<_> = polys.iter().flat_map(|&f| polys.iter().map(move |&g| (f, g))).filter(|(f, g)| (0..3).all(|i| 2 * f[i] + if i > 0 { g[i - 1] } else { 0 } == 0) && g[2] == 0).collect();
    let mut mults: Vec<_> = (-1..2).flat_map(|h0| (-1..2).map(move |h1| ([0, -h0, -h1], [2 * h0, 2 * h1, 0]))).collect();
    syz.sort(); mults.sort();
    assert!(syz == mults); // every relation is h (-x, 2): the Koszul complex is exact here
    println!("Z[x]: syzygies of (2, x) found: {}  all multiples of (-x, 2)", syz.len());
    let mut kos: Vec<Vec<usize>> = vec![];
    for (label, n, vals) in [("Z[x], Koszul complex of (2, x) tensored with F_2", 2u32, [2 % 2, 0, 0]),
                             ("Q[x, y, z], Koszul complex of (x, y, z) tensored with k", 3, [0, 0, 0]), ("Q[x, y, z], the same at x = y = z = 1", 3, [1, 1, 1])] {
        let mut dd: BTreeMap<(u32, u32, usize, usize), i128> = BTreeMap::new(); // d d on e_S, as a combination of g_j g_l e_U
        for i in 2..=n { for (t, s, a, j) in kd(n, i) { for (u, t2, b, l) in kd(n, i - 1) { if t2 == t { *dd.entry((u, s, j.min(l), j.max(l))).or_insert(0) += a * b; } } } }
        let sub = |i: i64| -> Vec<u32> { (0..1u32 << n).filter(|s| s.count_ones() as i64 == i).collect() };
        let mat = |i: i64| -> Vec<Vec<Q>> { sub(i).iter().map(|&s| sub(i - 1).iter().map(|&u|
            q(kd(n, i as u32).iter().filter(|e| (e.0, e.1) == (u, s)).map(|e| e.2 * vals[e.3]).sum(), 1)).collect()).collect() };
        let rk: Vec<usize> = (0..n as i64 + 2).map(|i| rank(&mat(i))).collect(); // each generator g_j replaced by its value in the field
        kos.push((0..=n as usize).map(|i| sub(i as i64).len() - rk[i] - rk[i + 1]).collect());
        println!("{}: maps compose to 0 {}; map ranks {}; homology {}", label, if dd.values().all(|&v| v == 0) { "yes" } else { "no" }, show(&rk[1..=n as usize]), show(&kos[kos.len() - 1]));
        assert!(dd.values().all(|&v| v == 0));
    }
    let mut pascal = vec![vec![1usize]]; // binomials by Pascal's rule
    for r in 0..3 { let p0 = pascal[r].clone(); pascal.push((0..=p0.len()).map(|i| if i == 0 || i == p0.len() { 1 } else { p0[i - 1] + p0[i] }).collect()); }
    assert!(kos[0] == pascal[2] && kos[1] == pascal[3] && kos[2] == vec![0; 4]);
    let names = ["", "[x]", "[x, y]", "[x, y, z]"]; // gldim R[x] = gldim R + 1, from Q (a field: 0) and Z (a PID: 1): the theorem, not computed
    let ladder: Vec<(String, usize)> = [("Q", 0), ("Z", 1)].iter().flat_map(|&(b, g)| (0..4).filter(move |&n| b == "Q" || n < 2).map(move |n| (format!("{}{}", b, names[n]), g + n))).collect();
    let get = |r: &str| ladder.iter().find(|(s, _)| s == r).unwrap().1;
    println!("gldim: {}, Z/4 infinite", ladder.iter().map(|(r, d)| format!("{} {}", r, d)).collect::<Vec<_>>().join(", "));
    let top = |h: &Vec<usize>| h.iter().rposition(|&r| r > 0).unwrap(); // last nonzero Tor_i(k, k): a lower bound for pd k
    assert!(get("Z[x]") == top(&kos[0]) && get("Q[x, y, z]") == top(&kos[1]));
    println!("forgetting the +1 gives Q[x, y, z] global dimension {} against Tor up to degree {}", get("Q"), top(&kos[1]));

    // Weyl algebra: A1 / A1 d is Q[x]; the words x^i d^j acting on 1
    let dx3 = act(0, 1, act(3, 0, vec![1]));
    let mut nf = act(3, 1, vec![1]); nf.resize(4, 0); nf[2] += 3;
    println!("Weyl: d x^3 on 1 = {}  (x^3 d + 3x^2) on 1 = {}", poly(&dx3), poly(&nf));
    assert!(poly(&dx3) == poly(&nf) && poly(&nf) == "3x^2");
    let killed: Vec<(usize, usize)> = (0..16).map(|c| (c / 4, c % 4)).filter(|&(i, j)| act(i, j, vec![1]).iter().all(|&c| c == 0)).collect();
    println!("Weyl: words x^i d^j (i, j < 4) killing 1: {} of 16, all with j >= 1", killed.len());
    assert!(killed.iter().all(|&(_, j)| j >= 1) && killed.len() == 12);
    println!("ALL CHECKS PASS");
}

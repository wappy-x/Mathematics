// Complexes, chain homotopy and mapping cones -- the same check as the Python,
// in Rust, no crates.  A complex maps each degree n to the cyclic summands of
// C_n (0 stands for Z, m for Z/m) and to the integer matrix of d_n.  The cone of
// f : P -> Q is built from the formula, and "f is a quasi-isomorphism" is
// decided twice: through H(f), and through H(cone).
use std::collections::BTreeMap;
type M = Vec<Vec<i64>>;
#[derive(Clone)]
struct Cx { obj: BTreeMap<i64, Vec<i64>>, d: BTreeMap<i64, M> }
const DEG: std::ops::Range<i64> = -1..6;

fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn zero(r: usize, c: usize) -> M { vec![vec![0; c]; r] }
fn mul(a: &M, b: &M, r: usize, k: usize, c: usize) -> M {
    (0..r).map(|i| (0..c).map(|j| (0..k).map(|t| a[i][t] * b[t][j]).sum()).collect()).collect()
}
fn red(x: i64, m: i64) -> i64 { if m != 0 { x.rem_euclid(m) } else { x } }
fn ob(c: &Cx, n: i64) -> Vec<i64> { c.obj.get(&n).cloned().unwrap_or_default() }
fn dm(c: &Cx, n: i64) -> M { c.d.get(&n).cloned().unwrap_or_else(|| zero(ob(c, n - 1).len(), ob(c, n).len())) }
fn fm(f: &BTreeMap<i64, M>, p: &Cx, q: &Cx, n: i64) -> M {
    f.get(&n).cloned().unwrap_or_else(|| zero(ob(q, n).len(), ob(p, n).len()))
}
fn name(o: i64) -> String { match o { 0 => "Z".into(), 1 => "0".into(), _ => format!("Z/{}", o) } }
fn yn(b: bool) -> &'static str { if b { "yes" } else { "no" } }
fn strs(v: &[String]) -> String { format!("[{}]", v.iter().map(|s| format!("'{}'", s)).collect::<Vec<_>>().join(", ")) }
fn ints(v: &[i64]) -> String { format!("[{}]", v.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(", ")) }
fn mat(m: &M) -> String { format!("[{}]", m.iter().map(|r| ints(r)).collect::<Vec<_>>().join(", ")) }
fn cx(obj: &[(i64, Vec<i64>)], d: &[(i64, M)]) -> Cx {
    Cx { obj: obj.iter().cloned().collect(), d: d.iter().cloned().collect() }
}

fn cone(p: &Cx, q: &Cx, f: &BTreeMap<i64, M>, s: i64) -> Cx {   // cone_n = P_(n-1) + Q_n
    let mut c = Cx { obj: BTreeMap::new(), d: BTreeMap::new() };
    for n in DEG {
        let mut o = ob(p, n - 1); o.extend(ob(q, n)); c.obj.insert(n, o);
        let (a, b, cc, e) = (ob(p, n - 2).len(), ob(q, n - 1).len(), ob(p, n - 1).len(), ob(q, n).len());
        let (am, fmx, bm) = (dm(p, n - 1), fm(f, p, q, n - 1), dm(q, n));
        let mut rows: M = (0..a).map(|i| { let mut r: Vec<i64> = (0..cc).map(|j| s * am[i][j]).collect(); r.extend(vec![0; e]); r }).collect();
        for i in 0..b { let mut r = fmx[i].clone(); r.extend(bm[i].iter().cloned()); rows.push(r); }
        c.d.insert(n, rows);
    }
    c
}

fn dd(c: &Cx, n: i64) -> M {                 // d_(n-1) d_n, reduced in the target's summands
    let t = ob(c, n - 2);
    let m = mul(&dm(c, n - 1), &dm(c, n), t.len(), ob(c, n - 1).len(), ob(c, n).len());
    m.iter().enumerate().map(|(i, r)| r.iter().map(|&x| red(x, t[i])).collect()).collect()
}
fn dd_zero(c: &Cx, n: i64) -> bool { dd(c, n).iter().all(|r| r.iter().all(|&x| x == 0)) }

fn h(c: &Cx, n: i64) -> (i64, i64) {         // homology with one summand per degree
    if ob(c, n).is_empty() { return (1, 0); }
    let (m, t, s) = (ob(c, n)[0], ob(c, n - 1), ob(c, n + 1));
    let (b, nn) = if !t.is_empty() { (dm(c, n)[0][0], t[0]) } else { (0, 1) };
    let a = if !s.is_empty() { dm(c, n + 1)[0][0] } else { 0 };
    let g = if nn == 0 { if b == 0 { 1 } else { 0 } } else { nn / gcd(nn, b) };
    let (k, i) = (gcd(g, m), gcd(a, m));     // kernel = <k>, image = <i>, inside Z/m
    (if i == 0 { if k == 0 { 1 } else { 0 } } else { i / k }, k)
}

fn hf(p: &Cx, q: &Cx, f: &BTreeMap<i64, M>, n: i64) -> bool {   // is H_n(f) an isomorphism?
    let ((op, kp), (oq, kq)) = (h(p, n), h(q, n));
    if op == 1 || oq == 1 { return op == oq; }
    let c = red(f[&n][0][0] * kp, ob(q, n)[0]) / kq;
    op == oq && gcd(c, oq) == 1
}

fn rank2(m: &M) -> usize {                   // rank over F2, by an xor basis
    let mut basis: Vec<u64> = vec![];
    for row in m {
        let mut v: u64 = row.iter().enumerate().map(|(j, &x)| (x.rem_euclid(2) as u64) << j).sum();
        for &u in &basis { v = v.min(v ^ u); }
        if v != 0 { basis.push(v); basis.sort_by(|a, b| b.cmp(a)); }
    }
    basis.len()
}

fn count2(m: &M, c: usize) -> (usize, usize) { // brute force: kernel and image sizes over F2
    let imgs: Vec<Vec<i64>> = (0..1u64 << c).map(|v| m.iter().map(|r|
        (0..c).map(|j| r[j] * ((v >> j) & 1) as i64).sum::<i64>().rem_euclid(2)).collect()).collect();
    let mut set = imgs.clone(); set.sort(); set.dedup();
    (imgs.iter().filter(|w| w.iter().all(|&x| x == 0)).count(), set.len())
}

fn main() {
    let p = cx(&[(1, vec![0]), (0, vec![0])], &[(1, vec![vec![2]])]);
    let q = cx(&[(0, vec![2])], &[]);
    let f: BTreeMap<i64, M> = [(0, vec![vec![1]])].into_iter().collect();
    let c = cone(&p, &q, &f, -1);
    let hp: Vec<String> = [1, 0].iter().map(|&n| name(h(&p, n).0)).collect();
    let hq: Vec<String> = [1, 0].iter().map(|&n| name(h(&q, n).0)).collect();
    let hc: Vec<String> = [2, 1, 0].iter().map(|&n| name(h(&c, n).0)).collect();
    let by_hf = DEG.clone().all(|n| hf(&p, &q, &f, n));
    let by_cone = DEG.clone().all(|n| h(&c, n).0 == 1);
    println!("P: Z -> Z, times 2, degrees 1 and 0.  Q: Z/2 in degree 0.  f_0: reduction mod 2");
    println!("H(P) in degrees 1, 0: {};  H(Q): {}", strs(&hp), strs(&hq));
    println!("road 1, H(f) an isomorphism in every degree: {}", yn(by_hf));
    let co: Vec<String> = [2, 1, 0].iter().map(|&n| name(ob(&c, n)[0])).collect();
    println!("cone, degrees 2, 1, 0: {}; d_2 = {}, d_1 = {}", strs(&co), mat(&c.d[&2]), mat(&c.d[&1]));
    println!("cone d o d = 0 in every degree: {}", yn(DEG.clone().all(|n| dd_zero(&c, n))));
    println!("road 2, H(cone) in degrees 2, 1, 0: {}", strs(&hc));
    let (a2, a1, m0) = (c.d[&2][0][0], c.d[&1][0][0], ob(&c, 0)[0]);   // read off the cone
    let kerw: Vec<i64> = (-12..13).filter(|x| a2 * x == 0).collect();
    let hit = (-12..13i64).filter(|&x| red(a1 * x, m0) == 0).all(|x| (-6..7).any(|y| a2 * y == x));
    let mut par: Vec<i64> = (-12..13i64).map(|x| red(a1 * x, m0)).collect(); par.sort(); par.dedup();
    println!("road 3, elements -12..12: ker(d_2) = {}; every x with d_1 x = 0 is d_2 y: {}; d_1 hits {}", ints(&kerw), yn(hit), ints(&par));
    let up = c.d[&1][0][0] * 1;              // chase: cycle 1 in P_0, lifted to (1, 0) in cone_1
    println!("chase: class of 1 in H_0(P) -> (1, 0) in cone_1 -> d gives {} in Q_0 = f_0(1) = {}", up, f[&0][0][0]);
    let id: BTreeMap<i64, M> = [(0, vec![vec![1]]), (1, vec![vec![1]])].into_iter().collect();
    let ci = cone(&p, &p, &id, -1);
    let hmat = |n: i64| -> M {               // h(p, q) = (q, 0) : P_(n-1) + P_n -> P_n + P_(n+1)
        let (a, b, cc) = (ob(&p, n - 1).len(), ob(&p, n).len(), ob(&p, n + 1).len());
        let mut r: M = (0..b).map(|i| (0..a + b).map(|j| if j == a + i { 1 } else { 0 }).collect()).collect();
        r.extend(zero(cc, a + b)); r
    };
    let homotopy_ok = |n: i64| -> bool {
        let r = ob(&ci, n).len();
        let l = mul(&dm(&ci, n + 1), &hmat(n), r, ob(&ci, n + 1).len(), r);
        let rr = mul(&hmat(n - 1), &dm(&ci, n), r, ob(&ci, n - 1).len(), r);
        (0..r).all(|i| (0..r).all(|j| l[i][j] + rr[i][j] == (i == j) as i64))
    };
    println!("cone of the identity of P, dh + hd = 1 in every degree: {}", yn(DEG.clone().all(|n| homotopy_ok(n))));
    let back: Vec<i64> = (-6..7).filter(|y| 2 * y == 0).collect();
    println!("maps Z/2 -> Z: y with 2y = 0, y in -6..6: {}; so g = 0 is the only chain map Q -> P", ints(&back));
    let mut gf: Vec<i64> = back.iter().map(|y| red(y * f[&0][0][0], h(&p, 0).0)).collect(); gf.sort(); gf.dedup();
    println!("H_0(g o f) on the class of 1, over every g: {}; quasi-isomorphism with no homotopy inverse: {}", ints(&gf), yn(by_hf && !gf.contains(&1)));
    println!("a section of mod 2 is the same map Z/2 -> Z: only {}; the cone is exact, not contractible", ints(&back));
    let (x, e): (M, M) = (vec![vec![0, 0], vec![1, 0]], vec![vec![1, 0]]);
    let mut house_ok = true;
    for k in 1..4i64 {
        let pk = Cx { obj: (0..k + 1).map(|n| (n, vec![2, 2])).collect(), d: (1..k + 1).map(|n| (n, x.clone())).collect() };
        let t = cone(&pk, &q, &[(0, e.clone())].into_iter().collect(), -1);
        let hres: Vec<i64> = (0..k + 1).map(|n| 2 - (rank2(&dm(&pk, n)) + rank2(&dm(&pk, n + 1))) as i64).collect();
        let mut wres = vec![1]; wres.extend(vec![0; k as usize - 1]); wres.push(1);
        let ranks: Vec<i64> = (0..k + 2).map(|n| (ob(&t, n).len() - rank2(&dm(&t, n)) - rank2(&dm(&t, n + 1))) as i64).collect();
        let counts: Vec<i64> = (0..k + 2).map(|n| {
            let (kz, _) = count2(&dm(&t, n), ob(&t, n).len());
            let (_, im) = count2(&dm(&t, n + 1), ob(&t, n + 1).len());
            ((kz / im) as u64).trailing_zeros() as i64
        }).collect();
        let mut want = vec![0; k as usize + 1]; want.push(1);
        house_ok &= ranks == want && counts == want && hres == wres;
        println!("house, cut at length {}: resolution H dims {}; cone H dims, degrees 0..{}: rank {}, count {}", k, ints(&hres), k + 1, ints(&ranks), ints(&counts));
    }
    let cs = cone(&p, &p, &id, 1);
    println!("mistake 1, no minus on dP: cone of the identity, d_1 d_2 = {}, not zero", mat(&dd(&cs, 2)));
    let p0 = cx(&[(0, vec![0])], &[]);
    let c0 = cone(&p0, &q, &f, -1);
    let h0: Vec<String> = [1, 0].iter().map(|&n| name(h(&c0, n).0)).collect();
    println!("mistake 2, drop P_1 (f: Z -> Z/2 alone): H(cone) in degrees 1, 0: {}", strs(&h0));
    let hz: Vec<String> = [2, 1, 0].iter().map(|&n| name(h(&cone(&p, &q, &BTreeMap::new(), -1), n).0)).collect();
    println!("mistake 3, the zero map P -> Q, same groups both sides: H(cone) in degrees 2, 1, 0: {}", strs(&hz));
    assert!(hp == ["0", "Z/2"] && hq == ["0", "Z/2"]);                       // by hand: H_0(P) = Z/2Z
    assert!(c.obj[&2] == vec![0] && c.obj[&1] == vec![0] && c.obj[&0] == vec![2]);
    assert!(c.d[&2] == vec![vec![-2]] && c.d[&1] == vec![vec![1]]);
    assert!(by_hf && by_cone && hc == ["0", "0", "0"]);                     // two roads agree
    assert!(kerw == vec![0] && hit && par == vec![0, 1] && back == vec![0] && gf == vec![0] && up % 2 == f[&0][0][0]);
    assert!(DEG.clone().all(|n| homotopy_ok(n)) && house_ok);              // one F2 left, at the top
    assert!(dd(&cs, 2) == vec![vec![4]] && h0[0] == "Z" && !DEG.clone().all(|n| hf(&p0, &q, &f, n)));
    let f0: BTreeMap<i64, M> = [(0, vec![vec![0]])].into_iter().collect();
    assert!(hz == ["0", "Z/2", "Z/2"] && !DEG.clone().all(|n| hf(&p, &q, &f0, n)));
    println!("ALL CHECKS PASS");
}

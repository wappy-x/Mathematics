// Bound quiver algebras -- the same check as the Python, in Rust.  No crates.  Road 1 counts
// paths; road 2 reads the quiver off the multiplication table alone (J by the units test, J^2,
// primitive idempotents); road 3 is Gabriel's map from paths onto the algebra; road 4 counts
// Ext^1(S_i, S_j) as derivations modulo inner ones, never using J^2.
use std::collections::HashMap;
type V = Vec<i64>;
struct Alg { p: i64, n: usize, t: Vec<Vec<V>>, one: V }
struct Read { n: usize, pw: Vec<usize>, q: Vec<Vec<usize>>, pd: Vec<usize>, arr: Vec<(usize, usize, V)>,
              m: usize, walks: usize, onto: bool, ker: usize, inr2: bool, top: bool, ext: Option<Vec<Vec<usize>>> }
fn inv(a: i64, p: i64) -> i64 { let mut r = 1; for _ in 0..p - 2 { r = r * a % p } r }
fn echelon(vs: &[V], p: i64) -> Vec<V> {           // independent rows spanning vs, mod p
    let mut rows: Vec<V> = Vec::new();
    for v0 in vs {
        let mut v: V = v0.iter().map(|x| x.rem_euclid(p)).collect();
        for r in &rows {
            let c = v[r.iter().position(|&x| x != 0).unwrap()];
            v = v.iter().zip(r).map(|(a, b)| (a - c * b).rem_euclid(p)).collect();
        }
        if let Some(k) = v.iter().position(|&x| x != 0) { let i = inv(v[k], p); rows.push(v.iter().map(|x| x * i % p).collect()) }
    }
    rows
}
fn dim(vs: &[V], p: i64) -> usize { echelon(vs, p).len() }
fn mul(a: &Alg, u: &V, v: &V) -> V {               // product of two elements, by the table
    let mut out = vec![0i64; a.n];
    for (i, x) in u.iter().enumerate() { for (j, y) in v.iter().enumerate() {
        if *x != 0 && *y != 0 { for (k, c) in a.t[i][j].iter().enumerate() { out[k] += x * y * c } }
    } }
    out.iter().map(|x| x.rem_euclid(a.p)).collect()
}
fn poly(p: i64, f: &[i64]) -> Alg {                 // F_p[x]/(f), f monic, constant term first
    let d = f.len() - 1;
    let red = |k: usize| -> V {
        let mut c: V = (0..(k + 1).max(d)).map(|i| (i == k) as i64).collect();
        for top in (d..c.len()).rev() { let a = c[top]; for i in 0..=d { c[top - d + i] -= a * f[i] } }
        c[..d].iter().map(|x| x.rem_euclid(p)).collect()
    };
    let t = (0..d).map(|i| (0..d).map(|j| red(i + j)).collect()).collect();
    Alg { p, n: d, t, one: red(0) }
}
fn units(p: i64, us: &[(i32, i32)]) -> Alg {         // span of matrix units E_ab, (a, b) in us
    let prod = |u: (i32, i32), v: (i32, i32)| -> V { us.iter().map(|&w| (u.1 == v.0 && w == (u.0, v.1)) as i64).collect() };
    let t = us.iter().map(|&u| us.iter().map(|&v| prod(u, v)).collect()).collect();
    Alg { p, n: us.len(), t, one: us.iter().map(|&(a, b)| (a == b) as i64).collect() }
}
fn paths(nv: usize, arrows: &[(usize, usize)], rels: &[Vec<usize>], top: usize) -> Vec<(usize, usize, Vec<usize>)> {
    let bad = |w: &Vec<usize>| rels.iter().any(|r| r.len() <= w.len() && w.windows(r.len()).any(|x| x == &r[..]));
    let (mut out, mut front): (Vec<(usize, usize, Vec<usize>)>, Vec<_>) = (vec![], (0..nv).map(|i| (i, i, vec![])).collect());
    while !front.is_empty() {
        let mut next = vec![]; for (s, t, w) in &front { for (a, &(sa, ta)) in arrows.iter().enumerate() {
            let mut nw = w.clone(); nw.push(a);
            if sa == *t && w.len() < top && !bad(&nw) { next.push((*s, ta, nw)) }
        } }
        out.extend(front); front = next;
    }
    out
}
fn complete(a: &Alg, prim: &[V], ch: Vec<V>) -> Option<Vec<V>> {   // orthogonal, adding up to 1
    if !ch.is_empty() && (0..a.n).map(|k| ch.iter().map(|c| c[k]).sum::<i64>() % a.p).collect::<V>() == a.one { return Some(ch) }
    for f in prim {
        if ch.iter().all(|c| mul(a, f, c).iter().chain(mul(a, c, f).iter()).all(|&x| x == 0)) {
            let mut nc = ch.clone(); nc.push(f.clone());
            if let Some(r) = complete(a, prim, nc) { return Some(r) }
        }
    }
    None
}
fn read(a: &Alg) -> Read {                          // roads 2 and 3, from the table alone
    let (p, n) = (a.p, a.n);
    let els: Vec<V> = (0..p.pow(n as u32)).map(|x| (0..n).map(|k| x / p.pow((n - 1 - k) as u32) % p).collect()).collect();
    let basis: Vec<V> = (0..n).map(|k| (0..n).map(|i| (i == k) as i64).collect()).collect();
    let mut seen: HashMap<V, bool> = HashMap::new();
    let mut unit = |x: V| -> bool { let d = dim(&basis.iter().map(|b| mul(a, &x, b)).collect::<Vec<V>>(), p) == n;
                                    *seen.entry(x).or_insert(d) };
    let jall: Vec<V> = els.iter().filter(|x| els.iter().all(|r| {
        let rx = mul(a, r, x); unit(a.one.iter().zip(&rx).map(|(o, y)| (o - y).rem_euclid(p)).collect()) }))
        .cloned().collect();
    let j = echelon(&jall, p);
    let mut pw = vec![j.clone()];
    while !pw.last().unwrap().is_empty() { let last = pw.last().unwrap(); pw.push(echelon(&j.iter().flat_map(|x| last.iter().map(move |y| mul(a, x, y))).collect::<Vec<V>>(), p)) }
    let (j2, m) = (if pw.len() > 1 { pw[1].clone() } else { vec![] }, pw.len());
    let idem: Vec<V> = els.iter().filter(|e| e.iter().any(|&x| x != 0) && mul(a, e, e) == **e).cloned().collect();
    let prim: Vec<V> = idem.iter().filter(|e| !idem.iter().any(|f| f != *e && mul(a, e, f) == *f && mul(a, f, e) == *f))
        .cloned().collect();
    let e = complete(a, &prim, vec![]).unwrap();
    let (side, nv) = (|x: &[V], i: usize, jj: usize| -> Vec<V> { x.iter().map(|y| mul(a, &mul(a, &e[jj], y), &e[i])).collect() }, e.len());
    let q: Vec<Vec<usize>> = (0..nv).map(|i| (0..nv).map(|jj| dim(&side(&j, i, jj), p) - dim(&side(&j2, i, jj), p)).collect()).collect();
    let pd: Vec<usize> = e.iter().map(|ei| dim(&basis.iter().map(|b| mul(a, b, ei)).collect::<Vec<V>>(), p)).collect();
    let chi: Vec<Vec<Option<i64>>> = e.iter().map(|ei| basis.iter().map(|u| (0..p).find(|&c| {   // road 4: u acts on S_i as chi_i(u)
        let mut w = j.clone(); w.push(mul(a, u, ei).iter().zip(ei).map(|(x, y)| x - c * y).collect()); dim(&w, p) == j.len() })).collect()).collect();
    let ext = if chi.iter().flatten().any(|c| c.is_none()) { None } else { Some((0..nv).map(|i| (0..nv).map(|jj| n + (chi[i] == chi[jj]) as usize - 1
        - dim(&(0..n * n).map(|ab| (0..n).map(|w| a.t[ab / n][ab % n][w] - chi[jj][ab / n].unwrap() * (w == ab % n) as i64
        - chi[i][ab % n].unwrap() * (w == ab / n) as i64).collect()).collect::<Vec<V>>(), p)).collect()).collect()) };
    let mut arr: Vec<(usize, usize, V)> = vec![];    // Gabriel: lift a basis of each e_j (J/J^2) e_i
    for i in 0..nv { for jj in 0..nv {
        let mut base = side(&j2, i, jj);
        for c in side(&j, i, jj) {
            let mut nb = base.clone(); nb.push(c.clone());
            if dim(&nb, p) > dim(&base, p) { base = nb; arr.push((i, jj, c)) }
        }
    } }
    let (mut walks, mut front): (Vec<(usize, V, usize)>, Vec<(usize, V, usize)>) = (vec![], (0..nv).map(|i| (i, e[i].clone(), 0)).collect());
    while !front.is_empty() {
        let mut next = vec![];
        for (t, v, l) in &front { for (i, jj, c) in &arr { if i == t && *l < m { next.push((*jj, mul(a, c, v), l + 1)) } } }
        walks.extend(front); front = next;
    }
    let (vals, low): (Vec<V>, Vec<V>) = (walks.iter().map(|w| w.1.clone()).collect(), walks.iter().filter(|w| w.2 <= 1).map(|w| w.1.clone()).collect());
    let dv = dim(&vals, p);
    Read { n, pw: pw.iter().map(|x| x.len()).collect(), q, pd, arr, m, walks: walks.len(), onto: dv == n,
           ker: vals.len() - dv, inr2: dim(&[low.clone(), j2.clone()].concat(), p) == low.len() + j2.len(), top: walks.iter().filter(|w| w.2 == m).all(|w| w.1.iter().all(|&x| x == 0)), ext }
}
fn perms(k: usize) -> Vec<Vec<usize>> {
    if k == 0 { return vec![vec![]] }
    let mut out = vec![];
    for s in perms(k - 1) { for pos in 0..k { let mut t = s.clone(); t.insert(pos, k - 1); out.push(t) } }
    out
}
fn yn(b: bool) -> &'static str { if b { "yes" } else { "no" } }
fn fmt(q: &Vec<Vec<usize>>) -> String { let nv = q.len(); let s: Vec<String> = (0..nv * nv).flat_map(|k| (0..q[k / nv][k % nv]).map(move |_| format!("{}->{}", k / nv + 1, k % nv + 1))).collect();
    if s.is_empty() { "none".to_string() } else { s.join(" ") } }
fn report(name: &str, a: &Alg, given: Option<(usize, Vec<(usize, usize)>, Vec<Vec<usize>>)>) -> (Read, bool, usize) {
    let r = read(a);
    let (mut q, mut pd, mut sig, mut d1, mut p1, mut o) = (r.q.clone(), r.pd.clone(), false, 0, vec![], (0..r.pd.len()).collect::<Vec<usize>>());
    if let Some((nv, arrows, rels)) = &given {
        let ps = paths(*nv, arrows, rels, 9); d1 = ps.len();
        p1 = (0..*nv).map(|i| ps.iter().filter(|x| x.0 == i).count()).collect::<Vec<usize>>();
        let adj: Vec<Vec<usize>> = (0..*nv).map(|i| (0..*nv).map(|j| arrows.iter().filter(|&&x| x == (i, j)).count()).collect()).collect();
        let found = perms(*nv).into_iter().find(|s| *nv == pd.len() && (0..*nv).all(|i| pd[s[i]] == p1[i] && (0..*nv).all(|j| q[s[i]][s[j]] == adj[i][j])));
        sig = found.is_some(); if let Some(s) = found { q = adj; pd = p1.clone(); o = s }   // road 2 vertex o[i] is road 1 vertex i
    }
    println!("{}: dim {}, dim J^k for k = 1, 2, ...: {:?}, vertices {}, arrows {}, dim P_i {:?}", name, r.n, r.pw, pd.len(), fmt(&q), pd);
    if given.is_some() { println!("  road 1, paths of the bound quiver: {}, by start {:?}; same quiver: {}", d1, p1, yn(sig)) }
    if let Some(x) = &r.ext { println!("  road 4, Ext^1(S_i, S_j) by derivations, one arrow i->j per dimension: {}; same as road 2: {}",
        fmt(&o.iter().map(|&s| o.iter().map(|&t| x[s][t]).collect()).collect()), yn(*x == r.q)) }
    println!("  Gabriel map on paths of length <= {}: paths {}, onto: {}, kernel dim {}, kernel inside R^2: {}, R^{} sent to 0: {}",
             r.m, r.walks, yn(r.onto), r.ker, yn(r.inr2), r.m, yn(r.top));
    (r, sig, d1)
}

fn main() {
    let (lp, a3) = (vec![(0, 0)], vec![(0usize, 1usize), (1, 2)]);
    let (u, u6) = (vec![(1, 1), (2, 2), (3, 3), (2, 1), (3, 2)], vec![(1, 1), (2, 2), (3, 3), (2, 1), (3, 2), (3, 1)]);
    let ex: Vec<(&str, Alg, (usize, Vec<(usize, usize)>, Vec<Vec<usize>>))> = vec![
        ("dual numbers F_2[x]/(x^2)", poly(2, &[0, 0, 1]), (1, lp.clone(), vec![vec![0, 0]])),
        ("group algebra F_2[Z/2]", poly(2, &[1, 0, 1]), (1, lp.clone(), vec![vec![0, 0]])),
        ("group algebra F_3[Z/2]", poly(3, &[2, 0, 1]), (2, vec![], vec![])),
        ("truncated F_2[x]/(x^3)", poly(2, &[0, 0, 0, 1]), (1, lp.clone(), vec![vec![0, 0, 0]])),
        ("triangular 3 by 3, F_2", units(2, &u6), (3, a3.clone(), vec![])),
        ("bound A_3, ba = 0, F_2", units(2, &u), (3, a3.clone(), vec![vec![0, 1]]))];
    let res: Vec<(Read, bool, usize)> = ex.iter().map(|(nm, a, g)| report(nm, a, Some(g.clone()))).collect();
    let y = res[1].0.arr[0].2.clone();
    println!("F_2[Z/2]: the loop goes to y = {:?} (1 + g), and y*y = {:?}", y, mul(&ex[1].1, &y, &y));
    let f4 = report("mistake 1, F_4 = F_2[t]/(t^2 + t + 1) over F_2", &poly(2, &[1, 1, 1]), Some((1, vec![], vec![]))).0;
    let sp = report("mistake 2, F_2[x]/(x^2 - x)", &poly(2, &[0, 1, 1]), None).0;
    let (lop, wide) = (paths(1, &lp, &[], 9).len(), paths(3, &[(0, 1), (1, 2), (0, 2)], &[], 9).len());
    println!("mistake 3, one loop with I = 0: paths of length <= 9: {}, and one more each step", lop);
    println!("mistake 4, arrows read from J, not J/J^2: {} arrows, path algebra dim {}, not {}", res[4].0.pw[0], wide, res[4].0.n);
    assert!(res.iter().all(|(r, s, d1)| *s && *d1 == r.n));                    // road 1 against road 2
    assert!(res.iter().all(|(r, _, _)| r.ext == Some(r.q.clone())) && sp.ext == Some(sp.q.clone()));   // road 4 against road 2
    assert!(res.iter().all(|(r, _, _)| r.onto && r.inr2 && r.top));           // road 3: Gabriel's map
    assert!(res.iter().map(|x| x.0.ker).collect::<Vec<usize>>() == vec![1, 1, 0, 1, 0, 1]);
    assert!((res[5].0.pd == vec![2, 2, 1] || res[5].0.pd == vec![1, 2, 2]) && res[2].0.pw == vec![0] && y == vec![1, 1]);
    assert!(f4.pd.len() == 1 && f4.n == 2 && !f4.onto);                          // not split: theorem fails
    assert!(sp.pd.len() == 2 && sp.q == vec![vec![0, 0], vec![0, 0]] && lop == 10 && wide == 7);
    println!("ALL CHECKS PASS");
}

// Auslander-Reiten theory -- the same check as the Python, in Rust.  No crates.  Field Q.
// Quivers have vertices 0..n-1 (printed 1..n) and arrows a -> b with a < b.  Roads:
// (1) knit the AR quiver from the projectives by the mesh rule; (2) tau = D Tr on dimension
// vectors, from a projective presentation and the Nakayama functor; (3) positive roots by
// brute force; (4) Hom and Ext^1 of real A_3 representations by exact rank (Ringel's sequence),
// against Hom read off the picture (hammocks) and the AR formula Ext^1(M, N) = D Hom(N, tau M).
type V = Vec<i64>;
struct Knit { mods: Vec<V>, arr: Vec<(usize, usize)>, tinv: Vec<(usize, usize)>, inj: Vec<usize> }

fn paths(n: usize, arrows: &[(usize, usize)]) -> Vec<V> {   // row i = dimension vector of P_i
    let mut m: Vec<V> = (0..n).map(|i| (0..n).map(|j| (i == j) as i64).collect()).collect();
    for i in (0..n).rev() { for &(a, b) in arrows {
        if a == i { let r = m[b].clone(); for k in 0..n { m[i][k] += r[k] } }
    } }
    m
}
fn show(v: &[i64]) -> String {
    if v.iter().all(|&x| (0..10).contains(&x)) { v.iter().map(|x| x.to_string()).collect() }
    else { format!("({})", v.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(", ")) }
}
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn combo(p: &[i64], l: &str) -> String {                     // [0, 1, -1] with "P" -> "P2 - P3"
    let s: String = p.iter().enumerate().filter(|t| *t.1 != 0).map(|(i, &c)| format!(" {} {}{}{}",
        if c < 0 { "-" } else { "+" }, if c.abs() > 1 { c.abs().to_string() } else { String::new() }, l, i + 1)).collect();
    if s.starts_with(" +") { s[3..].to_string() } else { format!("-{}", &s[3..]) }
}
fn tinv_of(t: &[(usize, usize)], x: usize) -> Option<usize> { t.iter().find(|p| p.0 == x).map(|p| p.1) }
fn tau_of(t: &[(usize, usize)], y: usize) -> Option<usize> { t.iter().find(|p| p.1 == y).map(|p| p.0) }
fn joined(mods: &[V], ix: &[usize], sep: &str) -> String {
    ix.iter().map(|&i| show(&mods[i])).collect::<Vec<_>>().join(sep)
}
fn knit(n: usize, arrows: &[(usize, usize)], cap: usize, log: bool, drop: Option<V>) -> Knit {
    let mut k = Knit { mods: paths(n, arrows), arr: arrows.iter().map(|&(a, b)| (b, a)).collect(),
                       tinv: vec![], inj: vec![] };
    let mut moved = true;
    while moved && k.mods.len() < cap {
        moved = false;
        for x in 0..k.mods.len() {
            let preds: Vec<usize> = k.arr.iter().filter(|p| p.1 == x).map(|p| p.0).collect();
            let done = |p: usize, k: &Knit| tinv_of(&k.tinv, p).is_some() || k.inj.contains(&p);
            if done(x, &k) || preds.iter().any(|&p| !done(p, &k)) { continue }
            let succ: Vec<usize> = k.arr.iter().filter(|p| p.0 == x && Some(&k.mods[p.1]) != drop.as_ref())
                .map(|p| p.1).collect();
            let v: V = (0..n).map(|j| succ.iter().map(|&t| k.mods[t][j]).sum::<i64>() - k.mods[x][j]).collect();
            let neg = v.iter().any(|&c| c < 0);
            if log {
                let mid = if succ.is_empty() { "0".to_string() } else { joined(&k.mods, &succ, " + ") };
                println!("mesh: tau^-1({}) = {} - {} = {}{}", show(&k.mods[x]), mid, show(&k.mods[x]), show(&v),
                         if neg { ", not a module: injective" } else { "" });
            }
            moved = true;
            if neg || v.iter().all(|&c| c == 0) { k.inj.push(x); continue }
            let y = k.mods.len();
            k.tinv.push((x, y)); k.mods.push(v);
            for &t in &succ { k.arr.push((t, y)) }
        }
    }
    k
}
fn dtr(n: usize, arrows: &[(usize, usize)], d: &[i64]) -> (V, V) {   // tau d = -sum p_i I_i
    let m = paths(n, arrows);
    let mut p: V = vec![];
    for j in 0..n { let s: i64 = (0..j).map(|i| p[i] * m[i][j]).sum(); p.push(d[j] - s) }
    ((0..n).map(|j| -(0..n).map(|i| p[i] * m[j][i]).sum::<i64>()).collect(), p)
}
fn roots(n: usize, arrows: &[(usize, usize)], top: i64) -> Vec<V> {  // Tits form q(x) = 1
    let (mut out, mut x) = (vec![], vec![0i64; n]);
    loop {
        let mut k = 0; while k < n && x[k] == top { x[k] = 0; k += 1 }
        if k == n { return out }
        x[k] += 1;
        let q: i64 = x.iter().map(|t| t * t).sum::<i64>() - arrows.iter().map(|&(a, b)| x[a] * x[b]).sum::<i64>();
        if q == 1 { out.push(x.clone()) }
    }
}
fn rank(mut rows: Vec<V>) -> usize {                             // exact integer elimination
    let (mut r, cols) = (0, if rows.is_empty() { 0 } else { rows[0].len() });
    for c in 0..cols {
        let piv = match (r..rows.len()).find(|&i| rows[i][c] != 0) { Some(p) => p, None => continue };
        rows.swap(r, piv);
        for i in r + 1..rows.len() { rows[i] = (0..cols).map(|j| rows[r][c] * rows[i][j] - rows[i][c] * rows[r][j]).collect() }
        r += 1;
    }
    r
}
fn hom_ext(m: &[i64], nn: &[i64], arrows: &[(usize, usize)]) -> (i64, i64) {  // interval modules
    let var: Vec<usize> = (0..m.len()).filter(|&i| m[i] != 0 && nn[i] != 0).collect();
    let rows: Vec<V> = arrows.iter().filter(|&&(a, b)| m[a] != 0 && nn[b] != 0).map(|&(a, b)|
        var.iter().map(|&i| (i == b) as i64 * m[a] * nn[b] * m[b] - (i == a) as i64 * nn[a] * m[a] * nn[b]).collect())
        .collect();
    let (nv, nr) = (var.len() as i64, rows.len() as i64); let r = rank(rows) as i64; (nv - r, nr - r)
}
fn sorted(mut v: Vec<V>) -> Vec<V> { v.sort(); v }
fn main() {
    let (a3, d4, k2) = (vec![(0, 1), (1, 2)], vec![(0, 3), (1, 3), (2, 3)], vec![(0, 1), (0, 1)]);
    let p3 = paths(3, &a3); println!("A_3 = 1 -> 2 -> 3 over Q; projectives P1, P2, P3 = {} ; dim A = {}", joined(&p3, &[0, 1, 2], ", "),
             p3.iter().flatten().sum::<i64>());
    let k = knit(3, &a3, 40, true, None); let mods = &k.mods;
    let mut orbits: Vec<Vec<usize>> = (0..3).map(|i| vec![i]).collect();
    for o in orbits.iter_mut() { while let Some(y) = tinv_of(&k.tinv, *o.last().unwrap()) { o.push(y) } }
    let ob: Vec<String> = orbits.iter().rev().map(|o| format!("{{{}}}", joined(mods, o, ", "))).collect();
    println!("tau-orbits: {}", ob.join("  "));
    let cols = sorted((0..3).map(|j| p3.iter().map(|r| r[j]).collect()).collect());
    let mut injs: Vec<String> = k.inj.iter().map(|&i| show(&mods[i])).collect(); injs.sort();
    println!("injectives by knitting: {} = columns of the path matrix: {}", injs.join(", "),
             cols.iter().map(|c| show(c)).collect::<Vec<_>>().join(", "));
    let (t010, p010) = dtr(3, &a3, &[0, 1, 0]); let neg: V = p010.iter().map(|c| -c).collect();
    println!("D Tr by hand: 010 = {}, so tau 010 = {} = {}", combo(&p010, "P"), combo(&neg, "I"), show(&t010));
    let mut tau = k.tinv.clone(); tau.sort_by_key(|p| p.1);
    for &(x, y) in &tau {
        let mid: Vec<usize> = k.arr.iter().filter(|p| p.0 == x).map(|p| p.1).collect();
        println!("almost split: 0 -> {} -> {} -> {} -> 0;  D Tr {} = {};  dim Ext^1 = {}", show(&mods[x]),
                 joined(mods, &mid, " + "), show(&mods[y]), show(&mods[y]), show(&dtr(3, &a3, &mods[y]).0),
                 hom_ext(&mods[y], &mods[x], &a3).1);
    }
    let (mut order, mut left): (Vec<usize>, Vec<usize>) = (vec![], (0..mods.len()).collect());
    while !left.is_empty() {
        let pos = left.iter().position(|&x| k.arr.iter().filter(|p| p.1 == x).all(|p| order.contains(&p.0))).unwrap();
        order.push(left.remove(pos));
    }
    let nm = mods.len(); let mut h = vec![vec![0i64; nm]; nm];
    for &x in &order { for &y in &order {
        let s: i64 = k.arr.iter().filter(|p| p.1 == y).map(|p| h[x][p.0]).sum();
        h[x][y] = s - tau_of(&k.tinv, y).map_or(0, |t| h[x][t]) + (x == y) as i64;
    } }
    println!("dim Hom(X, Y) read off the picture; row X, column Y:\n      {}", joined(mods, &order, " "));
    for &x in &order {
        println!("{}   {}", show(&mods[x]), order.iter().map(|&y| h[x][y].to_string()).collect::<Vec<_>>().join("   "));
    }
    let r = |x: usize, y: usize| hom_ext(&mods[x], &mods[y], &a3);
    let (mut agree_h, mut agree_ar, mut wrong, mut ext) = (0, 0, 0, vec![]);
    for &m in &order { for &n in &order {
        if h[m][n] == r(m, n).0 { agree_h += 1 }
        if r(m, n).1 == tau_of(&k.tinv, m).map_or(0, |t| h[n][t]) { agree_ar += 1 }
        if r(m, n).1 != tau_of(&k.tinv, m).map_or(0, |t| h[t][n]) { wrong += 1 }
        if r(m, n).1 != 0 { ext.push(format!("({}, {})", show(&mods[m]), show(&mods[n]))) }
    } }
    println!("Hom by hammocks = Hom by Ringel rank: {} of 36 pairs", agree_h);
    println!("nonzero Ext^1(M, N): {}", ext.join(", "));
    println!("AR formula Ext^1(M, N) = D Hom(N, tau M): {} of 36 pairs agree", agree_ar);
    println!("mistake, Hom(tau M, N) in its place: {} of 36 pairs wrong", wrong);
    let r3 = roots(3, &a3, 3); println!("positive roots of A_3: {}; knitted modules: {}", r3.len(), nm);
    let bad = knit(3, &a3, 40, false, Some(vec![0, 1, 0]));
    let i010 = bad.mods.iter().position(|v| *v == vec![0, 1, 0]).unwrap();
    println!("mistake, drop 010 from the middle at 011: tau^-1(011) = 111 - 011 = {}; {} modules, 010 taken as injective: {}",
             show(&bad.mods[4]), bad.mods.len(), yn(bad.inj.contains(&i010)));
    let n4 = 1 + d4.iter().map(|p| p.1).max().unwrap();      // 4 vertices
    let p4 = paths(n4, &d4); println!("D_4 = 1, 2, 3 -> 4 over Q; projectives = {}", joined(&p4, &(0..n4).collect::<Vec<_>>(), ", "));
    let dk = knit(n4, &d4, 40, false, None);
    for i in 0..n4 {
        let mut o = vec![i];
        while let Some(y) = tinv_of(&dk.tinv, *o.last().unwrap()) { o.push(y) }
        println!("D_4 tau-orbit of P{}: {}", i + 1, joined(&dk.mods, &o, ", "));
    }
    let (dtr_ok, droots) = (dk.tinv.iter().all(|&(x, y)| dtr(n4, &d4, &dk.mods[y]).0 == dk.mods[x]), roots(n4, &d4, 3));
    let same = sorted(droots.clone()) == sorted(dk.mods.clone());
    println!("D_4: {} modules, {} positive roots, same set: {}; D Tr agrees on all {} meshes: {}",
             dk.mods.len(), droots.len(), yn(same), dk.tinv.len(), yn(dtr_ok));
    let km = knit(2, &k2, 8, false, None); let all: Vec<usize> = (0..km.mods.len()).collect();
    println!("Kronecker 1 => 2: knitting gives {} ... injectives found: {} ; roots in box 0..9: {}",
             joined(&km.mods, &all, ", "), km.inj.len(), roots(2, &k2, 9).len());
    let want: Vec<V> = vec![vec![0, 0, 1], vec![0, 1, 1], vec![1, 1, 1], vec![0, 1, 0], vec![1, 1, 0], vec![1, 0, 0]];
    assert!(order.iter().map(|&i| mods[i].clone()).collect::<Vec<V>>() == want);
    assert!(sorted(k.inj.iter().map(|&i| mods[i].clone()).collect()) == cols && sorted(r3) == sorted(mods.clone()));
    assert!(k.tinv.iter().all(|&(x, y)| dtr(3, &a3, &mods[y]).0 == mods[x]));
    assert!(agree_h == 36 && agree_ar == 36 && wrong > 0);
    assert!(dk.mods.len() == 12 && same && dtr_ok && dk.inj.len() == 4);
    assert!(km.inj.is_empty() && km.mods.iter().all(|v| v[1] - v[0] == 1) && bad.mods[4] == vec![1, 0, 0]);
    println!("ALL CHECKS PASS");
}

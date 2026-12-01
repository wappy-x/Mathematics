// Action groupoids -- the same check as the Python, in Rust.  No crates.  A group G
// acting on a set X gives X//G: one object per member of X and one arrow g: x -> g.x
// for every pair (g, x).  Road one builds the arrows, finds components and counts
// the arrows from each object to itself; road two is the closed form |X| / |G|.
type Fr = (i64, i64);                       // an exact fraction (numerator, denominator)
type Arrow = (usize, usize, usize);         // (g, source, target)
fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a } else { gcd(b, a % b) } }
fn frac(n: i64, d: i64) -> Fr { let g = gcd(n, d); (n / g, d / g) }
fn add(p: Fr, q: Fr) -> Fr { frac(p.0 * q.1 + q.0 * p.1, p.1 * q.1) }
fn show(p: Fr) -> String { if p.1 > 1 { format!("{}/{}", p.0, p.1) } else { p.0.to_string() } }
fn total(ws: impl Iterator<Item = Fr>) -> Fr { let mut s = (0, 1); for w in ws { s = add(s, w); } s }
fn join<T: ToString>(v: &[T], sep: &str) -> String { v.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(sep) }
fn perms(items: &[usize]) -> Vec<Vec<usize>> {   // every ordering, in dictionary order
    if items.is_empty() { return vec![vec![]]; }
    let mut out = vec![];
    for &x in items {
        let rest: Vec<usize> = items.iter().cloned().filter(|&y| y != x).collect();
        for p in perms(&rest) { let mut q = vec![x]; q.extend(p); out.push(q); }
    }
    out
}
fn upto(n: usize) -> Vec<usize> { (0..n).collect() }
fn action(n: usize, group: &[Vec<usize>]) -> Vec<Arrow> {
    group.iter().enumerate().flat_map(|(g, p)| (0..n).map(move |x| (g, x, p[x]))).collect()
}
fn groupoid(objs: &[usize], arrows: &[Arrow]) -> (Vec<Vec<usize>>, Vec<usize>) {
    let top = objs.iter().max().unwrap() + 1;
    let (mut seen, mut comps) = (vec![false; top], vec![]);
    for &s in objs {
        if seen[s] { continue; }
        seen[s] = true;
        let (mut members, mut todo) = (vec![s], vec![s]);
        while let Some(x) = todo.pop() {
            for &(_, a, b) in arrows {
                if a == x && !seen[b] { seen[b] = true; members.push(b); todo.push(b); }
            }
        }
        members.sort();
        comps.push(members);
    }
    let mut aut = vec![0; top];
    for &(_, a, b) in arrows { if a == b { aut[a] += 1; } }
    (comps, aut)
}
fn card(objs: &[usize], arrows: &[Arrow]) -> Fr {
    let (comps, aut) = groupoid(objs, arrows);
    total(comps.iter().map(|c| frac(1, aut[c[0]] as i64)))
}
fn graphs(n: usize) -> (usize, Vec<Vec<usize>>) {   // S_n relabelling graphs on n vertices
    let mut pairs = vec![];
    for i in 0..n { for j in i + 1..n { pairs.push((i, j)); } }
    let m = 1usize << pairs.len();
    let mv = |p: &Vec<usize>, g: usize| -> usize {
        let mut out = 0;
        for (k, &(i, j)) in pairs.iter().enumerate() {
            if g >> k & 1 == 1 {
                let e = (p[i].min(p[j]), p[i].max(p[j]));
                out += 1 << pairs.iter().position(|&q| q == e).unwrap();
            }
        }
        out
    };
    (m, perms(&upto(n)).iter().map(|p| (0..m).map(|g| mv(p, g)).collect()).collect())
}
fn orders(n: usize) -> Vec<Arrow> {   // S_n relabelling the n! linear orders
    let ps = perms(&upto(n));
    let grp: Vec<Vec<usize>> = ps.iter().map(|s| ps.iter().map(|q| {
        let r: Vec<usize> = q.iter().map(|&x| s[x]).collect();
        ps.iter().position(|t| *t == r).unwrap() }).collect()).collect();
    action(ps.len(), &grp)
}
fn rank2(rows: &[usize], n: usize) -> usize {   // rank over F2, rows as bit masks
    let (mut rows, mut r) = (rows.to_vec(), 0);
    for c in 0..n {
        let piv = match (r..n).find(|&i| rows[i] >> c & 1 == 1) { Some(i) => i, None => continue };
        rows.swap(r, piv);
        for i in 0..n { if i != r && rows[i] >> c & 1 == 1 { rows[i] ^= rows[r]; } }
        r += 1;
    }
    r
}
fn main() {
    let nm = ['a', 'b', 'c'];
    let z2 = vec![vec![0, 1, 2], vec![1, 0, 2]];   // e leaves all; s swaps a and b
    let arr = action(3, &z2);
    let (comps, aut) = groupoid(&upto(3), &arr);
    println!("Z/2 on a, b, c: objects 3, arrows {} = 3 x 2", arr.len());
    let ws: Vec<String> = arr.iter().map(|&(g, a, b)| format!("{}:{}->{}", ['e', 's'][g], nm[a], nm[b])).collect();
    println!("arrows: {}", ws.join(" "));
    for c in &comps {
        let names: Vec<char> = c.iter().map(|&x| nm[x]).collect();
        println!("component {}: vertex group at {} of order {}, weight 1/{}", join(&names, ", "), nm[c[0]], aut[c[0]], aut[c[0]]);
    }
    let k = card(&upto(3), &arr);
    let terms: Vec<String> = comps.iter().map(|c| format!("1/{}", aut[c[0]])).collect();
    println!("cardinality {} = {}; |X| / |G| = 3 / 2 = {}", terms.join(" + "), show(k), show(frac(3, 2)));
    let fix: Vec<usize> = z2.iter().map(|p| (0..3).filter(|&x| p[x] == x).count()).collect();
    println!("orbit count X/G: {} by listing, Burnside ({} + {}) / 2 = {}", comps.len(), fix[0], fix[1], (fix[0] + fix[1]) / 2);
    let sk = vec![0, 2];
    let sarr: Vec<Arrow> = arr.iter().cloned().filter(|t| sk.contains(&t.1) && sk.contains(&t.2)).collect();
    println!("skeleton on a, c: objects 2, arrows {}, cardinality {}", sarr.len(), show(card(&sk, &sarr)));
    for (name, gp) in [("Z/3 turning a, b, c", vec![vec![0, 1, 2], vec![1, 2, 0], vec![2, 0, 1]]),
                       ("Z/2 moving nothing", vec![vec![0, 1, 2], vec![0, 1, 2]])] {
        println!("{}: {} class(es), cardinality {}", name, groupoid(&upto(3), &action(3, &gp)).0.len(), show(card(&upto(3), &action(3, &gp))));
    }
    let lin = total((0..6).map(|n| card(&upto(perms(&upto(n)).len()), &orders(n))));
    println!("mistakes: every object {}, |Aut| not 1/|Aut| {}, orbits {}, linear orders, sizes 0 to 5, {}",
        show(total((0..3).map(|x| frac(1, aut[x] as i64)))),
        show(total(comps.iter().map(|c| frac(aut[c[0]] as i64, 1)))), comps.len(), show(lin));
    for n in [3, 4] {
        let (m, grp) = graphs(n);
        let garr = action(m, &grp);
        let (gc, ga) = groupoid(&upto(m), &garr);
        let gk = card(&upto(m), &garr);
        println!("graphs on {} vertices: {} labelled, {} relabellings, {} classes", n, m, grp.len(), gc.len());
        println!("  class sizes {}", join(&gc.iter().map(|c| c.len()).collect::<Vec<_>>(), " "));
        println!("  symmetries  {}", join(&gc.iter().map(|c| ga[c[0]]).collect::<Vec<_>>(), " "));
        println!("  cardinality {}; {} / {} = {}", show(gk), m, grp.len(), show(frac(m as i64, grp.len() as i64)));
        assert!(gk == frac(m as i64, grp.len() as i64) && gc.iter().all(|c| c.len() * ga[c[0]] == grp.len()));
    }
    let mut count = 0;
    for n in 1..6usize {   // every action of Z/m on a set of n points
        for p in perms(&upto(n)) {
            for m in 1..7i64 {
                let mut pw = vec![upto(n)];
                for _ in 0..m - 1 { let nx: Vec<usize> = pw.last().unwrap().iter().map(|&x| p[x]).collect(); pw.push(nx); }
                let back: Vec<usize> = pw.last().unwrap().iter().map(|&x| p[x]).collect();
                if back != upto(n) { continue; }
                assert!(card(&upto(n), &action(n, &pw)) == frac(n as i64, m));
                count += 1;
            }
        }
    }
    println!("every action of Z/m, m = 1 to 6, on 1 to 5 points: {} actions, cardinality |X|/m in each", count);
    let lst: Vec<usize> = (0..9).map(|n| perms(&upto(n)).len()).collect();   // n! by listing
    let der: Vec<i64> = (0..9).map(|n| perms(&upto(n)).iter().filter(|p| (0..n).all(|i| p[i] != i)).count() as i64).collect();
    println!("bijections of an n-set, n = 0 to 8: {}", join(&lst, " "));
    let (mut fl, mut e, mut part) = (vec![1.0f64], 0.0f64, vec![]);
    for n in 0..21 {
        if n > 0 { let x = fl[n - 1] * n as f64; fl.push(x); }
        e += 1.0 / fl[n]; part.push(e);
    }
    println!("cardinality summed to n = 0 .. 6: {}", join(&part[..7].iter().map(|x| format!("{:.6}", x)).collect::<Vec<_>>(), " "));
    let (mut d, mut f) = (vec![1i64, 0], 1i64);
    for n in 2..16 { let x = (n as i64 - 1) * (d[n - 1] + d[n - 2]); d.push(x); }
    for n in 1..16 { f *= n; }
    println!("to n = 20: {:.12}; derangement road 15! / D(15) = {} / {} = {:.12}", e, f, d[15], f as f64 / d[15] as f64);
    let mut sub = 0.0f64;
    for n in 0..21 { for k in 0..n + 1 { sub += 1.0 / (fl[k] * fl[n - k]); } }
    println!("finite sets with a chosen subset: {:.12}; e x e = {:.12}", sub, e * e);
    let mut gl = vec![1i64];
    for n in 1..7u32 { let mut g = 1i64; for i in 0..n { g *= 2i64.pow(n) - 2i64.pow(i); } gl.push(g); }
    let gll: Vec<i64> = (1..4usize).map(|n| (0..1usize << (n * n))
        .filter(|&v| rank2(&(0..n).map(|i| v >> (n * i) & ((1 << n) - 1)).collect::<Vec<_>>(), n) == n).count() as i64).collect();
    println!("|GL(n, F2)| by listing, n = 1 to 3: {}; by formula, n = 0 to 6: {}", join(&gll, " "), join(&gl, " "));
    println!("F2 vector spaces, cardinality to n = 6: {:.12}", gl.iter().map(|&g| 1.0 / g as f64).sum::<f64>());
    assert!(k == frac(3, 2) && card(&sk, &sarr) == k && (fix[0] + fix[1]) / 2 == comps.len());
    assert!((0..9).all(|n| lst[n] as f64 == fl[n]) && der[2..] == d[2..9]);
    assert!((e - f as f64 / d[15] as f64).abs() < 1e-11 && (sub - e * e).abs() < 1e-10);
    assert!(gll[..] == gl[1..4]);
    println!("ALL CHECKS PASS");
}

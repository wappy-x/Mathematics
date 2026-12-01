// Sheaves on a site -- the check behind the card.  Rust std only, no crates.  A space is a list
// of open sets, each a bitmask of points.  A presheaf is (n, res): n[u] sections over open u,
// numbered 0..n[u]-1, and res[(u, v)][x], the section x cut down to v.  Road 1: the plus
// construction twice.  Road 2: locally constant functions counted directly.  Road 3: maps.
use std::collections::{HashMap, HashSet};

#[derive(Clone)]
struct Pre { n: Vec<usize>, res: HashMap<(usize, usize), Vec<usize>> }
type Key = (usize, Vec<usize>, Vec<usize>);
fn sub(v: u32, u: u32) -> bool { v & u == v }
fn down(sp: &[u32], u: u32) -> Vec<usize> { (0..sp.len()).filter(|&i| sub(sp[i], u)).collect() }
fn sieves(sp: &[u32], u: u32) -> Vec<Vec<usize>> { // opens inside u, closed under shrinking
    let d = down(sp, u);
    (0..1usize << d.len()).map(|bits| (0..d.len()).filter(|j| bits >> j & 1 == 1).map(|j| d[j]).collect::<Vec<_>>())
        .filter(|s| s.iter().all(|&i| down(sp, sp[i]).iter().all(|k| s.contains(k)))).collect()
}
fn covers(sp: &[u32], u: u32, s: &[usize], rule: &str) -> bool {
    match rule {
        "all" => true,                                         // every sieve covers
        "chaotic" => s.contains(&sp.iter().position(|&v| v == u).unwrap()), // only u covers
        "nonempty" if s.is_empty() => false,                   // the empty cover banned
        _ => s.iter().fold(0, |a, &i| a | sp[i]) == u,         // the usual open covers
    }
}
fn konst(sp: &[u32], k: usize) -> Pre {
    let mut res = HashMap::new();
    for i in 0..sp.len() { for j in down(sp, sp[i]) { res.insert((i, j), (0..k).collect()); } }
    Pre { n: vec![k; sp.len()], res }
}
fn times(p: &Pre, q: &Pre) -> Pre { // the product presheaf: pairs, cut down side by side
    let mut res = HashMap::new();
    for (&(i, j), r) in &p.res {
        let row = (0..p.n[i] * q.n[i]).map(|x| r[x / q.n[i]] * q.n[j] + q.res[&(i, j)][x % q.n[i]]);
        res.insert((i, j), row.collect());
    }
    Pre { n: p.n.iter().zip(&q.n).map(|(a, b)| a * b).collect(), res }
}
fn odometer(sizes: &[usize]) -> Vec<Vec<usize>> { // every tuple, last place fastest
    let mut out = vec![vec![]];
    for &m in sizes {
        out = out.iter().flat_map(|t| (0..m).map(move |v| { let mut t = t.clone(); t.push(v); t })).collect();
    }
    out
}
fn matching(sp: &[u32], p: &Pre, s: &[usize]) -> Vec<Vec<usize>> { // agree when cut down
    let sizes: Vec<usize> = s.iter().map(|&i| p.n[i]).collect();
    odometer(&sizes).into_iter().filter(|x| {
        (0..s.len()).all(|a| (0..s.len()).all(|b| !sub(sp[s[b]], sp[s[a]]) || p.res[&(s[a], s[b])][x[a]] == x[b]))
    }).collect()
}
fn at(s: &[usize], x: &[usize], j: usize) -> usize { x[s.iter().position(|&k| k == j).unwrap()] }
fn plus(sp: &[u32], p: &Pre, rule: &str) -> (Pre, HashMap<(usize, usize), usize>) {
    let mut cls: HashMap<Key, usize> = HashMap::new();
    let mut reps: Vec<Vec<(Vec<usize>, Vec<usize>)>> = vec![];
    for (i, &u) in sp.iter().enumerate() {
        let cs: Vec<Vec<usize>> = sieves(sp, u).into_iter().filter(|s| covers(sp, u, s, rule)).collect();
        let mut r: Vec<(Vec<usize>, Vec<usize>)> = vec![];
        for s in &cs {
            for x in matching(sp, p, s) {
                let found = r.iter().position(|(s2, x2)| cs.iter().any(|t| { // same germ
                    t.iter().all(|j| s.contains(j) && s2.contains(j)) && t.iter().all(|&j| at(s, &x, j) == at(s2, x2, j))
                }));
                let c = found.unwrap_or_else(|| { r.push((s.clone(), x.clone())); r.len() - 1 });
                cls.insert((i, s.clone(), x), c);
            }
        }
        reps.push(r);
    }
    let mut res = HashMap::new();
    for (i, &u) in sp.iter().enumerate() {
        for j in down(sp, u) {
            let row = reps[i].iter().map(|(s, x)| {
                let t: Vec<usize> = s.iter().cloned().filter(|&k| sub(sp[k], sp[j])).collect();
                let y: Vec<usize> = t.iter().map(|&k| at(s, x, k)).collect();
                cls[&(j, t, y)]
            });
            res.insert((i, j), row.collect());
        }
    }
    let mut unit = HashMap::new();
    for (i, &u) in sp.iter().enumerate() {
        for a in 0..p.n[i] {
            let d = down(sp, u);
            unit.insert((i, a), cls[&(i, d.clone(), d.iter().map(|&k| p.res[&(i, k)][a]).collect())]);
        }
    }
    (Pre { n: reps.iter().map(|r| r.len()).collect(), res }, unit)
}
fn sheafify(sp: &[u32], p: &Pre, rule: &str) -> (Pre, Pre, HashMap<(usize, usize), usize>) {
    let (p1, e1) = plus(sp, p, rule);
    let (p2, e2) = plus(sp, &p1, rule);
    (p1, p2, e1.iter().map(|(&k, &v)| (k, e2[&(k.0, v)])).collect()) // the unit P -> P++
}
fn is_sheaf(sp: &[u32], p: &Pre, rule: &str, separated_only: bool) -> bool {
    for (i, &u) in sp.iter().enumerate() {
        for s in sieves(sp, u).iter().filter(|s| covers(sp, u, s, rule)) {
            let mut amal: HashMap<Vec<usize>, usize> = HashMap::new();
            for a in 0..p.n[i] { *amal.entry(s.iter().map(|&j| p.res[&(i, j)][a]).collect()).or_insert(0) += 1; }
            if amal.values().any(|&c| c > 1) { return false; }
            if !separated_only && amal.len() != matching(sp, p, s).len() { return false; }
        }
    }
    true
}
fn locally_constant(sp: &[u32], u: u32, k: usize) -> usize { // road 2: constant near each point
    let pts: Vec<usize> = (0..3).filter(|p| u >> p & 1 == 1).collect();
    let near: Vec<u32> = pts.iter().map(|&p| *sp.iter().filter(|&&v| v >> p & 1 == 1).min_by_key(|v| v.count_ones()).unwrap()).collect();
    odometer(&vec![k; pts.len()]).iter().filter(|f| {
        (0..pts.len()).all(|a| (0..pts.len()).all(|b| near[a] >> pts[b] & 1 == 0 || f[a] == f[b]))
    }).count()
}
fn nat(sp: &[u32], p: &Pre, q: &Pre) -> Vec<Vec<Vec<usize>>> { // every natural map, brute force
    let fns: Vec<Vec<Vec<usize>>> = (0..sp.len()).map(|i| odometer(&vec![q.n[i]; p.n[i]])).collect();
    let sizes: Vec<usize> = fns.iter().map(|f| f.len()).collect();
    odometer(&sizes).into_iter().map(|c| (0..sp.len()).map(|i| fns[i][c[i]].clone()).collect::<Vec<_>>())
        .filter(|comps: &Vec<Vec<usize>>| (0..sp.len()).all(|i| down(sp, sp[i]).iter().all(|&j| {
            (0..p.n[i]).all(|a| comps[j][p.res[&(i, j)][a]] == q.res[&(i, j)][comps[i][a]])
        }))).collect()
}
fn main() {
    let (two, sier, three): ([u32; 4], [u32; 3], Vec<u32>) = ([0b00, 0b01, 0b10, 0b11], [0b00, 0b01, 0b11], (0..8).collect());
    let name = |u: u32| match u { 0 => "empty", 1 => "{a}", 2 => "{b}", 3 => "{a,b}", _ => "{a,b,c}" };
    println!("presheaf P: constant, value set Z/2 = {{0, 1}}, on discrete {{a, b}}");
    let p = konst(&two, 2);
    let (p1, p2, eta) = sheafify(&two, &p, "open");
    for (i, &u) in two.iter().enumerate() {
        let lc = locally_constant(&two, u, 2);
        println!("over {}: P {}, P+ {}, P++ {}, locally constant {}", name(u), p.n[i], p1.n[i], p2.n[i], lc);
        assert_eq!(p2.n[i], lc); // road 1 (plus twice) against road 2 (direct)
    }
    let fams: Vec<usize> = [&p, &p1].iter().map(|q| matching(&two, q, &[0, 1, 2]).len()).collect();
    println!("matching families on the cover {{a}},{{b}}: for P {} | for P+ {}", fams[0], fams[1]);
    let flags: Vec<(bool, bool)> = [&p, &p1, &p2].iter().map(|q| (is_sheaf(&two, q, "open", true), is_sheaf(&two, q, "open", false))).collect();
    let yn = |f: (bool, bool)| format!("{}, {}", if f.0 { "yes" } else { "no" }, if f.1 { "yes" } else { "no" });
    println!("separated, sheaf: P {} | P+ {} | P++ {}", yn(flags[0]), yn(flags[1]), yn(flags[2]));
    assert_eq!(flags, vec![(false, false), (true, false), (true, true)]);
    assert_eq!(fams[1], p2.n[1] * p2.n[2]); // a sheaf's sections over X are free pairs
    let f = Pre { n: vec![1, 2, 3, 6], res: HashMap::from([ // 2 values at a, 3 at b, pairs over X
        ((0, 0), vec![0]), ((1, 1), vec![0, 1]), ((2, 2), vec![0, 1, 2]), ((3, 3), (0..6).collect()),
        ((1, 0), vec![0, 0]), ((2, 0), vec![0, 0, 0]), ((3, 0), vec![0; 6]),
        ((3, 1), (0..6).map(|x| x / 3).collect()), ((3, 2), (0..6).map(|x| x % 3).collect())]) };
    println!("test sheaf F: sections over each open {} {} {} {}", f.n[0], f.n[1], f.n[2], f.n[3]);
    assert!(is_sheaf(&two, &f, "open", false));
    let (left, right) = (nat(&two, &p2, &f), nat(&two, &p, &f));
    let pulled: HashSet<Vec<Vec<usize>>> = left.iter()
        .map(|th| (0..4).map(|i| (0..p.n[i]).map(|a| th[i][eta[&(i, a)]]).collect()).collect()).collect();
    println!("maps aP -> F {} | maps P -> F {} | distinct after the unit {}", left.len(), right.len(), pulled.len());
    assert!(left.len() == pulled.len() && pulled == right.into_iter().collect()); // a bijection
    let q3 = sheafify(&two, &konst(&two, 3), "open").1;
    let pq = sheafify(&two, &times(&p, &konst(&two, 3)), "open").1;
    println!("product: a(P x Q) over X {} | aP x aQ over X {}", pq.n[3], p2.n[3] * q3.n[3]);
    assert_eq!(pq.n, p2.n.iter().zip(&q3.n).map(|(a, b)| a * b).collect::<Vec<_>>());
    let t1 = sheafify(&two, &konst(&two, 1), "open").1.n;
    println!("terminal: a(1) over each open {} {} {} {}", t1[0], t1[1], t1[2], t1[3]);
    println!("what breaks: one plus only, over X {}", p1.n[3]);
    let mut broke = vec![];
    for rule in ["nonempty", "all", "chaotic"] {
        let pb = sheafify(&two, &p, rule).1;
        println!("what breaks: coverage {}, over X {}, over empty {}", rule, pb.n[3], pb.n[0]);
        broke.push((pb.n[3], pb.n[0]));
    }
    assert!(t1 == vec![1; 4] && p1.n == vec![1, 2, 2, 2] && broke == vec![(2, 2), (1, 1), (2, 2)]); // by hand
    let t3 = (sheafify(&three, &konst(&three, 2), "open").1.n[7], locally_constant(&three, 7, 2));
    println!("try: three points, over {{a,b,c}} {} | direct {}", t3.0, t3.1);
    println!("try: values Z/3, over {{a,b}} {}", q3.n[3]);
    let (s2, lc): (Vec<usize>, Vec<usize>) = (sheafify(&sier, &konst(&sier, 2), "open").1.n, sier.iter().map(|&u| locally_constant(&sier, u, 2)).collect());
    println!("try: Sierpinski, over empty, {{a}}, {{a,b}}: {} {} {} | direct {} {} {}", s2[0], s2[1], s2[2], lc[0], lc[1], lc[2]);
    assert!(s2 == lc && t3.0 == t3.1 && q3.n == two.iter().map(|&u| locally_constant(&two, u, 3)).collect::<Vec<_>>()); // road 1 = road 2
    println!("ALL CHECKS PASS");
}

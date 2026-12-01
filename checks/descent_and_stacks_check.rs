// Descent and stacks -- the same check as the Python, in Rust.  No crates.
// A belt 400 cm round is sampled every 5 cm: 80 points.  Strip U runs from
// -10 cm to 210 cm, strip V from 190 cm to 410 cm, so they overlap in two
// splices: A round 0 cm and B round 200 cm.  A line bundle with a length on
// each fibre is glued from plain strips by a sign on each piece of each
// overlap: +1 keeps the face, -1 flips it.  Road 1 lists all gluing data, keeps
// those passing the cocycle test and sorts them into gauge orbits.  Road 2
// glues the two unit vectors over every point and measures the glued edges.
// Road 3 counts gluings for any finite group against its conjugacy classes.
use std::collections::{HashMap, HashSet};
const N: usize = 80; const STEP: i64 = 5;
type Set = Vec<bool>;
type Slot = (usize, usize, Set); type Class = (Vec<i32>, usize, usize);

fn arc(a: i64, b: i64) -> Set {
    let (mut s, mut p) = (vec![false; N], a);
    while p <= b { s[p.div_euclid(STEP).rem_euclid(N as i64) as usize] = true; p += STEP; }
    s
}
fn and(a: &Set, b: &Set) -> Set { (0..N).map(|x| a[x] && b[x]).collect() }
fn first(s: &Set) -> usize { (0..N).find(|&x| s[x]).unwrap() }
fn pieces(s: &Set) -> Vec<Set> {
    let (mut left, mut out) = (s.clone(), vec![]);
    while left.iter().any(|&b| b) {
        let (mut todo, mut comp) = (vec![first(&left)], vec![false; N]);
        while let Some(x) = todo.pop() {
            if left[x] { left[x] = false; comp[x] = true; todo.push((x + 1) % N); todo.push((x + N - 1) % N); }
        }
        out.push(comp);
    }
    out
}
fn find(par: &Vec<usize>, mut x: usize) -> usize { while par[x] != x { x = par[x]; } x }
fn signs(m: usize, k: usize) -> Vec<i32> { (0..k).map(|t| 1 - 2 * ((m >> t) & 1) as i32).collect() }
fn val(d: &[i32], slots: &[Slot], i: usize, j: usize, x: usize) -> i32 {
    slots.iter().zip(d).find(|((a, b, p), _)| *a == i && *b == j && p[x]).unwrap().1.clone()
}
fn descent(cover: &[Set]) -> (Vec<Slot>, usize, Vec<Vec<i32>>, usize, Vec<Class>) {
    let n = cover.len();
    let (mut slots, mut tri, mut gslots) = (vec![], vec![], vec![]);
    for i in 0..n { for j in 0..n { for p in pieces(&and(&cover[i], &cover[j])) { slots.push((i, j, p)); } } }
    for i in 0..n { for j in 0..n { for k in 0..n {
        for p in pieces(&and(&and(&cover[i], &cover[j]), &cover[k])) { tri.push((i, j, k, first(&p))); }
    } } }
    for i in 0..n { for p in pieces(&cover[i]) { gslots.push((i, p)); } }
    let total = 1usize << slots.len();
    let good: Vec<Vec<i32>> = (0..total).map(|m| signs(m, slots.len())).filter(|d| tri.iter().all(|&(i, j, k, x)|
        val(d, &slots, i, j, x) * val(d, &slots, j, k, x) == val(d, &slots, i, k, x))).collect();
    let gauges: Vec<Vec<i32>> = (0..1usize << gslots.len()).map(|m| signs(m, gslots.len())).collect();
    let act = |g: &Vec<i32>, d: &Vec<i32>| -> Vec<i32> {
        let gv = |i: usize, x: usize| gslots.iter().zip(g).find(|((a, p), _)| *a == i && p[x]).unwrap().1.clone();
        slots.iter().zip(d).map(|((i, j, p), s)| gv(*i, first(p)) * s * gv(*j, first(p))).collect()
    };
    let (mut seen, mut classes) = (HashSet::new(), vec![]);
    for d in &good {
        if !seen.contains(d) {
            let orbit: HashSet<Vec<i32>> = gauges.iter().map(|g| act(g, d)).collect();
            let aut = gauges.iter().filter(|g| act(g, d) == *d).count();
            classes.push((d.clone(), orbit.len(), aut));
            seen.extend(orbit);
        }
    }
    (slots, total, good, gauges.len(), classes)
}
fn glue(cover: &[Set], slots: &[Slot], d: &[i32]) -> (usize, usize, Vec<i64>) {
    let mut nodes = vec![];
    for i in 0..cover.len() { for x in 0..N { if cover[i][x] { for s in [1, -1] { nodes.push((i, x, s)); } } } }
    let idx: HashMap<(usize, usize, i32), usize> = nodes.iter().enumerate().map(|(t, &v)| (v, t)).collect();
    let mut same: Vec<usize> = (0..nodes.len()).collect();
    for &(i, x, s) in &nodes {
        for j in 0..cover.len() {
            if cover[j][x] {
                let (a, b) = (find(&same, idx[&(j, x, s)]), find(&same, idx[&(i, x, val(d, slots, i, j, x) * s)]));
                same[a] = b;
            }
        }
    }
    let mut near = same.clone();
    for &(i, x, s) in &nodes {
        if cover[i][(x + 1) % N] {
            let (a, b) = (find(&near, idx[&(i, x, s)]), find(&near, idx[&(i, (x + 1) % N, s)]));
            near[a] = b;
        }
    }
    let fibre: Vec<usize> = (0..N).map(|x| nodes.iter().enumerate().filter(|(_, v)| v.1 == x)
        .map(|(t, _)| find(&same, t)).collect::<HashSet<_>>().len()).collect();
    let pts: HashSet<usize> = (0..nodes.len()).map(|t| find(&same, t)).collect();
    let mut edges: HashMap<usize, i64> = HashMap::new();
    for p in pts { *edges.entry(find(&near, p)).or_insert(0) += STEP; }
    let mut e: Vec<i64> = edges.into_values().collect(); e.sort();
    (*fibre.iter().min().unwrap(), *fibre.iter().max().unwrap(), e)
}
type P = Vec<usize>;
fn comp(p: &P, q: &P) -> P { q.iter().map(|&t| p[t]).collect() }
fn inv(p: &P) -> P { let mut r = vec![0; p.len()]; for t in 0..p.len() { r[p[t]] = t; } r }
fn by_gluing(g: &[P]) -> Vec<usize> {
    let act = |x: &P, y: &P, a: &P| comp(&comp(x, a), &inv(y));
    let (mut seen, mut auts) = (HashSet::new(), vec![]);
    for a in g { for b in g {
        if !seen.contains(&(a.clone(), b.clone())) {
            for x in g { for y in g { seen.insert((act(x, y, a), act(x, y, b))); } }
            auts.push(g.iter().map(|x| g.iter().filter(|y| act(x, y, a) == *a && act(x, y, b) == *b).count()).sum());
        }
    } }
    auts.sort(); auts
}
fn by_conjugacy(g: &[P]) -> Vec<usize> {
    let (mut seen, mut cents) = (HashSet::new(), vec![]);
    for a in g {
        if !seen.contains(a) {
            for x in g { seen.insert(comp(&comp(x, a), &inv(x))); }
            cents.push(g.iter().filter(|x| comp(x, a) == comp(a, x)).count());
        }
    }
    cents.sort(); cents
}
fn sg(s: i32) -> &'static str { if s > 0 { "+1" } else { "-1" } }
fn join<T: ToString>(v: &[T], sep: &str) -> String { v.iter().map(|t| t.to_string()).collect::<Vec<_>>().join(sep) }
fn main() {
    let sp = [(-10i64, 210i64), (190, 410), (-5, 5)];
    let (u, v, w) = (arc(sp[0].0, sp[0].1), arc(sp[1].0, sp[1].1), arc(sp[2].0, sp[2].1)); let uv = and(&u, &v);
    println!("belt: {} points, {} cm apart, {} cm round; U from {} to {} cm, V from {} to {} cm", N, STEP, N as i64 * STEP, sp[0].0, sp[0].1, sp[1].0, sp[1].1);
    let cm = |x: usize| STEP * if x > 3 * N / 4 { x as i64 - N as i64 } else { x as i64 };
    let spl: Vec<String> = pieces(&uv).iter().zip(["A", "B"]).map(|(p, n)| { let mut xs: Vec<i64> = (0..N).filter(|&x| p[x]).map(cm).collect(); xs.sort(); format!("{} at {} cm", n, join(&xs, " ")) }).collect();
    println!("splices: {}", spl.join(", "));
    let (c2, c3) = ([u.clone(), v.clone()], [u.clone(), v.clone(), w.clone()]);
    let (slots, total, good, ng, classes) = descent(&c2);
    println!("cover U, V: {} sign slots, {} gluing sets, {} pass the cocycle test", slots.len(), total, good.len());
    let ab = |d: &Vec<i32>| format!("({}, {})", sg(val(d, &slots, 0, 1, 0)), sg(val(d, &slots, 0, 1, 40)));
    for d in &good {
        let (lo, hi, edges) = glue(&c2, &slots, d);
        let prod = val(d, &slots, 0, 1, 0) * val(d, &slots, 0, 1, 40);
        assert!(lo == 2 && hi == 2 && edges.len() == if prod > 0 { 2 } else { 1 });
        println!("glue {} on (A, B): product {}, fibre 2 points, edges {} cm: {}", ab(d), sg(prod),
                 join(&edges, " and "), if prod > 0 { "cylinder" } else { "Mobius band" });
    }
    println!("re-trivialisations: {}", ng);
    for (d, o, a) in &classes { println!("class of {}: orbit {}, automorphisms {}", ab(d), o, a); }
    let num: usize = classes.iter().map(|c| ng / c.2).sum();
    assert!(num == good.len() && good.len() == 4 && classes.len() == 2 && num % ng == 0);
    println!("groupoid cardinality: {} = {}/{} = {}", join(&classes.iter().map(|c| format!("1/{}", c.2)).collect::<Vec<_>>(), " + "), num, ng, num / ng);
    let (slots3, total3, good3, ng3, classes3) = descent(&c3);
    println!("cover U, V, W (patch W, {} to {} cm): {} slots, {} gluing sets, {} pass", sp[2].0, sp[2].1, slots3.len(), total3, good3.len());
    let a3: Vec<usize> = classes3.iter().map(|c| c.2).collect();
    println!("  re-trivialisations {}, classes {}, automorphisms {}, cardinality {}/{}", ng3, classes3.len(), join(&a3, " "), good3.len(), ng3);
    assert!(classes3.len() == 2 && a3 == vec![2, 2]);
    let shadow: Vec<usize> = [&u, &v, &uv].iter().map(|s| descent(&[(*s).clone()]).4.len()).collect();
    println!("classes on U {}, on V {}, on the splices {} (automorphisms {})", shadow[0], shadow[1], shadow[2], descent(&[uv.clone()]).4[0].2);
    println!("a sheaf of classes predicts {} on the belt; the belt has {}", shadow[0] * shadow[1], classes.len());
    assert!(shadow == vec![1, 1, 1] && classes.len() == 2);
    let groups: Vec<(&str, Vec<P>)> = vec![("Z/2", vec![vec![0, 1], vec![1, 0]]),
        ("Z/3", vec![vec![0, 1, 2], vec![1, 2, 0], vec![2, 0, 1]]),
        ("S3", vec![vec![0, 1, 2], vec![0, 2, 1], vec![1, 0, 2], vec![1, 2, 0], vec![2, 0, 1], vec![2, 1, 0]])];
    for (name, g) in &groups {
        let (a, c, l) = (by_gluing(g), by_conjugacy(g), g.len() * g.len());
        let s: usize = a.iter().map(|t| l / t).sum();
        assert!(a == c && s == l);
        println!("group {}: {} gluings, {} classes, automorphisms {}, sum 1/|Aut| = {}/{}", name, l, a.len(), join(&a, " "), s, l);
        assert!(*name != "Z/2" || a == classes.iter().map(|c| c.2).collect::<Vec<_>>());
    }
    println!("mistake 1, cocycle test dropped: {} gluing sets, not {}", total, good.len());
    let bad: Vec<i32> = slots3.iter().map(|(i, j, _)| if (*i, *j) == (0, 2) || (*i, *j) == (2, 0) { -1 } else { 1 }).collect();
    assert!(!good3.contains(&bad));
    println!("mistake 2, patch glued -1 to U, +1 to V: fibre over the patch has {} point, not 2", glue(&c3, &slots3, &bad).0);
    println!("mistake 3, re-trivialisation forgotten: {} bundles, not {}", good.len(), classes.len());
    println!("mistake 4, classes treated as a sheaf: {} class on the belt, not {}", shadow[0], classes.len());
    let pt = |r: f64, p: f64| { let t = std::f64::consts::PI * p / 200.0; format!("({:.1}, {:.1})", 210.0 + r * t.sin(), 150.0 - r * t.cos()) };
    println!("figure, U r=110 from {} to {}; V r=90 from {} to {}", pt(110.0, -10.0), pt(110.0, 210.0), pt(90.0, 190.0), pt(90.0, 410.0));
    println!("ALL CHECKS PASS");
}

// Sites and Grothendieck topologies -- the same check as the Python, in Rust.  No crates.
// A small category is a list of arrows (dom, cod) with a table for "f after g"; a sieve
// is a set of arrows into one object, kept as a bit mask.  Every claim is reached twice:
// filter against close up, brute force against a formula, union rule against canonical.
type Top = Vec<Vec<u64>>;
struct Cat { n_obj: usize, arrows: Vec<(usize, usize)>, t: Vec<Vec<i64>> }

fn make_cat(n_obj: usize, arrows: Vec<(usize, usize)>, comp: &dyn Fn(usize, usize) -> usize) -> Cat {
    let n = arrows.len();
    let t = (0..n).map(|f| (0..n).map(|g| if arrows[f].0 == arrows[g].1 { comp(f, g) as i64 } else { -1 })
        .collect()).collect();
    Cat { n_obj, arrows, t }
}
fn bits(m: u64) -> Vec<usize> { (0..64).filter(|i| m >> i & 1 == 1).collect() }
fn yn(b: bool) -> &'static str { if b { "yes" } else { "no" } }
fn into(cat: &Cat, c: usize) -> Vec<usize> { (0..cat.arrows.len()).filter(|&f| cat.arrows[f].1 == c).collect() }
fn families(cat: &Cat, c: usize) -> Vec<u64> {     // every set of arrows into c, as masks
    let fs = into(cat, c);
    (0..1u64 << fs.len()).map(|k| (0..fs.len()).filter(|i| k >> i & 1 == 1).map(|i| 1u64 << fs[i]).sum()).collect()
}
fn sieves(cat: &Cat, c: usize) -> Vec<u64> {       // road one: keep the families closed under shrinking
    let n = cat.t.len();
    families(cat, c).into_iter().filter(|&m| bits(m).iter().all(|&f| (0..n)
        .all(|g| cat.t[f][g] < 0 || m >> cat.t[f][g] & 1 == 1))).collect()
}
fn generated(cat: &Cat, c: usize) -> Vec<u64> {    // road two: close every family up, drop repeats
    let n = cat.t.len();
    let mut out: Vec<u64> = Vec::new();
    for m in families(cat, c) {
        let mut x = m;
        for f in bits(m) { for g in 0..n { if cat.t[f][g] >= 0 { x |= 1u64 << cat.t[f][g] } } }
        if !out.contains(&x) { out.push(x) }
    }
    out.sort();
    out
}
fn pullback(cat: &Cat, s: u64, f: usize) -> u64 {  // the arrows g into dom f with f after g in s
    into(cat, cat.arrows[f].0).into_iter().filter(|&g| s >> cat.t[f][g] & 1 == 1).map(|g| 1u64 << g).sum()
}
fn axioms(cat: &Cat, j: &Top) -> Option<(&'static str, usize, u64, u64)> {  // None if a topology
    for c in 0..cat.n_obj {
        if !j[c].contains(&into(cat, c).iter().map(|&f| 1u64 << f).sum()) { return Some(("1", c, 0, 0)) }
    }
    for c in 0..cat.n_obj {
        for &s in &j[c] {
            for f in into(cat, c) {
                if !j[cat.arrows[f].0].contains(&pullback(cat, s, f)) { return Some(("2", c, s, f as u64)) }
            }
        }
        for &s in &j[c] {
            for r in sieves(cat, c) {
                if !j[c].contains(&r) && bits(s).iter().all(|&f| j[cat.arrows[f].0].contains(&pullback(cat, r, f))) {
                    return Some(("3", c, s, r));
                }
            }
        }
    }
    None
}
fn all_topologies(cat: &Cat) -> Vec<Top> {          // road one: try every choice of covering sieves
    let pairs: Vec<(usize, u64)> = (0..cat.n_obj).flat_map(|c| sieves(cat, c).into_iter().map(move |s| (c, s))).collect();
    let mut found = Vec::new();
    for k in 0..1u64 << pairs.len() {
        let j: Top = (0..cat.n_obj).map(|c| (0..pairs.len()).filter(|&i| pairs[i].0 == c && k >> i & 1 == 1)
            .map(|i| pairs[i].1).collect()).collect();
        if axioms(cat, &j).is_none() { found.push(j) }
    }
    found
}
fn from_objects(cat: &Cat, k: usize) -> Top {       // road two: S covers c when it holds every arrow from K
    (0..cat.n_obj).map(|c| sieves(cat, c).into_iter().filter(|&s| into(cat, c).iter()
        .all(|&f| k >> cat.arrows[f].0 & 1 == 0 || s >> f & 1 == 1)).collect()).collect()
}
fn euclid(a: i64, b: i64) -> (i64, i64, i64) {     // (x, y, g) with x*a + y*b = g = gcd(a, b)
    if b == 0 { return (1, 0, a) }
    let (x, y, g) = euclid(b, a % b);
    (y, x - (a / b) * y, g)
}

fn main() {
    let open: [u64; 4] = [0, 1, 2, 3];               // open sets of {a, b} as point masks
    let name = ["{}", "{a}", "{b}", "{a,b}"];
    let arr: Vec<(usize, usize)> = (0..4).flat_map(|u| (0..4).filter(move |v| v & !u == 0).map(move |v| (v, u))).collect();
    let a2 = arr.clone();
    let x = make_cat(4, arr.clone(), &move |f, g| a2.iter().position(|&p| p == (a2[g].0, a2[f].1)).unwrap());
    let union = |s: u64| -> u64 { [1u64, 2].iter().filter(|&&p| bits(s).iter().any(|&f| arr[f].0 as u64 & p != 0)).sum() };
    let pts = |m: u64| m.count_ones() as i64;
    let rule = |test: &dyn Fn(u64, u64) -> bool| -> Top {
        (0..4).map(|c| sieves(&x, c).into_iter().filter(|&s| test(s, open[c])).collect()).collect() };
    let show = |s: u64| format!("[{}]", bits(s).iter().map(|&f| name[arr[f].0]).collect::<Vec<_>>().join(", "));
    let canonical_ok = |j: &Top| (0..4).all(|c| j[c].iter().all(|&s| open.iter().all(|&w|
        !bits(s).iter().all(|&f| (arr[f].0 as u64 | w) == w) || (open[c] | w) == w)));

    let cover = rule(&|s, u| union(s) == u);
    println!("sieves on {{a,b}}: {} of {} families of its open subsets", sieves(&x, 3).len(), families(&x, 3).len());
    for s in sieves(&x, 3) { println!("  {:<24} covers {{a,b}}: {}", show(s), yn(cover[3].contains(&s))) }
    for c in 0..4 { println!("open set {:<6} {} sieves, {} covering", name[c], sieves(&x, c).len(), cover[c].len()) }
    println!("sieves in all: {}, covering in all: {}", (0..4).map(|c| sieves(&x, c).len()).sum::<usize>(),
             cover.iter().map(|j| j.len()).sum::<usize>());
    println!("open-cover rule passes the three axioms: {}", yn(axioms(&x, &cover).is_none()));
    let mut tops = all_topologies(&x);
    let mut by_d: Vec<Top> = (0..16).map(|k| from_objects(&x, k)).collect();
    let d_ab = by_d[2 | 4].clone();
    tops.sort(); by_d.sort();
    println!("topologies on the site, by brute force over 2^14 rules: {}", tops.len());
    println!("topologies built from a set of open sets K: {}, the same list: {}", by_d.len(), yn(tops == by_d));
    println!("the open-cover rule is the one with K = {{a}}, {{b}}: {}", yn(d_ab == cover));
    let good: Vec<&Top> = tops.iter().filter(|j| canonical_ok(j)).collect();
    let canon: Top = (0..4).map(|c| { let mut v: Vec<u64> = Vec::new();
        for j in &good { for &s in &j[c] { if !v.contains(&s) { v.push(s) } } } v.sort(); v }).collect();
    println!("canonical topology (largest with every y(W) a sheaf) equals the open-cover rule: {}", yn(canon == cover));
    let no_empty = rule(&|s, u| union(s) == u && s != 0);
    println!("refusing the empty sieve on {{}}: {} covering sieves, topology {}, canonical {}",
             no_empty.iter().map(|j| j.len()).sum::<usize>(), yn(axioms(&x, &no_empty).is_none()), yn(no_empty == canon));
    let half = axioms(&x, &rule(&|s, u| 2 * pts(union(s)) >= pts(u))).unwrap();
    println!("mistake, half the points cover: axiom {} fails: {} on {} pulled back to {} gives {}",
             half.0, show(half.2), name[half.1], name[arr[half.3 as usize].0], show(pullback(&x, half.2, half.3 as usize)));
    let most = axioms(&x, &rule(&|s, u| pts(u) - pts(union(s)) <= 1)).unwrap();
    println!("mistake, one point may be missed: axiom {} fails: {} covers {}, locally {} does too, yet misses {} points",
             most.0, show(most.2), name[most.1], show(most.3), pts(open[most.1]) - pts(union(most.3)));
    let none = axioms(&x, &vec![vec![]; 4]).unwrap();
    println!("mistake, no sieve covers: axiom {} fails at {}", none.0, name[none.1]);
    let ga = vec![(0, 0), (0, 1), (0, 1), (1, 1)];   // the graph shape: idV, s, t : V -> E, idE
    let g = make_cat(2, ga, &|f, g| if f == 0 || f == 3 { g } else { f });
    let mut gt = all_topologies(&g);
    let mut gd: Vec<Top> = (0..4).map(|k| from_objects(&g, k)).collect();
    gt.sort(); gd.sort();
    println!("graph shape: sieves on V {}, on E {}; topologies {} by brute force, {} from sets of objects, same: {}",
             sieves(&g, 0).len(), sieves(&g, 1).len(), gt.len(), gd.len(), yn(gt == gd));
    let primes: Vec<i64> = (2..50).filter(|&p| (2..p).all(|q| p % q != 0)).collect();
    for (f, h) in [(2i64, 3i64), (2, 6)] {
        let (a, b, d) = euclid(f, h);
        let miss: Vec<i64> = primes.iter().copied().filter(|&p| f % p == 0 && h % p == 0).collect();
        println!("Zariski: D({}), D({}): {}*{} + {}*{} = {}; primes below 50 dividing both: {:?}", f, h, a, f, b, h, d, miss);
    }
    let odd = &primes[1..10];
    let pts_brute: Vec<i64> = odd.iter().map(|&p| if (0..p).any(|x| (x * x + 1) % p == 0) { 2 } else { 1 }).collect();
    let pts_mod4: Vec<i64> = odd.iter().map(|&p| if p % 4 == 1 { 2 } else { 1 }).collect();
    let shared = |p: i64| -> Vec<i64> { (0..p).filter(|&x| (x * x + 1) % p == 0 && 2 * x % p == 0).collect() };
    let odd_shared: Vec<i64> = odd.iter().flat_map(|&p| shared(p)).collect();
    println!("etale: points of Spec Z[i] over p: {}",
             odd.iter().zip(&pts_brute).map(|(p, n)| format!("{}:{}", p, n)).collect::<Vec<_>>().join(" "));
    println!("  roots of x^2 + 1 shared with its derivative 2x: p = 2 {:?}, odd p up to 29 {:?}", shared(2), odd_shared);

    assert!((0..4).all(|c| sieves(&x, c) == generated(&x, c)) && sieves(&g, 1) == generated(&g, 1));
    assert!((0..4).map(|c| sieves(&x, c).len()).collect::<Vec<_>>() == vec![2, 3, 3, 6]
            && cover.iter().map(|j| j.len()).collect::<Vec<_>>() == vec![2, 1, 1, 2]);
    assert!(axioms(&x, &cover).is_none() && tops == by_d && tops.len() == 16);
    assert!(canon == cover && no_empty != canon && axioms(&x, &no_empty).is_none());
    assert!(half.0 == "2" && most.0 == "3" && none.0 == "1");
    assert!(sieves(&g, 0).len() == 2 && sieves(&g, 1).len() == 5 && gt.len() == 4);
    assert!(euclid(2, 3) == (-1, 1, 1) && pts_brute == pts_mod4 && shared(2) == vec![1]);
    assert!(gt == gd && odd_shared.is_empty());
    println!("ALL CHECKS PASS");
}

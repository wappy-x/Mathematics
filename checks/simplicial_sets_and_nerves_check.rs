// Simplicial sets and nerves -- the same check as the Python, in Rust.  No
// crates.  A category is a table: objects 0..n-1, arrows as (source, target),
// composites and identities.  An n-simplex of its nerve is a start object and
// n arrows in a row.  A simplicial set here is a list of nerves; with two, it is
// their product.  Counts, the simplicial identities and maps are all tested.
use std::collections::HashMap;
type S1 = (usize, Vec<usize>);
type S = Vec<S1>;
struct Cat { n: usize, arr: Vec<(usize, usize)>, comp: HashMap<(usize, usize), usize>, id: Vec<usize> }

fn lists<T: Clone>(ls: &[Vec<T>]) -> Vec<Vec<T>> {   // every tuple with one entry from each list
    let mut out: Vec<Vec<T>> = vec![vec![]];
    for l in ls {
        out = out.iter().flat_map(|t| l.iter().map(move |c| { let mut u = t.clone(); u.push(c.clone()); u })).collect();
    }
    out
}

fn poset<E>(el: &[E], leq: impl Fn(&E, &E) -> bool) -> Cat {   // one arrow a -> b whenever a <= b
    let k = el.len();
    let arr: Vec<(usize, usize)> = (0..k).flat_map(|a| (0..k).map(move |b| (a, b))).filter(|&(a, b)| leq(&el[a], &el[b])).collect();
    let pos = |p: (usize, usize)| arr.iter().position(|&q| q == p).unwrap();
    let mut comp = HashMap::new();
    for f in 0..arr.len() { for g in 0..arr.len() { if arr[f].1 == arr[g].0 { comp.insert((g, f), pos((arr[f].0, arr[g].1))); } } }
    let id = (0..k).map(|c| pos((c, c))).collect();
    Cat { n: k, arr: arr.clone(), comp, id }
}

fn simp1(c: &Cat, n: usize) -> Vec<S1> {                  // strings of n arrows in a row
    let mut out: Vec<S1> = (0..c.n).map(|o| (o, vec![])).collect();
    for _ in 0..n {
        let mut next = vec![];
        for (o, fs) in &out { for f in 0..c.arr.len() {
            let end = if let Some(&l) = fs.last() { c.arr[l].1 } else { *o };
            if c.arr[f].0 == end { let mut g = fs.clone(); g.push(f); next.push((*o, g)); }
        } }
        out = next;
    }
    out
}

fn face1(c: &Cat, drop: bool, i: usize, x: &S1) -> S1 {   // d_i: drop an end, or compose at object i
    let (o, fs) = x;
    if i == 0 { return (c.arr[fs[0]].1, fs[1..].to_vec()); }
    if i == fs.len() { return (*o, fs[..fs.len() - 1].to_vec()); }
    let mid = if drop { fs[i] } else { c.comp[&(fs[i], fs[i - 1])] };
    let mut g = fs[..i - 1].to_vec(); g.push(mid); g.extend_from_slice(&fs[i + 1..]);
    (*o, g)
}

fn degen1(c: &Cat, i: usize, x: &S1) -> S1 {              // s_i: put an identity at object i
    let (o, fs) = x;
    let at = if i > 0 { c.arr[fs[i - 1]].1 } else { *o };
    let mut g = fs[..i].to_vec(); g.push(c.id[at]); g.extend_from_slice(&fs[i..]);
    (*o, g)
}

type X<'a> = Vec<(&'a Cat, bool)>;
fn simp(x: &X, n: usize) -> Vec<S> { lists(&x.iter().map(|(c, _)| simp1(c, n)).collect::<Vec<_>>()) }
fn d(x: &X, i: usize, y: &S) -> S { x.iter().zip(y).map(|((c, dr), z)| face1(c, *dr, i, z)).collect() }
fn s(x: &X, i: usize, y: &S) -> S { x.iter().zip(y).map(|((c, _), z)| degen1(c, i, z)).collect() }

fn nondeg(x: &X, n: usize) -> Vec<S> {                     // x = s_i y forces y = d_i x
    simp(x, n).into_iter().filter(|y| (0..n).all(|i| s(x, i, &d(x, i, y)) != *y)).collect()
}

fn word(c: &Cat, y: &S1) -> String { let mut w = y.0.to_string(); for &f in &y.1 { w += &c.arr[f].1.to_string() } w }
fn choose(n: usize, k: usize) -> usize { let mut out = 1; for j in 0..k { out = out * (n - j) / (j + 1) } out }

fn identity_failures(x: &X, top: usize) -> (usize, usize) {   // all five simplicial identities
    let mut tests: Vec<bool> = vec![];
    for n in 0..=top { for y in simp(x, n) { for j in 0..=n {
        let z = s(x, j, &y);
        for i in 0..j { tests.push(d(x, i, &z) == s(x, j - 1, &d(x, i, &y))); }
        tests.push(d(x, j, &z) == y); tests.push(d(x, j + 1, &z) == y);
        for i in j + 2..n + 2 { tests.push(d(x, i, &z) == s(x, j, &d(x, i - 1, &y))); }
        for i in 0..=j { tests.push(s(x, i, &z) == s(x, j + 1, &s(x, i, &y))); }
        for i in 0..(if n >= 2 { j } else { 0 }) { tests.push(d(x, i, &d(x, j, &y)) == d(x, j - 1, &d(x, i, &y))); }
    } } }
    (tests.iter().filter(|t| !**t).count(), tests.len())
}

fn simplicial_maps(a: &X, b: &X, top: usize) -> usize {      // road one: maps up to dim top, level by level
    let a0 = simp(a, 0);
    let mut maps: Vec<HashMap<S, S>> = lists(&vec![simp(b, 0); a0.len()]).into_iter()
        .map(|ys| a0.iter().cloned().zip(ys).collect()).collect();
    for n in 1..=top {
        let (an, bn) = (simp(a, n), simp(b, n));
        let mut grown = vec![];
        for f in &maps {
            let options: Vec<Vec<S>> = an.iter().map(|x| {
                let faces: Vec<S> = (0..=n).map(|i| f[&d(a, i, x)].clone()).collect();
                let forced: Vec<S> = (0..n).filter(|&i| s(a, i, &d(a, i, x)) == *x).map(|i| s(b, i, &f[&d(a, i, x)])).collect();
                bn.iter().filter(|y| (0..=n).map(|i| d(b, i, y)).collect::<Vec<S>>() == faces && forced.iter().all(|z| z == *y)).cloned().collect()
            }).collect();
            for ys in lists(&options) { let mut g = f.clone(); g.extend(an.iter().cloned().zip(ys)); grown.push(g); }
        }
        maps = grown;
    }
    maps.len()
}

fn functors(c: &Cat, dd: &Cat) -> usize {                   // road two: every object and arrow map
    let mut count = 0;
    for ob in lists(&vec![(0..dd.n).collect::<Vec<usize>>(); c.n]) {
        let opts: Vec<Vec<usize>> = c.arr.iter().map(|&(p, q)| (0..dd.arr.len()).filter(|&g| dd.arr[g] == (ob[p], ob[q])).collect()).collect();
        for m in lists(&opts) {
            if (0..c.n).all(|o| m[c.id[o]] == dd.id[ob[o]]) && c.comp.iter().all(|(&(g, f), &h)| m[h] == dd.comp[&(m[g], m[f])]) { count += 1; }
        }
    }
    count
}

fn main() {
    let p = poset(&[0, 1, 2], |a, b| a <= b);
    let mut zc = HashMap::new();
    for f in 0..2 { for g in 0..2 { zc.insert((g, f), g ^ f); } }
    let z2 = Cat { n: 1, arr: vec![(0, 0), (0, 0)], comp: zc, id: vec![0] };
    let sq = poset(&[(0, 0), (0, 1), (1, 0), (1, 1)], |u: &(i32, i32), v: &(i32, i32)| u.0 <= v.0 && u.1 <= v.1);
    let one = poset(&[0, 1], |a, b| a <= b);
    let (np, nz): (X, X) = (vec![(&p, false)], vec![(&z2, false)]);
    let count = |x: &X, k: usize| -> Vec<usize> { (0..k).map(|n| simp(x, n).len()).collect() };
    let ndc = |x: &X, k: usize| -> Vec<usize> { (0..k).map(|n| nondeg(x, n).len()).collect() };
    let (all_p, nd_p, all_z, nd_z) = (count(&np, 5), ndc(&np, 5), count(&nz, 5), ndc(&nz, 5));
    let nd2 = nondeg(&np, 2);
    let words: Vec<String> = simp(&np, 2).iter().map(|x| word(&p, &x[0]) + if nd2.contains(x) { "*" } else { "" }).collect();
    println!("nerve of 0 < 1 < 2, 2-simplices: {}", words.join(" "));
    println!("  all simplices, dims 0-4: {:?}; by C(n+3, 2): {:?}", all_p, (0..5).map(|n| choose(n + 3, 2)).collect::<Vec<_>>());
    println!("  nondegenerate:           {:?}; by C(3, n+1): {:?}", nd_p, (0..5).map(|n| choose(3, n + 1)).collect::<Vec<_>>());
    let ez = |nd: &Vec<usize>| -> Vec<usize> { (0..5).map(|n| (0..=n).map(|m| choose(n, m) * nd[m]).sum()).collect() };
    let (ez_p, ez_z) = (ez(&nd_p), ez(&nd_z));
    println!("  rebuilt from nondegenerate ones, sum of C(n, m) x nd_m: {:?}", ez_p);
    let same = (0..5).all(|n| { let nd = nondeg(&np, n); simp(&np, n).iter().all(|x| nd.contains(x) != x[0].1.iter().any(|f| p.id.contains(f))) });
    println!("  degenerate exactly when some arrow is an identity: {}", if same { "yes" } else { "no" });
    println!("nerve of the two-element group: all {:?}, nondegenerate {:?}", all_z, nd_z);
    println!("  rebuilt from nondegenerate ones: {:?}; 2^n: {:?}", ez_z, (0..5).map(|n| 1usize << n).collect::<Vec<_>>());
    let rep = |fs: &Vec<usize>| fs.contains(&0) || (1..fs.len()).any(|k| fs[k - 1] == fs[k]);
    let wrong: Vec<usize> = (0..3).map(|n| simp(&nz, n).iter().filter(|x| !rep(&x[0].1)).count()).collect();
    println!("mistake, (g, g) called degenerate: nondegenerate {:?}, rebuilt 2-simplices {}, not {}",
             wrong, (0..3).map(|m| choose(2, m) * wrong[m]).sum::<usize>(), all_z[2]);
    println!("mistake, only strictly increasing lists: {} two-simplex, not {}", nd_p[2], all_p[2]);
    let drop: X = vec![(&z2, true)];
    let mut fails = vec![];
    for (name, x) in [("0 < 1 < 2", &np), ("the group", &nz), ("the group, inner face drops", &drop)] {
        let (bad, total) = identity_failures(x, 3);
        println!("simplicial identities, nerve of {}: {} tested up to dim 3, {} fail", name, total, bad);
        fails.push(bad);
    }
    let (pr, nsq): (X, X) = (vec![(&one, false), (&one, false)], vec![(&sq, false)]); let (cnt0, cnt1, nd0, nd1) = (count(&pr, 3), count(&nsq, 3), ndc(&pr, 3), ndc(&nsq, 3));
    println!("square: N[1] x N[1] all {:?}, nondegenerate {:?}; nerve of the product order {:?}, {:?}", cnt0, nd0, cnt1, nd1);
    let tri: Vec<String> = nondeg(&pr, 2).iter().map(|x| x.iter().map(|y| word(&one, y)).collect::<Vec<_>>().join(" x ")).collect();
    println!("  its two triangles: {}", tri.join(", "));
    println!("maps C -> D  | functors | simplicial maps through dim 1, 2, 3 | 2-simplices of N(D)");
    for (cn, c, is_p) in [("0<1<2", &p, true), ("group", &z2, false)] {
        for (dn, dd) in [("0<1<2", &p), ("group", &z2)] {
            let (xc, xd): (X, X) = (vec![(c, false)], vec![(dd, false)]);
            let fun = functors(c, dd);
            let thr: Vec<usize> = (1..4).map(|t| simplicial_maps(&xc, &xd, t)).collect();
            let n2 = simp(&xd, 2).len(); let extra = if is_p { n2.to_string() } else { "-".to_string() };
            println!("  {} -> {} | {:2} | {:2} {:2} {:2} | {}", cn, dn, fun, thr[0], thr[1], thr[2], extra);
            assert!(fun == thr[1] && fun == thr[2]);              // the nerve loses nothing
            assert!(!is_p || fun == n2);                          // functors out of 0<1<2 are 2-simplices
        }
    }
    assert!(all_p == (0..5).map(|n| choose(n + 3, 2)).collect::<Vec<_>>() && nd_p == (0..5).map(|n| choose(3, n + 1)).collect::<Vec<_>>());
    assert!(ez_p == all_p && ez_z == all_z && all_z == (0..5).map(|n| 1usize << n).collect::<Vec<_>>() && nd_z == vec![1; 5] && same);
    assert!(fails[0] == 0 && fails[1] == 0 && fails[2] > 0);
    assert!(cnt0 == cnt1 && nd0 == nd1 && nd0 == vec![4, 5, 2]);
    println!("ALL CHECKS PASS");
}

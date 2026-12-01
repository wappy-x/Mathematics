// Operads -- the same check as the Python, in Rust.  No crates.  Road one enumerates
// trees and orders and evaluates them in an algebra (strings, bags, bracketed words);
// road two is the closed form, n! and Catalan numbers; road three checks the operad laws.
use std::collections::BTreeSet;
type P = Vec<usize>;
#[derive(Clone, PartialEq)]
enum T { L(usize), N(Box<T>, Box<T>) }
use T::{L, N};
fn perms(n: usize) -> Vec<P> {                          // every order of 0..n-1, in dictionary order
    if n == 0 { return vec![vec![]] }
    (0..n).flat_map(|i| perms(n - 1).into_iter().map(move |p| [vec![i], p.iter().map(|&j| j + (j >= i) as usize).collect()].concat())).collect()
}
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn fact(n: u64) -> u64 { if n == 0 { 1 } else { n * fact(n - 1) } }
fn cat(m: u64) -> u64 { fact(2 * m) / (fact(m) * fact(m + 1)) }   // Cat(m) = C(2m, m) / (m + 1)
fn trees(lo: usize, hi: usize) -> Vec<T> {              // planar binary trees on leaves lo..hi-1
    if hi - lo == 1 { return vec![L(lo)] }
    (lo + 1..hi).rev().flat_map(|k| trees(lo, k).into_iter().flat_map(move |l| trees(k, hi).into_iter().map(move |r| N(Box::new(l.clone()), Box::new(r))))).collect()
}
fn ev<V: Clone>(t: &T, x: &[V], op: &dyn Fn(V, V) -> V) -> V {
    match t { L(i) => x[*i].clone(), N(l, r) => op(ev(l, x, op), ev(r, x, op)) }
}
fn show(t: &T) -> String { match t { L(i) => "abcde"[*i..*i + 1].to_string(), N(l, r) => format!("({}{})", show(l), show(r)) } }
fn name(t: &T) -> String { let s = show(t); s[1..s.len() - 1].to_string() }
fn rotations(t: &T) -> Vec<T> {                         // every tree one re-bracketing away
    let (l, r) = match t { L(_) => return vec![], N(l, r) => (l, r) };
    let mut out: Vec<T> = rotations(l).into_iter().map(|x| N(Box::new(x), r.clone())).collect();
    out.extend(rotations(r).into_iter().map(|y| N(l.clone(), Box::new(y))));
    if let N(a, b) = &**l { out.push(N(a.clone(), Box::new(N(b.clone(), r.clone())))) }   // ((L M) R) -> (L (M R))
    if let N(a, b) = &**r { out.push(N(Box::new(N(l.clone(), a.clone())), b.clone())) }   // (L (M R)) -> ((L M) R)
    out
}
fn edges(ts: &[T]) -> usize { ts.iter().map(|t| rotations(t).len()).sum::<usize>() / 2 }
fn spans(t: &T) -> Vec<(usize, usize)> {                // (first leaf, last leaf + 1) under each node, the node's own last
    match t { L(i) => vec![(*i, i + 1)], N(l, r) => { let (a, b) = (spans(l), spans(r)); let me = (a[a.len() - 1].0, b[b.len() - 1].1); [a, b, vec![me]].concat() } }
}
fn gamma(w: &[usize], vs: &[P]) -> P {                  // plug operation vs[j] into input j of w
    let off: Vec<usize> = (0..vs.len()).map(|j| vs[..j].iter().map(|v| v.len()).sum()).collect();
    let mut out = vec![];
    for &j in w { for &i in &vs[j] { out.push(off[j] + i) } }
    out
}
fn run(w: &[usize], xs: &[String]) -> String { w.iter().map(|&i| xs[i].clone()).collect() }
fn blocks<V: Clone>(xs: &[V], vs: &[P]) -> Vec<Vec<V>> {
    let mut s = 0;
    vs.iter().map(|v| { s += v.len(); xs[s - v.len()..s].to_vec() }).collect()
}
fn choices(ks: &[usize]) -> Vec<Vec<P>> {
    if ks.is_empty() { return vec![vec![]] }
    perms(ks[0]).into_iter().flat_map(|v| choices(&ks[1..]).into_iter().map(move |r| [vec![v.clone()], r].concat())).collect()
}
fn arities(k: usize) -> Vec<P> {
    if k == 0 { return vec![vec![]] }
    (1..4).flat_map(|a| arities(k - 1).into_iter().map(move |r| [vec![a], r].concat())).collect()
}
fn letters(s: &str) -> Vec<String> { s.chars().map(|c| c.to_string()).collect() }
fn lin(c: &[u8]) -> String {                            // c1 x1 + c2 x2 + ...
    let s: Vec<String> = c.iter().enumerate().filter(|(_, &a)| a == 1).map(|(i, _)| format!("x{}", i + 1)).collect();
    if s.is_empty() { "0".to_string() } else { s.join("+") } }
fn lens(t: &T, w: usize) -> Vec<usize> { match t { L(_) => vec![w], N(l, r) => { let mut a = lens(l, w / 2); a.extend(lens(r, w / 2)); a } } }

fn main() {
    let cc = |a: String, b: String| a + &b;
    let words = ["un", "lock", "ed"].iter().map(|w| w.to_string()).collect::<Vec<_>>();
    let orders: Vec<String> = perms(3).iter().map(|p| run(p, &words)).collect();
    let distinct: BTreeSet<&String> = orders.iter().collect();
    println!("associative operad, arity 3, inputs un lock ed: {} orders: {}", distinct.len(), orders.join(" "));
    println!("brackets: (un lock) ed = {}; un (lock ed) = {}", cc(cc("un".into(), "lock".into()), "ed".into()), cc("un".into(), cc("lock".into(), "ed".into())));
    let tot: BTreeSet<i64> = trees(0, 3).iter().flat_map(|t| perms(3).into_iter().map(move |p| ev(t, &p.iter().map(|&i| [2, 3, 5][i]).collect::<Vec<i64>>(), &|a, b| a + b))).collect();
    println!("commutative operad, arity 3: 2 + 3 + 5 over 6 orders and 2 bracketings, distinct totals: {:?}", tot.iter().collect::<Vec<_>>());
    let mut rows = vec![];
    for n in 1..6usize {
        let (ts, ps) = (trees(0, n), perms(n));
        let (mut a, mut c, mut m) = (BTreeSet::new(), BTreeSet::new(), BTreeSet::new());
        for t in &ts { for p in &ps {
            let xs: Vec<String> = p.iter().map(|&i| "abcde"[i..i + 1].to_string()).collect();
            a.insert(ev(t, &xs, &cc));                                                     // strings
            let mut bag = ev(t, &p.iter().map(|&i| vec![i]).collect::<Vec<P>>(), &|u: P, v: P| [u, v].concat());
            bag.sort(); c.insert(bag);                                                     // bags
            m.insert(ev(t, &xs, &|u: String, v: String| format!("({}{})", u, v)));
        } }
        rows.push((ts.len() as u64, a.len() as u64, c.len() as u64, m.len() as u64));
        let n6 = n as u64;
        println!("arity {}: trees {} (Cat({}) = {}); Assoc {} (n! = {}); Comm {}; Mag {} (n! x Cat({}) = {})",
                 n, ts.len(), n - 1, cat(n6 - 1), a.len(), fact(n6), c.len(), m.len(), n - 1, fact(n6) * cat(n6 - 1));
    }
    let (t4, t5) = (trees(0, 4), trees(0, 5));
    println!("4 leaves, the {} bracketings: {}", t4.len(), t4.iter().map(name).collect::<Vec<_>>().join(" "));
    let cyc: Vec<T> = [0, 1, 3, 4, 2].iter().map(|&i| t4[i].clone()).collect();
    let ok = (0..5).all(|i| rotations(&cyc[i]).contains(&cyc[(i + 1) % 5]));
    println!("pentagon K4: {} corners, {} edges; round the cycle {}, each step one move: {}", t4.len(), edges(&t4),
             cyc.iter().map(name).collect::<Vec<_>>().join(" -> "), yn(ok));
    let faces: Vec<usize> = [2usize, 3, 4].iter().flat_map(|&j| (0..6 - j).map(move |s| (s, s + j)))   // corners keeping a bracket
        .map(|blk| t5.iter().filter(|t| spans(t).contains(&blk)).count()).collect();                     // round leaves s..s+j-1
    let cf: Vec<usize> = [2usize, 3, 4].iter().flat_map(|&j| (0..6 - j).map(move |_| (cat(5 - j as u64) * cat(j as u64 - 1)) as usize)).collect();
    let (pent, sq) = (faces.iter().filter(|&&c| c == 5).count(), faces.iter().filter(|&&c| c == 4).count());
    println!("K5 faces, one per bracket round 2, 3 or 4 neighbouring leaves: corners {:?}; Cat(5 - j) x Cat(j - 1) = {:?}", faces, cf);
    let e5 = edges(&t5);
    println!("K5: {} corners, {} edges by one re-bracketing; faces by bracket count {} = {} pentagons + {} squares; edges from faces ({} x 5 + {} x 4) / 2 = {}; Euler {} - {} + {} = {}",
             t5.len(), e5, pent + sq, pent, sq, pent, sq, (pent * 5 + sq * 4) / 2, t5.len(), e5, pent + sq, t5.len() + pent + sq - e5);

    let (mut law, mut asc, mut unit, mut sym, mut nlaw, mut nasc, mut nunit, mut nsym) = (0, 0, 0, 0, 0, 0, 0, 0);
    for k in 1..4usize { for w in perms(k) {
        nunit += 1;
        if gamma(&[0], &[w.clone()]) != w || gamma(&w, &vec![vec![0]; k]) != w { unit += 1 }
        for ks in arities(k) { for vs in choices(&ks) {
            let xs = letters(&"abcdefghi"[..ks.iter().sum::<usize>()]);
            let pieces: Vec<String> = vs.iter().zip(blocks(&xs, &vs)).map(|(v, b)| run(v, &b)).collect();
            nlaw += 1;
            if run(&gamma(&w, &vs), &xs) != run(&w, &pieces) { law += 1 }
            for s in perms(k) {                         // rename inputs, then plug = plug, then rename blocks
                let (ws, bl): (P, _) = (w.iter().map(|&i| s[i]).collect(), blocks(&xs, &vs));
                let (vs2, xs2): (Vec<P>, Vec<String>) = (s.iter().map(|&i| vs[i].clone()).collect(), s.iter().flat_map(|&i| bl[i].clone()).collect());
                nsym += 1;
                if run(&gamma(&ws, &vs), &xs) != run(&gamma(&w, &vs2), &xs2) { sym += 1 }
            }
            if k == 2 && ks.iter().all(|&a| a <= 2) {
                for us in choices(&vec![2; ks.iter().sum::<usize>()]) {
                    let inner: Vec<P> = vs.iter().zip(blocks(&us, &vs)).map(|(v, ub)| gamma(v, &ub)).collect();
                    nasc += 1;
                    if gamma(&gamma(&w, &vs), &us) != gamma(&w, &inner) { asc += 1 }
                }
            }
        } }
    } }
    println!("operad laws in Assoc: plugging then running = running the pieces: {} cases, {} failures", nlaw, law);
    println!("  composition associative {} cases, {} failures; unit {} cases, {} failures; rename then plug = plug then rename blocks {} cases, {} failures",
             nasc, asc, nunit, unit, nsym, sym);

    let ops: Vec<[usize; 4]> = (0..16).map(|b| [b >> 3 & 1, b >> 2 & 1, b >> 1 & 1, b & 1]).collect();
    let f = |t: &[usize; 4], x: usize, y: usize| t[2 * x + y];
    let a: Vec<&[usize; 4]> = ops.iter().filter(|t| (0..8).all(|b| { let (x, y, z) = (b >> 2, b >> 1 & 1, b & 1); f(t, f(t, x, y), z) == f(t, x, f(t, y, z)) })).collect();
    let c: Vec<&&[usize; 4]> = a.iter().filter(|t| t[1] == t[2]).collect();
    println!("algebras on X = {{0, 1}}: {} binary operations; Assoc-algebras {}; Comm-algebras {}; xor among them: {}",
             ops.len(), a.len(), c.len(), yn(c.iter().any(|t| ***t == [0, 1, 1, 0])));
    let xs3: Vec<Vec<char>> = (0..8).map(|b| (0..3).map(|i| if b >> (2 - i) & 1 == 1 { 'b' } else { 'a' }).collect()).collect();
    let pairs: Vec<(P, Vec<char>)> = perms(3).into_iter().flat_map(|w| xs3.iter().map(move |x| (w.clone(), x.clone()))).collect();
    let inv = |s: &P| (0..3).map(|i| s.iter().position(|&v| v == i).unwrap()).collect::<P>();
    let orb: BTreeSet<(P, Vec<char>)> = pairs.iter().map(|(w, x)| perms(3).iter()
        .map(|s| (w.iter().map(|&i| inv(s)[i]).collect::<P>(), (0..3).map(|i| x[s[i]]).collect::<Vec<char>>())).min().unwrap()).collect();
    let bags: BTreeSet<Vec<char>> = pairs.iter().map(|(_, x)| perms(3).iter().map(|s| (0..3).map(|i| x[s[i]]).collect::<Vec<char>>()).min().unwrap()).collect();
    println!("operad to monad, X = {{a, b}}, arity 3: Assoc pairs {}, orbits {} = 2^3 lists; Comm pairs {}, orbits {} bags", pairs.len(), orb.len(), pairs.len() / 6, bags.len());
    let lin2: Vec<[u8; 2]> = vec![[0, 0], [0, 1], [1, 0], [1, 1]];
    let once2: Vec<String> = lin2.iter().filter(|c| **c == [1, 1]).map(|c| lin(c)).collect();
    let lin3: Vec<[u8; 3]> = (0..8).map(|b| [(b >> 2 & 1) as u8, (b >> 1 & 1) as u8, (b & 1) as u8]).collect();
    println!("F2 house example: arity 2 Lawvere operations {}: {}; each input used once: {} ({}); arity 3: {} against {}",
             lin2.len(), lin2.iter().map(|c| lin(c)).collect::<Vec<_>>().join(", "), once2.len(), once2[0], lin3.len(), lin3.iter().filter(|c| **c == [1, 1, 1]).count());
    println!("copying an input: x1 + x1 = {} for x1 = 1; an operad has no way to copy", (1 + 1) % 2);
    let iv: Vec<(String, P)> = t4.iter().map(|t| { let l = lens(t, 8); (name(t), (0..3).map(|i| l[..i + 1].iter().sum()).collect()) }).collect();
    println!("little intervals for 4 loops, breakpoints in eighths: {}", iv.iter().map(|(k, v)| format!("{} {}", k, v.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(" "))).collect::<Vec<_>>().join("; "));
    let fl: Vec<f64> = t4.iter().map(|t| ev(t, &[0.1, 0.2, 0.3, 0.4], &|a: f64, b: f64| a + b)).collect();
    println!("parallel float sum of 0.1, 0.2, 0.3, 0.4 by tree: {}", t4.iter().zip(&fl).map(|(t, s)| format!("{} {:?}", name(t), s)).collect::<Vec<_>>().join("; "));
    let sub: BTreeSet<i64> = trees(0, 3).iter().flat_map(|t| perms(3).into_iter().map(move |p| ev(t, &p.iter().map(|&i| [2, 3, 5][i]).collect::<Vec<i64>>(), &|a, b| a - b))).collect();
    println!("try words ab, ab, c: {} orders, {} distinct strings; subtraction on 2, 3, 5: {} results {:?}", perms(3).len(),
             perms(3).iter().map(|p| run(p, &["ab", "ab", "c"].map(String::from))).collect::<BTreeSet<_>>().len(), sub.len(), sub.iter().collect::<Vec<_>>());
    let hf: Vec<f64> = t4.iter().map(|t| ev(t, &[1e16, 1.0, 1.0, -1e16], &|a: f64, b: f64| a + b)).collect();
    println!("try 1e16, 1.0, 1.0, -1e16 by tree: {}", t4.iter().zip(&hf).map(|(t, s)| format!("{} {:?}", name(t), s)).collect::<Vec<_>>().join("; "));
    println!("mistake, Catalan index: Cat(4) = {} counts 5 leaves; 4 leaves give Cat(3) = {}", cat(4), cat(3));
    let pts: Vec<String> = (0..5).map(|k| { let th = ((72 * k - 90) as f64).to_radians();      // corner k, clockwise from the top
        format!("({}, {})", 260 + (130.0 * th.cos()).round() as i64, 190 + (130.0 * th.sin()).round() as i64) }).collect();
    println!("figure, schematic pentagon corners (x, y): {}", pts.join(" "));
    assert!(rows == (1..6u64).map(|n| (cat(n - 1), fact(n), 1, fact(n) * cat(n - 1))).collect::<Vec<_>>());   // enumeration against formulas
    assert!(distinct.len() == 6 && tot.len() == 1 && tot.contains(&10) && ok && edges(&t4) == 5);
    assert!(e5 == (pent * 5 + sq * 4) / 2 && t5.len() + pent + sq - e5 == 2);              // rotations against faces
    assert!(faces == cf && pent + sq == faces.len() && faces.len() == 9);                    // enumeration against Catalan
    assert!(law == 0 && asc == 0 && unit == 0 && sym == 0 && nasc > 0);
    assert!(orb.len() == 1 << 3 && bags.len() == 3 + 1 && a.len() == 8 && c.len() == 6);
    assert!(fl[0] != fl[4] && iv.iter().map(|(_, v)| v.clone()).collect::<BTreeSet<P>>().len() == 5);
    println!("ALL CHECKS PASS");
}

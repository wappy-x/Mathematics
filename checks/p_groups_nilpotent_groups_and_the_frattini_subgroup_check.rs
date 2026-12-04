// p-groups, nilpotent groups and the Frattini subgroup -- the same check as the
// Python, in Rust.  No crates.  Every group is a set of shuffles of a few points,
// built from its generators; subgroups, both central series, maximal subgroups
// and fewest generators are found by brute force, then set against the theorems.
use std::collections::{BTreeMap, BTreeSet};
type P = Vec<usize>;
type S = BTreeSet<P>;

fn mul(a: &P, b: &P) -> P { b.iter().map(|&i| a[i]).collect() } // do b first, then a
fn inv(a: &P) -> P { let mut o = vec![0; a.len()]; for (i, &x) in a.iter().enumerate() { o[x] = i } o }
fn comm(a: &P, b: &P) -> P { mul(&mul(&inv(a), &inv(b)), &mul(a, b)) } // a^-1 b^-1 a b
fn span(gens: &[P], n: usize) -> S {                     // the subgroup a list of shuffles generates
    let e: P = (0..n).collect();
    let (mut seen, mut todo) = (S::from([e.clone()]), vec![e]);
    while let Some(x) = todo.pop() {
        for g in gens { let y = mul(g, &x); if seen.insert(y.clone()) { todo.push(y) } }
    }
    seen
}
fn cycles(n: usize, cs: &[&[usize]]) -> P {             // a shuffle of n points, written as cycles
    let mut p: P = (0..n).collect();
    for c in cs { for i in 0..c.len() { p[c[i]] = c[(i + 1) % c.len()] } }
    p
}
fn subgroups(g: &S, n: usize) -> BTreeSet<S> {          // cyclic subgroups, then joins until nothing new
    let mut subs: BTreeSet<S> = g.iter().map(|x| span(&[x.clone()], n)).collect();
    loop {
        let mut more = subs.clone();
        for a in &subs { for b in &subs { more.insert(span(&a.union(b).cloned().collect::<Vec<P>>(), n)); } }
        if more == subs { return subs }
        subs = more;
    }
}
fn order(g: &P) -> usize {
    let (e, mut x, mut k): (P, P, usize) = ((0..g.len()).collect(), g.clone(), 1);
    while x != e { x = mul(g, &x); k += 1 }
    k
}
fn normaliser(g: &S, h: &S) -> S {
    g.iter().filter(|x| h.iter().all(|y| h.contains(&mul(&mul(x, y), &inv(x))))).cloned().collect()
}
fn yn(b: bool) -> &'static str { if b { "yes" } else { "no" } }
fn yns(v: &[bool]) -> String { v.iter().map(|&b| yn(b)).collect::<Vec<_>>().join(" ") }
fn lens(v: &[S]) -> Vec<usize> { v.iter().map(|z| z.len()).collect() }

struct St { g: S, up: Vec<S>, low: Vec<usize>, syl: BTreeMap<usize, Vec<S>>, maxl: Vec<S>, phi: S,
            nil: Vec<bool>, grow: bool, orders: Vec<usize>, sq: S, d: usize, irred: Vec<usize> }

fn study(g: &S, n: usize, small: bool) -> St {
    let (e, subs): (P, BTreeSet<S>) = ((0..n).collect(), subgroups(g, n));
    let mut up = vec![S::from([e])];                     // upper series: Z(i+1) = central modulo Z(i)
    loop {
        let z: S = g.iter().filter(|x| g.iter().all(|y| up.last().unwrap().contains(&comm(x, y)))).cloned().collect();
        if &z == up.last().unwrap() { break }
        up.push(z);
    }
    let mut low = vec![g.clone()];                       // lower series: gamma(i+1) = [gamma(i), G]
    loop {
        let gens: Vec<P> = low.last().unwrap().iter().flat_map(|a| g.iter().map(move |x| comm(a, x))).collect();
        let c = span(&gens, n);
        if &c == low.last().unwrap() { break }
        low.push(c);
    }
    let m = g.len();
    let mut syl = BTreeMap::new();
    for q in (2..=m).filter(|&q| m % q == 0 && (2..q).all(|r| q % r != 0)) {
        let top = (0..6).map(|k| q.pow(k)).filter(|t| m % t == 0).max().unwrap();
        syl.insert(q, subs.iter().filter(|h| h.len() == top).cloned().collect::<Vec<S>>());
    }
    let proper: Vec<S> = subs.iter().filter(|h| h.len() < m).cloned().collect();
    let maxl: Vec<S> = proper.iter().filter(|h| !proper.iter().any(|k| k.len() > h.len() && h.is_subset(k))).cloned().collect();
    let phi = maxl.iter().skip(1).fold(maxl[0].clone(), |a, b| a.intersection(b).cloned().collect());
    let nil = vec![up.last().unwrap() == g, low.last().unwrap().len() == 1, syl.values().all(|v| v.len() == 1)];
    let grow = proper.iter().all(|h| normaliser(g, h).len() > h.len());
    let mut orders: Vec<usize> = g.iter().map(order).collect();
    orders.sort();
    let mut sqg: Vec<P> = g.iter().map(|x| mul(x, x)).collect();
    for a in g { for b in g { sqg.push(comm(a, b)) } }
    let (mut d, mut irred) = (usize::MAX, BTreeSet::new());
    if small {                                           // every generating set, by brute force over all subsets
        let el: Vec<P> = g.iter().cloned().collect();
        let pick = |mask: usize| -> Vec<P> { (0..m).filter(|i| mask >> i & 1 == 1).map(|i| el[i].clone()).collect() };
        for mask in 0..(1usize << m) - 1 {
            if span(&pick(mask), n) != *g { continue }
            let k = mask.count_ones() as usize;
            d = d.min(k);
            if (0..m).filter(|i| mask >> i & 1 == 1).all(|i| span(&pick(mask & !(1 << i)), n) != *g) { irred.insert(k); }
        }
    }
    let low = lens(&low);
    St { g: g.clone(), up, low, syl, maxl, phi, nil, grow, orders, sq: span(&sqg, n), d, irred: irred.into_iter().collect() }
}

fn main() {
    let (r, f) = (cycles(4, &[&[0, 1, 2, 3]]), cycles(4, &[&[1, 3]]));
    let groups: Vec<(&str, Vec<P>, usize)> = vec![
        ("Z/8", vec![cycles(8, &[&[0, 1, 2, 3, 4, 5, 6, 7]])], 8),
        ("Z/4 x Z/2", vec![cycles(6, &[&[0, 1, 2, 3]]), cycles(6, &[&[4, 5]])], 6),
        ("(Z/2)^3", vec![cycles(6, &[&[0, 1]]), cycles(6, &[&[2, 3]]), cycles(6, &[&[4, 5]])], 6),
        ("D4", vec![r.clone(), f.clone()], 4),
        ("Q8", vec![cycles(8, &[&[0, 1, 3, 6], &[2, 5, 7, 4]]), cycles(8, &[&[0, 2, 3, 7], &[1, 4, 6, 5]])], 8)];
    let mut res: Vec<St> = Vec::new();
    for (name, gens, n) in &groups {
        let s = study(&span(gens, *n), *n, true);
        println!("{}: centre {}; upper {:?}; lower {:?}; class {}; nilpotent by upper, lower, Sylow: {}",
                 name, s.up[1].len(), lens(&s.up), s.low, s.up.len() - 1, yns(&s.nil));
        println!("   maximal {}; Frattini {}; P^2[P,P] {}; quotient {} = 2^{}; fewest generators {}; irredundant sizes {:?}",
                 s.maxl.len(), s.phi.len(), s.sq.len(), s.g.len() / s.phi.len(), s.d, s.d, s.irred);
        println!("   element orders {:?}; normalisers grow: {}", s.orders, yn(s.grow));
        res.push(s);
    }
    let key = ["1", "r", "r2", "r3", "f", "rf", "r2f", "r3f"];
    let (mut names, mut rk): (BTreeMap<P, usize>, P) = (BTreeMap::new(), (0..4).collect());
    for k in 0..4 { names.insert(rk.clone(), k); names.insert(mul(&rk, &f), k + 4); rk = mul(&r, &rk); }
    let show = |h: &S| -> String {
        let mut ix: Vec<usize> = h.iter().map(|x| names[x]).collect();
        ix.sort();
        format!("{{{}}}", ix.iter().map(|&i| key[i]).collect::<Vec<_>>().join(", "))
    };
    let d4 = &res[3];
    let mut ms: Vec<String> = d4.maxl.iter().map(|h| show(h)).collect();
    ms.sort();
    println!("D4 maximal subgroups: {}", ms.join("  "));
    println!("D4 Frattini subgroup, their overlap: {}; equals the centre: {}", show(&d4.phi), yn(d4.phi == d4.up[1]));
    let s3 = study(&span(&[cycles(3, &[&[0, 1]]), cycles(3, &[&[0, 1, 2]])], 3), 3, true);
    let t = span(&[cycles(3, &[&[0, 1]])], 3);
    println!("S3: centre {}; upper {:?} stalls; lower {:?} stalls; nilpotent by upper, lower, Sylow: {}",
             s3.up.last().unwrap().len(), lens(&s3.up), s3.low, yns(&s3.nil));
    println!("   Sylow 2-subgroups {}, Sylow 3-subgroups {}; {{1, (0 1)}} has normaliser of size {}; normalisers grow: {}",
             s3.syl[&2].len(), s3.syl[&3].len(), normaliser(&s3.g, &t).len(), yn(s3.grow));
    let s4g = span(&[cycles(4, &[&[0, 1]]), r.clone()], 4);
    let s4 = study(&s4g, 4, false);
    let p2 = s4.syl[&2][0].clone();
    let sp = study(&p2, 4, false);
    println!("S4: centre {}; nilpotent by upper, lower, Sylow: {}; Sylow 2-subgroups {}, Sylow 3-subgroups {}",
             s4.up.last().unwrap().len(), yns(&s4.nil), s4.syl[&2].len(), s4.syl[&3].len());
    println!("   a Sylow 2-subgroup: order {}, class {}, element orders {:?}", p2.len(), sp.up.len() - 1, sp.orders);
    let a4 = span(&[cycles(4, &[&[0, 1, 2]]), cycles(4, &[&[1, 2, 3]])], 4);
    let p3 = span(&[cycles(4, &[&[0, 1, 2]])], 4);
    let nn = normaliser(&s4g, &p3);
    let nh: S = nn.iter().flat_map(|a| a4.iter().map(move |b| mul(a, b))).collect();
    println!("Frattini argument in S4: H = A4 of order {}, P of order {} inside it, N(P) of order {}, N(P) meets A4 in {}; N(P)A4 has {} members",
             a4.len(), p3.len(), nn.len(), nn.intersection(&a4).count(), nh.len());
    let z6 = study(&span(&[cycles(6, &[&[0, 1, 2, 3, 4, 5]])], 6), 6, true);
    println!("mistake 1, log base 2 of the order of D4: {} generators; true count {}", d4.g.len().trailing_zeros(), d4.d);
    let z8 = &res[0].g;
    let zc = span(&z8.iter().flat_map(|a| z8.iter().map(move |b| comm(a, b))).collect::<Vec<P>>(), 8);
    println!("mistake 2, Z/8 with [P,P] alone for the Frattini subgroup: [P,P] has {} member, quotient {}, so {} generators; true count {}",
             zc.len(), 8 / zc.len(), (8 / zc.len()).trailing_zeros(), res[0].d);
    println!("mistake 3, Z/6 is no p-group: Frattini {}, quotient {}; irredundant generating sets of sizes {:?}",
             z6.phi.len(), 6 / z6.phi.len(), z6.irred);
    for s in &res {
        assert!(s.phi == s.sq);                                     // intersection of maximals = P^2[P,P]
        assert!(s.g.len() / s.phi.len() == 1 << s.d && s.irred == vec![s.d]); // Burnside: quotient 2^d, d by search
        assert!(s.maxl.len() == (1 << s.d) - 1);                    // maximal subgroups = hyperplanes
        assert!(s.nil == vec![true, true, true] && s.grow);
    }
    assert!(res.iter().map(|s| s.up.len() - 1).collect::<Vec<_>>() == vec![1, 1, 1, 2, 2]);
    assert!(res.iter().map(|s| s.orders.clone()).collect::<BTreeSet<_>>().len() == 5); // five different groups
    assert!(s3.nil == vec![false, false, false] && !s3.grow && s3.syl[&2].len() == 3);
    assert!(sp.orders == d4.orders && nh.len() == s4g.len() && s4g.len() == 24);
    assert!(z6.irred == vec![1, 2]);
    println!("ALL CHECKS PASS");
}

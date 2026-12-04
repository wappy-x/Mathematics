// Hall subgroups and Schur-Zassenhaus -- the same check as the Python, in Rust.
// No crates.  Shuffles are vectors p, p[i] = where point i goes; p*q does q
// first.  Road 1 builds complements by averaging transversals (the proof);
// road 2 finds every subgroup by brute force over pairs of generators; road 3
// counts the conjugates of one subgroup.  All three must agree.
use std::collections::BTreeSet;
type P = Vec<usize>;
type Sub = BTreeSet<P>;

fn mul(p: &P, q: &P) -> P { q.iter().map(|&i| p[i]).collect() }
fn inv(p: &P) -> P { let mut r = vec![0; p.len()]; for (i, &x) in p.iter().enumerate() { r[x] = i } r }
fn id(n: usize) -> P { (0..n).collect() }
fn closure(gens: &[P]) -> Sub {                    // the subgroup a set of shuffles makes
    let e = id(gens[0].len());
    let (mut out, mut todo) = (BTreeSet::from([e.clone()]), vec![e]);
    while let Some(x) = todo.pop() {
        for g in gens { let y = mul(g, &x); if out.insert(y.clone()) { todo.push(y) } }
    }
    out
}
fn perms(n: usize) -> Vec<P> {                     // all shuffles, in lexicographic order
    if n == 0 { return vec![vec![]] }
    let mut out = vec![];
    for p in perms(n - 1) { for k in 0..n { let mut q = p.clone(); q.insert(k, n - 1); out.push(q) } }
    out.sort(); out
}
fn even(p: &P) -> bool { (0..p.len()).map(|i| (i + 1..p.len()).filter(|&j| p[i] > p[j]).count()).sum::<usize>() % 2 == 0 }
fn cyc(p: &P) -> String {                          // cycle notation, points 1 to n
    let (mut seen, mut s) = (vec![false; p.len()], String::new());
    for i in 0..p.len() {
        if seen[i] || p[i] == i { continue }
        let mut j = i; s.push('(');
        while !seen[j] { seen[j] = true; s += &(j + 1).to_string(); j = p[j] }
        s.push(')');
    }
    if s.is_empty() { "e".to_string() } else { s }
}
fn gen(h: &Sub) -> String { format!("<{}>", cyc(h.iter().find(|x| **x != id(x.len())).unwrap())) }
fn subgroups(g: &[P], k: usize) -> Vec<Sub> {      // road 2: every subgroup made by two members
    let mut s = BTreeSet::new();
    for a in g { for b in g { let h = closure(&[a.clone(), b.clone()]); if h.len() == k { s.insert(h); } } }
    s.into_iter().collect()
}
fn conjugates(g: &[P], h: &Sub) -> BTreeSet<Sub> {
    g.iter().map(|x| h.iter().map(|y| mul(&mul(x, y), &inv(x))).collect()).collect()
}
fn derived(g: &[P]) -> Vec<usize> {                // sizes down the commutator chain
    let (mut g, mut sizes) = (g.to_vec(), vec![g.len()]);
    loop {
        let gens: Vec<P> = g.iter().flat_map(|a| g.iter().map(move |b| mul(&mul(&inv(a), &inv(b)), &mul(a, b)))).collect();
        let d: Vec<P> = closure(&gens).into_iter().collect();
        if d.len() == g.len() { return sizes }
        g = d; sizes.push(g.len());
    }
}
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn strs(v: &[String]) -> String { format!("[{}]", v.iter().map(|s| format!("'{}'", s)).collect::<Vec<_>>().join(", ")) }
fn join(v: &[usize]) -> String { v.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(", ") }
fn meet(a: &Sub, b: &Sub) -> usize { a.intersection(b).count() }

fn main() {
    let s4 = perms(4); let a4: Vec<P> = s4.iter().filter(|p| even(p)).cloned().collect();
    let a5: Vec<P> = perms(5).into_iter().filter(|p| even(p)).collect();
    let d15: Vec<P> = closure(&[(0..15).map(|i| (i + 1) % 15).collect(), (0..15).map(|i| (15 - i) % 15).collect()]).into_iter().collect();
    let e4 = id(4); let v = closure(&[vec![1, 0, 3, 2], vec![2, 3, 0, 1]]);
    let mut cosets: Vec<Sub> = a4.iter().map(|t| v.iter().map(|n| mul(n, t)).collect::<Sub>()).collect::<BTreeSet<_>>().into_iter().collect();
    cosets.sort_by_key(|c| c.iter().next().unwrap().clone());
    let mut vs: Vec<String> = v.iter().map(cyc).collect(); vs.sort();
    println!("A4 has {} members; V = {}; index {}", a4.len(), strs(&vs), cosets.len());
    let cube = |x: &P| mul(x, &mul(x, x));
    println!("cubing on V sends each member to itself: {}, so it is a bijection", yn(v.iter().all(|x| cube(x) == *x)));
    let cl: Vec<Vec<P>> = cosets.iter().map(|c| c.iter().cloned().collect()).collect();
    let trans: Vec<Vec<P>> = (0..64).map(|i| (0..3).map(|c| cl[c][(i >> (2 * (2 - c))) & 3].clone()).collect()).collect();
    let diff = |s: &Vec<P>, t: &Vec<P>| { let mut d = id(4); for (a, b) in s.iter().zip(t) { d = mul(&d, &mul(a, &inv(b))) } d };
    let act = |g: &P, t: &Vec<P>| { let mut r = vec![vec![]; 3];
        for x in t { let y = mul(g, x); let i = cosets.iter().position(|c| c.contains(&y)).unwrap(); r[i] = y } r };
    let c3 = closure(&[vec![1, 2, 0, 3]]);
    let t0: Vec<P> = cosets.iter().map(|c| c.iter().find(|x| c3.contains(*x)).unwrap().clone()).collect();
    let mut cls: Vec<(P, Vec<Vec<P>>)> = vec![];
    for t in &trans {
        let d = diff(t, &t0);
        match cls.iter_mut().find(|(k, _)| *k == d) { Some((_, l)) => l.push(t.clone()), None => cls.push((d, vec![t.clone()])) }
    }
    let sizes: Vec<usize> = cls.iter().map(|(_, l)| l.len()).collect();
    println!("transversals: {}^{} = {}; T0 = {}", cl[0].len(), cl.len(), trans.len(), strs(&t0.iter().map(cyc).collect::<Vec<_>>()));
    println!("classes (same difference from T0): {}, sizes [{}]", cls.len(), join(&sizes));
    println!("n*T0 differs from T0 by n^3, for every n in V: {}", yn(v.iter().all(|n| diff(&act(n, &t0), &t0) == cube(n))));
    let fix = |t: &Vec<P>| a4.iter().filter(|g| diff(&act(g, t), t) == e4).cloned().collect::<Sub>();   // who keeps t's class
    let stab: Vec<Sub> = cls.iter().map(|(_, l)| fix(&l[0])).collect::<BTreeSet<_>>().into_iter().collect();
    println!("the class of T0 is fixed by {}; the class of (12)(34)*T0 by {}", gen(&fix(&t0)), gen(&fix(&act(&vec![1, 0, 3, 2], &t0))));
    let names = |hs: &[Sub]| strs(&hs.iter().map(gen).collect::<Vec<_>>());
    println!("stabilisers of the 4 classes (road 1): {}", names(&stab));
    let brute: Vec<Sub> = subgroups(&a4, 3).into_iter().filter(|h| meet(h, &v) == 1).collect();
    println!("complements of V by brute force (road 2): {}", names(&brute));
    let vl: Vec<P> = v.iter().cloned().collect();
    let conjv: Vec<Sub> = conjugates(&vl, &stab[0]).into_iter().collect();
    println!("conjugates of {} by members of V (road 3): {}", gen(&stab[0]), names(&conjv));
    println!("three roads, one list of complements: {}", yn(stab == brute && brute == conjv));
    let mut out: Vec<(String, usize, usize, usize)> = vec![];
    for (name, g, primes) in [("D15", &d15, vec![2, 3, 5]), ("S4", &s4, vec![2, 3]), ("A5", &a5, vec![2, 3, 5])] {
        let n = g.len(); println!("{}: order {}; derived chain sizes [{}]", name, n, join(&derived(g)));
        let mut pis: Vec<Vec<usize>> = primes.iter().map(|&p| vec![p]).collect();
        if primes.len() == 3 { for i in 0..3 { for j in i + 1..3 { pis.push(vec![primes[i], primes[j]]) } } }
        for pi in pis {
            let mut k = 1;
            for &p in &pi { while n % (k * p) == 0 && (n / k) % p == 0 { k *= p } }
            let hs = subgroups(g, k); let nc = if hs.is_empty() { 0 } else { conjugates(g, &hs[0]).len() };
            println!("  pi = {{{}}}: Hall order {}, found {}, conjugates of the first {}", join(&pi), k, hs.len(), nc);
            out.push((name.to_string(), k, hs.len(), nc));
        }
    }
    let get = |nm: &str, k: usize| out.iter().find(|o| o.0 == nm && o.1 == k).map(|o| (o.2, o.3)).unwrap();
    let h15 = subgroups(&d15, 15).remove(0);
    let cyclic = h15.iter().any(|g| closure(&[g.clone()]).len() == 15);
    println!("D15 is the 30 symmetries of a 15-gon; its group of order 15 is cyclic: {}", yn(cyclic));
    let mut orders = [0usize; 61];
    for g in &a5 { let (mut k, mut x) = (1, g.clone()); while x != id(5) { x = mul(g, &x); k += 1 } orders[k] += 1 }
    let ol: Vec<String> = (1..61).filter(|&k| orders[k] > 0).map(|k| format!("{}: {}", k, orders[k])).collect();
    let c5 = closure(&[vec![1, 2, 3, 4, 0]]);
    let nc5 = a5.iter().filter(|g| conjugates(&[(*g).clone()], &c5) == BTreeSet::from([c5.clone()])).count();
    println!("A5 element orders {{{}}}: none of order 15, so no cyclic group of 15", ol.join(", "));
    println!("A5 normaliser of <(12345)> has order {} < 20, so no group of 20 (its Sylow 5 would be normal)", nc5);
    let z4: Vec<P> = closure(&[vec![1, 2, 3, 0]]).into_iter().collect(); let n2 = closure(&[vec![2, 3, 0, 1]]);
    let z4c: Vec<Sub> = subgroups(&z4, 2).into_iter().filter(|h| meet(h, &n2) == 1).collect();
    println!("mistake 1, 4-clock with N = {{0, 2}}, orders 2 and 2: complements {}", z4c.len());
    let nv = closure(&[vec![1, 0, 3, 2]]);
    let vc: Vec<Sub> = subgroups(&vl, 2).into_iter().filter(|h| meet(h, &nv) == 1).collect();
    println!("mistake 2, V over <(12)(34)>: complements {}, conjugate in V: {}", vc.len(), yn(conjugates(&vl, &vc[0]).contains(&vc[1])));
    println!("mistake 3, A5 has Hall orders 15 and 20? found {} and {}", get("A5", 15).0, get("A5", 20).0);
    println!("mistake 4, A4 has order 6 (2-part of 12 is 4)? found {}", subgroups(&a4, 6).len());
    assert!(stab == brute && brute == conjv && fix(&t0) == c3 && stab.len() == 4 && sizes == vec![16; 4]);
    assert!([2, 3, 5, 6, 10, 15].iter().all(|&k| get("D15", k).0 > 0) && get("D15", 6) == (5, 5));
    assert!(out.iter().all(|o| o.2 == 0 || o.2 == o.3) && get("S4", 8) == (3, 3));
    assert!(cyclic && orders[15] == 0 && nc5 == 10);
    assert!(get("A5", 12) == (5, 5) && z4c.is_empty() && vc.len() == 2);
    assert!(*derived(&d15).last().unwrap() == 1 && *derived(&s4).last().unwrap() == 1 && derived(&a5) == vec![60]);
    assert!(get("A5", 15).0 == 0 && get("A5", 20).0 == 0 && subgroups(&a4, 6).is_empty());
    assert!(!conjugates(&vl, &vc[0]).contains(&vc[1]));          // V's two complements: not conjugate
    println!("ALL CHECKS PASS");
}

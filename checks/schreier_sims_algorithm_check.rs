// The Schreier-Sims algorithm -- the same check as the Python, in Rust.  No crates.
// Points are numbered from 1.  A permutation is a Vec p with p[x] the image of
// x (slot 0 unused).  Products run right to left: mul(a, b) does b first, then a.
use std::collections::{BTreeSet, HashSet};
type P = Vec<usize>;
struct Level { b: usize, s: Vec<P>, orb: Vec<usize>, u: Vec<Option<P>> }
fn mul(a: &P, b: &P) -> P { b.iter().map(|&x| a[x]).collect() }
fn inv(a: &P) -> P { let mut r = vec![0; a.len()]; for (x, &y) in a.iter().enumerate() { r[y] = x } r }
fn ident(n: usize) -> P { (0..n).collect() }
fn perm(n: usize, cycles: &[&[usize]]) -> P {      // build a permutation from its cycles
    let mut p = ident(n + 1);
    for c in cycles { for i in 0..c.len() { p[c[i]] = c[(i + 1) % c.len()] } }
    p
}
fn show(p: &P) -> String {                         // cycle notation, fixed points left out
    let (mut seen, mut out) = (vec![false; p.len()], String::new());
    for x in 1..p.len() {
        if seen[x] || p[x] == x { continue }
        let (mut c, mut y) = (Vec::new(), x);
        while !seen[y] { seen[y] = true; c.push(y.to_string()); y = p[y] }
        out += &format!("({})", c.join(" "));
    }
    if out.is_empty() { "()".to_string() } else { out }
}
fn quoted(v: &[String]) -> String {                 // a list of strings, printed as Python prints it
    format!("[{}]", v.iter().map(|s| format!("'{}'", s)).collect::<Vec<_>>().join(", "))
}
fn commas(n: u128) -> String {
    let s = n.to_string(); let mut out = String::new();
    for (i, ch) in s.chars().enumerate() { if i > 0 && (s.len() - i) % 3 == 0 { out.push(',') } out.push(ch) }
    out
}
fn fixes(g: &P, pts: &[usize]) -> bool { pts.iter().all(|&c| g[c] == c) }
fn levels_of(base: &[usize], t: &[P]) -> Vec<Level> {   // per base point: orbit -> coset representative
    let mut l = Vec::new();
    for (i, &b) in base.iter().enumerate() {
        let s: Vec<P> = t.iter().filter(|g| fixes(g, &base[..i])).cloned().collect();
        let (mut u, mut orb, mut k) = (vec![None; t[0].len()], vec![b], 0);
        u[b] = Some(ident(t[0].len()));
        while k < orb.len() {                       // breadth first, in the order found
            let x = orb[k]; k += 1;
            for g in &s {
                if u[g[x]].is_none() { u[g[x]] = Some(mul(g, u[x].as_ref().unwrap())); orb.push(g[x]) }
            }
        }
        l.push(Level { b, s, orb, u });
    }
    l
}
fn sift(mut g: P, l: &[Level], start: usize, trace: &mut Vec<String>) -> (P, usize) {
    for i in start..l.len() {                      // divide out one base point at a time
        let x = g[l[i].b];
        let ux = match &l[i].u[x] { Some(p) => p.clone(), None => return (g, i) };
        let rest = mul(&inv(&ux), &g);
        trace.push(format!("  face {} goes to {}; undo u_{} = {}; left with {}", l[i].b, x, x, show(&ux), show(&rest)));
        g = rest;
    }
    (g, l.len())
}
fn schreier_sims(gens: &[P]) -> (Vec<usize>, Vec<P>, Vec<Level>, usize) {
    let (e, mut base, mut t): (P, Vec<usize>, Vec<P>) = (ident(gens[0].len()), Vec::new(), Vec::new());
    let add = |g: P, base: &mut Vec<usize>, t: &mut Vec<P>| {
        if fixes(&g, base) { base.push((1..g.len()).find(|&x| g[x] != x).unwrap()) }
        t.push(g);
    };
    for g in gens { if *g != e { add(g.clone(), &mut base, &mut t) } }
    let (mut i, mut l, mut tests) = (base.len() as isize - 1, levels_of(&base, &t), 0);
    while i >= 0 {                                 // check levels from the bottom up
        let lv = &l[i as usize];
        let mut found = None;
        'outer: for &x in &lv.orb {
            for s in &lv.s {                       // Schreier generator: back to b along the tree
                let h = mul(&inv(lv.u[s[x]].as_ref().unwrap()), &mul(s, lv.u[x].as_ref().unwrap()));
                tests += 1;
                let (r, j) = sift(h, &l, i as usize + 1, &mut Vec::new());
                if r != e { found = Some((r, j)); break 'outer }
            }
        }
        if let Some((r, j)) = found { add(r, &mut base, &mut t); l = levels_of(&base, &t); i = j as isize } else { i -= 1 }
    }
    (base, t, l, tests)
}
fn order(l: &[Level]) -> u128 { l.iter().map(|lv| lv.orb.len() as u128).product() }
fn lengths(l: &[Level]) -> Vec<usize> { l.iter().map(|lv| lv.orb.len()).collect() }
fn times(l: &[Level]) -> String { lengths(l).iter().map(|n| n.to_string()).collect::<Vec<_>>().join(" x ") }
fn closure(gens: &[P]) -> HashSet<P> {             // brute force: every product of generators
    let (mut seen, mut queue, mut k) = (HashSet::from([ident(gens[0].len())]), vec![ident(gens[0].len())], 0);
    while k < queue.len() {
        let g = queue[k].clone(); k += 1;
        for s in gens { let h = mul(s, &g); if seen.insert(h.clone()) { queue.push(h) } }
    }
    seen
}
fn naive_order(gens: &[P], base: &[usize]) -> usize {  // mistake: keep only given generators fixing the base
    let mut n = 1;
    for (i, &b) in base.iter().enumerate() {
        let s: Vec<&P> = gens.iter().filter(|g| fixes(g, &base[..i])).collect();
        let mut reach = vec![b]; let mut k = 0;
        while k < reach.len() { let x = reach[k]; k += 1; for g in &s { if !reach.contains(&g[x]) { reach.push(g[x]) } } }
        n *= reach.len();
    }
    n
}
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn fact(k: u128) -> u128 { (1..=k).product() }
fn main() {
    let (v, h, mirror) = (perm(6, &[&[3, 6, 4, 5]]), perm(6, &[&[1, 3, 2, 4]]), perm(6, &[&[1, 2]]));   // faces U1 D2 F3 B4 L5 R6
    let (base, t, l, tests) = schreier_sims(&[h.clone(), v.clone()]);    // base: faces 1, then 3
    let g = closure(&[h.clone(), v.clone()]);
    println!("cube: v = {}, h = {}; base {:?}", show(&v), show(&h), base);
    for lv in &l {
        println!("level base point {}: orbit {:?} of length {}, strong generators used {}", lv.b, lv.orb, lv.orb.len(), lv.s.len());
        println!("  coset representatives: {}", lv.orb.iter().map(|&x| format!("{}:{}", x, show(lv.u[x].as_ref().unwrap()))).collect::<Vec<_>>().join(", "));
    }
    let (l1, u) = (&l[0], |x: usize| l[0].u[x].clone().unwrap());
    let sch: Vec<P> = l1.orb.iter().flat_map(|&x| l1.s.iter().map(move |s| (x, s)))
        .map(|(x, s)| mul(&inv(&u(s[x])), &mul(s, &u(x)))).collect();
    let distinct: Vec<String> = sch.iter().map(show).collect::<BTreeSet<_>>().into_iter().collect();
    println!("Schreier generators at face 1: {} pairs; the distinct ones: {}", sch.len(), quoted(&distinct));
    println!("  face 6 with h: u_6 = {}, h(6) = {}, u_6^-1 h u_6 = {}", show(&u(6)), h[6], show(&mul(&inv(&u(6)), &mul(&h, &u(6)))));
    println!("strong generating set: {}; Schreier generators sifted: {}", quoted(&t.iter().map(show).collect::<Vec<_>>()), tests);
    println!("order by orbit lengths: {} = {}", times(&l), order(&l));
    println!("order by listing every product of v and h: {}", g.len());
    let stab1: Vec<&P> = g.iter().filter(|p| p[1] == 1).collect();
    let orbit = |pt: usize| g.iter().map(|p| p[pt]).collect::<BTreeSet<_>>().len();
    println!("brute force: orbit of face 1 has {} faces; {} rotations fix face 1, moving face 3 to {:?}; {} fix faces 1 and 3",
             orbit(1), stab1.len(), stab1.iter().map(|p| p[3]).collect::<BTreeSet<_>>().into_iter().collect::<Vec<_>>(), stab1.iter().filter(|p| p[3] == 3).count());
    for (name, x) in [("mirror swap", mirror.clone()), ("rotation h v", mul(&h, &v))] {
        let mut trace = Vec::new(); let (r, _) = sift(x.clone(), &l, 0, &mut trace);
        println!("sift the {} {}:", name, show(&x));
        for line in &trace { println!("{}", line) }
        println!("  residue {}: member {}; brute force says {}", show(&r), yn(r == ident(7)), yn(g.contains(&x)));
    }
    let (full, full_l) = (closure(&[h.clone(), v.clone(), mirror.clone()]), schreier_sims(&[h.clone(), v.clone(), mirror.clone()]).2);
    println!("with the mirror added: {} = {}; by listing {}", times(&full_l), order(&full_l), full.len());
    let (r, _) = sift(mirror.clone(), &l, 0, &mut Vec::new());
    println!("mistake 1, orbits in the whole group: face 1 has {}, face 3 has {}: 6 x 6 = {}, not 24", orbit(1), orbit(3), orbit(1) * orbit(3));
    println!("mistake 2, base [3, 1] keeping only given generators that fix face 3: {}; with Schreier generators: {}",
             naive_order(&[h.clone(), v.clone()], &[3, 1]), order(&schreier_sims(&[v.clone(), h.clone()]).2));
    println!("mistake 3, residue {} fixes faces 1 and 3, so a base-point test says member: {}; it is not the identity",
             show(&r), yn(fixes(&r, &base)));
    let mut house = Vec::new();
    for (name, gs) in [("S4", vec![perm(4, &[&[1, 2, 3, 4]]), perm(4, &[&[1, 2]])]),
                       ("A5", vec![perm(5, &[&[1, 2, 3]]), perm(5, &[&[1, 2, 3, 4, 5]])])] {
        house.push((order(&schreier_sims(&gs).2), closure(&gs).len() as u128));
        println!("house example, {} from {}: order {}, by listing {}", name,
                 gs.iter().map(show).collect::<Vec<_>>().join(" and "), house.last().unwrap().0, house.last().unwrap().1);
    }
    let rub = vec![perm(48, &[&[1, 3, 8, 6], &[2, 5, 7, 4], &[9, 33, 25, 17], &[10, 34, 26, 18], &[11, 35, 27, 19]]),
                   perm(48, &[&[9, 11, 16, 14], &[10, 13, 15, 12], &[1, 17, 41, 40], &[4, 20, 44, 37], &[6, 22, 46, 35]]),
                   perm(48, &[&[17, 19, 24, 22], &[18, 21, 23, 20], &[6, 25, 43, 16], &[7, 28, 42, 13], &[8, 30, 41, 11]]),
                   perm(48, &[&[25, 27, 32, 30], &[26, 29, 31, 28], &[3, 38, 43, 19], &[5, 36, 45, 21], &[8, 33, 48, 24]]),
                   perm(48, &[&[33, 35, 40, 38], &[34, 37, 39, 36], &[3, 9, 46, 32], &[2, 12, 47, 29], &[1, 14, 48, 27]]),
                   perm(48, &[&[41, 43, 48, 46], &[42, 45, 47, 44], &[14, 22, 30, 38], &[15, 23, 31, 39], &[16, 24, 32, 40]])];
    let (rbase, rt, rl, rtests) = schreier_sims(&rub);
    let pieces = fact(8) * 3u128.pow(7) * fact(12) * 2u128.pow(11) / 2;
    let loose = fact(8) * 3u128.pow(8) * fact(12) * 2u128.pow(12);
    println!("Rubik's cube, {} face turns on {} stickers: base of {} stickers,\n  {} strong generators, {} Schreier generators sifted", rub.len(), rub[0].len() - 1, rbase.len(), rt.len(), rtests);
    println!("  orbit lengths {:?}", lengths(&rl));
    println!("  order {}; by counting pieces 8! 3^7 12! 2^11 / 2 = {}", commas(order(&rl)), commas(pieces));
    println!("mistake 4, every corner and edge placement taken as reachable: {}, {} times too many", commas(loose), loose / order(&rl));
    assert!(sch.iter().cloned().collect::<HashSet<P>>() == stab1.iter().map(|p| (*p).clone()).collect()); // Schreier's lemma
    assert!(order(&l) == g.len() as u128 && g.len() == 24 && lengths(&l) == vec![6, 4]); // algorithm against listing
    assert!(r != ident(7) && !g.contains(&mirror));                                  // membership, two roads
    assert!(sift(mul(&h, &v), &l, 0, &mut Vec::new()).0 == ident(7) && g.contains(&mul(&h, &v)));
    assert!(order(&full_l) == full.len() as u128 && full.len() == 48);
    assert!(house == vec![(24, 24), (60, 60)]);
    assert!(order(&rl) == pieces);                                                   // against the piece count
    println!("ALL CHECKS PASS");
}

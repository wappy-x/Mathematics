// Transfer and Burnside's normal complement theorem -- the same check as the Python, in Rust.
// No crates.  Permutations of 0..n-1 as vectors; a*b means "b first, then a".  Transfer two
// ways (definition, cycle formula), two transversals, and the sign road for order 2m.
use std::collections::{BTreeMap, BTreeSet};
type P = Vec<usize>;
fn mul(a: &P, b: &P) -> P { b.iter().map(|&i| a[i]).collect() }
fn inv(a: &P) -> P { let mut o = vec![0; a.len()]; for (i, &x) in a.iter().enumerate() { o[x] = i } o }
fn id(n: usize) -> P { (0..n).collect() }
fn power(a: &P, k: usize) -> P { let mut o = id(a.len()); for _ in 0..k { o = mul(a, &o) } o }
fn closure(gens: &[P]) -> Vec<P> {                    // every product of the generators
    let e = id(gens[0].len());
    let mut seen: BTreeSet<P> = BTreeSet::new(); seen.insert(e.clone());
    let mut todo = vec![e];
    while let Some(x) = todo.pop() {
        for g in gens { let y = mul(g, &x); if seen.insert(y.clone()) { todo.push(y) } }
    }
    seen.into_iter().collect()
}
fn perm(n: i64, f: impl Fn(i64) -> i64) -> P { (0..n).map(|i| f(i).rem_euclid(n) as usize).collect() }
fn glue(parts: &[&P]) -> P {                          // permutations of disjoint blocks, side by side
    let (mut o, mut off) = (vec![], 0);
    for p in parts { o.extend(p.iter().map(|x| x + off)); off += p.len() }
    o
}
fn cosets(g: &[P], h: &[P], take_max: bool) -> Vec<P> {   // one representative per left coset gH
    let mut blocks: BTreeSet<Vec<P>> = BTreeSet::new();
    for x in g { let mut b: Vec<P> = h.iter().map(|y| mul(x, y)).collect(); b.sort(); blocks.insert(b); }
    blocks.into_iter().map(|b| if take_max { b[b.len() - 1].clone() } else { b[0].clone() }).collect()
}
fn locate(t: &[P], h: &[P], x: &P) -> (usize, P) {     // the j with x in T[j]H, and the H-part
    for (j, tj) in t.iter().enumerate() { let y = mul(&inv(tj), x); if h.contains(&y) { return (j, y) } }
    panic!("no coset")
}
fn transfer_def(t: &[P], h: &[P], g: &P) -> P {      // road 1: g t_i = t_j h_i, multiply the h_i
    let mut o = id(g.len());
    for ti in t { o = mul(&o, &locate(t, h, &mul(g, ti)).1) }
    o
}
fn cycles(t: &[P], h: &[P], g: &P) -> Vec<Vec<usize>> {   // how g shuffles the cosets
    let (mut seen, mut out) = (BTreeSet::new(), vec![]);
    for i in 0..t.len() {
        if seen.contains(&i) { continue }
        let (mut c, mut j) = (vec![], i);
        while !seen.contains(&j) { seen.insert(j); c.push(j); j = locate(t, h, &mul(g, &t[j])).0 }
        out.push(c);
    }
    out
}
fn piece(t: &[P], g: &P, c: &[usize]) -> P { let s = &t[c[0]]; mul(&inv(s), &mul(&power(g, c.len()), s)) }
fn transfer_cyc(t: &[P], h: &[P], g: &P) -> P {      // road 2: one t^-1 g^k t per cycle
    let mut o = id(g.len());
    for c in cycles(t, h, g) { o = mul(&o, &piece(t, g, &c)) }
    o
}
fn sign(gr: &[P], g: &P) -> usize {                  // road 3: g acting on G by left multiplication
    let (mut seen, mut cyc) = (BTreeSet::new(), 0);
    for x0 in gr {
        if seen.contains(x0) { continue }
        cyc += 1;
        let mut x = x0.clone();
        while !seen.contains(&x) { seen.insert(x.clone()); x = mul(g, &x) }
    }
    gr.len() - cyc                                    // number of swaps; even means sign +1
}
fn derived(g: &[P]) -> Vec<P> {
    let mut c = vec![];
    for a in g { for b in g { c.push(mul(&mul(&inv(a), &inv(b)), &mul(a, b))) } }
    closure(&c)
}
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn sorted(mut v: Vec<P>) -> Vec<P> { v.sort(); v }
fn conjset(g: &P, h: &[P]) -> Vec<P> { sorted(h.iter().map(|y| mul(&mul(g, y), &inv(g))).collect()) }
fn nsize(g: &[P], h: &[P]) -> usize { g.iter().filter(|a| conjset(a, h) == sorted(h.to_vec())).count() }

fn test(label: &str, g: &[P], p: &[P]) -> (bool, usize, bool, bool, Vec<P>) {
    let (t, x) = (cosets(g, p, false), &p[1]);
    let n: Vec<&P> = g.iter().filter(|a| conjset(a, p) == sorted(p.to_vec())).collect();
    let central = n.iter().all(|a| p.iter().all(|y| mul(a, y) == mul(y, a)));
    let vx: BTreeMap<P, P> = g.iter().map(|a| (a.clone(), transfer_cyc(&t, p, a))).collect();
    let k: Vec<P> = g.iter().filter(|a| vx[*a] == p[0]).cloned().collect();
    let tm = cosets(g, p, true);
    let agree = g.iter().all(|a| vx[a] == transfer_def(&t, p, a) && vx[a] == transfer_def(&tm, p, a));
    let (mut d, mut steps) = (g.to_vec(), 0);
    while d.len() > 1 && steps < 6 { d = derived(&d); steps += 1 }
    let solv = d.len() == 1;
    println!("{}: |G| {}, |P| {}, |N(P)| {}, P central in it: {}; kernel size {}; V(x) = x^{}: {}; roads agree: {}; solvable: {}, derived length {}",
        label, g.len(), p.len(), n.len(), yn(central), k.len(), t.len(), yn(vx[x] == power(x, t.len())), yn(agree), yn(solv), steps);
    (central, k.len(), agree, solv, k)
}

fn main() {
    let (r5, f5) = (perm(5, |i| i + 1), perm(5, |i| -i));
    let (d5, e5) = (closure(&[r5.clone(), f5.clone()]), id(5));
    let p = vec![e5.clone(), f5.clone()];
    let mut name: BTreeMap<P, String> = BTreeMap::new();
    for k in 0..5 { for s in 0..2 {
        let base = match k { 0 => String::new(), 1 => "r".to_string(), _ => format!("r^{}", k) };
        let lab = format!("{}{}", base, if s == 1 { "f" } else { "" });
        name.insert(mul(&power(&r5, k), &power(&f5, s)), if lab.is_empty() { "1".to_string() } else { lab });
    } }
    let names = |xs: &[P]| xs.iter().map(|x| name[x].clone()).collect::<Vec<_>>().join(", ");
    let t1: Vec<P> = (0..5).map(|k| power(&r5, k)).collect();
    let t2 = cosets(&d5, &p, true);
    let conj: BTreeSet<Vec<P>> = d5.iter().map(|g| conjset(g, &p)).collect();
    println!("D5: order {}; P = {{1, f}}; cosets {}; conjugates of P: {}", d5.len(), t1.len(), conj.len());
    for (g, lab) in [(&f5, "f"), (&r5, "r")] {
        let parts: Vec<P> = t1.iter().map(|t| locate(&t1, &p, &mul(g, t)).1).collect();
        println!("{}: P-parts with transversal 1, r, ..., r^4: {}; product {}", lab, names(&parts), name[&transfer_def(&t1, &p, g)]);
        let cyc = cycles(&t1, &p, g);
        let pieces: Vec<P> = cyc.iter().map(|c| piece(&t1, g, c)).collect();
        println!("{}: coset cycles {:?}; cycle formula pieces {} -> {}", lab, cyc, names(&pieces), name[&transfer_cyc(&t1, &p, g)]);
    }
    let v: BTreeMap<P, P> = d5.iter().map(|g| (g.clone(), transfer_def(&t1, &p, g))).collect();
    let same = d5.iter().all(|g| v[g] == transfer_cyc(&t1, &p, g) && v[g] == transfer_def(&t2, &p, g) && v[g] == transfer_cyc(&t2, &p, g));
    let hom = d5.iter().all(|a| d5.iter().all(|b| v[&mul(a, b)] == mul(&v[a], &v[b])));
    let k: Vec<P> = d5.iter().filter(|g| v[*g] == e5).cloned().collect();
    let meets: Vec<&P> = k.iter().filter(|g| p.contains(g)).collect();
    println!("two roads x two transversals agree on all 10: {}; V(ab) = V(a)V(b) for all 100 pairs: {}", yn(same), yn(hom));
    println!("kernel: {}; size {}; meets P only in 1: {}", names(&k), k.len(), yn(meets == vec![&e5]));
    let odd: Vec<P> = d5.iter().filter(|g| sign(&d5, g) % 2 == 1).cloned().collect();
    println!("odd swap count under left multiplication: {}; f makes {} swaps", names(&odd), sign(&d5, &f5));
    assert!(same && hom && k.len() == 5 && v[&f5] == f5 && v[&r5] == e5 && conj.len() == 5);
    assert!(k == d5.iter().filter(|g| sign(&d5, g) % 2 == 0).cloned().collect::<Vec<P>>());

    let (r15, f15) = (perm(15, |i| i + 1), perm(15, |i| -i));
    let (s3r, s3f, c5, c3) = (perm(3, |i| i + 1), perm(3, |i| -i), perm(5, |i| i + 1), perm(3, |i| i + 1));
    let (i5, i3, sw) = (id(5), id(3), vec![1, 0]);
    let thirty: Vec<(&str, Vec<P>, P)> = vec![
        ("D15", vec![r15.clone(), f15.clone()], f15.clone()),
        ("S3 x Z mod 5", vec![glue(&[&s3r, &i5]), glue(&[&s3f, &i5]), glue(&[&i3, &c5])], glue(&[&s3f, &i5])),
        ("D5 x Z mod 3", vec![glue(&[&r5, &i3]), glue(&[&f5, &i3]), glue(&[&e5, &c3])], glue(&[&f5, &i3])),
        ("Z mod 30", vec![glue(&[&sw, &c3, &c5])], glue(&[&sw, &i3, &i5]))];
    for (lab, gens, inv2) in thirty {
        let g = closure(&gens);
        let (c, k, a, s, kk) = test(lab, &g, &[id(inv2.len()), inv2.clone()]);
        let sk: Vec<P> = g.iter().filter(|x| sign(&g, x) % 2 == 0).cloned().collect();
        println!("   members with an even swap count: {}, the same set as the kernel: {}", sk.len(), yn(sk == kk));
        assert!(c && k == 15 && a && s && sk == kk);
    }
    let (a7, b7) = (perm(7, |i| i + 1), perm(7, |i| 2 * i));
    let (c, k7, a, s, _) = test("order 21", &closure(&[a7, b7.clone()]), &[id(7), b7.clone(), power(&b7, 2)]);
    assert!(c && k7 == 7 && a && s);

    let s3 = closure(&[s3r.clone(), s3f]);
    let a3: Vec<P> = (0..3).map(|k| power(&s3r, k)).collect();
    let ts = cosets(&s3, &a3, false);
    let vs = transfer_cyc(&ts, &a3, &s3r);
    println!("break 1, S3 with p = 3: |N(P)| {}; V(r) is the identity: {}, not r^2; kernel size {}", nsize(&s3, &a3), yn(vs == a3[0]),
        s3.iter().filter(|g| transfer_cyc(&ts, &a3, g) == a3[0]).count());
    let (a4, v4) = (closure(&[vec![1, 2, 0, 3], vec![1, 0, 3, 2]]), closure(&[vec![1, 0, 3, 2], vec![2, 3, 0, 1]]));
    let (ta, dbl) = (cosets(&a4, &v4, false), vec![1, 0, 3, 2]);
    println!("break 2, A4 with p = 2: |P| {}, |N(P)| {}; kernel size {} of 12; V((01)(23)) = 1: {}", v4.len(), nsize(&a4, &v4),
        a4.iter().filter(|g| transfer_cyc(&ta, &v4, g) == v4[0]).count(), yn(transfer_cyc(&ta, &v4, &dbl) == v4[0]));
    let (a5, t) = (closure(&[vec![1, 2, 3, 4, 0], vec![1, 2, 0, 3, 4]]), vec![1, 0, 3, 2, 4]);
    println!("break 3, A5 = 2 x 30: (01)(23) makes {} swaps; members with an odd count: {}",
        sign(&a5, &t), a5.iter().map(|g| sign(&a5, g) % 2).sum::<usize>());
    let (s4, d4) = (closure(&[vec![1, 2, 3, 0], vec![1, 0, 2, 3]]), closure(&[vec![1, 2, 3, 0], vec![0, 3, 2, 1]]));
    let (ta4, tb4, z) = (cosets(&s4, &d4, false), cosets(&s4, &d4, true), vec![id(4), vec![2, 3, 0, 1]]);
    let diff = s4.iter().filter(|g| transfer_def(&ta4, &d4, g) != transfer_def(&tb4, &d4, g)).count();
    let modz = s4.iter().filter(|g| {
        let (x, y) = (transfer_def(&ta4, &d4, g), transfer_def(&tb4, &d4, g));
        sorted(z.iter().map(|w| mul(&x, w)).collect()) == sorted(z.iter().map(|w| mul(&y, w)).collect())
    }).count();
    println!("break 4, S4 into D4 unabelianised: transversals disagree on {} of 24; agree modulo D4's commutators on {}", diff, modz);
    let dd5 = derived(&d5); let td = cosets(&d5, &dd5, false); let triv = d5.iter().all(|g| transfer_cyc(&td, &dd5, g) == e5);
    println!("D4's commutator subgroup has size {}; D5's has size {}, transfer into it trivial: {}", derived(&d4).len(), dd5.len(), yn(triv));
    assert!(triv && dd5.len() == 5);                     // Furtwangler on D5: the transfer into D5' is trivial
    assert!(vs == a3[0] && transfer_cyc(&ta, &v4, &dbl) == v4[0] && sign(&a5, &t) == 30 && modz == 24 && diff > 0);
    println!("ALL CHECKS PASS");
}

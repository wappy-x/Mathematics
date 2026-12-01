// Yoneda Ext -- the same check as the Python, in Rust.  No crates.
// Part 1: the ring R = F2[x]/(x^m) and the module k = F2, on which x acts as 0.
// A member of the cyclic module A_j = F2[x]/(x^j) is a bitmask (bit r = coefficient
// of x^r), and a map between cyclic modules is fixed by the image u of 1.
// Three roads: Ext^n from the free resolution; the class of a spliced n-step
// sequence, by lifting the resolution into it; and the product of two cocycles,
// by lifting one along the resolution and composing.  All must agree.
// Part 2: over the integers, Ext^1(Z/3, Z/3) and the Baer sum, built member by member.
use std::collections::BTreeSet;

fn mul(a: u32, b: u32, l: u32) -> u32 { // product of two F2 polynomials, cut off at x^l
    let mut r = 0;
    for i in 0..l { if a >> i & 1 == 1 { r ^= b << i; } }
    r & ((1 << l) - 1)
}
fn deg(m: u32, i: usize) -> u32 { if i % 2 == 1 { 1 } else { m - 1 } }
fn ext_size(m: u32, n: usize) -> usize { // road 1: |ker d*_(n+1)| / |im d*_n|
    let ker = (0..2).filter(|&g| mul(1 << deg(m, n + 1), g, 1) == 0).count();
    let img: BTreeSet<u32> = if n > 0 { (0..2).map(|g| mul(1 << deg(m, n), g, 1)).collect() } else { [0].into() };
    ker / img.len()
}
type Seq = (Vec<u32>, Vec<u32>);
fn exact(s: &Seq) -> bool {
    let (js, us) = s;
    for k in 0..js.len() {
        let ker: BTreeSet<u32> = (0..1 << js[k]).filter(|&e| k == us.len() || mul(e, us[k], js[k + 1]) == 0).collect();
        let img: BTreeSet<u32> = if k > 0 { (0..1 << js[k - 1]).map(|e| mul(e, us[k - 1], js[k])).collect() } else { [0].into() };
        if ker != img { return false; }
    }
    true
}
fn splice(s1: &Seq, s2: &Seq) -> Seq {
    let mut js = s1.0[..s1.0.len() - 1].to_vec();
    js.extend_from_slice(&s2.0[1..]);
    let mut us = s1.1[..s1.1.len() - 1].to_vec();
    us.push(mul(s1.1[s1.1.len() - 1], s2.1[0], s2.0[1]));
    us.extend_from_slice(&s2.1[1..]);
    (js, us)
}
fn seq_class(m: u32, s: &Seq) -> (usize, Vec<u32>) { // road 2: every lift of the resolution
    let (js, us) = s;
    let n = us.len() - 1;
    let mut lifts: Vec<Vec<u32>> = (0..1 << js[n]).filter(|&e| mul(e, us[n], js[n + 1]) == 1).map(|e| vec![e]).collect();
    for i in 1..=n {
        let t = n - i;
        let mut new = vec![];
        for f in &lifts {
            let want = mul(1 << deg(m, i), *f.last().unwrap(), js[t + 1]);
            for e in 0..1 << js[t] {
                if mul(e, us[t], js[t + 1]) == want { let mut g = f.clone(); g.push(e); new.push(g); }
            }
        }
        lifts = new;
    }
    let cl: BTreeSet<u32> = lifts.iter().map(|f| *f.last().unwrap()).collect();
    (lifts.len(), cl.into_iter().collect())
}
fn cocycle_product(m: u32, a: usize, b: usize) -> Vec<u32> { // road 3: lift, then compose
    let mut lifts: Vec<Vec<u32>> = (0..1 << m).filter(|g| g & 1 == 1).map(|g| vec![g]).collect();
    for i in 1..=a {
        let mut new = vec![];
        for g in &lifts {
            let want = mul(1 << deg(m, b + i), *g.last().unwrap(), m);
            for h in 0..1 << m { if mul(1 << deg(m, i), h, m) == want { let mut q = g.clone(); q.push(h); new.push(q); } }
        }
        lifts = new;
    }
    let cl: BTreeSet<u32> = lifts.iter().map(|g| g.last().unwrap() & 1).collect();
    cl.into_iter().collect()
}
fn fv<T: std::fmt::Display>(v: &[T]) -> String {
    format!("[{}]", v.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(", "))
}
fn tf(b: bool) -> &'static str { if b { "True" } else { "False" } }

// ---- Part 2: an extension 0 -> N -> E -> M -> 0 as tables on member numbers ----
struct Ext { add: Vec<Vec<usize>>, i: Vec<usize>, p: Vec<usize>, act: Vec<usize>, pull: usize }
fn z9(a: usize) -> Ext { // Z/9, N in by 1 -> 3, end map 1 -> a (mod 3)
    Ext { add: (0..9).map(|u| (0..9).map(|v| (u + v) % 9).collect()).collect(), i: (0..3).map(|n| 3 * n).collect(),
          p: (0..9).map(|e| a * e % 3).collect(), act: (0..9).map(|e| 3 * e % 9).collect(), pull: 0 }
}
fn carry(x: &Ext) -> Vec<usize> { // lift 1 of M to s; d_1 sends s to i(c); c is the class
    let mut cs = BTreeSet::new();
    for s in 0..x.p.len() { if x.p[s] == 1 { for (c, &v) in x.i.iter().enumerate() { if v == x.act[s] { cs.insert(c); } } } }
    cs.into_iter().collect()
}
fn baer(x: &Ext, y: &Ext, anti: bool) -> Ext { // pull back over M, then divide by {(i n, -i n)}
    let zero = y.i[0];
    let neg = |e: usize| if anti { (0..y.p.len()).find(|&f| y.add[e][f] == zero).unwrap() } else { e };
    let rel: Vec<(usize, usize)> = (0..x.i.len()).map(|n| (x.i[n], neg(y.i[n]))).collect();
    let rep = |u: usize, v: usize| rel.iter().map(|&(r, q)| (x.add[u][r], y.add[v][q])).min().unwrap();
    let mut pull = 0;
    let mut set = BTreeSet::new();
    for u in 0..x.p.len() { for v in 0..y.p.len() { if x.p[u] == y.p[v] { pull += 1; set.insert(rep(u, v)); } } }
    let els: Vec<(usize, usize)> = set.into_iter().collect();
    let idx = |e: (usize, usize)| els.binary_search(&e).unwrap();
    Ext { add: els.iter().map(|s| els.iter().map(|w| idx(rep(x.add[s.0][w.0], y.add[s.1][w.1]))).collect()).collect(),
          i: (0..x.i.len()).map(|n| idx(rep(x.i[n], zero))).collect(), p: els.iter().map(|e| x.p[e.0]).collect(),
          act: els.iter().map(|e| idx(rep(x.act[e.0], y.act[e.1]))).collect(), pull }
}
fn times(x: &Ext, k: usize, e: usize) -> usize { let mut r = x.i[0]; for _ in 0..k { r = x.add[r][e]; } r }
fn equivalences(y: &Ext, x: &Ext) -> usize { // maps Y -> X fixing N and M, a generator of Y sent anywhere
    let g = (0..y.p.len()).find(|&e| (0..9).map(|k| times(y, k, e)).collect::<BTreeSet<_>>().len() == 9).unwrap();
    let mut good = 0;
    for h in 0..x.p.len() {
        let mut phi = vec![0; 9];
        for k in 0..9 { phi[times(y, k, g)] = times(x, k, h); }
        let bij = phi.iter().collect::<BTreeSet<_>>().len() == 9;
        if bij && (0..3).all(|n| phi[y.i[n]] == x.i[n]) && (0..9).all(|e| x.p[phi[e]] == y.p[e]) { good += 1; }
    }
    good
}

fn main() {
    let t: Seq = (vec![1, 2, 1], vec![2, 1]); // 0 -> k -> A -> k -> 0: 1 -> x, then a + bx -> a
    println!("A = F2[x]/(x^2) has 4 members 0, 1, x, 1+x; t is 0 -> k -> A -> k -> 0, exact: {}", tf(exact(&t)));
    for (m, name) in [(2, "F2[x]/(x^2)"), (3, "F2[x]/(x^3)"), (1, "the field F2")] {
        let v: Vec<usize> = (0..5).map(|n| ext_size(m, n)).collect();
        println!("{}: sizes of Ext^0..Ext^4(k, k) from the resolution: {}", name, fv(&v));
    }
    assert!((0..5).all(|n| ext_size(2, n) == 2) && ext_size(1, 1) == 1);
    let mut pw: Vec<Seq> = vec![t.clone(), t.clone()];
    for n in 1..5 {
        let (nl, cl) = seq_class(2, &pw[n]);
        println!("t^{}: modules {}, exact {}, lifts tried {}, classes seen {}", n, fv(&pw[n].0), tf(exact(&pw[n])), nl, fv(&cl));
        assert!(exact(&pw[n]) && cl == vec![1] && nl == 1 << n);
        let next = splice(&pw[n], &t);
        pw.push(next);
    }
    println!("products t^a.t^b (a, b): spliced sequence class / cocycle product");
    for (a, b) in [(1, 1), (1, 2), (2, 1), (1, 3), (2, 2), (3, 1)] {
        let (sp, cp) = (seq_class(2, &splice(&pw[a], &pw[b])).1, cocycle_product(2, a, b));
        println!("  ({}, {}) -> degree {}: {} / {}", a, b, a + b, fv(&sp), fv(&cp));
        assert!(sp == vec![1] && cp == vec![1]);
    }
    let t2 = splice(&t, &t);
    println!("t^2 is 0 -> k -> A -> A -> k -> 0, middle map {} = times x; over F2[x]/(x^2) class {}", t2.1[1], fv(&seq_class(2, &t2).1));
    let c3 = seq_class(3, &t2).1;
    println!("same sequence over F2[x]/(x^3): t class {} but t.t class {} and cocycle product {}",
             fv(&seq_class(3, &t).1), fv(&c3), fv(&cocycle_product(3, 1, 1)));
    assert!(c3 == vec![0] && cocycle_product(3, 1, 1) == vec![0] && ext_size(3, 2) == 2);

    let (e1, e2) = (z9(1), z9(2));
    let image: BTreeSet<usize> = (0..e1.i.len()).map(|u| 3 * u % e1.i.len()).collect();   // Hom(Z, N) = N, modulo (times 3)^*
    let ext1 = e1.i.len() / image.len();
    println!("Ext^1_Z(Z/3, Z/3) = N/3N has {} members", ext1);
    println!("class of Z/9, end map 1 -> 1: {}; end map 1 -> 2: {}", fv(&carry(&e1)), fv(&carry(&e2)));
    let s = baer(&e1, &e1, true);
    println!("Baer sum of Z/9 (1 -> 1) with itself: pullback {} members, sum {} members, class {}", s.pull, s.p.len(), fv(&carry(&s)));
    println!("equivalences from it to Z/9 with end map 1 -> 2: {}; to 1 -> 1: {}", equivalences(&s, &e2), equivalences(&s, &e1));
    assert!(carry(&e1) == vec![1] && carry(&e2) == vec![2] && carry(&s) == vec![2] && equivalences(&s, &e2) == 3 && equivalences(&s, &e1) == 0);
    let tt = baer(&s, &e1, true);
    println!("Baer sum three times: {} members, class {}, every member times 3 is 0: {}", tt.p.len(), fv(&carry(&tt)),
             tf((0..tt.p.len()).all(|e| times(&tt, 3, e) == tt.i[0])));
    let f = baer(&e2, &e2, true);
    println!("Baer sum of Z/9 (1 -> 2) with itself: class {}", fv(&carry(&f)));
    let a = Ext { add: (0..4).map(|u| (0..4).map(|v| u ^ v).collect()).collect(), i: vec![0, 2],
                  p: (0..4).map(|e| e & 1).collect(), act: (0..4).map(|e| e << 1 & 3).collect(), pull: 0 };
    let b = baer(&a, &a, true);
    println!("over F2[x]/(x^2), t + t: {} members, class {}, x kills every member: {}", b.p.len(), fv(&carry(&b)),
             tf((0..b.p.len()).all(|e| b.act[e] == b.i[0])));
    let classes: BTreeSet<usize> = [carry(&e1), carry(&e2), carry(&tt)].concat().into_iter().collect();
    assert!(carry(&tt) == vec![0] && carry(&f) == vec![1] && carry(&b) == vec![0] && ext1 == classes.len() && ext1 == 3);
    let d = baer(&e1, &e1, false);
    println!("mistakes: Z/9 + Z/9 has {} members; pullback alone {}; dividing by the diagonal gives class {} and {} members",
             e1.p.len() * e2.p.len(), s.pull, fv(&carry(&d)), d.p.len());
    assert!(carry(&d) == vec![0] && s.p.len() == 9);
    println!("ALL CHECKS PASS");
}

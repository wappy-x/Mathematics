// Stable infinity-categories in outline -- the check behind the card.  std only, no crates.
// Chain complexes over the field F_p (p = 7) model the stable infinity-category D(k).
// f : F_7^2 -> F_7^3 sends (x, y) to (x+y, 2(x+y), 3(x+y)), so it has rank 1.
// Road 1: homology dimensions from ranks (row reduction).  Road 2: the cofibre built as a
// pushout and the fibre built as a pullback, every vector listed and counted.  Road 3: Euler.
use std::collections::HashSet;

type V = Vec<i64>;

fn vecs(n: usize, p: i64) -> Vec<V> {
    let mut out: Vec<V> = vec![vec![]];
    for _ in 0..n {
        let mut next = vec![];
        for v in &out {
            for a in 0..p { let mut w = v.clone(); w.push(a); next.push(w); }
        }
        out = next;
    }
    out
}
fn apply(m: &[V], v: &V, p: i64) -> V {
    m.iter().map(|row| row.iter().zip(v).map(|(a, b)| a * b).sum::<i64>().rem_euclid(p)).collect()
}
fn add(u: &V, v: &V, p: i64) -> V { u.iter().zip(v).map(|(a, b)| (a + b).rem_euclid(p)).collect() }
fn neg(v: &V, p: i64) -> V { v.iter().map(|a| (-a).rem_euclid(p)).collect() }

fn rank(m0: &[V], p: i64) -> i64 {
    let mut m: Vec<V> = m0.iter().map(|r| r.iter().map(|a| a.rem_euclid(p)).collect()).collect();
    let mut r = 0;
    for c in 0..m[0].len() {
        let piv = (r..m.len()).find(|&i| m[i][c] % p != 0);
        let Some(piv) = piv else { continue };
        m.swap(r, piv);
        let inv = (1..p).find(|a| a * m[r][c] % p == 1).unwrap();
        m[r] = m[r].iter().map(|a| a * inv % p).collect();
        for i in 0..m.len() {
            let t = m[i][c];
            if i != r && t % p != 0 {
                let mr = m[r].clone();
                m[i] = m[i].iter().zip(&mr).map(|(a, b)| (a - t * b).rem_euclid(p)).collect();
            }
        }
        r += 1;
    }
    r as i64
}
fn logp(mut n: usize, p: i64) -> i64 {
    let mut k = 0;
    while n > 1 { assert!(n % p as usize == 0); n /= p as usize; k += 1; }
    k
}

struct Study { all: usize, r: i64, cof: (i64, i64), fib: (i64, i64), po: (usize, usize), pb: (usize, usize),
               valid: usize, null: usize, fills: usize, delta_null: bool }

fn study(f: &[V], p: i64) -> Study {
    let (xs, ys, z) = (vecs(2, p), vecs(3, p), vec![0i64; 3]);
    let fx = |x: &V| apply(f, x, p);
    let r = rank(f, p);
    // road 1: cone F_p^2 (degree 1) -> F_p^3 (degree 0) by f; cocone F_p^2 (0) -> F_p^3 (-1) by -f
    let cof = (2 - r, 3 - r);
    let negf: Vec<V> = f.iter().map(|row| neg(row, p)).collect();
    let fib = (2 - rank(&negf, p), 3 - r);
    // road 2a: pushout; the class of (x, y) is y + f x, and d(x) = class of (x, 0)
    let mut p0 = HashSet::new();
    for x in &xs { for y in &ys { p0.insert(add(y, &fx(x), p)); } }
    let z1 = xs.iter().filter(|x| fx(x) == z).count();
    let b0: HashSet<V> = xs.iter().map(|x| fx(x)).collect();
    let po = (z1, p0.len() / b0.len());
    // road 2b: pullback; degree 0 is {(x, a) : f x + a = 0}, and d(x, a) = a
    let mut k0 = vec![];
    for x in &xs { for a in &ys { if add(&fx(x), a, p) == z { k0.push((x.clone(), a.clone())); } } }
    let bk: HashSet<V> = k0.iter().map(|(_, a)| a.clone()).collect();
    let pb = (k0.iter().filter(|(_, a)| *a == z).count(), ys.len() / bk.len());
    // fill-ins: phi (2 x 2) with every row of F phi in the row space of F, modulo phi with
    // every row of phi in that row space
    let rows: HashSet<V> = ys.iter()
        .map(|v| (0..2).map(|j| (0..3).map(|i| v[i] * f[i][j]).sum::<i64>().rem_euclid(p)).collect())
        .collect();
    let (mut valid, mut null, mut delta_null) = (vec![], vec![], false);
    for r0 in &xs { for r1 in &xs {
        let ph = [r0.clone(), r1.clone()];
        let fphi: Vec<V> = (0..3).map(|i| (0..2)
            .map(|j| (0..2).map(|k| f[i][k] * ph[k][j]).sum::<i64>().rem_euclid(p)).collect()).collect();
        if fphi.iter().all(|w| rows.contains(w)) { valid.push(ph.clone()); }
        if ph.iter().all(|w| rows.contains(w)) {
            if ph[0] == vec![1, 0] && ph[1] == vec![0, 1] { delta_null = true; }
            null.push(ph);
        }
    } }
    let vs: HashSet<[V; 2]> = valid.iter().cloned().collect();
    assert!(null.iter().all(|ph| vs.contains(ph)) && valid.len() % null.len() == 0);
    Study { all: xs.len() * xs.len(), r, cof, fib, po, pb, valid: valid.len(), null: null.len(), fills: valid.len() / null.len(), delta_null }
}

fn show(label: &str, vals: &[String]) { println!("{:<48}{}", label, vals.join(" ")); }
macro_rules! s { ($($v:expr),*) => { vec![$($v.to_string()),*] }; }

fn main() {
    let p = 7i64;
    let f: Vec<V> = vec![vec![1, 1], vec![2, 2], vec![3, 3]];
    let st = study(&f, p);
    let (xs, ys) = (vecs(2, p), vecs(3, p));
    let fx = |x: &V| apply(&f, x, p);
    show("rank of f over F_7", &s![st.r]);
    show("vectors in X = F_7^2, in Y = F_7^3", &s![xs.len(), ys.len()]);
    show("road 1 cofibre dims H_1 H_0 (ranks)", &s![st.cof.0, st.cof.1]);
    show("road 2 cofibre sizes H_1 H_0 (pushout)", &s![st.po.0, st.po.1]);
    show("road 1 fibre dims H_0 H_-1 (ranks)", &s![st.fib.0, st.fib.1]);
    show("road 2 fibre sizes H_0 H_-1 (pullback)", &s![st.pb.0, st.pb.1]);
    assert!((logp(st.po.0, p), logp(st.po.1, p)) == st.cof && st.cof == (1, 2));
    assert!((logp(st.pb.0, p), logp(st.pb.1, p)) == st.fib && st.fib == st.cof);
    // road 3: Euler of the chain groups against Euler of the homology counted in road 2
    let (chain, hom) = (logp(ys.len(), p) - logp(xs.len(), p), logp(st.po.1, p) - logp(st.po.0, p));
    let (fchain, fhom) = (logp(xs.len(), p) - logp(ys.len(), p), logp(st.pb.0, p) - logp(st.pb.1, p));
    show("Euler cofibre: chain 3-2, homology 2-1", &s![chain, hom]);
    show("Euler fibre: chain 2-3, homology 1-2", &s![fchain, fhom]);
    assert!(chain == hom && hom == 1 && fchain == fhom && fhom == -hom);
    // the pushout square is also a pullback: fib(g : Y -> C), d(y, x) = y - f x, recovers X
    let z = vec![0i64; 3];
    let (mut cyc, mut img) = (HashSet::new(), HashSet::new());
    for y in &ys { for x in &xs {
        let d = add(y, &neg(&fx(x), p), p);
        if d == z { cyc.insert((y.clone(), x.clone())); }
        img.insert(d);
    } }
    let g: Vec<V> = (0..3).map(|i| {
        let mut row: V = (0..3).map(|j| (i == j) as i64).collect();
        row.extend(neg(&f[i], p)); row }).collect();
    show("fib(Y -> C) dims H_0 H_-1 (ranks)", &s![5 - rank(&g, p), 3 - rank(&g, p)]);
    show("fib(Y -> C) sizes H_0 H_-1 (counted)", &s![cyc.len(), ys.len() / img.len()]);
    let comp: HashSet<(V, V)> = xs.iter().map(|x| (fx(x), x.clone())).collect();
    assert!(cyc.len() == xs.len() && comp == cyc);
    // what breaks
    let strict = xs.iter().map(|x| fx(x)).collect::<HashSet<V>>().len();
    show("strict pullback |im f| against |X|", &s![strict, xs.len()]);
    let ker = xs.iter().filter(|x| fx(x) == z).count();
    let quot = xs.len() / ker;
    show("degrees >= 0: |fibre|, |X/ker f| against |Y|", &s![ker, quot, ys.len()]);
    assert!(strict != xs.len() && quot != ys.len());
    show("fill-in maps phi: all, allowed, null, classes", &s![st.all, st.valid, st.null, st.fills]);
    let formula = p.pow((st.cof.0 * st.cof.0) as u32);
    show("fill-in classes, formula 7^(dim ker f)^2", &s![formula]);
    assert!(st.fills as i64 == formula && formula == 7 && !st.delta_null);
    // try changing
    let tries: Vec<(&str, Vec<V>, i64)> = vec![
        ("rank 0, f = 0", vec![vec![0, 0]; 3], 7),
        ("rank 2", vec![vec![1, 0], vec![0, 1], vec![1, 1]], 7),
        ("p = 2", f.clone(), 2)];
    for (name, f2, p2) in &tries {
        let t = study(f2, *p2);
        let eu = logp(t.po.1, *p2) - logp(t.po.0, *p2); // Euler of the counted homology; chain 3 - 2 = 1
        show(&format!("try {}: cofibre dims, Euler", name), &s![t.cof.0, t.cof.1, eu]);
        show(&format!("try {}: sizes H_1 H_0, fill-ins", name), &s![t.po.0, t.po.1, t.fills]);
        assert!(t.fills as i64 == p2.pow((t.cof.0 * t.cof.0) as u32) && eu == 1);
        assert!((logp(t.pb.0, *p2), logp(t.pb.1, *p2)) == t.fib && t.fib == t.cof);
    }
    println!("ALL CHECKS PASS");
}

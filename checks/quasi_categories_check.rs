// Quasi-categories -- the check behind the card.  std only.  Same steps as the Python:
// Part 1, nerves: an n-simplex is a chain of n composable arrows, a 0-simplex [object];
// horns by brute force over face families, fillers by search, binomials as a second road.
// Part 2, the singular set of the circle: a path is stored by its lift, in turns.
use std::f64::consts::PI;
use std::rc::Rc;
type Sx = Vec<usize>;
struct Cat { obj: usize, arr: Vec<(usize, usize)>, idn: Vec<usize>, q: usize } // q > 0: the group Z/q
fn poset(m: usize) -> Cat { // 0 < 1 < ... < m: one arrow a -> b whenever a <= b
    let arr: Vec<(usize, usize)> = (0..=m).flat_map(|a| (a..=m).map(move |b| (a, b))).collect();
    let idn = (0..=m).map(|x| arr.iter().position(|&p| p == (x, x)).unwrap()).collect();
    Cat { obj: m + 1, arr, idn, q: 0 }
}
fn cyclic(q: usize) -> Cat { Cat { obj: 1, arr: vec![(0, 0); q], idn: vec![0], q } }
fn comp(c: &Cat, g: usize, f: usize) -> usize {
    if c.q > 0 { (g + f) % c.q } else { c.arr.iter().position(|&p| p == (c.arr[f].0, c.arr[g].1)).unwrap() }
}
fn simplices(c: &Cat, n: usize) -> Vec<Sx> {
    if n == 0 { return (0..c.obj).map(|x| vec![x]).collect(); }
    let mut out: Vec<Sx> = (0..c.arr.len()).map(|f| vec![f]).collect();
    for _ in 1..n { out = out.iter().flat_map(|s| (0..c.arr.len()).filter(|&f| c.arr[*s.last().unwrap()].1 == c.arr[f].0)
        .map(move |f| { let mut t = s.clone(); t.push(f); t })).collect(); }
    out
}
fn face(c: &Cat, i: usize, x: &Sx, n: usize) -> Sx { // d_i: delete vertex i; inside, compose the two arrows there
    if n == 1 { return vec![if i == 0 { c.arr[x[0]].1 } else { c.arr[x[0]].0 }]; }
    if i == 0 { return x[1..].to_vec(); }
    if i == n { return x[..n - 1].to_vec(); }
    let mut out = x[..i - 1].to_vec(); out.push(comp(c, x[i], x[i - 1])); out.extend_from_slice(&x[i + 1..]); out
}
fn horns(c: &Cat, n: usize, k: usize) -> Vec<(Vec<Sx>, usize)> { // faces i != k agreeing on shared faces
    let (s, z) = (simplices(c, n - 1), simplices(c, n));
    let idx: Vec<usize> = (0..=n).filter(|&i| i != k).collect();
    let mut found = vec![];
    for code in 0..s.len().pow(n as u32) { // odometer, last place fastest
        let mut x: Vec<Sx> = vec![vec![]; n + 1];
        for (p, &i) in idx.iter().enumerate() { x[i] = s[(code / s.len().pow((n - 1 - p) as u32)) % s.len()].clone(); }
        let ok = idx.iter().all(|&i| idx.iter().all(|&j| i >= j || face(c, i, &x[j], n - 1) == face(c, j - 1, &x[i], n - 1)));
        if ok { let cnt = z.iter().filter(|w| idx.iter().all(|&i| face(c, i, w, n) == x[i])).count(); found.push((x, cnt)); }
    }
    found
}
fn classes(e: &[Sx], rel: &[(Sx, Sx)]) -> Vec<usize> { // connected pieces, by spreading the smallest label
    let mut lab: Vec<usize> = (0..e.len()).collect();
    let pos = |x: &Sx| e.iter().position(|y| y == x).unwrap();
    let mut moved = true;
    while moved { moved = false; for (a, b) in rel {
        let (i, j) = (pos(a), pos(b)); let m = lab[i].min(lab[j]);
        if lab[i] != m || lab[j] != m { lab[i] = m; lab[j] = m; moved = true; }
    } }
    lab
}
fn ho(c: &Cat, strict: bool) -> (usize, usize, usize) { // f ~ g when a 2-simplex has faces (identity, g, f)
    let (e, t) = (simplices(c, 1), simplices(c, 2));
    let rel: Vec<(Sx, Sx)> = t.iter().filter(|s| !strict || c.idn.contains(&s[1])).map(|s| (face(c, 2, s, 2), face(c, 1, s, 2))).collect();
    let lab = classes(&e, &rel);
    let cl = |x: &Sx| lab[e.iter().position(|y| y == x).unwrap()];
    let (mut good, mut pairs) = (0, 0);
    for f in &e { for g in &e {
        if c.arr[f[0]].1 != c.arr[g[0]].0 { continue; }
        let mut fills: Vec<usize> = t.iter().filter(|z| face(c, 0, z, 2) == *g && face(c, 2, z, 2) == *f).map(|z| cl(&face(c, 1, z, 2))).collect();
        fills.dedup(); pairs += 1;
        if fills.len() == 1 && fills[0] == cl(&vec![comp(c, g[0], f[0])]) { good += 1; }
    } }
    let mut d = lab.clone(); d.sort(); d.dedup();
    (d.len(), pairs, good)
}
type Path = Rc<dyn Fn(f64) -> f64>;
fn turns(p: &dyn Fn(f64) -> f64) -> f64 { // winding read from circle points alone: add the small angle steps
    let n = 2000; let (mut tot, mut prev) = (0.0, (1.0f64, 0.0f64));
    for j in 0..=n {
        let a = 2.0 * PI * p(j as f64 / n as f64); let pt = (a.cos(), a.sin());
        if j > 0 { tot += (prev.0 * pt.1 - prev.1 * pt.0).atan2(prev.0 * pt.0 + prev.1 * pt.1); }
        prev = pt;
    }
    tot / (2.0 * PI)
}
fn concat(p: Path, q: Path) -> Path { Rc::new(move |t| if t < 0.5 { p(2.0 * t) } else { p(1.0) + q(2.0 * t - 1.0) }) }
fn reverse(p: Path) -> Path { Rc::new(move |t| p(1.0 - t) - p(1.0)) }
fn beta(f: &Path, g: &Path, h: &Path, u: f64) -> f64 { // lift of the triangle's edge: f, then g, then h backwards
    if u <= 1.0 { f(u) } else if u <= 2.0 { 1.0 + g(u - 1.0) } else { 2.0 + h(3.0 - u) - h(1.0) }
}
fn cone_gap(f: &Path, g: &Path, h: &Path, ns: usize, nu: usize) -> f64 { // cone filler on a grid; largest step, in turns
    let row: Vec<f64> = (0..nu).map(|j| beta(f, g, h, 3.0 * j as f64 / nu as f64)).collect();
    let pts: Vec<Vec<f64>> = (0..=ns).map(|s| row.iter().map(|b| 1.0 + s as f64 / ns as f64 * (b - 1.0)).collect()).collect();
    let gap = |a: f64, b: f64| ((a - b).rem_euclid(1.0)).min((b - a).rem_euclid(1.0));
    let mut m: f64 = 0.0;
    for r in &pts { for j in 0..nu { m = m.max(gap(r[j], r[(j + 1) % nu])); } }
    for s in 0..ns { for j in 0..nu { m = m.max(gap(pts[s][j], pts[s + 1][j])); } }
    m
}
fn yn(b: bool) -> &'static str { if b { "yes" } else { "no" } }
fn main() {
    let (p2, z3) = (poset(2), cyclic(3));
    let sz: Vec<usize> = (0..4).map(|n| simplices(&p2, n).len()).collect();
    let bin: Vec<usize> = (0..4).map(|n| (n + 3) * (n + 2) / 2).collect();
    println!("simplices of N(0<1<2) in dims 0-3: {:?}; binomial C(n+3, 2): {:?}", sz, bin);
    let mut res_v = vec![];
    for (c, nm) in [(&p2, "N(0<1<2)"), (&z3, "N(Z/3)")] {
        let (mut quasi, mut kan, mut inner) = (true, true, true);
        for n in [2usize, 3] {
            let mut row = vec![];
            for k in 0..=n {
                let h = horns(c, n, k);
                let (one, none) = (h.iter().filter(|x| x.1 == 1).count(), h.iter().filter(|x| x.1 == 0).count());
                if k > 0 && k < n { quasi &= none == 0; inner &= one == h.len(); }
                kan &= none == 0;
                row.push(format!("k={}: {} horns, {} one filler, {} none", k, h.len(), one, none));
            }
            println!("{} dim {}: {}", nm, n, row.join("; "));
        }
        println!("{}: every inner horn has exactly one filler: {}; quasi-category: {}; Kan complex: {}", nm, yn(inner), yn(quasi), yn(kan));
        res_v.push((inner, quasi, kan));
    }
    let bad: Vec<Vec<Sx>> = horns(&p2, 2, 0).into_iter().filter(|x| x.1 == 0).map(|x| x.0).collect();
    let a = &p2.arr;
    let txt: Vec<String> = bad.iter().map(|x| format!("{}->{} & {}->{}", a[x[2][0]].0, a[x[2][0]].1, a[x[1][0]].0, a[x[1][0]].1)).collect();
    println!("outer horns at vertex 0 with no filler (a->b, a->c; missing b->c): {}", txt.join(", "));
    for m in [2usize, 3] { // second road: closed forms against brute force
        let cm = poset(m); let (i2, o2) = (horns(&cm, 2, 1), horns(&cm, 2, 0));
        let (f_in, f_out) = ((m + 3) * (m + 2) * (m + 1) / 6, (m + 1) * (m + 2) * (2 * m + 3) / 6);
        let un = o2.iter().filter(|x| x.1 == 0).count();
        println!("N(0<..<{}): inner 2-horns {} (formula {}); outer at 0: {} (formula {}); unfillable {} (formula {})", m, i2.len(), f_in, o2.len(), f_out, un, f_out - f_in);
        assert!(i2.len() == f_in && o2.len() == f_out && un == f_out - f_in);
    }
    let (hp, hz) = (ho(&p2, true), ho(&z3, true));
    for (nm, c, h) in [("N(0<1<2)", &p2, hp), ("N(Z/3)", &z3, hz)] { println!("homotopy category of {}: objects {}, arrow classes {} (category has {}); composite class well defined and equal to the category's in {} of {} composable pairs", nm, c.obj, h.0, c.arr.len(), h.2, h.1); }
    let (wp, wz) = (ho(&p2, false).0, ho(&z3, false).0);
    println!("drop the identity edge from the relation: N(0<1<2) gets {} classes, N(Z/3) gets {}", wp, wz);
    let f: Path = Rc::new(|t| t); let g: Path = Rc::new(|t| t * t);
    let hs: Vec<(&str, Path)> = vec![("steady, 2 turns", Rc::new(|t| 2.0 * t)), ("f then g, double speed", concat(f.clone(), g.clone())),
        ("slow start", Rc::new(|t: f64| 2.0 * t.powi(3))), ("backs up first", Rc::new(|t: f64| 2.0 * t - 0.6 * (2.0 * PI * t).sin())),
        ("only 1 turn", Rc::new(|t| t)), ("3 turns", Rc::new(|t| 3.0 * t))];
    let (wf, wg) = (turns(&*f), turns(&*g));
    println!("loops at the base point: f(t) = t winds {}, g(t) = t^2 winds {}", wf.round() as i64, wg.round() as i64);
    let mut res = vec![];
    for (nm, h) in &hs {
        let b = turns(&|t: f64| if t <= 1.0 / 3.0 { f(3.0 * t) } else if t <= 2.0 / 3.0 { 1.0 + g(3.0 * t - 1.0) } else { 2.0 + h(3.0 - 3.0 * t) - h(1.0) });
        let (c1, c2) = (cone_gap(&f, &g, h, 20, 300), cone_gap(&f, &g, h, 40, 600));
        res.push((b.round() as i64, c1, c2));
        println!("edge 02 = {}: end point {:.0}; boundary loop winds {}; cone filler largest step {:.4} then {:.4}: {}", nm, h(1.0), b.round() as i64, c1, c2, if c2 < 0.1 { "a filler" } else { "no filler" });
    }
    let at: Vec<String> = hs[..4].iter().map(|(_, h)| format!("{:.3}", h(0.75))).collect();
    println!("the four composites at t = 0.75: {}", at.join(", "));
    let mut stages = vec![];
    for i in 0..4 { for j in i + 1..4 { for s in 0..11 {
        let (pa, pb) = (hs[i].1.clone(), hs[j].1.clone()); let w = s as f64 / 10.0;
        stages.push(turns(&move |t| (1.0 - w) * pa(t) + w * pb(t)));
    } } }
    let (lo, hi) = stages.iter().fold((f64::MAX, f64::MIN), |(l, h), &x| (l.min(x), h.max(x)));
    println!("composites joined by straight-line homotopies: 6 pairs, {} stages, windings from {:.4} to {:.4}", stages.len(), lo, hi);
    let loops: Vec<(i64, Path)> = (-2i64..3).map(|w| (w, Rc::new(move |t: f64| w as f64 * t) as Path)).collect();
    let mut adds = 0;
    for (v, p) in &loops { for (w, q) in &loops { if turns(&*concat(p.clone(), q.clone())).round() as i64 == v + w { adds += 1; } } }
    let inv = loops.iter().filter(|(_, p)| turns(&*concat(p.clone(), reverse(p.clone()))).round() as i64 == 0).count();
    println!("homotopy category at the base point: composite of loops winding v and w winds v + w in {} of 25; loop then its reverse winds 0 in {} of 5", adds, inv);
    println!("figure, inner 0(60,240) 1(150,80) 2(240,240); outer 0(300,240) 2(390,80) 1(480,240)");
    assert!(sz == vec![3, 6, 10, 15] && bad.len() == 4);
    assert!(res_v[0] == (true, true, false) && res_v[1] == (true, true, true));
    assert!(hp == (6, 10, 10) && hz == (3, 9, 9) && wp == 3 && wz == 1);
    assert!((wf - 1.0).abs() < 1e-9 && (wg - 1.0).abs() < 1e-9 && res.iter().map(|r| r.0).collect::<Vec<_>>() == vec![0, 0, 0, 0, 1, -1]);
    assert!(res[..4].iter().all(|r| r.2 < r.1 && r.1 < 0.1) && res[4..].iter().all(|r| r.2 > 0.45));
    assert!(stages.iter().all(|s| (s - 2.0).abs() < 1e-9) && adds == 25 && inv == 5);
    println!("ALL CHECKS PASS");
}

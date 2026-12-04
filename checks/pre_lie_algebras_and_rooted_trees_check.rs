// Pre-Lie algebras and rooted trees -- the same check as pre_lie_algebras_and_rooted_trees_check.py, in Rust.
// Standard library only, no crates.  Fields on the line are coefficient vectors: [0, 0, 1] is x^2 d/dx.
// A rooted tree is a canonical string: "[]" is one vertex, a vertex with children is "[" + sorted children + "]".
use std::collections::{BTreeMap, BTreeSet};
type P1 = Vec<i64>; type P2 = BTreeMap<(i64, i64), i64>; type T = BTreeMap<String, i64>; type V2 = [P2; 2];
fn deriv(p: &P1) -> P1 { let r: P1 = p.iter().enumerate().skip(1).map(|(i, c)| i as i64 * c).collect(); if r.is_empty() { vec![0] } else { r } }
fn mul(p: &P1, q: &P1) -> P1 { let mut r = vec![0; p.len() + q.len() - 1]; for (i, a) in p.iter().enumerate() { for (j, b) in q.iter().enumerate() { r[i + j] += a * b; } } r }
fn add(p: &P1, q: &P1, s: i64) -> P1 {
    let mut r: P1 = (0..p.len().max(q.len())).map(|i| p.get(i).copied().unwrap_or(0) + s * q.get(i).copied().unwrap_or(0)).collect();
    while r.len() > 1 && *r.last().unwrap() == 0 { r.pop(); } r
}
fn fmt(terms: &[(i64, String)]) -> String { // signed sum of (coefficient, label) pairs
    let mut out = String::new();
    for (c, lab) in terms {
        let mag = if c.abs() != 1 || lab.is_empty() { c.abs().to_string() } else { String::new() };
        let sign = match (out.is_empty(), *c < 0) { (true, true) => "-", (true, false) => "", (false, true) => " - ", _ => " + " };
        out += &format!("{}{}{}", sign, mag, lab);
    }
    if out.is_empty() { "0".to_string() } else { out }
}
fn e(v: &str, k: i64) -> String { if k == 0 { String::new() } else if k == 1 { v.to_string() } else { format!("{}^{}", v, k) } } fn mono2(a: i64, b: i64) -> String { e("x", a) + &e("y", b) }
fn show(p: &P1) -> String { fmt(&p.iter().enumerate().filter(|(_, c)| **c != 0).map(|(i, c)| (*c, mono2(i as i64, 0))).collect::<Vec<_>>()) }
type Prod = fn(&P1, &P1) -> P1; type Rule = fn(&str, &str) -> Vec<String>; type Fl<'a> = &'a dyn Fn(f64) -> [f64; 2];
fn pre(f: &P1, g: &P1) -> P1 { mul(f, &deriv(g)) } // (f d/dx) acting on (g d/dx) = f g' d/dx
fn two(f: &P1, g: &P1) -> P1 { mul(f, &deriv(&deriv(g))) }
fn com(f: &P1, g: &P1, pr: Prod) -> P1 { add(&pr(f, g), &pr(g, f), -1) }
fn ass(x: &P1, y: &P1, z: &P1, pr: Prod) -> P1 { add(&pr(&pr(x, y), z), &pr(x, &pr(y, z)), -1) }
fn jac(x: &P1, y: &P1, z: &P1, pr: Prod) -> P1 { let c = |a: &P1, b: &P1| com(a, b, pr); add(&add(&c(&c(x, y), z), &c(&c(y, z), x), 1), &c(&c(z, x), y), 1) }
fn val(p: &P1, x: i64) -> i64 { p.iter().enumerate().map(|(i, c)| c * x.pow(i as u32)).sum() }
fn comp(r: &P1, u: f64) -> f64 { 2.0 * u.sqrt() * r.iter().enumerate().map(|(i, c)| *c as f64 * u.sqrt().powi(i as i32)).sum::<f64>() }
fn in_u(p: &P1, q: &P1, x: f64) -> f64 { // product in the u = x^2 chart, read back in d/dx at x
    let (h, u) = (1e-5, x * x); comp(p, u) * ((comp(q, u + h) - comp(q, u - h)) / (2.0 * h)) / (2.0 * x)
}
fn lin<K: Ord + Clone>(a: &BTreeMap<K, i64>, b: &BTreeMap<K, i64>, s: i64) -> BTreeMap<K, i64> {
    let mut r = a.clone(); for (k, v) in b { *r.entry(k.clone()).or_insert(0) += s * v; }
    r.into_iter().filter(|(_, v)| *v != 0).collect()
}
fn d2(p: &P2, k: usize) -> P2 {
    p.iter().filter(|((a, b), _)| if k == 0 { *a > 0 } else { *b > 0 })
        .map(|(&(a, b), c)| if k == 0 { ((a - 1, b), c * a) } else { ((a, b - 1), c * b) }).collect()
}
fn pmul(p: &P2, q: &P2) -> P2 {
    let mut r = P2::new(); for (&(a, b), c) in p { for (&(e, k), d) in q { *r.entry((a + e, b + k)).or_insert(0) += c * d; } }
    r.into_iter().filter(|(_, v)| *v != 0).collect()
}
fn vpre(x: &V2, y: &V2) -> V2 { [0, 1].map(|i| lin(&pmul(&x[0], &d2(&y[i], 0)), &pmul(&x[1], &d2(&y[i], 1)), 1)) }
fn vadd(x: &V2, y: &V2, s: i64) -> V2 { [0, 1].map(|i| lin(&x[i], &y[i], s)) }
fn vass(x: &V2, y: &V2, z: &V2) -> V2 { vadd(&vpre(&vpre(x, y), z), &vpre(x, &vpre(y, z)), -1) }
fn vcom(x: &V2, y: &V2) -> V2 { vadd(&vpre(x, y), &vpre(y, x), -1) }
fn pshow(p: &P2) -> String { fmt(&p.iter().map(|(&(a, b), c)| (*c, mono2(a, b))).collect::<Vec<_>>()) }
fn p2(terms: &[((i64, i64), i64)]) -> P2 { terms.iter().cloned().collect() }
fn kids(t: &str) -> Vec<String> {
    let (mut out, mut depth, mut start) = (vec![], 0, 1);
    for (i, ch) in t[1..t.len() - 1].chars().enumerate() {
        depth += if ch == '[' { 1 } else { -1 };
        if depth == 0 { out.push(t[start..i + 2].to_string()); start = i + 2; }
    }
    out
}
fn node(mut cs: Vec<String>) -> String { cs.sort(); format!("[{}]", cs.concat()) }
fn graft(s: &str, t: &str) -> Vec<String> { // graft s onto each vertex of t, in turn
    let cs = kids(t);
    let mut res = vec![node([cs.clone(), vec![s.to_string()]].concat())];
    for i in 0..cs.len() { for r in graft(s, &cs[i]) { let mut c2 = cs.clone(); c2[i] = r; res.push(node(c2)); } }
    res
}
fn rgraft(s: &str, t: &str) -> Vec<String> { graft(t, s) } // the other convention
fn gr(a: &T, b: &T, rule: Rule) -> T { // bilinear: A > B on combinations of trees
    let mut r = T::new(); for (s, x) in a { for (t, y) in b { for g in rule(s, t) { *r.entry(g).or_insert(0) += x * y; } } }
    r.into_iter().filter(|(_, v)| *v != 0).collect()
}
fn tass(x: &T, y: &T, z: &T, rule: Rule) -> T { lin(&gr(&gr(x, y, rule), z, rule), &gr(x, &gr(y, z, rule), rule), -1) }
fn nm(t: &str) -> String { t.replace("[]", "o") } fn tshow(a: &T) -> String { fmt(&a.iter().map(|(k, v)| (*v, nm(k))).collect::<Vec<_>>()) }
fn one_tree(s: &str) -> T { [(s.to_string(), 1)].into_iter().collect() }
fn ftree(t: &str, fx: &P1) -> P1 { // elementary differential of the tree t for y' = f(y)
    let (mut r, mut dk) = (vec![1], fx.clone()); for c in kids(t) { r = mul(&r, &ftree(&c, fx)); dk = deriv(&dk); } mul(&r, &dk)
}
const PR: i64 = 1_000_000_007; fn powm(mut b: i64, mut e: i64) -> i64 { let mut r = 1; b %= PR; while e > 0 { if e & 1 == 1 { r = r * b % PR; } b = b * b % PR; e >>= 1; } r }
fn rank(rows: &[T], cols: &[String]) -> usize {
    let mut m: Vec<Vec<i64>> = rows.iter().map(|r| cols.iter().map(|c| r.get(c).copied().unwrap_or(0).rem_euclid(PR)).collect()).collect();
    let mut rk = 0;
    for j in 0..cols.len() {
        let Some(piv) = (rk..m.len()).find(|&i| m[i][j] != 0) else { continue };
        m.swap(rk, piv);
        let inv = powm(m[rk][j], PR - 2);
        for i in 0..m.len() {
            if i != rk && m[i][j] != 0 {
                let (f, row) = (m[i][j] * inv % PR, m[rk].clone());
                for (u, v) in m[i].iter_mut().zip(row) { *u = (*u - f * v % PR).rem_euclid(PR); }
            }
        }
        rk += 1;
    }
    rk
}
fn gam(p: f64) -> [[[f64; 2]; 2]; 2] { [[[0.0, 0.0], [0.0, -p.sin() * p.cos()]], [[0.0, p.cos() / p.sin()], [p.cos() / p.sin(), 0.0]]] } // the globe's Christoffel symbols
fn nab(a: Fl, b: Fl, p: f64) -> [f64; 2] { let (e, g, ap, bp) = (1e-4, gam(p), a(p), b(p)); // Levi-Civita derivative of b along a; 0 = p, 1 = longitude
    [0, 1].map(|k| ap[0] * (b(p + e)[k] - b(p - e)[k]) / (2.0 * e) + [(0, 0), (0, 1), (1, 0), (1, 1)].iter().fold(0.0, |s, &(i, j)| s + g[k][i][j] * ap[i] * bp[j])) }
fn sass(a: Fl, b: Fl, c: Fl, p: f64) -> [f64; 2] { let (l, r) = (nab(&|q: f64| nab(a, b, q), c, p), nab(a, &|q: f64| nab(b, c, q), p)); [l[0] - r[0], l[1] - r[1]] }
fn main() {
    let (f, g): (P1, P1) = (vec![0, 0, 1], vec![0, 0, 0, 1]); // x^2 d/dx and x^3 d/dx
    let (fg, gf, br) = (pre(&f, &g), pre(&g, &f), com(&f, &g, pre));
    println!("line: f > g = {}, g > f = {}, f > g - g > f = {}", show(&fg), show(&gf), show(&br));
    let fa = |x: f64, t: f64| x / (1.0 - t * x); // flow of x^2 d/dx
    let fb = |x: f64, t: f64| x / (1.0 - 2.0 * t * x * x).sqrt(); // flow of x^3 d/dx
    let gaps: Vec<f64> = [0.002, 0.001].iter().map(|&t: &f64| (fb(fa(1.0, t), t) - fa(fb(1.0, t), t)) / t.powi(2)).collect();
    println!("flows: swap gap / eps^2 at x = 1, eps = 0.002 and 0.001: {:.4}, {:.4}; limit {:.4}", gaps[0], gaps[1], 2.0 * gaps[1] - gaps[0]);
    let (ufg, ugf) = (in_u(&f, &g, 1.0), in_u(&g, &f, 1.0));
    println!("chart u = x^2 at x = 1: f > g = {:.4}, g > f = {:.4}, difference {:.4}; chart x: {}, {}, {}", ufg, ugf, ufg - ugf, val(&fg, 1), val(&gf, 1), val(&br, 1));
    let h: P1 = vec![1, 0, 0, 0, 1];
    println!("line: (f,g,h) = {}, (g,f,h) = {}, Jacobi sum {}", show(&ass(&f, &g, &h, pre)), show(&ass(&g, &f, &h, pre)), show(&jac(&f, &g, &h, pre)));
    let (x, y, z): (V2, V2, V2) = ([p2(&[((0, 1), 1)]), p2(&[((2, 0), 1)])], [p2(&[((1, 1), 1)]), p2(&[((0, 0), 1)])], [p2(&[((3, 0), 1)]), p2(&[((1, 2), 1)])]);
    let vj = vadd(&vadd(&vcom(&vcom(&x, &y), &z), &vcom(&vcom(&y, &z), &x), 1), &vcom(&vcom(&z, &x), &y), 1);
    let va = vass(&x, &y, &z); let vd = vadd(&va, &vass(&y, &x, &z), -1);
    println!("plane: (X,Y,Z) = ({}, {}); (X,Y,Z) - (Y,X,Z) = ({}, {}); Jacobi sum ({}, {})", pshow(&va[0]), pshow(&va[1]), pshow(&vd[0]), pshow(&vd[1]), pshow(&vj[0]), pshow(&vj[1]));
    let one: P1 = vec![1];
    let sig = |a: &P1, b: &P1, c: &P1| add(&ass(a, b, c, two), &ass(b, a, c, two), -1);
    let signed = add(&add(&sig(&one, &f, &g), &sig(&f, &g, &one), 1), &sig(&g, &one, &f), 1);
    let j2 = jac(&one, &f, &g, two);
    println!("product f g'': Jacobi sum for 1, x^2, x^3 = {}; signed associators = {}", show(&j2), show(&signed));
    let (dp, dt, lon) = (|_: f64| [1.0, 0.0], |_: f64| [0.0, 1.0], (90.0 - 51.5074) * std::f64::consts::PI / 180.0); // d/dphi, d/dtheta; London
    let sd = { let (u, v) = (sass(&dp, &dt, &dt, lon), sass(&dt, &dp, &dt, lon)); [u[0] - v[0], u[1] - v[1]] };
    println!("globe at London, phi = {:.6}: X = d/dphi, Y = Z = d/dtheta, (X,Y,Z) - (Y,X,Z) = ({:.6}, {:.6}); -Rm(X,Y)Z = (-sin^2 phi, 0) = ({:.6}, 0.000000)", lon, sd[0], sd[1], -lon.sin().powi(2));
    let (dot, ch2) = (one_tree("[]"), one_tree("[[]]"));
    println!("trees: o > o = {}; o > [o] = {}; [o] > o = {}", tshow(&gr(&dot, &dot, graft)), tshow(&gr(&dot, &ch2, graft)), tshow(&gr(&ch2, &dot, graft)));
    println!("trees: associator (o,o,o) = {}; [o, [o]] = {}", tshow(&tass(&dot, &dot, &dot, graft)), tshow(&lin(&gr(&dot, &ch2, graft), &gr(&ch2, &dot, graft), -1)));
    let mut trees: Vec<Vec<String>> = vec![vec![], vec!["[]".to_string()]];
    for n in 2..7 { let s: BTreeSet<String> = trees[n - 1].iter().flat_map(|t| graft("[]", t)).collect(); trees.push(s.into_iter().collect()); }
    let small: Vec<T> = (1..4).flat_map(|n| trees[n].iter().map(|t| one_tree(t))).collect();
    let (mut bad, mut rbad) = (0, 0);
    for a in &small { for b in &small { for c in &small {
        if tass(a, b, c, graft) != tass(b, a, c, graft) { bad += 1; }
        if tass(a, b, c, rgraft) != tass(b, a, c, rgraft) { rbad += 1; }
    } } }
    println!("left pre-Lie identity on {} triples of trees up to 3 vertices: {} failures; grafting the other way: {} failures", small.len().pow(3), bad, rbad);
    let fl: Vec<String> = (1..4).flat_map(|n| trees[n].iter().map(|t| format!("{} -> {}", nm(t), show(&ftree(t, &f))))).collect();
    println!("F(tree), f = x^2: {}", fl.join("; "));
    let mut mor = 0;
    for fx in [f.clone(), vec![1, 1, 0, 1]] { for a in 1..4 { for b in 1..4 { for s in &trees[a] { for t in &trees[b] {
        let sum = graft(s, t).iter().fold(vec![0], |acc, r| add(&acc, &ftree(r, &fx), 1));
        if add(&pre(&ftree(s, &fx), &ftree(t, &fx)), &vec![0], 1) != sum { mor += 1; }
    } } } } }
    println!("F(o) > F([o]) = {}, F([o]) > F(o) = {}; F(s > t) = F(s) > F(t) for f = x^2 and f = 1 + x + x^3, all trees up to 3 vertices: {} failures",
        show(&pre(&ftree("[]", &f), &ftree("[[]]", &f))), show(&pre(&ftree("[[]]", &f), &ftree("[]", &f))), mor);
    let mut ca: Vec<i64> = vec![0, 1];
    for n in 1..6usize {
        let s: i64 = (1..=n).map(|k| (1..=k).filter(|d| k % d == 0).map(|d| d as i64 * ca[d]).sum::<i64>() * ca[n - k + 1]).sum();
        ca.push(s / n as i64);
    }
    let mut mono: Vec<Vec<T>> = vec![vec![], vec![dot.clone()]];
    let mut ranks = vec![1usize];
    for n in 2..7 {
        let mut row = vec![];
        for k in 1..n { for a in &mono[k] { for b in &mono[n - k] { row.push(gr(a, b, graft)); } } }
        ranks.push(rank(&row, &trees[n]));
        mono.push(row);
    }
    let cnt: Vec<usize> = (1..7).map(|n| trees[n].len()).collect();
    println!("trees with 1..6 vertices: enumerated {:?}; Cayley recurrence {:?}; rank of products of o {:?}", cnt, &ca[1..], ranks);
    let cum: Vec<usize> = (1..7).map(|k| cnt[..k].iter().sum()).collect();
    println!("products of o, one bracketing each: {:?}; Runge-Kutta conditions to order 1..6: {:?}", (1..7).map(|n| mono[n].len()).collect::<Vec<_>>(), cum);
    assert!(fg == vec![0, 0, 0, 0, 3] && gf == vec![0, 0, 0, 0, 2] && (gaps[1] - val(&br, 1) as f64).abs() < 0.05);
    assert!(((2.0 * gaps[1] - gaps[0]) - val(&br, 1) as f64).abs() < 1e-3 && ((ufg - ugf) - val(&br, 1) as f64).abs() < 1e-6);
    assert!((ufg - 4.0).abs() < 1e-6 && ass(&f, &g, &h, pre) == ass(&g, &f, &h, pre) && jac(&f, &g, &h, pre) == vec![0]);
    assert!(vj.iter().chain(vd.iter()).all(|c| c.is_empty()) && va[0] == p2(&[((2, 2), -6)]) && signed == j2 && j2 != vec![0]);
    assert!(bad == 0 && rbad > 0 && mor == 0 && cnt.iter().map(|&c| c as i64).collect::<Vec<_>>() == ca[1..].to_vec());
    assert!(ranks == cnt && cnt == vec![1, 1, 2, 4, 9, 20]);
    assert!((sd[0] + lon.sin().powi(2)).abs() < 1e-6 && sd[1].abs() < 1e-9); // curved: the swap is -Rm, not 0
    println!("ALL CHECKS PASS");
}

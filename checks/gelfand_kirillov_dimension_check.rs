// Gelfand-Kirillov dimension -- the check behind the card.  std only, no crates.
// An algebra is given by monomial keys and a rule that multiplies two keys.  V^n is built
// as V^(n-1) times V, and dim V^n is a rank by exact elimination over the field k = F_P.
// Roads: the built span against closed-form counts, a second generating space W, and a
// count of every monomial algebra on two letters with relations of length 2 or 3.
use std::collections::BTreeMap;
type K = (u64, u64);
type Vector = BTreeMap<K, u64>;
type Basis = BTreeMap<K, Vector>;
type Rule = fn(K, K) -> Option<K>;
const P: u64 = 1_000_003;

fn pw(mut b: u64, mut e: u64) -> u64 {
    let mut r = 1;
    while e > 0 {
        if e & 1 == 1 { r = r * b % P; }
        (b, e) = (b * b % P, e >> 1);
    }
    r
}

fn insert(basis: &mut Basis, v: &Vector) -> bool {
    let mut vec: Vector = v.iter().filter(|(_, c)| **c % P != 0).map(|(k, c)| (*k, *c % P)).collect();
    while let Some((&k, &c)) = vec.iter().next() {
        match basis.get(&k) {
            None => {
                let inv = pw(c, P - 2);
                basis.insert(k, vec.iter().map(|(kk, x)| (*kk, x * inv % P)).collect());
                return true;
            }
            Some(b) => {
                for (kk, x) in b {
                    let e = vec.entry(*kk).or_insert(0);
                    *e = (*e + P - c * x % P) % P;
                    if *e == 0 { vec.remove(kk); }
                }
            }
        }
    }
    false
}

fn mul(a: &Vector, b: &Vector, rule: Rule) -> Vector {
    let mut out = Vector::new();
    for (ka, ca) in a {
        for (kb, cb) in b {
            if let Some(k) = rule(*ka, *kb) {
                let e = out.entry(k).or_insert(0);
                *e = (*e + ca * cb) % P;
            }
        }
    }
    out
}

fn spans(one: &Vector, gens: &[Vector], rule: Rule, n_max: usize, keep_one: bool) -> Vec<Basis> {
    let mut basis = Basis::new();
    insert(&mut basis, one);
    let mut out = vec![basis.clone()];
    for _ in 1..=n_max {
        let mut new = if keep_one { basis.clone() } else { Basis::new() };
        for v in basis.values() {
            for g in gens { insert(&mut new, &mul(v, g, rule)); }
        }
        basis = new;
        out.push(basis.clone());
    }
    out
}

fn comm(a: K, b: K) -> Option<K> { Some((a.0 + b.0, a.1 + b.1)) }
fn free(a: K, b: K) -> Option<K> { Some((a.0 + b.0, (a.1 << b.0) | b.1)) }
fn mat(a: K, b: K) -> Option<K> {
    let (i, j, k, l) = (a.0 / 2, a.0 % 2, b.0 / 2, b.0 % 2);
    if j == k { Some((2 * i + l, a.1 + b.1)) } else { None }
}
fn v(items: &[(K, u64)]) -> Vector { items.iter().cloned().collect() }
fn lg(d: f64, n: f64) -> f64 { d.ln() / n.ln() }
fn c0(n: u64) -> u64 { (n + 1) * (n + 2) / 2 }
fn c2(n: u64) -> u64 { 4 * n + 1 }
fn c5(n: u64) -> u64 { 2u64.pow(n as u32 + 1) - 1 }
fn closed(i: usize, n: u64) -> u64 {
    match i {
        0 => c0(n), 1 => (n + 1) * (n + 1), 2 => c2(n), 3 => 3 * n + 1,
        4 => if n > 0 { 4 } else { 1 }, 5 => c5(n), _ => (n + 1) * (3 * n + 2) / 2,
    }
}
fn count(forb: &[&str], m: usize) -> usize {
    let mut cur = vec![String::new()];
    for _ in 0..m {
        let mut nxt = Vec::new();
        for w in &cur {
            for a in ["x", "y"] { let s = format!("{}{}", w, a);
                if !forb.iter().any(|f| s.ends_with(f)) { nxt.push(s); } }
        }
        cur = nxt;
    }
    cur.len()
}

fn main() {
    let n = 10usize;
    let (i1, x, y) = (v(&[((0, 0), 1)]), v(&[((1, 0), 1)]), v(&[((0, 1), 1)]));
    let e: Vec<Vector> = (0..4).map(|m| v(&[((m, 0), 1)])).collect();
    let (one, xi) = (v(&[((0, 0), 1), ((3, 0), 1)]), v(&[((0, 1), 1), ((3, 1), 1)]));
    let gm: Vec<Vector> = e.iter().cloned().chain([xi.clone()]).collect();
    let runs: Vec<(&str, Vec<Basis>)> = vec![
        ("k[x,y]", spans(&i1, &[x.clone(), y.clone()], comm, 2 * n, true)),
        ("W", spans(&i1, &[x.clone(), y.clone(), v(&[((1, 1), 1)])], comm, n, true)),
        ("M2(k[x])", spans(&one, &gm, mat, n, true)),
        ("T[x]", spans(&one, &[e[0].clone(), e[1].clone(), e[3].clone(), xi.clone()], mat, n, true)),
        ("M2(k)", spans(&one, &e, mat, n, true)),
        ("k<x,y>", spans(&i1, &[v(&[((1, 0), 1)]), v(&[((1, 1), 1)])], free, n, true)),
        ("cubic cone", spans(&i1, &[v(&[((3, 0), 1)]), v(&[((2, 1), 1)]), v(&[((1, 2), 1)]), v(&[((0, 3), 1)])], comm, n, true)),
    ];
    println!("dim V^n, the span of words of length at most n");
    println!("n,{}", runs.iter().map(|r| r.0).collect::<Vec<_>>().join(","));
    for m in 0..=n {
        let row: Vec<usize> = runs.iter().map(|r| r.1[m].len()).collect();
        println!("{},{}", m, row.iter().map(|d| d.to_string()).collect::<Vec<_>>().join(","));
        for (i, d) in row.iter().enumerate() { assert_eq!(*d as u64, closed(i, m as u64)); } }
    let (vv, ww) = (&runs[0].1, &runs[1].1);
    assert!(!ww[n].values().any(|w| insert(&mut vv[2 * n].clone(), w)));
    assert!(!vv[n].values().any(|x| insert(&mut ww[n].clone(), x)));
    println!("sandwich: V^10 in W^10 in V^20, {} <= {} <= {}", vv[n].len(), ww[n].len(), vv[2 * n].len());

    println!("log d / log n at n = 10: k[x,y] {:.4}, M2(k[x]) {:.4}, k<x,y> {:.4}",
             lg(66.0, 10.0), lg(41.0, 10.0), lg(2047.0, 10.0));
    let s: Vec<String> = [10u64, 1000, 1_000_000].iter().map(|&m| format!("n={} {:.4}", m, lg(c0(m) as f64, m as f64))).collect();
    println!("k[x,y] log d / log n: {}", s.join(", "));
    let s: Vec<String> = [10u64, 20, 40].iter().map(|&m| format!("n={} {:.4}", m, lg(c5(m) as f64, m as f64))).collect();
    println!("k<x,y> log d / log n: {}", s.join(", "));
    println!("chart: n, k[x,y] log d/log n, k[x,y] doubling slope, M2(k[x]) log d/log n");
    for ex in 1..=10u32 {
        let m = 2u64.pow(ex);
        let slope = (c0(2 * m) as f64 / c0(m) as f64).ln() / 2f64.ln();
        println!("chart,{},{:.4},{:.4},{:.4}", m, lg(c0(m) as f64, m as f64), slope, lg(c2(m) as f64, m as f64));
    }
    assert!(((c0(2048) as f64 / c0(1024) as f64).ln() / 2f64.ln() - 2.0).abs() < 0.003);
    let l = |m: u64| lg(c5(m) as f64, m as f64);
    assert!(l(40) > l(20) && l(20) > l(10) && l(10) > 3.0);

    // Bergman's gap, seen in monomial algebras: forbid any set of words of length 2 or 3.
    let ll = 14usize;
    let mut words: Vec<String> = Vec::new();
    for m in [2u32, 3] { for code in 0..(1u32 << m) {
        words.push((0..m).map(|i| if code >> (m - 1 - i) & 1 == 1 { 'y' } else { 'x' }).collect()); } }
    let mut tally = [0usize; 3];
    for mask in 0u32..(1 << words.len()) {
        let forb: Vec<&str> = words.iter().enumerate().filter(|(i, _)| mask >> i & 1 == 1).map(|(_, w)| w.as_str()).collect();
        let k = count(&forb, ll);
        tally[if k <= 6 { 0 } else if k >= ll + 1 { 2 } else { 1 }] += 1;
    }
    println!("monomial algebras: {}; words of length {}: at most 6 in {}, 7 to {} in {}, at least {} in {}",
             tally.iter().sum::<usize>(), ll, tally[0], ll, tally[1], ll + 1, tally[2]);
    println!("examples at length {}: no relation {}, yx = 0 {}, xy = yx = 0 {}",
             ll, count(&[], ll), count(&["yx"], ll), count(&["xy", "yx"], ll));
    assert!(tally[1] == 0 && count(&[], ll) == 1 << ll && count(&["yx"], ll) == ll + 1);

    let exact = spans(&i1, &[x.clone(), y.clone()], comm, n, false)[n].len();
    let words10: usize = (0..=n).map(|i| 1usize << i).sum();
    println!("mistake, count words not their span: {} instead of {}", words10, vv[n].len());
    println!("mistake, one n for the limit: {:.4} instead of 2", lg(66.0, 10.0));
    println!("mistake, words of length exactly 10: {}, log/log {:.4}", exact, lg(exact as f64, 10.0));
    assert!(words10 == runs[5].1[n].len() && exact == n + 1);
    println!("ALL CHECKS PASS");
}

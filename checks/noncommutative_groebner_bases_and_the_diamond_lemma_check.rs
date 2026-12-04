// Noncommutative Groebner bases and the diamond lemma -- the same check as the
// Python, in Rust.  No crates.  A word is a string of letters; a polynomial is
// a map {word: integer coefficient}.  A rule replaces a leading word by a
// combination of smaller words.  Nothing used knows any rewriting.
use std::collections::{BTreeMap, BTreeSet};
type P = BTreeMap<String, i64>; type Rule = (String, P);
type V = BTreeMap<Vec<i64>, i64>; type Amb = (String, usize, usize, usize, usize);

fn key(w: &str, alph: &str) -> (usize, Vec<usize>) { (w.len(), w.chars().map(|c| alph.find(c).unwrap()).collect()) }
fn pl(t: &[(&str, i64)]) -> P { t.iter().map(|(w, c)| (w.to_string(), *c)).collect() }
fn rl(l: &str, t: &[(&str, i64)]) -> Rule { (l.to_string(), pl(t)) }
fn yn(b: bool) -> &'static str { if b { "yes" } else { "no" } }
fn sorted(p: &P, alph: &str, desc: bool) -> Vec<String> {
    let mut ws: Vec<String> = p.keys().cloned().collect(); ws.sort_by_key(|w| key(w, alph)); if desc { ws.reverse(); } ws }
fn show(p: &P, alph: &str) -> String {
    let mut out = String::new();
    for w in sorted(p, alph, true) {
        let (c, b, mut runs, mut i) = (p[&w], w.as_bytes(), String::new(), 0);
        while i < b.len() { let j = (i..b.len()).find(|&j| b[j] != b[i]).unwrap_or(b.len());
            runs += &format!("{}{}", b[i] as char, if j - i > 1 { format!("^{}", j - i) } else { String::new() }); i = j; }
        let mag = if c.abs() == 1 && !runs.is_empty() { String::new() } else { c.abs().to_string() };
        out += &format!("{}{}{}", if c < 0 { " - " } else { " + " }, mag, runs);
    }
    if out.is_empty() { "0".into() } else if &out[1..2] == "+" { out[3..].to_string() } else { format!("-{}", &out[3..]) }
}
fn apply(p: &P, w: &str, i: usize, rule: &Rule) -> P {      // rewrite one copy of rule's word at i
    let (mut q, c) = (p.clone(), p[w]); q.remove(w);
    for (v, a) in &rule.1 { *q.entry(format!("{}{}{}", &w[..i], v, &w[i + rule.0.len()..])).or_insert(0) += c * a; }
    q.retain(|_, a| *a != 0); q
}
fn step(p: &P, rules: &[Rule], alph: &str, right: bool) -> Option<P> {  // one rewrite, or None
    for w in sorted(p, alph, !right) {
        let hits: Vec<(usize, usize)> = (0..w.len()).flat_map(|i| (0..rules.len()).map(move |r| (i, r)))
            .filter(|&(i, r)| w[i..].starts_with(&rules[r].0)).collect();
        if let Some(&(i, r)) = if right { hits.iter().max() } else { hits.iter().min() } { return Some(apply(p, &w, i, &rules[r])); }
    } None }
fn nf(mut p: P, rules: &[Rule], alph: &str, right: bool, mut trace: Option<&mut Vec<String>>) -> P {
    while let Some(q) = step(&p, rules, alph, right) { p = q; if let Some(t) = trace.as_mut() { t.push(show(&p, alph)); } } p }
fn ambiguities(rules: &[Rule]) -> Vec<Amb> {                // overlaps on either end, and inclusions
    let mut out = vec![];
    for (a, (l1, _)) in rules.iter().enumerate() { for (b, (l2, _)) in rules.iter().enumerate() {
        for k in (1..l1.len().min(l2.len())).filter(|&k| l1[l1.len() - k..] == l2[..k]) { out.push((format!("{}{}", l1, &l2[k..]), 0, a, l1.len() - k, b)); }
        if a != b && l1.contains(l2.as_str()) { out.push((l1.clone(), 0, a, l1.find(l2.as_str()).unwrap(), b)); }
    } }
    out
}
fn resolve(rules: &[Rule], alph: &str, amb: &Amb) -> Vec<(P, String)> {
    let w = &amb.0;
    [(amb.1, amb.2), (amb.3, amb.4)].iter().map(|&(pos, r)| {
        let q = apply(&pl(&[(w, 1)]), w, pos, &rules[r]);
        let mut t = vec![w.clone(), show(&q, alph)];
        (nf(q, rules, alph, false, Some(&mut t)), t.join(" -> "))
    }).collect()
}
fn words(alph: &str, n: usize) -> Vec<String> {
    if n == 0 { vec![String::new()] } else { words(alph, n - 1).iter().flat_map(|w| alph.chars().map(move |c| format!("{}{}", w, c))).collect() } }
fn irreducible(rules: &[Rule], alph: &str, n: usize) -> Vec<String> {
    words(alph, n).into_iter().filter(|w| !rules.iter().any(|(l, _)| w.contains(l.as_str()))).collect() }
fn clashes(rules: &[Rule], alph: &str) -> Vec<String> {     // independent: every word in which two leading-word copies share a letter and cover it
    let occ = |w: &str| -> Vec<(usize, usize)> { rules.iter().flat_map(|(l, _)| (0..w.len()).filter(move |&i| w[i..].starts_with(l.as_str())).map(move |i| (i, i + l.len()))).collect() };
    (0..2 * rules.iter().map(|(l, _)| l.len()).max().unwrap()).flat_map(|d| words(alph, d)).filter(|w| { let o = occ(w);
        o.iter().any(|a| o.iter().any(|s| a != s && a.0.max(s.0) < a.1.min(s.1) && (a.0.min(s.0), a.1.max(s.1)) == (0, w.len()))) }).collect()
}
fn act(ops: &dyn Fn(char, &[i64]) -> Vec<(Vec<i64>, i64)>, p: &P, f: &V) -> V {
    let mut out = V::new();
    for (w, c) in p {
        let mut g: V = f.iter().map(|(k, a)| (k.clone(), c * a)).collect();
        for ch in w.chars().rev() {
            let mut h = V::new(); for (k, a) in &g { for (k2, b) in ops(ch, k) { *h.entry(k2).or_insert(0) += a * b; } } g = h;
        }
        for (k, a) in g { *out.entry(k).or_insert(0) += a; }
    }
    out.retain(|_, a| *a != 0); out
}
fn poly(f: &V, v: &str) -> String { show(&f.iter().map(|(k, a)| (v.repeat(k[0] as usize), *a)).collect(), v) }
fn rank(mut rows: Vec<V>) -> usize {                         // exact integer elimination
    rows.retain(|x| !x.is_empty()); let mut r = 0;
    while let Some(piv) = rows.pop() {
        let k = piv.keys().next().unwrap().clone(); r += 1;
        rows = rows.into_iter().map(|row| if let Some(&rk) = row.get(&k) {
            let ms: BTreeSet<Vec<i64>> = row.keys().chain(piv.keys()).cloned().collect();
            ms.into_iter().map(|m| { let a = row.get(&m).unwrap_or(&0) * piv[&k] - piv.get(&m).unwrap_or(&0) * rk; (m, a) })
                .filter(|(_, a)| *a != 0).collect()
        } else { row }).filter(|row: &V| !row.is_empty()).collect();
    }
    r
}
fn system(name: &str, alph: &str, rules: &[Rule], n: usize) -> (Vec<Amb>, bool, Vec<usize>) {
    let amb = ambiguities(rules);
    let ok = amb.iter().all(|x| { let e = resolve(rules, alph, x); e[0].0 == e[1].0 });
    let counts: Vec<usize> = (0..=n).map(|d| irreducible(rules, alph, d).len()).collect();
    let rs: Vec<String> = rules.iter().map(|(l, f)| format!("{} -> {}", l, show(f, alph))).collect();
    let an: Vec<String> = amb.iter().map(|x| x.0.clone()).collect();
    println!("{}: rules {}; ambiguities {}; all resolve: {}", name, rs.join(", "), if an.is_empty() { "none".into() } else { an.join(", ") }, yn(ok));
    println!("  irreducible words by degree 0..{}: {}", n, counts.iter().map(|c| c.to_string()).collect::<Vec<_>>().join(", "));
    let (mut s1, mut s2) = (an, clashes(rules, alph)); s1.sort(); s2.sort(); assert!(s1 == s2); // the ambiguity search against brute force
    (amb, ok, counts)
}
fn main() {
    let h = vec![rl("yx", &[("xy", 1), ("z", 1)]), rl("zx", &[("xz", 1)]), rl("zy", &[("yz", 1)])];
    let (amb, _, _) = system("Heisenberg, x < y < z", "xyz", &h, 3);
    let e = resolve(&h, "xyz", &amb[0]); let (l, r) = (e[0].0.clone(), e[1].0.clone());
    println!("  (zy)x: {}\n  z(yx): {}", e[0].1, e[1].1);
    let normal: Vec<String> = (0..4).flat_map(|d| irreducible(&h, "xyz", d)).collect();
    let srt = |w: &String| { let mut c: Vec<char> = w.chars().collect(); c.sort(); c.into_iter().collect::<String>() == *w };
    println!("  every irreducible word has the form x^i y^j z^l: {}", yn(normal.iter().all(srt)));
    let agree = (0..5).flat_map(|d| words("xyz", d)).all(|w| nf(pl(&[(&w, 1)]), &h, "xyz", false, None) == nf(pl(&[(&w, 1)]), &h, "xyz", true, None));
    println!("  leftmost and rightmost rewriting agree on all {} words of length <= 4: {}", (0..5).map(|d| 3i64.pow(d)).sum::<i64>(), yn(agree));
    let ops_h = |ch: char, k: &[i64]| -> Vec<(Vec<i64>, i64)> { match ch {
        'x' => vec![(vec![k[0] + 1, k[1]], 1)], 'z' => vec![(vec![k[0], k[1] + 1], 1)],
        _ => if k[0] != 0 { vec![(vec![k[0] - 1, k[1] + 1], k[0])] } else { vec![] } } };
    let f31: V = [(vec![3, 1], 1)].into_iter().collect();
    let (s1, s2) = (act(&ops_h, &pl(&[("zyx", 1)]), &f31), act(&ops_h, &l, &f31));
    let sh = |f: &V| show(&f.iter().map(|(k, a)| ("s".repeat(k[0] as usize) + &"t".repeat(k[1] as usize), *a)).collect(), "ts");
    println!("  as operators on Q[s, t] (x = times s, y = t d/ds, z = times t), on s^3t: zyx gives {}, {} gives {}", sh(&s1), show(&l, "xyz"), sh(&s2));
    let rows_h: Vec<V> = normal.iter().map(|w| { let mut row = V::new(); for m in 0..4 {
        for (k, a) in act(&ops_h, &pl(&[(w, 1)]), &[(vec![m, 0], 1)].into_iter().collect()) { row.insert(vec![m, k[0], k[1]], a); } } row }).collect();
    let rh = rank(rows_h); println!("  rank of the {} irreducible words as operators: {}", normal.len(), rh);
    let wr = vec![rl("dx", &[("xd", 1), ("", 1)])];
    system("Weyl, x < d", "xd", &wr, 3);
    let mut t = vec!["dxxx".to_string()]; let dx3 = nf(pl(&[("dxxx", 1)]), &wr, "xd", false, Some(&mut t));
    let ops_w = |ch: char, k: &[i64]| -> Vec<(Vec<i64>, i64)> { if ch == 'x' { vec![(vec![k[0] + 1], 1)] } else if k[0] != 0 { vec![(vec![k[0] - 1], k[0])] } else { vec![] } };
    let p: V = [(vec![0], 1), (vec![1], 2), (vec![2], 5)].into_iter().collect();
    let (w1, w2) = (act(&ops_w, &pl(&[("dxxx", 1)]), &p), act(&ops_w, &dx3, &p));
    println!("  {}; on p = 1 + 2t + 5t^2 both sides give {} and {}", t.join(" -> "), poly(&w1, "t"), poly(&w2, "t"));
    let nw: Vec<String> = (0..4).flat_map(|d| irreducible(&wr, "xd", d)).collect();
    let rw = rank(nw.iter().map(|w| { let mut row = V::new(); for m in 0..4 {
        for (k, a) in act(&ops_w, &pl(&[(w, 1)]), &[(vec![m], 1)].into_iter().collect()) { row.insert(vec![m, k[0]], a); } } row }).collect());
    println!("  rank of the {} irreducible words x^i d^j as operators on Q[t]: {}", nw.len(), rw);
    let qr = vec![rl("yx", &[("xy", 2)])];
    system("quantum plane, q = 2", "xy", &qr, 3);
    let q = nf(pl(&[("yyxxx", 1)]), &qr, "xy", false, None);
    let ops_q = |ch: char, k: &[i64]| -> Vec<(Vec<i64>, i64)> { if ch == 'x' { vec![(vec![k[0] + 1], 1)] } else { vec![(vec![k[0]], 1 << k[0])] } };
    let one_t: V = [(vec![0], 1), (vec![1], 1)].into_iter().collect();
    let (q1, q2) = (act(&ops_q, &pl(&[("yyxxx", 1)]), &one_t), act(&ops_q, &q, &one_t));
    println!("  y^2x^3 -> {}; on 1 + t both give {} and {}", show(&q, "xy"), poly(&q1, "t"), poly(&q2, "t"));
    let (_, _, ce) = system("x^2 = y^2 = 0", "xy", &[rl("xx", &[]), rl("yy", &[])], 4);
    let s = vec![rl("aa", &[("", 1)]), rl("bb", &[("", 1)]), rl("bab", &[("aba", 1)])];
    let (ambs, oks, _) = system("S_3, a < b", "ab", &s, 4); let perm = |c: char| if c == 'a' { [1usize, 0, 2] } else { [0, 2, 1] };
    let mul = |w: &String| { let mut g = [0usize, 1, 2]; for c in w.chars() { let pc = perm(c); g = [pc[g[0]], pc[g[1]], pc[g[2]]]; } g };
    let mut group: BTreeSet<[usize; 3]> = [[0, 1, 2]].into_iter().collect();
    loop { // closure: multiply until nothing new
        let new: BTreeSet<[usize; 3]> = group.iter().flat_map(|g| ['a', 'b'].map(|c| { let h = perm(c); [h[g[0]], h[g[1]], h[g[2]]] })).chain(group.iter().cloned()).collect();
        if new.len() == group.len() { break; } group = new; }
    let ns: Vec<String> = (0..5).flat_map(|d| irreducible(&s, "ab", d)).collect();
    let perms: BTreeSet<[usize; 3]> = ns.iter().map(mul).collect();
    let nshow: Vec<String> = ns.iter().map(|w| show(&pl(&[(w, 1)]), "ab")).collect();
    println!("  irreducible words {}; distinct permutations {}; group generated by (12), (23): {}", nshow.join(", "), perms.len(), group.len());
    let c = vec![rl("yx", &[("xy", 1)]), rl("yxx", &[("xxy", 1)])];  // a second, redundant rule whose leading word contains yx
    let (ambc, okc, cc) = system("inclusion, x < y", "xy", &c, 3);
    println!("  {}", resolve(&c, "xy", &ambc[0]).iter().map(|e| e.1.clone()).collect::<Vec<_>>().join("; "));
    let b = vec![rl("yx", &[("xy", 1), ("z", 1)]), rl("zy", &[("yz", 1)])];
    let (_, okb, _) = system("mistake 1, zx -> xz dropped", "xyz", &b, 3);
    let eb = resolve(&b, "xyz", &ambiguities(&b)[0]);
    let bad = (0..4).flat_map(|d| words("xyz", d)).filter(|w| nf(pl(&[(w, 1)]), &b, "xyz", false, None) != nf(pl(&[(w, 1)]), &b, "xyz", true, None)).count();
    println!("  zyx ends at {} one way and {} the other; words of length <= 3 where the strategies disagree: {}", show(&eb[0].0, "xyz"), show(&eb[1].0, "xyz"), bad);
    let (lr, mut w) = (vec![rl("x", &[("yx", 1)])], pl(&[("x", 1)]));  // x > yx if words compare letter by letter
    for _ in 0..10 { w = step(&w, &lr, "yx", false).unwrap(); }
    println!("mistake 2, dictionary order alone (x > yx), rule x -> yx: after 10 steps {}, still reducible: {}", show(&w, "yx"), yn(step(&w, &lr, "yx", false).is_some()));
    let nc: Vec<String> = (0..5).flat_map(|d| irreducible(&[rl("xx", &[]), rl("yy", &[]), rl("yx", &[("xy", 1)])], "xy", d)).collect();  // commuting
    println!("mistake 3, x^2 = y^2 = 0 with x, y commuting: basis {} = {} elements; as words up to degree 4: {}", nc.iter().map(|w| show(&pl(&[(w, 1)]), "xy")).collect::<Vec<_>>().join(", "), nc.len(), ce.iter().sum::<usize>());
    assert!(l == pl(&[("xyz", 1), ("zz", 1)]) && r == l && s1 == s2 && q1 == q2);   // rewriting against operators
    assert!(rh == normal.len() && rh == (0..4).map(|d| (d + 1) * (d + 2) / 2).sum::<usize>() && agree);
    assert!(dx3 == pl(&[("xxxd", 1), ("xx", 3)]) && w1 == w2 && rw == nw.len() && rw == 10);
    assert!(ns.len() == perms.len() && perms.len() == group.len() && group.len() == 6 && oks && ambs.iter().map(|x| x.0.as_str()).collect::<Vec<_>>() == ["aaa", "bbb", "bbab", "babb", "babab"]);
    assert!(okc && ambc == vec![("yxx".to_string(), 0, 1, 0, 0)] && cc == vec![1, 2, 3, 4]); // one inclusion, and it resolves
    assert!(eb[0].0 != eb[1].0 && !okb && bad > 0 && w == pl(&[("yyyyyyyyyyx", 1)]) && nc.len() == 4 && ce.iter().sum::<usize>() == 9);
    println!("ALL CHECKS PASS");
}

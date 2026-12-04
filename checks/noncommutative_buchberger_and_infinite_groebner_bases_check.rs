// Completing a noncommutative Groebner basis -- the same check as the Python,
// in Rust.  No crates.  A word is a String; a rule (l, r) rewrites l to r.
// Words are compared by length, then in dictionary order with the letter
// order given (a < b, or a < b < c).  Nothing imported knows a basis.
use std::collections::{BTreeSet, HashMap};
type Rule = (String, String);

fn key(w: &str, abc: &str) -> (usize, Vec<usize>) { (w.len(), w.chars().map(|ch| abc.find(ch).unwrap()).collect()) }
fn yn(claim: bool) -> &'static str { if claim { "yes" } else { "no" } }

fn reduce(w: &str, rules: &[Rule]) -> String {      // rewrite the leftmost match until none is left
    let mut w = w.to_string();
    'outer: loop {
        for (l, r) in rules {
            if let Some(i) = w.find(l.as_str()) { w = format!("{}{}{}", &w[..i], r, &w[i + l.len()..]); continue 'outer }
        }
        return w;
    }
}

fn overlaps(rules: &[Rule], cap: usize) -> Vec<(String, String, String)> {  // every ambiguity
    let mut out = Vec::new();
    for (l1, r1) in rules {
        for (l2, r2) in rules {
            for k in 1..l1.len().min(l2.len()) {
                if l1[l1.len() - k..] == l2[..k] && l1.len() + l2.len() - k <= cap {
                    out.push((format!("{}{}", l1, &l2[k..]), format!("{}{}", r1, &l2[k..]),
                              format!("{}{}", &l1[..l1.len() - k], r2)));
                }
            }
            if let (true, Some(i)) = (l1 != l2, l1.find(l2.as_str())) {
                out.push((l1.clone(), r1.clone(), format!("{}{}{}", &l1[..i], r2, &l1[i + l2.len()..])));
            }
        }
    }
    out
}

fn complete(eqs: &[(&str, &str)], abc: &str, cap: usize) -> Vec<Rule> {  // Buchberger-Mora completion
    let mut rules: Vec<Rule> = Vec::new();
    let mut todo: Vec<Rule> = eqs.iter().map(|(u, v)| (u.to_string(), v.to_string())).collect();
    while !todo.is_empty() {
        let mut i = 0;
        while i < todo.len() {
            let (u, v) = (reduce(&todo[i].0, &rules), reduce(&todo[i].1, &rules));
            i += 1;
            if u == v { continue }
            let (l, r) = if key(&u, abc) > key(&v, abc) { (u, v) } else { (v, u) };
            if l.len() > cap { continue }
            todo.extend(rules.iter().filter(|p| p.0.contains(l.as_str())).cloned());  // a swallowed rule goes back in
            rules.retain(|p| !p.0.contains(l.as_str()));
            rules.push((l, r));
            let snap = rules.clone();
            rules = snap.iter().map(|(a, b)| {
                let others: Vec<Rule> = snap.iter().filter(|p| &p.0 != a).cloned().collect();
                (a.clone(), reduce(b, &others))
            }).collect();
        }
        todo = overlaps(&rules, cap).into_iter().filter(|(_, x, y)| reduce(x, &rules) != reduce(y, &rules))
            .map(|(_, x, y)| (x, y)).collect();
    }
    rules.sort_by_key(|p| key(&p.0, abc));
    rules
}

fn avoiding(lhs: &[String], letters: &str, n: usize, weight: &dyn Fn(char) -> usize) -> usize {
    let (mut out, mut grow) = (0, vec![String::new()]);
    while let Some(w) = grow.pop() {
        let s: usize = w.chars().map(|ch| weight(ch)).sum();
        if s == n { out += 1 } else if s < n {
            for ch in letters.chars() {
                let x = format!("{}{}", w, ch);
                if !lhs.iter().any(|l| x.ends_with(l.as_str())) { grow.push(x) }
            }
        }
    }
    out
}

fn classes(n: usize) -> HashMap<String, String> {   // road two: brute force, swapping aba <-> bab
    let words: Vec<String> = (0..1usize << n).map(|m| (0..n).map(|i| if m >> (n - 1 - i) & 1 == 1 { 'b' } else { 'a' }).collect()).collect();
    let mut parent: HashMap<String, String> = words.iter().map(|w| (w.clone(), w.clone())).collect();
    fn find(p: &HashMap<String, String>, w: &str) -> String { let mut w = w.to_string(); while p[&w] != w { w = p[&w].clone() } w }
    for w in &words {
        for i in 0..n.saturating_sub(2) {
            let t = &w[i..i + 3];
            if t == "aba" || t == "bab" {
                let sw = if t == "aba" { "bab" } else { "aba" };
                let (x, y) = (find(&parent, w), find(&parent, &format!("{}{}{}", &w[..i], sw, &w[i + 3..])));
                let (lo, hi) = if x < y { (x, y) } else { (y, x) };
                parent.insert(hi, lo);
            }
        }
    }
    words.iter().map(|w| (w.clone(), find(&parent, w))).collect()
}

fn show(rules: &[Rule]) -> String { rules.iter().map(|(l, r)| format!("{} -> {}", l, r)).collect::<Vec<_>>().join(", ") }
fn lhs(rules: &[Rule]) -> Vec<String> { rules.iter().map(|p| p.0.clone()).collect() }

fn main() {
    const L: usize = 12;
    let one = |_: char| 1usize;
    let r_all = complete(&[("bab", "aba")], "ab", L);
    let (mut least, mut normal): (HashMap<String, String>, HashMap<String, bool>) = (HashMap::new(), HashMap::new());
    normal.insert(String::new(), true);
    for n in 1..=L {
        for (w, c) in classes(n) { normal.insert(w.clone(), c == w); least.insert(w, c); }
    }
    let mut obstruct: Vec<Rule> = least.iter().filter(|(w, _)| !normal[*w] && normal[&w[1..]] && normal[&w[..w.len() - 1]])
        .map(|(w, c)| (w.clone(), c.clone())).collect();
    obstruct.sort_by_key(|p| key(&p.0, "ab"));
    let mut family: Vec<Rule> = vec![("bab".into(), "aba".into())];
    for n in 2..L - 2 { family.push((format!("b{}ba", "a".repeat(n)), format!("abaa{}", "b".repeat(n - 1)))) }
    let (w0, x0, y0) = overlaps(&[("bab".into(), "aba".into())], 5).remove(0);   // the one self-overlap of bab
    println!("self-overlap {}: (bab)ab -> {}, ba(bab) -> {}", w0, x0, y0);
    println!("they differ, so add the rule {} -> {}", r_all[1].0, r_all[1].1);
    let (w1, x1, y1) = overlaps(&r_all[..2], 6).into_iter().find(|o| o.0 != w0).unwrap();   // the next overlap: baaba and bab share ba
    println!("next overlap {}: (baaba)b -> {}, baa(bab) -> {}; both normal, so add the rule {} -> {}", w1, x1, y1, r_all[2].0, r_all[2].1);
    println!("completion up to length {}: {} rules", L, r_all.len());
    for (l, r) in &r_all { println!("  {} -> {}", l, r) }
    println!("rules = least words above normal words, found by brute force: {}", yn(r_all == obstruct));
    println!("rules = b a^n b a -> a b a a b^(n-1) for n = 2..{}: {}", L - 3, yn(r_all == family));
    for n in 2..L - 2 {
        let w = format!("b{}ba", "a".repeat(n));
        let cls: BTreeSet<String> = (0..=n).map(|k| least[&format!("{}ba{}", "a".repeat(n - k), "b".repeat(k))].clone()).collect();
        assert!(least[&w] == least[&format!("bba{}", "b".repeat(n))] && cls.len() == 1);
    }
    let counts: Vec<usize> = (0..=L).map(|n| if n == 0 { 1 } else { classes(n).values().collect::<BTreeSet<_>>().len() }).collect();
    let normal_counts: Vec<usize> = (0..=L).map(|n| avoiding(&lhs(&r_all), "ab", n, &one)).collect();
    let mut rec: Vec<i64> = vec![1, 2, 4];
    while rec.len() <= L { let m = rec.len(); rec.push(2 * rec[m - 1] - rec[m - 3]) }
    let rec_ok = rec.iter().zip(&normal_counts).all(|(a, b)| *a == *b as i64);
    println!("normal words by length 0..12: {}", normal_counts.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(" "));
    println!("classes by brute force equal them: {}; d(l) = 2d(l-1) - d(l-3): {}", yn(counts == normal_counts), yn(rec_ok));
    println!("growth ratio d(12)/d(11) = {:.4}; golden ratio {:.4}", normal_counts[12] as f64 / normal_counts[11] as f64, (1.0 + 5f64.sqrt()) / 2.0);
    let comm = (0..=L).filter(|&i| !(i >= 1 && L - i >= 2)).count();   // a^i b^j not divisible by a b^2, the leading term
    println!("length 12: free words {}, braid normal words {}, commuting a, b: {}", 1usize << L, normal_counts[L], comm);
    let c = complete(&[("bab", "aba"), ("ab", "c")], "abc", 14);
    println!("add c = ab, order a < b < c: {} rules, complete: {}", c.len(), show(&c));
    let w2 = |ch: char| if ch == 'c' { 2usize } else { 1 };
    let wc: Vec<usize> = (0..=L).map(|n| avoiding(&lhs(&c), "abc", n, &w2)).collect();
    println!("normal words in a, b, c with c counted twice, lengths 0..12 equal the above: {}", yn(wc == normal_counts));
    let bad = |w: &str| c.iter().any(|(l, _)| w.contains(l.as_str()));
    let verts: Vec<String> = ["a", "b", "c"].iter().flat_map(|x| ["a", "b", "c"].iter().map(move |y| format!("{}{}", x, y))).filter(|w| !bad(w)).collect();
    let edge = |v: &str| -> Vec<String> { "abc".chars().map(|z| format!("{}{}", &v[1..], z))
        .filter(|u| verts.contains(u) && !bad(&format!("{}{}", v, &u[1..]))).collect() };
    let reach = |s: &str| -> BTreeSet<String> {
        let (mut seen, mut st) = (BTreeSet::from([s.to_string()]), vec![s.to_string()]);
        while let Some(x) = st.pop() { for u in edge(&x) { if seen.insert(u.clone()) { st.push(u) } } }
        seen
    };
    let loops: Vec<String> = verts.iter().filter(|v| edge(v).contains(v)).cloned().collect();
    println!("Ufnarovski graph of the finite system: {} vertices, loops at {}; aa and bb reach each other: {}",
             verts.len(), loops.join(" "), yn(reach("aa").contains("bb") && reach("bb").contains("aa")));
    println!("Weyl algebra rule dx -> xd + 1: overlaps of dx with itself {}", overlaps(&[("dx".into(), "xd".into())], 9).len());
    println!("membership: baaba - abaab reduces to {}; ab - ba reduces to {} - {}, not 0",
             if reduce("baaba", &r_all) == reduce("abaab", &r_all) { "0" } else { "nonzero" }, reduce("ab", &r_all), reduce("ba", &r_all));
    println!("mistake 1, stop after bab -> aba: {} normal words at length 12, not {}", avoiding(&["bab".to_string()], "ab", L, &one), normal_counts[L]);
    let r8 = complete(&[("bab", "aba")], "ab", 8);
    println!("mistake 2, stop at length 8 ({} rules): {} at length 12", r8.len(), avoiding(&lhs(&r8), "ab", L, &one));
    println!("mistake 3, let a, b commute: a^2 b - a b^2 is its own basis, {} monomials at length 12", comm);
    let cb = complete(&[("bab", "aba"), ("ab", "c")], "acb", 14);
    println!("mistake 4, add c = ab but order a < c < b: {} rules up to length 14, last {} -> {}", cb.len(), cb[cb.len() - 1].0, cb[cb.len() - 1].1);
    assert!(r_all == obstruct && r_all == family && r_all.len() == 9);   // three roads to the basis
    assert!(counts == normal_counts && rec_ok && wc == normal_counts);   // four roads to the counts
    assert!(c.len() == 4 && overlaps(&c, 99).iter().all(|(_, x, y)| reduce(x, &c) == reduce(y, &c)));
    assert!(reduce("ab", &r_all) != reduce("ba", &r_all) && cb.len() > c.len() && r_all[2] == (y1.clone(), x1.clone()) && reduce(&x1, &r_all[..2]) == x1 && reduce(&y1, &r_all[..2]) == y1);
    println!("ALL CHECKS PASS");
}

// Presheaf categories -- the same check as the Python, in Rust.  No crates.
// A directed graph is a presheaf on the category with objects V, E and arrows
// s, t : V -> E.  The truth values are built from sieves and, separately, from
// subgraphs; then every subgraph is classified by a map into them, both ways.
// A sieve is stored as its arrow names, sorted and joined by commas.
type Cat = Vec<(&'static str, &'static str, &'static str)>; // (arrow, from, to)
#[derive(Clone)]
struct G { v: Vec<String>, e: Vec<(String, String, String)> } // edges: (name, source, target)
type Sub = (Vec<String>, Vec<String>);                         // a subgraph: vertices, edges

fn s(x: &str) -> String { x.to_string() }
fn tuples(k: usize, n: usize) -> Vec<Vec<usize>> {            // every tuple of length n from 0..k
    let mut out: Vec<Vec<usize>> = vec![vec![]];
    for _ in 0..n {
        out = out.iter().flat_map(|t| (0..k).map(move |c| { let mut u = t.clone(); u.push(c); u })).collect();
    }
    out
}
fn comp(g: &str, f: &str) -> Option<String> {                // g after f; no other composites here
    if g.starts_with("id") { Some(s(f)) } else if f.starts_with("id") { Some(s(g)) } else { None }
}
fn into(cat: &Cat, c: &str) -> Vec<String> { cat.iter().filter(|a| a.2 == c).map(|a| s(a.0)).collect() }
fn from(cat: &Cat, f: &str) -> String { s(cat.iter().find(|a| a.0 == f).unwrap().1) }
fn key(mut v: Vec<String>) -> String { v.sort(); v.join(",") }
fn sieves(cat: &Cat, c: &str) -> Vec<String> {                // road one: closed under precomposing
    let arr = into(cat, c);
    let mut out: Vec<Vec<String>> = Vec::new();
    for bits in tuples(2, arr.len()) {
        let sv: Vec<String> = arr.iter().zip(&bits).filter(|p| *p.1 == 1).map(|p| p.0.clone()).collect();
        if sv.iter().all(|f| into(cat, &from(cat, f)).iter().all(|g| comp(f, g).map_or(false, |h| sv.contains(&h)))) {
            let mut w = sv.clone(); w.sort(); out.push(w);
        }
    }
    out.sort_by_key(|w| (w.len(), w.clone()));
    out.into_iter().map(key).collect()
}
fn restrict(cat: &Cat, sv: &str, f: &str) -> String {         // pull a sieve on cod f back along f
    let members: Vec<&str> = sv.split(',').collect();
    key(into(cat, &from(cat, f)).into_iter().filter(|g| comp(f, g).map_or(false, |h| members.contains(&h.as_str()))).collect())
}
fn name(sv: &str, c: &str) -> String {                       // a sieve holding an identity holds all
    let full = sv.split(',').any(|a| a.starts_with("id"));
    if c == "V" { return s(if full { "true" } else { "false" }) }
    if full { s("all") } else if sv.is_empty() { s("none") } else { format!("{{{}}}", sv) }
}
fn graph(v: &[&str], e: &[(&str, &str, &str)]) -> G {
    G { v: v.iter().map(|x| s(x)).collect(), e: e.iter().map(|x| (s(x.0), s(x.1), s(x.2))).collect() }
}
fn subgraphs(g: &G) -> Vec<Sub> {                              // keep a choice if each edge's ends are in
    let mut out = Vec::new();
    for bits in tuples(2, g.v.len() + g.e.len()) {
        let av: Vec<String> = g.v.iter().zip(&bits).filter(|p| *p.1 == 1).map(|p| p.0.clone()).collect();
        let ae: Vec<&(String, String, String)> = g.e.iter().zip(&bits[g.v.len()..]).filter(|p| *p.1 == 1).map(|p| p.0).collect();
        if ae.iter().all(|e| av.contains(&e.1) && av.contains(&e.2)) {
            out.push((av, ae.iter().map(|e| e.0.clone()).collect()));
        }
    }
    out
}
fn maps(x: &G, y: &G) -> Vec<(Vec<String>, Vec<String>)> {   // every graph map, by listing all functions
    let mut out = Vec::new();
    for fv in tuples(y.v.len(), x.v.len()) {
        let at = |v: &str| y.v[fv[x.v.iter().position(|w| w == v).unwrap()]].clone();
        for fe in tuples(y.e.len(), x.e.len()) {
            if x.e.iter().zip(&fe).all(|(xe, &j)| y.e[j].1 == at(&xe.1) && y.e[j].2 == at(&xe.2)) {
                out.push((fv.iter().map(|&i| y.v[i].clone()).collect(), fe.iter().map(|&j| y.e[j].0.clone()).collect()));
            }
        }
    }
    out
}
fn chi(x: &G, a: &Sub) -> (Vec<String>, Vec<String>) {      // the classifying map of a subgraph
    let mv = x.v.iter().map(|v| s(if a.0.contains(v) { "idV" } else { "" })).collect();
    let me = x.e.iter().map(|e| {
        let mut w = Vec::new();
        if a.1.contains(&e.0) { w.push(s("idE")) }
        if a.0.contains(&e.1) { w.push(s("s")) }
        if a.0.contains(&e.2) { w.push(s("t")) }
        key(w)
    }).collect();
    (mv, me)
}
fn true_part(x: &G, phi: &(Vec<String>, Vec<String>)) -> Sub { // pull "true" back along phi
    (x.v.iter().zip(&phi.0).filter(|p| !p.1.is_empty()).map(|p| p.0.clone()).collect(),
     x.e.iter().zip(&phi.1).filter(|p| p.1.contains("idE")).map(|p| p.0 .0.clone()).collect())
}
fn times(x: &G, y: &G) -> G {                                 // pairs of vertices, pairs of edges
    let mut g = G { v: vec![], e: vec![] };
    for a in &x.v { for b in &y.v { g.v.push(format!("{}|{}", a, b)) } }
    for e in &x.e { for f in &y.e {
        g.e.push((format!("{}|{}", e.0, f.0), format!("{}|{}", e.1, f.1), format!("{}|{}", e.2, f.2)));
    } }
    g
}
fn power(y: &G, x: &G) -> G {                                 // Y^X(c) = maps y(c) x X -> Y (Yoneda)
    let (yv, ye) = (graph(&["idV"], &[]), graph(&["s", "t"], &[("idE", "s", "t")]));
    let mv = maps(&times(&yv, x), y);
    let mut g = G { v: mv.iter().map(|m| m.0.join("/")).collect(), e: vec![] };
    let n = x.v.len();
    for (k, m) in maps(&times(&ye, x), y).iter().enumerate() {
        g.e.push((k.to_string(), m.0[..n].join("/"), m.0[n..].join("/")));
    }
    g
}
fn count(x: &G, y: &G) -> usize {                             // vertex map by vertex map, a separate road
    let mut total = 0;
    for fv in tuples(y.v.len(), x.v.len()) {
        let at = |v: &str| &y.v[fv[x.v.iter().position(|w| w == v).unwrap()]];
        total += x.e.iter().map(|e| y.e.iter().filter(|f| &f.1 == at(&e.1) && &f.2 == at(&e.2)).count()).product::<usize>();
    }
    total
}
fn list(v: &[String]) -> String { format!("[{}]", v.iter().map(|x| format!("'{}'", x)).collect::<Vec<_>>().join(", ")) }
fn main() {
    let gc: Cat = vec![("idV", "V", "V"), ("idE", "E", "E"), ("s", "V", "E"), ("t", "V", "E")];
    let kc: Cat = vec![("idN", "now", "now"), ("idL", "later", "later"), ("r", "later", "now")];
    let gop: Cat = vec![("idV", "V", "V"), ("idE", "E", "E"), ("s", "E", "V"), ("t", "E", "V")]; // arrows read forwards
    let mut omega = G { v: sieves(&gc, "V"), e: vec![] };
    for sv in sieves(&gc, "E") { omega.e.push((sv.clone(), restrict(&gc, &sv, "s"), restrict(&gc, &sv, "t"))) }
    let boolg = graph(&["F", "T"], &[("F", "F", "F"), ("T", "T", "T")]);
    let ends = G { v: omega.v.clone(), e: omega.e.iter().filter(|e| !e.0.contains("idE")).cloned().collect() };
    let one = graph(&["1", "2"], &[("e", "1", "2")]);
    let rail = graph(&["Leeds", "York", "Hull"], &[("LY", "Leeds", "York"), ("YL", "York", "Leeds"), ("YH", "York", "Hull"), ("HL", "Hull", "Leeds")]);
    let names = |v: &[String], c: &str| v.iter().map(|x| name(x, c)).collect::<Vec<_>>();
    println!("truth values at V: {}  at E: {}", list(&names(&omega.v, "V")), list(&names(&omega.e.iter().map(|e| e.0.clone()).collect::<Vec<_>>(), "E")));
    for e in &omega.e { println!("  edge {:6} runs {:5} -> {}", name(&e.0, "E"), name(&e.1, "V"), name(&e.2, "V")) }
    let ye_subs = subgraphs(&graph(&["s", "t"], &[("idE", "s", "t")]));
    println!("road two: subgraphs of y(V) {}, of y(E) {}", subgraphs(&graph(&["idV"], &[])).len(), ye_subs.len());
    println!("two-stage sets: sieves at now {} at later {}", list(&names(&sieves(&kc, "now"), "now")), list(&names(&sieves(&kc, "later"), "later")));
    println!("arrows read forwards (cosieves): values at V {} at E {}", sieves(&gop, "V").len(), sieves(&gop, "E").len());
    let m1 = chi(&one, &(vec![s("1")], vec![]));
    println!("one service, subgraph 'station 1 only': 1 -> {}, 2 -> {}, e -> {}", name(&m1.0[0], "V"), name(&m1.0[1], "V"), name(&m1.1[0], "E"));
    let mw = chi(&rail, &(vec![s("Leeds"), s("York")], vec![s("LY")]));
    let st: Vec<String> = rail.v.iter().zip(&mw.0).map(|(v, x)| format!("{} {}", v, name(x, "V"))).collect();
    let se: Vec<String> = rail.e.iter().zip(&mw.1).map(|(e, x)| format!("{} {}", e.0, name(x, "E"))).collect();
    println!("engineering day, stations: {}", st.join(", "));
    println!("engineering day, services: {}", se.join(", "));
    let mut by_open = Vec::new();                                               // rail subgraphs, by open stations
    for bits in tuples(2, 3) {
        let open: Vec<String> = rail.v.iter().zip(&bits).filter(|p| *p.1 == 1).map(|p| p.0.clone()).collect();
        let n = subgraphs(&rail).iter().filter(|a| a.0 == open).count();
        by_open.push(format!("{} {}", if open.is_empty() { s("none") } else { open.join("+") }, n));
    }
    println!("rail subgraphs by open stations: {}", by_open.join(", "));
    for (label, x) in [("one service", &one), ("rail", &rail)] {
        let (subs, phis) = (subgraphs(x), maps(x, &omega));
        let back = phis.iter().all(|p| chi(x, &true_part(x, p)) == *p);
        let forth = subs.iter().all(|a| true_part(x, &chi(x, a)) == *a);
        println!("{}: subgraphs {}, maps to Omega {}, counted {}, round trips {}", label, subs.len(), phis.len(), count(x, &omega), if back && forth { "yes" } else { "no" });
        println!("  mistake, any vertex and edge sets: {}; maps to two truth values: {}; to ends-only Omega: {}",
                 1usize << (x.v.len() + x.e.len()), maps(x, &boolg).len(), maps(x, &ends).len());
        assert!(subs.len() == phis.len() && phis.len() == count(x, &omega)); // three roads, one count
        assert!(back && forth);                                                 // round trips
    }
    let p = power(&omega, &one);
    let (lhs, rhs, direct) = (count(&times(&rail, &one), &omega), count(&rail, &p), subgraphs(&times(&rail, &one)).len());
    println!("exponential Omega^I: {} vertices, {} edges; maps rail x I -> Omega {}, rail -> Omega^I {}, subgraphs of rail x I {}", p.v.len(), p.e.len(), lhs, rhs, direct);
    let mut ye_keys: Vec<String> = ye_subs.iter().map(|a| { let mut w = a.0.clone(); if !a.1.is_empty() { w.push(s("idE")) } key(w) }).collect();
    let mut om_keys: Vec<String> = omega.e.iter().map(|e| e.0.clone()).collect();
    ye_keys.sort(); om_keys.sort();
    assert!([omega.v.len(), omega.e.len(), p.v.len(), p.e.len()] == [2, 5, 4, 20]); // by hand: 2 x 2 and 5 x 2 x 2
    assert!(ye_keys == om_keys);                                                // sieves on E = subgraphs of y(E)
    assert!(times(&rail, &one).e == rail.e.iter().map(|e| (format!("{}|e", e.0), format!("{}|1", e.1), format!("{}|2", e.2))).collect::<Vec<_>>()); // rail x I, by hand
    assert!([name(&m1.0[0], "V"), name(&m1.0[1], "V"), name(&m1.1[0], "E")] == [s("true"), s("false"), s("{s}")]);
    assert!(sieves(&kc, "now").len() == 3 && sieves(&gop, "V").len() == 5 && sieves(&gop, "E").len() == 2);
    assert!(lhs == rhs && rhs == direct && direct == 170);                      // currying, the classifier, and 5 x 34 by hand
    println!("ALL CHECKS PASS");
}

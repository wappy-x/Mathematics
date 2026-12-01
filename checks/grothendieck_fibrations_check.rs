// Fibrations and the Grothendieck construction -- the same check as the Python,
// in Rust.  No crates.  The base B is 0 -> 1: two tables and one foreign key.
// Table 1 holds staff a, b, c; table 0 holds teams x, y; the key sends a, b to
// x and c to y.  Every fibre here is a preorder, so an arrow of the total
// category is fixed by its base arrow, its source and its target.
type Obj = (u8, &'static str);
type Arr = ((u8, u8), Obj, Obj);
const BASE: [(u8, u8); 3] = [(0, 0), (1, 1), (0, 1)];      // (source, target); (0, 1) is u
const U: (u8, u8) = (0, 1);

fn key(x: &str) -> &'static str { if x == "c" { "y" } else { "x" } }
fn reindex(f: (u8, u8), x: &'static str) -> &'static str { if f == U { key(x) } else { x } }

fn build(fib: &[Vec<&'static str>; 2], rel: &[Vec<(&str, &str)>; 2]) -> (Vec<Obj>, Vec<Arr>) {
    let objs: Vec<Obj> = (0..2u8).flat_map(|i| fib[i as usize].iter().map(move |&x| (i, x))).collect();
    let mut arrs = Vec::new();                               // the Grothendieck construction
    for f in BASE {
        for &x in &fib[f.1 as usize] {
            for &y in &fib[f.0 as usize] {
                if rel[f.0 as usize].contains(&(y, reindex(f, x))) { arrs.push((f, (f.0, y), (f.1, x))) }
            }
        }
    }
    (objs, arrs)
}

fn cartesian(arrs: &[Arr], phi: &Arr) -> bool {             // road one: the universal property
    let (f, e1, e) = *phi;
    for &(g, e2, t) in arrs {
        if t != e { continue }
        for h in BASE {                                      // every h with f o h = g
            if h.0 == e2.0 && h.1 == e1.0 && (h.0, f.1) == g
                && arrs.iter().filter(|&&a| a == (h, e2, e1)).count() != 1 { return false }
        }
    }
    true
}

fn show(a: &Arr) -> String { format!("{}->{}", (a.1).1, (a.2).1) }
fn pyl(v: &[String]) -> String {
    format!("[{}]", v.iter().map(|s| format!("'{}'", s)).collect::<Vec<_>>().join(", "))
}
fn yn(b: bool) -> &'static str { if b { "yes" } else { "no" } }
fn refl(s: &[&'static str]) -> Vec<(&'static str, &'static str)> { s.iter().map(|&x| (x, x)).collect() }

fn gcd(mut a: u64, mut b: u64) -> u64 { while b != 0 { (a, b) = (b, a % b) } a }   // Euclid

fn linear_maps(k: usize) -> usize {                          // brute force: all Z/k -> Z/6, over Z -> Z/6
    let mut total = 0;
    for code in 0..6usize.pow(k as u32) {
        let h: Vec<usize> = (0..k).map(|m| (code / 6usize.pow(m as u32)) % 6).collect();
        let add = (0..k).all(|m| (0..k).all(|n| h[(m + n) % k] == (h[m] + h[n]) % 6));
        let sca = (0..12).all(|r| (0..k).all(|m| h[(r * m) % k] == (r % 6) * h[m] % 6));
        if add && sca { total += 1 }
    }
    total
}

fn via_lift(k: usize) -> usize { (0..6).filter(|v| (k % 6) * v % 6 == 0).count() }  // where does 1 go?

fn main() {
    let t: [Vec<&'static str>; 2] = [vec!["x", "y"], vec!["a", "b", "c"]];
    let disc = [refl(&t[0]), refl(&t[1])];                   // discrete fibres: a presheaf
    let mut richer = [refl(&t[0]), refl(&t[1])];
    richer[0].push(("x", "y"));
    richer[1].push(("a", "b"));

    let (objs, arrs) = build(&t, &disc);                     // the category of elements
    let over_u: Vec<Arr> = arrs.iter().copied().filter(|a| a.0 == U).collect();
    let names: Vec<String> = over_u.iter().map(show).collect();
    println!("category of elements: {} objects, {} non-identity arrows: {}", objs.len(), over_u.len(), names.join(", "));
    let lifts: Vec<Vec<String>> = t[1].iter().map(|&x| over_u.iter()
        .filter(|a| a.2 == (1, x) && cartesian(&arrs, a)).map(show).collect()).collect();
    let parts: Vec<String> = t[1].iter().zip(&lifts).map(|(x, l)| format!("{}: {}", x, pyl(l))).collect();
    println!("cartesian lifts of u ending at a, b, c: {}", parts.join("; "));
    let formula: Vec<String> = t[1].iter().map(|x| format!("{}->{}", key(x), x)).collect();
    println!("formula lift D(u)(e): {}", pyl(&formula));
    let fib = BASE.iter().all(|&f| objs.iter().filter(|e| e.0 == f.1)
        .all(|&e| arrs.iter().any(|a| a.0 == f && a.2 == e && cartesian(&arrs, a))));
    println!("every base arrow lifts at every object above its target: {}", yn(fib));
    let starts: Vec<String> = over_u.iter().filter(|a| a.1 == (0, "x")).map(show).collect();
    let dang: Vec<Arr> = arrs.iter().copied().filter(|a| a.1 != (0, "y") && a.2 != (0, "y")).collect();
    let n_dang = dang.iter().filter(|a| a.0 == U && a.2 == (1, "c") && cartesian(&dang, a)).count();
    println!("mistake 1, row y deleted: lifts of u ending at c = {}, not a fibration", n_dang);
    println!("mistake 2, arrows over u starting at x: {} {}, so no unique push forward", starts.len(), pyl(&starts));

    let (objs2, arrs2) = build(&t, &richer);                 // fibres with one arrow each
    let counts: Vec<usize> = BASE.iter().map(|&f| arrs2.iter().filter(|a| a.0 == f).count()).collect();
    println!("Grothendieck construction: {} objects, {} arrows ({} over id_1, {} over id_0, {} over u)",
             objs2.len(), arrs2.len(), counts[1], counts[0], counts[2]);
    let mut cart_up: Vec<String> = arrs2.iter().filter(|a| a.0 == U && cartesian(&arrs2, a)).map(show).collect();
    let mut cart_iso: Vec<String> = arrs2.iter().filter(|a| a.0 == U && (a.1).1 == reindex(U, (a.2).1)).map(show).collect();
    cart_up.sort();
    cart_iso.sort();
    println!("cartesian over u, by universal property: {}; by 'fibre part is an identity': {}", pyl(&cart_up), pyl(&cart_iso));
    let bad: Arr = ((0, 1), (0, "x"), (1, "c"));
    let fact = arrs2.iter().filter(|&&a| a == ((0, 0), (0, "y"), (0, "x"))).count();
    println!("mistake 3, arrow x->c over u is cartesian: {} (y->c has {} factorisations through it)", yn(cartesian(&arrs2, &bad)), fact);
    let chosen: Vec<&str> = t[1].iter().map(|&x| arrs2.iter()
        .find(|a| a.0 == U && a.2 == (1, x) && cartesian(&arrs2, a)).unwrap().1 .1).collect();
    let ok_ab = arrs2.contains(&((0, 0), (0, chosen[0]), (0, chosen[1])));
    println!("reindexing read back from chosen lifts: {{'a': '{}', 'b': '{}', 'c': '{}'}}; a->b goes to {}->{} in fibre 0: {}",
             chosen[0], chosen[1], chosen[2], chosen[0], chosen[1], yn(ok_ab));

    let ks: Vec<usize> = (1..7).collect();
    let brute: Vec<usize> = ks.iter().map(|&k| linear_maps(k)).collect();
    let lift: Vec<usize> = ks.iter().map(|&k| via_lift(k)).collect();
    let euclid: Vec<usize> = ks.iter().map(|&k| gcd(k as u64, 6) as usize).collect();
    println!("maps Z/k -> N over Z -> Z/6, k = 1..6, by brute force: {:?}", brute);
    println!("the same, as Z-linear maps into N read as a Z-module: {:?}; gcd(k, 6): {:?}", lift, euclid);
    let into_z = (-12..13i64).filter(|v| 4 * v == 0).count();
    println!("mistake 4, through the quotient Z -> Z/6 instead: maps Z/4 -> Z = {}, against {}", into_z, brute[3]);

    let e: [(&str, &str); 3] = [("a", "x"), ("b", "x"), ("c", "y")];      // pullback along a point
    let g: [(u8, &str); 3] = [(1, "x"), (2, "x"), (3, "y")];              // projects run by teams
    let f: [(&str, u8); 2] = [("s", 1), ("t", 3)];                        // milestones of projects
    let fibre_x: Vec<String> = e.iter().filter(|p| p.1 == "x").map(|p| p.0.to_string()).collect();
    let ge: Vec<(u8, &str)> = g.iter().flat_map(|&(p, tp)| e.iter().filter(move |q| q.1 == tp).map(move |q| (p, q.0))).collect();
    let fge: Vec<(&str, (u8, &str))> = f.iter().flat_map(|&(m, p)| ge.iter().filter(move |pe| pe.0 == p).map(move |&pe| (m, pe))).collect();
    let team = |p: u8| g.iter().find(|q| q.0 == p).unwrap().1;
    let mut direct: Vec<(&str, &str)> = f.iter().flat_map(|&(m, p)| e.iter().filter(move |q| q.1 == team(p)).map(move |q| (m, q.0))).collect();
    let mut flat: Vec<(&str, &str)> = fge.iter().map(|&(m, pe)| (m, pe.1)).collect();
    direct.sort();
    flat.sort();
    let mut nested_s: Vec<String> = fge.iter().map(|&(m, pe)| format!("{}/{}/{}", m, pe.0, pe.1)).collect();
    let mut direct_s: Vec<String> = direct.iter().map(|&(m, x)| format!("{}/{}", m, x)).collect();
    nested_s.sort();
    direct_s.sort();
    println!("fibre over x = pullback along the point x: {}", pyl(&fibre_x));
    println!("pull back along team of project: {} pairs; then along project of milestone: {}; along the composite at once: {}",
             ge.len(), fge.len(), direct.len());
    println!("nested and direct pullbacks equal as sets: {}; equal after forgetting the project: {}", yn(nested_s == direct_s), yn(flat == direct));

    assert!(lifts == vec![vec!["x->a".to_string()], vec!["x->b".to_string()], vec!["y->c".to_string()]] && fib);
    assert!(objs.len() == 5 && over_u.len() == 3 && starts.len() == 2 && n_dang == 0);
    assert!(cart_up == cart_iso && cart_up == vec!["x->a", "x->b", "y->c"] && arrs2.len() == 11);
    assert!(chosen == vec!["x", "x", "y"] && ok_ab);                       // F(u) recovered
    assert!(brute == lift && lift == euclid);                              // three roads agree
    assert!(ge.len() == 5 && fge.len() == 3 && direct.len() == 3 && flat == direct);
    println!("ALL CHECKS PASS");
}

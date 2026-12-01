// Elementary toposes -- the check behind the card.  Standard library only.
// Sets in two stages: an object is (n0, n1, f), n0 things now, n1 later, f[x] = what thing x is later.
// Truth values Omega: 3 now (0 never, 1/2 only later, 1 from now on), 2 later; later(v) sends 1/2 to 1.
// Roads: subobjects listed directly against maps into Omega; implication by formula, by brute-force
// largest-W search and by Omega's table; exponentials built, then both sides of currying counted.
type Obj = (usize, usize, Vec<usize>);
type Map = (Vec<usize>, Vec<usize>); type Sub = (u32, u32);
const VN: [&str; 3] = ["0", "1/2", "1"]; const VL: [&str; 2] = ["0", "1"];
const NAMES: [&str; 4] = ["A", "B", "C", "D"];
const FULL: Sub = (7, 15); const XF: [usize; 3] = [0, 1, 2];
fn functions(n: usize, m: usize) -> Vec<Vec<usize>> {
    let mut out: Vec<Vec<usize>> = vec![vec![]];
    for _ in 0..n { out = out.iter().flat_map(|g| (0..m).map(move |v| { let mut h = g.clone(); h.push(v); h })).collect(); }
    out
}
fn nat(x: &Obj, y: &Obj) -> Vec<Map> {
    let mut r = vec![];
    for a0 in functions(x.0, y.0) { for a1 in functions(x.1, y.1) { if (0..x.0).all(|i| a1[x.2[i]] == y.2[a0[i]]) { r.push((a0.clone(), a1)); } } }
    r
}
fn times(x: &Obj, y: &Obj) -> Obj {
    (x.0 * y.0, x.1 * y.1, (0..x.0 * y.0).map(|i| x.2[i / y.0] * y.1 + y.2[i % y.0]).collect())
}
fn expo(x: &Obj, y: &Obj) -> Obj {
    let (n, l) = (nat(x, y), functions(x.1, y.1));
    (n.len(), l.len(), n.iter().map(|(_, a1)| l.iter().position(|v| v == a1).unwrap()).collect())
}
fn subs(x: &Obj) -> Vec<Sub> {
    let mut r = vec![];
    for u0 in 0..(1u32 << x.0) {
        for u1 in 0..(1u32 << x.1) {
            if (0..x.0).all(|i| u0 >> i & 1 == 0 || u1 >> x.2[i] & 1 == 1) { r.push((u0, u1)); }
        }
    }
    r
}
fn chi(u: Sub) -> Map {
    ((0..3).map(|x| if u.0 >> x & 1 == 1 { 2 } else if u.1 >> XF[x] & 1 == 1 { 1 } else { 0 }).collect(),
     (0..4).map(|y| (u.1 >> y & 1) as usize).collect())
}
fn pull(a: &Map) -> Sub {
    ((0..3).filter(|&x| a.0[x] == 2).map(|x| 1u32 << x).sum(), (0..4).filter(|&y| a.1[y] == 1).map(|y| 1u32 << y).sum())
}
fn meet(u: Sub, v: Sub) -> Sub { (u.0 & v.0, u.1 & v.1) }
fn join(u: Sub, v: Sub) -> Sub { (u.0 | v.0, u.1 | v.1) }
fn leq(u: Sub, v: Sub) -> bool { meet(u, v) == u }
fn imp(u: Sub, v: Sub) -> Sub {
    let i1 = (!u.1 | v.1) & FULL.1;
    ((0..3).filter(|&x| (u.0 >> x & 1 == 0 || v.0 >> x & 1 == 1) && i1 >> XF[x] & 1 == 1).map(|x| 1u32 << x).sum(), i1)
}
fn neg(u: Sub) -> Sub { imp(u, (0, 0)) }
fn hi(a: usize, b: usize, top: usize) -> usize { if a <= b { top } else { b } }
fn names(m: u32, n: usize) -> String { (0..n).filter(|&i| m >> i & 1 == 1).map(|i| NAMES[i]).collect::<Vec<_>>().join(", ") }
fn show(u: Sub) -> String { format!("now {{{}}}, later {{{}}}", names(u.0, 3), names(u.1, 4)) }
fn pc(m: u32) -> u32 { m.count_ones() }
fn main() {
    let om: Obj = (3, 2, vec![0, 1, 1]);
    let x: Obj = (3, 4, XF.to_vec());
    let sb = subs(&x);
    let maps = nat(&x, &om);
    let mut formula = 1usize;
    for y in 0..x.1 { formula *= 1 + (1usize << (0..x.0).filter(|&i| x.2[i] == y).count()); }
    println!("== the topos of sets in two stages: parcels A, B, C now; A, B, C, D later ==");
    println!("Omega: {} values now ({}), {} later; later value of each: {}", om.0, VN.join(", "), om.1,
             (0..3).map(|v| format!("{} -> {}", VN[v], VL[om.2[v]])).collect::<Vec<_>>().join(", "));
    println!("subobjects of X listed: {}; maps X -> Omega listed: {}; product formula: {}", sb.len(), maps.len(), formula);
    let back1 = sb.iter().filter(|&&u| pull(&chi(u)) == u).count();
    let back2 = maps.iter().filter(|a| chi(pull(a)) == **a).count();
    let cl_ok = back1 + back2;
    println!("pullback of true along chi(U) gives back U: {} of {}; chi(pullback of a) gives back a: {} of {}", back1, sb.len(), back2, maps.len());
    let s: Sub = (0b001, 0b011);
    println!("S = delivered: {}", show(s));
    let cs = chi(s);
    println!("chi(S) now: {} | later: {}", (0..3).map(|i| format!("{} {}", NAMES[i], VN[cs.0[i]])).collect::<Vec<_>>().join(", "),
             (0..4).map(|i| format!("{} {}", NAMES[i], VL[cs.1[i]])).collect::<Vec<_>>().join(", "));
    let (ns, nns, em) = (neg(s), neg(neg(s)), join(s, neg(s)));
    println!("not S (never delivered): {}", show(ns));
    println!("not not S: {}", show(nns));
    println!("S or not S: {}", show(em));
    println!("== the Heyting algebra of subobjects ==");
    let (mut agree, mut largest) = (0, 0);
    for &u in &sb {
        for &v in &sb {
            let mut best = (0u32, 0u32);
            for &w in &sb { if leq(meet(w, u), v) && pc(w.0) + pc(w.1) > pc(best.0) + pc(best.1) { best = w; } }
            let (cu, cv) = (chi(u), chi(v));
            let t: Map = ((0..3).map(|i| hi(cu.0[i], cv.0[i], 2)).collect(), (0..4).map(|i| hi(cu.1[i], cv.1[i], 1)).collect());
            if imp(u, v) == best && best == pull(&t) { agree += 1; }
            if sb.iter().all(|&w| !leq(meet(w, u), v) || leq(w, best)) { largest += 1; }
        }
    }
    let n = sb.len();
    println!("U => V by formula, by largest-W search and by Omega's table agree: {} of {} pairs; search result above every W: {}", agree, n * n, largest);
    let (mut adj, mut dist) = (0, 0);
    for &w in &sb {
        for &u in &sb {
            for &v in &sb {
                if leq(meet(w, u), v) == leq(w, imp(u, v)) { adj += 1; }
                if meet(u, join(v, w)) == join(meet(u, v), meet(u, w)) { dist += 1; }
            }
        }
    }
    println!("W and U <= V exactly when W <= (U => V): {} of {} triples; meet spreads over join: {}", adj, n * n * n, dist);
    let comp = sb.iter().filter(|&&u| join(u, neg(u)) == FULL).count();
    let stable = sb.iter().filter(|&&u| neg(neg(u)) == u).count();
    println!("subobjects with U or not U = X: {} of {}; with not not U = U: {}", comp, n, stable);
    let cl_sub = subs(&(0, 4, vec![])); // complemented: some V meets U in nothing and joins it to the whole
    let (cl, cl_comp) = (cl_sub.len(), cl_sub.iter().filter(|&&u| cl_sub.iter().any(|&v| meet(u, v) == (0, 0) && join(u, v) == (0, 15))).count());
    println!("an object with 4 things later and none now: {} subobjects, every one complemented", cl);
    println!("== logic on Omega now ==");
    println!("p | not p | not not p | p or not p | (not not p) => p");
    for p in 0..3 {
        let q = hi(p, 0, 2);
        println!("{} | {} | {} | {} | {}", VN[p], VN[q], VN[hi(q, 0, 2)], VN[p.max(q)], VN[hi(hi(q, 0, 2), p, 2)]);
    }
    let mut peirce = 0;
    for p in 0..3 { for q in 0..3 { for _r in 0..3 { if hi(hi(hi(p, q, 2), p, 2), p, 2) == 2 { peirce += 1; } } } }
    let dn_intro = (0..3).filter(|&p| hi(p, hi(hi(p, 0, 2), 0, 2), 2) == 2).count();
    let tri = (0..3).filter(|&p| hi(hi(hi(p, 0, 2), 0, 2), 0, 2) == hi(p, 0, 2)).count();
    println!("Peirce's law true in {} of 27 rows; p => not not p in {} of 3; not not not p = not p in {} of 3", peirce, dn_intro, tri);
    println!("== exponentials and power objects ==");
    let pw = expo(&x, &om);
    println!("power object P(X) = Omega^X: {} elements now, {} later; global elements: {}", pw.0, pw.1, pw.0);
    let z: Obj = (1, 2, vec![0]);
    let mut cur = vec![];
    for (name, y) in [("Omega", &om), ("Z", &z)] {
        let (l, r) = (nat(&times(&z, &x), y), nat(&z, &expo(&x, y)));
        let (nx, lx) = (nat(&x, y), functions(x.1, y.1)); // the map Z -> Y^X that names g: Z x X -> Y, thing by thing
        let w = |h: &Vec<usize>, k: usize, n: usize| h[k * n..(k + 1) * n].to_vec();
        let mut tr: Vec<Map> = l.iter().map(|g| ((0..z.0).map(|k| nx.iter().position(|a| *a == (w(&g.0, k, x.0), w(&g.1, z.2[k], x.1))).unwrap()).collect(),
            (0..z.1).map(|k| lx.iter().position(|v| *v == w(&g.1, k, x.1)).unwrap()).collect())).collect();
        let mut rs = r.clone(); tr.sort(); rs.sort();
        cur.push((l.len(), r.len(), tr == rs));
        println!("Y = {}: Hom(Z x X, Y) = {}, Hom(Z, Y^X) = {}", name, l.len(), r.len());
    }
    let mut top = vec![];
    for j0 in functions(3, 3) {
        for j1 in functions(2, 2) {
            if (0..3).all(|v| om.2[j0[v]] == j1[om.2[v]]) && j0[2] == 2 && j1[1] == 1
                && (0..3).all(|v| j0[j0[v]] == j0[v]) && (0..2).all(|v| j1[j1[v]] == j1[v])
                && (0..9).all(|k| j0[(k / 3).min(k % 3)] == j0[k / 3].min(j0[k % 3]))
                && (0..4).all(|k| j1[(k / 2).min(k % 2)] == j1[k / 2].min(j1[k % 2])) { top.push((j0.clone(), j1)); }
        }
    }
    println!("Lawvere-Tierney topologies j: Omega -> Omega: {} of {} candidates", top.len(), 27 * 4);
    for (j0, j1) in &top {
        println!("  now {} | later {}", (0..3).map(|v| format!("{}->{}", VN[v], VN[j0[v]])).collect::<Vec<_>>().join(" "),
                 (0..2).map(|v| format!("{}->{}", VL[v], VL[j1[v]])).collect::<Vec<_>>().join(" "));
    }
    println!("category of elements of X (the slice over X): {} objects, {} arrows besides identities", x.0 + x.1, x.0);
    println!("== what breaks ==");
    let two = nat(&x, &(2, 2, vec![0, 1])).len();
    println!("two truth values only: {} maps classify {} subobjects, {} left out", two, n, n - two);
    let stage = (FULL.0 & !s.0, FULL.1 & !s.1);
    let st_ok = sb.iter().filter(|&&u| sb.contains(&(FULL.0 & !u.0, FULL.1 & !u.1))).count();
    println!("complement stage by stage: {}; a subobject: {}; subobjects whose stagewise complement is one: {}",
             show(stage), if sb.contains(&stage) { "yes" } else { "no" }, st_ok);
    println!("parcels delivered now: S {}, not not S {}; covered now by S or not S: {} of 3", pc(s.0), pc(nns.0), pc(em.0));
    assert!(n == maps.len() && maps.len() == formula && formula == 54 && cl_ok == 108);
    assert!(ns == (0b100, 0b1100) && nns == (0b011, 0b011) && em == (0b101, 15));
    assert!(agree == 54 * 54 && largest == 54 * 54 && adj == 54 * 54 * 54 && dist == 54 * 54 * 54);
    assert!(comp == 16 && stable == 16 && two == 16);
    assert!(cl == 16 && cl_comp == cl); // every part of the later-only object is complemented
    assert!(peirce == 24 && dn_intro == 3 && tri == 3 && pw.0 == 54 && pw.1 == 16);
    assert!((0..3).map(|p| (hi(p, 0, 2), p.max(hi(p, 0, 2)), hi(hi(hi(p, 0, 2), 0, 2), p, 2))).collect::<Vec<_>>() == vec![(2, 2, 2), (0, 1, 1), (0, 2, 2)]);
    assert!(cur == vec![(864, 864, true), (32, 32, true)]); // currying, map by map
    assert!(top.len() == 4 && top.contains(&(vec![0, 2, 2], vec![0, 1])));
    assert!(!sb.contains(&stage)); println!("ALL CHECKS PASS");
}

// Bass-Serre trees -- the same check as the Python, in Rust.  No crates.
// SL(2, Z) acts on the Farey tree: one vertex for each Farey triangle (3
// neighbours) and one for each Farey edge (2 neighbours).  A fraction p/q is
// the whole-number pair (p, q) up to sign; 1/0 is infinity.  A matrix
// [[a, b], [c, d]] is the tuple (a, b, c, d) and sends p/q to (ap+bq)/(cp+dq).
use std::collections::{BTreeMap, BTreeSet, HashMap, HashSet};

type Mat = (i64, i64, i64, i64);
type Vert = Vec<(i64, i64)>;
fn mul(g: Mat, h: Mat) -> Mat {
    (g.0 * h.0 + g.1 * h.2, g.0 * h.1 + g.1 * h.3, g.2 * h.0 + g.3 * h.2, g.2 * h.1 + g.3 * h.3)
}
fn inv(g: Mat) -> Mat { (g.3, -g.1, -g.2, g.0) }
fn power(g: Mat, n: usize) -> Mat { (0..n).fold((1, 0, 0, 1), |o, _| mul(o, g)) }
fn det(g: Mat) -> i64 { g.0 * g.3 - g.1 * g.2 }
fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a.abs() } else { gcd(b, a % b) } }

fn frac(p: i64, q: i64) -> (i64, i64) {          // lowest terms, bottom made >= 0
    let k = gcd(p, q); let (p, q) = (p / k, q / k);
    if q > 0 || (q == 0 && p > 0) { (p, q) } else { (-p, -q) }
}
fn vert(pts: &[(i64, i64)]) -> Vert {            // a tree vertex: 2 or 3 fractions
    let mut v: Vert = pts.iter().map(|&(p, q)| frac(p, q)).collect(); v.sort(); v
}
fn act(g: Mat, v: &Vert) -> Vert {
    let pts: Vec<(i64, i64)> = v.iter().map(|&(p, q)| (g.0 * p + g.1 * q, g.2 * p + g.3 * q)).collect();
    vert(&pts)
}
fn nbrs(v: &Vert) -> Vec<Vert> {
    if v.len() == 3 {                             // a triangle meets its 3 sides
        return [(0, 1), (0, 2), (1, 2)].iter().map(|&(i, j)| vert(&[v[i], v[j]])).collect();
    }
    let ((p, q), (r, s)) = (v[0], v[1]);          // a Farey edge lies in 2 triangles
    vec![vert(&[v[0], v[1], (p + r, q + s)]), vert(&[v[0], v[1], (p - r, q - s)])]
}
fn mob(g: Mat, z: (f64, f64)) -> (f64, f64) {      // g on a point z of the upper half-plane
    let (a, b, c, d) = (g.0 as f64, g.1 as f64, g.2 as f64, g.3 as f64);
    let (nr, ni, dr, di) = (a * z.0 + b, a * z.1, c * z.0 + d, c * z.1);
    let den = dr * dr + di * di;
    ((nr * dr + ni * di) / den, (ni * dr - nr * di) / den)
}
fn name(v: &Vert) -> String {
    let s: Vec<String> = v.iter().map(|&(p, q)|
        if q == 0 { "inf".to_string() } else if q == 1 { format!("{}", p) } else { format!("{}/{}", p, q) }).collect();
    format!("{{{}}}", s.join(", "))
}
fn tf(b: bool) -> &'static str { if b { "True" } else { "False" } }
fn mover(v: &Vert, t0: &Vert, e0: &Vert) -> Option<Mat> {   // some h with h.base = v
    let base = if v.len() == 3 { t0 } else { e0 };
    for &(p, q) in v { for &(r, s) in v { for sg in [1, -1] {
        let h = (p, sg * r, q, sg * s);
        if det(h) == 1 && act(h, base) == *v { return Some(h) }
    } } }
    None
}
const P: i64 = 2;                                  // the prime of Gamma(P)
fn red(g: Mat) -> Mat { (g.0.rem_euclid(P), g.1.rem_euclid(P), g.2.rem_euclid(P), g.3.rem_euclid(P)) }
fn main() {
    let (i, s, t): (Mat, Mat, Mat) = ((1, 0, 0, 1), (0, -1, 1, 0), (1, 1, 0, 1));
    let (u, neg) = (mul(s, t), (-1, 0, 0, -1));
    let (t0, e0, t1) = (vert(&[(1, 0), (0, 1), (-1, 1)]), vert(&[(1, 0), (0, 1)]), vert(&[(1, 0), (0, 1), (1, 1)]));
    let (mut dist, mut queue): (HashMap<Vert, usize>, Vec<Vert>) = (HashMap::new(), vec![t0.clone()]);
    let (r, mut qi) = (10, 0);
    dist.insert(t0.clone(), 0);                   // road 1: breadth-first search
    while qi < queue.len() {
        let v = queue[qi].clone(); qi += 1;
        if dist[&v] < r { for w in nbrs(&v) { if !dist.contains_key(&w) {
            dist.insert(w.clone(), dist[&v] + 1);
            queue.push(w);
        } } }
    }
    let mut edges: BTreeSet<(Vert, Vert)> = BTreeSet::new();
    for v in &queue { for w in nbrs(v) { if dist.contains_key(&w) {
        edges.insert(if *v < w { (v.clone(), w) } else { (w, v.clone()) });
    } } }
    let (mut layers, mut n) = (vec![1usize, 3], 3usize);   // road 2: count layers, no search
    while layers.len() <= r { n *= if layers.len() % 2 == 0 { 1 } else { 2 }; layers.push(n); }
    let total: usize = layers.iter().sum();
    println!("ball of radius {} round t0 = {}: {} vertices, {} edges", r, name(&t0), queue.len(), edges.len());
    println!("layer count 1 + 3 + 3 + 6 + 6 + ... = {}; edges = vertices - 1: {}", total, tf(edges.len() == queue.len() - 1));
    let boxm: Vec<Mat> = (0..2401).map(|x| (x / 343 - 3, x / 49 % 7 - 3, x / 7 % 7 - 3, x % 7 - 3))
        .filter(|&g| det(g) == 1).collect();
    let stab_t: Vec<Mat> = boxm.iter().copied().filter(|&g| act(g, &t0) == t0).collect();
    let stab_e: Vec<Mat> = boxm.iter().copied().filter(|&g| act(g, &e0) == e0).collect();
    let cyc = |g: Mat, k: usize| { let mut c: Vec<Mat> = (0..k).map(|j| power(g, j)).collect(); c.sort(); c };
    let both: Vec<Mat> = stab_t.iter().copied().filter(|g| stab_e.contains(g)).collect();
    println!("SL(2, Z) matrices with entries -3..3: {}", boxm.len());
    println!("fixing t0: {}; powers of U = ST = {:?}: {}", stab_t.len(), u, tf(cyc(u, 6) == stab_t));
    println!("fixing e0 = {}: {}; powers of S = {:?}: {}", name(&e0), stab_e.len(), s, tf(cyc(s, 4) == stab_e));
    println!("fixing both, the edge group: {:?}", both);
    println!("U sends {} -> {} -> {}; U^3 = {:?}", name(&e0), name(&act(u, &e0)), name(&act(power(u, 2), &e0)), power(u, 3));
    let mv = |v: &Vert| mover(v, &t0, &e0);
    let tv: Vec<&Vert> = queue.iter().filter(|v| v.len() == 3).collect(); let ev = queue.len() - tv.len();
    let orbits_ok = queue.iter().all(|v| mv(v).is_some());
    let mut emover: BTreeMap<(Vert, Vert), Mat> = BTreeMap::new();
    for (x, y) in &edges {
        let (e, tt) = if x.len() == 2 { (x, y) } else { (y, x) };
        let h = (0..3).map(|k| mul(mv(tt).unwrap(), power(u, k))).find(|&h| act(h, &e0) == *e).unwrap();
        emover.insert((e.clone(), tt.clone()), h);
    }
    println!("T-vertices {}, E-vertices {}; each one h.t0 or h.e0: {}", tv.len(), ev, tf(orbits_ok));
    println!("edges {}, each h.(e0, t0): {}; quotient = 2 vertices, 1 edge", emover.len(), tf(emover.len() == edges.len()));
    let mut words: Vec<(usize, Mat)> = Vec::new(); // normal forms U^a0 S U^a1 S ... S U^ak
    for k in 0..5usize {
        let ends: Vec<Vec<usize>> = if k == 0 { (0..3).map(|a| vec![a]).collect() }
            else { (0..9).map(|x| vec![x / 3, x % 3]).collect() };
        for en in &ends { for code in 0..(1usize << (k.max(1) - 1)) {
            let mut exps = vec![en[0]];
            for j in (0..k.max(1) - 1).rev() { exps.push(1 + ((code >> j) & 1)) }
            if k > 0 { exps.push(en[1]) }
            let g = exps[1..].iter().fold(power(u, exps[0]), |g, &a| mul(mul(g, s), power(u, a)));
            words.push((k, g));
        } }
    }
    let mut mats: HashSet<Mat> = words.iter().map(|w| w.1).collect();
    mats.extend(words.iter().map(|w| mul(neg, w.1)));
    let tree_ok = words.iter().all(|&(k, g)| dist[&act(g, &t0)] == 2 * k);
    println!("normal forms with up to 4 S's: {}; with signs {}, distinct matrices {}", words.len(), 2 * words.len(), mats.len());
    println!("tree distance d(t0, g.t0) = 2 x (number of S's) for every one: {}", tf(tree_ok));
    let inside = boxm.iter().filter(|g| mats.contains(g)).count();
    println!("box matrices that are +- a normal form: {} of {}", inside, boxm.len());
    let mut finite: BTreeMap<usize, Vec<(Mat, Vec<Vert>, bool)>> = BTreeMap::new();
    for &g in &boxm {
        if let Some(order) = (1..13).find(|&n| power(g, n) == i) {
            let fixed: Vec<Vert> = queue.iter().filter(|v| act(g, v) == **v).cloned().collect();
            let h = mv(&fixed[0]).unwrap(); let c = mul(mul(inv(h), g), h);
            finite.entry(order).or_default().push((g, fixed, stab_t.contains(&c) || stab_e.contains(&c)));
        }
    }
    let counts: Vec<(usize, usize)> = finite.iter().map(|(o, l)| (*o, l.len())).collect();
    println!("finite-order matrices in the box, by order: {:?}", counts);
    let fixed_ok = finite.values().flatten().all(|(_, f, ok)| !f.is_empty() && *ok);
    println!("each fixes a tree vertex and h^-1 g h lies in <U> or <S>: {}", tf(fixed_ok));
    let kinds: Vec<(usize, usize, usize)> = [3usize, 4, 6].iter().flat_map(|o| finite[o].iter()
        .map(move |(_, f, _)| (*o, f.len(), f[0].len()))).collect::<BTreeSet<_>>().into_iter().collect();
    println!("(order, vertices fixed, fractions in that vertex): {:?}", kinds);
    let g4: Mat = (1, -2, 1, -1); println!("example g = {:?}: order 4, fixes {} = T.e0, T^-1 g T = {:?}", g4, name(&act(t, &e0)), mul(mul(inv(t), g4), t));
    let mut labels: BTreeMap<usize, BTreeSet<Vec<Mat>>> = BTreeMap::new();   // Gamma(P): = I mod P
    for v in &queue {
        let (h, st) = (mv(v).unwrap(), if v.len() == 3 { &stab_t } else { &stab_e });
        let lab: BTreeSet<Mat> = st.iter().map(|&x| red(mul(h, x))).collect();
        labels.entry(v.len()).or_default().insert(lab.into_iter().collect());
    }
    let glab: BTreeSet<Vec<Mat>> = emover.values().map(|&h| { let mut l = vec![red(h), red(mul(neg, h))]; l.sort(); l.dedup(); l }).collect();
    let rset = |gs: &[Mat]| gs.iter().map(|&g| red(g)).collect::<BTreeSet<Mat>>().len() as i64;   // index of Gamma(P) in PSL(2, Z)
    let (qv, qe, idx) = ((labels[&3].len() + labels[&2].len()) as i64, glab.len() as i64, rset(&boxm) / rset(&[i, neg]));
    let torsion = finite.iter().filter(|(o, _)| **o > 2).flat_map(|(_, l)| l.iter()).filter(|(g, _, _)| red(*g) == i).count();
    println!("Gamma({}) quotient graph: {} vertices, {} edges, rank {}; torsion beyond -I: {}", P, qv, qe, qe - qv + 1, torsion);
    let (ov, ow, oe) = (stab_e.len() as i64 / 2, stab_t.len() as i64 / 2, both.len() as i64 / 2); // stabiliser orders modulo +-I
    let (num, den) = (idx * (ow * oe + ov * oe - ov * ow), ov * ow * oe); // idx x (1/ov + 1/ow - 1/oe)
    println!("Euler characteristic {} x (1/{} + 1/{} - 1/{}) = {}, rank 1 - ({}) = {}", idx, ov, ow, oe, num / den, num / den, 1 - num / den);
    println!("mistake 1, free product Z/4 * Z/6: S^2 = {:?} and U^3 = {:?} coincide", power(s, 2), power(u, 3));
    let flips = act(s, &t0) == t1 && act(s, &t1) == t0;
    println!("mistake 2, triangles-only tree: S swaps t0 and t1 = {}: {}; S fixes a triangle: {}; S^4 = {:?}",
             name(&t1), tf(flips), tf(tv.iter().any(|v| act(s, v) == **v)), power(s, 4));
    let tn: Vec<usize> = (1..5).map(|n| dist[&act(power(t, n), &t0)]).collect();
    println!("mistake 3, infinite <T>: d(t0, T^n.t0) for n = 1..4 = {:?}; fixes a vertex: {}", tn, tf(queue.iter().any(|v| act(t, v) == *v)));
    let om = (-0.5, 3f64.sqrt() / 2.0);           // fixed by U: the centre of t0
    let pts = [mob(u, om), mob(s, (0.0, 1.0)), mob(s, om), mob(t, (0.0, 1.0))];
    let f: Vec<String> = pts.iter().map(|z| format!("({:.6},{:.6})", z.0 + 0.0, z.1)).collect();
    println!("figure, U.omega, S.i, S.omega, T.i = {}", f.join(", "));
    assert!(queue.len() == total && edges.len() == queue.len() - 1);        // a tree, two counts
    assert!(stab_t == cyc(u, 6) && stab_e.len() == 4 && orbits_ok);
    assert!(mats.len() == 2 * words.len() && tree_ok && inside == boxm.len());
    assert!(fixed_ok && counts.iter().map(|c| c.0).collect::<Vec<_>>() == vec![1, 2, 3, 4, 6]
            && kinds == vec![(3, 1, 3), (4, 1, 2), (6, 1, 3)] && torsion == 0 && num % den == 0 && qe - qv + 1 == 1 - num / den);
    assert!(flips && tn == vec![2, 4, 6, 8] && power(s, 2) == neg && power(u, 3) == neg);
    println!("ALL CHECKS PASS");
}

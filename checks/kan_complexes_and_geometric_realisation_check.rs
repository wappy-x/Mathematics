// Kan complexes and geometric realisation -- the same check as the Python, in
// Rust.  No crates.  A small category is a list of arrows (source, target) and a
// rule for composing them.  Its nerve is built simplex by simplex, every horn is
// found by brute force, and that Kan test is set against the groupoid test.
type Simplex = (usize, Vec<usize>);                  // start object, n arrows in a row
type Horn = (Vec<Simplex>, Vec<Simplex>);            // the given faces, and every filler
struct Cat { arrows: Vec<(usize, usize)>, comp: Box<dyn Fn(usize, usize) -> usize>, objs: Vec<usize> }

fn monoid(mul: Vec<Vec<usize>>) -> Cat {             // one object, 0; mul[g][f] is "f, then g"
    Cat { arrows: vec![(0, 0); mul.len()], comp: Box::new(move |g, f| mul[g][f]), objs: vec![0] }
}
fn simplices(c: &Cat, nmax: usize) -> Vec<Vec<Simplex>> {
    let mut xs: Vec<Vec<Simplex>> = vec![c.objs.iter().map(|&x| (x, vec![])).collect()];
    for _ in 1..=nmax {
        let mut next = Vec::new();
        for (x0, a) in xs.last().unwrap() {
            let end = if a.is_empty() { *x0 } else { c.arrows[a[a.len() - 1]].1 };
            for b in 0..c.arrows.len() {
                if c.arrows[b].0 == end { let mut v = a.clone(); v.push(b); next.push((*x0, v)); }
            }
        }
        xs.push(next);
    }
    xs
}
fn face(c: &Cat, s: &Simplex, i: usize) -> Simplex {  // d_i: leave out vertex i
    let (x0, a) = s;
    if i == 0 { return (c.arrows[a[0]].1, a[1..].to_vec()); }
    if i == a.len() { return (*x0, a[..a.len() - 1].to_vec()); }
    let mut v = a[..i - 1].to_vec();
    v.push((c.comp)(a[i], a[i - 1]));
    v.extend_from_slice(&a[i + 1..]);
    (*x0, v)
}
fn horns(c: &Cat, xs: &[Vec<Simplex>], n: usize, k: usize) -> Vec<Horn> {
    let idx: Vec<usize> = (0..=n).filter(|&i| i != k).collect();
    let mut found: Vec<Vec<Simplex>> = vec![vec![]];
    for &i in &idx {                                 // build the tuple one face at a time
        let mut next = Vec::new();
        for t in &found { for y in &xs[n - 1] {
            if (0..t.len()).all(|q| face(c, y, idx[q]) == face(c, &t[q], i - 1)) {
                let mut u = t.clone(); u.push(y.clone()); next.push(u);
            }
        } }
        found = next;
    }
    found.into_iter().map(|h| {
        let fl = xs[n].iter().filter(|s| idx.iter().zip(&h).all(|(&i, y)| face(c, s, i) == *y)).cloned().collect();
        (h, fl)
    }).collect()
}
fn yn(b: bool) -> &'static str { if b { "yes" } else { "no" } }
struct Rep { xs: Vec<Vec<Simplex>>, table: Vec<Vec<Vec<Horn>>>, kan: bool, inner: bool, grpd: bool }
fn report(talk: bool, c: &Cat, nmax: usize) -> Rep {
    let xs = simplices(c, nmax);
    let m = c.arrows.len();
    let ident = |x: usize| (0..m).find(|&f| c.arrows[f] == (x, x)
        && (0..m).filter(|&g| c.arrows[g].1 == x).all(|g| (c.comp)(f, g) == g)).unwrap();
    let grpd = (0..m).all(|f| (0..m).any(|g| c.arrows[g] == (c.arrows[f].1, c.arrows[f].0)
        && (c.comp)(g, f) == ident(c.arrows[f].0) && (c.comp)(f, g) == ident(c.arrows[f].1)));
    let (mut table, mut kan, mut inner) = (vec![vec![]], true, true);
    for n in 1..=nmax {
        let rows: Vec<Vec<Horn>> = (0..=n).map(|k| horns(c, &xs, n, k)).collect();
        let bad: Vec<usize> = rows.iter().map(|r| r.iter().filter(|h| h.1.is_empty()).count()).collect();
        kan = kan && bad.iter().all(|&b| b == 0);
        inner = inner && bad[1..n].iter().all(|&b| b == 0);
        let sizes: Vec<usize> = rows.iter().flatten().map(|h| h.1.len()).collect();
        if talk { println!("  dim {}: horns by k {:?}, unfillable {:?}, fillers of one horn {} to {}", n,
            rows.iter().map(|r| r.len()).collect::<Vec<_>>(), bad, sizes.iter().min().unwrap(), sizes.iter().max().unwrap()); }
        table.push(rows);
    }
    Rep { xs, table, kan, inner, grpd }
}
fn main() {
    let mut reps = Vec::new();
    for (name, mul, words) in [("A, keep and wipe = the monoid ({0, 1}, x)", vec![vec![0, 1], vec![1, 1]], ["keep", "wipe"]),
                               ("B, keep and flip = the group Z/2", vec![vec![0, 1], vec![1, 0]], ["keep", "flip"])] {
        println!("bit register {}", name);
        let r = report(true, &monoid(mul), 4);
        println!("  groupoid by inverse search: {}; Kan by horn search to dim 4: {}; every inner horn fills: {}",
                 yn(r.grpd), yn(r.kan), yn(r.inner));
        let line: Vec<String> = r.table[2][0].iter().map(|(h, fl)| format!("({}, {}) -> [{}]", words[h[1].1[0]],
            words[h[0].1[0]], fl.iter().map(|s| words[s.1[1]]).collect::<Vec<_>>().join(", "))).collect();
        println!("  horns at k = 0 as (f, h), fillers g: {}", line.join("; "));
        reps.push(r);
    }
    let fr = &reps[1];
    let unique = (2..=4).all(|n| fr.table[n].iter().flatten().all(|h| h.1.len() == 1));
    let counted = (2..=4).all(|n| fr.table[n].iter().all(|r| r.len() == fr.xs[n].len() && r.len() == 1 << n));
    let formula = fr.table[2][0].iter().all(|(h, fl)| fl[0].1[1] == (h[0].1[0] + 2 - h[1].1[0]) % 2);
    println!("Z/2, dims 2 to 4: every horn has exactly one filler: {}; horns of each kind = n-simplices = 2^n: {}; filler g = h - f by formula: {}",
             yn(unique), yn(counted), yn(formula));
    let (mut monoids, mut agree, mut groups) = (0, 0, 0);   // every monoid on {0, 1, 2} with 0 as the unit
    for cells in 0..81usize {
        let mut m = vec![vec![0, 1, 2], vec![1, 0, 0], vec![2, 0, 0]];
        m[1][1] = cells % 3; m[1][2] = cells / 3 % 3; m[2][1] = cells / 9 % 3; m[2][2] = cells / 27;
        if (0..27).all(|t| { let (a, b, c) = (t / 9, t / 3 % 3, t % 3); m[m[a][b]][c] == m[a][m[b][c]] }) {
            let r = report(false, &monoid(m), 3);
            monoids += 1; agree += (r.kan == r.grpd) as usize; groups += r.grpd as usize;
        }
    }
    println!("monoids on {{0, 1, 2}} with unit 0, among {} tables: {}; groups among them: {}; Kan to dim 3 exactly when a group: {} of {}",
             3usize.pow(4), monoids, groups, agree, monoids);
    let order: Vec<(usize, usize)> = (0..3).flat_map(|i| (0..3).filter(move |&j| i <= j).map(move |j| (i, j))).collect();
    let o2 = order.clone();                         // the poset 0 < 1 < 2
    let poset = Cat { arrows: order.clone(), objs: vec![0, 1, 2],
        comp: Box::new(move |g, f| o2.iter().position(|&p| p == (o2[f].0, o2[g].1)).unwrap()) };
    println!("nerve of 0 < 1 < 2");
    let pr = report(true, &poset, 3);
    let counts: Vec<usize> = (0..3).map(|n| pr.xs[n].len()).collect();
    let nondeg: Vec<usize> = (0..3).map(|n| pr.xs[n].iter().filter(|s| s.1.iter().all(|&b| order[b].0 != order[b].1)).count()).collect();
    println!("  simplices in dims 0, 1, 2: {:?}; non-degenerate: {:?}; Euler characteristic {}; Kan: {}; edge 0 -> 1: {}, edge 1 -> 0: {}",
             counts, nondeg, nondeg[0] + nondeg[2] - nondeg[1], yn(pr.kan), yn(order.contains(&(0, 1))), yn(order.contains(&(1, 0))));
    let ratios = |t: [f64; 3]| [1usize, 2].map(|i| if t[i] < 1.0 { t[i] / (1.0 - t[i]) } else { 0.0 });  // s is the smaller
    let retract = |t: [f64; 3]| {                   // project from p = (-1, 1, 1), past the missing face
        let s = ratios(t)[0].min(ratios(t)[1]);
        [t[0] + s * (t[0] + 1.0), t[1] + s * (t[1] - 1.0), t[2] + s * (t[2] - 1.0)]
    };
    let grid: Vec<[f64; 3]> = (0..11).flat_map(|i| (0..11 - i).map(move |j|
        [i as f64 / 10.0, j as f64 / 10.0, (10 - i - j) as f64 / 10.0])).collect();
    let lands = grid.iter().map(|&t| retract(t)).all(|r| r[1].min(r[2]) < 1e-12 && r[0] > -1e-12 && (r[0] + r[1] + r[2] - 1.0).abs() < 1e-12);
    let fixed = grid.iter().filter(|t| t[1].min(t[2]) == 0.0).all(|&t| { let r = retract(t); (0..3).all(|i| (r[i] - t[i]).abs() < 1e-12) });
    let q = [0.2, 0.5, 0.3];
    let (rq, rs) = (retract(q), ratios(q));
    println!("retraction of the triangle onto the horn at vertex 0: {} grid points, all land on the horn: {}; horn points fixed: {}",
             grid.len(), yn(lands), yn(fixed));
    println!("  q = ({:.1}, {:.1}, {:.1}), s = min({:.4}, {:.4}) = {:.4}, goes to ({:.4}, {:.4}, {:.4})",
             q[0], q[1], q[2], rs[0], rs[1], rs[0].min(rs[1]), rq[0], rq[1], rq[2]);
    let v = [(60.0, 300.0), (360.0, 300.0), (210.0, 300.0 - 300.0 * 0.8660254037844386)];
    let pt = |t: [f64; 3]| format!("({:.1}, {:.1})", t[0] * v[0].0 + t[1] * v[1].0 + t[2] * v[2].0,
                                   t[0] * v[0].1 + t[1] * v[1].1 + t[2] * v[2].1);
    println!("figure, v0 {} v1 {} v2 {} p {} q {} r(q) {}", pt([1.0, 0.0, 0.0]), pt([0.0, 1.0, 0.0]),
             pt([0.0, 0.0, 1.0]), pt([-1.0, 1.0, 1.0]), pt(q), pt(rq));
    let wr = &reps[0];
    let outer: Vec<usize> = [0, 2].iter().map(|&k| pr.table[2][k].iter().filter(|h| h.1.is_empty()).count()).collect();
    let ins: usize = (1..=4).map(|n| wr.table[n][1..n].iter().map(|r| r.len()).sum::<usize>()).sum();
    println!("mistake 1, inner horns only: keep and wipe fills all {} inner horns to dim 4, yet wipe has no inverse", ins);
    println!("mistake 2, filler read as unique: horn (wipe, wipe) has {} fillers", wr.table[2][0][3].1.len());
    println!("mistake 3, nerve of 0 < 1 < 2 read as Kan: outer 2-horns with no filler, k = 0: {}, k = 2: {}", outer[0], outer[1]);
    assert!(agree == monoids && monoids == 11 && groups == 1);                   // horn search = inverse search
    assert!(!wr.kan && wr.inner && reps[1].kan && reps[1].grpd && ins == 68);
    assert!(wr.table[4].iter().flatten().all(|h| !h.1.is_empty()) && pr.table[3].iter().flatten().all(|h| !h.1.is_empty())
        && pr.table[2][1].iter().all(|h| !h.1.is_empty()));
    assert!(wr.table[2][0].iter().map(|h| h.1.len()).collect::<Vec<_>>() == vec![1, 0, 1, 2]);   // only (wipe, keep) fails
    assert!(unique && counted && formula);                                       // Z/2: 2^n horns, one filler each
    assert!(counts == vec![3, 6, 10] && nondeg == vec![3, 3, 1] && !pr.kan && !pr.grpd && outer == vec![4, 4]);
    assert!(lands && fixed && (rs[0].min(rs[1]) - 3.0 / 7.0).abs() < 1e-12 && (rq[0] - 5.0 / 7.0).abs() < 1e-12
        && (rq[1] - 2.0 / 7.0).abs() < 1e-12);
    println!("ALL CHECKS PASS");
}

// Model categories -- the same check as the Python, in Rust.  No crates.
// Chain complexes of abelian groups in degrees 0 and up.  X = Z/2 in degree 0
// is not cofibrant; its replacement is QX = (Z --x2--> Z) in degrees 1 and 0,
// with q = reduce mod 2.  Arrows in the homotopy category from Z/m to Z/n[1]
// are counted four ways.
use std::collections::HashSet;

const B: i64 = 5; // integers searched: -5..5

fn yn(claim: bool) -> &'static str { if claim { "yes" } else { "no" } }

fn classes(values: &[i64], moves: &[i64], n: i64) -> usize { // orbits of c under c -> c + move mod n
    let mut seen: HashSet<i64> = HashSet::new();
    let mut count = 0;
    for &c in values {
        if !seen.contains(&c) {
            count += 1;
            for &t in moves { seen.insert((c + t).rem_euclid(n)); }
        }
    }
    count
}

fn hom(a: i64, b: i64) -> Vec<i64> { // maps Z/a -> Z/b, as the image c of 1;
    (0..b).filter(|c| a * c % b == 0).collect() // a = 0 is Z, b = 1 the zero group
}

fn homotopy_road(m: i64, n: i64) -> usize { // chain maps QX_m -> Z/n[1], up to homotopy
    let maps = hom(0, n); // f_1(1) = c, any c; f_0 = 0 is forced
    let moves: Vec<i64> = (0..n).map(|t| m * t).collect(); // h_0(1) = t moves c by m t
    classes(&maps, &moves, n)
}

fn injective_road(m: i64, n: i64) -> usize { // target replaced: Z/n -> Q/Z --xn--> Q/Z
    let d = 12;
    let hom_q = hom(m, d); // maps Z/m -> Q/Z, as k/D
    let hit: HashSet<i64> = hom_q.iter().map(|k| n * k % d).collect(); // image of xn
    hom_q.len() / hit.len()
}

fn tuples(base: i64, len: usize) -> Vec<Vec<i64>> { // every tuple of len digits 0..base-1
    let mut out = vec![vec![]];
    for _ in 0..len {
        out = out.iter().flat_map(|t| (0..base).map(move |v| { let mut u = t.clone(); u.push(v); u })).collect();
    }
    out
}

fn extension_road(m: i64, n: i64) -> (usize, usize, usize) { // symmetric 2-cocycles mod coboundaries
    let mu = m as usize;
    let cells: Vec<(usize, usize)> = (1..mu).flat_map(|a| (1..mu).map(move |b| (a, b))).collect();
    let mut cocycles = 0;
    for vals in tuples(n, cells.len()) {
        let mut f = vec![vec![0i64; mu]; mu];
        for (i, &(a, b)) in cells.iter().enumerate() { f[a][b] = vals[i]; }
        let ok = (0..mu).all(|a| (0..mu).all(|b| (0..mu).all(|c| f[a][b] == f[b][a]
            && (f[a][b] + f[(a + b) % mu][c] - f[b][c] - f[a][(b + c) % mu]).rem_euclid(n) == 0)));
        if ok { cocycles += 1; }
    }
    let mut bounds: HashSet<Vec<i64>> = HashSet::new();
    for rest in tuples(n, mu - 1) {
        let mut g = vec![0i64];
        g.extend(rest);
        bounds.insert(cells.iter().map(|&(a, b)| (g[a] + g[b] - g[(a + b) % mu]).rem_euclid(n)).collect());
    }
    (cocycles, bounds.len(), cocycles / bounds.len())
}

fn gcd(mut a: i64, mut b: i64) -> i64 { // Euclid, the textbook value of Ext^1(Z/m, Z/n)
    while b != 0 { (a, b) = (b, a % b) }
    a
}

fn main() {
    let ints: Vec<i64> = (-B..=B).collect();
    // the replacement: q is onto in each degree (degree 1 of Z/2 is 0), and a quasi-iso
    let (onto1, onto0) = (true, (0..2).all(|r| ints.iter().any(|x| x.rem_euclid(2) == r)));
    let h1: Vec<i64> = ints.iter().copied().filter(|x| 2 * x == 0).collect();
    let cone = ints.iter().filter(|&&x| -2 * x == 0).all(|&x| x == 0) // Cone(q): Z -> Z -> Z/2
        && ints.iter().filter(|&&x| x.rem_euclid(2) == 0).all(|&x| ints.iter().any(|y| -2 * y == x))
        && onto0; // exact in degrees 2, 1 and 0
    println!("cofibrant replacement QX: Z --x2--> Z in degrees 1 and 0; q reduces mod 2");
    println!("q onto in degree 1: {}; in degree 0: {}", yn(onto1), yn(onto0));
    println!("H_1(QX), integers x in -{}..{} with 2x = 0: {:?}", B, B, h1);
    println!("cone of q exact in degrees 2, 1 and 0, so q is a quasi-isomorphism: {}", yn(cone));
    // lifting: every map QX -> Z/2 lifts through q to a chain map QX -> QX
    let lifts: Vec<bool> = (0..2).map(|c| ints.iter().any(|a| ints.iter()
        .any(|b| 2 * a == 2 * b && b.rem_euclid(2) == c))).collect();
    println!("lifting: maps QX -> Z/2: {}; each lifts through q: {}", lifts.len(), yn(lifts.iter().all(|&l| l)));
    // Z/2 is not cofibrant: chain maps Z/2 -> QX send 1 to k with k + k = 0
    let back: Vec<i64> = ints.iter().copied().filter(|k| 2 * k == 0).collect();
    let id_lifts: Vec<i64> = back.iter().copied().filter(|k| k.rem_euclid(2) == 1).collect();
    println!("chain maps Z/2 -> QX: {}; lifts of the identity of Z/2 through q: {}", back.len(), id_lifts.len());
    let naive_maps: Vec<(i64, i64)> = hom(1, 2).iter() // degrees 1 and 0
        .flat_map(|&f1| hom(2, 1).into_iter().map(move |f0| (f1, f0))).collect();
    let f1s: Vec<i64> = naive_maps.iter().map(|p| p.0).collect();
    let naive_moves: Vec<i64> = hom(2, 2).iter().map(|h| 0 * h).collect(); // h_0 meets d = 0
    let naive = classes(&f1s, &naive_moves, 2);
    println!("chain maps Z/2 -> Z/2[1]: {}; up to homotopy: {}", naive_maps.len(), naive);
    println!("chain maps QX -> Z/2[1]: {}; up to homotopy: {}", hom(0, 2).len(), homotopy_road(2, 2));
    let (cz, bz, ez) = extension_road(2, 2);
    println!("extensions of Z/2 by Z/2: cocycles {}, coboundaries {}, classes {}", cz, bz, ez);
    println!("m n | homotopy classes | injective road | extensions | gcd");
    let mut rows: Vec<(usize, usize, usize, usize)> = Vec::new();
    for m in [2i64, 3, 4] {
        for n in [2i64, 3, 4] {
            let row = (homotopy_road(m, n), injective_road(m, n), extension_road(m, n).2, gcd(m, n) as usize);
            rows.push(row);
            println!("{} {} | {} | {} | {} | {}", m, n, row.0, row.1, row.2, row.3);
        }
    }
    // mistake 2: chain maps QX -> QX are (a, b) with 2a = 2b; homotopy moves both by 2h
    let ends: Vec<(i64, i64)> = ints.iter().flat_map(|&a| ints.iter().map(move |&b| (a, b)))
        .filter(|&(a, b)| 2 * a == 2 * b).collect();
    let mut reps: Vec<i64> = Vec::new(); // a ~ a' when a - a' = 2h for an integer h
    for &(a, _) in &ends {
        if !reps.iter().any(|r| ints.iter().any(|h| a - r == 2 * h)) { reps.push(a); }
    }
    let end_classes = reps.len();
    println!("mistake 1, source not replaced: {} class, against {}", naive, homotopy_road(2, 2));
    println!("mistake 2, homotopy forgotten: chain maps QX -> QX with entries in -{}..{}: {}; up to homotopy: {}",
             B, B, ends.len(), end_classes);
    println!("mistake 3, 0 -> Z/2 taken as a cofibration: lifts of the identity: {}", id_lifts.len());
    assert!(cone && h1 == vec![0] && lifts.iter().all(|&l| l)); // q: trivial fibration
    assert!(id_lifts.is_empty() && naive == 1 && naive_maps.len() == 1); // Z/2 is not cofibrant
    assert!(rows.iter().all(|r| r.0 == r.1 && r.1 == r.2 && r.2 == r.3)); // four roads agree
    assert!(homotopy_road(2, 2) == 2 && (cz, bz, ez) == (2, 1, 2));
    assert!(ends.len() as i64 == 2 * B + 1 && end_classes as i64 == gcd(2, 2));
    println!("ALL CHECKS PASS");
}

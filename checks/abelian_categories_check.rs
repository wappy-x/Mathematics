// Abelian categories, checked by brute force: kernels, cokernels, and the image computed two ways.
// Three categories: modules over R = F2[x]/(x^2); free abelian groups; filtered vector spaces over F2.
// A vector over F2 is a bitmask; a linear map is the list of images of the basis vectors.
use std::collections::BTreeSet;

fn apply(f: &[u32], mut v: u32) -> u32 {
    let (mut out, mut i) = (0, 0);
    while v != 0 {
        if v & 1 == 1 { out ^= f[i]; }
        v >>= 1;
        i += 1;
    }
    out
}

fn rank(vecs: &[u32]) -> usize { // Gaussian elimination over F2: road 2 for every size
    let (mut rows, mut r) = (vecs.to_vec(), 0);
    for bit in 0..8 {
        let piv = match (r..rows.len()).find(|&i| rows[i] >> bit & 1 == 1) { Some(p) => p, None => continue };
        rows.swap(r, piv);
        for i in 0..rows.len() {
            if i != r && rows[i] >> bit & 1 == 1 { rows[i] ^= rows[r]; }
        }
        r += 1;
    }
    r
}

fn linear_maps(n: usize, m: usize) -> Vec<Vec<u32>> {
    let mut out = vec![vec![]];
    for _ in 0..n {
        out = out.iter().flat_map(|f| (0..1u32 << m).map(move |x| { let mut g = f.clone(); g.push(x); g })).collect();
    }
    out
}

// road 1: build coim = A/ker, send each class [a] to f(a); count what goes wrong
fn compare(f: &[u32], n: usize) -> (usize, usize, usize, bool) {
    let all: Vec<u32> = (0..1u32 << n).collect();
    let ker: Vec<u32> = all.iter().copied().filter(|&v| apply(f, v) == 0).collect();
    let classes: BTreeSet<BTreeSet<u32>> = all.iter().map(|&v| ker.iter().map(|&k| v ^ k).collect()).collect();
    let values: Vec<BTreeSet<u32>> = classes.iter().map(|c| c.iter().map(|&v| apply(f, v)).collect()).collect();
    let well_defined = values.iter().all(|s| s.len() == 1);
    let im: BTreeSet<u32> = all.iter().map(|&v| apply(f, v)).collect();
    let mins: BTreeSet<u32> = values.iter().map(|s| *s.iter().next().unwrap()).collect();
    let bijective = well_defined && mins.len() == classes.len() && classes.len() == im.len();
    (ker.len(), classes.len(), im.len(), bijective)
}

type Module = (usize, Vec<u32>);
fn r_linear(f: &[u32], a: &Module, b: &Module) -> bool { (0..a.0).all(|i| apply(f, a.1[i]) == apply(&b.1, f[i])) }
fn hom(a: &Module, b: &Module) -> Vec<Vec<u32>> { linear_maps(a.0, b.0).into_iter().filter(|f| r_linear(f, a, b)).collect() }

type Obj = (usize, BTreeSet<u32>);
fn subspaces(n: usize) -> Vec<BTreeSet<u32>> {
    let mut set: BTreeSet<BTreeSet<u32>> = BTreeSet::new();
    for k in 0..=n {
        for g in linear_maps(k, n) { set.insert((0..1u32 << k).map(|v| apply(&g, v)).collect()); }
    }
    let mut v: Vec<BTreeSet<u32>> = set.into_iter().collect();
    v.sort_by_key(|s| s.len());
    v
}
fn fhom(a: &Obj, b: &Obj) -> Vec<Vec<u32>> {
    linear_maps(a.0, b.0).into_iter().filter(|f| a.1.iter().all(|&v| b.1.contains(&apply(f, v)))).collect()
}
fn dims_ok(f: &[u32], a: &Obj, b: &Obj) -> bool { // road 1: comparison is iso exactly when f(F) fills F' meet im f
    let im: BTreeSet<u32> = (0..1u32 << a.0).map(|v| apply(f, v)).collect();
    let ff: BTreeSet<u32> = a.1.iter().map(|&v| apply(f, v)).collect();
    ff.len() == b.1.intersection(&im).count()
}
fn preimage_ok(f: &[u32], a: &Obj, b: &Obj) -> bool { // road 2, in the source: everything f sends into F' is in F + ker f
    let ker: Vec<u32> = (0..1u32 << a.0).filter(|&v| apply(f, v) == 0).collect();
    let sum: BTreeSet<u32> = a.1.iter().flat_map(|&u| ker.iter().map(move |&k| u ^ k)).collect();
    (0..1u32 << a.0).filter(|&v| b.1.contains(&apply(f, v))).all(|v| sum.contains(&v))
}

fn main() {
    // ---- 1. modules over R = F2[x]/(x^2): a module is (dimension over F2, what x does to each basis vector)
    let mods: Vec<Module> = vec![(1, vec![0]), (2, vec![2, 0]), (3, vec![2, 0, 0])];
    let (mut total, mut good) = (0, 0);
    for a in &mods {
        for b in &mods {
            for f in hom(a, b) {
                let (k, _c, i, ok) = compare(&f, a.0);
                let r = rank(&f);
                assert_eq!((k, i), (1 << (a.0 - r), 1 << r), "brute-force sizes against Gaussian elimination");
                total += 1;
                good += ok as usize;
            }
        }
    }
    println!("modules: R-linear maps among F2, R, R+F2: {}; image both ways agrees for {}", total, good);
    let names = ["F2", "R", "R+F2"];
    let pairs: Vec<String> = (0..3).flat_map(|x| (0..3).map(move |y| (x, y)))
        .map(|(x, y)| format!("{}->{} {}", names[x], names[y], hom(&mods[x], &mods[y]).len())).collect();
    println!("  arrows by pair: {}", pairs.join(", "));
    println!("  members: {}", (0..3).map(|x| format!("|{}| = {}", names[x], 1 << mods[x].0)).collect::<Vec<_>>().join(", "));
    assert_eq!(good, total);
    let (k, c, i, ok) = compare(&[2, 0], 2); // times x on R: 1 -> x, x -> 0
    let cap = |b: bool| if b { "True" } else { "False" };
    println!("times x on R: |ker| = {}, |coim| = {}, |im| = {}, comparison bijective: {}", k, c, i, cap(ok));
    let (r_mod, f_mod, k_mod) = (&mods[1], &mods[2], &mods[0]);
    let (hrf, hfr) = (hom(r_mod, f_mod), hom(f_mod, r_mod));
    let comp: Vec<Vec<u32>> = hrf.iter().flat_map(|f| hfr.iter().map(move |g| f.iter().map(|&v| apply(g, v)).collect::<Vec<u32>>())).collect();
    let sums: Vec<Vec<u32>> = hrf.iter().flat_map(|f| hrf.iter().map(move |f2| f.iter().zip(f2).map(|(u, w)| u ^ w).collect::<Vec<u32>>())).collect();
    let closed = comp.iter().all(|h| r_linear(h, r_mod, r_mod)) && sums.iter().all(|h| r_linear(h, r_mod, f_mod));
    let corners: Vec<usize> = [r_mod, k_mod].iter().flat_map(|&s| [r_mod, k_mod].map(|t| hom(s, t).len())).collect();
    let (i1, i2, p1, p2) = ([1u32, 2], [4u32], [1u32, 2, 0], [0u32, 0, 1]);
    let idsum = (0..8).all(|v| apply(&i1, apply(&p1, v)) ^ apply(&i2, apply(&p2, v)) == v);
    println!("additive: {} composites and {} sums of R-linear maps are R-linear: {}", comp.len(), sums.len(), cap(closed));
    println!("  biproduct: |Hom(R+F2, R+F2)| = {} = {}; i1 p1 + i2 p2 = identity: {}", hom(f_mod, f_mod).len(),
             corners.iter().map(|c| c.to_string()).collect::<Vec<_>>().join(" * "), cap(idsum));
    assert!(closed, "composites and sums tested against what x does");
    assert_eq!(hom(f_mod, f_mod).len(), corners.iter().product::<usize>(), "Hom of a biproduct against its corners");
    assert!(idsum, "i1 p1 + i2 p2 against the identity");

    // ---- 2. finitely generated free abelian groups Z^m, maps = integer matrices; times n on Z
    const W: i64 = 12;
    for n in [2i64, 3] {
        let win: Vec<i64> = (-W..=W).collect();
        let mut killed = 0;
        for &x in &win { if x != 0 && n * x == 0 { killed += 1; } }
        for &x in &win { for &y in &win { if (x, y) != (0, 0) && n * x == 0 && n * y == 0 { killed += 1; } } }
        let mono = win.iter().all(|&a| win.iter().all(|&b| n * a != n * b || a == b));
        let ab_cok = win.iter().map(|&v| v.rem_euclid(n)).collect::<BTreeSet<i64>>().len() as i64;
        let inv = win.iter().filter(|&&h| n * h == 1).count();
        println!("free groups, times {} on Z: nonzero maps out of Z it kills: {}, so cokernel 0 and epi; mono: {}; inverses: {}",
                 n, killed, cap(mono), inv);
        println!("  coim = Z, im = Z, comparison = times {}; the cokernel among all abelian groups, Z/{}, has {} members", n, n, ab_cok);
        assert!((killed, mono, ab_cok, inv) == (0, true, n, 0), "window search against the torsion argument");
    }
    println!("members killed by 2: Z/2 has {}, Z (window) has {}",
             (0..2).filter(|v| 2 * v % 2 == 0).count(), (-W..=W).filter(|v| 2 * v == 0).count());

    // ---- 3. filtered vector spaces over F2: (V, F) with F a subspace; maps send F into F'
    let mut objs: Vec<Obj> = vec![];
    for n in 0..3 { for s in subspaces(n) { objs.push((n, s)); } }
    let (mut nmaps, mut nbij, mut nbad_bij, mut nbad) = (0, 0, 0, 0);
    for a in &objs {
        for b in &objs {
            for f in fhom(a, b) {
                nmaps += 1;
                if !dims_ok(&f, a, b) { nbad += 1; }
                assert_eq!(dims_ok(&f, a, b), preimage_ok(&f, a, b), "target test against source test");
                if a.0 == b.0 && rank(&f) == a.0 { // zero kernel and zero cokernel
                    nbij += 1;
                    let inv = fhom(b, a).into_iter()
                        .filter(|g| (0..1u32 << a.0).all(|v| apply(g, apply(&f, v)) == v)).count();
                    assert_eq!(inv == 1, dims_ok(&f, a, b), "inverse search against the dimension test");
                    if inv == 0 { nbad_bij += 1; }
                }
            }
        }
    }
    println!("filtered: {} objects of dimension <= {}, {} maps, comparison fails for {}", objs.len(), objs.iter().map(|o| o.0).max().unwrap(), nmaps, nbad);
    println!("  zero kernel and zero cokernel: {} maps; no inverse for {}", nbij, nbad_bij);
    let a: Obj = (1, [0u32].into_iter().collect());
    let b: Obj = (1, [0u32, 1].into_iter().collect());
    let back = fhom(&b, &a);
    let inv = back.iter().filter(|g| apply(g, 1) == 1).count();
    let ff: BTreeSet<u32> = a.1.iter().map(|&v| apply(&[1], v)).collect();
    println!("identity (k, 0) -> (k, k): |ker| = {}, |coker| = {}, |f(F)| = {}, |F' meet im| = {}, maps back: {}, inverses: {}",
             (0..2u32).filter(|&v| apply(&[1], v) == 0).count(), 1 << (1 - rank(&[1])), ff.len(), b.1.len(), back.len(), inv);
    assert!(!dims_ok(&[1], &a, &b) && inv == 0 && objs.len() == 8);
    println!("ALL CHECKS PASS");
}

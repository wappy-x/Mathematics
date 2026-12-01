// Triangulated categories -- the check behind the card.  std only, no crates.
// Every group is cyclic, Z/n, with n = 0 meaning Z, searched on the window [-W, W].
// Hom(Z/t, B[i]) is read off the resolution 0 -> Z -t-> Z -> Z/t -> 0: it is H^i of [B -t-> B].
use std::collections::BTreeSet;
const W: i64 = 40;

fn elems(n: i64, w: i64) -> Vec<i64> { if n > 0 { (0..n).collect() } else { (-w..=w).collect() } }
fn red(n: i64, x: i64) -> i64 { if n > 0 { x.rem_euclid(n) } else { x } }
fn ker(t: i64, n: i64) -> Vec<i64> { elems(n, W).into_iter().filter(|&x| red(n, t * x) == 0).collect() }
fn cls(t: i64, n: i64, x: i64) -> i64 {
    elems(n, W).iter().map(|&y| red(n, x + t * y)).filter(|&v| v >= 0).min().unwrap()
}
fn coker(t: i64, n: i64) -> Vec<i64> {
    elems(n, W).iter().map(|&x| cls(t, n, x)).collect::<BTreeSet<_>>().into_iter().collect()
}
fn terms(t: i64, m: i64) -> Vec<Vec<i64>> {
    vec![ker(t, 0), ker(t, 0), ker(t, m), coker(t, 0), coker(t, 0), coker(t, m), vec![0]]
}
fn apply(k: usize, x: i64, t: i64, m: i64) -> i64 {
    match k {
        0 => m * x,
        1 => red(m, x),
        // the connecting map, by the snake chase: lift, apply t, pull back along "times m"
        2 => cls(t, 0, *elems(0, W).iter().find(|&&p| m * p == t * x).unwrap()),
        3 => cls(t, 0, m * x),
        4 => cls(t, m, x),
        _ => 0,
    }
}
fn exact_at(t: i64, m: i64, k: usize) -> bool {
    let tt = terms(t, m);
    assert!(tt[k].iter().all(|&x| tt[k + 1].contains(&apply(k, x, t, m))));
    let im: BTreeSet<i64> = tt[k - 1].iter().map(|&x| apply(k - 1, x, t, m)).collect();
    let kr: BTreeSet<i64> = tt[k].iter().copied().filter(|&x| apply(k, x, t, m) == 0).collect();
    im == kr
}
fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a } else { gcd(b, a % b) } }
fn alt(sizes: &[usize]) -> String {
    let (mut a, mut b) = (1i64, 1i64);
    for (i, &s) in sizes.iter().enumerate() { if i % 2 == 0 { a *= s as i64 } else { b *= s as i64 } }
    let g = gcd(a, b);
    format!("{}/{}", a / g, b / g)
}
fn yn(b: bool) -> &'static str { if b { "yes" } else { "no" } }
// road 2: Yoneda.  f = [f(0,0), f(0,1), f(1,0), f(1,1)], a 2-cocycle Z/2 x Z/2 -> Z/n
fn is_cocycle(n: i64, f: &[i64; 4]) -> bool {
    let ff = |a: usize, b: usize| f[2 * a + b];
    if ff(0, 1) != ff(1, 0) { return false; }
    for a in 0..2 { for b in 0..2 { for c in 0..2 {
        if red(n, ff(a, b) + ff((a + b) % 2, c) - ff(b, c) - ff(a, (b + c) % 2)) != 0 { return false; }
    } } }
    true
}
fn is_cob(n: i64, f: &[i64; 4], w: i64) -> bool {
    let target: Vec<i64> = f.iter().map(|&v| red(n, v)).collect();
    for &h0 in &elems(n, w) { for &h1 in &elems(n, w) {
        let h = [h0, h1];
        let c: Vec<i64> = (0..4).map(|i| { let (a, b) = (i / 2, i % 2); red(n, h[a] + h[b] - h[(a + b) % 2]) }).collect();
        if c == target { return true; }
    } }
    false
}
fn ext_classes(n: i64, w: i64) -> usize {
    let e = elems(n, w);
    let mut reps: Vec<[i64; 4]> = vec![];
    for &a in &e { for &b in &e { for &c in &e { for &d in &e {
        let f = [a, b, c, d];
        if is_cocycle(n, &f) && !reps.iter().any(|r| is_cob(n, &[a - r[0], b - r[1], c - r[2], d - r[3]], 2 * w + 2)) {
            reps.push(f);
        }
    } } } }
    reps.len()
}
fn max_order(n: i64, f: &[i64; 4]) -> i64 { // E = B x Z/2, (b,a)+(b',a') = (b+b'+f(a,a'), a+a')
    let add = |p: (i64, usize), q: (i64, usize)| (red(n, p.0 + q.0 + f[2 * p.1 + q.1]), (p.1 + q.1) % 2);
    let mut best = 0;
    for b in 0..n { for a in 0..2 {
        let g = (b, a);
        let (mut k, mut s) = (1, g);
        while s != (0, 0) { s = add(s, g); k += 1; }
        best = best.max(k);
    } }
    best
}

fn main() {
    let (t, m) = (2, 2);
    let tt = terms(t, m);
    let sizes: Vec<usize> = tt.iter().map(|x| x.len()).collect();
    println!("road 1, Hom(Z/2,-) on Z -2-> Z -> Z/2 -> Z[1]");
    let names = ["Hom(Z/2,Z)", "Hom(Z/2,Z)", "Hom(Z/2,Z/2)", "Ext1(Z/2,Z)", "Ext1(Z/2,Z)", "Ext1(Z/2,Z/2)", "Ext2(Z/2,Z)"];
    for (nm, s) in names.iter().zip(&sizes) { println!("  {:<14} {} element(s)", nm, s); }
    println!("  maps on the class 1: delta -> {}, times 2 -> {}, mod 2 -> {}", apply(2, 1, t, m), apply(3, 1, t, m), apply(4, 1, t, m));
    let ex: Vec<bool> = (1..6).map(|k| exact_at(t, m, k)).collect();
    println!("  exact at places 1-5: {}; sizes, alternating product: {}", ex.iter().map(|&e| yn(e)).collect::<Vec<_>>().join(" "), alt(&sizes));
    assert!(sizes == vec![1, 1, 2, 2, 2, 2, 1] && ex.iter().all(|&e| e) && alt(&sizes) == "1/1");
    assert!(apply(2, 1, t, m) == 1 && apply(3, 1, t, m) == 0 && apply(4, 1, t, m) == 1);

    let (rz, r2) = (ext_classes(0, 2), ext_classes(2, 1));
    let s = |a: i64| a; // section of Z -> Z/2 for the extension Z -2-> Z
    let mut yon = [0i64; 4];
    for i in 0..4 { let (a, b) = ((i / 2) as i64, (i % 2) as i64); yon[i] = (s(a) + s(b) - s((a + b) % 2)) / 2; }
    let yon2 = yon.map(|v| 2 * v);
    let yonm = yon.map(|v| v % 2);
    let homs = (0..4usize).filter(|&i| { let h = [(i / 2) as i64, (i % 2) as i64]; (0..4usize).all(|j| { let (a, b) = (j / 2, j % 2); (h[(a + b) % 2] - h[a] - h[b]).rem_euclid(2) == 0 }) }).count();
    println!("road 2, Yoneda: extension classes in Ext1(Z/2,Z): {}, in Ext1(Z/2,Z/2): {}", rz, r2);
    println!("  additive maps Z/2 -> Z/2 among all 4 functions: {}", homs);
    println!("  delta(id) = Z -2-> Z -> Z/2, cocycle {:?}, split: {}", yon, yn(is_cob(0, &yon, 3)));
    println!("  pushed along times 2: cocycle {:?}, split: {}", yon2, yn(is_cob(0, &yon2, 3)));
    println!("  pushed along mod 2: split: {}, largest order in E: {} (split E: {})", yn(is_cob(2, &yon, 1)), max_order(2, &yonm), max_order(2, &[0; 4]));
    assert!(is_cocycle(0, &yon) && rz == sizes[3] && r2 == sizes[5] && homs == sizes[2]);
    assert!(!is_cob(0, &yon, 3) && is_cob(0, &yon2, 3) && !is_cob(2, &yon, 1));
    assert!(max_order(2, &yonm) == 4 && max_order(2, &[0; 4]) == 2);

    // octahedral axiom on Z -2-> Z -3-> Z: cones Z/2, Z/3, Z/6, and the new triangle Z/2 -> Z/6 -> Z/3
    let (c2, c3, c6) = (coker(2, 0), coker(3, 0), coker(6, 0));
    let u = |x: i64| cls(6, 0, 3 * x); // cone(x2) -> cone(x6): induced by "times 3"
    let v = |x: i64| cls(3, 0, x);     // cone(x6) -> cone(x3): induced by the identity
    let well = elems(0, W).iter().all(|&x| u(cls(2, 0, x)) == cls(6, 0, 3 * x) && v(cls(6, 0, x)) == cls(3, 0, x));
    let imu: BTreeSet<i64> = c2.iter().map(|&x| u(x)).collect();
    let imv: BTreeSet<i64> = c6.iter().map(|&x| v(x)).collect();
    let kerv: BTreeSet<i64> = c6.iter().copied().filter(|&x| v(x) == 0).collect();
    let oct_ex = imu.len() == c2.len() && imv == c3.iter().copied().collect() && imu == kerv;
    let crt = c6.iter().map(|&x| (x % 2, x % 3)).collect::<BTreeSet<_>>().len();
    let ext32 = coker(3, 2).len(); // Ext1(Z/3, Z/2): where the third map lives
    println!("octahedron: cone sizes {}, {}, {}; u = {:?}, v = {:?}", c2.len(), c3.len(), c6.len(),
             c2.iter().map(|&x| u(x)).collect::<Vec<_>>(), c6.iter().map(|&x| v(x)).collect::<Vec<_>>());
    println!("  well defined: {}; 0 -> Z/2 -> Z/6 -> Z/3 -> 0 exact: {}", yn(well), yn(oct_ex));
    println!("  |Ext1(Z/3,Z/2)| = {}, so the third map is 0; pairs (x mod 2, x mod 3): {}", ext32, crt);
    let mut oz = vec![ker(2, 2).len(), ker(2, 6).len(), ker(2, 3).len(), coker(2, 2).len(), coker(2, 6).len(), coker(2, 3).len()];
    let shown = format!("{:?}", oz);
    oz.push(1);
    println!("  Hom(Z/2,-) on Z/2 -> Z/6 -> Z/3: sizes {}, alternating product: {}", shown, alt(&oz));
    assert!((c2.len(), c3.len(), c6.len()) == (2, 3, 6) && well && oct_ex && ext32 == 1 && crt == 6);
    assert!(alt(&oz) == "1/1");

    // what breaks
    let fill = coker(2, 0).iter().filter(|&&c| elems(0, W).iter().all(|&a| elems(0, W).iter().all(|&b|
        c * a.rem_euclid(2) * b.rem_euclid(2) == -c * (a.div_euclid(2) + b.div_euclid(2) - (a + b).div_euclid(2))))).count();
    let order4 = (1..9).find(|&k| cls(4, 0, k) == 0).unwrap();
    println!("breaks: Hom only, sizes 1, 1, 2 then 0, alternating product: {}", alt(&sizes[..3]));
    let img1: BTreeSet<i64> = tt[1].iter().map(|&x| apply(1, x, t, m)).collect(); // third arrow 0: kernel is all of Hom(Z/2,Z/2)
    println!("breaks: third arrow 0: at Hom(Z/2,Z/2) the kernel has {} elements, the image {}", tt[2].len(), img1.len());
    println!("breaks: cone of 0: Z/2 -> Z/2 read as its cokernel: Hom(Z/2,-) has {} elements, true {}",
             ker(2, 2).len(), ker(2, 2).len() * coker(2, 2).len());
    println!("breaks: fill-ins of the zero square into 0 -> Z[1] -> Z[1] -> 0: {}", fill);
    println!("breaks: cone of times 4 (times 2, twice): order of 1 is {}; in Z/2 + Z/2 it is at most 2", order4);
    assert!(alt(&sizes[..3]) == "2/1" && tt[2].len() == 2 && img1.len() == 1 && fill == 2 && order4 == 4);

    // try changing
    for (t2, m2) in [(2, 3), (4, 2), (3, 2)] {
        let s2: Vec<usize> = terms(t2, m2).iter().map(|x| x.len()).collect();
        assert!((1..6).all(|k| exact_at(t2, m2, k)) && alt(&s2) == "1/1");
        let img: BTreeSet<i64> = terms(t2, m2)[2].iter().map(|&x| apply(2, x, t2, m2)).collect();
        println!("try: Hom(Z/{},-) on Z -{}-> Z -> Z/{}: sizes {:?}, image of delta {:?}", t2, m2, m2, s2, img.into_iter().collect::<Vec<_>>());
    }
    println!("ALL CHECKS PASS");
}

// Two-sided ideals, simple rings and primitive ideals -- the same check as the Python,
// in Rust.  No crates.  Matrices are 2 by 2 arrays of rows.  Exact over Q and Z, brute
// force over F_3, where a subspace is a 128-bit mask of its members' base-3 codes.
type M = [[i64; 2]; 2];

#[derive(Clone, Copy, PartialEq, Debug)]
struct Fr { n: i128, d: i128 }                   // a fraction in lowest terms, d > 0
fn gcd(a: i128, b: i128) -> i128 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn fr(n: i128, d: i128) -> Fr { let g = gcd(n, d) * d.signum(); Fr { n: n / g, d: d / g } }
fn fadd(a: Fr, b: Fr) -> Fr {
    fr(a.n.checked_mul(b.d).unwrap() + b.n.checked_mul(a.d).unwrap(), a.d.checked_mul(b.d).unwrap())
}
fn fmul(a: Fr, b: Fr) -> Fr { fr(a.n.checked_mul(b.n).unwrap(), a.d.checked_mul(b.d).unwrap()) }
type Q = [[Fr; 2]; 2];
fn qmul(a: &Q, b: &Q) -> Q {
    let mut c = [[fr(0, 1); 2]; 2]; for i in 0..2 { for j in 0..2 { for k in 0..2 { c[i][j] = fadd(c[i][j], fmul(a[i][k], b[k][j])) } } }
    c
}
fn show(m: &Q) -> String {
    let s = |x: Fr| if x.d == 1 { format!("{}", x.n) } else { format!("{}/{}", x.n, x.d) };
    format!("[[{}, {}], [{}, {}]]", s(m[0][0]), s(m[0][1]), s(m[1][0]), s(m[1][1]))
}

fn mul(a: &M, b: &M, p: i64) -> M {
    let mut c = [[0; 2]; 2];
    for i in 0..2 { for j in 0..2 { c[i][j] = a[i][0] * b[0][j] + a[i][1] * b[1][j];
        if p > 0 { c[i][j] = c[i][j].rem_euclid(p) } } }
    c
}
fn add(ms: &[M]) -> M {
    let mut c = [[0; 2]; 2]; for m in ms { for i in 0..2 { for j in 0..2 { c[i][j] += m[i][j] } } }; c
}
fn e(i: usize, j: usize) -> M { let mut m = [[0; 2]; 2]; m[i - 1][j - 1] = 1; m }   // matrix unit
fn app(a: &M, v: (i64, i64)) -> (i64, i64) { (a[0][0] * v.0 + a[0][1] * v.1, a[1][0] * v.0 + a[1][1] * v.1) }
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn flat(a: &M) -> Vec<i64> { vec![a[0][0], a[0][1], a[1][0], a[1][1]] }

fn lattice_index(vecs: Vec<Vec<i64>>) -> i64 {   // Hermite reduction over Z: index of the span in Z^4
    let (mut rows, mut idx) = (vecs, 1);
    for c in 0..4 {
        loop {
            let nz: Vec<usize> = (0..rows.len()).filter(|&r| rows[r][c] != 0).collect();
            if nz.is_empty() { return 0 }
            let piv = *nz.iter().min_by_key(|&&r| rows[r][c].abs()).unwrap();
            if nz.len() == 1 { idx *= rows[piv][c].abs(); rows.remove(piv); break }
            for &r in &nz { if r != piv {
                let q = rows[r][c] / rows[piv][c];
                for k in 0..4 { rows[r][k] -= q * rows[piv][k] } } }
        }
    }
    idx
}

fn vec_of(code: usize, d: usize) -> Vec<i64> { (0..d).map(|t| ((code / 3usize.pow((d - 1 - t) as u32)) % 3) as i64).collect() }
fn code_of(v: &[i64]) -> usize { v.iter().fold(0, |acc, &x| acc * 3 + x as usize) }
fn subspaces(d: usize) -> Vec<u128> {            // spans of at most two vectors, and their right-angle sets
    let n = 3usize.pow(d as u32);
    let mut small: Vec<u128> = vec![1];
    for g in 0..n { for h in 0..n {
        let (a, b) = (vec_of(g, d), vec_of(h, d));
        let mut s = 0u128;
        for c1 in 0..3 { for c2 in 0..3 {
            let v: Vec<i64> = (0..d).map(|t| (c1 * a[t] + c2 * b[t]) % 3).collect();
            s |= 1u128 << code_of(&v) } }
        if !small.contains(&s) { small.push(s) } } }
    let mut all = small.clone();
    for &s in &small {
        let mut perp = 0u128;
        for v in 0..n { if (0..n).all(|w| s >> w & 1 == 0 ||
            (0..d).map(|t| vec_of(v, d)[t] * vec_of(w, d)[t]).sum::<i64>() % 3 == 0) { perp |= 1u128 << v } }
        if !all.contains(&perp) { all.push(perp) } }
    all
}
fn to_mat(v: &[i64], tri: bool) -> M { if tri { [[v[0], v[1]], [0, v[2]]] } else { [[v[0], v[1]], [v[2], v[3]]] } }
fn key(m: &M, tri: bool) -> usize { if tri { code_of(&[m[0][0], m[0][1], m[1][1]]) } else { code_of(&flat(m)) } }
fn ideals(tri: bool) -> (Vec<u128>, Vec<u128>, Vec<M>, usize) {
    let d = if tri { 3 } else { 4 };
    let ring: Vec<M> = (0..3usize.pow(d as u32)).map(|c| to_mat(&vec_of(c, d), tri)).collect();
    let all = subspaces(d);
    let (mut left, mut two) = (vec![], vec![]);
    for &s in &all {
        let ms: Vec<&M> = (0..ring.len()).filter(|&c| s >> c & 1 == 1).map(|c| &ring[c]).collect();
        let lft = ring.iter().all(|r| ms.iter().all(|m| s >> key(&mul(r, m, 3), tri) & 1 == 1));
        let rgt = ring.iter().all(|r| ms.iter().all(|m| s >> key(&mul(m, r, 3), tri) & 1 == 1));
        if lft { left.push(s) }
        if lft && rgt { two.push(s) }
    }
    (left, two, ring, all.len())
}
fn sizes(v: &[u128]) -> Vec<u32> { let mut s: Vec<u32> = v.iter().map(|x| x.count_ones()).collect(); s.sort(); s }

fn main() {
    let (i2, n, z) = ([[1, 0], [0, 1]], e(1, 2), [[0i64; 2]; 2]);
    println!("1. A left ideal of M_2(Q) that is not two-sided");
    let p = mul(&e(1, 1), &e(1, 2), 0);
    println!("   E11 has second column 0; E11 * E12 = {:?}, second column {:?}: outside", p, [p[0][1], p[1][1]]);
    println!("   N = E12 squares to {:?}, yet E21*N + N*E21 = {:?}", mul(&n, &n, 0), add(&[mul(&e(2, 1), &n, 0), mul(&n, &e(2, 1), 0)]));
    let (a, b): (M, M) = ([[6, 10], [0, 15]], [[4, 6], [10, 0]]);
    println!("2. Two-sided ideals of M_2(Z)");
    let xay = |x: M, y: M| mul(&mul(&x, &a, 0), &y, 0);
    let neg = |m: M| [[-m[0][0], -m[0][1]], [-m[1][0], -m[1][1]]];
    let e11 = add(&[xay(e(1, 1), e(1, 1)), xay(e(1, 1), e(2, 1)), neg(xay(e(1, 2), e(2, 1)))]);
    let one = add(&[e11, mul(&mul(&e(2, 1), &e11, 0), &e(1, 2), 0)]);
    println!("   A = {:?}, det {}; E11AE11 = {}E11, E11AE21 = {}E11, E12AE21 = {}E11", a, a[0][0] * a[1][1] - a[0][1] * a[1][0],
             xay(e(1, 1), e(1, 1))[0][0], xay(e(1, 1), e(2, 1))[0][0], xay(e(1, 2), e(2, 1))[0][0]);
    println!("   6 + 10 - 15 gives {:?}; adding E21(that)E12 gives {:?}", e11, one);
    let units: Vec<M> = vec![e(1, 1), e(1, 2), e(2, 1), e(2, 2)];
    let two_sided = |c: &M| { let mut v = vec![]; for x in &units { for y in &units { v.push(flat(&mul(&mul(x, c, 0), y, 0))) } }; lattice_index(v) };
    let (two_a, two_b) = (two_sided(&a), two_sided(&b));
    let left_a = lattice_index(units.iter().map(|x| flat(&mul(x, &a, 0))).collect());
    println!("   index in M_2(Z) of the two-sided ideal of A: {}; of the left ideal M_2(Z)A: {}", two_a, left_a);
    println!("   B = {:?}: entries' gcd 2, two-sided ideal index {} = 2^4, so it is M_2(2Z)", b, two_b);
    println!("3. Brute force over F_3: every subspace tested");
    let (m2_left, m2_two, ring_m, n_m) = ideals(false);
    let (_, t2_two, ring_t, n_t) = ideals(true);
    println!("   M_2(F_3): {} subspaces, {} left ideals, sizes {:?}, {} two-sided, sizes {:?}", n_m, m2_left.len(),
             sizes(&m2_left), m2_two.len(), sizes(&m2_two));
    println!("   T_2(F_3): {} subspaces, {} two-sided ideals, sizes {:?}", n_t, t2_two.len(), sizes(&t2_two));
    let comm: Vec<&M> = ring_m.iter().filter(|r| ring_m.iter().all(|u| mul(r, u, 3) == mul(u, r, 3))).collect();
    let nz: Vec<&M> = ring_m.iter().filter(|r| **r != z).collect();
    let prime_m = nz.iter().all(|x| nz.iter().all(|y| ring_m.iter().any(|r| mul(&mul(x, r, 3), y, 3) != z)));
    let semi_t = ring_t.iter().all(|r| mul(&mul(&n, r, 3), &n, 3) == z);
    println!("   matrices commuting with all of M_2(F_3): {}, the scalars {:?}", comm.len(), comm.iter().map(|c| c[0][0]).collect::<Vec<i64>>());
    println!("   M_2(F_3) prime (aRb = 0 forces a or b = 0): {}; in T_2, N r N = 0 for all r: {}", yn(prime_m), yn(semi_t));
    let (mut ann1, mut ann2) = (0u128, 0u128);       // T acts on S1 = Q by a, on S2 = Q by c
    for c in 0..27 { let v = vec_of(c, 3); if v[0] == 0 { ann1 |= 1 << c } if v[2] == 0 { ann2 |= 1 << c } }
    let prod_in = |x: u128, y: u128, p: u128| (0..27).all(|i| x >> i & 1 == 0 || (0..27).all(|j| y >> j & 1 == 0 ||
        p >> key(&mul(&ring_t[i], &ring_t[j], 3), true) & 1 == 1));
    let sub = |x: u128, p: u128| x & !p == 0;
    let primes: Vec<u128> = t2_two.iter().copied().filter(|&p| p.count_ones() < 27 && t2_two.iter().all(|&x|
        t2_two.iter().all(|&y| !prod_in(x, y, p) || sub(x, p) || sub(y, p)))).collect();
    let same = primes.len() == 2 && primes.contains(&ann1) && primes.contains(&ann2);
    println!("   prime ideals of T_2(F_3): sizes {:?}; they are ann(S1), ann(S2): {}", sizes(&primes), yn(same));
    let j: Vec<(i64, i64, i64)> = (0..27).filter(|&c| (ann1 & ann2) >> c & 1 == 1).map(|c| { let v = vec_of(c, 3); (v[0], v[1], v[2]) }).collect();
    println!("   ann(S1) meet ann(S2) = {:?}, the radical J of matrices [[0, b], [0, 0]]", j);
    println!("4. Density in M_2(Q) acting on Q^2");
    let (x1, x2, y1, y2) = ((1i64, 2i64), (3i64, 4i64), (5i64, 6i64), (7i64, 8i64));
    let q = |v: i64| fr(v as i128, 1);
    let det = (x1.0 * x2.1 - x2.0 * x1.1) as i128;
    let xinv: Q = [[fr(x2.1 as i128, det), fr(-x2.0 as i128, det)], [fr(-x1.1 as i128, det), fr(x1.0 as i128, det)]];
    let r_inv = qmul(&[[q(y1.0), q(y2.0)], [q(y1.1), q(y2.1)]], &xinv);
    let mut r_rec = [[fr(0, 1); 2]; 2];
    for (i, (xs, ys)) in [([x1, x2], [y1, y2]), ([x2, x1], [y2, y1])].iter().enumerate() {
        let ri: M = [[xs[1].1, -xs[1].0], [0, 0]];   // the proof: kill the other vector, then steer
        let t = app(&ri, xs[0]).0 as i128;
        let si: Q = [[fr(ys[0].0 as i128, t), fr(0, 1)], [fr(ys[0].1 as i128, t), fr(0, 1)]];
        let part = qmul(&si, &[[q(ri[0][0]), q(ri[0][1])], [q(0), q(0)]]);
        for a in 0..2 { for b in 0..2 { r_rec[a][b] = fadd(r_rec[a][b], part[a][b]) } }
        println!("   recipe {}: r{} = {} kills {:?}, sends {:?} to {:?}; s{} = {} sends that to {:?}", i + 1, i + 1,
                 show(&[[q(ri[0][0]), q(ri[0][1])], [q(0), q(0)]]), xs[1], xs[0], app(&ri, xs[0]), i + 1, show(&si), ys[0]);
    }
    let (mut hits, mut dep, mut tri): (Vec<M>, i32, i32) = (vec![], 0, 0);
    for a in -5..6 { for b in -5..6 { for c in -5..6 { for d in -5..6 {
        let m = [[a, b], [c, d]];
        if app(&m, x1) == y1 && app(&m, x2) == y2 { hits.push(m) }
        if app(&m, x1) == y1 && app(&m, (2, 4)) == y2 { dep += 1 }
        if c == 0 && app(&m, (1, 0)) == (0, 1) { tri += 1 } } } } }
    let hq: Q = [[q(hits[0][0][0]), q(hits[0][0][1])], [q(hits[0][1][0]), q(hits[0][1][1])]];
    println!("   det X = {}; Y X^-1 = {}; the proof's recipe = {}; integer search finds {}: {}", det, show(&r_inv), show(&r_rec), hits.len(), show(&hq));
    println!("   check: r(1,2) = {:?}, r(3,4) = {:?}", app(&hits[0], x1), app(&hits[0], x2));
    println!("   x2 = (2,4) = 2 x1: r x2 is forced to {:?}; matrices hitting (7, 8): {}", (2 * y1.0, 2 * y1.1), dep);
    println!("   T_2(Q) on Q^2 (faithful, not simple): upper triangular r with r e1 = e2: {}", tri);
    assert!(one == i2 && two_a == 1 && left_a == 8100 && two_b == 16);
    assert!(m2_left.len() == 6 && m2_two.len() == 2 && t2_two.len() == 5);
    assert!(n_m == 212 && n_t == 28 && comm.len() == 3 && prime_m && semi_t && same);
    assert!(r_inv == r_rec && hits == vec![[[-3, 4], [-4, 5]]] && r_inv == hq);
    assert!(dep == 0 && tri == 0);
    println!("ALL CHECKS PASS");
}

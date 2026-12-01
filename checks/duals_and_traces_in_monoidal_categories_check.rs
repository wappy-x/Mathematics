// Duals and traces in a monoidal category -- the same check as the Python, in
// Rust.  No crates.  A vector of A (x) A* is a table T[k][l], the coefficient of
// e_k (x) e^l.  The cup (coev), the swap and the cap (ev) act on these tables.
type M = Vec<Vec<i64>>;

fn mat(a: &M, b: &M) -> M {
    (0..a.len()).map(|i| (0..b[0].len())
        .map(|j| (0..b.len()).map(|k| a[i][k] * b[k][j]).sum()).collect()).collect()
}
fn eye(n: usize) -> M {
    (0..n).map(|i| (0..n).map(|j| if i == j { 1 } else { 0 }).collect()).collect()
}
// coev: 1 -> A (x) A*, the sum of b_i (x) beta^i
fn cup(basis: &M, dual: &M) -> M {
    let n = basis[0].len();
    (0..n).map(|k| (0..n).map(|l| basis.iter().zip(dual.iter())
        .map(|(b, d)| b[k] * d[l]).sum()).collect()).collect()
}
// S-bend through the cup sum b_i (x) beta^i, term by term: what the cap reads, and what is rebuilt
fn snake(basis: &M, dual: &M, x: &[i64], on_a: bool) -> (Vec<i64>, Vec<i64>) {
    let (rd, bl) = if on_a { (dual, basis) } else { (basis, dual) };
    let c: Vec<i64> = rd.iter().map(|r| (0..x.len()).map(|k| r[k] * x[k]).sum()).collect();
    let out = (0..x.len()).map(|k| c.iter().zip(bl.iter()).map(|(ci, w)| ci * w[k]).sum()).collect();
    (c, out)
}
// cap . swap . (f (x) id) . cup, a number
fn lp(f: &M, par: &[i64], signed: bool) -> i64 {
    let n = f.len();
    let t = mat(f, &cup(&eye(n), &eye(n)));           // the cup, then f on the A wire
    let s: M = (0..n).map(|l| (0..n).map(|k| t[k][l]  // the swap: e_k (x) e^l -> sign e^l (x) e_k
        * if signed && par[k] == 1 && par[l] == 1 { -1 } else { 1 }).collect()).collect();
    (0..n).map(|l| s[l][l]).sum()                      // cap: e^l(e_k) is 1 when l = k
}
fn lp0(f: &M) -> i64 { lp(f, &vec![0; f.len()], true) }
fn kron(a: &M, b: &M) -> M {
    let (p, q) = (a.len(), b.len());
    (0..p * q).map(|i| (0..p * q).map(|j| a[i / q][j / q] * b[i % q][j % q]).collect()).collect()
}
// sets with pairs, I = {*}: a -> (a0, x0, a) by the cup, the cap eats (x0, a), drop *
fn set_snake(a: &[i64], a0: i64, x0: i64) -> Vec<i64> {
    a.iter().map(|&x| { let t = (a0, x0, x); let u = (t.0, '*'); u.0 }).collect()
}
fn det2(m: &M) -> i64 { m[0][0] * m[1][1] - m[0][1] * m[1][0] }
fn d_i(m: &M) -> i64 { det2(&vec![vec![1 - m[0][0], -m[0][1]], vec![-m[1][0], 1 - m[1][1]]]) }   // det(I - m)
// m on the basis cb, each image read by its own dual reading in e
fn road3(m: &M, cb: &M, e: &M) -> (M, M) {
    let mb: M = cb.iter().map(|c| (0..2).map(|i| (0..2).map(|k| m[i][k] * c[k]).sum()).collect()).collect();
    let t: M = e.iter().zip(mb.iter()).map(|(d, x)| (0..2).map(|i| d[i] * x[i]).collect()).collect();
    (mb, t)
}
fn mod2(m: &M) -> M { m.iter().map(|r| r.iter().map(|x| x.rem_euclid(2)).collect()).collect() }

fn main() {
    let f: M = vec![vec![2, 1], vec![0, 3]];
    let g: M = vec![vec![1, 1], vec![1, 0]];
    let p: M = vec![vec![1, 0], vec![2, 1], vec![0, 1]];
    let q: M = vec![vec![1, 1, 0], vec![0, 1, 2]];
    let bb: M = vec![vec![2, 1], vec![1, 1]];          // bundle basis
    let dd: M = vec![vec![1, -1], vec![-1, 2]];        // and its dual basis
    let (cb, ee): (M, M) = (vec![vec![1, 2], vec![0, 1]], vec![vec![1, 0], vec![-2, 1]]); // a basis whose diagonal moves, its dual
    println!("A = R^2, f = {:?}", f);
    let t = cup(&eye(2), &eye(2));
    println!("cup from the standard basis: {:?}", t);
    println!("cup from the bundle basis (2, 1), (1, 1), dual (1, -1), (-1, 2): {:?}", cup(&bb, &dd));
    let (cv, v) = snake(&bb, &dd, &[4, 7], true);       // (id x ev)(coev x id) on the vector (4, 7)
    let (cp, ph) = snake(&bb, &dd, &[3, 5], false);     // (ev x id)(id x coev) on the reading (3, 5)
    println!("snake on A, bundle cup: (4, 7) read as {:?}, rebuilt as {:?}; snake on A*: (3, 5) reads the bundles as {:?}, rebuilt as {:?}", cv, v, cp, ph);
    let (r1, r2) = (f[0][0] + f[1][1], lp0(&f));
    let (fb, t3) = road3(&f, &cb, &ee);
    let r3: Vec<i64> = t3.iter().map(|t| t.iter().sum()).collect();
    let (d0, d1) = (det2(&f), d_i(&f));
    println!("road 1, diagonal sum: {} + {} = {}", f[0][0], f[1][1], r1);
    println!("road 2, closed loop cap . swap . (f x id) . cup: {}", r2);
    println!("road 3, basis (1, 2), (0, 1): f c1 = ({}, {}), f c2 = ({}, {}); terms {:?} and {:?}",
             fb[0][0], fb[0][1], fb[1][0], fb[1][1], t3[0], t3[1]);
    println!("road 3, new diagonal gamma1(f c1), gamma2(f c2) = {}, {}; sum {} + {} = {}", r3[0], r3[1], r3[0], r3[1], r3[0] + r3[1]);
    println!("road 4, determinants: 1 + det f - det(I - f) = 1 + {} - {} = {}", d0, d1, 1 + d0 - d1);
    let dim2 = lp0(&eye(2));
    println!("dimension, the loop of id: {}", dim2);
    let (fg, gf) = (lp0(&mat(&f, &g)), lp0(&mat(&g, &f)));
    println!("cyclic: g = {:?}; loop(f g) = {}, loop(g f) = {}, tr f x tr g = {}", g, fg, gf, r2 * lp0(&g));
    let (qp, pq) = (lp0(&mat(&q, &p)), lp0(&mat(&p, &q)));
    println!("cyclic across sizes: loop(Q P) on R^2 = {}, loop(P Q) on R^3 = {}", qp, pq);
    println!("side by side: loop(f x g) = {} = {} x {}; dim(A x A) = {}",
             lp0(&kron(&f, &g)), r2, lp0(&g), lp0(&eye(4)));
    assert!(r1 == r2 && r2 == r3[0] + r3[1] && r2 == 1 + d0 - d1 && r2 == 5 && r3[0] != f[0][0]);
    assert!(fg == gf && fg == 3 && qp == pq && qp == 6);
    assert!(lp0(&kron(&f, &g)) == r2 * lp0(&g) && cup(&bb, &dd) == t && dim2 == 2 && v == vec![4, 7] && ph == vec![3, 5]);

    let par: Vec<i64> = vec![0, 0, 1, 1, 1];            // 2 even, 3 odd basis vectors
    let (sdim, plain) = (lp(&eye(5), &par, true), lp(&eye(5), &par, false));
    let mut fs = eye(5);
    fs[0][0] = 2; fs[0][1] = 1; fs[1][1] = 3; fs[4][4] = 2;
    let (ne, no) = (par.iter().filter(|&&x| x == 0).count(), par.iter().filter(|&&x| x == 1).count());
    println!("super (2|3): parities {:?}", par);
    let sb: M = vec![vec![2, 1, 0, 0, 0], vec![1, 1, 0, 0, 0], vec![0, 0, 1, 1, 0], vec![0, 0, 0, 1, 1], vec![0, 0, 0, 0, 1]]; // a basis keeping
    let sd: M = vec![vec![1, -1, 0, 0, 0], vec![-1, 2, 0, 0, 0], vec![0, 0, 1, 0, 0], vec![0, 0, -1, 1, 0], vec![0, 0, 1, -1, 1]]; // parity, its dual
    let even = sb.iter().zip(sd.iter()).all(|(b, d)| (0..5).all(|k| (0..5).all(|l| b[k] == 0 || d[l] == 0 || par[k] == par[l])));
    let back = eye(5).iter().filter(|e| snake(&sb, &sd, e, true).1 == **e && snake(&sb, &sd, e, false).1 == **e).count();
    println!("super snake: each cup term pairs equal parities: {}; no swap used; {} of 5 basis vectors and readings come back",
             if even { "yes" } else { "no" }, back);
    println!("super loop of id, signed swap: {} - {} = {}", ne, no, sdim);
    println!("super loop of id, plain swap: {}", plain);
    let odd_tr = fs[2][2] + fs[3][3] + fs[4][4];
    println!("supertrace of f_even + f_odd: loop {}; {} - {} = {}", lp(&fs, &par, true), r1, odd_tr, r1 - odd_tr);
    let par2: Vec<i64> = par.iter().flat_map(|a| par.iter().map(move |b| (a + b) % 2)).collect();
    let sd2 = lp(&eye(25), &par2, true);
    let e2 = par2.iter().filter(|&&x| x == 0).count();
    println!("super (2|3) x (2|3): {} basis pairs, {} even, {} odd; loop of id {} = (-1) x (-1)", par2.len(), e2, 25 - e2, sd2);
    assert!(sdim == -1 && sdim == ne as i64 - no as i64 && plain == 5 && sd2 == sdim * sdim);
    assert!(lp(&fs, &par, true) == r1 - odd_tr && r1 - odd_tr == 1 && e2 == 13 && even && back == 5);

    let mut vecs: Vec<M> = vec![];
    for w in 0..16i64 { vecs.push(vec![vec![(w >> 3) & 1, (w >> 2) & 1], vec![(w >> 1) & 1, w & 1]]); }
    let mut good = 0;                                    // t: the cup, e: the cap's pairing table
    for tt in &vecs { for e in &vecs {
        if mod2(&mat(tt, e)) == eye(2) && mod2(&mat(e, tt)) == eye(2) { good += 1; }
    } }
    let inv = vecs.iter().filter(|w| det2(w).rem_euclid(2) == 1).count();
    println!("F2: (cap, cup) pairs on F2^2 searched {}, both snakes hold for {}", vecs.len() * vecs.len(), good);
    println!("F2: invertible 2 x 2 matrices over F2 counted directly: {} of {}", inv, vecs.len());
    println!("F2: loop of id on F2^2 = {}; on F2^3 = {}; loop of f mod 2 = {}",
             dim2.rem_euclid(2), lp0(&eye(3)).rem_euclid(2), lp0(&mod2(&f)).rem_euclid(2));
    println!("F2: super signs vanish, loop of id on (2|3) over F2 = {} = {} mod 2", sdim.rem_euclid(2), plain);
    assert!(good == inv && inv == 6 && dim2 % 2 == 0 && lp0(&mod2(&f)) % 2 == r2 % 2 && sdim.rem_euclid(2) == plain % 2);

    let (mut cups, mut passed, mut seen) = (0, 0, Vec::<Vec<i64>>::new()); // sets, pairs side by side
    for m in 1..=3 {                                     // A = {0, 1}, A* = {0, .., m-1}, I = {*}
        for a0 in 0..2i64 {
            for x0 in 0..m {                            // the cup picks the pair (a0, x0)
                cups += 1;                               // the cap is the only map to {*}
                let snake = set_snake(&[0, 1], a0, x0);
                if snake == vec![0, 1] { passed += 1; }
                if !seen.contains(&snake) { seen.push(snake); }
            }
        }
    }
    let one = if set_snake(&[0], 0, 0) == vec![0] { 1 } else { 0 }; // A = {0}, cup (0, 0)
    println!("sets with pairs: A = {{0, 1}}, A* of size 1, 2, 3: {} cups, {} pass the snake", cups, passed);
    println!("sets with pairs: the snake sends 0, 1 to {:?} or {:?}, never to [0, 1]", seen[0], seen[1]);
    println!("sets with pairs: A = {{0}}: {} cup of 1 passes", one);
    assert!(cups == 12 && passed == 0 && one == 1 && seen.len() == 2);
    println!("mistake 1, plain swap in super: {}, not {}", plain, sdim);
    println!("mistake 2, sets with pairs: {} of {} cups give a dual", passed, cups);
    println!("mistake 3, the F2 loop read as a count: {}, not {}", dim2 % 2, dim2);
    println!("mistake 4, trace taken as multiplicative: tr f x tr g = {}, tr(f g) = {}", r2 * lp0(&g), fg);
    let (f2, par3, g2): (M, Vec<i64>, M) = (vec![vec![2, 1], vec![0, 4]], vec![0, 0, 0, 1, 1], vec![vec![0, 1], vec![1, 0]]);
    let c2: Vec<i64> = road3(&f2, &cb, &ee).1.iter().map(|t| t.iter().sum()).collect();
    println!("try f = {:?}: diagonal {} + {} = {}, loop {}; basis (1, 2), (0, 1): {} + {}; determinants 1 + {} - {} = {}",
             f2, f2[0][0], f2[1][1], f2[0][0] + f2[1][1], lp0(&f2), c2[0], c2[1], det2(&f2), d_i(&f2), 1 + det2(&f2) - d_i(&f2));
    println!("try par = {:?}: super loop {} - {} = {}; plain loop {}", par3, par3.iter().filter(|&&x| x == 0).count(),
             par3.iter().filter(|&&x| x == 1).count(), lp(&eye(5), &par3, true), lp(&eye(5), &par3, false));
    println!("try g = {:?}: loop(f g) = {}, loop(g f) = {}, tr f x tr g = {}", g2, lp0(&mat(&f, &g2)), lp0(&mat(&g2, &f)), r2 * lp0(&g2));
    println!("figure, schematic: snake wires x [60, 140, 220], cap top y 60, cup bottom y 220; \
              loop wires x [440, 520], box f y 130 to 170, crossing y 80 to 120");
    println!("ALL CHECKS PASS");
}

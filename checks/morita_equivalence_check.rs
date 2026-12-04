// Morita equivalence -- the same check as the Python, in Rust.  No crates.  Rings are
// spans of small integer matrices over Q; every dimension is a rank, found by exact
// integer row reduction in i128 with checked_mul, so an overflow stops the run.
type M = Vec<Vec<i64>>;

fn gcd(mut a: i128, mut b: i128) -> i128 {
    while b != 0 { (a, b) = (b, a % b) }
    a.abs()
}

fn rank(input: &[Vec<i64>]) -> usize {          // exact rank over Q, integer arithmetic only
    let mut rows: Vec<Vec<i128>> = input.iter().filter(|x| x.iter().any(|&v| v != 0))
        .map(|x| x.iter().map(|&v| v as i128).collect()).collect();
    let mut r = 0;
    let ncols = if rows.is_empty() { 0 } else { rows[0].len() };
    for c in 0..ncols {
        let piv = match (r..rows.len()).find(|&i| rows[i][c] != 0) { Some(p) => p, None => continue };
        rows.swap(r, piv);
        for i in 0..rows.len() {
            if i != r && rows[i][c] != 0 {
                let (a, b) = (rows[r][c], rows[i][c]);
                let new: Vec<i128> = rows[i].iter().zip(&rows[r])
                    .map(|(&x, &y)| a.checked_mul(x).unwrap() - b.checked_mul(y).unwrap()).collect();
                let g = new.iter().fold(0, |g, &x| gcd(g, x));
                rows[i] = if g != 0 { new.iter().map(|&x| x / g).collect() } else { new };
            }
        }
        r += 1;
    }
    r
}

fn e(i: usize, j: usize) -> M { (0..2).map(|r| (0..2).map(|c| if (r, c) == (i, j) { 1 } else { 0 }).collect()).collect() }

fn mul(a: &M, b: &M) -> M {
    (0..a.len()).map(|i| (0..b[0].len()).map(|j| (0..b.len()).map(|k| a[i][k] * b[k][j]).sum()).collect()).collect()
}

fn sub(a: &M, b: &M) -> M { a.iter().zip(b).map(|(r, s)| r.iter().zip(s).map(|(x, y)| x - y).collect()).collect() }

fn flat(a: &M) -> Vec<i64> { a.iter().flatten().copied().collect() }

fn kron(a: &M, d: usize) -> M {                  // A acting on V^n, V = Q^d: column vectors of V
    let n = a.len() * d;
    (0..n).map(|i| (0..n).map(|j| if i % d == j % d { a[i / d][j / d] } else { 0 }).collect()).collect()
}

fn act(a: &M, x: &[i64]) -> Vec<i64> {
    kron(a, x.len() / a.len()).iter().map(|row| row.iter().zip(x).map(|(p, q)| p * q).sum()).collect()
}

fn span_dim(mats: &[M]) -> usize { rank(&mats.iter().map(flat).collect::<Vec<_>>()) }

fn ideal_dim(alg: &[M], x: &M) -> usize {        // dimension of the two-sided ideal R x R
    let mut all = Vec::new();
    for a in alg { for b in alg { all.push(mul(&mul(a, x), b)) } }
    span_dim(&all)
}

fn centre_dim(alg: &[M]) -> usize {              // solve X B = B X for X in the span, every B
    let cols: Vec<Vec<i64>> = alg.iter().map(|bi| alg.iter()
        .flat_map(|bj| flat(&sub(&mul(bi, bj), &mul(bj, bi)))).collect()).collect();
    alg.len() - rank(&cols)
}

fn hom_dim(m2: &[M], a: usize, b: usize) -> usize {  // M_2(Q)-maps (Q^a)^2 -> (Q^b)^2, by solving
    let mut cols = Vec::new();
    for r in 0..2 * b {
        for c in 0..2 * a {
            let u: M = (0..2 * b).map(|i| (0..2 * a).map(|j| if (i, j) == (r, c) { 1 } else { 0 }).collect()).collect();
            cols.push(m2.iter().flat_map(|m| flat(&sub(&mul(&kron(m, b), &u), &mul(&u, &kron(m, a))))).collect());
        }
    }
    4 * a * b - rank(&cols)
}

fn floor_div(b: i64, a: i64) -> i64 {
    let q = b / a;
    if b % a != 0 && ((b < 0) != (a < 0)) { q - 1 } else { q }
}

fn hnf2(input: &[[i64; 2]]) -> M {               // basis of a lattice in Z^2, Euclid on columns
    let mut rows: Vec<[i64; 2]> = input.to_vec();
    while rows.iter().filter(|r| r[0] != 0).count() > 1 {
        rows.sort_by_key(|r| (r[0] == 0, r[0].abs()));
        let q = floor_div(rows[1][0], rows[0][0]);
        rows[1] = [rows[1][0] - q * rows[0][0], rows[1][1] - q * rows[0][1]];
    }
    let mut top = *rows.iter().find(|r| r[0] != 0).unwrap();
    let g = rows.iter().filter(|r| r[0] == 0).fold(0, |g, r| gcd(g, r[1] as i128)) as i64;
    if top[0] < 0 { top = [-top[0], -top[1]] }
    vec![vec![top[0], top[1].rem_euclid(g)], vec![0, g]]
}

fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }

fn main() {
    let m2 = vec![e(0, 0), e(0, 1), e(1, 0), e(1, 1)];
    let t = vec![e(0, 0), e(0, 1), e(1, 1)];
    let qq = vec![e(0, 0), e(1, 1)];
    let q1: Vec<M> = vec![vec![vec![1]]];
    let (ee, i2): (M, M) = (e(0, 0), vec![vec![1, 0], vec![0, 1]]);
    let (a, b): (M, M) = (vec![vec![1, 2], vec![3, 4]], vec![vec![0, 1], vec![-1, 2]]);
    let x = vec![1, -2, 3, 4, 0, 5];
    let mod_ok = act(&mul(&a, &b), &x) == act(&a, &act(&b, &x)) && act(&i2, &x) == x;
    let (rank_e6, rank_e2) = (rank(&kron(&ee, 3)), rank(&kron(&ee, 1)));
    let mut prods_cols = Vec::new();
    for p in [e(0, 0), e(1, 0)] {
        for s in 0..3 { prods_cols.push(act(&p, &(0..6).map(|k| if k == s { 1 } else { 0 }).collect::<Vec<i64>>())) }
    }
    let counit = rank(&prods_cols);
    let mut homs = Vec::new();
    let mut prods = Vec::new();
    for p in 1..4 { for q in 1..4 { homs.push(hom_dim(&m2, p, q)); prods.push(p * q) } }
    let full = ideal_dim(&m2, &ee);
    let corner = span_dim(&m2.iter().map(|m| mul(&mul(&ee, m), &ee)).collect::<Vec<_>>());
    let comm = sub(&mul(&e(0, 1), &e(1, 0)), &mul(&e(1, 0), &e(0, 1)));
    let ideals: Vec<usize> = m2.iter().map(|m| ideal_dim(&m2, m)).collect();
    let tet: Vec<usize> = [e(0, 0), e(1, 1), i2.clone()].iter().map(|f| ideal_dim(&t, f)).collect();
    let ete: Vec<usize> = [e(0, 0), e(1, 1)].iter()
        .map(|f| span_dim(&t.iter().map(|m| mul(&mul(f, m), f)).collect::<Vec<_>>())).collect();
    let j2 = mul(&e(0, 1), &e(0, 1));
    let p2sq = hnf2(&[[4, 0], [2, 2], [-4, 2]]);  // (2, 1 + r)^2 with r^2 = -5, as a + b r
    let mut norm2: Vec<(i64, i64)> = Vec::new();
    for p in -2..3i64 { for q in -2..3i64 { if p * p + 5 * q * q == 2 { norm2.push((p, q)) } } }
    let (cm2, cq, cqq, ct) = (centre_dim(&m2), centre_dim(&q1), centre_dim(&qq), centre_dim(&t));

    println!("V = Q^3 as column vectors V^2: (AB)x = A(Bx) and 1x = x on a test vector: {}", yn(mod_ok));
    println!("dim V^2 = {} = 2 x 3; e = E11 keeps rank {} of it, so eV^2 = V", x.len(), rank_e6);
    println!("column module Q^2: e keeps rank {}, so it comes from V = Q", rank_e2);
    println!("counit Re (x) eM -> M for M = V^2: 2 x 3 = {} products of rank {}", 2 * 3, counit);
    println!("Hom over M_2(Q) from (Q^a)^2 to (Q^b)^2, a, b = 1..3, by solving: {:?}", homs);
    println!("Hom over Q from Q^a to Q^b, the count a x b:                   {:?}", prods);
    println!("full idempotent: dim M_2(Q) e M_2(Q) = {} of 4; corner e M_2(Q) e: dim {}", full, corner);
    println!("centre of M_2(Q) by solving: dim {} (the scalars); centre of Q: dim {}", cm2, cq);
    println!("E12 E21 - E21 E12 = {:?}: M_2(Q) is not commutative", comm);
    println!("two-sided ideal made by each of E11, E12, E21, E22: dims {:?}: M_2(Q) is simple", ideals);
    println!("house ring T: dim {}; J = span E12 has J^2 = {:?}; centre dim {}", span_dim(&t), j2, ct);
    println!("T e T for e = E11, E22, 1: dims {:?} of 3; corners e T e: dims {:?}", tet, ete);
    println!("Q x Q with e = (1, 0): R e R dim {} of 2; e times (0, 1) = {:?}", ideal_dim(&qq, &ee), mul(&ee, &e(1, 1)));
    println!("centre of Q x Q: dim {}, against {} for Q", cqq, cq);
    println!("p2 = (2, 1 + sqrt-5): p2^2 has lattice basis {:?} = 2 Z[sqrt-5]; a^2 + 5b^2 = 2: {:?}", p2sq, norm2);
    println!("mistake 1, commutativity carried across: Q is commutative, the commutator above is not 0");
    println!("mistake 2, dimension carried across: the 6-dim module comes from dim {}, not 6", rank_e6);
    println!("mistake 3, a corner that is not full: E11 T E11 = Q (dim {}), but T e T is {} of 3", ete[0], tet[0]);
    println!("mistake 4, same centre taken as enough: T, Q both centre dim 1; T/J = Q x Q has centre dim {}: 2 simples", cqq);
    assert!(homs == prods);                                       // solved Hom dims against a x b
    assert!(rank_e6 == 3 && counit == 6 && rank_e2 == 1);         // corner rebuilds V; counit onto
    assert!(full == 4 && corner == 1 && ideals == vec![4, 4, 4, 4]);
    assert!(cm2 == 1 && cqq == 2 && ct == 1);
    assert!(tet == vec![2, 2, 3] && ete == vec![1, 1] && ideal_dim(&qq, &ee) == 1);
    assert!(p2sq == vec![vec![2, 0], vec![0, 2]] && norm2.is_empty() && mod_ok && comm != vec![vec![0, 0], vec![0, 0]]);
    println!("ALL CHECKS PASS");
}

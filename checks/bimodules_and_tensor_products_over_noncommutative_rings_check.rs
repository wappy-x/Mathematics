// Bimodules and tensor products over a noncommutative ring -- the same check
// as the Python, in Rust.  No crates.  The ring is M_2(Q), the 2 by 2 rational
// matrices: rows are a right module, columns a left module.  Every dimension is
// 4 or 4n minus a rank, found by exact whole-number row reduction written here.
type M = [[i64; 2]; 2];
type V = [i64; 2];

fn mul(a: &M, b: &M) -> M {                    // product of two 2 by 2 matrices
    let mut c = [[0; 2]; 2];
    for i in 0..2 { for j in 0..2 { c[i][j] = a[i][0] * b[0][j] + a[i][1] * b[1][j] } }
    c
}
fn row_times(w: V, a: &M) -> V {               // the right action: row vector times matrix
    [w[0] * a[0][0] + w[1] * a[1][0], w[0] * a[0][1] + w[1] * a[1][1]]
}
fn mat_times(a: &M, v: V) -> V {               // the left action: matrix times column vector
    [a[0][0] * v[0] + a[0][1] * v[1], a[1][0] * v[0] + a[1][1] * v[1]]
}
fn dot(w: V, v: V) -> i64 { w[0] * v[0] + w[1] * v[1] }
fn gcd(mut a: i64, mut b: i64) -> i64 {
    while b != 0 { (a, b) = (b, a % b) }
    a
}
fn rank(rows: &[Vec<i64>]) -> usize {          // fraction-free elimination: exact over Q
    let mut m: Vec<Vec<i64>> = rows.iter().filter(|x| x.iter().any(|&y| y != 0)).cloned().collect();
    let mut r = 0;
    let ncol = if m.is_empty() { 0 } else { m[0].len() };
    for c in 0..ncol {
        let piv = match (r..m.len()).find(|&i| m[i][c] != 0) { Some(p) => p, None => continue };
        m.swap(r, piv);
        for i in 0..m.len() {
            if i != r && m[i][c] != 0 {
                let (f, p) = (m[i][c], m[r][c]);
                let new: Vec<i64> = m[i].iter().zip(m[r].iter()).map(|(x, y)| p * x - f * y).collect();
                let g = new.iter().fold(0, |g, &x| gcd(g, x.abs()));
                m[i] = if g > 1 { new.iter().map(|x| x / g).collect() } else { new };
            }
        }
        r += 1;
    }
    r
}
fn e(i: usize, j: usize) -> M {                // the matrix with one 1, in row i, column j
    let mut a = [[0; 2]; 2];
    a[i][j] = 1;
    a
}
fn tens(w: V, v: V) -> Vec<i64> {              // w (x) v in the basis e_i (x) f_j: 4 numbers
    vec![w[0] * v[0], w[0] * v[1], w[1] * v[0], w[1] * v[1]]
}
const BASIS: [V; 2] = [[1, 0], [0, 1]];

fn relations(ring: &[M]) -> Vec<Vec<i64>> {    // road one: (wA) (x) v - w (x) (Av), basis w, v, A
    let mut out = Vec::new();
    for a in ring { for &w in &BASIS { for &v in &BASIS {
        let (x, y) = (tens(row_times(w, a), v), tens(w, mat_times(a, v)));
        out.push(x.iter().zip(y.iter()).map(|(p, q)| p - q).collect());
    } } }
    out
}
fn commutant_dim(ring: &[M]) -> usize {        // road two: balanced forms w B v, so AB = BA
    let mut eqs = Vec::new();                  // unknown B[k][l]; one equation per A and entry (i, j)
    for a in ring { for i in 0..2 { for j in 0..2 {
        let mut row = Vec::new();
        for k in 0..2 { for l in 0..2 { row.push(mul(a, &e(k, l))[i][j] - mul(&e(k, l), a)[i][j]) } }
        eqs.push(row);
    } } }
    4 - rank(&eqs)
}
fn in_span(rels: &[Vec<i64>], x: Vec<i64>) -> bool {
    let mut all = rels.to_vec();
    all.push(x);
    rank(&all) == rank(rels)
}
fn yn(claim: bool) -> &'static str { if claim { "yes" } else { "no" } }
fn hom_left(ring: &[M], n: usize) -> usize {   // balanced maps rows x columns -> Q^n
    let mut eqs = Vec::new();
    for a in ring { for &w in &BASIS { for &v in &BASIS { for k in 0..n {
        let mut row = Vec::new();
        for kk in 0..n { for i in 0..2 { for j in 0..2 {
            row.push(if kk == k { row_times(w, a)[i] * v[j] - w[i] * mat_times(a, v)[j] } else { 0 });
        } } }
        eqs.push(row);
    } } } }
    4 * n - rank(&eqs)
}
fn hom_right(ring: &[M], n: usize) -> usize {  // T: columns -> Hom_Q(rows, Q^n), T(Av) = A.T(v)
    let mut eqs = Vec::new();                  // unknown T[l][k][d]: entry (k, d) of T(f_l); A.F = F A^T
    for a in ring { for j in 0..2 { for k in 0..n { for c in 0..2 {
        let mut row = Vec::new();
        for l in 0..2 { for kk in 0..n { for d in 0..2 {
            let x = if (kk, d) == (k, c) { a[l][j] } else { 0 };
            let y = if (l, kk) == (j, k) { a[c][d] } else { 0 };
            row.push(x - y);
        } } }
        eqs.push(row);
    } } } }
    4 * n - rank(&eqs)
}
fn show(a: &M) -> String { format!("[[{}, {}], [{}, {}]]", a[0][0], a[0][1], a[1][0], a[1][1]) }
fn sv(v: V) -> String { format!("[{}, {}]", v[0], v[1]) }

fn main() {
    let rings: Vec<(&str, Vec<M>)> = vec![
        ("M_2(Q), all 2 by 2", vec![e(0, 0), e(0, 1), e(1, 0), e(1, 1)]),
        ("T, upper triangular", vec![e(0, 0), e(0, 1), e(1, 1)]),
        ("D, diagonal", vec![e(0, 0), e(1, 1)]), ("Q, scalars only", vec![[[1, 0], [0, 1]]])];
    let (w, v): (V, V) = ([1, 2], [3, 4]);
    let (a, b): (M, M) = ([[1, 1], [0, 1]], [[1, 0], [1, 1]]);
    let mat2 = &rings[0].1;
    let rels = relations(mat2);
    let mv: M = [[1, 2], [0, 0]];
    let slid = mat_times(&mv, v);
    let diff: Vec<i64> = tens(w, v).iter().zip(tens([1, 0], [1, 0]).iter()).map(|(x, y)| x - 11 * y).collect();
    let outer: M = [[v[0] * w[0], v[0] * w[1]], [v[1] * w[0], v[1] * w[1]]];
    let (ts, tt) = ([1usize, 0, 2], [2usize, 1, 0]);   // (1 2) and (1 3) on the points 0, 1, 2
    let st: Vec<usize> = (0..3).map(|x| ts[tt[x]] + 1).collect();
    let tsx: Vec<usize> = (0..3).map(|x| tt[ts[x]] + 1).collect();
    let (wab, wba) = (row_times(row_times(w, &a), &b), row_times(row_times(w, &b), &a));
    let (at, bt): (M, M) = ([[a[0][0], a[1][0]], [a[0][1], a[1][1]]], [[b[0][0], b[1][0]], [b[0][1], b[1][1]]]);
    let zero01 = in_span(&rels, tens([1, 0], [0, 1]));
    let zero01_q = in_span(&relations(&rings[3].1), tens([1, 0], [0, 1]));
    let prods: Vec<Vec<i64>> = BASIS.iter().flat_map(|&p| BASIS.iter().map(move |&q| tens(p, q))).collect();
    println!("row w = {}, column v = {}, A = {}, B = {}", sv(w), sv(v), show(&a), show(&b));
    println!("right action, w then A then B: {}; w then B then A: {}", sv(wab), sv(wba));
    println!("transpose to the left: B^T (A^T w^T) = {}, the row {} stood up", sv(mat_times(&bt, mat_times(&at, w))), sv(wab));
    println!("group algebra Q[S_3]: (1 2)(1 3) sends 1, 2, 3 to {:?}; (1 3)(1 2) to {:?}", st, tsx);
    println!("w = (1, 0) A' with A' = {}: {}", show(&mv), yn(row_times([1, 0], &mv) == w));
    println!("slide A' across: A' v = {}, so w (x) v = (1, 0) (x) {} = 11 (1, 0) (x) (1, 0)", sv(slid), sv(slid));
    println!("that difference lies in the relations: {}; dot product w.v = {}", yn(in_span(&rels, diff.clone())), dot(w, v));
    println!("(1, 0) (x) (0, 1) is zero over M_2(Q): {}; over Q: {}", yn(zero01), yn(zero01_q));
    println!("columns (x)_Q rows: v (x) w -> {}, trace {}; span of the four basis products has dimension {}",
             show(&outer), outer[0][0] + outer[1][1], rank(&prods));
    println!("ring R                 relations rank  dim rows (x)_R cols  commutant dim");
    let mut dims = Vec::new();
    for (name, ring) in &rings {
        let (rk, cd) = (rank(&relations(ring)), commutant_dim(ring));
        dims.push((4 - rk, cd));
        println!("{:<22} {:>15} {:>20} {:>14}", name, rk, 4 - rk, cd);
    }
    let adj: Vec<(usize, usize, usize)> = (1..4).map(|n| (n, hom_left(mat2, n), hom_right(mat2, n))).collect();
    for &(n, l, r) in &adj {
        println!("N = Q^{}: Hom_Q(rows (x)_R cols, N) dim {}; Hom_R(cols, Hom_Q(rows, N)) dim {}", n, l, r);
    }
    let av = mat_times(&a, v);
    println!("partner of the dot product: f_v(w) = {}; w A = {}, f_v(w A) = {}, f_(Av)(w) = {} with A v = {}",
             dot(w, v), sv(row_times(w, &a)), dot(row_times(w, &a), v), dot(w, av), sv(av));
    println!("mistake 1, right action read as left: (AB).w = {} but A.(B.w) = {}", sv(wab), sv(wba));
    println!("mistake 2, tensoring over Q: dim rows (x)_Q cols = {}, not {}", dims[3].0, dims[0].0);
    println!("mistake 3, Hom over Q not M_2(Q) on the right, N = Q^3: dim {}, not {}", hom_right(&rings[3].1, 3), adj[2].2);
    assert!(dims.iter().all(|(x, y)| x == y) && dims.iter().map(|d| d.0).collect::<Vec<_>>() == vec![1, 1, 2, 4]);
    assert!(in_span(&rels, diff) && dot(w, v) == 11 && slid == [11, 0]);
    assert!(!zero01_q);
    assert!(adj.iter().all(|&(n, l, r)| l == n && r == n));
    assert!(wab != wba && dot(row_times(w, &a), v) == dot(w, av) && dot(w, av) == 15);
    println!("ALL CHECKS PASS");
}

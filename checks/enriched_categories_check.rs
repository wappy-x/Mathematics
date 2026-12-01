// Enriched categories -- the same check as the Python, in Rust.  No crates.
// Three towns: roads A-B 5 km, B-C 3 km, A-C 10 km.  Enriched over distances
// with + as the tensor, composition is the triangle inequality, and the free
// enriched category on the roads is the shortest-route table.  Road one squares
// the road table in the min-plus sense, road two lists every route, road three
// runs Bellman-Ford; a search over every integer table then checks "free".
const INF: i64 = 1_000_000_000;
const T: [&str; 3] = ["A", "B", "C"];
type M = Vec<Vec<i64>>;

// (X then Y)(a, c) = join over b of X(a, b) tensor Y(b, c)
fn compose(x: &M, y: &M, join: &dyn Fn(i64, i64) -> i64, tensor: &dyn Fn(i64, i64) -> i64) -> M {
    (0..x.len()).map(|a| (0..y[0].len()).map(|c| {
        let mut acc = tensor(x[a][0], y[0][c]);
        for b in 1..y.len() { acc = join(acc, tensor(x[a][b], y[b][c])) }
        acc
    }).collect()).collect()
}
fn mp(x: &M, y: &M) -> M { compose(x, y, &|p, q| p.min(q), &|p, q| if p == INF || q == INF { INF } else { p + q }) }
fn show(m: &M) -> String { (0..m.len()).map(|i| format!("{} {:?}", T[i], m[i])).collect::<Vec<_>>().join("; ") }
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn bad(m: &M) -> Vec<(usize, usize, usize)> {
    let n = m.len();
    let mut v = Vec::new();
    for a in 0..n { for b in 0..n { for c in 0..n { if m[a][c] > m[a][b] + m[b][c] { v.push((a, b, c)) } } } }
    v
}
fn routes(w: &M, a: usize, c: usize, seen: &Vec<usize>) -> Vec<Vec<usize>> {
    if a == c { return vec![vec![c]] }
    let mut out = Vec::new();
    for b in 0..w.len() {
        if !seen.contains(&b) && w[a][b] < INF && b != a {
            let mut s2 = seen.clone(); s2.push(b);
            for r in routes(w, b, c, &s2) { let mut p = vec![a]; p.extend(r); out.push(p) }
        }
    }
    out
}
fn search(k: usize, m: &mut M, off: &Vec<(usize, usize)>, w: &M, d: &M, st: &mut (i64, bool, bool)) {
    if k == off.len() {
        if bad(m).is_empty() {
            st.0 += 1;
            st.1 = st.1 && off.iter().all(|&(a, b)| m[a][b] <= d[a][b]);
            st.2 = st.2 || m == d;
        }
        return;
    }
    let (a, b) = off[k];
    for v in 0..=w[a][b] { m[a][b] = v; search(k + 1, m, off, w, d, st) }
}

fn main() {
    let w: M = vec![vec![0, 5, 10], vec![5, 0, 3], vec![10, 3, 0]];   // road lengths; 0 = stay put
    let n = w.len();
    println!("roads: A-B 5 km, B-C 3 km, A-C 10 km");
    println!("W, the road table: {}", show(&w));
    let d = mp(&w, &w);
    println!("road 1, min-plus square W.W: {}", show(&d));
    println!("(A, C) entry: min({} + {}, {} + {}, {} + {}) = {}", w[0][0], w[0][2], w[0][1], w[1][2], w[0][2], w[2][2], d[0][2]);
    let cube = mp(&d, &w);
    println!("min-plus cube equals the square: {}", yn(cube == d));
    let rs = routes(&w, 0, 2, &vec![0]);
    let lens: Vec<i64> = rs.iter().map(|r| (0..r.len() - 1).map(|i| w[r[i]][r[i + 1]]).sum()).collect();
    let parts: Vec<String> = rs.iter().zip(&lens).map(|(r, l)| format!("{} {}", r.iter().map(|&t| T[t]).collect::<Vec<_>>().join("-"), l)).collect();
    let shortest = *lens.iter().min().unwrap();
    println!("road 2, every route A to C: {}; shortest {}", parts.join(", "), shortest);
    let mut bf = vec![0, INF, INF];
    for _ in 0..n - 1 {                                  // Bellman-Ford: relax every road, n - 1 rounds
        for u in 0..n { for v in 0..n { if u != v && bf[u] + w[u][v] < bf[v] { bf[v] = bf[u] + w[u][v] } } }
    }
    println!("road 3, Bellman-Ford from A, {} rounds: {:?}", n - 1, bf);
    let bw = bad(&w);
    let bs: Vec<String> = bw.iter().map(|&(a, b, c)| format!("{}{}{} {} > {} + {}", T[a], T[b], T[c], w[a][c], w[a][b], w[b][c])).collect();
    println!("triangle failures: in W.W {} of {}; in W {}: {}", bad(&d).len(), n * n * n, bw.len(), bs.join(", "));
    println!("identities: d(a, a) = 0 for every town: {}", yn((0..n).all(|i| d[i][i] == 0)));
    let off: Vec<(usize, usize)> = (0..n).flat_map(|a| (0..n).map(move |b| (a, b))).filter(|&(a, b)| a != b).collect();
    let mut st = (0i64, true, false);                    // every integer table with 0 <= d <= w, d(a, a) = 0
    search(0, &mut vec![vec![0; n]; n], &off, &w, &d, &mut st);
    println!("free: integer tables with d <= w, zero diagonal and the triangle inequality: {}; all below W.W: {}; W.W among them: {}",
             st.0, yn(st.1), yn(st.2));
    let mut yon = 0;
    let mut fun = 0;
    for a in 0..n { for b in 0..n {
        if d[b][a] == (0..n).map(|x| (d[b][x] - d[a][x]).max(0)).max().unwrap() { yon += 1 }
        if (d[0][b] - d[0][a]).max(0) <= d[a][b] { fun += 1 }
    } }
    println!("Yoneda: d(b, a) = max over x of (d(b, x) - d(a, x), cut at 0) on {} of {} pairs", yon, n * n);
    println!("V-functor d(A, -): d(A, c) - d(A, b), cut at 0, <= d(b, c) on {} of {} pairs", fun, n * n);

    let dv = [1i64, 2, 3, 4, 6, 12];
    let hasse = [(1, 2), (1, 3), (2, 4), (2, 6), (3, 6), (4, 12), (6, 12)];
    let h: M = dv.iter().map(|&x| dv.iter().map(|&y| (x == y || hasse.contains(&(x, y))) as i64).collect()).collect();
    let (mut counts, mut p) = (Vec::new(), h);
    for _ in 0..3 {
        counts.push(p.iter().flatten().sum::<i64>());
        p = compose(&p, &p, &|x, y| x | y, &|x, y| x & y);
    }
    let div: M = dv.iter().map(|&x| dv.iter().map(|&y| (y % x == 0) as i64).collect()).collect();
    let mut trans = 0;
    for a in 0..6 { for b in 0..6 { for c in 0..6 { if div[a][b] == 1 && div[b][c] == 1 && div[a][c] == 0 { trans += 1 } } } }
    println!("truth values: Hasse edges {}; true entries at powers 1, 2, 4: {:?}; power 4 equals 'divides': {}; transitivity failures {} of 216",
             hasse.len(), counts, yn(p == div), trans);

    let mut f2: Vec<M> = Vec::new();
    for a in 0..2 { for b in 0..2 { for c in 0..2 { for e in 0..2 { f2.push(vec![vec![a, b], vec![c, e]]) } } } }
    let mm = |x: &M, y: &M| compose(x, y, &|p, q| (p + q) % 2, &|p, q| p * q);
    let add = |x: &M, y: &M| -> M { (0..2).map(|i| (0..2).map(|j| (x[i][j] + y[i][j]) % 2).collect()).collect() };
    let mut bil = 0;
    for f in &f2 { for g in &f2 { for k in &f2 {
        if mm(&add(f, g), k) != add(&mm(f, k), &mm(g, k)) || mm(k, &add(f, g)) != add(&mm(k, f), &mm(k, g)) { bil += 1 }
    } } }
    println!("Ab-enriched: 2 x 2 matrices over F2: {}; composition bilinear, failures {} of {}", f2.len(), bil, f2.len().pow(3));

    println!("mistake 1, stop at W: d(A, C) = {}, not {}", w[0][2], d[0][2]);
    let ordinary = compose(&w, &w, &|x, y| x + y, &|x, y| x * y);
    println!("mistake 2, ordinary matrix product: (A, C) entry {}", ordinary[0][2]);
    let nn: M = (0..n).map(|i| (0..n).map(|j| if i == j { INF } else { w[i][j] }).collect()).collect();
    let n2 = mp(&nn, &nn);
    println!("mistake 3, no stay-put arrows: W.W gives (A, B) = {}, (A, A) = {}", n2[0][1], n2[0][0]);
    let g: M = vec![vec![0, 5, 10], vec![5, 0, -3], vec![10, -3, 0]];
    let (mut pw, mut neg) = (g.clone(), Vec::new());
    for _ in 0..4 { pw = mp(&pw, &g); neg.push(pw[0][2]) }
    println!("mistake 4, B-C road of -3: (A, C) at powers 2, 3, 4, 5: {:?}", neg);
    let (mut mx, mut grow) = (w.clone(), Vec::new());
    for _ in 0..4 { mx = compose(&mx, &w, &|x, y| x.max(y), &|x, y| x + y); grow.push(mx[0][2]) }
    println!("mistake 5, max in place of min: (A, C) at powers 2, 3, 4, 5: {:?}", grow);
    let fs = [[0usize, 0], [0, 1], [1, 0], [1, 1]];      // every function {0, 1} -> {0, 1}, as its table
    let fc = |f: [usize; 2], g: [usize; 2]| [g[f[0]], g[f[1]]];          // f, then g
    let fx = |f: [usize; 2], g: [usize; 2]| [(f[0] + g[0]) % 2, (f[1] + g[1]) % 2];
    let mut fail = 0;
    for &f in &fs { for &g in &fs { for &k in &fs { if fc(fx(f, g), k) != fx(fc(f, k), fc(g, k)) { fail += 1 } } } }
    println!("mistake 6, functions on {{0, 1}} added pointwise mod 2: bilinearity failures {} of {}", fail, fs.len().pow(3));

    assert!(d[0][2] == 8 && d == vec![vec![0, 5, 8], vec![5, 0, 3], vec![8, 3, 0]]);   // by hand
    assert!(shortest == d[0][2] && bf[2] == d[0][2] && bf == d[0] && cube == d);
    assert!(bad(&d).is_empty() && bw.len() == 2 && st.1 && st.2);
    assert!(yon == n * n && fun == n * n && p == div && trans == 0 && bil == 0);
    assert!(n2[0][1] == 13 && ordinary[0][2] == 15 && neg[3] < neg[0] && grow[3] > grow[0] && fail > 0);
    println!("ALL CHECKS PASS");
}

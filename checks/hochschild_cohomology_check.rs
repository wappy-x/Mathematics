// Hochschild cohomology -- the check behind the card.  std only.  An algebra is a
// table tab[i][j] = coordinates of b_i b_j; the bar complex, its exact ranks, the
// periodic resolution and separability are built here, as in the Python check.
type Tab = Vec<Vec<Vec<i128>>>;

fn gcd(a: i128, b: i128) -> i128 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn rank(vecs: &[Vec<i128>], p: i128) -> usize { // over Q by integer elimination, or mod p
    let md = |x: i128| if p > 0 { x.rem_euclid(p) } else { x };
    let mut basis: Vec<(usize, Vec<i128>)> = vec![];
    for v0 in vecs {
        let mut v: Vec<i128> = v0.iter().map(|&x| md(x)).collect();
        for (c, b) in &basis {
            if v[*c] != 0 {
                let (bc, vc) = (b[*c], v[*c]);
                v = v.iter().zip(b).map(|(&x, &y)| md(bc.checked_mul(x).unwrap() - vc.checked_mul(y).unwrap())).collect();
                if p == 0 {
                    let g = v.iter().fold(0, |g, &x| gcd(g, x));
                    if g > 1 { v = v.iter().map(|&x| x / g).collect(); } } } }
        if let Some(c) = v.iter().position(|&x| x != 0) { basis.push((c, v)); } }
    basis.len()
}

fn unit(m: usize, k: usize) -> Vec<i128> { (0..m).map(|i| (i == k) as i128).collect() }
fn act(tab: &Tab, e: &[i128], a: &[i128]) -> Vec<i128> { // e = sum b_i (x) b_j acting: b_i a b_j
    let m = tab.len();
    let mut out = vec![0; m];
    for i in 0..m { for j in 0..m { for k in 0..m { for s in 0..m { for t in 0..m {
        out[t] += e[m * i + j] * a[k] * tab[i][k][s] * tab[s][j][t]; } } } } }
    out
}
fn mul(tab: &Tab, u: &[i128], w: &[i128]) -> Vec<i128> {
    let m = tab.len();
    (0..m).map(|k| (0..m).flat_map(|i| (0..m).map(move |j| (i, j))).map(|(i, j)| u[i] * w[j] * tab[i][j][k]).sum()).collect()
}

fn tuples(m: usize, n: usize) -> Vec<Vec<usize>> { // all n-tuples in the order of itertools.product
    let mut out = vec![vec![]];
    for _ in 0..n { out = out.iter().flat_map(|t| (0..m).map(move |c| { let mut s = t.clone(); s.push(c); s })).collect(); }
    out
}

fn idx(m: usize, t: &[usize]) -> usize { t.iter().fold(0, |a, &c| a * m + c) }
fn delta(tab: &Tab, f: &[i128], n: usize) -> Vec<i128> { // f flat: f(tuple) at m * idx(tuple)
    let m = tab.len();
    let get = |t: &[usize]| f[m * idx(m, t)..m * idx(m, t) + m].to_vec();
    let mut out = vec![];
    for t in tuples(m, n + 1) {
        let mut v = mul(tab, &unit(m, t[0]), &get(&t[1..]));
        for i in 1..=n {
            for c in 0..m {
                let coef = tab[t[i - 1]][t[i]][c];
                if coef != 0 {
                    let mut s = t[..i - 1].to_vec(); s.push(c); s.extend_from_slice(&t[i + 1..]);
                    let sg = if i % 2 == 1 { -1 } else { 1 };
                    v = v.iter().zip(get(&s)).map(|(a, b)| a + sg * coef * b).collect(); } } }
        let w = mul(tab, &get(&t[..n]), &unit(m, t[n]));
        let sg = if (n + 1) % 2 == 1 { -1 } else { 1 };
        out.extend(v.iter().zip(w).map(|(a, b)| a + sg * b));
    }
    out
}

fn dmat(tab: &Tab, n: usize) -> Vec<Vec<i128>> {
    let m = tab.len();
    (0..m.pow(n as u32 + 1)).map(|k| delta(tab, &unit(m.pow(n as u32 + 1), k), n)).collect()
}

fn hh(tab: &Tab, top: usize, p: i128) -> (Vec<i128>, Vec<i128>) {
    let m = tab.len() as i128;
    let r: Vec<i128> = (0..=top).map(|n| rank(&dmat(tab, n), p) as i128).collect();
    ((0..=top).map(|n| m.pow(n as u32 + 1) - r[n] - if n > 0 { r[n - 1] } else { 0 }).collect(), r)
}

fn x2(t: i128) -> Tab { vec![vec![vec![1, 0], vec![0, 1]], vec![vec![0, 1], vec![t, 0]]] }
fn separable(tab: &Tab, one: &[i128], p: i128) -> bool {
    let m = tab.len();
    let mut cols = vec![];
    for i in 0..m { for j in 0..m {
        let mut v = vec![];
        for k in 0..m { for a in 0..m { for b in 0..m {
            v.push(tab[k][i][a] * (b == j) as i128 - (a == i) as i128 * tab[j][k][b]); } } }
        v.extend_from_slice(&tab[i][j]);
        cols.push(v); } }
    let mut rhs = vec![0; m * m * m]; rhs.extend_from_slice(one);
    let r = rank(&cols, p); cols.push(rhs); r == rank(&cols, p)
}

fn tmul(e: &[i128], f: &[i128]) -> Vec<i128> { // product in D^e = D (x) D, index 2 i + j
    let mut out = vec![0; 4];
    for a in 0..4 { for b in 0..4 {
        let (i, j, k, l) = (a / 2, a % 2, b / 2, b % 2);
        if i + k < 2 && j + l < 2 { out[2 * (i + k) + j + l] += e[a] * f[b]; } } }
    out
}

fn periodic(d: &Tab, p: i128) -> (bool, Vec<i128>) {
    let (u, v) = (vec![0, -1, 1, 0], vec![0, 1, 1, 0]);
    let lu: Vec<Vec<i128>> = (0..4).map(|b| tmul(&u, &unit(4, b))).collect();
    let lv: Vec<Vec<i128>> = (0..4).map(|b| tmul(&v, &unit(4, b))).collect();
    let mu = |e: &[i128]| -> Vec<i128> { (0..2).map(|a| (0..4).map(|q| e[q] * d[q / 2][q % 2][a]).sum()).collect() };
    let mus: Vec<Vec<i128>> = (0..4).map(|b| mu(&unit(4, b))).collect();
    let exact = tmul(&u, &v) == vec![0; 4] && rank(&lu, 0) == 2 && rank(&lv, 0) == 2 && rank(&mus, 0) == 2
        && lu.iter().all(|c| mu(c) == vec![0, 0]);
    let ru = rank(&(0..2).map(|k| act(d, &u, &unit(2, k))).collect::<Vec<_>>(), p) as i128;
    let rv = rank(&(0..2).map(|k| act(d, &v, &unit(2, k))).collect::<Vec<_>>(), p) as i128;
    (exact, (0..5).map(|n| if n == 0 { 2 - ru } else if n % 2 == 1 { (2 - rv) - ru } else { (2 - ru) - rv }).collect())
}

fn wmul(a: (i128, i128), b: (i128, i128)) -> Vec<((i128, i128), i128)> { // Weyl words x^i d^j
    let (choose, fact) = (|n: i128, k: i128| (0..k).fold(1, |c, r| c * (n - r) / (r + 1)), |t: i128| (1..=t).product::<i128>());
    (0..=a.1.min(b.0)).map(|t| ((a.0 + b.0 - t, a.1 + b.1 - t), fact(t) * choose(b.0, t) * choose(a.1, t))).collect()
}

fn weyl_centre(n: i128, p: i128) -> i128 {
    let get = |l: &Vec<((i128, i128), i128)>, k: (i128, i128)| l.iter().filter(|e| e.0 == k).map(|e| e.1).sum::<i128>();
    let mut cols = vec![];
    for i in 0..=n { for j in 0..=n {
        let mut v = vec![];
        for g in [(1, 0), (0, 1)] { for a in 0..=n + 1 { for b in 0..=n + 1 {
            v.push(get(&wmul(g, (i, j)), (a, b)) - get(&wmul((i, j), g), (a, b))); } } }
        cols.push(v); } }
    (n + 1) * (n + 1) - rank(&cols, p) as i128
}

fn group(p: i128) -> Vec<i128> { // H^n(Z/2, k[G]) with s acting by a -> s a s
    let t: Vec<Vec<i128>> = (0..2).map(|k| act(&x2(1), &[0, 0, 0, 1], &unit(2, k))).collect();
    let shift = |s: i128| -> Vec<Vec<i128>> { (0..2).map(|k| (0..2).map(|i| t[k][i] + s * (i == k) as i128).collect()).collect() };
    let (rt, rn) = (rank(&shift(-1), p) as i128, rank(&shift(1), p) as i128);
    (0..5).map(|n| if n == 0 { 2 - rt } else if n % 2 == 1 { (2 - rn) - rt } else { (2 - rt) - rn }).collect()
}

fn yn(b: bool) -> &'static str { if b { "yes" } else { "no" } }
fn main() {
    let d = x2(0);
    let m2: Tab = (0..4).map(|r| (0..4).map(|s| if r % 2 == s / 2 { unit(4, 2 * (r / 2) + s % 2) } else { vec![0; 4] }).collect()).collect();
    let one2 = vec![1, 0, 0, 1];
    let (dq, rq) = hh(&d, 4, 0);
    let (d2, _) = hh(&x2(1), 4, 2);
    let ((ok, pq), (ok2, p2)) = (periodic(&d, 0), periodic(&d, 2));
    println!("A = Q[x]/(x^2): cochain dimensions {:?}; ranks of delta_0..delta_4: {:?}", (1..6).map(|n| 2i128.pow(n)).collect::<Vec<_>>(), rq);
    println!("dim HH^0..HH^4, bar resolution: {:?}", dq);
    println!("periodic resolution exact: {}; dim HH^0..HH^4: {:?}", yn(ok), pq);
    let (mut f1, mut f2, mut g) = (vec![0; 8], vec![0; 8], vec![0; 4]);
    f1[6] = 1; f2[7] = 1; g[2] = 1;      // f(x, x) = 1; f(x, x) = x; g(x) = 1
    let b1 = dmat(&d, 1);
    let with = |f: &Vec<i128>| { let mut c = b1.clone(); c.push(f.clone()); rank(&c, 0) };
    let dg = delta(&d, &g, 1);
    println!("f(x, x) = 1: delta f = 0: {}; a coboundary: {}", yn(delta(&d, &f1, 2).iter().all(|&x| x == 0)), yn(with(&f1) == rank(&b1, 0)));
    println!("f(x, x) = x: a coboundary: {}; g(x) = 1 gives delta g(x, x) = {:?}, twice f", yn(with(&f2) == rank(&b1, 0)), &dg[6..8]);
    println!("separable: Q[x]/(x^2): {}; Q[x]/(x^2 - 1): {}; M_2(Q): {}", yn(separable(&d, &[1, 0], 0)),
             yn(separable(&x2(1), &[1, 0], 0)), yn(separable(&m2, &one2, 0)));
    let (dt, _) = hh(&x2(1), 2, 0);
    let (dm, rm) = hh(&m2, 2, 0);
    println!("Q[x]/(x^2 - 1) = Q[Z/2], dim HH^0..HH^2: {:?}", dt);
    println!("M_2(Q): cochain dimensions {:?}; ranks of delta_0..delta_2: {:?}; dim HH^0..HH^2: {:?}", [4, 16, 64], rm, dm);
    println!("M_2(Q): all derivations {}, inner derivations {}", 16 - rm[1], rm[0]);
    println!("F_2[Z/2] = F_2[y]/(y^2), y = 1 + s: dim HH^0..HH^4, bar: {:?}; periodic: {:?}", d2, p2);
    let (hg, hq) = (group(2), group(0));
    println!("H^n(Z/2, k[G] by conjugation), cyclic formula, n = 0..4: over F_2 {:?}; over Q {:?}", hg, hq);
    let (wq, w3) = (weyl_centre(3, 0), weyl_centre(3, 3));
    println!("Weyl algebra, words x^i d^j with i, j <= 3: centre over Q {}, over F_3 {}", wq, w3);
    assert!(dq == pq && pq == vec![2, 1, 1, 1, 1] && ok && ok2);
    assert!(d2 == p2 && p2 == hg && hg == vec![2; 5]);
    assert!(dm == vec![1, 0, 0] && separable(&m2, &one2, 0) && !separable(&d, &[1, 0], 0));
    assert!(dt == vec![2, 0, 0] && hq == vec![2, 0, 0, 0, 0] && separable(&x2(1), &[1, 0], 0));
    assert!(dg[6..8] == [0, 2] && with(&f1) == rank(&b1, 0) + 1);
    assert!(wq == 1 && w3 == 4);
    println!("ALL CHECKS PASS");
}

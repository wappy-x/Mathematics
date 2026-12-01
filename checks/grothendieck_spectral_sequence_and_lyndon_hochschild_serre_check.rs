// The Grothendieck spectral sequence -- the same check as the Python, in Rust.
// No crates.  It finds dim H^n(S3, F3) for n = 0..8 by two roads that share no
// step: road 1 reads the Lyndon-Hochschild-Serre page E2 = H^p(Z/2, H^q(Z/3, F3));
// road 2 builds a free resolution of F3 over the group algebra F3[S3] by linear algebra.
const TOP: usize = 8;
type M = Vec<Vec<i64>>;

fn reduce(rows: &M, ncols: usize, p: i64) -> (M, Vec<usize>) { // row reduction mod p
    let (mut rows, mut piv) = (rows.clone(), Vec::new());
    for c in 0..ncols {
        let r = piv.len();
        let k = match (r..rows.len()).find(|&i| rows[i][c] % p != 0) { Some(k) => k, None => continue };
        rows.swap(r, k);
        let mut inv = 1;
        for _ in 0..p - 2 { inv = inv * rows[r][c] % p }
        rows[r] = rows[r].iter().map(|x| x * inv % p).collect();
        for i in 0..rows.len() {
            if i != r && rows[i][c] % p != 0 {
                let f = rows[i][c];
                let pr = rows[r].clone();
                rows[i] = rows[i].iter().zip(pr.iter()).map(|(x, y)| (x - f * y).rem_euclid(p)).collect();
            }
        }
        piv.push(c);
    }
    rows.truncate(piv.len());
    (rows, piv)
}

fn nullspace(rows: &M, ncols: usize, p: i64) -> M { // a basis of {x : every row . x = 0} mod p
    let (red, piv) = reduce(rows, ncols, p);
    let mut out = Vec::new();
    for f in (0..ncols).filter(|c| !piv.contains(c)) {
        let mut v = vec![0; ncols];
        v[f] = 1;
        for (row, &c) in red.iter().zip(piv.iter()) { v[c] = (-row[f]).rem_euclid(p) }
        out.push(v);
    }
    out
}

fn act(g: usize, v: &[i64], mul: &[Vec<usize>]) -> Vec<i64> { // group element g times a vector of A^r
    let (m, mut out) = (mul.len(), vec![0; v.len()]);
    for b in (0..v.len()).step_by(m) {
        for h in 0..m { out[b + mul[g][h]] = v[b + h] }
    }
    out
}

fn resolve(mul: &[Vec<usize>], p: i64) -> (Vec<i64>, Vec<i64>) { // road 2: dims of H^n(G, F_p)
    let (m, mut r) = (mul.len(), 1usize);
    let mut kernel = nullspace(&vec![vec![1; m]], m, p);
    let (mut ranks, mut drank) = (vec![1i64], Vec::<i64>::new());
    for n in 0..=TOP {
        let (mut gens, mut span): (M, M) = (Vec::new(), Vec::new());
        for v in &kernel { // pick A-module generators of the kernel, greedily
            let mut trial = span.clone();
            for g in 0..m { trial.push(act(g, v, mul)) }
            let red = reduce(&trial, m * r, p).0;
            if red.len() > span.len() { gens.push(v.clone()); span = red }
        }
        let cob: M = gens.iter().map(|g| (0..r).map(|i| g[i * m..(i + 1) * m].iter().sum::<i64>() % p).collect()).collect();
        drank.push(reduce(&cob, r, p).1.len() as i64);
        if n < TOP {
            let cols: M = gens.iter().flat_map(|g| (0..m).map(move |h| act(h, g, mul))).collect();
            let rows: M = (0..m * r).map(|i| cols.iter().map(|c| c[i]).collect()).collect();
            kernel = nullspace(&rows, cols.len(), p);
        }
        r = gens.len();
        ranks.push(r as i64);
    }
    let dims = (0..=TOP).map(|n| ranks[n] - drank[n] - if n > 0 { drank[n - 1] } else { 0 }).collect();
    (dims, ranks)
}

fn cyclic(n: usize) -> Vec<Vec<usize>> { (0..n).map(|a| (0..n).map(|b| (a + b) % n).collect()).collect() }

fn times(x: &[i64], y: &[i64], p: i64) -> Vec<i64> {
    let n = x.len();
    (0..n).map(|j| (0..n).map(|i| x[i] * y[(j + n - i) % n]).sum::<i64>() % p).collect()
}

fn ext_z(a: i64, k: i64) -> [i64; 3] { // orders of Ext^0, Ext^1, Ext^2 over Z from Z/a to Z/k
    let mut im: Vec<i64> = (0..k).map(|x| a * x % k).collect();
    im.sort();
    im.dedup();
    [(0..k).filter(|x| a * x % k == 0).count() as i64, k / im.len() as i64, 1]
}

struct Lhs { page: M, eps: Vec<i64>, dimn: Vec<i64>, diag: Vec<i64>, lifts: M }

fn lhs(n: usize, k: usize, p: i64) -> Lhs { // road 1: E2[q][a] = dim H^a(Z/2, H^q(Z/n, F_p))
    let phi = |x: &[i64]| -> Vec<i64> { (0..n).map(|j| (0..n).filter(|i| i * k % n == j).map(|i| x[i]).sum::<i64>() % p).collect() };
    let d = |q: usize| -> Vec<i64> {
        if q % 2 == 1 { let mut v = vec![0; n]; v[0] = p - 1; v[1] = 1; v } else { vec![1; n] }
    };
    let every: M = (0..p.pow(n as u32)).map(|c| (0..n).map(|i| c / p.pow(i as u32) % p).collect()).collect();
    let (mut f, mut eps) = (vec![0i64; n], vec![1i64]);
    f[0] = 1;
    let mut lifts = vec![f.clone()];
    for q in 1..=TOP { // lift the swap t -> t^k to the periodic resolution
        let target = times(&phi(&d(q)), &f, p);
        f = every.iter().find(|x| times(&d(q), x, p) == target).unwrap().clone();
        eps.push(f.iter().sum::<i64>() % p); // the swap acts on H^q(Z/n, F_p) by this number
        lifts.push(f.clone());
    }
    let cob: Vec<i64> = (0..=TOP).map(|q| if q % 2 == 0 { 0 } else { n as i64 % p }).collect();
    let dimn: Vec<i64> = (0..=TOP).map(|q| 1 - (cob[q] != 0) as i64 - (q > 0 && cob[q - 1] != 0) as i64).collect();
    let z2 = |lam: i64, a: usize| -> i64 {
        let c: Vec<i64> = (0..=TOP).map(|b| if b % 2 == 0 { (lam - 1).rem_euclid(p) } else { (lam + 1) % p }).collect();
        1 - (c[a] != 0) as i64 - (a > 0 && c[a - 1] != 0) as i64
    };
    let page: M = (0..=TOP).map(|q| (0..=TOP).map(|a| if dimn[q] != 0 { z2(eps[q], a) } else { 0 }).collect()).collect();
    let diag = (0..=TOP).map(|s| (0..=s).map(|q| page[q][s - q]).sum()).collect();
    Lhs { page, eps, dimn, diag, lifts }
}

fn main() {
    let perms: [[usize; 3]; 6] = [[0, 1, 2], [0, 2, 1], [1, 0, 2], [1, 2, 0], [2, 0, 1], [2, 1, 0]];
    let s3: Vec<Vec<usize>> = perms.iter().map(|a| perms.iter().map(|b| {
        let c = [a[b[0]], a[b[1]], a[b[2]]];
        perms.iter().position(|x| *x == c).unwrap()
    }).collect()).collect();
    let main_ss = lhs(3, 2, 3);
    let (page, road1) = (&main_ss.page, &main_ss.diag);
    let (road2, ranks) = resolve(&s3, 3);
    let fixed: Vec<i64> = (0..=TOP).map(|q| page[q][0]).collect();
    let mut homs = 0;
    for c in 0..729i64 {
        let f: Vec<i64> = (0..6).map(|i| c / 3i64.pow(i) % 3).collect();
        if (0..6).all(|a| (0..6).all(|b| (f[s3[a][b]] - f[a] - f[b]).rem_euclid(3) == 0)) { homs += 1 }
    }
    println!("S3: 6 elements; N = Z/3, the rotations, 3 elements; Q = S3/N = Z/2, the swap; bar cochains in degree 4: 6^4 = {}", 6i64.pow(4));
    println!("H^q(Z/3, F3) dims, q = 0..{}: {:?}", TOP, main_ss.dimn);
    println!("lifts c_q, q = 0..4, coefficients of 1, t, t^2, each found among {}: {:?}", 3i64.pow(3), &main_ss.lifts[..5]);
    println!("swap acts on H^q(Z/3, F3) by (mod 3, 2 means -1): {:?}", main_ss.eps);
    println!("part fixed by the swap, dims: {:?}", fixed);
    println!("guessing the sign (-1)^q instead, fixed dims: {:?}", (0..=TOP).map(|q| 1 - q % 2).collect::<Vec<_>>());
    println!("E2 page dims, rows q = 8 down to 0, columns p = 0..4:");
    for q in (0..=TOP).rev() { println!("  q = {}: {:?}", q, &page[q][..5]) }
    println!("road 1, sum of E2 along p + q = n: {:?}", road1);
    println!("road 2, free resolution over F3[S3], free ranks n = 0..{}: {:?}", TOP + 1, ranks);
    println!("road 2, dim H^n(S3, F3): {:?}", road2);
    println!("homomorphisms S3 -> F3 among all 729 maps: {}, so dim H^1 = 0", homs);
    println!("five-term sequence dims, S3 and F3: {:?}", [page[0][1], road2[1], page[1][0], page[0][2], road2[2]]);
    let naive = lhs(3, 1, 3).diag;
    let z6 = resolve(&cyclic(6), 3).0;
    println!("mistake 1, ignore the swap: {:?}; that is Z/6, by resolution: {:?}", naive, z6);
    let z4ss = lhs(2, 1, 2);
    let z4 = resolve(&cyclic(4), 2).0;
    println!("mistake 2, Z/4 over N = Z/2 with F2, E2 sums read as the answer: {:?}", z4ss.diag);
    println!("          true dim H^n(Z/4, F2), by resolution: {:?}", z4);
    println!("          five-term sequence dims: {:?}", [z4ss.page[0][1], z4[1], z4ss.page[1][0], z4ss.page[0][2], z4[2]]);
    let moved = perms[s3[s3[3][2]][4]]; // rotation, then the swap of 0 and 1, then back
    let z3 = resolve(&cyclic(3), 3).0;
    println!("mistake 3, H = {{e, swap of 0 and 1}}: a rotation conjugates the swap to ({}, {}, {}), outside H", moved[0], moved[1], moved[2]);
    println!("          H^q(Z/2, F3) dims {:?}, so the pretend E2 sums are H^n(Z/3, F3): {:?}", lhs(2, 1, 3).dimn, z3);
    let inner = ext_z(2, 4); // F1 = Hom(Z/2, -) on Z/4; then F2 = Hom(Z/2, -) again
    let bad: Vec<[i64; 3]> = (0..3).map(|q| ext_z(2, inner[q])).collect();
    let pred: Vec<i64> = (0..3).map(|n| bad[0][n] * if n > 0 { bad[1][n - 1] } else { 1 } * if n > 1 { bad[2][n - 2] } else { 1 }).collect();
    println!("hypothesis fails, F1 = F2 = Hom(Z/2, -) over Z on Z/4: R^1 F2(Z/2) order {}", bad[0][1]);
    println!("          E2 diagonal orders {:?}; true Ext^n(Z/2, Z/4) orders {:?}", pred, ext_z(2, 4));
    assert!(road1 == &road2); // two roads, one answer
    assert!(road2 == (0..=TOP).map(|n| if n % 4 == 0 || n % 4 == 3 { 1 } else { 0 }).collect::<Vec<i64>>());
    assert!(homs == 3i64.pow(road2[1] as u32)); // degree 1 a third way
    assert!(naive == z6 && naive != road2); // the swap matters
    assert!(z4 == vec![1; TOP + 1] && z4ss.diag[2] == 3); // E2 is not the answer for Z/4
    assert!(pred == vec![2, 4, 2] && ext_z(2, 4) == [2, 2, 1]); // without acyclicity, E2 misleads
    println!("ALL CHECKS PASS");
}

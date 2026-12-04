// Modules, comodules and integrals of Hopf algebras -- the same check as the Python, in Rust.
// No crates.  All arithmetic is exact, modulo a prime.  Sweedler's H_4 (basis 1, g, x, gx
// with g^2 = 1, x^2 = 0, xg = -gx) is worked mod 5; the group algebra of S_3 mod 2, 3, 5, 7.
type M = Vec<Vec<i64>>;
const P: i64 = 5;
const NAMES: [&str; 4] = ["1", "g", "x", "gx"];          // basis g^a x^b sits at index a + 2b
const DELTA: [&[(usize, usize)]; 4] = [&[(0, 0)], &[(1, 1)], &[(2, 0), (1, 2)], &[(3, 1), (0, 3)]];
const EPS: [i64; 4] = [1, 1, 0, 0];                        // counit of each basis element

fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn sg(a: i64) -> i64 { let a = a.rem_euclid(P); if a > P / 2 { a - P } else { a } }
fn show(u: &[i64]) -> String {                             // an element of H_4 written out
    let mut s = String::new();
    for (k, n) in NAMES.iter().enumerate() {
        let c = sg(u[k]);
        if c == 0 { continue }
        s += if s.is_empty() { if c < 0 { "-" } else { "" } } else if c < 0 { " - " } else { " + " };
        if c.abs() != 1 { s += &format!("{} ", c.abs()) }
        s += n;
    }
    if s.is_empty() { "0".to_string() } else { s }
}
fn mul(u: &[i64], v: &[i64]) -> Vec<i64> {                 // g^a x^b g^c x^d = (-1)^(bc) g^(a+c) x^(b+d)
    let mut out = vec![0; 4];
    for i in 0..4 { for j in 0..4 {
        let (a, b, c, d) = (i % 2, i / 2, j % 2, j / 2);
        if b + d < 2 {
            let k = (a + c) % 2 + 2 * (b + d);
            let sign = if b * c == 1 { -1 } else { 1 };
            out[k] = (out[k] + sign * u[i] * v[j]).rem_euclid(P);
        }
    } }
    out
}
fn lin(im: &[Vec<i64>], u: &[i64]) -> Vec<i64> { (0..4).map(|k| (0..4).map(|i| u[i] * im[i][k]).sum::<i64>().rem_euclid(P)).collect() }
fn mm(a: &M, b: &M, p: i64) -> M {                         // matrix product mod p
    (0..a.len()).map(|i| (0..b[0].len()).map(|j| (0..b.len()).map(|t| a[i][t] * b[t][j]).sum::<i64>().rem_euclid(p)).collect()).collect()
}
fn kron(a: &M, b: &M) -> M {                               // the matrix of A (x) B
    let (n, m) = (a.len(), b.len());
    (0..n * m).map(|r| (0..n * m).map(|c| (a[r / m][c / m] * b[r % m][c % m]).rem_euclid(P)).collect()).collect()
}
fn comb(u: &[i64], r: &[M]) -> M {                         // the matrix of the element u
    let n = r[0].len();
    (0..n).map(|i| (0..n).map(|j| (0..4).map(|k| u[k] * r[k][i][j]).sum::<i64>().rem_euclid(P)).collect()).collect()
}
fn unit(i: usize) -> Vec<i64> { (0..4).map(|j| (i == j) as i64).collect() }
fn is_module(r: &[M]) -> bool {                            // R(e_i) R(e_j) = R(e_i e_j) for all sixteen pairs
    (0..4).all(|i| (0..4).all(|j| mm(&r[i], &r[j], P) == comb(&mul(&unit(i), &unit(j)), r)))
}
fn tensor(r1: &[M], r2: &[M]) -> Vec<M> {                  // h acts on v (x) w as the sum of h1 v (x) h2 w
    let n = r1[0].len() * r2[0].len();
    (0..4).map(|h| (0..n).map(|i| (0..n).map(|j| DELTA[h].iter().map(|&(a, b)| kron(&r1[a], &r2[b])[i][j]).sum::<i64>().rem_euclid(P)).collect()).collect()).collect()
}
fn pw(b: i64, e: i64, p: i64) -> i64 { (0..e).fold(1, |acc, _| acc * b % p) }
fn rank(rows: &[Vec<i64>], p: i64) -> usize {              // Gaussian elimination mod p
    let mut rows: Vec<Vec<i64>> = rows.iter().map(|x| x.iter().map(|a| a.rem_euclid(p)).collect()).collect();
    let mut r = 0;
    for c in 0..rows[0].len() {
        let piv = match (r..rows.len()).find(|&i| rows[i][c] != 0) { Some(i) => i, None => continue };
        rows.swap(r, piv);
        let iv = pw(rows[r][c], p - 2, p);
        rows[r] = rows[r].iter().map(|a| a * iv % p).collect();
        for i in 0..rows.len() {
            if i != r && rows[i][c] != 0 {
                let f = rows[i][c];
                rows[i] = (0..rows[i].len()).map(|k| (rows[i][k] - f * rows[r][k]).rem_euclid(p)).collect();
            }
        }
        r += 1;
    }
    r
}
fn tr(m: &M) -> M { (0..m[0].len()).map(|j| m.iter().map(|row| row[j]).collect()).collect() }
fn comodules(p: i64, delta: &[Vec<((usize, usize), i64)>], ep: [i64; 2]) -> (usize, Vec<M>) {
    let ms: Vec<M> = (0..p.pow(4)).map(|n| vec![vec![n % p, n / p % p], vec![n / p / p % p, n / p / p / p % p]]).collect();
    let mut cnt = 0;
    for a in &ms { for b in &ms {
        let m = [a, b];
        let co = (0..2).all(|j| (0..2).all(|k| mm(m[j], m[k], p) == (0..2).map(|r| (0..2).map(|c| (0..2).map(|i|
            delta[i].iter().filter(|e| e.0 == (j, k)).map(|e| e.1).sum::<i64>() * m[i][r][c]).sum::<i64>() % p).collect()).collect::<M>()));
        let id = (0..2).all(|r| (0..2).all(|c| (ep[0] * a[r][c] + ep[1] * b[r][c]) % p == (r == c) as i64));
        if co && id { cnt += 1 }
    } }
    (cnt, ms)
}
fn main() {
    let e: Vec<Vec<i64>> = (0..4).map(unit).collect();
    let (one, g, x, gx, zero) = (e[0].clone(), e[1].clone(), e[2].clone(), e[3].clone(), vec![0i64; 4]);
    let eps = |u: &[i64]| (0..4).map(|i| u[i] * EPS[i]).sum::<i64>().rem_euclid(P);
    let s: Vec<Vec<i64>> = vec![one.clone(), g.clone(), vec![0, 0, 0, P - 1], x.clone()];   // S(x) = -gx, S(gx) = x
    let (lam, lam_r) = (vec![0, 0, 1, 1], vec![0, 0, 1, P - 1]);
    let left: Vec<Vec<i64>> = (0..P.pow(4)).map(|n| (0..4).map(|i| n / P.pow(i) % P).collect::<Vec<i64>>())
        .filter(|u| mul(&g, u) == *u && mul(&x, u) == zero).collect();
    let nil = [&x, &gx].iter().all(|a| [&x, &gx].iter().all(|b| mul(a, b) == zero));
    let anti: Vec<Vec<i64>> = (0..4).map(|h| (0..4).map(|k| DELTA[h].iter().map(|&(a, b)| mul(&s[a], &e[b])[k]).sum::<i64>() % P).collect()).collect();
    let s2 = lin(&s, &s[2]);
    println!("H_4 over F_{}: left integral L = {}", P, show(&lam));
    println!("g L = {}, x L = {}, eps(L) = {}, L L = {}", show(&mul(&g, &lam)), show(&mul(&x, &lam)), eps(&lam), show(&mul(&lam, &lam)));
    println!("right integral R = {}: R g = {}, R x = {}", show(&lam_r), show(&mul(&lam_r, &g)), show(&mul(&lam_r, &x)));
    println!("search of all {} elements: {} left integrals, the multiples of {}; eps nonzero on {}",
             P.pow(4), left.len(), show(&left[1]), left.iter().filter(|u| eps(u) != 0).count());
    println!("ideal spanned by x and gx multiplies to zero: {}", yn(nil));
    println!("antipode: S(x) = {}, S(S(x)) = {}, S(S(S(S(x)))) = {}", show(&s[2]), show(&s2), show(&lin(&s, &lin(&s, &s2))));
    println!("sum of S(h1) h2 for h = 1, g, x, gx: {}", anti.iter().map(|a| show(a)).collect::<Vec<_>>().join(", "));
    let (rg, rx): (M, M) = (vec![vec![1, 0], vec![0, P - 1]], vec![vec![0, 0], vec![1, 0]]);
    let i2: M = vec![vec![1, 0], vec![0, 1]];
    let v: Vec<M> = vec![i2.clone(), rg.clone(), rx.clone(), mm(&rg, &rx, P)];   // x sends v0 to v1
    let vv = tensor(&v, &v);
    let leib: M = (0..4).map(|i| (0..4).map(|j| (kron(&rx, &i2)[i][j] + kron(&i2, &rx)[i][j]) % P).collect()).collect();
    let naive = vec![kron(&i2, &i2), kron(&rg, &rg), leib.clone(), mm(&kron(&rg, &rg), &leib, P)];
    let vd: Vec<M> = (0..4).map(|h| tr(&comb(&s[h], &v))).collect();          // the dual: (h f)(v) = f(S(h) v)
    let vbad: Vec<M> = v.iter().map(tr).collect();                             // transposing with no antipode
    let ev: Vec<i64> = (0..4).map(|k| (k / 2 == k % 2) as i64).collect();
    let evok = tensor(&vd, &v).iter().enumerate().all(|(h, m)| (0..4).all(|c| (0..4).map(|r| ev[r] * m[r][c]).sum::<i64>() % P == ev[c] * EPS[h]));
    let triv: Vec<M> = EPS.iter().map(|&a| vec![vec![a]]).collect();
    println!("V (x) V, x acting as x (x) 1 + g (x) x, is a module: {}", yn(is_module(&vv)));
    println!("V (x) V, x acting as x (x) 1 + 1 (x) x, is a module: {}; x x then acts with entry {}",
             yn(is_module(&naive)), mm(&leib, &leib, P).iter().flatten().map(|&a| sg(a)).max().unwrap());
    println!("V (x) trivial module, acting through eps, equals V: {}", yn(tensor(&v, &triv) == v));
    println!("dual through S is a module: {}; evaluation V* (x) V -> k respects the action: {}", yn(is_module(&vd)), yn(evok));
    println!("dual by transposing alone is a module: {}", yn(is_module(&vbad)));
    let inv: Vec<[i64; 2]> = (0..P * P).map(|n| [n / P, n % P]).filter(|u| *u != [0, 0] && [&rg, &rx].iter().all(|m|
        (u[0] * (m[1][0] * u[0] + m[1][1] * u[1]) - u[1] * (m[0][0] * u[0] + m[0][1] * u[1])).rem_euclid(P) == 0)).collect();
    println!("lines in V kept by g and x: {}, through {:?}, so V has no splitting", inv.len() as i64 / (P - 1), inv[0]);
    let prods: Vec<Vec<i64>> = [&one, &g].iter().flat_map(|k| [&one, &x].map(|b| mul(k, b))).collect();
    let a: Vec<Vec<i64>> = vec![one.clone(), x.clone(), gx.clone()];
    let closed = a.iter().all(|p| a.iter().all(|q| rank(&[a.clone(), vec![mul(p, q)]].concat(), P) == 3));
    let with_g = rank(&[a.clone(), vec![g.clone()]].concat(), P);
    println!("K = span(1, g), dimension 2: K 1 and K x together have rank {}, so H_4 is free over K, 4 = 2 x 2", rank(&prods, P));
    println!("A = span(1, x, gx): closed under products {}, dimension 3, 4 mod 3 = {}, contains g {}", yn(closed), 4 % 3, yn(with_g == 3));
    let perms: [[usize; 3]; 6] = [[0, 1, 2], [1, 2, 0], [2, 0, 1], [1, 0, 2], [0, 2, 1], [2, 1, 0]];
    let idx = |q: [usize; 3]| perms.iter().position(|&r| r == q).unwrap();
    let comp = |a: [usize; 3], b: [usize; 3]| [a[b[0]], a[b[1]], a[b[2]]];
    let gmul = |u: &[i64], v: &[i64], p: i64| { let mut out = vec![0i64; 6];
        for i in 0..6 { for j in 0..6 { let k = idx(comp(perms[i], perms[j])); out[k] = (out[k] + u[i] * v[j]) % p } } out };
    for p in [2i64, 3, 5, 7] {
        let (l, ep) = (vec![1i64; 6], 6 % p);
        let sq = gmul(&l, &l, p);
        let moves: Vec<Vec<usize>> = [perms[3], perms[1]].iter().map(|&t| perms.iter().map(|&q| idx(comp(t, q))).collect()).collect();
        let dig = |n: i64, i: usize| n / p.pow(i as u32) % p;
        let ints: Vec<i64> = (0..p.pow(6)).filter(|&n| moves.iter().all(|t| (0..6).all(|i| dig(n, t[i]) == dig(n, i)))).collect();
        let good = ints.iter().filter(|&&n| (0..6).map(|i| dig(n, i)).sum::<i64>() % p != 0).count();
        let c = pw(6, p - 2, p);
        let wit = if ep != 0 { format!("e = {} L has e e = e: {}", c, yn(gmul(&vec![c; 6], &vec![c; 6], p) == vec![c; 6])) }
                  else { format!("L L = 0: {}", yn(sq == vec![0; 6])) };
        println!("S_3 mod {}: eps(L) = {}; L L = {} times L; integrals by search {}, eps nonzero on {}; {}", p, ep, sq[0], ints.len(), good, wit);
        assert!(sq == vec![ep; 6] && ints.len() as i64 == p && (good > 0) == (ep != 0));
    }
    for p in [2i64, 3] {
        let (gr, ms) = comodules(p, &[vec![((0, 0), 1)], vec![((1, 1), 1)]], [1, 1]);                   // k[Z/2]
        let (fnc, _) = comodules(p, &[vec![((0, 0), 1), ((1, 1), 1)], vec![((0, 1), 1), ((1, 0), 1)]], [1, 0]); // k^(Z/2)
        let id: M = vec![vec![1, 0], vec![0, 1]];
        let idem = ms.iter().filter(|m| mm(m, m, p) == **m).count();
        let invo = ms.iter().filter(|m| mm(m, m, p) == id).count();
        println!("F_{}^2: comodules over k[Z/2] {}, gradings (A A = A) {}; comodules over k^(Z/2) {}, actions (A A = 1) {}", p, gr, idem, fnc, invo);
        assert!(gr == idem && fnc == invo);
    }
    assert!(mul(&g, &lam) == lam && mul(&x, &lam) == zero && eps(&lam) == 0 && nil);
    assert!(left.len() as i64 == P && left.iter().all(|u| *u == vec![0, 0, u[2], u[2]]));
    assert!(is_module(&vv) && !is_module(&naive) && is_module(&vd) && evok && !is_module(&vbad));
    assert!((0..4).all(|h| anti[h] == if EPS[h] == 1 { one.clone() } else { zero.clone() }) && s2 == vec![0, 0, P - 1, 0]);
    assert!(rank(&prods, P) == 4 && inv.len() as i64 == P - 1 && closed && with_g == 4);
    println!("ALL CHECKS PASS");
}

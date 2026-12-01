// Group extensions and second cohomology -- the same check as the Python, in Rust.  No crates.
// G is a multiplication table on 0..n-1 (0 is the identity), A is the clock Z/m, g acts on A by u[g].
// Classes are counted by listing every cochain, again by rank mod p, and their groups named by products.
type T = Vec<Vec<usize>>;

fn tuples(m: i64, len: usize) -> Vec<Vec<i64>> {          // all words of length len over 0..m, in order
    (0..len).fold(vec![vec![]], |out: Vec<Vec<i64>>, _| out.iter()
        .flat_map(|w| (0..m).map(move |x| [w.clone(), vec![x]].concat())).collect())
}

fn d1(g: &T, m: i64, u: &[i64], c: &[i64]) -> Vec<i64> {   // (dc)(g, h) = c(g) + g.c(h) - c(gh)
    let n = g.len();
    (0..n * n).map(|i| { let (a, b) = (i / n, i % n); (c[a] + u[a] * c[b] - c[g[a][b]]).rem_euclid(m) }).collect()
}

fn d2(g: &T, m: i64, u: &[i64], f: &[i64]) -> Vec<i64> {   // (df)(g, h, k): zero for a 2-cocycle
    let n = g.len();
    (0..n * n * n).map(|i| { let (a, b, k) = (i / (n * n), i / n % n, i % n);
        (u[a] * f[b * n + k] - f[g[a][b] * n + k] + f[a * n + g[b][k]] - f[a * n + b]).rem_euclid(m) }).collect()
}
fn uniq<X: Ord>(mut v: Vec<X>) -> Vec<X> { v.sort(); v.dedup(); v }
struct Coh { zf: Vec<Vec<i64>>, b2: Vec<Vec<i64>>, classes: Vec<Vec<i64>>, z1: usize, b1: usize }
fn cohomology(g: &T, m: i64, u: &[i64]) -> Coh {           // road one: list every cochain
    let n = g.len();
    let c1 = tuples(m, n);
    let b2 = uniq(c1.iter().map(|c| d1(g, m, u, c)).collect());
    let zf: Vec<Vec<i64>> = tuples(m, n * n).into_iter().filter(|f| d2(g, m, u, f).iter().all(|&x| x == 0)).collect();
    let classes = uniq(zf.iter().map(|f| b2.iter()
        .map(|b| f.iter().zip(b).map(|(x, y)| (x + y) % m).collect::<Vec<i64>>()).min().unwrap()).collect());
    let z1 = c1.iter().filter(|c| d1(g, m, u, c).iter().all(|&x| x == 0)).count();
    let b1 = uniq((0..m).map(|a| (0..n).map(|x| (u[x] * a - a).rem_euclid(m)).collect::<Vec<i64>>()).collect());
    Coh { zf, b2, classes, z1, b1: b1.len() }
}
fn modpow(b: i64, e: i64, p: i64) -> i64 { (0..e).fold(1, |acc, _| acc * b % p) }
fn rank(mut rows: Vec<Vec<i64>>, p: i64) -> usize {       // Gaussian elimination mod a prime p
    let mut r = 0;
    for col in 0..rows[0].len() {
        if let Some(piv) = (r..rows.len()).find(|&i| rows[i][col] != 0) {
            rows.swap(r, piv);
            let inv = modpow(rows[r][col], p - 2, p);
            rows[r] = rows[r].iter().map(|x| x * inv % p).collect();
            for i in (0..rows.len()).filter(|&i| i != r) {
                let t = rows[i][col];
                rows[i] = rows[i].iter().zip(&rows[r]).map(|(x, y)| (x - t * y).rem_euclid(p)).collect();
            }
            r += 1;
        }
    }
    r
}

fn dim_h2(g: &T, p: i64, u: &[i64]) -> (usize, usize, usize) {   // road two: dim C2 - rank d2 - rank d1
    let n = g.len();
    let unit = |k: usize, i: usize| (0..k).map(|j| (j == i) as i64).collect::<Vec<i64>>();
    let r1 = rank((0..n).map(|i| d1(g, p, u, &unit(n, i))).collect(), p);
    let r2 = rank((0..n * n).map(|i| d2(g, p, u, &unit(n * n, i))).collect(), p);
    (n * n - r2 - r1, r2, r1)
}

fn ext(g: &T, m: i64, u: &[i64], f: &[i64]) -> T {        // E_f: the pair (a, g) stored as a*n + g
    let (n, mu) = (g.len(), m as usize);
    (0..mu * n).map(|x| (0..mu * n).map(|y| (((x / n) as i64 + u[x % n] * (y / n) as i64 + f[(x % n) * n + y % n])
        .rem_euclid(m) as usize) * n + g[x % n][y % n]).collect()).collect()
}
fn ident(e: &T) -> usize { (0..e.len()).find(|&x| (0..e.len()).all(|y| e[x][y] == y)).unwrap() }
fn broken(e: &T) -> usize {                                // triples where (xy)z differs from x(yz)
    let r = e.len();
    (0..r * r * r).filter(|i| { let (x, y, z) = (i / (r * r), i / r % r, i % r); e[e[x][y]][z] != e[x][e[y][z]] }).count()
}

fn name(e: &T) -> &'static str {                           // by size, commuting, involution count
    let (r, id) = (e.len(), ident(e));
    let ab = (0..r).all(|x| (0..r).all(|y| e[x][y] == e[y][x]));
    let inv = (0..r).filter(|&x| x != id && e[x][x] == id).count();
    match (r, ab, inv) {
        (4, true, 1) => "Z/4", (4, true, 3) => "Z/2 x Z/2", (6, false, 3) => "S3", (8, true, 7) => "(Z/2)^3",
        (8, true, 3) => "Z/4 x Z/2", (8, true, 1) => "Z/8", (8, false, 5) => "D4", (8, false, 1) => "Q8",
        _ => panic!("unnamed group"),
    }
}

fn complements(e: &T, n: usize) -> (usize, usize) {        // subgroups of size n meeting A in e only
    let (big, id) = (e.len(), ident(e));
    let inv: Vec<usize> = (0..big).map(|x| (0..big).find(|&y| e[x][y] == id).unwrap()).collect();
    let found: Vec<Vec<usize>> = (0..1usize << big).map(|mk| (0..big).filter(|x| mk >> x & 1 == 1).collect::<Vec<usize>>())
        .filter(|s| s.len() == n && s.contains(&id) && s.iter().filter(|&&x| x % n == 0).count() == 1
            && s.iter().all(|&x| s.iter().all(|&y| s.contains(&e[x][y])))).collect();
    let orbits = uniq(found.iter().map(|s| (0..big).step_by(n)
        .map(|t| uniq(s.iter().map(|&x| e[e[t][x]][inv[t]]).collect())).min().unwrap()).collect());
    (found.len(), orbits.len())
}

fn equivalences(e1: &T, e2: &T, n: usize, m: i64) -> usize {   // maps (a, g) -> (a + c(g), g) that respect products
    let phi = |c: &[i64], x: usize| (((x / n) as i64 + c[x % n]) % m) as usize * n + x % n;
    let sz = e1.len();
    tuples(m, n).iter().filter(|c| (0..sz).all(|x| (0..sz).all(|y| phi(c, e1[x][y]) == e2[phi(c, x)][phi(c, y)]))).count()
}
fn sum_f(f: &[i64], n: usize) -> Vec<i64> { (0..n).map(|x| (0..n).map(|k| f[x * n + k]).sum()).collect() }
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }

fn main() {
    let z2: T = vec![vec![0, 1], vec![1, 0]];               // the 2-clock
    let v: T = (0..4).map(|g| (0..4).map(|h| g ^ h).collect()).collect();   // Z/2 x Z/2: 0, a, b, a+b
    let (t1, t4) = (vec![1i64, 1], vec![1i64; 4]);
    let h = cohomology(&z2, 2, &t1);                         // 1. the 2-clock under the 4-clock
    let (dim, r2, r1) = dim_h2(&z2, 2, &t1);
    println!("Z/2 by Z/2: cochains 16, cocycles {}, coboundaries {}, classes {}", h.zf.len(), h.b2.len(), h.classes.len());
    println!("by rank over F2: 4 - rank d2 {} - rank d1 {} = dimension {}, so {} classes", r2, r1, dim, 1 << dim);
    for f in &h.classes {
        let e = ext(&z2, 2, &t1, f);
        println!("class f(1,1) = {}: group {}, complements {}", f[3], name(&e), complements(&e, 2).0);
    }
    let e4 = ext(&z2, 2, &t1, &h.classes[1]);
    let carry = (0..4).all(|x| (0..4).all(|y| e4[x][y] == (x + y) % 4));
    println!("the f(1,1) = 1 group is the 4-clock, (a, g) read as 2a + g: {}; lifts of odd: 1 + 1 = {}, 3 + 3 = {}", yn(carry), e4[1][1], e4[3][3]);
    let hv = cohomology(&v, 2, &t4);                         // 2. central extensions of V by Z/2
    let dv = dim_h2(&v, 2, &t4);
    println!("V by Z/2: cochains 65536, cocycles {}, coboundaries {}, classes {}", hv.zf.len(), hv.b2.len(), hv.classes.len());
    println!("by rank over F2: 16 - rank d2 {} - rank d1 {} = dimension {}, so {} classes", dv.1, dv.2, dv.0, 1 << dv.0);
    let ev: Vec<T> = hv.classes.iter().map(|f| ext(&v, 2, &t4, f)).collect();
    let mut rows: Vec<((usize, usize, usize), &str, &str, usize, usize)> = vec![];
    for e in &ev {
        let q: Vec<usize> = [1, 2, 3].iter().map(|&g| (e[g][g] / 4 + 2 - ident(e) / 4) % 2).collect();
        let s = q[0] + q[1] + q[2];
        let guess = if s == 0 { "(Z/2)^3" } else if q[2] == (q[0] + q[1]) % 2 { "Z/4 x Z/2" } else if s == 1 { "D4" } else { "Q8" };
        rows.push(((q[0], q[1], q[2]), name(e), guess, broken(e), (0..8).filter(|&x| e[x][x] == ident(e)).count() - 1));
    }
    rows.sort();
    for (q, nm, guess, br, iv) in &rows { println!("squares of lifts of a, b, a+b = ({}, {}, {}): {}, {} of order 2; read from the squares {}; broken triples {}", q.0, q.1, q.2, nm, iv, guess, br) }
    let kinds = ["(Z/2)^3", "Z/4 x Z/2", "D4", "Q8"];
    let tally: Vec<usize> = kinds.iter().map(|k| rows.iter().filter(|r| r.1 == *k).count()).collect();
    println!("by type: {}", kinds.iter().zip(&tally).map(|(k, c)| format!("{} {}", k, c)).collect::<Vec<_>>().join(", "));
    let eqv: Vec<Vec<usize>> = ev.iter().map(|e1| ev.iter().map(|e2| equivalences(e1, e2, 4, 2)).collect()).collect();
    let off: usize = (0..8).map(|i| (0..8).filter(|&j| j != i).map(|j| eqv[i][j]).sum::<usize>()).sum();
    let diag = uniq((0..8).map(|i| eqv[i][i]).collect());
    println!("equivalences within a class: {:?}, between classes: {}", diag, off);
    let killed = hv.zf.iter().all(|f| f.iter().map(|x| 4 * x % 2).collect::<Vec<i64>>() == d1(&v, 2, &t4, &sum_f(f, 4)));
    println!("V: dF = |G| f = 0 mod 2, so F(g) = sum of f(g, k) over k is a 1-cocycle, for all {} cocycles: {}", hv.zf.len(), yn(killed));
    let mut split = vec![];                                  // 3. complements and H^1, split extensions
    for (label, m, u) in [("tile D4, Z/4 by Z/2, flip negates", 4i64, vec![1i64, 3]),
                          ("S3, Z/3 by Z/2, flip negates", 3, vec![1, 2]), ("Z/2 x Z/2, no action", 2, vec![1, 1])] {
        let hc = cohomology(&z2, m, &u);
        let (cn, co) = complements(&ext(&z2, m, &u, &[0; 4]), 2);
        println!("{}: Z1 {}, B1 {}, H1 {}; complements {}, classes under A {}", label, hc.z1, hc.b1, hc.z1 / hc.b1, cn, co);
        split.push((hc.z1 / hc.b1, co));
    }
    let hs = cohomology(&z2, 3, &[1, 2]);                    // 4. Schur-Zassenhaus: orders 2 and 3
    let two = hs.zf.iter().all(|f| f.iter().map(|x| 2 * x % 3).collect::<Vec<i64>>() == d1(&z2, 3, &[1, 2], &sum_f(f, 2)));
    println!("Z/3 by Z/2, flip negates: cocycles {}, coboundaries {}, classes {}, rank dimension {}; 2f = dF for all: {}",
             hs.zf.len(), hs.b2.len(), hs.classes.len(), dim_h2(&z2, 3, &[1, 2]).0, yn(two));
    let act = |u: [i64; 2]| cohomology(&z2, 4, &u).classes.iter().map(|f| name(&ext(&z2, 4, &u, f))).collect::<Vec<_>>();
    let (a1, a3) = (act([1, 1]), act([1, 3]));
    println!("Z/4 by Z/2, no action: {}; flip negates: {}", a1.join(" and "), a3.join(" and "));
    let sq = |t: (i64, i64), p: (i64, i64)| (p.0 + 1 + 2 * t.0, -p.1 + 2 * t.1);   // 5. pg, half-units: glide (x + 1/2, -y) moved by t
    let pg = uniq((-3..4i64).flat_map(|a| (-3..4i64).map(move |b| (a, b))).map(|t| sq(t, sq(t, (0, 0)))).collect());
    println!("pg: every lift of the glide, moved by a lattice shift, squares to a shift (x, 0) with x in {:?}", pg.iter().map(|p| p.0 / 2).collect::<Vec<i64>>());
    let bad: Vec<i64> = (0..16).map(|i| (i == 6) as i64).collect();   // 6. what breaks: f = 1 at (a, b) only
    println!("mistake, f = 1 only at (a, b), not a cocycle: broken triples {} of 512", broken(&ext(&v, 2, &t4, &bad)));
    println!("mistake, counting cocycles {} or groups {} instead of classes {}", hv.zf.len(), kinds.len(), hv.classes.len());
    println!("mistake, Schur-Zassenhaus with orders 2 and 2: the 4-clock has {} complements", complements(&e4, 2).0);
    assert!(h.classes.len() == 1 << dim && dim == 1 && hv.classes.len() == 1 << dv.0 && dv.0 == 3);   // brute force against rank
    assert!(carry && h.classes.iter().map(|f| name(&ext(&z2, 2, &t1, f))).collect::<Vec<_>>() == ["Z/2 x Z/2", "Z/4"]);
    assert!(rows.iter().all(|r| r.1 == r.2 && r.3 == 0));    // squares against involutions
    assert!(tally == [1, 3, 3, 1] && off == 0 && killed && two);
    assert!(split.iter().all(|(h1, co)| h1 == co) && hs.classes.len() == 1);
    assert!(a1 == ["Z/4 x Z/2", "Z/8"] && a3 == ["D4", "Q8"]);
    println!("ALL CHECKS PASS");
}

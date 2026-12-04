// Linear algebraic groups -- the same check as the Python, in Rust.  No crates.
// Exact arithmetic throughout: an i128 fraction for the circle group over Q,
// whole numbers mod p over finite fields.  Overflow stops the run.
use std::collections::HashSet;

#[derive(Clone, Copy, PartialEq, Debug)]
struct Q { n: i128, d: i128 }
fn gcd(a: i128, b: i128) -> i128 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn q(n: i128, d: i128) -> Q { let g = gcd(n, d) * d.signum(); Q { n: n / g, d: d / g } }
fn add(a: Q, b: Q) -> Q { q(a.n.checked_mul(b.d).unwrap() + b.n.checked_mul(a.d).unwrap(), a.d.checked_mul(b.d).unwrap()) }
fn neg(a: Q) -> Q { Q { n: -a.n, d: a.d } }
fn sub(a: Q, b: Q) -> Q { add(a, neg(b)) }
fn mul(a: Q, b: Q) -> Q { q(a.n.checked_mul(b.n).unwrap(), a.d.checked_mul(b.d).unwrap()) }
fn fs(a: Q) -> String { if a.d == 1 { format!("{}", a.n) } else { format!("{}/{}", a.n, a.d) } }
fn pt(v: [Q; 2]) -> String { format!("({}, {})", fs(v[0]), fs(v[1])) }
fn mat(m: [[Q; 2]; 2]) -> String { format!("[{}, {}]", pt(m[0]), pt(m[1])) }

fn cmul_q(a: [Q; 2], b: [Q; 2]) -> [Q; 2] {         // the circle's law: (x, y)(x', y')
    [sub(mul(a[0], b[0]), mul(a[1], b[1])), add(mul(a[0], b[1]), mul(b[0], a[1]))]
}
fn mmul_q(a: [[Q; 2]; 2], b: [[Q; 2]; 2]) -> [[Q; 2]; 2] {
    let mut m = [[q(0, 1); 2]; 2];
    for i in 0..2 { for j in 0..2 { m[i][j] = add(mul(a[i][0], b[0][j]), mul(a[i][1], b[1][j])) } }
    m
}
fn rho_q(g: [Q; 2]) -> [[Q; 2]; 2] {                // translate x and y by g; read off coefficients
    let (e, j) = ([q(1, 1), q(0, 1)], [q(0, 1), q(1, 1)]);
    [cmul_q(e, g), cmul_q(j, g)]
}

type M = [[i64; 2]; 2];
fn cmul(a: [i64; 2], b: [i64; 2], p: i64) -> [i64; 2] {
    [(a[0] * b[0] - a[1] * b[1]).rem_euclid(p), (a[0] * b[1] + b[0] * a[1]).rem_euclid(p)]
}
fn mmul(a: M, b: M, p: i64) -> M {
    let mut m = [[0; 2]; 2];
    for i in 0..2 { for j in 0..2 { m[i][j] = (a[i][0] * b[0][j] + a[i][1] * b[1][j]).rem_euclid(p) } }
    m
}
fn rho(g: [i64; 2], p: i64) -> M { [cmul([1, 0], g, p), cmul([0, 1], g, p)] }
fn det(m: M, p: i64) -> i64 { (m[0][0] * m[1][1] - m[0][1] * m[1][0]).rem_euclid(p) }
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn circle(p: i64) -> Vec<[i64; 2]> {
    let mut v = Vec::new();
    for x in 0..p { for y in 0..p { if (x * x + y * y) % p == 1 { v.push([x, y]) } } }
    v
}

const P: i64 = 1000003;                              // a prime; ranks are taken mod P
fn powmod(mut b: i64, mut k: i64) -> i64 {
    let mut r = 1;
    b = b.rem_euclid(P);
    while k > 0 { if k & 1 == 1 { r = r * b % P } b = b * b % P; k >>= 1 }
    r
}
fn rank(mut rows: Vec<Vec<i64>>) -> usize {        // row reduction mod P
    let mut rk = 0;
    for c in 0..rows[0].len() {
        let piv = match (rk..rows.len()).find(|&i| rows[i][c] != 0) { Some(i) => i, None => continue };
        rows.swap(rk, piv);
        let inv = powmod(rows[rk][c], P - 2);
        for i in 0..rows.len() {
            if i != rk && rows[i][c] != 0 {
                let f = rows[i][c] * inv % P;
                let pr = rows[rk].clone();
                for (a, b) in rows[i].iter_mut().zip(pr.iter()) { *a = (*a - f * b).rem_euclid(P) }
            }
        }
        rk += 1;
    }
    rk
}
fn translates(f: fn(i64) -> i64, n: i64) -> Vec<Vec<i64>> {   // rows: f(x + g), sampled at x < n
    (0..n).map(|g| (0..n).map(|x| f(x + g)).collect()).collect()
}
fn sq(n: i64) -> i64 { n * n % P }
fn bump(n: i64) -> i64 { powmod(1 + n * n, P - 2) }

fn main() {
    let g = [q(3, 5), q(4, 5)];
    let (g2, ginv, e) = (cmul_q(g, g), [g[0], neg(g[1])], [q(1, 1), q(0, 1)]);
    let ug2 = [sub(mul(g[0], g[0]), mul(g[1], g[1])), mul(q(2, 1), mul(g[0], g[1]))];
    let uv = add(mul(g[0], g[0]), mul(g[1], g[1]));
    let on = add(mul(g2[0], g2[0]), mul(g2[1], g2[1]));
    let (r, r2) = (rho_q(g), rho_q(g2));
    let detr = sub(mul(r[0][0], r[1][1]), mul(r[0][1], r[1][0]));
    println!("circle point g = {}: {} + {} = {}", pt(g), fs(mul(g[0], g[0])), fs(mul(g[1], g[1])), fs(uv));
    println!("g*g = {}; g*g^-1 = {}; on the circle: {} + {} = {}", pt(g2), pt(cmul_q(g, ginv)),
             fs(mul(g2[0], g2[0])), fs(mul(g2[1], g2[1])), fs(on));
    println!("u = x + iy: u(g)^2 = {} = u(g*g); u(g) v(g) = {}", pt(ug2), fs(uv));
    println!("rho(g) on span(x, y) = {}; rho(g*g) = {}", mat(r), mat(r2));
    println!("rho(g) rho(g) = rho(g*g): {}; det rho(g) = {}; rho(g^-1) = {}", yn(mmul_q(r, r) == r2), fs(detr), mat(rho_q(ginv)));
    let ga = |t: i128| [[q(1, 1), q(t, 1)], [q(0, 1), q(1, 1)]];
    println!("G_a in GL_2: ga(2) ga(5) = {} = ga(7)", mat(mmul_q(ga(2), ga(5))));
    println!("p | circle points | G_m points p - 1 | p mod 4");
    for p in [3i64, 5, 7, 13] {
        let c = circle(p);
        let closed = c.iter().all(|&a| c.iter().all(|&b| c.contains(&cmul(a, b, p))));
        let hom = c.iter().all(|&a| c.iter().all(|&b| mmul(rho(a, p), rho(b, p), p) == rho(cmul(a, b, p), p)));
        let inj = c.iter().map(|&a| rho(a, p)).collect::<HashSet<M>>().len() == c.len();
        println!("{} | {} | {} | {}; closed {}; rho one-to-one homomorphism {}",
                 p, c.len(), p - 1, p % 4, yn(closed), yn(hom && inj));
        assert!(closed && hom && inj && c.len() as i64 == if p % 4 == 1 { p - 1 } else { p + 1 });
    }
    let c5 = circle(5);                              // over F_5, i = 2 since 2^2 = -1
    let um = |a: [i64; 2]| (a[0] + 2 * a[1]) % 5;
    let mut vals: Vec<i64> = c5.iter().map(|&a| um(a)).collect();
    vals.sort();
    let iso = vals == vec![1, 2, 3, 4]
        && c5.iter().all(|&a| c5.iter().all(|&b| um(cmul(a, b, 5)) == um(a) * um(b) % 5));
    println!("F_5: u = x + 2y sends the circle onto 1, 2, 3, 4 and products to products: {}", yn(iso));
    let qq: i64 = 3;
    let mut all: Vec<M> = Vec::new();
    for a in 0..qq { for b in 0..qq { for c in 0..qq { for d in 0..qq { all.push([[a, b], [c, d]]) } } } }
    let gl: Vec<M> = all.iter().copied().filter(|&m| det(m, qq) != 0).collect();
    let sl: Vec<M> = gl.iter().copied().filter(|&m| det(m, qq) == 1).collect();
    let bor: Vec<M> = gl.iter().copied().filter(|m| m[1][0] == 0).collect();
    let s: M = [[0, 1], [1, 0]];
    let bsb: HashSet<M> = bor.iter().flat_map(|&b1| bor.iter().map(move |&b2| mmul(mmul(b1, s, qq), b2, qq))).collect();
    let mut both = bsb.clone();
    both.extend(bor.iter().copied());
    let o2: Vec<M> = all.iter().copied()
        .filter(|&m| mmul([[m[0][0], m[1][0]], [m[0][1], m[1][1]]], m, qq) == [[1, 0], [0, 1]]).collect();
    let so2 = o2.iter().filter(|&&m| det(m, qq) == 1).count();
    let slc = sl.iter().all(|&a| sl.iter().all(|&b| sl.contains(&mmul(a, b, qq))));
    println!("F_{}: 2x2 matrices {}; GL_2 {}; formula (q^2-1)(q^2-q) = {}", qq, all.len(), gl.len(), (qq*qq-1)*(qq*qq-qq));
    println!("F_{}: SL_2 {}; formula q(q^2-1) = {}; GL_2 / (q - 1) = {}; closed {}",
             qq, sl.len(), qq*(qq*qq-1), gl.len() as i64 / (qq - 1), yn(slc));
    println!("F_{}: B {}; BsB {}; B and BsB together {}", qq, bor.len(), bsb.len(), both.len());
    println!("F_{}: O_2 {}; det +1 (SO_2) {}; det -1 {}; index {}", qq, o2.len(), so2, o2.len() - so2, o2.len() / so2);
    assert!(gl.len() as i64 == (qq*qq-1)*(qq*qq-qq) && gl.len() == 48 && sl.len() as i64 == qq*(qq*qq-1) && slc);
    assert!(bor.len() == 12 && bsb.len() == 36 && both.len() == 48 && bor.contains(&[[1, 1], [0, 1]]));
    assert!(so2 == circle(3).len() && so2 == 4 && o2.len() == 8);
    let r1: Vec<usize> = (3..8).map(|n| rank(translates(sq, n))).collect();
    let rb: Vec<usize> = (3..8).map(|n| rank(translates(bump, n))).collect();
    println!("rank of n translates of t^2, n = 3..7: {:?}", r1);
    println!("rank of n translates of 1/(1 + t^2), n = 3..7: {:?}", rb);
    let shift = translates(sq, 7).iter().enumerate()
        .all(|(h, row)| { let h = h as i64; *row == (0..7).map(|x| (x * x + 2 * h * x + h * h) % P).collect::<Vec<i64>>() });
    println!("translate of t^2 by h equals t^2 + 2h t + h^2, for h < 7 at t < 7: {}", yn(shift));
    assert!(r1 == vec![3, 3, 3, 3, 3] && rb == vec![3, 4, 5, 6, 7] && shift);
    println!("mistake 1, circle taken as G_m over F_3: {} points against {}", circle(3).len(), 3 - 1);
    println!("mistake 2, all 2x2 matrices as a group: {} of {} have no inverse", all.len() - gl.len(), all.len());
    println!("mistake 3, O_2 taken as one piece: {} of its {} points over F_3 have det -1", o2.len() - so2, o2.len());
    println!("mistake 4, translating 1/(1 + t^2): 7 translates span {} dimensions, still growing", rb[4]);
    println!("figure, circle e (1, 0) g (3/5, 4/5) g^2 (-7/25, 24/25) g^-1 (3/5, -4/5); \
hyperbola uv = 1 e (1, 1) a (2, 1/2) a^2 (4, 1/4) a^-1 (1/2, 2) -e (-1, -1)");
    assert!(g2 == [q(-7, 25), q(24, 25)] && ug2 == g2 && uv == q(1, 1) && rho_q(ginv) == [[g[0], neg(g[1])], [g[1], g[0]]]);
    assert!(r == [[g[0], g[1]], [neg(g[1]), g[0]]] && mmul_q(r, r) == r2 && cmul_q(g, ginv) == e && iso);
    println!("ALL CHECKS PASS");
}

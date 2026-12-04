// Von Neumann regular rings -- the same check as the Python, in Rust.  No crates.
// A finite ring is its list of members with addition and multiplication tables.
// Each ring is tested by separate searches: a weak inverse y with aya = a, an idempotent
// e with Ra = Re, the flatness test aR meet Ra = aRa, the radical J by the units test,
// reduced, strongly regular and unit-regular.  Matrices over Q use exact fractions.
use std::collections::BTreeSet;
type Mul = Box<dyn Fn(&[i64], &[i64]) -> Vec<i64>>;
struct Ring { el: Vec<Vec<i64>>, add: Vec<Vec<usize>>, mt: Vec<Vec<usize>>, neg: Vec<usize>, one: usize }

fn tuples(p: i64, n: u32) -> Vec<Vec<i64>> {          // all n-tuples mod p, last entry fastest
    (0..p.pow(n)).map(|k| (0..n).map(|i| k / p.pow(n - 1 - i) % p).collect()).collect()
}
fn ring(p: i64, n: u32, mul: &Mul, one: &[i64]) -> Ring {
    let el = tuples(p, n);
    let ix = |v: Vec<i64>| el.iter().position(|e| *e == v.iter().map(|c| c.rem_euclid(p)).collect::<Vec<_>>()).unwrap();
    let add = el.iter().map(|a| el.iter().map(|b| ix(a.iter().zip(b).map(|(x, y)| x + y).collect())).collect()).collect();
    let mt = el.iter().map(|a| el.iter().map(|b| ix(mul(a, b))).collect()).collect();
    let (neg, one) = (el.iter().map(|a| ix(a.iter().map(|x| -x).collect())).collect(), ix(one.to_vec()));
    Ring { el, add, mt, neg, one }
}
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
struct Props { winv: Vec<usize>, idgen: Vec<bool>, flat: Vec<bool>, j: usize, red: bool, strong: bool, ureg: bool,
               left: Vec<BTreeSet<usize>>, right: Vec<BTreeSet<usize>>, sand: Vec<BTreeSet<usize>> }
fn props(r: &Ring) -> Props {
    let (n, mt) = (r.el.len(), &r.mt);
    let winv = (0..n).map(|a| (0..n).filter(|&y| mt[mt[a][y]][a] == a).count()).collect();
    let left: Vec<BTreeSet<usize>> = (0..n).map(|a| (0..n).map(|s| mt[s][a]).collect()).collect();     // Ra
    let right: Vec<BTreeSet<usize>> = (0..n).map(|a| (0..n).map(|s| mt[a][s]).collect()).collect();    // aR
    let idem: Vec<usize> = (0..n).filter(|&e| mt[e][e] == e).collect();
    let idgen = (0..n).map(|a| idem.iter().any(|&e| left[a] == left[e])).collect();
    let sand: Vec<BTreeSet<usize>> = (0..n).map(|a| (0..n).map(|t| mt[mt[a][t]][a]).collect()).collect(); // aRa
    let flat = (0..n).map(|a| right[a].intersection(&left[a]).copied().collect::<BTreeSet<_>>() == sand[a]).collect();
    let units: BTreeSet<usize> = (0..n).filter(|&x| (0..n).any(|y| mt[x][y] == r.one && mt[y][x] == r.one)).collect();
    let j = (0..n).filter(|&x| (0..n).all(|s| units.contains(&r.add[r.one][r.neg[mt[s][x]]]))).count();
    let red = !(1..n).any(|x| mt[x][x] == 0);                                                          // index 0 is zero
    let strong = (0..n).all(|a| (0..n).any(|y| mt[mt[a][a]][y] == a));
    let ureg = (0..n).all(|a| units.iter().any(|&u| mt[mt[a][u]][a] == a));
    Props { winv, idgen, flat, j, red, strong, ureg, left, right, sand }
}
fn tri(a: &[i64], b: &[i64]) -> Vec<i64> { vec![a[0] * b[0], a[0] * b[1] + a[1] * b[2], a[2] * b[2]] } // [[a, b], [0, d]]
fn m22<T: Copy + std::ops::Mul<Output = T> + std::ops::Add<Output = T>>(a: &[T], b: &[T]) -> Vec<T> {
    vec![a[0] * b[0] + a[1] * b[2], a[0] * b[1] + a[1] * b[3], a[2] * b[0] + a[3] * b[2], a[2] * b[1] + a[3] * b[3]]
}
fn grp(t: Vec<Vec<usize>>) -> Mul {                                       // group ring over a group table
    Box::new(move |a, b| (0..t.len()).map(|k| { let mut c = 0;
        for i in 0..t.len() { for j in 0..t.len() { if t[i][j] == k { c += a[i] * b[j] } } } c }).collect())
}
fn cyc(m: usize) -> Vec<Vec<usize>> { (0..m).map(|i| (0..m).map(|j| (i + j) % m).collect()).collect() }
#[derive(Clone, Copy, PartialEq, Debug)]
struct Fr { n: i128, d: i128 }
fn gcd(a: i128, b: i128) -> i128 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn fr(n: i128, d: i128) -> Fr { let g = gcd(n, d) * d.signum(); Fr { n: n / g, d: d / g } }
impl std::ops::Mul for Fr { type Output = Fr; fn mul(self, o: Fr) -> Fr { fr(self.n.checked_mul(o.n).unwrap(), self.d.checked_mul(o.d).unwrap()) } }
impl std::ops::Add for Fr { type Output = Fr;
    fn add(self, o: Fr) -> Fr { fr(self.n.checked_mul(o.d).unwrap() + o.n.checked_mul(self.d).unwrap(), self.d.checked_mul(o.d).unwrap()) } }
impl std::fmt::Display for Fr {
    fn fmt(&self, f: &mut std::fmt::Formatter) -> std::fmt::Result { if self.d == 1 { write!(f, "{}", self.n) } else { write!(f, "{}/{}", self.n, self.d) } }
}
fn fm(x: &[Fr]) -> String { format!("[[{}, {}], [{}, {}]]", x[0], x[1], x[2], x[3]) }
fn tr<T: Copy>(x: &[T]) -> Vec<T> { vec![x[0], x[2], x[1], x[3]] }
fn q(v: [i128; 4]) -> Vec<Fr> { v.iter().map(|&k| fr(k, 1)).collect() }
fn sc(k: Fr, x: &[Fr]) -> Vec<Fr> { x.iter().map(|&v| k * v).collect() }
fn main() {
    let s3p = [[0, 1, 2], [0, 2, 1], [1, 0, 2], [1, 2, 0], [2, 0, 1], [2, 1, 0]];
    let s3: Vec<Vec<usize>> = s3p.iter().map(|g| s3p.iter().map(|h| {
        let c = [g[h[0]], g[h[1]], g[h[2]]]; s3p.iter().position(|x| *x == c).unwrap() }).collect()).collect();
    let rings: Vec<(&str, i64, u32, Mul, Vec<i64>)> = vec![
        ("Z/4", 4, 1, Box::new(|a, b| vec![a[0] * b[0]]), vec![1]), ("Z/6", 6, 1, Box::new(|a, b| vec![a[0] * b[0]]), vec![1]),
        ("Z/12", 12, 1, Box::new(|a, b| vec![a[0] * b[0]]), vec![1]),
        ("F_2^3", 2, 3, Box::new(|a, b| a.iter().zip(b).map(|(x, y)| x * y).collect()), vec![1, 1, 1]),
        ("F_2[C_3]", 2, 3, grp(cyc(3)), vec![1, 0, 0]), ("F_2[S_3]", 2, 6, grp(s3), vec![1, 0, 0, 0, 0, 0]),
        ("T_2(F_2)", 2, 3, Box::new(|a, b| tri(a, b)), vec![1, 0, 1]), ("T_2(F_3)", 3, 3, Box::new(|a, b| tri(a, b)), vec![1, 0, 1]),
        ("M_2(F_2)", 2, 4, Box::new(|a, b| m22(a, b)), vec![1, 0, 0, 1]), ("M_2(F_3)", 3, 4, Box::new(|a, b| m22(a, b)), vec![1, 0, 0, 1])];
    for (name, p, n, mul, one) in &rings {
        let r = ring(*p, *n, mul, one);
        let d = props(&r);
        let reg = d.winv.iter().all(|&w| w > 0);
        println!("{}: {} members; regular: {}; every Ra = Re: {}; every aR meet Ra = aRa: {}; |J| = {}; reduced: {}; strongly regular: {}; unit-regular: {}",
                 name, r.el.len(), yn(reg), yn(d.idgen.iter().all(|&x| x)), yn(d.flat.iter().all(|&x| x)), d.j, yn(d.red), yn(d.strong), yn(d.ureg));
        let has: Vec<bool> = d.winv.iter().map(|&w| w > 0).collect();
        assert!(has == d.idgen && d.idgen == d.flat);                              // three roads, element by element
        assert!(reg == (d.j == 1) && d.strong == (reg && d.red));                  // finite rings are Artinian
        assert!((!d.strong || d.ureg) && (!d.ureg || reg));
        if !reg {
            let a = d.flat.iter().position(|&x| !x).unwrap();
            println!("  first a with no weak inverse: {:?}; |aR meet Ra| = {}, |aRa| = {}, so R/Ra is not flat",
                     r.el[a], d.right[a].intersection(&d.left[a]).count(), d.sand[a].len());
        }
        if name.starts_with("M_2") {
            let rank = |x: &[i64]| if x.iter().all(|&v| v == 0) { 0 } else if (x[0] * x[3] - x[1] * x[2]) % p != 0 { 2 } else { 1 };
            let cnt: Vec<(i64, usize)> = r.el.iter().enumerate().map(|(i, x)| (rank(x), d.winv[i])).collect::<BTreeSet<_>>().into_iter().collect();
            let formula: Vec<usize> = (0..3).map(|k: u32| p.pow(4 - k * k) as usize).collect();
            println!("  weak inverses of a rank-r matrix: {:?}; formula {}^(4 - r^2): {:?}", cnt, p, formula);
            assert!(cnt == (0..3).map(|k| (k as i64, formula[k])).collect::<Vec<_>>());
        }
    }
    let sq: Vec<i64> = (2..31).filter(|&n| (0..n).all(|a| (0..n).any(|y| (a * y * a - a) % n == 0))).collect();
    let free: Vec<i64> = (2..31).filter(|&n| (2..n + 1).all(|k| n % (k * k) != 0)).collect();
    println!("Z/n for n = 2..30, regular: {:?}; squarefree: {}", sq, yn(sq == free));
    let cubes: Vec<i64> = (0..6).map(|a: i64| a.pow(3) % 6).collect();
    println!("Z/6: a^3 mod 6 for a = 0..5: {:?}; Z/4: 2*y*2 mod 4 for y = 0..3: {:?}", cubes, (0..4).map(|y| 4 * y % 4).collect::<Vec<i64>>());
    assert!(sq == free && cubes == (0..6).collect::<Vec<i64>>());
    // M_2(Q): exact fractions
    let a = q([1, 2, 2, 4]);
    let y = sc(fr(1, 25), &a);
    let pen = |x: &[Fr]| vec![m22(&m22(&a, x), &a) == a, m22(&m22(x, &a), x) == x, tr(&m22(&a, x)) == m22(&a, x), tr(&m22(x, &a)) == m22(x, &a)];
    let ys = |v: Vec<bool>| v.iter().map(|&c| yn(c)).collect::<Vec<_>>().join(", ");
    println!("A = {}: det {}; A^2 = {} = 5A: {}", fm(&a), a[0] * a[3] + fr(-1, 1) * a[1] * a[2], fm(&m22(&a, &a)), yn(m22(&a, &a) == sc(fr(5, 1), &a)));
    println!("y = A/25 = {}; AyA = {}; Penrose's four equations: {}", fm(&y), fm(&m22(&m22(&a, &y), &a)), ys(pen(&y)));
    let (c, wv) = ([1i128, 2], [1i128, 2]);                                   // A = c w^T, full-rank factors
    let mp: Vec<Fr> = (0..4).map(|k| fr(wv[k / 2] * c[k % 2], (c[0] * c[0] + c[1] * c[1]) * (wv[0] * wv[0] + wv[1] * wv[1]))).collect();
    println!("Moore-Penrose by factors w c^T / (|c|^2 |w|^2) = {}; equals A/25: {}", fm(&mp), yn(mp == y));
    let e = m22(&y, &a);
    println!("e = yA = {}; e^2 = e: {}; Ae = A: {}", fm(&e), yn(m22(&e, &e) == e), yn(m22(&a, &e) == a));
    let (e11, u) = (q([1, 0, 0, 0]), q([1, 1, -1, 0]));
    println!("E11 = {}: A E11 A = A: {}; Penrose's four: {}", fm(&e11), yn(m22(&m22(&a, &e11), &a) == a), ys(pen(&e11)));
    println!("U = {}, det {}: AUA = A: {}", fm(&u), u[0] * u[3] + fr(-1, 1) * u[1] * u[2], yn(m22(&m22(&a, &u), &a) == a));
    let (b, m1) = ([fr(3, 1), fr(5, 1)], fr(-1, 1));                    // least squares for Ax = b
    let x = [y[0] * b[0] + y[1] * b[1], y[2] * b[0] + y[3] * b[1]];
    let ax = [a[0] * x[0] + a[1] * x[1], a[2] * x[0] + a[3] * x[1]];
    let res = [b[0] + m1 * ax[0], b[1] + m1 * ax[1]];
    let proj: Vec<Fr> = c.iter().map(|&v| fr(3 * c[0] + 5 * c[1], 5) * fr(v, 1)).collect();
    println!("least squares, b = (3, 5): x = A^+ b = ({}, {}); Ax = ({}, {}); projection of b on the line through (1, 2) = ({}, {}); b - Ax = ({}, {}), dot (1, 2) = {}",
             x[0], x[1], ax[0], ax[1], proj[0], proj[1], res[0], res[1], res[0] + fr(2, 1) * res[1]);
    assert!(ax.to_vec() == proj && res[0] + fr(2, 1) * res[1] == fr(0, 1));
    assert!(pen(&y).iter().all(|&b| b) && mp == y && m22(&e, &e) == e && m22(&m22(&a, &u), &a) == a && !pen(&e11).iter().all(|&b| b));
    for p in [3i64, 5] {                                                      // every X over F_p, brute force
        let md = |x: Vec<i64>| x.iter().map(|v| v.rem_euclid(p)).collect::<Vec<i64>>();
        let ap = md(vec![1, 2, 2, 4]);
        let w: Vec<Vec<i64>> = tuples(p, 4).into_iter().filter(|x| md(m22(&m22(&ap, x), &ap)) == ap).collect();
        let mps: Vec<Vec<i64>> = w.iter().filter(|x| md(m22(&m22(x, &ap), x)) == **x && tr(&md(m22(&ap, x))) == md(m22(&ap, x))
            && tr(&md(m22(x, &ap))) == md(m22(x, &ap))).cloned().collect();
        println!("over F_{}: |c|^2 |w|^2 = 25 = {} mod {}; weak inverses of A: {}; Moore-Penrose inverses: {} {:?}", p, 25 % p, p, w.len(), mps.len(), mps);
        assert!(w.len() as i64 == p.pow(3) && mps.len() == if 25 % p != 0 { 1 } else { 0 });
    }
    let e12 = [0i64, 1, 0];
    let ok = tuples(7, 3).iter().all(|v| { let yv: Vec<i64> = v.iter().map(|x| x - 3).collect(); tri(&e12, &tri(&yv, &e12)) == vec![0, 0, 0] });
    println!("T_2(Q): e12 y e12 = 0 for all 343 upper triangular y with entries -3..3: {}", yn(ok));
    let s = |i: i64| i + 1;                                                   // shift on basis e_0, e_1, ...
    let t = |i: i64| if i == 0 { None } else { Some(i - 1) };                 // back-shift; None is the zero vector
    let ts1 = (0..6).all(|i| t(s(i)) == Some(i));
    let sts = (0..6).all(|i| t(s(i)).map(s) == Some(s(i)));
    let hit0 = (0..6).any(|i| s(i) == 0);                                     // is e_0 an image of s?
    println!("shift s, back-shift t on e_0..e_5: ts = 1: {}; sts = s: {}; e_0 in the image of s: {}, so st is not 1", yn(ts1), yn(sts), yn(hit0));
    assert!(ok);
    assert!(ts1);
    assert!(sts);
    assert!(!hit0);
    println!("ALL CHECKS PASS");
}

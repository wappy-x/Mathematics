// Division rings -- the same check as the Python, in Rust.  No crates.
// A quaternion a + bi + cj + dk is the array [a, b, c, d] of whole numbers.
// Part 1 computes in H.  Part 2 tests Wedderburn's class equation for a would-be
// finite division ring: centre of q elements, q^n elements, n > 1.  Part 3
// counts finite rings that break a hypothesis.
type Q = [i64; 4];

fn mul(x: Q, y: Q, s: i64) -> Q {      // i*i = -1, j*j = s (s = -1 is H), k = ij
    let ([a, b, c, d], [e, f, g, h]) = (x, y);
    [a*e - b*f + s*c*g + s*d*h, a*f + b*e - s*c*h + s*d*g,
     a*g + c*e - b*h + d*f, a*h + d*e + b*g - c*f]
}
fn m(x: Q, y: Q) -> Q { mul(x, y, -1) }
fn add(x: Q, y: Q) -> Q { [x[0] + y[0], x[1] + y[1], x[2] + y[2], x[3] + y[3]] }
fn sc(t: i64, x: Q) -> Q { x.map(|v| t * v) }
fn norm(x: Q) -> i64 { x.iter().map(|v| v * v).sum() }
fn conj(x: Q) -> Q { [x[0], -x[1], -x[2], -x[3]] }
fn f(x: Q) -> String { format!("({}, {}, {}, {})", x[0], x[1], x[2], x[3]) }
fn yn(b: bool) -> &'static str { if b { "yes" } else { "no" } }

fn det(mx: &Vec<Vec<i64>>) -> i64 {      // determinant by expansion along the top row
    if mx.len() == 1 { return mx[0][0]; }
    (0..mx.len()).map(|c| {
        let minor: Vec<Vec<i64>> = mx[1..].iter()
            .map(|r| r.iter().enumerate().filter(|(t, _)| *t != c).map(|(_, v)| *v).collect()).collect();
        (if c % 2 == 0 { 1 } else { -1 }) * mx[0][c] * det(&minor)
    }).sum()
}
fn cramer(mx: &Vec<Vec<i64>>, rhs: &[i64]) -> Vec<i64> {   // numerators of m x = rhs
    (0..mx.len()).map(|c| {
        let mut b = mx.clone();
        for r in 0..mx.len() { b[r][c] = rhs[r]; }
        det(&b)
    }).collect()
}
fn divide(num: &Vec<i64>, den: &Vec<i64>) -> Vec<i64> {    // exact division by a monic den
    let mut n = num.clone();
    let mut out = vec![0; num.len() - den.len() + 1];
    for t in (0..out.len()).rev() {
        out[t] = n[t + den.len() - 1];
        for (s, c) in den.iter().enumerate() { n[t + s] -= out[t] * c; }
    }
    assert!(n.iter().all(|&v| v == 0));
    out
}
fn ev(p: &Vec<i64>, x: i64) -> i64 { p.iter().enumerate().map(|(t, c)| c * x.pow(t as u32)).sum() }
fn mobius(mut n: i64) -> i64 {
    let (mut r, mut p) = (1, 2);
    while p * p <= n {
        if n % p == 0 { n /= p; if n % p == 0 { return 0; } r = -r; }
        p += 1;
    }
    if n > 1 { -r } else { r }
}
fn phi_mobius(n: i64, x: i64) -> i64 {                     // road 2: product over d | n
    let (mut top, mut bot) = (1i64, 1i64);
    for d in 1..=n {
        if n % d == 0 {
            let mu = mobius(n / d);
            if mu == 1 { top *= x.pow(d as u32) - 1; }
            if mu == -1 { bot *= x.pow(d as u32) - 1; }
        }
    }
    assert!(top % bot == 0);
    top / bot
}
fn solvable(q: i64, n: u32) -> bool {                       // road 3: brute-force the class equation
    let sizes: Vec<i64> = (1..n).filter(|d| n % d == 0).map(|d| (q.pow(n) - 1) / (q.pow(d) - 1)).collect();
    let goal = (q.pow(n) - q) as usize;
    let mut reach = vec![false; goal + 1];
    reach[0] = true;
    for &s in &sizes { for t in s as usize..=goal { if reach[t - s as usize] { reach[t] = true; } } }
    reach[goal]
}
fn mm(x: Q, y: Q) -> Q {
    [(x[0]*y[0] + x[1]*y[2]) % 2, (x[0]*y[1] + x[1]*y[3]) % 2, (x[2]*y[0] + x[3]*y[2]) % 2, (x[2]*y[1] + x[3]*y[3]) % 2]
}
fn main() {
    let (one, i, j, k): (Q, Q, Q, Q) = ([1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 1, 0], [0, 0, 0, 1]);
    println!("Part 1: the quaternions H, (a, b, c, d) = a + bi + cj + dk");
    println!("i*j = {}  j*i = {}", f(m(i, j)), f(m(j, i)));
    println!("i*i, j*j, k*k, i*j*k: {} {} {} {}", f(m(i, i)), f(m(j, j)), f(m(k, k)), f(m(m(i, j), k)));
    let (p, r): (Q, Q) = ([1, 2, 3, 4], [1, -1, 1, 1]);
    let (pr, rp) = (m(p, r), m(r, p));
    println!("p = {}  r = {}  p*r = {}  r*p = {}", f(p), f(r), f(pr), f(rp));
    println!("N(p), N(r), N(pr): {} {} {}", norm(p), norm(r), norm(pr));
    println!("p * conj(p) = {}  so p^-1 = conj(p)/30 = {} / 30", f(m(p, conj(p))), f(conj(p)));
    println!("120 (pr)^-1 = conj(pr) = {}  conj(r)*conj(p) = {}  conj(p)*conj(r) = {}",
             f(conj(pr)), f(m(conj(r), conj(p))), f(m(conj(p), conj(r))));
    let cols: Vec<Q> = [one, i, j, k].iter().map(|&e| m(p, e)).collect();   // left-multiplication matrix
    let lm: Vec<Vec<i64>> = (0..4).map(|row| (0..4).map(|c| cols[c][row]).collect()).collect();
    let (dd, num) = (det(&lm), cramer(&lm, &[1, 0, 0, 0]));
    println!("Cramer on the 4 x 4 matrix of p: det = {}  numerators = {:?}", dd, num);
    let pm1 = add(p, [-1, 0, 0, 0]);
    println!("p^2 - 2p + 30 = {}  (p - 1)^2 = {}", f(add(add(m(p, p), sc(-2, p)), [30, 0, 0, 0])), f(m(pm1, pm1)));
    let (w, mut pw, mut twos): (Q, Q, Vec<Q>) = ([1, 1, 1, 1], [1, 0, 0, 0], vec![]);   // u = w/2
    for e in 1..=6u32 {
        pw = m(pw, w);                                       // w^e = 2^e u^e
        let h = 2i64.pow(e - 1);
        assert!(pw.iter().all(|v| v % h == 0));
        twos.push(pw.map(|v| v / h));
    }
    let order = (1..=6).find(|&e| twos[e - 1] == [2, 0, 0, 0]).unwrap();
    println!("2u^m for m = 1..6: {}", twos.iter().map(|&t| f(t)).collect::<Vec<_>>().join(" "));
    println!("N(2u) = {} so N(u) = 1;  order of u = {}", norm(w), order);
    let cyc = add(add(m(w, w), sc(-2, w)), [4, 0, 0, 0]);
    println!("4(u^2 - u + 1) = w^2 - 2w + 4 = {}", f(cyc));
    let roots: [(Q, i64); 5] = [(i, 1), (j, 1), (k, 1), ([0, 2, 2, 1], 3), ([0, 3, 0, 4], 5)];
    let rootok = roots.iter().all(|&(v, t)| m(v, v) == [-t * t, 0, 0, 0]);
    println!("x^2 = -1 for x = i, j, k, (2i + 2j + k)/3, (3i + 4k)/5: {}", yn(rootok));
    let split = mul([1, 0, 1, 0], [1, 0, -1, 0], 1);
    println!("split rule j*j = +1: (1 + j)(1 - j) = {}", f(split));

    println!("Part 2: Wedderburn, n > 1");
    let mut phi: Vec<Vec<i64>> = vec![vec![], vec![-1, 1]];   // coefficients, constant first
    for n in 2..=6usize {
        let mut g = vec![0i64; n + 1];
        g[0] = -1; g[n] = 1;                                  // x^n - 1
        for d in 1..n { if n % d == 0 { g = divide(&g, &phi[d]); } }
        phi.push(g);
    }
    for n in 2..=6 { println!("Phi_{} coefficients, constant first: {:?}", n, phi[n]); }
    for q in [2i64, 3, 4, 5, 7, 8, 9] {
        let vals: Vec<i64> = (2..=6).map(|n| ev(&phi[n], q)).collect();
        assert!(vals == (2..=6).map(|n| phi_mobius(n, q)).collect::<Vec<i64>>());
        let divs: Vec<usize> = (2..=6).filter(|&n| (q - 1) % vals[n - 2] == 0).collect();
        let found: Vec<usize> = (2..=6).filter(|&n| solvable(q, n as u32)).collect();
        assert!(vals.iter().all(|&v| v > q - 1) && divs.is_empty() && found.is_empty());
        println!("q = {}: Phi_2..Phi_6 at q = {:?}; q - 1 = {}; Phi_n(q) divides q - 1 for n = {:?}; class equation solvable for n = {:?}",
                 q, vals, q - 1, divs, found);
    }
    println!("q = 2, n = 2: {} = {} + {}m leaves {} for classes of {}; solvable: {}",
             2i64.pow(2) - 1, 2 - 1, (2i64.pow(2) - 1) / (2 - 1), 2i64.pow(2) - 2,
             (2i64.pow(2) - 1) / (2 - 1), yn(solvable(2, 2)));

    println!("Part 3: finite rings that are not division rings");
    let all = |b: i64| -> Vec<Q> {
        let mut v = vec![];
        for a in 0..b { for c in 0..b { for d in 0..b { for e in 0..b { v.push([a, c, d, e]); } } } }
        v
    };
    let f3 = all(3);
    let md3 = |x: Q| x.map(|v| v.rem_euclid(3));
    let z = f3.iter().filter(|&&x| x != [0; 4] && norm(x) % 3 == 0).count();
    let units = f3.iter().filter(|&&x| f3.iter().any(|&y| md3(m(x, y)) == one)).count();
    println!("H mod 3: {} elements; nonzero elements of norm 0: {}  units by search: {}  (1 + i + j)(1 - i - j) mod 3 = {}",
             f3.len(), z, units, f(md3(m([1, 1, 1, 0], [1, 2, 2, 0]))));
    let mt = all(2);
    let inv = mt.iter().filter(|&&x| mt.iter().any(|&y| mm(x, y) == [1, 0, 0, 1])).count();
    let odd = mt.iter().filter(|&&x| (x[0] * x[3] - x[1] * x[2]).rem_euclid(2) == 1).count();
    let clash = mt.iter().map(|&x| mt.iter().filter(|&&y| mm(x, y) != mm(y, x)).count()).sum::<usize>();
    println!("2 x 2 matrices mod 2: 16 elements, units by search: {}  det 1: {}  ordered pairs that do not commute: {}",
             inv, odd, clash);

    assert!(m(i, j) == k && m(j, i) == sc(-1, k) && pr != rp);
    assert!(m(conj(r), conj(p)) == conj(pr) && conj(pr) != m(conj(p), conj(r)));
    assert!(norm(pr) == norm(p) * norm(r) && m(p, conj(p)) == [norm(p), 0, 0, 0]);
    assert!(dd == norm(p).pow(2) && num == conj(p).iter().map(|v| 30 * v).collect::<Vec<i64>>());
    assert!(order == 6 && cyc == [0, 0, 0, 0]);
    assert!(rootok);
    assert!(split == [0, 0, 0, 0] && units == 81 - 1 - z && units == 48);
    assert!(inv == odd && odd == 6 && clash > 0);
    println!("ALL CHECKS PASS");
}

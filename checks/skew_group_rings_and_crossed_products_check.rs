// Skew group rings and crossed products -- the same check as the Python, in
// Rust.  No crates.  C * G, for G = {1, c} acting on C by conjugation, is
// stored as four integers (x0, x1, x2, x3) = x0 + x1 i + x2 c + x3 ic.  The
// skew rule c z = conj(z) c and the twist c c = s give every product.
use std::collections::HashSet;
type Q = (i64, i64, i64, i64);
type G2 = (i64, i64);
const Z: Q = (0, 0, 0, 0);

fn gmul(p: G2, q: G2) -> G2 { (p.0 * q.0 - p.1 * q.1, p.0 * q.1 + p.1 * q.0) }
fn gadd(p: G2, q: G2) -> G2 { (p.0 + q.0, p.1 + q.1) }
fn conj(p: G2) -> G2 { (p.0, -p.1) }

fn skew(u: Q, v: Q, s: G2) -> Q {         // road one: (a + b c)(a2 + b2 c), with c c = s
    let (a, b, a2, b2) = ((u.0, u.1), (u.2, u.3), (v.0, v.1), (v.2, v.3));
    let x = gadd(gmul(a, a2), gmul(gmul(b, conj(b2)), s));
    let y = gadd(gmul(a, b2), gmul(b, conj(a2)));
    (x.0, x.1, y.0, y.1)
}
fn sk(u: Q, v: Q) -> Q { skew(u, v, (1, 0)) }

fn image(u: Q) -> [[i64; 2]; 2] {         // road two: the real 2 by 2 matrix of u acting on C
    [[u.0 + u.2, -u.1 + u.3], [u.1 + u.3, u.0 - u.2]]
}
fn mat(m: [[i64; 2]; 2], n: [[i64; 2]; 2]) -> [[i64; 2]; 2] {
    let mut o = [[0; 2]; 2];
    for r in 0..2 { for c in 0..2 { o[r][c] = (0..2).map(|k| m[r][k] * n[k][c]).sum() } }
    o
}
fn hamilton(a: Q, b: Q) -> Q {            // road two for the twist: Hamilton's table
    (a.0*b.0 - a.1*b.1 - a.2*b.2 - a.3*b.3, a.0*b.1 + a.1*b.0 + a.2*b.3 - a.3*b.2,
     a.0*b.2 - a.1*b.3 + a.2*b.0 + a.3*b.1, a.0*b.3 + a.1*b.2 - a.2*b.1 + a.3*b.0)
}
fn det(m: &Vec<Vec<i64>>) -> i64 {        // exact determinant by cofactor expansion
    if m.len() == 1 { return m[0][0] }
    (0..m.len()).map(|j| {
        let minor: Vec<Vec<i64>> = m[1..].iter()
            .map(|r| r.iter().enumerate().filter(|&(k, _)| k != j).map(|(_, &x)| x).collect()).collect();
        (if j % 2 == 0 { 1 } else { -1 }) * m[0][j] * det(&minor)
    }).sum()
}
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }

fn ff(n: usize, m: usize) -> (usize, usize, usize, bool, bool) {   // L = F_(2^n); sigma(x) = x^2
    let mul = |a: usize, b: usize| -> usize {
        let mut r = 0;
        for k in 0..n { if b >> k & 1 == 1 { r ^= a << k } }
        for k in (n..=2 * n - 2).rev() { if r >> k & 1 == 1 { r ^= m << (k - n) } }
        r
    };
    let frob = |mut x: usize, g: usize| { for _ in 0..g { x = mul(x, x) } x };
    let q = 1usize << n;
    let act = |co: &Vec<usize>| -> Vec<usize> {   // sum of a_g sigma^g, as its table on L
        (0..q).map(|x| co.iter().enumerate().fold(0, |y, (g, &a)| y ^ mul(a, frob(x, g)))).collect()
    };
    let mut elems: Vec<Vec<usize>> = vec![vec![]];
    for _ in 0..n {
        elems = elems.iter().flat_map(|e| (0..q).map(move |a| { let mut f = e.clone(); f.push(a); f })).collect();
    }
    let tables: HashSet<Vec<usize>> = elems.iter().map(|e| act(e)).collect();
    let lin = tables.iter().all(|t| (0..q).all(|x| (0..q).all(|y| t[x ^ y] == t[x] ^ t[y])));
    let table = |a: usize, g: usize| act(&(0..n).map(|k| if k == g { a } else { 0 }).collect());
    let mut hom = true;
    for g in 0..n { for a in 1..q { for h in 0..n { for b in 1..q {
        let (ta, tb) = (table(a, g), table(b, h));
        let comp: Vec<usize> = (0..q).map(|x| ta[tb[x]]).collect();
        hom &= table(mul(a, frob(b, g)), (g + h) % n) == comp;
    } } } }
    (elems.len(), tables.len(), 1 << (n * n), lin, hom)
}

fn main() {
    let (one, i, c, ic, e2): (Q, Q, Q, Q, Q) = ((1, 0, 0, 0), (0, 1, 0, 0), (0, 0, 1, 0), (0, 0, 0, 1), (1, 0, 1, 0));
    let (basis, names) = ([one, i, c, ic], ["1", "i", "c", "ic"]);
    let mut bx: Vec<Q> = vec![];
    for a in -1..=1 { for b in -1..=1 { for x in -1..=1 { for y in -1..=1 {
        if (a, b, x, y) != Z { bx.push((a, b, x, y)) } } } } }
    let pairs = bx.len() * bx.len();
    println!("C * G over R, basis 1, i, c, ic; rule c z = conj(z) c, c c = 1");
    let m = sk(i, c);
    println!("c i = {:?}, -i c = {:?}, c c = {:?}", sk(c, i), (-m.0, -m.1, -m.2, -m.3), sk(c, c));
    for k in 0..4 { println!("phi({}) = {:?}", names[k], image(basis[k])) }
    let hom = bx.iter().all(|&u| bx.iter().all(|&v| image(sk(u, v)) == mat(image(u), image(v))));
    let d = det(&basis.iter().map(|&u| image(u).iter().flatten().copied().collect()).collect());
    println!("phi(u v) = phi(u) phi(v) for all {} pairs from the box: {}", pairs, yn(hom));
    println!("det of the 4 images as rows: {}, so C * G = M_2(R)", d);
    println!("phi(1 + c) = {:?}; (1 + c)(1 - c) = {:?}", image(e2), sk(e2, (1, 0, -1, 0)));
    let zs = bx.iter().map(|&u| bx.iter().filter(|&&v| sk(u, v) == Z).count()).sum::<usize>();
    println!("zero products among nonzero box pairs, C * G: {}", zs);
    let s: G2 = (-1, 0);                   // the twist: c c = -1
    let tw = bx.iter().all(|&u| bx.iter().all(|&v| skew(u, v, s) == hamilton(u, v)));
    let zt = bx.iter().map(|&u| bx.iter().filter(|&&v| skew(u, v, s) == Z).count()).sum::<usize>();
    println!("twisted by c c = -1: agrees with Hamilton's table on {} pairs: {}", pairs, yn(tw));
    println!("twisted: zero products among nonzero box pairs: {}; (1 + i + c + ic)(1 - i - c - ic) = {:?}",
             zt, skew((1, 1, 1, 1), (1, -1, -1, -1), s));
    for sg in [1i64, -1] {
        let sq: Vec<G2> = [(1, 1), (2, 0), (1, 2)].iter()
            .map(|l: &G2| { let u = (0, 0, l.0, l.1); let w = skew(u, u, (sg, 0)); (w.0, w.1) }).collect();
        println!("c c = {}: rescaling c by 1 + i, 2, 1 + 2i gives squares {:?}", sg, sq);
    }
    let bad: G2 = (0, 1);                  // a cocycle that is not real: c c = i
    let (lhs, rhs) = (skew(skew(c, c, bad), c, bad), skew(c, skew(c, c, bad), bad));
    println!("c c = i: (c c) c = {:?}, c (c c) = {:?}", lhs, rhs);
    let p = |u: Q| -> Q { (u.2, u.3, u.2, u.3) };   // project a + b c onto C(1 + c) along C
    let p2 = |u: Q| -> Q { let (x, y) = (p(u), sk(c, p(sk(c, u)))); (x.0 + y.0, x.1 + y.1, x.2 + y.2, x.3 + y.3) };
    println!("2p' on the basis 1, i, c, ic: {:?}", basis.iter().map(|&u| p2(u)).collect::<Vec<Q>>());
    let idem = bx.iter().all(|&u| { let w = p2(u); p2(w) == (2 * w.0, 2 * w.1, 2 * w.2, 2 * w.3) });
    let comm = [i, c].iter().all(|&g| bx.iter().all(|&u| p2(sk(g, u)) == sk(g, p2(u))));
    let pcomm = bx.iter().all(|&u| p(sk(c, u)) == sk(c, p(u)));
    println!("p' p' = p': {}; p' commutes with i and c: {}; p alone commutes with c: {}", yn(idem), yn(comm), yn(pcomm));
    let kern: Vec<Q> = bx.iter().copied().filter(|&u| p2(u) == Z).collect();
    println!("kernel of p' in the box: {} elements, all a - a c: {}", kern.len(),
             yn(kern.iter().all(|u| u.2 == -u.0 && u.3 == -u.1)));
    println!("(1 + c) z (1 + c) for z = 1, i, c, ic: {:?}", basis.iter().map(|&z| sk(sk(e2, z), e2)).collect::<Vec<Q>>());
    let fields = [ff(2, 0b111), ff(3, 0b1011)];
    for (n, f) in [2usize, 3].iter().zip(fields.iter()) {
        println!("F_{} * G, G cyclic of order {}: {} elements, {} distinct maps, {} F_2-linear maps; all linear: {}; product = composition: {}",
                 1 << n, n, f.0, f.1, f.2, yn(f.3), yn(f.4));
    }
    let (t2, n2): ([[i64; 2]; 2], G2) = ([[0, 1], [1, 0]], (1, 1));   // t on F_2[G] in the basis 1, t; N = span(1 + t)
    let lines: Vec<G2> = (0..4).map(|k| (k / 2, k % 2)).filter(|&v| v != (0, 0)).collect();   // over F_2 a line is one vector
    let comps: Vec<G2> = lines.iter().copied().filter(|v| (v.0 * n2.1 - v.1 * n2.0).rem_euclid(2) != 0).collect();
    let stable: Vec<G2> = comps.iter().copied()
        .filter(|v| ((t2[0][0] * v.0 + t2[0][1] * v.1) % 2, (t2[1][0] * v.0 + t2[1][1] * v.1) % 2) == *v).collect();
    println!("F_2[G], G of order 2 acting trivially: complements of span(1 + t): {}, G-stable: {}", comps.len(), stable.len());
    assert!(hom && d == -4 && zs > 0);                           // C * G = M_2(R), not a division ring
    assert!(tw && zt == 0);                                      // the twist is H, a division ring
    assert!(lhs != rhs);                                         // a non-real cocycle breaks associativity
    assert!(idem && comm && !pcomm && kern.len() == 8);          // Maschke's averaging
    assert!(fields.iter().all(|f| f.1 == f.2 && f.3 && f.4));    // L * G = End_K(L), by counting
    assert!(stable.is_empty() && comps.len() == 2);              // Maschke fails when |G| = 0
    println!("ALL CHECKS PASS");
}

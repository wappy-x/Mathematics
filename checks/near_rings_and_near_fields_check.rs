// Near-rings and near-fields -- the same check as the Python, in Rust.  No crates.
// Part 1: the 27 maps of the 3-hour clock Z/3, added pointwise and composed.
// Part 2: Dickson's near-field on the 9 elements a + bi of F_9, with i^2 = -1 = 2.
// Part 3: its 8 units against the quaternion group Q8, and its plane of order 9.
type Map = [usize; 3]; // f = (f(0), f(1), f(2))
fn add(f: Map, g: Map) -> Map { [0, 1, 2].map(|x| (f[x] + g[x]) % 3) }
fn comp(f: Map, g: Map) -> Map { [0, 1, 2].map(|x| f[g[x]]) } // fg: apply g, then f
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn fm(f: &Map) -> String { format!("({}, {}, {})", f[0], f[1], f[2]) }
fn fl(v: &[Map]) -> String { format!("[{}]", v.iter().map(fm).collect::<Vec<_>>().join(", ")) }
fn fmul(u: usize, v: usize) -> usize { // u = a + 3b stands for a + bi
    let (a, b, c, d) = (u % 3, u / 3, v % 3, v / 3);
    (a * c + 2 * b * d) % 3 + 3 * ((a * d + b * c) % 3)
}
fn fadd(u: usize, v: usize) -> usize { (u % 3 + v % 3) % 3 + 3 * ((u / 3 + v / 3) % 3) }
fn name(u: usize) -> String {
    let (a, b) = (u % 3, u / 3);
    let s = ["", "i", "2i"][b];
    if b == 0 { a.to_string() } else if a == 0 { s.to_string() } else { format!("{}+{}", a, s) }
}
fn names(v: &[usize]) -> String { format!("[{}]", v.iter().map(|&u| format!("'{}'", name(u))).collect::<Vec<_>>().join(", ")) }
fn nums(v: &[usize]) -> String { format!("[{}]", v.iter().map(|u| u.to_string()).collect::<Vec<_>>().join(", ")) }
fn is_sq(u: usize) -> bool { [1, 2, 3, 6].contains(&u) } // the nonzero squares, checked in main
fn frob(u: usize) -> usize { fmul(u, fmul(u, u)) } // u^3, the Frobenius map
fn pow5(u: usize) -> usize { fmul(frob(u), fmul(u, u)) } // u^5: multiplicative, not additive
fn dickt(u: usize, v: usize, tw: fn(usize) -> usize, on_sq: bool) -> usize { // Dickson's product u o v
    if v == 0 { 0 } else if is_sq(v) == on_sq { fmul(tw(u), v) } else { fmul(u, v) }
}
fn dick(u: usize, v: usize) -> usize { dickt(u, v, frob, false) }
fn counts(m: &dyn Fn(usize, usize) -> usize) -> (usize, usize, usize) {
    let (mut a, mut r, mut l) = (0, 0, 0);
    for x in 0..9 { for y in 0..9 { for z in 0..9 {
        if m(m(x, y), z) == m(x, m(y, z)) { a += 1 }
        if m(fadd(x, y), z) == fadd(m(x, z), m(y, z)) { r += 1 }
        if m(x, fadd(y, z)) == fadd(m(x, y), m(x, z)) { l += 1 }
    } } }
    (a, r, l)
}
fn order(x: usize, m: fn(usize, usize) -> usize) -> usize { let (mut k, mut y) = (1, x); while y != 1 && k < 9 { y = m(y, x); k += 1 } k } // 9: never back to 1
fn qmul(p: [i32; 4], q: [i32; 4]) -> [i32; 4] {
    let ([a, b, c, d], [e, f, g, h]) = (p, q);
    [a*e - b*f - c*g - d*h, a*f + b*e + c*h - d*g, a*g - b*h + c*e + d*f, a*h + b*g - c*f + d*e]
}
fn isos(t1: &[[usize; 8]; 8], t2: &[[usize; 8]; 8], p: &mut Vec<usize>) -> usize { // try every bijection
    if p.len() == 8 { return ((0..64).all(|k| p[t1[k / 8][k % 8]] == t2[p[k / 8]][p[k % 8]])) as usize }
    let mut n = 0;
    for v in 0..8 { if !p.contains(&v) { p.push(v); n += isos(t1, t2, p); p.pop(); } }
    n
}
struct Plane { lines: Vec<u128>, cls: Vec<usize>, line: Vec<Vec<usize>>, thru: Vec<[usize; 10]> }
fn plane(m: fn(usize, usize) -> usize) -> (Plane, usize, Vec<usize>) { // point x + 9y; lines y = x o m + b, x = c
    let mut lines = vec![];
    for s in 0..9 { for b in 0..9 { lines.push((0..9).fold(0u128, |a, x| a | 1 << (x + 9 * fadd(m(x, s), b)))) } }
    for c in 0..9 { lines.push((0..9).fold(0u128, |a, y| a | 1 << (c + 9 * y))) }
    let cls: Vec<usize> = (0..90).map(|k| k / 9).collect(); // slope 0..8, or 9 for vertical
    let (mut line, mut thru, mut cnt) = (vec![vec![0; 81]; 81], vec![[0; 10]; 81], vec![vec![0; 81]; 81]);
    for (k, &l) in lines.iter().enumerate() { for p in 0..81 { if l >> p & 1 == 1 {
        thru[p][cls[k]] = k;
        for q in 0..81 { if q != p && l >> q & 1 == 1 { line[p][q] = k; cnt[p][q] += 1 } }
    } } }
    let mut mults: Vec<usize> = (0..81).flat_map(|p| (0..81).filter(move |&q| q != p).map(move |q| (p, q))).map(|(p, q)| cnt[p][q]).collect();
    mults.sort(); mults.dedup();
    (Plane { lines, cls, line, thru }, 81 * 80 / 2, mults)
}
fn meet(pl: &Plane, a: usize, b: usize) -> usize { (pl.lines[a] & pl.lines[b]).trailing_zeros() as usize }
fn desargues(pl: &Plane, a: usize, b: usize, c: usize, a2: usize) -> (usize, usize, bool) { // centre O = (0, 0)
    let b2 = meet(pl, pl.thru[a2][pl.cls[pl.line[a][b]]], pl.line[0][b]);
    let c2 = meet(pl, pl.thru[a2][pl.cls[pl.line[a][c]]], pl.line[0][c]);
    (b2, c2, pl.cls[pl.line[b][c]] == pl.cls[pl.line[b2][c2]])
}
fn sweep(pl: &Plane) -> (usize, usize) {
    let star: Vec<u128> = pl.lines.iter().copied().filter(|l| l & 1 == 1).collect(); // the 10 lines through O
    let pts = |l: u128| (1..81).filter(move |&p| l >> p & 1 == 1);
    let (mut n, mut bad) = (0, 0);
    for s in 0..10 { for t in s + 1..10 { for u in t + 1..10 {
        for a in pts(star[s]) { for b in pts(star[t]) { for c in pts(star[u]) { for a2 in pts(star[s]) { if a2 != a {
            n += 1; if !desargues(pl, a, b, c, a2).2 { bad += 1 }
        } } } } }
    } } }
    (n, bad)
}
fn pt(p: usize) -> String { format!("({}, {})", name(p % 9), name(p / 9)) }
fn primes(n: usize) -> Vec<usize> { (2..=n).filter(|&p| n % p == 0 && (2..p).all(|d| p % d != 0)).collect() }
fn main() {
    let maps: Vec<Map> = (0..27).map(|k| [k / 9, k / 3 % 3, k % 3]).collect();
    let (id, sq): (Map, Map) = ([0, 1, 2], [0, 1, 1]); // x and x^2, wrapped at 3
    let two = add(id, id);
    println!("maps of Z/3: {}; h = squaring, f = g = identity, at x = 1:", maps.len());
    println!("  h(f + g)(1) = h({}) = {};  (hf + hg)(1) = 1 + 1 = {}", two[1], comp(sq, two)[1], add(sq, sq)[1]);
    let (mut right, mut left, mut nt) = (0, 0, 0);
    for &f in &maps { for &g in &maps { for &h in &maps {
        nt += 1;
        if comp(add(f, g), h) == add(comp(f, h), comp(g, h)) { right += 1 }
        if comp(h, add(f, g)) == add(comp(h, f), comp(h, g)) { left += 1 }
    } } }
    let left_maps: Vec<Map> = maps.iter().copied().filter(|&h| maps.iter().all(|&f| maps.iter().all(|&g| comp(h, add(f, g)) == add(comp(h, f), comp(h, g))))).collect();
    let additive: Vec<Map> = maps.iter().copied().filter(|h| (0..3).all(|x| (0..3).all(|y| h[(x + y) % 3] == (h[x] + h[y]) % 3))).collect();
    println!("triples (f, g, h): {}; (f + g)h = fh + gh holds in {}; h(f + g) = hf + hg in {}", nt, right, left);
    println!("maps h with h(f + g) = hf + hg always: {}; the additive maps: {}", fl(&left_maps), fl(&additive));
    let zero_sym: Vec<Map> = maps.iter().copied().filter(|f| f[0] == 0).collect();
    let consts: Vec<Map> = maps.iter().copied().filter(|f| f[0] == f[1] && f[1] == f[2]).collect();
    let mut split: Vec<Map> = zero_sym.iter().flat_map(|&a| consts.iter().map(move |&c| add(a, c))).collect(); split.sort(); split.dedup();
    let moved = maps.iter().filter(|&&f| comp(f, [0, 0, 0]) != [0, 0, 0]).count();
    println!("zero-symmetric part M0: {} maps; constant part Mc: {} maps; distinct sums f0 + fc: {}", zero_sym.len(), consts.len(), split.len());
    println!("maps with f.0 = 0 (the constant f(0)): {}; with f.0 != 0: {}", maps.len() - moved, moved);
    let mut aff: Vec<Map> = (0..9).map(|k| { let (a, b) = (k / 3, k % 3); [b, (a + b) % 3, (2 * a + b) % 3] }).collect(); aff.sort(); // x -> sx + t
    let slope = |f: Map| (f[1] + 3 - f[0]) % 3;
    let closed = aff.iter().all(|&f| aff.iter().all(|&g| aff.contains(&add(f, g)) && aff.contains(&comp(f, g))));
    let hom = aff.iter().all(|&f| aff.iter().all(|&g| slope(add(f, g)) == (slope(f) + slope(g)) % 3 && slope(comp(f, g)) == slope(f) * slope(g) % 3));
    let kernel: Vec<Map> = aff.iter().copied().filter(|&f| slope(f) == 0).collect();
    let lin: Vec<Map> = aff.iter().copied().filter(|f| f[0] == 0).collect();
    let is_ideal = |id: &Vec<Map>| id.iter().all(|&i| id.iter().all(|&j| id.contains(&add(i, j))))
        && id.iter().all(|&i| aff.iter().all(|&n| id.contains(&comp(i, n))))
        && aff.iter().all(|&n| aff.iter().all(|&m| id.iter().all(|&i| id.contains(&add(comp(n, add(m, i)), comp(n, m).map(|v| (3 - v) % 3))))));
    println!("affine maps x -> sx + t: {}; closed under + and composition: {}", aff.len(), yn(closed));
    println!("slope s is a homomorphism onto the ring Z/3: {}; its kernel: {}", yn(hom), fl(&kernel));
    println!("kernel passes the ideal tests: {}; the maps x -> sx pass: {}", yn(is_ideal(&kernel)), yn(is_ideal(&lin)));
    let nz: Vec<usize> = (1..9).collect();
    let mut squares: Vec<usize> = nz.iter().map(|&x| fmul(x, x)).collect(); squares.sort(); squares.dedup();
    println!("F_9: nonzero squares {}; Frobenius a^3 sends i to {}", names(&squares), name(frob(3)));
    println!("i o (1 + i) = {};  i o 1 + i o i = {}", name(dick(3, 4)), name(fadd(dick(3, 1), dick(3, 3))));
    let (asc, rd, ld) = counts(&dick);
    let coupled = nz.iter().all(|&b| nz.iter().all(|&c| is_sq(dick(b, c)) == (is_sq(b) == is_sq(c))));
    println!("of 729 triples: associative {}, right distributive {}, left distributive {}", asc, rd, ld);
    println!("a o b is a square exactly when a, b are both squares or both not: {}", yn(coupled));
    println!("F_9's own product: associative, right, left = {:?}", counts(&fmul));
    let ords: Vec<usize> = nz.iter().map(|&x| order(x, dick)).collect();
    let ford: Vec<usize> = nz.iter().map(|&x| order(x, fmul)).collect();
    let noncomm = nz.iter().map(|&x| nz.iter().filter(|&&y| dick(x, y) != dick(y, x)).count()).sum::<usize>();
    let inv_ok = nz.iter().all(|&x| nz.iter().any(|&y| dick(x, y) == 1 && dick(y, x) == 1));
    println!("units {}", names(&nz));
    println!("  orders in the near-field {}; in the field F_9 {}", nums(&ords), nums(&ford));
    println!("every unit has a two-sided inverse: {}; ordered pairs that do not commute: {}", yn(inv_ok), noncomm);
    println!("(1+i) o i = {}, i o (1+i) = {}, 2 o (1+2i) = {}", name(dick(4, 3)), name(dick(3, 4)), name(dick(2, 7)));
    let q: Vec<[i32; 4]> = vec![[1, 0, 0, 0], [-1, 0, 0, 0], [0, 1, 0, 0], [0, -1, 0, 0], [0, 0, 1, 0], [0, 0, -1, 0], [0, 0, 0, 1], [0, 0, 0, -1]];
    let tab = |m: &dyn Fn(usize, usize) -> usize| { let mut t = [[0; 8]; 8]; for x in 0..8 { for y in 0..8 { t[x][y] = m(x, y) } } t };
    let (tu, tf) = (tab(&|x, y| dick(x + 1, y + 1) - 1), tab(&|x, y| fmul(x + 1, y + 1) - 1));
    let tq = tab(&|x, y| q.iter().position(|&r| r == qmul(q[x], q[y])).unwrap());
    let (iu, iff) = (isos(&tu, &tq, &mut vec![]), isos(&tf, &tq, &mut vec![]));
    println!("bijections onto Q8 = 1, -1, i, -i, j, -j, k, -k keeping products: near-field {}, field F_9 {}", iu, iff);
    let (wrong_side, fifth) = (counts(&|u, v| dickt(u, v, frob, true)), counts(&|u, v| dickt(u, v, pow5, false)));
    println!("twist on the squares instead: {:?}; twist a^5 instead of a^3: {:?}", wrong_side, fifth);
    let ((pl, np, mults), (fpl, _, _)) = (plane(dick), plane(fmul));
    let ((nt9, bad), (ft, fbad)) = (sweep(&pl), sweep(&fpl));
    let (b2, c2, ok) = desargues(&pl, 1, 9, 13, 3); // A = (1, 0), B = (0, 1), C = (1+i, 1), A' = (i, 0)
    let mstr = format!("{{{}}}", mults.iter().map(|m| m.to_string()).collect::<Vec<_>>().join(", "));
    println!("near-field plane: 81 points, {} lines, {} pairs of points, each on {} line(s)", pl.lines.len(), np, mstr);
    println!("Desargues at O = (0, 0): {} configurations, {} fail; over the field F_9: {} of {} fail", nt9, bad, fbad, ft);
    println!("A = (1, 0), B = (0, 1), C = (1+i, 1), A' = (i, 0) -> B' = {}, C' = {}; BC parallel to B'C': {}; over F_9 C' = {}",
             pt(b2), pt(c2), yn(ok), pt(desargues(&fpl, 1, 9, 13, 3).1));
    let mut dickson = vec![];
    for qq in 2..11usize { if primes(qq).len() == 1 { for n in 2..7u32 {
        let qn = qq.pow(n);
        if qn < 100 && primes(n as usize).iter().all(|p| (qq - 1) % p == 0) && (n % 4 != 0 || (qq - 1) % 4 == 0) { dickson.push(qn) }
    } } }
    dickson.sort(); println!("orders below 100 of Dickson near-fields that are not fields: {}", nums(&dickson));
    println!("the seven exceptional near-fields (Zassenhaus 1935), orders: 5^2, 11^2, 7^2, 23^2, 11^2, 29^2, 59^2");
    assert!(right == nt && left < right && left_maps == additive); // two roads to the 3 maps
    assert!(split.len() == zero_sym.len() * consts.len() && split.len() == maps.len() && moved == 18);
    assert!(closed && hom && kernel == consts && is_ideal(&kernel) && !is_ideal(&lin));
    assert!(squares == vec![1, 2, 3, 6] && (asc, rd) == (729, 729) && ld < 729 && coupled && counts(&fmul) == (729, 729, 729));
    assert!(inv_ok && { let mut so = ords.clone(); so.sort(); so } == vec![1, 2, 4, 4, 4, 4, 4, 4] && ford.contains(&8));
    assert!(iu == 24 && iff == 0 && noncomm == 24); // Q8, against |Aut Q8| = 24
    assert!(wrong_side.0 < 729 && fifth.1 < 729);
    assert!(pl.lines.len() == 90 && np == 3240 && mults == vec![1] && fbad == 0 && bad > 0 && !ok);
    assert!(dickson == vec![9, 25, 49, 64, 81]);
    println!("ALL CHECKS PASS");
}

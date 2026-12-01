// 2-categories and bicategories -- the check behind the card.  std only.
// Part 1, spans of finite sets: a span is its list of apex points (left foot,
// right foot, label); composing is the pullback.  The span is the machine
// "has a b appeared?": state 1 = no b yet, state 2 = a b seen; letters a, b.
// Part 2, the 2-category of categories on one-object categories (groups).
#[derive(Clone, PartialEq, Debug)]
enum Lb { L(&'static str), P(Box<Lb>, Box<Lb>) }
type Pt = (usize, usize, Lb);
fn pair(x: &Lb, y: &Lb) -> Lb { Lb::P(Box::new(x.clone()), Box::new(y.clone())) }
fn sl(l: &Lb) -> String { match l { Lb::L(s) => format!("'{}'", s), Lb::P(x, y) => format!("({}, {})", sl(x), sl(y)) } }
fn sp(p: &Pt) -> String { format!("({}, {}, {})", p.0, p.1, sl(&p.2)) }
fn parts(l: &Lb) -> (Lb, Lb) { match l { Lb::P(x, y) => ((**x).clone(), (**y).clone()), _ => panic!() } }
fn comp(s: &[Pt], t: &[Pt]) -> Vec<Pt> { // pullback: s then t where s's right foot is t's left foot
    let mut out = vec![];
    for a in s { for b in t { if a.1 == b.0 { out.push((a.0, b.1, pair(&a.2, &b.2))); } } }
    out
}
type Mx = [[usize; 2]; 2];
fn counts(s: &[Pt]) -> Mx { let mut m = [[0; 2]; 2]; for p in s { m[p.0 - 1][p.1 - 1] += 1; } m }
fn mul(a: &Mx, b: &Mx) -> Mx {
    let mut m = [[0; 2]; 2];
    for i in 0..2 { for j in 0..2 { for k in 0..2 { m[i][j] += a[i][k] * b[k][j]; } } }
    m
}
fn sm(m: &Mx) -> String { format!("[[{}, {}], [{}, {}]]", m[0][0], m[0][1], m[1][0], m[1][1]) }
fn runs(n: u32) -> Mx { // third road: run the machine on every word of length n
    let mut m = [[0; 2]; 2];
    for x in 1..3 { for w in 0..(1usize << n) {
        let mut q = x;
        for i in 0..n { if (w >> i) & 1 == 1 { q = 2; } }
        m[x - 1][q - 1] += 1;
    } }
    m
}
fn yn(b: bool) -> &'static str { if b { "yes" } else { "no" } }
fn has(s: &[Pt], p: &Pt) -> bool { s.iter().any(|q| q == p) }
fn same(a: &[Pt], b: &[Pt]) -> bool { a.len() == b.len() && a.iter().all(|p| has(b, p)) && b.iter().all(|p| has(a, p)) }
fn assoc(p: &Pt) -> Pt { let (xy, z) = parts(&p.2); let (x, y) = parts(&xy); (p.0, p.1, pair(&x, &pair(&y, &z))) }
fn lab(p: &Pt) -> Lb { p.2.clone() }
fn on_left(f: fn(&Pt) -> Pt, p: &Pt) -> Pt { let (x, y) = parts(&p.2); (p.0, p.1, pair(&lab(&f(&(0, 0, x))), &y)) }
fn on_right(f: fn(&Pt) -> Pt, p: &Pt) -> Pt { let (x, y) = parts(&p.2); (p.0, p.1, pair(&x, &lab(&f(&(0, 0, y))))) }
fn brackets(n: usize) -> usize { if n == 1 { 1 } else { (1..n).map(|i| brackets(i) * brackets(n - i)).sum() } }
fn nb(l: &Lb) -> usize { let (x, y) = parts(l); [x, y].iter().filter(|z| **z == Lb::L("b")).count() }
fn seen(l: &Lb) -> Lb { Lb::L(if nb(l) > 0 { "b" } else { "a" }) }
fn parity(l: &Lb) -> Lb { Lb::L(if nb(l) == 1 { "b" } else { "a" }) }
fn mu(p: &Pt, rule: fn(&Lb) -> Lb) -> Pt { (p.0, p.1, rule(&p.2)) }

const G: [[usize; 3]; 6] = [[0, 1, 2], [1, 0, 2], [0, 2, 1], [2, 1, 0], [1, 2, 0], [2, 0, 1]];
const NAME: [&str; 6] = ["e", "s", "t", "u", "r", "r2"];
fn c(p: usize, q: usize) -> usize { // p after q, as indices into G
    let t = [G[p][G[q][0]], G[p][G[q][1]], G[p][G[q][2]]];
    (0..6).find(|&i| G[i] == t).unwrap()
}

fn main() {
    let a = Lb::L("a"); let b = Lb::L("b");
    let step: Vec<Pt> = vec![(1, 1, a.clone()), (1, 2, b.clone()), (2, 2, a.clone()), (2, 2, b.clone())];
    let m = counts(&step);
    let s2 = comp(&step, &step);
    println!("span STEP: apex {}, count matrix {}", step.len(), sm(&m));
    println!("STEP;STEP by pullback: apex {}, count matrix {}", s2.len(), sm(&counts(&s2)));
    println!("matrix square {}; runs on 2-letter words {}", sm(&mul(&m, &m)), sm(&runs(2)));
    let ent: usize = m.iter().flatten().map(|x| x * x).sum();
    println!("plain product, no matching: apex {}; entrywise square: apex {}", step.len() * step.len(), ent);
    let (l, r) = (comp(&s2, &step), comp(&step, &s2));
    println!("(STEP;STEP);STEP apex {}, {}; STEP;(STEP;STEP) apex {}, {}", l.len(), sm(&counts(&l)), r.len(), sm(&counts(&r)));
    let cube = mul(&mul(&m, &m), &m);
    println!("matrix cube {}; runs on 3-letter words {}", sm(&cube), sm(&runs(3)));
    println!("one run on abb from state 1: left {}, right {}", sp(&l[3]), sp(&r[3]));
    let common = l.iter().filter(|p| has(&r, p)).count();
    println!("the two bracketings are equal sets: {}; points in common: {}", yn(same(&l, &r)), common);
    let img: Vec<Pt> = l.iter().map(assoc).collect();
    let distinct = (0..img.len()).all(|i| (0..i).all(|j| img[i] != img[j]));
    let ok_assoc = same(&img, &r) && distinct;
    println!("associator matches the {} points one for one, feet kept: {}", l.len(), yn(ok_assoc));
    let id: Vec<Pt> = vec![(1, 1, Lb::L("id")), (2, 2, Lb::L("id"))];
    let is = comp(&id, &step);
    let unitor: Vec<Pt> = is.iter().map(|p| (p.0, p.1, parts(&p.2).1)).collect();
    println!("identity span apex {}, {}; ID;STEP apex {}, equal to STEP: {}; after the unitor: {}",
        id.len(), sm(&counts(&id)), is.len(), yn(same(&is, &step)), yn(same(&unitor, &step)));
    let f4 = comp(&l, &step);
    let short: Vec<Pt> = f4.iter().map(|p| assoc(&assoc(p))).collect();
    let long: Vec<Pt> = f4.iter().map(|p| on_right(assoc, &assoc(&on_left(assoc, p)))).collect();
    println!("pentagon: {} bracketings of 4 spans; on {} points the 2-step route equals the 3-step route: {}",
        brackets(4), f4.len(), yn(short == long));
    let rules: [(&str, fn(&Lb) -> Lb); 2] = [("seen a b", seen), ("odd number of b", parity)];
    for (name, rule) in rules {
        let off: Vec<&Pt> = s2.iter().filter(|p| !has(&step, &mu(p, rule))).collect();
        let tail = if off.is_empty() { String::new() } else { format!(", {}", sp(off[0])) };
        println!("mu = {}: pairs landing off STEP {} of {}{}", name, off.len(), s2.len(), tail);
    }
    let mu_ok = s2.iter().all(|p| has(&step, &mu(p, seen)));
    let mut assoc_ok = 0;
    for p in &l {
        let (xy, z) = parts(&p.2);
        let first = mu(&(p.0, p.1, pair(&seen(&xy), &z)), seen);
        let q = assoc(p); let (x, yz) = parts(&q.2);
        let then = mu(&(q.0, q.1, pair(&x, &seen(&yz))), seen);
        if first == then { assoc_ok += 1; }
    }
    let units = step.iter().filter(|p| mu(&(p.0, p.1, pair(&a, &p.2)), seen) == **p
        && mu(&(p.0, p.1, pair(&p.2, &a)), seen) == **p).count();
    println!("monad laws: associativity on {} triples {}; unit laws on {} points {}", l.len(), assoc_ok, step.len(), units);

    let v = [(1, 0), (0, 1), (1, 1)]; // the nonzero vectors of F2 x F2
    let mut gl: Vec<[usize; 3]> = vec![];
    for k in 0..16 { // every 2-by-2 matrix over F2, entries k's four bits
        let e: Vec<usize> = (0..4).map(|i| (k >> i) & 1).collect();
        let im: Vec<(usize, usize)> = v.iter().map(|w| ((e[0] * w.0 + e[1] * w.1) % 2, (e[2] * w.0 + e[3] * w.1) % 2)).collect();
        let ok = !im.contains(&(0, 0)) && im[0] != im[1] && im[0] != im[2] && im[1] != im[2];
        if ok { gl.push([0, 1, 2].map(|i| v.iter().position(|w| *w == im[i]).unwrap())); }
    }
    let gl_all = gl.len() == 6 && G.iter().all(|g| gl.contains(g));
    println!("invertible 2-by-2 matrices over F2: {}, each a rearrangement of the 3 nonzero vectors; all 6 rearrangements appear: {}", gl.len(), yn(gl_all));
    let mut homs: Vec<[usize; 6]> = vec![];
    for k in 0..6usize.pow(6) { // every function G -> G, kept if it respects composing
        let h: [usize; 6] = [0, 1, 2, 3, 4, 5].map(|i| (k / 6usize.pow(i as u32)) % 6);
        if (0..6).all(|p| (0..6).all(|q| h[c(p, q)] == c(h[p], h[q]))) { homs.push(h); }
    }
    let mut cells: Vec<(usize, usize, usize)> = vec![];
    for f in 0..homs.len() { for g in 0..homs.len() { for k in 0..6 {
        if (0..6).all(|x| c(homs[g][x], k) == c(k, homs[f][x])) { cells.push((f, g, k)); }
    } } }
    println!("functors G -> G (homomorphisms): {}; natural transformations: {}", homs.len(), cells.len());
    let (mut two, mut bad_h) = (0, 0);
    for x in &cells { for y in &cells {
        if c(y.2, homs[y.0][x.2]) == c(homs[y.1][x.2], y.2) { two += 1; }
        let ya = c(y.2, x.2);
        if !(0..6).all(|z| c(homs[y.1][homs[x.1][z]], ya) == c(ya, homs[y.0][homs[x.0][z]])) { bad_h += 1; }
    } }
    println!("horizontal composite, two formulas agree: {} of {}; beta alpha without pushing alpha along h, not natural: {}", two, cells.len() * cells.len(), bad_h);
    let (mut quads, mut good, mut good_bad) = (0usize, 0usize, 0usize);
    for x in &cells { for x2 in cells.iter().filter(|z| z.0 == x.1) {
        for y in &cells { for y2 in cells.iter().filter(|z| z.0 == y.1) {
            let (h, h1) = (&homs[y.0], &homs[y.1]);
            let lhs = c(c(y2.2, y.2), h[c(x2.2, x.2)]);
            let rhs = c(c(y2.2, h1[x2.2]), c(y.2, h[x.2]));
            quads += 1; if lhs == rhs { good += 1; }
            if c(c(y2.2, y.2), c(x2.2, x.2)) == c(c(y2.2, x2.2), c(y.2, x.2)) { good_bad += 1; }
        } }
    } }
    println!("interchange: {} of {} quadruples agree; with beta alpha instead: {} agree", good, quads, good_bad);
    let sign: [usize; 6] = [0, 1, 1, 1, 0, 0]; // odd moves to s, even to e
    let h1: [usize; 6] = sign.map(|p| c(c(2, p), 2)); // sign, conjugated by t
    let (s, t, rr) = (1, 2, 4);
    let hta = c(t, s);
    let lhs = c(c(rr, t), sign[hta]);
    let rhs = c(c(rr, h1[t]), c(t, sign[s]));
    println!("worked quadruple: alpha = s, alpha' = t, beta = t, beta' = r, h = sign: alpha'alpha = {}, h(alpha'alpha) = {}, beta'beta = {}, left = {}; h'(alpha') = {}, beta'h'(alpha') = {}, beta h(alpha) = {}, right = {}",
        NAME[hta], NAME[sign[hta]], NAME[c(rr, t)], NAME[lhs], NAME[h1[t]], NAME[c(rr, h1[t])], NAME[c(t, sign[s])], NAME[rhs]);

    assert!(counts(&s2) == mul(&m, &m) && mul(&m, &m) == runs(2) && s2.len() == 8); // pullback, matrix, machine
    assert!(counts(&l) == counts(&r) && counts(&l) == cube && cube == runs(3) && l.len() == 16);
    assert!(!same(&l, &r) && ok_assoc && short == long); // iso, not equal; pentagon
    assert!(mu_ok && assoc_ok == 16 && units == 4); // STEP is a monad: a category
    assert!(homs.len() == 10 && cells.len() == homs.len() * 6 && homs.contains(&sign) && homs.contains(&h1) && gl_all);
    assert!([hta, sign[hta], c(rr, t), lhs, h1[t], c(rr, h1[t]), c(t, sign[s]), rhs].map(|v| NAME[v]) == ["r2", "e", "s", "s", "u", "t", "r2", "s"]); // by hand
    assert!(two == cells.len() * cells.len() && good == quads && quads == (10 * 6 * 6usize).pow(2) && lhs == rhs);
    println!("ALL CHECKS PASS");
}

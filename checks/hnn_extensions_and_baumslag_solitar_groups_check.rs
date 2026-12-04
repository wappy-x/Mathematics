// HNN extensions and Baumslag-Solitar groups -- the check behind the card.  std only, no crates.
// A word is a string: a, t are the letters and A, T their undos (a^-1, t^-1).
// Road 1: Britton's pinch rule, pure symbol pushing.  Road 2: BS(1, 2) as maps x -> 2^k x + b.

// A number num / 2^e, kept in lowest terms: every b in BS(1, 2) has this shape.
#[derive(Clone, Copy, PartialEq, Debug)]
struct Dy { num: i128, e: u32 }

fn dy(num: i128, e: u32) -> Dy {
    let (mut num, mut e) = (num, e);
    while e > 0 && num % 2 == 0 { num /= 2; e -= 1; }
    Dy { num, e }
}
fn add(x: Dy, y: Dy) -> Dy {
    let e = x.e.max(y.e);
    dy((x.num << (e - x.e)) + (y.num << (e - y.e)), e)
}
fn times2k(x: Dy, k: i64) -> Dy {
    if k >= 0 { dy(x.num << k, x.e) } else { dy(x.num, x.e + (-k) as u32) }
}
fn qstr(b: Dy) -> String {
    if b.e == 0 { format!("{}", b.num) } else { format!("{}/{}", b.num, 1i128 << b.e) }
}

// BS(m, n) = <a, t | t a^m t^-1 = a^n>; returns a-powers and t-signs, all pinches done
fn britton(word: &str, m: i64, n: i64, test: bool) -> (Vec<i64>, Vec<i64>) {
    let (mut ks, mut es): (Vec<i64>, Vec<i64>) = (vec![0], vec![]);
    for c in word.chars() {
        if c == 'a' || c == 'A' {
            *ks.last_mut().unwrap() += if c == 'a' { 1 } else { -1 };
            continue;
        }
        let e = if c == 't' { 1 } else { -1 };
        let k = *ks.last().unwrap();
        if !es.is_empty() && *es.last().unwrap() == -e {
            let (d, r) = if *es.last().unwrap() == 1 { (m, n) } else { (n, m) };
            if k % d == 0 || !test { // test = false: the careless version
                es.pop(); ks.pop();
                *ks.last_mut().unwrap() += k.div_euclid(d) * r;
                continue;
            }
        }
        es.push(e); ks.push(0);
    }
    (ks, es)
}
fn trivial_b(w: &str, test: bool) -> bool { britton(w, 1, 2, test) == (vec![0], vec![]) }

// (k, b) means x -> 2^k x + b; letters compose like functions
fn affine(word: &str) -> (i64, Dy) {
    let (mut k, mut b) = (0i64, dy(0, 0));
    for c in word.chars() {
        let (k2, b2) = match c { 'a' => (0, dy(1, 0)), 'A' => (0, dy(-1, 0)), 't' => (1, dy(0, 0)), _ => (-1, dy(0, 0)) };
        b = add(times2k(b2, k), b);
        k += k2;
    }
    (k, b)
}
fn show(f: (i64, Dy)) -> String { format!("2^{} x + {}", f.0, qstr(f.1)) }
fn nf_map(p: u32, m: i128, q: i64) -> (i64, Dy) { (q - p as i64, dy(m, p)) } // t^-p a^m t^q, by formula
fn inv(c: char) -> char { match c { 'a' => 'A', 'A' => 'a', 't' => 'T', _ => 't' } }

type P = [usize; 5];
fn ev(word: &str, a: &P, t: &P) -> P { // evaluate in S5, composed like functions
    let mut out: P = [0, 1, 2, 3, 4];
    for c in word.chars() {
        let mut p = if c == 'a' || c == 'A' { *a } else { *t };
        if c.is_uppercase() { let mut q = [0; 5]; for i in 0..5 { q[p[i]] = i; } p = q; }
        let mut o = [0; 5];
        for i in 0..5 { o[i] = out[p[i]]; }
        out = o;
    }
    out
}
fn perms(k: usize, cur: &mut Vec<usize>, all: &mut Vec<P>) { // all of S5, in dictionary order
    if k == 5 { all.push([cur[0], cur[1], cur[2], cur[3], cur[4]]); return; }
    for v in 0..5 {
        if !cur.contains(&v) { cur.push(v); perms(k + 1, cur, all); cur.pop(); }
    }
}

fn main() {
    let zero = (0i64, dy(0, 0));
    println!("BS(1,2): a(x) = x + 1, t(x) = 2x");
    println!("t a t^-1      -> {}", show(affine("taT")));
    println!("a a           -> {}", show(affine("aa")));
    println!("t^-1 a t      -> {}", show(affine("Tat")));
    assert!(affine("taT") == affine("aa") && affine("Tat") == (0, dy(1, 1)));
    let mut x = dy(5, 0);
    for c in "taT".chars().rev() {
        x = match c { 't' => times2k(x, 1), 'T' => times2k(x, -1), _ => add(x, dy(1, 0)) };
        println!("  x = 5 after {}: {}", c, qstr(x));
    }
    let w1 = "TataTAtA"; // the commutator of t^-1 a t with a
    println!("w1 = T a t a T A t A, britton -> {:?}  map -> {}", britton(w1, 1, 2, true), show(affine(w1)));
    assert!(trivial_b(w1, true) && affine(w1) == zero);
    let nf = "TTTaaattttt";
    println!("t^-3 a^3 t^5  -> {}  formula -> {}  letters {}", show(affine(nf)), show(nf_map(3, 3, 5)), nf.len());
    assert!(affine(nf) == nf_map(3, 3, 5) && affine(nf) == (2, dy(3, 3)));
    let w10 = format!("{}a{}", "t".repeat(10), "T".repeat(10));
    println!("t^10 a t^-10  -> {}  britton -> {:?}  letters {}", show(affine(&w10)), britton(&w10, 1, 2, true), w10.len());
    assert!(britton(&w10, 1, 2, true) == (vec![1024], vec![]) && affine(&w10) == (0, dy(1024, 0)));

    println!("reduced words: length, count, trivial by Britton, by maps; called trivial by exponent sums, careless pinch");
    let mut words: Vec<String> = vec![String::new()];
    let (mut tot, mut count) = ([0usize; 4], 0usize);
    for l in 1..=10 {
        let mut nw = Vec::new();
        for w in &words {
            for c in "aAtT".chars() {
                if w.chars().last() == Some(inv(c)) { continue; }
                nw.push(format!("{}{}", w, c));
            }
        }
        words = nw;
        let nb = words.iter().filter(|w| trivial_b(w, true)).count();
        let na = words.iter().filter(|w| affine(w) == zero).count();
        let cnt = |w: &String, c: char| w.chars().filter(|&d| d == c).count();
        let ns = words.iter().filter(|w| cnt(w, 'a') == cnt(w, 'A') && cnt(w, 't') == cnt(w, 'T')).count();
        let nc = words.iter().filter(|w| trivial_b(w, false)).count();
        assert!(nb == na); // road 1 against road 2, length by length
        assert!(words.len() == 4 * 3usize.pow(l - 1)); // 4 first letters, then 3 that do not cancel
        tot = [tot[0] + nb, tot[1] + na, tot[2] + ns, tot[3] + nc];
        count += words.len();
        println!("  {:2} {:6} {:4} {:4} {:5} {:4}", l, words.len(), nb, na, ns, nc);
    }
    println!("totals, lengths 1 to 10: {:?} among {} reduced words", tot, count);
    assert!(tot[0] == tot[1] && tot[0] > 0 && tot[2] > tot[0] && tot[3] > tot[0]);

    println!("BS(2,3) = <a, t | t a^2 t^-1 = a^3>; psi: a -> a^2, t -> t");
    let psi = |w: &str| w.replace("a", "aa").replace("A", "AA");
    let w2 = "taTatATA"; // the commutator of t a t^-1 with a
    println!("w2 = t a T a t A T A, britton -> {:?}", britton(w2, 2, 3, true));
    println!("psi(w2), britton -> {:?}", britton(&psi(w2), 2, 3, true));
    println!("psi(t a T A), britton -> {:?}", britton(&psi("taTA"), 2, 3, true));
    assert!(britton(w2, 2, 3, true).1 == vec![1, -1, 1, -1]); // four t-letters left, no pinch: w2 is not 1
    assert!(britton(&psi(w2), 2, 3, true) == (vec![0], vec![])); // but psi kills it
    assert!(britton(&psi("taTA"), 2, 3, true) == (vec![1], vec![])); // a is hit, so psi is onto
    assert!(britton("taaT", 2, 3, true) == britton("aaa", 2, 3, true) && britton("aaa", 2, 3, true) == (vec![3], vec![]));

    let mut s5 = Vec::new();
    perms(0, &mut Vec::new(), &mut s5);
    let e: P = [0, 1, 2, 3, 4];
    let (mut pairs, mut seen) = (0usize, 0usize);
    for a in &s5 {
        for t in &s5 {
            if ev("taaT", a, t) == ev("aaa", a, t) {
                pairs += 1;
                if ev(w2, a, t) != e { seen += 1; }
            }
        }
    }
    let five = s5.iter().filter(|a| **a != e && ev("aaaaa", a, &e) == e).count();
    println!("S5: {} pairs (a, t) searched; obeying the relation {}, five-cycles {}, pairs where w2 is not 1: {}", s5.len() * s5.len(), pairs, five, seen);
    assert!(pairs == 120 + five * 5 && five == 24 && seen == 0);
    println!("ALL CHECKS PASS");
}

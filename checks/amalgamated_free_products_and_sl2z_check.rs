// Amalgamated free products and SL(2, Z) -- the check behind the card.  std only.
// A matrix [[a, b], [c, d]] is [a, b, c, d].  A word is a sign (+1 or -1, standing
// for I or -I) and a list of letters (name, power).
use std::collections::HashMap;
use std::f64::consts::PI;

type Mat = [i64; 4];
type Word = Vec<(char, i64)>;
const I: Mat = [1, 0, 0, 1]; const NEG: Mat = [-1, 0, 0, -1];
const S: Mat = [0, -1, 1, 0]; const U: Mat = [0, -1, 1, 1]; const T: Mat = [1, 1, 0, 1];

fn mul(m: Mat, n: Mat) -> Mat {
    [m[0] * n[0] + m[1] * n[2], m[0] * n[1] + m[1] * n[3], m[2] * n[0] + m[3] * n[2], m[2] * n[1] + m[3] * n[3]]
}
fn power(m: Mat, k: i64) -> Mat { let mut r = I; for _ in 0..k { r = mul(r, m); } r }
fn order(m: Mat) -> i64 { (1..13).find(|&k| power(m, k) == I).unwrap_or(0) } // smallest k <= 12 with m^k = I; 0 if none
fn gen(x: char) -> Mat { if x == 'S' { S } else { U } }
fn ord(x: char) -> i64 { if x == 'S' { 4 } else { 6 } }
fn value(sign: i64, word: &Word) -> Mat { word.iter().fold(if sign > 0 { I } else { NEG }, |r, &(x, e)| mul(r, power(gen(x), e))) }
fn show(sign: i64, word: &Word) -> String {
    let w: Vec<String> = word.iter().map(|&(x, e)| if e == 1 { x.to_string() } else { format!("{}^{}", x, e) }).collect();
    format!("{}{}", if sign > 0 { "+ " } else { "- " }, if w.is_empty() { "I".to_string() } else { w.join(" ") })
}
fn mat(m: Mat) -> String { format!("[[{}, {}], [{}, {}]]", m[0], m[1], m[2], m[3]) }

// Road 1: the Euclidean algorithm writes m in S and T, T = S^3 U and T^-1 = U^5 S
// spell it in S and U, then the reduction of the normal form theorem tidies it.
fn reduce_word(letters: &Word) -> (i64, Word) {
    let (mut sign, mut stack): (i64, Word) = (1, Vec::new());
    for &(x, e0) in letters {
        let mut e = e0;
        if let Some(&(y, f)) = stack.last() { if y == x { e += f; stack.pop(); } } // same factor: multiply
        e = e.rem_euclid(ord(x));
        let half = ord(x) / 2; // S^2 = U^3 = -I
        if e >= half { sign = -sign; e -= half; } // pull the glue out
        if e != 0 { stack.push((x, e)); }
    }
    (sign, stack)
}
fn t_power(k: i64, out: &mut Word) { for _ in 0..k.abs() { out.extend(if k > 0 { [('S', 3), ('U', 1)] } else { [('U', 5), ('S', 1)] }); } }
fn floor_div(a: i64, c: i64) -> i64 { let q = a / c; if a % c != 0 && ((a < 0) != (c < 0)) { q - 1 } else { q } }
fn euclid(m: Mat) -> (i64, Word) {
    let (mut a, mut b, mut c, mut d) = (m[0], m[1], m[2], m[3]);
    let mut letters: Word = Vec::new();
    while c != 0 {
        let q = floor_div(a, c);
        a -= q * c; b -= q * d; // m <- T^-q m
        t_power(q, &mut letters);
        (a, b, c, d) = (c, d, -a, -b); // m <- S^-1 m
        letters.push(('S', 1));
    }
    let _ = d;
    t_power(a * b, &mut letters); // now m = a T^k, a = +-1
    let (s, w) = reduce_word(&letters);
    (s * a, w)
}

// Road 2: list every alternating word up to length 10 and multiply it out.
fn normal_forms(n: usize) -> Vec<Word> {
    let (mut level, mut out): (Vec<Word>, Vec<Word>) = (vec![Vec::new()], vec![Vec::new()]);
    for _ in 0..n {
        let mut next = Vec::new();
        for w in &level { for &(x, es) in &[('S', &[1i64][..]), ('U', &[1i64, 2][..])] {
            if w.last().map_or(true, |l| l.0 != x) { for &e in es { let mut v = w.clone(); v.push((x, e)); next.push(v); } }
        } }
        out.extend(next.iter().cloned());
        level = next;
    }
    out
}

// Complex numbers for the action on the hyperbolic plane.
#[derive(Clone, Copy)]
struct Cx { re: f64, im: f64 }
fn cmul(p: Cx, q: Cx) -> Cx { Cx { re: p.re * q.re - p.im * q.im, im: p.re * q.im + p.im * q.re } }
fn cdiv(p: Cx, q: Cx) -> Cx { let n = q.re * q.re + q.im * q.im; Cx { re: (p.re * q.re + p.im * q.im) / n, im: (p.im * q.re - p.re * q.im) / n } }
fn act(m: Mat, z: Cx) -> Cx {
    let r = |v: i64| Cx { re: v as f64, im: 0.0 };
    let top = cmul(r(m[0]), z); let bot = cmul(r(m[2]), z);
    cdiv(Cx { re: top.re + m[1] as f64, im: top.im }, Cx { re: bot.re + m[3] as f64, im: bot.im })
}
fn pz(z: Cx) -> String { format!("{:.6}{:+.6}i", z.re, z.im) }
fn angle(u: Cx, w: Cx) -> f64 { ((u.re * w.re + u.im * w.im) / (u.re.hypot(u.im) * w.re.hypot(w.im))).acos() } // between two directions
fn corner(x: f64) -> f64 { // where Re z = x meets |z| = 1: the side going up against the arc going towards i
    let v = Cx { re: x, im: (1.0 - x * x).sqrt() }; let t = Cx { re: -v.im, im: v.re }; // t: the circle's tangent at v
    angle(Cx { re: 0.0, im: 1.0 }, if t.re * (0.0 - v.re) + t.im * (1.0 - v.im) > 0.0 { t } else { Cx { re: -t.re, im: -t.im } })
}
fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn chi(g: i64, h: i64, c: i64) -> (i64, i64) { // chi(G *_C H) = 1/g + 1/h - 1/c from the three orders, in lowest terms
    let (num, den) = (h * c + g * c - g * h, g * h * c); (num / gcd(num, den), den / gcd(num, den))
}

fn main() {
    let forms = normal_forms(10);
    let by_len: Vec<String> = (0..11).map(|l| forms.iter().filter(|w| w.len() == l).count().to_string()).collect();
    let mut mats: HashMap<Mat, (i64, Word)> = HashMap::new();
    for w in &forms { for &s in &[1i64, -1] { mats.insert(value(s, w), (s, w.clone())); } }
    println!("order of S, order of U         {} {}", order(S), order(U));
    assert!(order(S) == 4 && order(U) == 6, "orders 4 and 6");
    println!("S^2 = {}  U^3 = {}", mat(power(S, 2)), mat(power(U, 3)));
    println!("S^3 U = {}  (this is T)", mat(mul(power(S, 3), U)));
    println!("words of length 0..10          {}", by_len.join(" "));
    println!("signed words, distinct matrices {} {}", 2 * forms.len(), mats.len());
    let m: Mat = [2, 1, 1, 1];
    let hits: Vec<String> = mats.iter().filter(|(k, _)| **k == m).map(|(_, (s, w))| show(*s, w)).collect();
    let (es, ew) = euclid(m);
    println!("[[2, 1], [1, 1]] by Euclid     {}", show(es, &ew));
    println!("[[2, 1], [1, 1]] by listing    {}", hits.join(", "));
    let (ts, tw) = euclid(T);
    println!("T by Euclid                    {}", show(ts, &tw));

    // Ping-pong on the hyperbolic plane (PSL(2, Z) acts; -I moves nothing).
    let mut grid = Vec::new();
    for &x in &[0.1, 0.5, 1.0, 3.0] { for &y in &[0.1, 1.0, 5.0] { grid.push(Cx { re: x, im: y }); } }
    let u_ok = grid.iter().all(|&z| act(U, z).re < 0.0 && act(power(U, 2), z).re < 0.0);
    let s_ok = grid.iter().all(|&z| act(S, Cx { re: -z.re, im: z.im }).re > 0.0);
    println!("U, U^2 send right to left; S sends left to right: {} {} points each", if u_ok && s_ok { "yes" } else { "no" }, grid.len());
    let mut z = Cx { re: 1.0, im: 1.0 };
    let mut path = vec![pz(z)];
    for &(x, e) in ew.iter().rev() {
        z = act(power(gen(x), e), z);
        path.push(format!("{} -> {}", if e == 1 { x.to_string() } else { format!("{}^{}", x, e) }, pz(z)));
    }
    println!("bounce of 1+i: {}", path.join(" | "));
    let mz = act(m, Cx { re: 1.0, im: 1.0 });
    println!("[[2, 1], [1, 1]] sends 1+i to  {}", pz(mz));

    // The quotient's area pi/3, three ways.
    let n = 1000; let h = 1.0 / n as f64;
    let f = |x: f64| 1.0 / (1.0 - x * x).sqrt(); // area under the arc, per unit x
    let mut sum = 0.0;
    for i in 0..=n { let w = if i == 0 || i == n { 1.0 } else if i % 2 == 1 { 4.0 } else { 2.0 }; sum += w * f(-0.5 + i as f64 * h); }
    let simpson = h / 3.0 * sum;
    let angles = [corner(0.5), corner(-0.5), angle(Cx { re: 0.0, im: 1.0 }, Cx { re: 0.0, im: 1.0 })]; // at infinity both sides run up
    let defect = PI - angles.iter().sum::<f64>();
    let (sl, psl) = (chi(order(S), order(U), order(NEG)), chi(order(S) / 2, order(U) / 2, order(NEG) / 2));
    println!("corner angles of F {:.6} {:.6} {:.6}", angles[0], angles[1], angles[2]);
    println!("area: integral, angle defect, -2 pi chi {:.6} {:.6} {:.6}", simpson, defect, -2.0 * PI * (psl.0 as f64 / psl.1 as f64));
    println!("chi(SL(2, Z)) = 1/4 + 1/6 - 1/2 = {}/{}  chi(PSL(2, Z)) = {}/{}", sl.0, sl.1, psl.0, psl.1);
    let mut level2 = 0i64;
    for a in 0..2i64 { for b in 0..2i64 { for c in 0..2i64 { for d in 0..2i64 { if (a * d - b * c).rem_euclid(2) == 1 { level2 += 1; } } } } }
    let rank = (psl.1 - level2 * psl.0, psl.1); // 1 - level2 chi: a free group on r letters has chi = 1 - r
    println!("SL(2, Z/2) has {} elements; free rank of the index-6 subgroup = {}", level2, rank.0 / rank.1);

    // What breaks, and Try changing.
    println!("free product, no glue: S^2 U^3 = {}", mat(mul(power(S, 2), power(U, 3))));
    println!("letter inside C:       S U^3 S = {}", mat(mul(mul(S, power(U, 3)), S)));
    let free = chi(order(S), order(U), order(I)); // no glue: the trivial group, order 1
    println!("free-product chi 1/4 + 1/6 - 1 = {}/{}, area {:.6}", free.0, free.1, -4.0 * PI * (free.0 as f64 / free.1 as f64));
    let collapsed = order(power(U, 3)); // the pushout is <U>, order 6, with S = U^3
    println!("glue k -> S, k -> U^3 (not one-to-one): order of S becomes {}", collapsed);
    let tries = [("[[5, 3], [3, 2]]", mul(m, m)), ("T^3", power(T, 3)), ("[[1, 0], [1, 1]]", [1, 0, 1, 1]), ("[[1, -1], [-1, 2]]", [1, -1, -1, 2])];
    for &(name, t) in &tries {
        let (s, w) = euclid(t);
        println!("try {:<18} {}  check: {}", name, show(s, &w), mat(value(s, &w)));
    }

    assert!(power(S, 2) == NEG && NEG == power(U, 3), "the glue S^2 = U^3 = -I");
    assert!(mul(power(S, 3), U) == T && mul(T, mul(power(U, 5), S)) == I, "T = S^3 U and T^-1 = U^5 S");
    assert!(mats.len() == 2 * forms.len(), "normal form theorem: no two signed words give one matrix");
    assert!(hits == vec![show(es, &ew)], "listing and Euclid find the same word");
    assert!(value(es, &ew) == m && value(ts, &tw) == T && tries.iter().all(|&(_, t)| { let (s, w) = euclid(t); value(s, &w) == t }), "the words multiply back");
    assert!(u_ok && s_ok, "ping-pong regions");
    assert!((mz.re - z.re).abs() < 1e-12 && (mz.im - z.im).abs() < 1e-12, "bounce ends where the matrix sends 1+i");
    assert!((simpson - defect).abs() < 1e-9, "area: integral against the angle defect");
    assert!((simpson + 2.0 * PI * (psl.0 as f64 / psl.1 as f64)).abs() < 1e-9 && (simpson + 4.0 * PI * (sl.0 as f64 / sl.1 as f64)).abs() < 1e-9, "area: integral against chi");
    assert!(level2 == 6 && rank == (2 * psl.1, psl.1), "index 6, free rank 2");
    assert!(collapsed == 2, "a glue map that is not one-to-one makes S of order 2");
    println!("ALL CHECKS PASS");
}

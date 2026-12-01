// Injective envelopes -- the same check as the Python, in Rust.  No crates.
// A fraction x/N in Q/Z (fractions with whole numbers ignored) is stored as the
// integer x mod N.  Roads: a brute-force search for the essential part against
// the Prufer rule; socles counted member by member against invariant factors;
// Ext through an injective resolution against Ext through a projective one.
use std::collections::HashSet;

fn gcd(mut a: i64, mut b: i64) -> i64 {
    while b != 0 { (a, b) = (b, a.rem_euclid(b)) }
    a
}

fn fr(x: i64, n: i64) -> String {                // x/n in lowest terms, as text
    let x = x.rem_euclid(n);
    if x == 0 { return "0".to_string() }
    let g = gcd(x, n);
    format!("{}/{}", x / g, n / g)
}

fn show(items: Vec<String>) -> String { format!("[{}]", items.join(", ")) }
fn yn(claim: bool) -> &'static str { if claim { "yes" } else { "no" } }

fn two_three(mut k: i64) -> bool {               // true when k = 2^a 3^b
    for p in [2, 3] { while k % p == 0 { k /= p } }
    k == 1
}

const N: i64 = 1440;                             // 2^5 * 3^2 * 5
fn essential_part(m: &HashSet<i64>) -> Vec<i64> { // x whose every nonzero multiple
    let meets: Vec<bool> = (0..N).map(|y| (1..=N).any(|k| m.contains(&(k * y % N)) && k * y % N != 0)).collect();
    (0..N).filter(|&x| (1..N).filter(|k| k * x % N != 0).all(|k| meets[(k * x % N) as usize])).collect()
}

// a section s on the open set v ("X" or "a"), sent to its germ at each chosen point; 0 off v
fn embed(v: &str, s: i64, points: &str) -> Vec<i64> {
    let holds = if v == "X" { "ab" } else { "a" };
    points.chars().map(|p| if !holds.contains(p) { 0 } else if p == 'b' { 256 * s % 1024 } else { 512 * (s % 2) }).collect()
}

fn members(factors: &[i64]) -> Vec<Vec<i64>> {   // every tuple of Z/n1 x Z/n2 x ...
    let mut out: Vec<Vec<i64>> = vec![vec![]];
    for &n in factors {
        out = out.iter().flat_map(|t| (0..n).map(move |i| { let mut u = t.clone(); u.push(i); u })).collect();
    }
    out
}

fn mul(r: usize, s: usize) -> usize {            // a + b*x stored as a + 2b, x^2 = 0
    ((r & 1) & (s & 1)) | ((((r >> 1) & (s & 1)) ^ ((r & 1) & (s >> 1))) << 1)
}

fn bits(k: usize) -> usize { (usize::BITS - k.leading_zeros()) as usize - 1 }

fn main() {
    let order: Vec<i64> = (0..N).map(|x| N / gcd(x, N)).collect();
    let m4: HashSet<i64> = [0, 360, 720, 1080].into_iter().collect();
    let m6: HashSet<i64> = (0..N).step_by(240).collect();
    let (e4, e6) = (essential_part(&m4), essential_part(&m6));
    let two4: Vec<i64> = (0..N).filter(|&x| order[x as usize] & (order[x as usize] - 1) == 0).collect();
    let six: Vec<i64> = (0..N).filter(|&x| two_three(order[x as usize])).collect();
    let mut third: Vec<i64> = (0..3).map(|k| k * 480 % N).collect();
    third.sort();
    let mut m4s: Vec<i64> = m4.iter().copied().collect();
    m4s.sort();
    println!("level N = {}: Q/Z cut to fractions with denominator dividing {}", N, N);
    println!("M = Z/4 = {}", show(m4s.iter().map(|&x| fr(x, N)).collect()));
    println!("essential search: {} fractions keep every nonzero subgroup meeting Z/4", e4.len());
    println!("fractions of 2-power order: {}; the same set: {}; smallest step {}", two4.len(), yn(e4 == two4),
             fr(*e4.iter().filter(|&&x| x != 0).min().unwrap(), N));
    println!("<1/3> = {} meets Z/4 in {}", show(third.iter().map(|&x| fr(x, N)).collect()),
             show(third.iter().filter(|x| m4.contains(x)).map(|&x| fr(x, N)).collect()));
    println!("Z/6: essential search {}; order 2^a 3^b: {}; the same set: {}", e6.len(), six.len(), yn(e6 == six));
    let l: i64 = 1024;                           // Z(2^inf) cut at denominator 1024
    let hits = (1..l).filter(|&x| (0..l).any(|k| k * x % l == 512)).count() as i64;
    let solved = (0..64).map(|x| (1..13).filter(|&n| (0..512).any(|y| n * y % 512 == 8 * x)).count()).sum::<usize>();
    println!("Prufer cut at 1/{}: nonzero members {}, those whose subgroup holds 1/2: {}", l, l - 1, hits);
    println!("divisible: {} of {} equations n*y = c solved (c with denominator dividing 64, n = 1..12)", solved, 64 * 12);
    println!("inside Z/4 alone, 2y = 1/4 has solutions {}", show((0..4).filter(|y| 2 * y % 4 == 1).map(|y| fr(y, 4)).collect()));
    for t in [8, 16] {
        println!("in Q/Z, 2y = {} -> {}", fr(2 * N / t, N),
                 show((0..N).filter(|y| 2 * y % N == 2 * N / t).map(|y| fr(y, N)).collect()));
    }
    let five: Vec<i64> = (0..l).map(|x| 5 * x % l).collect();
    let five_set: HashSet<i64> = five.iter().copied().collect();
    println!("times 5 on Z(2^inf): one-to-one {}; fixes Z/4 {}; 1/8 -> {}", yn(five_set.len() as i64 == l),
             yn((0..l).step_by(256).all(|x| five[x as usize] == x)), fr(five[128], l));
    let mut rank22 = 0;
    for g in [vec![4], vec![6], vec![2, 4], vec![8], vec![12, 18]] {
        let name: Vec<String> = g.iter().map(|n| format!("Z/{}", n)).collect();
        let (mut parts, mut socs): (Vec<String>, Vec<usize>) = (Vec::new(), Vec::new());
        for p in [2i64, 3] {
            let soc = members(&g).iter().filter(|t| t.iter().zip(&g).all(|(x, n)| p * x % n == 0)).count();
            let r = g.iter().filter(|&&n| n % p == 0).count() as u32;   // road two: factors divisible by p
            assert!(soc as i64 == p.pow(r));
            socs.push(soc);
            if r > 0 {
                parts.push(format!("Z({}^inf){}", p, if r > 1 { format!("^{}", r) } else { String::new() }));
                if g == vec![2, 4] && p == 2 { rank22 = r }
            }
        }
        println!("{}: killed by 2: {}, by 3: {}; envelope {}", name.join(" x "), socs[0], socs[1], parts.join(" + "));
    }
    let soc1 = (0..l).filter(|x| 2 * x % l == 0).count();
    println!("one Prufer group has {} members with 2y = 0; Z/2 x Z/4 has {}: no room", soc1, 2i64.pow(rank22));
    let mut qs: HashSet<(i64, i64)> = HashSet::new();
    for a in -20..21i64 { for b in 1..21i64 { let g = gcd(a, b); qs.insert((a / g, b / g)); } }
    let homq = qs.iter().filter(|(a, _)| 4 * a == 0).count() as i64;
    let homqz = (0..N).filter(|x| 4 * x % N == 0).count() as i64;
    let coker = N / (0..N).map(|x| 4 * x % N).collect::<HashSet<i64>>().len() as i64;
    println!("Hom(Z/4, Q): {} map (searched {} fractions); Hom(Z/4, Q/Z): {} maps", homq, qs.len(), homqz);
    println!("Ext^1(Z/4, Z): injective road {}; projective road (cokernel of times 4) {}", homqz / homq, coker);
    let names = ["0", "1", "x", "1+x"];
    let subs: Vec<Vec<usize>> = (0..16usize).map(|m| (0..4).filter(|a| m >> a & 1 == 1).collect::<Vec<usize>>())
        .filter(|s| s.contains(&0) && s.iter().all(|&a| s.iter().all(|&b| s.contains(&(a ^ b))
            && (0..4).all(|r| s.contains(&mul(r, a)))))).collect();
    let shown: Vec<String> = subs.iter().map(|s| show(s.iter().map(|&a| names[a].to_string()).collect())).collect();
    println!("submodules of F2[x]/(x^2): {}; nonzero ones holding x: {} of {}", show(shown),
             subs.iter().filter(|s| s.len() > 1 && s.contains(&2)).count(), subs.len() - 1);
    let (mut total, mut extend) = (0, 0);
    for j in &subs {                             // Baer: every map J -> A extends?
        for imgs in members(&vec![4; j.len()]) {
            let f = |s: usize| imgs[j.iter().position(|&t| t == s).unwrap()] as usize;
            if j.iter().all(|&s| j.iter().all(|&t| f(s ^ t) == f(s) ^ f(t)) && (0..4).all(|r| f(mul(r, s)) == mul(r, f(s)))) {
                total += 1;
                if (0..4).any(|w| j.iter().all(|&s| f(s) == mul(s, w))) { extend += 1 }
            }
        }
    }
    println!("Baer: {} of {} maps from ideals extend, so F2[x]/(x^2) is injective over itself", extend, total);
    let homs: Vec<usize> = (0..4).filter(|&z| mul(2, z) == 0).collect();   // Hom(F2, A)
    let ker = homs.iter().filter(|&&z| mul(2, z) == 0).count();
    let img = homs.iter().map(|&z| mul(2, z)).collect::<HashSet<usize>>().len();
    let inj_road: Vec<usize> = (0..5).map(|n| bits(ker / if n > 0 { img } else { 1 })).collect();
    let dual: Vec<Vec<i64>> = members(&[2, 2, 2, 2]).into_iter().filter(|g| (0..4).all(|a| (0..4).all(|b| (0..4).all(|r|
        g[a ^ b] == g[a] ^ g[b] && g[mul(r, a)] == (r as i64 & 1) * g[a])))).collect();   // Hom(A, F2)
    let dker = dual.iter().filter(|g| (0..4).all(|a| g[mul(2, a)] == 0)).count();
    let dimg = dual.iter().map(|g| (0..4).map(|a| g[mul(2, a)]).collect::<Vec<i64>>()).collect::<HashSet<_>>().len();
    let proj_road: Vec<usize> = (0..5).map(|n| bits(dker / if n > 0 { dimg } else { 1 })).collect();
    println!("Ext^n(F2, F2), n = 0..4: injective road {:?}; projective road {:?}", inj_road, proj_road);
    let sec_x: Vec<(i64, i64)> = (0..4).map(|s| { let e = embed("X", s, "ba"); (e[0], e[1]) }).collect();   // Z/4 -> Z(2^inf)^2
    let sec_a: Vec<i64> = (0..2).map(|t| embed("a", t, "a")[0]).collect();
    println!("sheaf: F(X) = Z/4 -> {}; F(a) = Z/2 -> {}",
             show(sec_x.iter().map(|&(u, v)| format!("({}, {})", fr(u, l), fr(v, l))).collect()),
             show(sec_a.iter().map(|&u| fr(u, l)).collect()));
    println!("one-to-one on X {}, on a {}; restriction commutes {}",
             yn(sec_x.iter().collect::<HashSet<_>>().len() == 4), yn(sec_a.iter().collect::<HashSet<_>>().len() == 2),
             yn((0..4).all(|s| sec_x[s].1 == sec_a[s % 2])));
    println!("stalk at b alone: kernel on a has {} members; stalk at a alone: kernel on X has {} members",
             (0..2).filter(|&t| embed("a", t, "b") == vec![0]).count(), (0..4).filter(|&s| embed("X", s, "a") == vec![0]).count());
    println!("finite groups: retractions Z/4 -> Z/2 of 1 -> 2: {}", (0..2).filter(|r| 2 * r % 2 == 1).count());
    assert!(e4 == two4 && e4.len() == 32 && e6 == six && e6.len() == 288);   // search = Prufer rule
    assert!(hits == l - 1 && solved == 768 && five_set.len() as i64 == l);
    assert!(homqz / homq == coker && coker == 4);                           // Ext, two roads
    assert!(inj_road == proj_road && inj_road == vec![1; 5] && extend == total && total == 7);
    println!("ALL CHECKS PASS");
}

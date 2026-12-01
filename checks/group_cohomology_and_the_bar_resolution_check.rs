// Group cohomology and the bar resolution -- the check behind the card.  std only.
// H^n(G, M) = Ext^n over Z[G] from Z to M, by three roads that share no step: the 2-periodic
// resolution of a cyclic group (maps t - 1 and N), the bar resolution with every cochain
// matrix reduced to Smith form over the integers, and a brute-force count of cocycles and
// coboundaries with finite coefficients.  Then the fence and footprint friezes, and what breaks.
use std::collections::{BTreeSet, HashSet};

fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn fdiv(a: i64, b: i64) -> i64 { let q = a / b; if a % b != 0 && ((a < 0) != (b < 0)) { q - 1 } else { q } }

fn name(free: usize, tors: Vec<i64>) -> String { // an abelian group Z^free + Z/d1 + Z/d2 + ...
    let parts: Vec<String> = vec!["Z".to_string(); free].into_iter().chain(tors.iter().map(|d| format!("Z/{}", d))).collect();
    if parts.is_empty() { "0".to_string() } else { parts.join(" + ") }
}

fn zq(kill: i64, hit: i64) -> String { // ker(times kill) / im(times hit), inside M = Z
    if kill != 0 { "0".to_string() } else { name((hit == 0) as usize, if hit.abs() > 1 { vec![hit.abs()] } else { vec![] }) }
}

fn periodic(m: u32, e: i64, k: i64, n: usize) -> String { // Z/m, t acting by e on M = Z (k = 0) or Z/k
    let (a, b) = (e - 1, (0..m).map(|i| e.pow(i)).sum::<i64>()); // the maps t - 1 and N
    let (kill, hit) = if n % 2 == 0 { (a, if n > 0 { b } else { 0 }) } else { (b, a) };
    if k == 0 { return zq(kill, hit); }
    let ker = (0..k).filter(|v| (kill * v).rem_euclid(k) == 0).count();
    let im: HashSet<i64> = (0..k).map(|v| (hit * v).rem_euclid(k)).collect();
    let size = (ker / im.len()) as i64; name(0, if size > 1 { vec![size] } else { vec![] })
}

fn smith(mut a: Vec<Vec<i64>>) -> Vec<i64> { // diagonal of the Smith form, as invariant factors
    let mut out = vec![];
    while !a.is_empty() && !a[0].is_empty() && a.iter().any(|r| r.iter().any(|&x| x != 0)) {
        let (_, i, j) = a.iter().enumerate().flat_map(|(i, r)| r.iter().enumerate().filter(|p| *p.1 != 0)
            .map(move |(j, &x)| (x.abs(), i, j))).min().unwrap();
        a.swap(0, i);
        for r in a.iter_mut() { r.swap(0, j); }
        let p = a[0][0];
        for i in 1..a.len() { // clear column 0 with row moves
            let q = fdiv(a[i][0], p);
            let top = a[0].clone();
            for (x, y) in a[i].iter_mut().zip(top) { *x = x.checked_sub(q.checked_mul(y).unwrap()).unwrap(); }
        }
        for j in 1..a[0].len() { // clear row 0 with column moves
            let q = fdiv(a[0][j], p);
            for r in a.iter_mut() { r[j] = r[j].checked_sub(q.checked_mul(r[0]).unwrap()).unwrap(); }
        }
        if a[1..].iter().any(|r| r[0] != 0) || a[0][1..].iter().any(|&x| x != 0) { continue; }
        out.push(p.abs());
        a = a[1..].iter().map(|r| r[1..].to_vec()).collect();
    }
    for i in 0..out.len() { for j in i + 1..out.len() { let g = gcd(out[i], out[j]); (out[i], out[j]) = (g, out[i] * out[j] / g); } }
    out
}

fn tuples(q: usize, n: usize) -> Vec<Vec<usize>> {
    (0..q.pow(n as u32)).map(|x| (0..n).map(|i| x / q.pow(i as u32) % q).collect()).collect()
}
fn index(t: &[usize], q: usize) -> usize { t.iter().rev().fold(0, |acc, &g| acc * q + g) }

fn bar_delta(mul: &dyn Fn(usize, usize) -> usize, act: &dyn Fn(usize) -> i64, q: usize, n: usize) -> Vec<Vec<i64>> {
    tuples(q, n + 1).iter().map(|g| { // coboundary C^n -> C^(n+1); cochains are functions G^n -> M
        let mut r = vec![0i64; q.pow(n as u32)];
        r[index(&g[1..], q)] += act(g[0]); // g1 . f(g2, ..., g_{n+1})
        for i in 0..n { // (-1)^(i+1) f(..., g_i g_{i+1}, ...)
            let t: Vec<usize> = [&g[..i], &[mul(g[i], g[i + 1])], &g[i + 2..]].concat();
            r[index(&t, q)] += if i % 2 == 0 { -1 } else { 1 };
        }
        r[index(&g[..n], q)] += if n % 2 == 0 { -1 } else { 1 }; // (-1)^(n+1) f(g1, ..., gn)
        r
    }).collect()
}

fn bar(mul: &dyn Fn(usize, usize) -> usize, act: &dyn Fn(usize) -> i64, q: usize, top: usize) -> Vec<String> {
    let d: Vec<Vec<i64>> = (0..=top).map(|n| smith(bar_delta(mul, act, q, n))).collect();
    (0..=top).map(|n| {
        let before: Vec<i64> = if n > 0 { d[n - 1].clone() } else { vec![] };
        let tors: Vec<i64> = before.iter().cloned().filter(|&x| x > 1).collect();
        name(q.pow(n as u32) - d[n].len() - before.len(), tors)
    }).collect()
}

fn brute(m: usize, e: i64, k: i64, n: usize) -> usize { // |H^n(Z/m, Z/k)|, by listing every cochain
    let delta = |f: &[i64], p: usize| -> Vec<i64> {
        tuples(m, p + 1).iter().map(|g| {
            let mut v = e.pow(g[0] as u32) * f[index(&g[1..], m)];
            for i in 0..p {
                let t: Vec<usize> = [&g[..i], &[(g[i] + g[i + 1]) % m], &g[i + 2..]].concat();
                v += if i % 2 == 0 { -f[index(&t, m)] } else { f[index(&t, m)] };
            }
            v += if p % 2 == 0 { -f[index(&g[..p], m)] } else { f[index(&g[..p], m)] };
            v.rem_euclid(k)
        }).collect()
    };
    let all_f = |p: usize| -> Vec<Vec<i64>> {
        let len = m.pow(p as u32) as u32;
        (0..k.pow(len)).map(|x| (0..len).map(|i| x / k.pow(i) % k).collect()).collect()
    };
    let cocycles = all_f(n).iter().filter(|f| delta(f, n).iter().all(|&x| x == 0)).count();
    let bounds: HashSet<Vec<i64>> = all_f(n - 1).iter().map(|f| delta(f, n - 1)).collect();
    cocycles / bounds.len()
}

fn main() {
    let (c2, c3, c4) = (|a: usize, b: usize| (a + b) % 2, |a: usize, b: usize| (a + b) % 3, |a: usize, b: usize| (a + b) % 4);
    let (triv, flip) = (|_g: usize| 1i64, |g: usize| if g % 2 == 0 { 1i64 } else { -1 });
    println!("1. Periodic road: H^0 .. H^6 of Z/m acting on M (t = generator, N = 1 + t + ... + t^(m-1))");
    let cases = [(2u32, 1i64, 0i64, "Z/2 on Z, trivial"), (2, -1, 0, "Z/2 on Z, by -1"), (3, 1, 0, "Z/3 on Z, trivial"), (2, 1, 2, "Z/2 on F2, trivial")];
    let mut per: Vec<Vec<String>> = vec![];
    for &(m, e, k, label) in cases.iter() {
        let hs: Vec<String> = (0..7).map(|n| periodic(m, e, k, n)).collect();
        println!("{:<18} t - 1 = {:>2}, N = {}: {}", label, e - 1, (0..m).map(|i| e.pow(i)).sum::<i64>(), hs.join(", "));
        per.push(hs);
    }
    let even: Vec<(String, String)> = (2..7).map(|m| (periodic(m, 1, 0, 2), periodic(m, 1, 0, 4))).collect();
    println!("H^2 and H^4 of Z/m on Z, m = 2..6: [{}]", even.iter().map(|(a, b)| format!("('{}', '{}')", a, b)).collect::<Vec<_>>().join(", "));
    assert!(even.iter().zip(2..7).all(|((a, b), m)| *a == format!("Z/{}", m) && *b == format!("Z/{}", m)));
    println!("2. Bar road: Smith form of every coboundary matrix, cochains on G^n with values in Z");
    let bars = [bar(&c2, &triv, 2, 4), bar(&c2, &flip, 2, 4), bar(&c3, &triv, 3, 3)];
    for (i, hs) in bars.iter().enumerate() {
        println!("{:<18} {}", cases[i].3, hs.join(", "));
        assert!(hs[..] == per[i][..hs.len()], "{}", cases[i].3); // road 2 against road 1
    }
    let z4 = bar(&c4, &triv, 4, 2);
    let sz: Vec<(usize, usize)> = [1, 2].iter().map(|&n| { let d = bar_delta(&c4, &triv, 4, n); (d.len(), d[0].len()) }).collect();
    println!("Z/4 on Z, trivial  {}   matrix sizes: delta^1 {} x {}, delta^2 {} x {}", z4.join(", "), sz[0].0, sz[0].1, sz[1].0, sz[1].1);
    assert!(z4 == (0..3).map(|n| periodic(4, 1, 0, n)).collect::<Vec<_>>());
    println!("3. Brute force: every cochain with values in Z/k, |cocycles| / |coboundaries|");
    for &(m, e, k) in [(2usize, 1i64, 2i64), (2, -1, 4), (3, 1, 3), (2, 1, 3), (3, 1, 2), (2, 3, 8)].iter() {
        let b: Vec<usize> = [1, 2].iter().map(|&n| brute(m, e, k, n)).collect();
        let p: Vec<String> = [1, 2].iter().map(|&n| periodic(m as u32, e, k, n)).collect();
        println!("Z/{} on Z/{}, t acts by {:>2}: |H^1| = {}, |H^2| = {}; periodic road: {}, {}", m, k, e, b[0], b[1], p[0], p[1]);
        let named: Vec<String> = b.iter().map(|&x| name(0, if x > 1 { vec![x as i64] } else { vec![] })).collect();
        assert!(named == p); // road 3 against road 1
    }
    println!("F2[Z/2]: (t - 1)^2 = t^2 - 2t + 1 = {} - 2t, which is 0 mod 2", 1 + 1);
    println!("4. Degree 1 and 2 read in the friezes");
    let crossed: Vec<i64> = (-4..5).filter(|&a| {
        let f = [0, a];
        (0..2).all(|g| (0..2).all(|h| f[(g + h) % 2] == f[g] + if g == 0 { 1 } else { -1 } * f[h]))
    }).collect();
    let principal: BTreeSet<i64> = (-4..5).map(|c: i64| -c - c).filter(|p| (-4..5).contains(p)).collect();
    println!("fence: crossed homs f(s) = a, a in -4..4: {} ; principal f(s) = s.c - c = -2c: [{}]", crossed.len(), principal.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(", "));
    let comp = |f: (i64, i64), g: (i64, i64)| (f.0 * g.0, f.0 * g.1 + f.1); // affine maps x -> sign * x + shift
    let classes: BTreeSet<BTreeSet<i64>> = (-4..5).map(|a| {
        (-9..10).map(|k| comp(comp((1, k), (-1, a)), (1, -k)).1).filter(|x| (-4..5).contains(x)).collect()
    }).collect();
    println!("fence: reflections x -> a - x, a in -4..4, conjugated by translations: {} classes", classes.len());
    let parities: BTreeSet<i64> = crossed.iter().map(|a| a.rem_euclid(2)).collect();
    assert!(classes.len() == 2 && parities.len() == 2 && per[1][1] == "Z/2");
    let d1 = bar_delta(&c2, &triv, 2, 1); // rows (1,1), (s,1), (1,s), (s,s)
    let hits = tuples(11, 2).iter().filter(|c| {
        d1.iter().map(|r| r.iter().zip(c.iter()).map(|(x, &y)| x * (y as i64 - 5)).sum::<i64>()).collect::<Vec<_>>() == vec![0, 0, 0, 1]
    }).count();
    println!("footprints: f = 1 at (s, s), 0 elsewhere; coboundaries of c with -5 <= c <= 5 equal to f: {}", hits);
    let ds: Vec<String> = (0..4).map(|cs: i64| (d1[3][1] * cs).to_string()).collect();
    println!("footprints: delta c at (s, s) for c(1) = 0, c(s) = 0..3: [{}]", ds.join(", "));
    assert!(hits == 0 && per[0][2] == "Z/2");
    println!("5. What breaks");
    println!("ignore the -1 twist on the fence: H^1 = {} (truth {})", per[0][1], per[1][1]);
    let over_z = bar(&|_a: usize, _b: usize| 0, &triv, 1, 2); // the trivial group: Z[G] = Z, so Ext over Z itself
    println!("Ext over Z, not Z[G]: Ext^0..2_Z(Z, Z) = {} ; truth H^2 = {}", over_z.join(", "), per[0][2]);
    println!("Ext^1_Z(Z/2, Z) = Z/{} sits in degree 1; H^1(Z/2, Z) = {}", smith(vec![vec![2]])[0], per[0][1]);
    println!("stop after t - 1 (drop N): H^1 = {} (nothing kills, t - 1 = 0 hits), truth {}", zq(0, 0), per[0][1]);
    let v4 = bar(&|a: usize, b: usize| a ^ b, &triv, 4, 3);
    println!("Klein four group Z/2 x Z/2 on Z, bar road: {}", v4.join(", "));
    assert!(v4[2] == "Z/2 + Z/2" && v4[3] == "Z/2" && over_z == (0..3).map(|n| periodic(1, 1, 0, n)).collect::<Vec<_>>() && over_z[..] != per[0][..3]);
    println!("try: H^2(Z/12, Z) = {}; Z/5 bar road {}, delta^2 with {} rows; Z/4 on F2, brute |H^1|, |H^2| = {}, {}", periodic(12, 1, 0, 2),
        bar(&|a: usize, b: usize| (a + b) % 5, &triv, 5, 2).join(", "), bar_delta(&|a: usize, b: usize| (a + b) % 5, &triv, 5, 2).len(), brute(4, 1, 2, 1), brute(4, 1, 2, 2));
    println!("ALL CHECKS PASS");
}

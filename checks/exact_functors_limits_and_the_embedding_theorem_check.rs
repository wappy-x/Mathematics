// Exact functors, limits and the embedding theorem -- the same check as the Python, in Rust.
// No crates.  Part 1: the tower of exact rows 0 -> 3^n Z -> Z -> Z/3^n -> 0 and its
// inverse limit, where Z -> Z_3 misses the 3-adic number 1/2.  Part 2: the direct limit
// 0 -> Z -> 3^-n Z -> 3^-n Z / Z -> 0, which stays exact.  Part 3: a left adjoint keeps
// a cokernel (tensoring with Z/6), a right adjoint need not (Hom(Z/6, -)).
use std::collections::BTreeSet;
const LEVELS: u32 = 8;
const WINDOW: i64 = 4000;

fn p3(n: u32) -> i64 { 3i64.pow(n) }

fn md(a: i64, m: i64) -> i64 { ((a % m) + m) % m }      // remainder in 0..m-1, like Python's %

fn search_half(m: i64) -> Vec<i64> {                     // road 1: hunt the x with 2x = 1 mod m
    (0..m).filter(|x| (2 * x) % m == 1).collect()
}

fn from_digits(d: &[i64]) -> i64 {                       // road 2: add up base-3 digits
    d.iter().enumerate().map(|(i, x)| x * p3(i as u32)).sum()
}

fn first_fail(n_int: i64, xs: &[i64]) -> Option<u32> {  // first level where N differs from 1/2
    for (i, x) in xs.iter().enumerate() {
        let n = i as u32 + 1;
        if md(n_int, p3(n)) != *x { return Some(n); }
    }
    None
}

fn val3_plus_one(mut v: i64) -> u32 {                    // 1 + (number of 3s in 2N - 1)
    let mut k = 0;
    while v % 3 == 0 { v /= 3; k += 1; }
    k + 1
}

fn digits3(mut v: i64, k: u32) -> Vec<i64> {             // lowest k base-3 digits
    let mut out = Vec::new();
    for _ in 0..k { let d = md(v, 3); out.push(d); v = (v - d) / 3; }
    out
}

fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }

fn show(v: &[i64]) -> String {
    format!("[{}]", v.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(", "))
}

fn gcd(mut a: i64, mut b: i64) -> i64 { while b != 0 { let t = a % b; a = b; b = t; } a }

fn up(n: u32, k: i64, m: u32) -> i64 { k * p3(m - n) }   // carry k from stage n to stage m >= n

fn lowest(mut n: u32, mut k: i64) -> (u32, i64) {        // road 2: lowest terms, dividing out 3s
    while n > 0 && k % 3 == 0 { n -= 1; k /= 3; }
    (n, k)
}

fn main() {
    // Part 1: the inverse limit
    let mut xs = Vec::new();
    for n in 1..=LEVELS {
        let found = search_half(p3(n));
        assert!(found.len() == 1);
        xs.push(found[0]);
    }
    let by_digits: Vec<i64> = (1..=LEVELS).map(|n| {
        let mut d = vec![2i64]; d.extend(std::iter::repeat(1).take(n as usize - 1)); from_digits(&d)
    }).collect();
    let by_formula: Vec<i64> = (1..=LEVELS).map(|n| (p3(n) + 1) / 2).collect();
    let compatible = (1..LEVELS as usize).all(|n| md(xs[n], p3(n as u32)) == xs[n - 1]);
    println!("rows 0 -> 3^n Z -> Z -> Z/3^n -> 0 for n = 1..{}; limits 0, Z, Z_3", LEVELS);
    println!("residues of 1/2 mod 3^n, by search: {}", show(&xs));
    println!("by the digits 2, 1, 1, 1, ...: {}; by (3^n + 1)/2: {}", show(&by_digits), show(&by_formula));
    println!("each residue reduces to the one before: {}", yn(compatible));
    assert!(xs == by_digits && by_digits == by_formula && compatible);
    for v in [41i64, 3281, -1] {
        println!("base-3 digits of {}, lowest first: {}", v, show(&digits3(v, LEVELS)));
    }
    let mut match_all = Vec::new();
    let mut both_roads = true;
    for nn in -WINDOW..=WINDOW {
        match first_fail(nn, &xs) {
            None => match_all.push(nn),
            Some(f) => if f != val3_plus_one(2 * nn - 1) { both_roads = false; },
        }
    }
    println!("integers in [-{}, {}] matching all {} residues: {}", WINDOW, WINDOW, LEVELS, show(&match_all));
    println!("first failing level equals 1 + (3s in 2N - 1), for every other N: {}", yn(both_roads));
    for nn in [0i64, -1, 2, 5, 14, 41, 122, 3281, -3280] {
        let f = val3_plus_one(2 * nn - 1);
        println!("N = {}: 2N - 1 = {}, first fails mod 3^{} = {}: {} against {}",
                 nn, 2 * nn - 1, f, p3(f), md(nn, p3(f)), (p3(f) + 1) / 2);
    }
    assert!(match_all == vec![-3280, 3281] && both_roads && first_fail(41, &xs) == Some(5));
    let mut ext = by_formula.clone(); ext.push((p3(9) + 1) / 2);
    assert!(val3_plus_one(2 * 3281 - 1) == 9 && first_fail(3281, &ext) == Some(9));
    let gaps: Vec<i64> = (1..LEVELS as usize).map(|n| xs[n] - xs[n - 1]).collect();
    let powers: Vec<i64> = (1..LEVELS).map(p3).collect();
    println!("lim^1 witness, the gaps between lifts x(n+1) - x(n): {}", show(&gaps));
    println!("each gap is 3^n, so it lies in 3^n Z: {}", yn(gaps == powers));
    let in_all: Vec<i64> = (-WINDOW..=WINDOW).filter(|nn| (1..=LEVELS).all(|n| nn % p3(n) == 0)).collect();
    println!("integers in [-{}, {}] inside every 3^n Z, n <= {}: {}", WINDOW, WINDOW, LEVELS, show(&in_all));
    assert!(in_all == vec![0] && gaps == powers);

    // Part 2: the direct limit; at stage n the integer k stands for k/3^n, and one stage up sends k to 3k
    const TOP: u32 = 6;
    let window: Vec<(u32, i64)> = (0..=TOP).flat_map(|n| (0..=2 * p3(n)).map(move |k| (n, k))).collect();
    let glued: BTreeSet<i64> = window.iter().map(|&(n, k)| up(n, k, TOP)).collect();   // road 1: glue at the top
    let reduced: BTreeSet<(u32, i64)> = window.iter().map(|&(n, k)| lowest(n, k)).collect();
    let killed: Vec<i64> = glued.iter().filter(|v| *v % p3(TOP) == 0).map(|v| v / p3(TOP)).collect();
    let classes: BTreeSet<i64> = glued.iter().map(|v| v % p3(TOP)).collect();
    println!("direct limit, k/3^n in [0, 2] with n <= {}: {} after gluing, {} in lowest terms", TOP, glued.len(), reduced.len());
    println!("  sent to 0 in Z[1/3]/Z: {}, the image of Z; classes of Z[1/3]/Z reached: {} of {}",
             show(&killed), classes.len(), p3(TOP));
    assert!(glued.len() == reduced.len() && glued.len() as i64 == 2 * p3(TOP) + 1, "two roads against the count of j/3^TOP in [0, 2]");
    assert!(killed == vec![0, 1, 2], "the kernel against the integers 0, 1, 2 in the window");
    assert!(classes == (0..p3(TOP)).collect::<BTreeSet<i64>>(), "every class has a preimage");
    let fresh: Vec<i64> = (2..6u32).map(|n| (0..p3(n)).find(|k| (9 * k - p3(n)) % (9 * p3(n)) == 0).unwrap()).collect();
    let misfit: Vec<i64> = (2..5u32).map(|n| up(n, fresh[n as usize - 2], n + 1) - fresh[n as usize - 1]).collect();
    println!("class 1/9 + Z, lifted at stages 2..5 as k/3^n with k = {}; misfits 3 k(n) - k(n+1): {}", show(&fresh), show(&misfit));
    assert!(misfit == vec![0, 0, 0], "lifts chosen at each stage, against the stage map");

    // Part 3: adjoints and cokernels.  f = times 4 on Z, so coker f = Z/4; M = Z/6.
    let mut image_f_m: Vec<i64> = (0..6).map(|u| (4 * u) % 6).collect();
    image_f_m.sort(); image_f_m.dedup();
    let coker_size = 6 / image_f_m.len() as i64;
    let mut road_a = Vec::new();
    let mut road_b = Vec::new();
    for c in 1..=12i64 {
        road_a.push((0..c).filter(|t| (6 * t) % c == 0 && (4 * t) % c == 0).count() as i64);
        road_b.push((0..c).filter(|t| (6 * t) % c == 0 && image_f_m.iter().all(|u| (u * t) % c == 0)).count() as i64);
    }
    println!("image of f tensor Z/6 in Z/6: {}; coker(f tensor Z/6) has {} elements", show(&image_f_m), coker_size);
    println!("Z/4 tensor Z/6 = Z/gcd(4, 6) = Z/{}", gcd(4, 6));
    println!("maps Z -> Hom(Z/6, Z/c) killing 4, c = 1..12: {}", show(&road_a));
    println!("maps coker(f tensor Z/6) -> Z/c, c = 1..12:     {}", show(&road_b));
    assert!(road_a == road_b && coker_size == gcd(4, 6) && coker_size == 2);
    let hom_coker = (0..4i64).filter(|t| (6 * t) % 4 == 0).count();
    let hom_into_z = (-50..=50i64).filter(|t| 6 * t == 0).count();
    println!("right adjoint Hom(Z/6, -): Hom(Z/6, coker f) has {} elements; coker of times 4 on Hom(Z/6, Z) = 0 has {}",
             hom_coker, hom_into_z);
    assert!(hom_coker == 2 && hom_into_z == 1);
    println!("ALL CHECKS PASS");
}

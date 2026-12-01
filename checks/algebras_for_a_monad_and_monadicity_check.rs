// Algebras for a monad -- the same check as the Python, in Rust.  No crates.
// Part 1 finds the list-monad algebras on the bits {0, 1} by brute force over
// every table on lists up to length 3, and the monoids on {0, 1} from binary
// operations, and matches them.  Part 2 does the Maybe monad and its Kleisli
// arrows.  Part 3 does vector spaces over F2.  Part 4 counts spaces on small
// sets, where the discrete-space adjunction gives the identity monad.
type L = Vec<u8>;
const N: usize = 2; // Maybe: 0, 1 are just 0, just 1; 2 is nothing
const FUNS: [[u8; 2]; 4] = [[0, 0], [0, 1], [1, 0], [1, 1]]; // every function from bits to bits

fn name(c: u32) -> &'static str {
    match c { 6 => "parity (2-hour clock)", 9 => "parity, labels swapped", 8 => "all clear (AND)", _ => "any alarm (OR)" }
}
fn lists(n: usize) -> Vec<L> { // every bit list of length 0 to n, shortest first
    let (mut out, mut layer): (Vec<L>, Vec<L>) = (vec![vec![]], vec![vec![]]);
    for _ in 0..n {
        layer = layer.iter().flat_map(|l| (0..2u8).map(move |b| { let mut m = l.clone(); m.push(b); m })).collect();
        out.extend(layer.iter().cloned());
    }
    out
}
fn pos(l: &[u8]) -> usize { // where a list sits in the shortest-first order
    let mut v = 0;
    for &b in l { v = 2 * v + b as usize }
    (1 << l.len()) - 1 + v
}
fn nests(l3: &[L], k: usize, room: usize) -> Vec<Vec<L>> { // k chunks, joined length at most room
    if k == 0 { return vec![vec![]] }
    let mut out = Vec::new();
    for c in l3.iter().filter(|c| c.len() <= room) {
        for r in nests(l3, k - 1, room - c.len()) {
            let mut n = vec![c.clone()];
            n.extend(r);
            out.push(n);
        }
    }
    out
}
fn join(n: &[L]) -> L { // mu, flatten: join a list of lists end to end
    let mut out = Vec::new();
    for c in n { out.extend(c.iter().copied()) }
    out
}
fn ev(t: u32, l: &[u8]) -> u8 { ((t >> pos(l)) & 1) as u8 } // a table gives each short list one bit
fn unit_law(t: u32) -> bool { (0..2u8).all(|b| ev(t, &[b]) == b) }
fn flat_law(t: u32, ns: &[Vec<L>]) -> bool {
    ns.iter().all(|n| ev(t, &join(n)) == ev(t, &n.iter().map(|c| ev(t, c)).collect::<L>()))
}
fn op(c: u32, x: u8, y: u8) -> u8 { ((c >> (2 * x + y)) & 1) as u8 } // binary operation number c
fn fold(c: u32, e: u8, xs: &[u8]) -> u8 { // multiply a list out, from the identity
    let mut acc = e;
    for &x in xs { acc = op(c, acc, x) }
    acc
}
fn table(c: u32, e: u8, l3: &[L]) -> u32 { l3.iter().map(|l| (fold(c, e, l) as u32) << pos(l)).sum() }
fn yn(claim: bool) -> &'static str { if claim { "yes" } else { "no" } }
fn major(xs: &[u8]) -> u8 { if 2 * xs.iter().map(|&x| x as usize).sum::<usize>() > xs.len() { 1 } else { 0 } }
fn mu(m: usize) -> usize { if m < 3 { m } else { N } } // Maybe of Maybe: 0..2 = just m, 3 = nothing
fn f2_law(a: &[u8], n: usize, plus: fn(usize, usize) -> usize) -> bool { // n points; subsets as masks; flatten by plus
    (0..n).all(|x| a[1 << x] as usize == x) && (0..1usize << (1 << n)).all(|s| { // the unit law, then flattening
        let (mut mu_s, mut ta) = (0usize, 0usize);
        for sub in 0..1usize << n { if s >> sub & 1 == 1 { mu_s = plus(mu_s, sub); ta = plus(ta, 1 << a[sub]) } }
        a[mu_s] == a[ta] })
}
fn topologies(n: u32) -> Vec<Vec<u32>> { // families closed under union and meet
    let full = (1u32 << n) - 1;
    (0..1u64 << (1u32 << n)).map(|f| (0..1u32 << n).filter(|&s| f >> s & 1 == 1).collect::<Vec<u32>>())
        .filter(|f| f.contains(&0) && f.contains(&full)
            && f.iter().all(|a| f.iter().all(|b| f.contains(&(a | b)) && f.contains(&(a & b)))))
        .collect()
}
fn cont(f: &[u8; 2], s: &[u32], t: &[u32]) -> bool {
    t.iter().all(|v| s.contains(&(0..2u8).filter(|&x| v >> f[x as usize] & 1 == 1).map(|x| 1u32 << x).sum()))
}

fn main() {
    let l3 = lists(3);
    let ns: Vec<Vec<L>> = (0..4).flat_map(|k| nests(&l3, k, 3)).collect();
    let all: u32 = 1 << l3.len();
    let algebras: Vec<u32> = (0..all).filter(|&t| unit_law(t) && flat_law(t, &ns)).collect();
    let only_unit = (0..all).filter(|&t| unit_law(t)).count();
    let flat_only: Vec<u32> = (0..all).filter(|&t| flat_law(t, &ns) && !algebras.contains(&t)).collect();
    let assoc: Vec<u32> = (0..16).filter(|&c| (0..8u8).all(|i| { let (x, y, z) = (i >> 2, i >> 1 & 1, i & 1);
        op(c, op(c, x, y), z) == op(c, x, op(c, y, z)) })).collect();
    let mut monoids: Vec<(u32, u8)> = Vec::new();
    for &c in &assoc { for e in 0..2u8 { if (0..2u8).all(|x| op(c, e, x) == x && op(c, x, e) == x) { monoids.push((c, e)) } } }
    let mut back: Vec<(u32, u8)> = algebras.iter().map(|&t| ((0..4u32).map(|i|
        (ev(t, &[(i >> 1) as u8, (i & 1) as u8]) as u32) << i).sum(), ev(t, &[]))).collect();
    back.sort();
    println!("bit lists up to length 3: {}; tables on them: {}", l3.len(), all);
    println!("flatten law checked on {} lists of chunks", ns.len());
    println!("tables keeping the unit law: {}; the flatten law: {}; both: {}", only_unit, flat_only.len() + algebras.len(), algebras.len());
    println!("the {} tables keeping only the flatten law are constant: {}", flat_only.len(), yn(flat_only == vec![0, (1 << 15) - 1]));
    println!("binary operations: 16; associative: {}; with an identity, monoids: {}", assoc.len(), monoids.len());
    println!("labelled structures with a constant and an operation, no laws: {}", 16 * 2);
    for &(c, e) in &monoids {
        println!("monoid {}: 00->{} 01->{} 10->{} 11->{}, identity {}; its fold is an algebra: {}", name(c),
                 op(c, 0, 0), op(c, 0, 1), op(c, 1, 0), op(c, 1, 1), e, yn(algebras.contains(&table(c, e, &l3))));
    }
    println!("every algebra read back as (operation, identity) is a monoid: {}", yn(back == monoids));
    let mut maps: Vec<(usize, usize, [u8; 2])> = Vec::new();
    for (i, &s) in algebras.iter().enumerate() { for (j, &t) in algebras.iter().enumerate() { for h in FUNS {
        if l3.iter().all(|l| h[ev(s, l) as usize] == ev(t, &l.iter().map(|&x| h[x as usize]).collect::<L>())) { maps.push((i, j, h)) }
    } } }
    let hom_a: Vec<usize> = (0..16).map(|k| maps.iter().filter(|m| (m.0, m.1) == (k / 4, k % 4)).count()).collect();
    let mut order = monoids.clone();
    order.sort_by_key(|&(c, e)| table(c, e, &l3));
    let mut hom_m: Vec<usize> = Vec::new();
    for &(c, e) in &order { for &(d, f) in &order {
        hom_m.push(FUNS.iter().filter(|h| h[e as usize] == f && (0..4u8).all(|i| { let (x, y) = (i >> 1, i & 1);
            h[op(c, x, y) as usize] == op(d, h[x as usize], h[y as usize]) })).count());
    } }
    println!("algebra maps over the 16 pairs: {}; monoid maps: {}; pair by pair equal: {}",
             hom_a.iter().sum::<usize>(), hom_m.iter().sum::<usize>(), yn(hom_a == hom_m));
    let (msg, cut): (L, usize) = (vec![1, 0, 1, 1, 0, 0, 1], 2); // the 7-bit code of the letter Y
    let parts = vec![fold(6, 0, &msg[..cut]), fold(6, 0, &msg[cut..])];
    println!("parity of {:?}: whole {}; chunks {:?} {:?} give {:?}, then {}", msg, fold(6, 0, &msg),
             &msg[..cut], &msg[cut..], parts, fold(6, 0, &parts));
    let chunks: Vec<L> = vec![vec![1, 1, 0], vec![1, 1, 0], vec![0, 0, 0, 0, 0]];
    let votes: L = chunks.iter().map(|c| major(c)).collect();
    println!("majority: whole list {}; chunk votes {:?}, then {}", major(&join(&chunks)), votes, major(&votes));
    let maj: u32 = l3.iter().map(|l| (major(l) as u32) << pos(l)).sum();
    println!("majority table up to length 3 keeps the flatten law: {}", yn(flat_law(maj, &ns)));
    let maybe_alg: Vec<[u8; 3]> = (0..8u8).map(|i| [i >> 2, i >> 1 & 1, i & 1])
        .filter(|a| a[0] == 0 && a[1] == 1 && (0..4).all(|m| a[mu(m)] == a[if m < 3 { a[m] as usize } else { N }])).collect();
    println!("Maybe: maps from 0, 1, nothing to bits: 8; algebras: {}; chosen points {:?}",
             maybe_alg.len(), maybe_alg.iter().map(|a| a[N]).collect::<L>());
    let free_maps: Vec<[usize; 3]> = (0..27usize).map(|i| [i / 9, i / 3 % 3, i % 3])
        .filter(|h| (0..4).all(|m| h[mu(m)] == mu(if m < 3 { h[m] } else { 3 }))).collect();
    let kleisli: Vec<[usize; 2]> = (0..9usize).map(|i| [i / 3, i % 3]).collect();
    let mut restr: Vec<[usize; 2]> = free_maps.iter().map(|h| [h[0], h[1]]).collect();
    restr.sort();
    println!("Kleisli arrows from bits to Maybe bits: {}; maps of free algebras: {} of 27; each is its Kleisli arrow plus nothing to nothing: {}",
             kleisli.len(), free_maps.len(), yn(restr == kleisli));
    let (xor, or): (fn(usize, usize) -> usize, fn(usize, usize) -> usize) = (|p, q| p ^ q, |p, q| p | q); // F2: odd counts; OR: union
    let cands: Vec<[u8; 4]> = (0..16u8).map(|i| [i >> 3, i >> 2 & 1, i >> 1 & 1, i & 1]).collect();
    let f2: Vec<&[u8; 4]> = cands.iter().filter(|a| f2_law(&a[..], 2, xor)).collect();
    println!("F2 vector-space structures on bits: {}; zero is {:?}; with union flattening instead: {}; free one on 2 letters has {} members",
             f2.len(), f2.iter().map(|a| a[0]).collect::<L>(), cands.iter().filter(|a| f2_law(&a[..], 2, or)).count(), 1 << 2);
    let (mut adds, mut ors) = ([0u8; 16], [0u8; 16]); // F2^2 as the 4 points 0..3: add a subset out, or OR it out
    for s in 0..16usize { for x in 0..4u8 { if s >> x & 1 == 1 { adds[s] ^= x; ors[s] |= x } } }
    let k4: Vec<bool> = [adds, ors].iter().flat_map(|t| [xor, or].map(|p| f2_law(t, 4, p))).collect();
    println!("on the 4 points of F2^2: adding out keeps odd-count flattening: {}, union: {}; OR-ing out keeps odd-count: {}, union: {}",
             yn(k4[0]), yn(k4[1]), yn(k4[2]), yn(k4[3]));
    let (t2, t3) = (topologies(2), topologies(3));
    let mut pairs: Vec<(usize, usize, [u8; 2])> = Vec::new();
    for (i, s) in t2.iter().enumerate() { for (j, t) in t2.iter().enumerate() { for f in [[0u8, 1], [1, 0]] {
        if cont(&f, s, t) { pairs.push((i, j, f)) }
    } } }
    let homeo = pairs.iter().filter(|p| cont(&p.2, &t2[p.1], &t2[p.0])).count();
    let id_alg: Vec<[u8; 2]> = FUNS.iter().copied()
        .filter(|a| (0..2u8).all(|x| a[x as usize] == x && a[a[x as usize] as usize] == a[x as usize])).collect();
    println!("topologies on 2 points: {}; on 3 points: {}; identity-monad algebras on 2 points: {}", t2.len(), t3.len(), id_alg.len());
    println!("continuous bijections between them: {}; homeomorphisms: {}", pairs.len(), homeo);
    println!("functions from indiscrete to discrete bits: 4; continuous: {}",
             FUNS.iter().filter(|f| cont(f, &[0, 3], &[0, 1, 2, 3])).count());
    let bij: Vec<&(usize, usize, [u8; 2])> = maps.iter().filter(|m| m.2[0] != m.2[1]).collect();
    let inv_ok = bij.iter().all(|&&(i, j, h)| maps.contains(&(j, i, h)));
    println!("bijective algebra maps among the 4 algebras: {}; inverse also an algebra map: {}", bij.len(), yn(inv_ok));
    let mut st: Vec<u32> = monoids.iter().map(|&(c, e)| table(c, e, &l3)).collect();
    st.sort();
    assert!(algebras.len() == 4 && monoids.len() == 4); // brute force against monoid search
    assert!(st == algebras && back == monoids);
    assert!(hom_a == hom_m && assoc.len() == 8); // the maps match pair by pair
    assert!(fold(6, 0, &msg) == fold(6, 0, &parts) && major(&join(&chunks)) != major(&votes));
    assert!(maybe_alg.iter().map(|a| a[N]).collect::<L>() == vec![0, 1] && restr == kleisli);
    assert!(f2.len() == 2 && k4 == vec![true, false, false, true] && t2.len() == 4 && t3.len() == 29); // 29: the known count
    assert!(homeo < pairs.len() && id_alg == vec![[0, 1]] && inv_ok);
    println!("ALL CHECKS PASS");
}

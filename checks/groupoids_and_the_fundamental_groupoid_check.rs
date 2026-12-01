// Groupoids and the fundamental groupoid -- the same check as the Python, in Rust.
// No crates.  Part 1 builds a finite groupoid by brute force: the subspaces of
// F2^3 with their linear isomorphisms.  Part 2 runs van Kampen for groupoids on a
// 400 m circular track watched by two overlapping cameras.
type Map = Vec<(u32, u32)>;                     // an arrow: each point with its image
const L: i64 = 400;
const M: i64 = 40;                              // U covers (-40, 240), V covers (160, 440)

fn apply(m: [u32; 3], x: u32) -> u32 { (0..3).filter(|k| x >> k & 1 == 1).fold(0, |a, k| a ^ m[k]) }
fn comp(g: &Map, f: &Map) -> Map {              // f first, then g
    f.iter().map(|&(x, y)| (x, g.iter().find(|p| p.0 == y).unwrap().1)).collect()
}
fn inv(f: &Map) -> Map { let mut v: Map = f.iter().map(|&(x, y)| (y, x)).collect(); v.sort(); v }
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn fmt(v: &[usize]) -> String { format!("{:?}", v) }
fn zone(s: i64) -> char {
    let s = s.rem_euclid(L);
    if s < M || s > L - M { 'A' } else if L / 2 - M < s && s < L / 2 + M { 'B' } else if s < L / 2 { 'N' } else { 'S' }
}
fn pieces(keep: &dyn Fn(i64) -> bool) -> usize { (0..L).filter(|&s| keep(s) && !keep((s - 1).rem_euclid(L))).count() }
fn joined(keep: &dyn Fn(i64) -> bool, p: i64, q: i64) -> bool {   // some arc from p to q stays inside
    [(p, q), (q, p)].iter().any(|&(p, q)| (p..p + (q - p).rem_euclid(L) + 1).all(|s| keep(s)))
}
fn arrows(keep: &dyn Fn(i64) -> bool, base: &[i64]) -> usize {
    base.iter().map(|&p| base.iter().filter(|&&q| joined(keep, p, q)).count()).sum()
}
fn read(route: &[i64], bases: &str) -> (Vec<char>, i64) {   // a letter each time the robot reaches a new base piece
    let (mut word, mut last, mut arc, mut x) = (Vec::<char>::new(), 'A', ' ', route[0]);
    for &target in &route[1..] {
        while x != target {
            x += if target > x { 1 } else { -1 };
            let z = zone(x);
            if z == 'N' || z == 'S' { arc = z }
            else if z != last && bases.contains(z) {
                word.push(match (last, arc) { ('A', 'N') => 'u', ('B', 'N') => 'U', ('A', _) => 'v', _ => 'V' });
                last = z;
            }   // a return to the same overlap piece stays inside one arc: no letter
        }
    }
    (word, x)
}
fn swap(c: char) -> char { if c.is_lowercase() { c.to_ascii_uppercase() } else { c.to_ascii_lowercase() } }
fn cancel(word: &[char]) -> Vec<char> {         // cancel each letter next to its own inverse
    let mut red: Vec<char> = Vec::new();
    for &c in word { if red.last() == Some(&swap(c)) { red.pop(); } else { red.push(c) } }
    red
}
fn laps(red: &[char]) -> i64 { (red.len() / 2) as i64 * if red.first() == Some(&'u') { 1 } else { -1 } }
fn pt(r: f64, deg: f64) -> String {
    let a = deg.to_radians();
    format!("({:.1}, {:.1})", 210.0 + r * a.cos(), 170.0 - r * a.sin())
}

fn main() {
    // ---- part 1: a point of F2^3 is 3 bits, adding is XOR; a matrix is 3 columns ----
    let mut subs: Vec<Vec<u32>> = (0..256u32).map(|m| (0..8).filter(|x| m >> x & 1 == 1).collect::<Vec<u32>>())
        .filter(|s: &Vec<u32>| s.contains(&0) && s.iter().all(|x| s.iter().all(|y| s.contains(&(x ^ y))))).collect();
    subs.sort_by_key(|s| (s.len(), s.clone()));
    let n = subs.len();
    let mats: Vec<[u32; 3]> = (0..512u32).map(|i| [i & 7, i >> 3 & 7, i >> 6]).collect();
    let mut hom: Vec<Vec<Map>> = vec![Vec::new(); n * n];   // a matrix restricted to S, onto T
    for i in 0..n { for j in 0..n {
        let mut h: Vec<Map> = Vec::new();
        for &m in &mats {
            let f: Map = subs[i].iter().map(|&x| (x, apply(m, x))).collect();
            let mut img: Vec<u32> = f.iter().map(|p| p.1).collect(); img.sort();
            if img == subs[j] && !h.contains(&f) { h.push(f) }
        }
        h.sort(); hom[i * n + j] = h;
    } }
    let total: usize = hom.iter().map(|h| h.len()).sum();
    let undo = (0..n).all(|i| (0..n).all(|j| hom[i * n + j].iter().all(|f| hom[j * n + i].contains(&inv(f)))));
    let mut comps: Vec<Vec<usize>> = Vec::new();            // connected pieces, by following arrows
    let mut seen = vec![false; n];
    for i in 0..n { if !seen[i] {
        let piece: Vec<usize> = (0..n).filter(|&j| !hom[i * n + j].is_empty()).collect();
        for &j in &piece { seen[j] = true }
        comps.push(piece);
    } }
    let gl = |d: u32| (0..d).map(|k| 2usize.pow(d) - 2usize.pow(k)).product::<usize>();   // road two
    let sizes: Vec<usize> = comps.iter().map(|c| c.len()).collect();
    let vgroups: Vec<usize> = comps.iter().map(|c| hom[c[0] * n + c[0]].len()).collect();
    let formula: usize = comps.iter().map(|c| c.len() * c.len() * gl(subs[c[0]].len().trailing_zeros())).sum();
    println!("subspaces of F2^3: {}; arrows found by search: {}; every arrow undone: {}", n, total, yn(undo));
    println!("connected pieces: {}, sizes {}, vertex groups of order {}", comps.len(), fmt(&sizes), fmt(&vgroups));
    let per: Vec<usize> = sizes.iter().zip(&vgroups).map(|(k, g)| k * k * g).collect();
    println!("k^2 x |GL| per piece: {}, total {}", fmt(&per), formula);
    let planes = comps[2].clone();
    let p0 = planes[0];
    let t = |x: usize| hom[p0 * n + x][0].clone();          // one chosen arrow from the base plane
    let e = |f: &Map, x: usize, y: usize| comp(&inv(&t(y)), &comp(f, &t(x)));
    let mut laws = true;
    for &x in &planes { for &y in &planes { for &z in &planes {
        for f in &hom[x * n + y] { for g in &hom[y * n + z] {
            laws &= e(&comp(g, f), x, z) == comp(&e(g, y, z), &e(f, x, y));
        } }
    } } }
    let onto = planes.iter().all(|&x| planes.iter().all(|&y| {
        let mut v: Vec<Map> = hom[x * n + y].iter().map(|f| e(f, x, y)).collect(); v.sort(); v == hom[p0 * n + p0] }));
    let f01 = hom[p0 * n + planes[1]][0].clone();
    let cg = |g: &Map| comp(&f01, &comp(g, &inv(&f01)));   // conjugate a symmetry of P0 along f01
    let aut0 = &hom[p0 * n + p0];
    let mut cj: Vec<Map> = aut0.iter().map(|g| cg(g)).collect();
    cj.sort();
    let conj = cj == hom[planes[1] * n + planes[1]]
        && aut0.iter().all(|g| aut0.iter().all(|h| cg(&comp(g, h)) == comp(&cg(g), &cg(h))));
    let parrows: usize = planes.iter().map(|&x| planes.iter().map(|&y| hom[x * n + y].len()).sum::<usize>()).sum();
    println!("planes: {} objects, {} arrows; squash to Aut(P0) keeps chains: {}; one for one on every hom-set: {}",
             planes.len(), parrows, yn(laws), yn(onto));
    println!("conjugating by one arrow keeps chains and carries Aut(P0) onto Aut(P1): {}", yn(conj));

    // ---- part 2: the track, positions s in metres anticlockwise from a; b at 200 ----
    let in_u = |s: i64| zone(s) != 'S';
    let in_v = |s: i64| zone(s) != 'N';
    let cap = |s: i64| zone(s) == 'A' || zone(s) == 'B';
    println!("track {} m; U ({}, {}); V ({}, {}); a at 0 m, b at {} m", L, -M, L / 2 + M, L / 2 - M, L + M, L / 2);
    println!("pieces: U {}, V {}, overlap {}; arrows on {{a, b}}: U {}, V {}, overlap {}", pieces(&in_u), pieces(&in_v),
             pieces(&cap), arrows(&in_u, &[0, 200]), arrows(&in_v, &[0, 200]), arrows(&cap, &[0, 200]));
    let route: [i64; 5] = [0, 1000, 880, 1200, 400];
    let (word, x) = read(&route, "AB");           // base points a and b, one per overlap piece
    let red = cancel(&word);
    let laps_groupoid = laps(&red);
    let half: i64 = word.iter().map(|c| match c { 'u' | 'V' => 1, _ => -1 }).sum();
    let s = |w: &[char]| w.iter().collect::<String>();
    println!("route {:?}: letters {} ({}), reduced {}", route, s(&word), word.len(), s(&red));
    println!("laps: unwrapped {} m / {} = {}; reduced word (uV)^n gives {}; half-laps {} / 2 = {}",
             x, L, x / L, laps_groupoid, half, half / 2);
    let mut loops: Vec<String> = vec![String::new()];
    for k in 1..4 { loops.push("uV".repeat(k)); loops.push("vU".repeat(k)); }
    let (mut words, mut todo) = (Vec::<String>::new(), vec![String::new()]);
    while let Some(w) = todo.pop() {                   // every reduced word from a, up to 6 letters
        let at_a = w.len() % 2 == 0;
        if at_a { words.push(w.clone()) }
        if w.len() < 6 {
            for c in if at_a { ['u', 'v'] } else { ['U', 'V'] } {
                if w.chars().last() != Some(swap(c)) { todo.push(format!("{}{}", w, c)) }
            }
        }
    }
    words.sort(); loops.sort();
    println!("reduced words a to a, up to 6 letters: {}, all of form (uV)^n or (vU)^n: {}", words.len(), yn(words == loops));
    let word_a = cancel(&read(&route, "A").0);    // base point a only: the piece around b is no base
    println!("mistake 1, base point a only: arrows at a: U {}, V {}, so the group is trivial; the route read from a alone: {} letters, laps {}, true {}",
             arrows(&in_u, &[0]), arrows(&in_v, &[0]), word_a.len(), laps(&word_a), x / L);
    println!("mistake 2, letters never cancelled: {} / 2 = {} laps, true {}", word.len(), word.len() / 2, laps_groupoid);
    println!("mistake 3, plane piece counted as objects x group: {} x {} = {}, true {}", planes.len(), vgroups[2],
             planes.len() * vgroups[2], planes.len() * planes.len() * vgroups[2]);
    println!("figure, centre (210, 170), track r 120 a {} b {}; U r 138 {} to {}; V r 102 {} to {}; overlap r 120 {} to {} and {} to {}",
             pt(120.0, 0.0), pt(120.0, 180.0), pt(138.0, -36.0), pt(138.0, 216.0), pt(102.0, 144.0), pt(102.0, 396.0),
             pt(120.0, -36.0), pt(120.0, 36.0), pt(120.0, 144.0), pt(120.0, 216.0));
    assert!(total == formula && formula == 512 && undo);                 // search against k^2 |GL|
    assert!(sizes == vec![1, 7, 7, 1] && vgroups == vec![1, 1, 6, 168] && laws && onto && conj);
    assert!(pieces(&cap) == 2 && arrows(&cap, &[0, 200]) == 2 && arrows(&in_u, &[0, 200]) == 4);
    assert!(s(&red) == "uV");
    assert!(x / L == laps_groupoid && laps_groupoid == half / 2 && half / 2 == 1);   // three roads to the laps
    assert!(words == loops && word_a.is_empty() && laps(&word_a) != laps_groupoid);
    println!("ALL CHECKS PASS");
}

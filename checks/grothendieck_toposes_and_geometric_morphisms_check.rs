// Grothendieck toposes and geometric morphisms -- the same check as the Python, in Rust.
// No crates.  An open set is a bitmask of points.  A functor or presheaf on the opens is
// (sizes, maps): sizes[i] elements over opens[i], maps keyed by (from open, to open).
// Road 1: points of the topos by brute force over functors.  Road 2: the points of the
// space and their stalks.  Road 3: stalks as F (x) M, and the adjunction counted both ways.
use std::collections::{BTreeMap, BTreeSet, HashMap};
type Maps = BTreeMap<(usize, usize), Vec<usize>>;
type Fun = (Vec<usize>, Maps);
type Node = (usize, usize, usize);
const E: u8 = 0b00;
const H: u8 = 0b10; // {1}: point 1 is bit 1
const X: u8 = 0b11;

fn sub(v: u8, u: u8) -> bool { v & u == v }

fn sieves(opens: &[u8], u: u8) -> Vec<Vec<u8>> {      // opens inside u, closed under shrinking
    let ins: Vec<u8> = opens.iter().copied().filter(|&v| sub(v, u)).collect();
    (0..1u32 << ins.len()).map(|bits| (0..ins.len()).filter(|&k| bits >> k & 1 == 1).map(|k| ins[k]).collect::<Vec<u8>>())
        .filter(|s| s.iter().all(|&v| ins.iter().all(|&w| !sub(w, v) || s.contains(&w)))).collect()
}
fn covers(s: &[u8], v: u8) -> bool { s.iter().filter(|&&w| sub(w, v)).fold(0, |a, &w| a | w) == v }
fn closed(opens: &[u8], u: u8) -> usize {              // sieves with j(S) = S, j(S) = the opens S covers
    sieves(opens, u).iter().filter(|s| **s == opens.iter().copied().filter(|&v| sub(v, u) && covers(s, v)).collect::<Vec<u8>>()).count()
}
fn homs(a: usize, b: usize) -> Vec<Vec<usize>> {       // all functions from a set of size a to one of size b
    let mut out = vec![vec![]];
    for _ in 0..a { out = out.iter().flat_map(|g| (0..b).map(move |v| { let mut h = g.clone(); h.push(v); h })).collect() }
    out
}

fn functors(opens: &[u8], cap: usize) -> Vec<Fun> {    // every functor to sets of size <= cap
    let n = opens.len();
    let pairs: Vec<(usize, usize)> = (0..n).flat_map(|i| (0..n).map(move |j| (i, j)))
        .filter(|&(i, j)| opens[i] != opens[j] && sub(opens[i], opens[j])).collect();
    let mut out = Vec::new();
    for code in 0..(cap + 1).pow(n as u32) {
        let sizes: Vec<usize> = (0..n).rev().map(|k| code / (cap + 1).pow(k as u32) % (cap + 1)).collect();
        let choices: Vec<Vec<Vec<usize>>> = pairs.iter().map(|&(i, j)| homs(sizes[i], sizes[j])).collect();
        if choices.iter().any(|c| c.is_empty()) { continue }
        let mut idx = vec![0usize; pairs.len()];
        loop {
            let mut mp: Maps = pairs.iter().enumerate().map(|(p, &ij)| (ij, choices[p][idx[p]].clone())).collect();
            for i in 0..n { mp.insert((i, i), (0..sizes[i]).collect()); }
            if pairs.iter().all(|&(i, j)| pairs.iter().filter(|&&(j2, _)| j2 == j)
                .all(|&(_, k)| (0..sizes[i]).all(|m| mp[&(i, k)][m] == mp[&(j, k)][mp[&(i, j)][m]]))) { out.push((sizes.clone(), mp)) }
            let mut p = 0;
            while p < idx.len() { idx[p] += 1; if idx[p] < choices[p].len() { break } idx[p] = 0; p += 1 }
            if p == idx.len() { break }
        }
    }
    out
}
fn flat(opens: &[u8], m: &Fun) -> bool {               // elements exist, any two come from one lower down
    let (s, mp) = m;
    let els: Vec<(usize, usize)> = (0..opens.len()).flat_map(|i| (0..s[i]).map(move |x| (i, x))).collect();
    !els.is_empty() && els.iter().all(|&(i, a)| els.iter().all(|&(j, b)| els.iter().any(|&(k, r)|
        sub(opens[k], opens[i]) && sub(opens[k], opens[j]) && mp[&(k, i)][r] == a && mp[&(k, j)][r] == b)))
}
fn cover_ok(opens: &[u8], m: &Fun) -> bool {           // each covering sieve's images fill M(U)
    let (s, mp) = m;
    let ix = |v: u8| opens.iter().position(|&w| w == v).unwrap();
    opens.iter().enumerate().all(|(k, &u)| sieves(opens, u).iter().filter(|sv| covers(sv, u)).all(|sv|
        sv.iter().flat_map(|&v| (0..s[ix(v)]).map(move |x| mp[&(ix(v), k)][x])).collect::<BTreeSet<usize>>().len() == s[k]))
}
fn at_point(opens: &[u8], p: u8) -> Fun {              // M_p(V) = one element if p is in V, else none
    let s: Vec<usize> = opens.iter().map(|&v| (v >> p & 1) as usize).collect();
    let n = opens.len();
    let mp = (0..n).flat_map(|i| (0..n).map(move |j| (i, j))).filter(|&(i, j)| sub(opens[i], opens[j]))
        .map(|(i, j)| ((i, j), vec![0; s[i]])).collect();
    (s, mp)
}
fn find(up: &HashMap<Node, Node>, mut x: Node) -> Node {
    while let Some(&y) = up.get(&x) { if y == x { break } x = y }
    x
}

fn tensor(n: usize, f: &Fun, m: &Fun) -> usize {       // F (x) M: triples (V, section, element), glued along inclusions
    let ((fs, res), (ms, mp)) = (f, m);
    let mut up = HashMap::new();
    for (&(i, j), g) in mp.iter() { for a in 0..fs[j] { for x in 0..ms[i] {
        let (r1, r2) = (find(&up, (i, res[&(j, i)][a], x)), find(&up, (j, a, g[x])));
        if r1 != r2 { up.insert(r1, r2); }
    } } }
    (0..n).flat_map(|i| (0..fs[i]).flat_map(move |a| (0..ms[i]).map(move |x| (i, a, x))))
        .map(|t| find(&up, t)).collect::<BTreeSet<Node>>().len()
}
fn times(f: &Fun, g: &Fun) -> Fun {                    // product, open by open
    let ((fs, fr), (gs, gr)) = (f, g);
    (fs.iter().zip(gs).map(|(a, b)| a * b).collect(), fr.iter().map(|(&(a, b), v)| ((a, b), (0..fs[a] * gs[a])
        .map(|x| v[x / gs[a]] * gs[b] + gr[&(a, b)][x % gs[a]]).collect())).collect())
}
fn sheaf(now: usize, later: usize, f: &[usize]) -> Fun { // 1 over {}, `later` over {1}, `now` over {0,1}
    (vec![1, later, now], [((0, 0), vec![0]), ((1, 1), (0..later).collect()), ((2, 2), (0..now).collect()),
        ((1, 0), vec![0; later]), ((2, 0), vec![0; now]), ((2, 1), f.to_vec())].into_iter().collect())
}
fn sheaf_maps(f: &Fun, g: &Fun) -> usize {             // (g now, h later) commuting with restriction
    let ((fs, fr), (gs, gr)) = (f, g);
    homs(fs[2], gs[2]).iter().map(|gn| homs(fs[1], gs[1]).iter()
        .filter(|h| (0..fs[2]).all(|a| gr[&(2, 1)][gn[a]] == h[fr[&(2, 1)][a]])).count()).sum()
}
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn tup(v: &[usize]) -> String { format!("({})", v.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(", ")) }

fn main() {
    let opens = [E, H, X];
    let inside: Vec<usize> = opens.iter().map(|&u| opens.iter().filter(|&&v| sub(v, u)).count()).collect();
    let cl: Vec<usize> = opens.iter().map(|&u| closed(&opens, u)).collect();
    let all: Vec<usize> = opens.iter().map(|&u| sieves(&opens, u).len()).collect();
    println!("Sierpinski space: points 0 (still running), 1 (halted); opens {{}}, {{1}}, {{0,1}}");
    println!("truth values over {{}}, {{1}}, {{0,1}}: opens inside {:?}; closed sieves {:?}; all sieves {:?}", inside, cl, all);
    let f = [0usize, 0, 1];
    let jobs = sheaf(3, 2, &f);                                // compile, test, deploy now; pass, fail later
    println!("jobs sheaf: 3 jobs over {{0,1}}, 2 exit codes over {{1}}, restriction (0, 0, 1)");
    let subs: Vec<(usize, usize)> = (0..8).flat_map(|a| (0..4).map(move |b| (a, b)))
        .filter(|&(a, b)| (0..3).all(|x| a >> x & 1 == 0 || b >> f[x] & 1 == 1)).collect();
    let maps: BTreeSet<(Vec<u8>, Vec<u8>)> = homs(3, 3).iter().flat_map(|g| homs(2, 2).into_iter().map(move |h|
        (g.iter().map(|&k| [E, H, X][k]).collect::<Vec<u8>>(), h.iter().map(|&k| [E, H][k]).collect::<Vec<u8>>())))
        .filter(|(g, h)| (0..3).all(|x| g[x] & H == h[f[x]])).collect();
    let chis: BTreeSet<(Vec<u8>, Vec<u8>)> = subs.iter().map(|&(a, b)| (
        (0..3).map(|x| if a >> x & 1 == 1 { X } else if b >> f[x] & 1 == 1 { H } else { E }).collect(),
        (0..2).map(|y| if b >> y & 1 == 1 { H } else { E }).collect())).collect();
    println!("subsheaves: {}; natural maps into Omega: {}; one map per subsheaf: {}", subs.len(), maps.len(), yn(chis == maps));
    let nbhd: Vec<usize> = (0..2u8).map(|p| {
        let u = opens.iter().copied().filter(|&v| v >> p & 1 == 1).min_by_key(|v| v.count_ones()).unwrap();
        jobs.0[opens.iter().position(|&w| w == u).unwrap()]
    }).collect();
    println!("stalks from the smallest open around each point: at 0 {}, at 1 {}", nbhd[0], nbhd[1]);
    let spaces: [(&str, Vec<u8>); 3] = [("Sierpinski", vec![E, H, X]), ("discrete {a,b}", vec![0, 1, 2, 3]), ("indiscrete {a,b}", vec![0, 3])];
    let (mut rows, mut cut) = (Vec::new(), Vec::new());
    for (name, o) in spaces.iter() {
        let cands = functors(o, 2);
        let fl: Vec<&Fun> = cands.iter().filter(|m| flat(o, m)).collect();
        let ok: BTreeSet<Fun> = fl.iter().filter(|m| cover_ok(o, m)).map(|m| (*m).clone()).collect();
        if *name == "discrete {a,b}" { cut = fl.iter().filter(|m| !cover_ok(o, m)).map(|m| (*m).clone()).collect(); }
        let npts = o.iter().fold(0u8, |a, &v| a | v).count_ones() as u8;  // the points: the bits of the top open set
        let space: BTreeSet<Fun> = (0..npts).map(|p| at_point(o, p)).collect();
        let row = (fl.len(), ok.len(), npts as usize, space.len(), ok == space);
        println!("{}: functors {}; flat {}; flat and respecting covers {}; space points {}, giving {} distinct functors; same functors: {}",
                 name, cands.len(), row.0, row.1, row.2, row.3, yn(row.4));
        rows.push(row);
    }
    let cs: Vec<String> = cut.iter().map(|m: &Fun| tup(&m.0)).collect();
    println!("discrete {{a,b}}, flat but breaking covers: sizes [{}], the functors F -> F({{a,b}}) and F -> F({{}})", cs.join(", "));
    let pts_m: Vec<Fun> = (0..2u8).map(|p| at_point(&opens, p)).collect();
    let tens: Vec<usize> = pts_m.iter().map(|m| tensor(3, &jobs, m)).collect();
    println!("stalks as F (x) M_p, the Kan-extension formula: at 0 {}, at 1 {}", tens[0], tens[1]);
    let sq: Vec<usize> = pts_m.iter().map(|m| tensor(3, &times(&jobs, &jobs), m)).collect();
    println!("products kept: F x F has {} at 0 = 3 x 3 and {} at 1 = 2 x 2", sq[0], sq[1]);
    let skys = [sheaf(2, 1, &[0, 0]), sheaf(2, 2, &[0, 1])];   // p_* of a 2-element set, at 0 and at 1
    let adj: Vec<(usize, usize)> = (0..2).map(|p| (homs(tens[p], 2).len(), sheaf_maps(&jobs, &skys[p]))).collect();
    for p in 0..2 { println!("adjunction at {}: stalk to a 2-set {}, sheaf maps into the skyscraper {}", p, adj[p].0, adj[p].1) }
    println!("mistake 1, presheaves with no cover rule: {} points, not 2", rows[0].0);
    println!("mistake 2, indiscrete space: topos points {}, space points 2", rows[2].1);
    let mut two: Maps = BTreeMap::new();                       // 1 + 1 on discrete {a,b}: 2 at a, 2 at b
    for (i, n) in [(0usize, 1usize), (1, 2), (2, 2), (3, 4)] { two.insert((i, i), (0..n).collect()); two.insert((i, 0), vec![0; n]); }
    two.insert((3, 1), (0..4).map(|x| x / 2).collect()); two.insert((3, 2), (0..4).map(|x| x % 2).collect());
    let glob = (0..2).flat_map(|s| (0..2).map(move |t| (s, t))).filter(|&(s, t)| two[&(1, 0)][s] == two[&(2, 0)][t]).count();
    let gs = tensor(4, &(vec![1, 2, 2, 4], two), &cut[0]);
    println!("mistake 3, F -> F({{a,b}}) as a point: 1 + 1 has {} matching pairs, so it goes to {}, not 1 + 1 = 2", glob, gs);
    let both: Maps = [((0, 0), vec![]), ((1, 1), vec![0]), ((2, 2), vec![0, 1]), ((0, 1), vec![]), ((0, 2), vec![]), ((1, 2), vec![1])]
        .into_iter().collect();
    let lump = tensor(3, &sheaf(1, 1, &[0]), &(vec![0, 1, 2], both));
    println!("mistake 4, sum of the two stalks: the one-point sheaf goes to {}, not 1", lump);
    assert!(inside == vec![1, 2, 3] && cl == inside && subs.len() == 15 && maps.len() == 15 && chis == maps);
    assert!(rows[0].1 == 2 && rows[0].4 && rows[1].1 == 2 && rows[1].4);
    assert!(rows[2].1 == 1 && rows[2].3 == 1 && rows[0].0 == 3);
    assert!(tens == vec![3, 2] && nbhd == tens && sq == vec![9, 4] && adj.iter().all(|&(a, b)| a == b));
    assert!(cs == vec!["(0, 0, 0, 1)", "(1, 1, 1, 1)"] && gs == 4 && lump == 2);
    println!("ALL CHECKS PASS");
}

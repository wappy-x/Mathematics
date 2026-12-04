// Quivers and path algebras -- the same check as the Python, in Rust.  No crates.  Field: the rationals Q, worked
// exactly by integer row reduction (i128, checked, each row divided by its gcd).  Paths are written right to left: "ba" is a, then b.
type M = Vec<Vec<i64>>;
type P = (usize, Vec<usize>);                       // a path: start vertex, arrows in order walked
type Q = Vec<(usize, usize)>;

fn gcd(a: i128, b: i128) -> i128 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn rank(rows: &M) -> usize {                        // exact rank over Q
    let mut m: Vec<Vec<i128>> = rows.iter().map(|r| r.iter().map(|&x| x as i128).collect()).collect();
    let (mut rk, nc) = (0, if m.is_empty() { 0 } else { m[0].len() });
    for c in 0..nc {
        if let Some(piv) = (rk..m.len()).find(|&i| m[i][c] != 0) {
            m.swap(rk, piv); for i in 0..m.len() {
                if i != rk && m[i][c] != 0 {
                    let (f, g) = (m[i][c], m[rk][c]); let row: Vec<i128> = (0..nc).map(|j| g.checked_mul(m[i][j]).unwrap() - f.checked_mul(m[rk][j]).unwrap()).collect();
                    let h = row.iter().fold(0, |h, &x| gcd(h, x)).max(1); m[i] = row.iter().map(|&x| x / h).collect();
                }
            }
            rk += 1;
        }
    }
    rk
}
fn mul(a: &M, b: &M) -> M { (0..a.len()).map(|i| (0..b[0].len()).map(|j| (0..b.len()).map(|k| a[i][k] * b[k][j]).sum()).collect()).collect() }
fn eye(n: usize) -> M { (0..n).map(|i| (0..n).map(|j| (i == j) as i64).collect()).collect() }
fn end(p: &P, q: &Q) -> usize { match p.1.last() { Some(&k) => q[k].1, None => p.0 } }
fn paths(n: usize, q: &Q, top: usize) -> Vec<P> {   // road one: grow paths an arrow at a time
    let (mut level, mut out): (Vec<P>, Vec<P>) = ((0..n).map(|i| (i, vec![])).collect(), vec![]);
    for _ in 0..=top {
        out.extend(level.clone());
        level = level.iter().flat_map(|p| (0..q.len()).filter(move |&k| q[k].0 == end(p, q))
            .map(move |k| (p.0, [p.1.clone(), vec![k]].concat()))).collect();
    }
    out
}
fn times(qq: &P, p: &P, q: &Q) -> Option<P> { if end(p, q) == qq.0 { Some((p.0, [p.1.clone(), qq.1.clone()].concat())) } else { None } }   // qq * p = first p, then qq; None is zero
fn walks(n: usize, q: &Q, top: usize) -> (i64, M, M) {   // road two: entries of I + A + ... + A^top
    let a: M = (0..n).map(|i| (0..n).map(|j| q.iter().filter(|&&e| e == (i, j)).count() as i64).collect()).collect();
    let (mut p, mut total) = (eye(n), 0);
    for _ in 0..=top { total += p.iter().flatten().sum::<i64>(); p = mul(&p, &a); }
    (total, p, a)
}
struct Rep { d: Vec<usize>, maps: Vec<M>, act: Vec<M> }   // act[i] is basis path i acting on V
fn rep(q: &Q, b: &[P], d: Vec<usize>, maps: Vec<M>) -> Rep {
    let off: Vec<usize> = (0..d.len()).map(|i| d[..i].iter().sum()).collect();
    let nn: usize = d.iter().sum();
    let inside = |v: usize, i: usize| off[v] <= i && i < off[v] + d[v];
    let act = b.iter().map(|p| {
        let mut x: M = (0..nn).map(|i| (0..nn).map(|j| (i == j && inside(p.0, i)) as i64).collect()).collect();
        for &k in &p.1 {
            let (s, t) = q[k];
            let y: M = (0..nn).map(|r| (0..nn).map(|c| if inside(t, r) && inside(s, c) { maps[k][r - off[t]][c - off[s]] } else { 0 }).collect()).collect();
            x = mul(&y, &x);
        }
        x
    }).collect();
    Rep { d, maps, act }
}
fn hom_module(m: &Rep, n: &Rep) -> usize {          // road one to Hom: F with F p = p F for every path p
    let (dm, dn): (usize, usize) = (m.d.iter().sum(), n.d.iter().sum());
    let mut eqs: M = vec![];
    for p in 0..m.act.len() { for r in 0..dn { for c in 0..dm {
        eqs.push((0..dn * dm).map(|v| { let (rr, kk) = (v / dm, v % dm);
            m.act[p][kk][c] * (rr == r) as i64 - n.act[p][r][rr] * (kk == c) as i64 }).collect());
    }}}
    dn * dm - rank(&eqs)
}
fn delta(m: &Rep, n: &Rep, q: &Q) -> (usize, usize) {   // road two: (phi_i) -> phi_t M_a - N_a phi_s
    let (d, e) = (&m.d, &n.d);
    let keys: Vec<(usize, usize, usize)> = (0..d.len()).flat_map(|v| (0..e[v]).flat_map(move |rr| (0..d[v]).map(move |kk| (v, rr, kk)))).collect();
    let mut rows: M = vec![];
    for (k, &(s, t)) in q.iter().enumerate() { for r in 0..e[t] { for c in 0..d[s] {
        rows.push(keys.iter().map(|&(v, rr, kk)| (if v == t && rr == r { m.maps[k][kk][c] } else { 0 })
            - (if v == s && kk == c { n.maps[k][r][rr] } else { 0 })).collect());
    }}}
    let rk = if rows.is_empty() || keys.is_empty() { 0 } else { rank(&rows) };
    (keys.len() - rk, rows.len() - rk)               // dim Hom, dim Ext^1
}
fn ext_der(m: &Rep, n: &Rep, b: &[P], q: &Q) -> usize {   // road three to Ext^1: derivations D(xw) = x D(w) + D(x) w,
    let (dn, dm, nb, mut eqs) = (n.d.iter().sum::<usize>(), m.d.iter().sum::<usize>(), b.len(), M::new());   // less inner x F - F x
    for i in 0..nb { for j in 0..nb { let xw = times(&b[i], &b[j], q).map(|y| b.iter().position(|z| *z == y).unwrap());
        for r in 0..dn { for c in 0..dm { eqs.push((0..nb * dn * dm).map(|u| { let (p, rr, kk) = (u / (dn * dm), u % (dn * dm) / dm, u % dm);
            (xw == Some(p) && rr == r && kk == c) as i64 - (p == j && kk == c) as i64 * n.act[i][r][rr] - (p == i && rr == r) as i64 * m.act[j][kk][c] }).collect()); }}}}
    nb * dn * dm + hom_module(m, n) - rank(&eqs) - dn * dm   // dim Der minus dim Inn, Inn = Hom_k / Hom
}
fn euler(d: &[i64], e: &[i64], q: &Q) -> i64 { d.iter().zip(e).map(|(x, y)| x * y).sum::<i64>() - q.iter().map(|&(s, t)| d[s] * e[t]).sum::<i64>() }
fn nm(p: &Option<P>) -> String { match p { None => "0".into(), Some((s, w)) if w.is_empty() => format!("e{}", s + 1),
              Some((_, w)) => w.iter().rev().map(|&k| if k == 0 { 'a' } else { 'b' }).collect() } }

fn main() {
    let (q3, k2, l1, a2): (Q, Q, Q, Q) = (vec![(0, 1), (1, 2)], vec![(0, 1), (0, 1)], vec![(0, 0)], vec![(0, 1)]);
    let b3 = paths(3, &q3, 5);
    let (a, b, e1): (P, P, P) = ((0, vec![0]), (1, vec![1]), (0, vec![]));
    let (total, cube, am) = walks(3, &q3, 2);
    let c: M = (0..3).map(|i| (0..3).map(|j| b3.iter().filter(|p| p.0 == i && end(p, &q3) == j).count() as i64).collect()).collect();
    let ia: M = (0..3).map(|i| (0..3).map(|j| (i == j) as i64 - am[i][j]).collect()).collect();
    let unit = |p: &P| -> M { (0..3).map(|r| (0..3).map(|cc| ((r, cc) == (end(p, &q3), p.0)) as i64).collect()).collect() };
    let pos = |b: &[P], x: &P| b.iter().position(|y| y == x).unwrap();
    let prods: Vec<(usize, usize, Option<P>)> = (0..6).flat_map(|i| (0..6).map(move |j| (i, j))).map(|(i, j)| (i, j, times(&b3[i], &b3[j], &q3))).collect();
    let hits = prods.iter().filter(|(i, j, r)| mul(&unit(&b3[*i]), &unit(&b3[*j])) == r.as_ref().map(|x| unit(x)).unwrap_or(vec![vec![0; 3]; 3])).count();
    let mut spots: Vec<(usize, usize)> = b3.iter().map(|p| (end(p, &q3) + 1, p.0 + 1)).collect(); spots.sort();
    let bylen: Vec<usize> = (0..3).map(|l| b3.iter().filter(|p| p.1.len() == l).count()).collect();
    println!("paths of 1->2->3 by length {:?}, total {}; by adjacency powers {}", bylen, b3.len(), walks(3, &q3, 5).0);
    println!("b*a = {}, a*b = {}, a*e1 = {}, e1*a = {}", nm(&times(&b, &a, &q3)), nm(&times(&a, &b, &q3)), nm(&times(&a, &e1, &q3)), nm(&times(&e1, &a, &q3)));
    println!("path i->j as matrix unit E_ji: products agree {} of {}; (row, column) spots {:?}", hits, prods.len(), spots);
    println!("Kronecker 1=>2: {} paths, {} by adjacency powers", paths(2, &k2, 5).len(), walks(2, &k2, 5).0);
    println!("one loop: paths up to length 5: {}, up to 10: {}; A^10 = {:?}", paths(1, &l1, 5).len(), walks(1, &l1, 10).0, walks(1, &l1, 9).1);
    println!("1->2->3: A^3 = {:?}; path counts C = {:?}; C(I - A) = {:?}", cube, c, mul(&c, &ia));
    let ivs = [(0, 0), (1, 1), (2, 2), (0, 1), (1, 2), (0, 2)];
    let six: Vec<Rep> = ivs.iter().map(|&(i, j)| { let d: Vec<usize> = (0..3).map(|v| (i <= v && v <= j) as usize).collect();
        let maps = q3.iter().map(|&(s, t)| vec![vec![1; d[s]]; d[t]]).collect(); rep(&q3, &b3, d, maps) }).collect();
    let lab: Vec<String> = six.iter().map(|x| x.d.iter().map(|v| v.to_string()).collect()).collect();
    let axioms = six.iter().map(|x| { let nn: usize = x.d.iter().sum();
        prods.iter().filter(|(i, j, r)| mul(&x.act[*i], &x.act[*j]) == r.as_ref().map(|y| x.act[pos(&b3, y)].clone()).unwrap_or(vec![vec![0; nn]; nn])).count() }).sum::<usize>();
    println!("module axioms (qp) m = q (p m) on the six indecomposables: {} of {}", axioms, 6 * prods.len());
    let he: Vec<Vec<(usize, usize)>> = (0..6).map(|i| (0..6).map(|j| delta(&six[i], &six[j], &q3)).collect()).collect();
    println!("dim Hom(M, N) / dim Ext^1(M, N), row M, column N:  {}", lab.join("  "));
    for i in 0..6 { println!("  {}:  {}", lab[i], (0..6).map(|j| format!("{}/{}", he[i][j].0, he[i][j].1)).collect::<Vec<_>>().join("  ")); }
    let agree = (0..36).filter(|&x| hom_module(&six[x / 6], &six[x % 6]) == he[x / 6][x % 6].0).count();
    let ed: Vec<Vec<usize>> = (0..6).map(|i| (0..6).map(|j| ext_der(&six[i], &six[j], &b3, &q3)).collect()).collect();   // Ext^1 by derivations
    let dext = (0..36).filter(|&x| ed[x / 6][x % 6] == he[x / 6][x % 6].1).count(); let dv = |x: &Rep| -> Vec<i64> { x.d.iter().map(|&v| v as i64).collect() }; let eul = (0..36).filter(|&x| euler(&dv(&six[x / 6]), &dv(&six[x % 6]), &q3) == hom_module(&six[x / 6], &six[x % 6]) as i64 - ed[x / 6][x % 6] as i64).count();
    let pl: Vec<String> = c.iter().map(|r| r.iter().map(|v| v.to_string()).collect()).collect(); let il: Vec<String> = (0..3).map(|cc| (0..3).map(|r| c[r][cc].to_string()).collect()).collect();
    println!("P_i, paths starting at i: {}; I_i, paths ending at i: {}", pl.join(" "), il.join(" "));
    let li = |s: &String| lab.iter().position(|x| x == s).unwrap();
    let yoneda = (0..3).flat_map(|i| six.iter().map(move |x| (i, x))).filter(|&(i, x)|
        hom_module(&six[li(&pl[i])], x) == x.d[i] && hom_module(x, &six[li(&il[i])]) == x.d[i]).count();
    println!("Hom by module maps = Hom by vertex maps: {} of 36; Hom(P_i, M) = M_i = Hom(M, I_i): {} of 18", agree, yoneda);
    println!("Ext^1 by derivations = Ext^1 by delta: {} of 36; Hom - Ext^1 by derivations = Euler form: {} of 36", dext, eul);
    let proj = pl.iter().all(|x| (0..6).all(|j| he[li(x)][j].1 == 0)); let inj = il.iter().all(|x| (0..6).all(|j| he[j][li(x)].1 == 0)); let yn = |t: bool| if t { "yes" } else { "no" };
    println!("Ext^1(P_i, N) = 0 for all N: {}; Ext^1(M, I_i) = 0 for all M: {}; End dims {:?}", yn(proj), yn(inj), (0..6).map(|i| he[i][i].0).collect::<Vec<_>>());
    let mut std = vec![];
    for x in &six {
        let d = &x.d; let off: Vec<usize> = (0..3).map(|i| d[..i].iter().sum()).collect();
        let u: Vec<(usize, &P, usize)> = q3.iter().enumerate().flat_map(|(k, &(s, t))| b3.iter().filter(move |p| p.0 == t).flat_map(move |p| (0..d[s]).map(move |m| (k, p, m)))).collect();
        let w: Vec<(&P, usize)> = b3.iter().flat_map(|p| (0..d[p.0]).map(move |m| (p, m))).collect();
        let wpos = |p: &P, m: usize| w.iter().position(|&(pp, mm)| pp == p && mm == m).unwrap();
        let mut g: M = vec![vec![0; u.len()]; w.len()];
        for (col, &(k, p, m)) in u.iter().enumerate() {
            g[wpos(&times(p, &(q3[k].0, vec![k]), &q3).unwrap(), m)][col] += 1;     // p a (x) m
            for xx in 0..d[q3[k].1] { g[wpos(p, xx)][col] -= x.maps[k][xx][m]; }      // minus p (x) a m
        }
        let f: M = (0..d.iter().sum()).map(|r| w.iter().map(|&(p, m)| x.act[pos(&b3, p)][r][off[p.0] + m]).collect()).collect();
        let z = u.is_empty() || mul(&f, &g).iter().flatten().all(|&v| v == 0); std.push((u.len(), w.len(), d.iter().sum::<usize>(), rank(&g), rank(&f), z));
    }
    println!("standard resolution, dims U -> W -> M and ranks of g, f:\n  {}", lab.iter().zip(&std).map(|(l, &(u, w, m, rg, rf, _))| format!("{}: {}->{}->{}, {},{}", l, u, w, m, rg, rf)).collect::<Vec<_>>().join("; "));
    let b2 = paths(2, &a2, 3); let (s1, s2) = (rep(&a2, &b2, vec![1, 0], vec![vec![]]), rep(&a2, &b2, vec![0, 1], vec![vec![vec![]]]));
    let (p1, split) = (rep(&a2, &b2, vec![1, 1], vec![vec![vec![1]]]), rep(&a2, &b2, vec![1, 1], vec![vec![vec![0]]]));
    let (ks1, ks2) = (rep(&k2, &[], vec![1, 0], vec![vec![], vec![]]), rep(&k2, &[], vec![0, 1], vec![vec![vec![]], vec![vec![]]]));
    println!("1->2: <(1,0),(0,1)> = {}, Ext^1(S1, S2) = {}; End of 11 with map 1: {}, with map 0: {}", euler(&[1, 0], &[0, 1], &a2), delta(&s1, &s2, &a2).1, hom_module(&p1, &p1), hom_module(&split, &split));
    println!("Kronecker: <(1,0),(0,1)> = {}, Ext^1(S1, S2) = {}", euler(&[1, 0], &[0, 1], &k2), delta(&ks1, &ks2, &k2).1);
    let cl = rep(&q3, &b3, vec![3, 2, 1], vec![vec![vec![1, 1, 0], vec![0, 0, 1]], vec![vec![1, 1]]]);
    let (r12, r23, r13) = (rank(&cl.maps[0]) as i64, rank(&cl.maps[1]) as i64, rank(&mul(&cl.maps[1], &cl.maps[0])) as i64);
    let bars = vec![3 - r12, 2 - r23 - r12 + r13, 1 - r23, r12 - r13, r23 - r13, r13];
    let additive = (0..6).filter(|&j| delta(&cl, &six[j], &q3).0 as i64 == (0..6).map(|i| bars[i] * he[i][j].0 as i64).sum::<i64>()).count();
    println!("clusters 3 -> 2 -> 1: ranks {}, {}, {}; bars {}; Hom(M, X) additive {} of 6", r12, r23, r13, lab.iter().zip(&bars).map(|(l, m)| format!("{}:{}", l, m)).collect::<Vec<_>>().join(" "), additive);
    println!("mistake, Euler arrows reversed: <S1,S2> = {}, <S2,S1> = {}; true Ext^1 {} and {}", euler(&[1, 0], &[0, 1], &vec![(1, 0)]), euler(&[0, 1], &[1, 0], &vec![(1, 0)]), delta(&s1, &s2, &a2).1, delta(&s2, &s1, &a2).1);
    println!("mistake, paths ending at i as projectives: {}; Ext^1(100, 010) = {}", il.join(" "), he[0][1].1);
    let bb: Vec<&P> = b3.iter().filter(|p| p.1 != vec![0, 1]).collect();   // the relation ba = 0 removes ba
    let gb: M = bb.iter().filter(|qq| qq.0 == 0).map(|qq| bb.iter().filter(|p| p.0 == 1).map(|p| (times(p, &a, &q3).as_ref() == Some(*qq)) as i64).collect()).collect();
    println!("mistake, relation ba = 0: dim {}; S1: U = {}, W = {}, rank g = {}, not injective", bb.len(), gb[0].len(), gb.len(), rank(&gb));
    assert!(total == 6 && b3.len() == 6 && walks(2, &k2, 5).0 == 4 && paths(2, &k2, 5).len() == 4);   // two roads to path counts
    assert!(hits == 36 && spots == (1..4).flat_map(|r| (1..=r).map(move |cc| (r, cc))).collect::<Vec<_>>());   // lower triangular
    assert!(mul(&c, &ia) == eye(3) && cube == vec![vec![0; 3]; 3]);
    assert!(axioms == 216 && agree == 36 && yoneda == 18 && dext == 36 && eul == 36);   // module side = representation side
    assert!(proj && inj && pl == ["111", "011", "001"] && il == ["100", "110", "111"]);
    assert!(std.iter().all(|&(u, w, m, rg, rf, z)| rg == u && rf == m && u + m == w && z));   // heredity
    assert!(delta(&s1, &s2, &a2).1 == 1 && hom_module(&p1, &p1) == 1 && 1 < hom_module(&split, &split));
    assert!(delta(&ks1, &ks2, &k2).1 == 2 && bars == vec![1, 0, 0, 1, 0, 1] && additive == 6 && rank(&gb) < gb[0].len());
    println!("ALL CHECKS PASS");
}

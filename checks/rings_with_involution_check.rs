// Rings with involution -- the check behind the card.  std only.
// An involution * reverses products, (xy)* = y* x*, and undoes itself, x** = x.
// Roads: brute force over grids of elements; the rank of sigma - 1 and sigma + 1 against n(n + 1)/2 and
// n(n - 1)/2; a search for the form B with sigma(X) = B^-1 X^T B; quaternions inside 2 by 2 matrices;
// the blocks of Q[S_3].  Every value is an exact integer.
use std::collections::HashMap;
type M = Vec<Vec<i64>>;
type P3 = [usize; 3];

fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn rank(rows: Vec<Vec<i64>>, m: i64) -> usize { // exact rank: over Q when m = 0 (rows kept gcd-reduced), else mod the prime m
    let mut a = rows; let mut rk = 0;
    for c in 0..a[0].len() {
        if m > 0 { for r in a.iter_mut() { for x in r.iter_mut() { *x = x.rem_euclid(m); } } }
        let piv = match (rk..a.len()).find(|&r| a[r][c] != 0) { Some(r) => r, None => continue };
        a.swap(rk, piv);
        for r in 0..a.len() {
            if r != rk && a[r][c] != 0 {
                let (f, p) = (a[r][c], a[rk][c]);
                let new: Vec<i64> = a[r].iter().zip(a[rk].iter()).map(|(x, y)| x * p - y * f).collect();
                let g = if m > 0 { 1 } else { new.iter().fold(0, |g, &x| gcd(g, x)) };
                a[r] = if g > 1 { new.iter().map(|x| x / g).collect() } else { new };
            }
        }
        rk += 1;
    }
    rk
}
fn kernel_dim<T>(l: impl Fn(&T) -> Vec<i64>, basis: &[T], m: i64) -> usize { basis.len() - rank(basis.iter().map(|e| l(e)).collect(), m) }
fn mul(a: &M, b: &M) -> M { (0..a.len()).map(|r| (0..b[0].len()).map(|c| (0..b.len()).map(|k| a[r][k] * b[k][c]).sum()).collect()).collect() }
fn tr(a: &M) -> M { (0..a[0].len()).map(|c| (0..a.len()).map(|r| a[r][c]).collect()).collect() }
fn flat(a: &M) -> Vec<i64> { a.iter().flatten().cloned().collect() }
fn units(n: usize) -> Vec<M> { let mut v = vec![]; for a in 0..n { for b in 0..n { v.push((0..n).map(|r| (0..n).map(|c| if (r, c) == (a, b) { 1 } else { 0 }).collect()).collect()); } } v }
fn jn(n: usize) -> M { (0..n).map(|r| (0..n).map(|c| if c == r + 1 && r % 2 == 0 { 1 } else if r == c + 1 && c % 2 == 0 { -1 } else { 0 }).collect()).collect() }
fn symp(x: &M) -> M { let j = jn(x.len()); mul(&mul(&j, &tr(x)), &tr(&j)) } // J X^T J^-1, and J^-1 = J^T
fn adj(x: &M) -> M { vec![vec![x[1][1], -x[0][1]], vec![-x[1][0], x[0][0]]] }
fn neg(a: &M) -> M { a.iter().map(|r| r.iter().map(|x| -x).collect()).collect() }
fn scale(k: i64, a: &M) -> M { a.iter().map(|r| r.iter().map(|x| k * x).collect()).collect() }
fn dims(s: &dyn Fn(&M) -> M, n: usize, m: i64) -> (usize, usize) { // (symmetric dimension, skew dimension) on M_n
    let e = units(n);
    (kernel_dim(|x: &M| flat(&s(x)).iter().zip(flat(x)).map(|(a, b)| a - b).collect(), &e, m),
     kernel_dim(|x: &M| flat(&s(x)).iter().zip(flat(x)).map(|(a, b)| a + b).collect(), &e, m))
}
fn yn(b: bool) -> &'static str { if b { "yes" } else { "no" } }
fn grid(vals: &[i64]) -> Vec<M> { let mut g = vec![]; for &a in vals { for &b in vals { for &c in vals { for &d in vals { g.push(vec![vec![a, b], vec![c, d]]); } } } } g }
fn qmul(x: &[i64], y: &[i64], a: i64, b: i64) -> Vec<i64> { // (a, b): basis 1, i, j, k = ij with i^2 = a, j^2 = b, ij = -ji
    let (x0, x1, x2, x3, y0, y1, y2, y3) = (x[0], x[1], x[2], x[3], y[0], y[1], y[2], y[3]);
    vec![x0*y0 + a*x1*y1 + b*x2*y2 - a*b*x3*y3, x0*y1 + x1*y0 - b*x2*y3 + b*x3*y2,
         x0*y2 + x2*y0 + a*x1*y3 - a*x3*y1, x0*y3 + x3*y0 + x1*y2 - x2*y1]
}
fn conj(x: &[i64]) -> Vec<i64> { vec![x[0], -x[1], -x[2], -x[3]] }
fn comp(g: &P3, h: &P3) -> P3 { [g[h[0]], g[h[1]], g[h[2]]] } // g after h
fn ginv(g: &P3) -> P3 { let mut v = [0; 3]; for t in 0..3 { v[g[t]] = t; } v }
fn ct(x: &Vec<M>) -> Vec<M> { (0..2).map(|r| (0..2).map(|c| vec![x[c][r][0], -x[c][r][1]]).collect()).collect() } // entries a + bi as [a, b]
fn cmul(x: &Vec<M>, y: &Vec<M>) -> Vec<M> {
    (0..2).map(|r| (0..2).map(|c| (0..2).fold(vec![0, 0], |s, k| vec![s[0] + x[r][k][0] * y[k][c][0] - x[r][k][1] * y[k][c][1], s[1] + x[r][k][0] * y[k][c][1] + x[r][k][1] * y[k][c][0]])).collect()).collect()
}

fn main() {
    let g = grid(&[-1, 0, 1]); // 81 matrices, 6561 pairs
    let sig: [(&str, fn(&M) -> M); 2] = [("transpose", tr), ("adj", adj)];
    for (name, s) in sig.iter() {
        let rev = g.iter().all(|x| g.iter().all(|y| s(&mul(x, y)) == mul(&s(y), &s(x))));
        let inv = g.iter().all(|x| s(&s(x)) == *x);
        let keep = g.iter().map(|x| g.iter().filter(|y| s(&mul(x, y)) == mul(&s(x), &s(y))).count()).sum::<usize>();
        println!("{} on 6561 pairs: (XY)* = Y*X* {}, X** = X {}; (XY)* = X*Y* on {}", name, yn(rev), yn(inv), keep);
        assert!(rev && inv && keep < 6561);
    }
    assert!(g.iter().all(|x| adj(x) == symp(x))); // the formula [[d, -b], [-c, a]] is J X^T J^-1
    let x12: M = vec![vec![1, 2], vec![3, 4]];
    println!("adj [[1, 2], [3, 4]] = {:?} = J X^T J^-1 = {:?}", adj(&x12), symp(&x12));
    for n in [2usize, 3, 4] {
        let o = dims(&tr, n, 0);
        let (s0, s1) = if n % 2 == 0 { let sp = dims(&symp, n, 0); (sp.0.to_string(), sp.1.to_string()) } else { ("none".to_string(), "none".to_string()) };
        println!("M_{}: transpose sym {} skew {}; symplectic sym {} skew {}; n(n+1)/2 = {}, n(n-1)/2 = {}", n, o.0, o.1, s0, s1, n * (n + 1) / 2, n * (n - 1) / 2);
        assert!(o == (n * (n + 1) / 2, n * (n - 1) / 2) && (n % 2 == 1 || (s0 == (n * (n - 1) / 2).to_string() && s1 == (n * (n + 1) / 2).to_string())));
    }
    for (name, s) in sig.iter() { // Skolem-Noether: sigma(X) = B^-1 X^T B, and B^T = +B or -B
        let bs: Vec<M> = g.iter().filter(|b| b[0][0] * b[1][1] != b[0][1] * b[1][0] && units(2).iter().all(|e| mul(b, &s(e)) == mul(&tr(e), b))).cloned().collect();
        let sign = if bs.iter().all(|b| tr(b) == *b) { "+1, orthogonal" } else if bs.iter().all(|b| tr(b) == neg(b)) { "-1, symplectic" } else { "?" };
        println!("{}: forms B with B sigma(X) = X^T B, entries -1..1: {:?}; B^T = {}", name, bs, sign);
        assert!(bs.len() == 2 && sign == if *name == "transpose" { "+1, orthogonal" } else { "-1, symplectic" });
    }
    let mut q4: Vec<Vec<i64>> = vec![];
    for a in -1..=1 { for b in -1..=1 { for c in -1..=1 { for d in -1..=1 { q4.push(vec![a, b, c, d]); } } } }
    let rev = q4.iter().all(|x| q4.iter().all(|y| conj(&qmul(x, y, -1, -1)) == qmul(&conj(y), &conj(x), -1, -1)));
    let e4: Vec<Vec<i64>> = (0..4).map(|r| (0..4).map(|c| if r == c { 1 } else { 0 }).collect()).collect();
    let hs = (kernel_dim(|e: &Vec<i64>| conj(e).iter().zip(e).map(|(a, b)| a - b).collect(), &e4, 0),
              kernel_dim(|e: &Vec<i64>| conj(e).iter().zip(e).map(|(a, b)| a + b).collect(), &e4, 0));
    let p = vec![1i64, 2, 3, 4];
    println!("H: (xy)* = y*x* on 6561 pairs {}; sym {} skew {}; (1 + 2i + 3j + 4k)(1 - 2i - 3j - 4k) = {:?}", yn(rev), hs.0, hs.1, qmul(&p, &conj(&p), -1, -1));
    assert!(rev && hs == (1, 3) && qmul(&p, &conj(&p), -1, -1) == vec![p.iter().map(|t| t * t).sum::<i64>(), 0, 0, 0]);
    let models: [(i64, i64, M, M, i64); 2] = [(1, 3, vec![vec![1, 0], vec![0, -1]], vec![vec![0, 3], vec![1, 0]], 0),
                                               (-1, -1, vec![vec![0, -1], vec![1, 0]], vec![vec![1, 1], vec![1, -1]], 3)];
    for (a, b, i, j, m) in models.iter() {
        let md = |x: M| -> M { if *m > 0 { x.iter().map(|r| r.iter().map(|v| v.rem_euclid(*m)).collect()).collect() } else { x } };
        let ij = mul(i, j);
        let phi = |x: &[i64]| -> M { md((0..2).map(|r| (0..2).map(|c| x[0] * (r == c) as i64 + x[1] * i[r][c] + x[2] * j[r][c] + x[3] * ij[r][c]).collect()).collect()) };
        let hom = q4.iter().all(|x| q4.iter().all(|y| phi(&qmul(x, y, *a, *b)) == md(mul(&phi(x), &phi(y)))));
        let mat = q4.iter().all(|x| phi(&conj(x)) == md(adj(&phi(x))));
        let xm = phi(&p); let (mut nm, mut dt) = (qmul(&p, &conj(&p), *a, *b)[0], xm[0][0] * xm[1][1] - xm[0][1] * xm[1][0]);
        if *m > 0 { dt = dt.rem_euclid(*m); nm = nm.rem_euclid(*m); }
        println!("({}, {}) in 2 by 2 matrices{}: products kept {}; phi(x*) = adj phi(x) for 81 x {}; det phi(1 + 2i + 3j + 4k) = {}, norm {}", a, b, if *m > 0 { " mod 3" } else { "" }, yn(hom), yn(mat), dt, nm);
        assert!(hom && mat && dt == nm);
    }
    let s3: Vec<P3> = vec![[0, 1, 2], [0, 2, 1], [1, 0, 2], [1, 2, 0], [2, 0, 1], [2, 1, 0]];
    let ix = |g: &P3| s3.iter().position(|h| h == g).unwrap();
    let gmul = |u: &Vec<i64>, v: &Vec<i64>| { let mut w = vec![0i64; 6]; for g in &s3 { for h in &s3 { w[ix(&comp(g, h))] += u[ix(g)] * v[ix(h)]; } } w };
    let gstar = |u: &Vec<i64>| -> Vec<i64> { s3.iter().map(|g| u[ix(&ginv(g))]).collect() };
    let e6: Vec<Vec<i64>> = (0..6).map(|s| (0..6).map(|t| if t == s { 1 } else { 0 }).collect()).collect();
    let gd = (kernel_dim(|e: &Vec<i64>| gstar(e).iter().zip(e).map(|(a, b)| a - b).collect(), &e6, 0),
              kernel_dim(|e: &Vec<i64>| gstar(e).iter().zip(e).map(|(a, b)| a + b).collect(), &e6, 0));
    let (r, s): (P3, P3) = ([1, 2, 0], [1, 0, 2]);
    let (er, es) = (e6[ix(&r)].clone(), e6[ix(&s)].clone());
    let order_kept = gstar(&gmul(&er, &es)) == gmul(&gstar(&er), &gstar(&es));
    let grev = e6.iter().all(|u| e6.iter().all(|v| gstar(&gmul(u, v)) == gmul(&gstar(v), &gstar(u))) && gstar(&gstar(u)) == *u); // both sides bilinear: basis pairs settle it
    let mut rho: HashMap<P3, M> = HashMap::new(); rho.insert([0, 1, 2], vec![vec![1, 0], vec![0, 1]]);
    let gens: [(P3, M); 2] = [(r, vec![vec![0, -1], vec![1, -1]]), (s, vec![vec![0, 1], vec![1, 0]])];
    while rho.len() < 6 {
        let keys: Vec<P3> = rho.keys().cloned().collect();
        for k in keys { for (h, mh) in gens.iter() { let v = mul(&rho[&k], mh); rho.entry(comp(&k, h)).or_insert(v); } }
    }
    let hom = s3.iter().all(|g| s3.iter().all(|h| rho[&comp(g, h)] == mul(&rho[g], &rho[h])));
    let bf: M = (0..2).map(|i| (0..2).map(|j| s3.iter().map(|g| mul(&tr(&rho[g]), &rho[g])[i][j]).sum()).collect()).collect();
    let inv_form = s3.iter().all(|g| mul(&bf, &rho[&ginv(g)]) == mul(&tr(&rho[g]), &bf));
    let blk = kernel_dim(|x: &M| flat(&mul(&bf, x)).iter().zip(flat(&mul(&tr(x), &bf))).map(|(u, v)| u - v).collect(), &units(2), 0);
    println!("Q[S_3], g -> g^-1: sym {} skew {}; (uv)* = v*u*, u** = u on {} basis pairs: {}; (rs)* = r*s*: {}; rho a homomorphism: {}", gd.0, gd.1, e6.len().pow(2), yn(grev), yn(order_kept), yn(hom));
    println!("  invariant form B = {:?}, B^T = B: {}; B rho(g^-1) = rho(g)^T B for all 6 g: {}; blocks 1 + 1 + {} = {}", bf, yn(tr(&bf) == bf), yn(inv_form), blk, 2 + blk);
    assert!(gd == (5, 1) && grev && !order_kept && hom && tr(&bf) == bf && inv_form && 2 + blk == gd.0);
    let mut cb: Vec<Vec<M>> = vec![];
    for a in 0..2 { for b in 0..2 { for u in 0..2 { cb.push((0..2).map(|r| (0..2).map(|c| (0..2).map(|t| if (r, c, t) == (a, b, u) { 1 } else { 0 }).collect()).collect()).collect()); } } }
    let fl = |x: &Vec<M>| -> Vec<i64> { x.iter().flatten().flatten().cloned().collect() };
    let ch = (kernel_dim(|x: &Vec<M>| fl(&ct(x)).iter().zip(fl(x)).map(|(u, v)| u - v).collect(), &cb, 0),
              kernel_dim(|x: &Vec<M>| fl(&ct(x)).iter().zip(fl(x)).map(|(u, v)| u + v).collect(), &cb, 0));
    let ents: [Vec<i64>; 4] = [vec![0, 0], vec![1, 0], vec![0, 1], vec![-1, -1]]; // entries 0, 1, i, -1 - i
    let cg: Vec<Vec<M>> = (0..256).map(|t| (0..2).map(|r| (0..2).map(|c| ents[t >> (2 * (2 * r + c)) & 3].clone()).collect()).collect()).collect();
    let crev = cg.iter().all(|x| cg.iter().all(|y| ct(&cmul(x, y)) == cmul(&ct(y), &ct(x))) && ct(&ct(x)) == *x);
    let ii: Vec<M> = vec![vec![vec![0, 1], vec![0, 0]], vec![vec![0, 0], vec![0, 1]]];
    println!("M_2(Q(i)), conjugate transpose: (XY)* = Y*X*, X** = X on {} pairs {}; (iI)* = {:?}, centre moved; Hermitian Q-dim {}, skew-Hermitian Q-dim {}", cg.len().pow(2), yn(crev), ct(&ii), ch.0, ch.1);
    assert!(crev && ch == (4, 4) && ct(&ii) != ii);
    let f2 = grid(&[0, 1]);
    let symf: Vec<&M> = f2.iter().filter(|x| tr(x) == **x).collect();
    let skwf: Vec<&M> = f2.iter().filter(|x| tr(x) == x.iter().map(|r| r.iter().map(|v| (-v).rem_euclid(2)).collect()).collect::<M>()).collect();
    let d2 = dims(&tr, 2, 2);
    println!("M_2(F_2), transpose: sym dim {}, skew dim {}; {} symmetric, {} skew, the same set: {}", d2.0, d2.1, symf.len(), skwf.len(), yn(symf == skwf));
    assert!(d2 == (3, 3) && symf.len() == 8 && symf == skwf);
    let zero: M = vec![vec![0, 0], vec![0, 0]];
    let nzm: Vec<&M> = g.iter().filter(|x| **x != zero).collect(); let nn: M = vec![vec![0, 1], vec![0, 0]];
    let t_t = nzm.iter().map(|x| flat(x).iter().map(|v| v * v).sum::<i64>()).min().unwrap();
    let t_a = nzm.iter().map(|x| { let y = mul(x, &adj(x)); y[0][0] + y[1][1] }).min().unwrap();
    let hq = q4.iter().filter(|x| **x != vec![0; 4]).map(|x| qmul(x, &conj(x), -1, -1)[0]).min().unwrap();
    println!("positivity on the 80 nonzero grid matrices: least Tr(X X^T) = {}, least Tr(X adj X) = {}; N = {:?}: N adj N = {:?}; least x x* in H = {}", t_t, t_a, nn, mul(&nn, &adj(&nn)), hq);
    assert!(t_t == 1 && t_a == -4 && mul(&nn, &adj(&nn)) == zero && hq == 1);
    let a: M = vec![vec![1, 2], vec![2, 4]]; let mm = tr(&a); // A+ = M / 25, with 25 = Tr(A^T A)
    let (am, ma) = (mul(&a, &mm), mul(&mm, &a)); let v: M = vec![vec![1], vec![2]];
    let eqs = [mul(&am, &a) == scale(25, &a), mul(&ma, &mm) == scale(25, &mm), tr(&am) == am, tr(&ma) == ma];
    let t25 = flat(&a).iter().map(|x| x * x).sum::<i64>();
    println!("A = {:?}: A+ = A^T/{}; Penrose equations {}; A A+ = (1/25){:?} = (1/5){:?}", a, t25, eqs.iter().map(|&e| yn(e)).collect::<Vec<_>>().join(" "), am, mul(&v, &tr(&v)));
    assert!(eqs.iter().all(|&e| e) && am == scale(5, &mul(&v, &tr(&v))) && t25 == 25);
    let r7 = grid(&[-3, -2, -1, 0, 1, 2, 3]);
    let mpt: Vec<M> = r7.iter().filter(|y| mul(&mul(&nn, y), &nn) == nn && mul(&mul(y, &nn), y) == **y && tr(&mul(&nn, y)) == mul(&nn, y) && tr(&mul(y, &nn)) == mul(y, &nn)).cloned().collect();
    let mpa = r7.iter().filter(|y| mul(&mul(&nn, y), &nn) == nn && adj(&mul(&nn, y)) == mul(&nn, y)).count();
    println!("N = {:?}, Y with entries -3..3 ({} matrices): Moore-Penrose for transpose {:?}; for adj, Y with N Y N = N and N Y adj-symmetric: {}", nn, r7.len(), mpt, mpa);
    assert!(mpt == vec![vec![vec![0, 0], vec![1, 0]]] && mpa == 0);
    let (x, y): (M, M) = (vec![vec![1, 2], vec![3, 4]], vec![vec![0, 1], vec![1, 0]]);
    println!("what breaks: X = {:?}, Y = {:?}: (XY)^T = {:?}, X^T Y^T = {:?}, Y^T X^T = {:?}", x, y, tr(&mul(&x, &y)), mul(&tr(&x), &tr(&y)), mul(&tr(&y), &tr(&x)));
    assert!(tr(&mul(&x, &y)) == mul(&tr(&y), &tr(&x)) && tr(&mul(&x, &y)) != mul(&tr(&x), &tr(&y)));
    println!("ALL CHECKS PASS");
}

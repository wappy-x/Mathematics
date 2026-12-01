// Derived functors and delta-functors -- the check behind the card.  std only.
// The ring A = F2[x]/(x^2) has four members 0, 1, x, 1 + x.  An A-module is a
// pair (dim, X): a vector space over F2 and the matrix X of "multiply by x".
// Ext^n_A(F2, F2) by three roads through three different sequences: a projective
// resolution with Hom(-, F2), an injective resolution with Hom(F2, -), and
// dimension shifting, one kernel at a time, starting from 0 -> K -> A -> F2 -> 0.  Then Tor, the rings Z and F2[x],
// the vanishing that makes Ext universal, and four ways to get it wrong.
use std::collections::BTreeSet;

type Mat = Vec<Vec<u8>>;
type Map<'a> = Box<dyn Fn(&Mat) -> Mat + 'a>;
struct Module { dim: usize, x: Mat }

fn mul(p: &Mat, q: &Mat) -> Mat {
    (0..p.len()).map(|i| (0..q[0].len()).map(|j| (0..q.len()).map(|k| p[i][k] * q[k][j]).sum::<u8>() % 2).collect()).collect()
}
fn mats(r: usize, c: usize) -> Vec<Mat> { // every r x c matrix over F2
    (0..1usize << (r * c)).map(|code| (0..r).map(|i| (0..c).map(|j| ((code >> (i * c + j)) & 1) as u8).collect()).collect()).collect()
}
fn homs(m: &Module, n: &Module) -> Vec<Mat> { // A-linear maps M -> N: F X_M = X_N F
    mats(n.dim, m.dim).into_iter().filter(|f| mul(f, &m.x) == mul(&n.x, f)).collect()
}
fn log2(n: usize) -> i64 { (usize::BITS - 1 - n.leading_zeros()) as i64 }
fn zero_like(m: &Mat) -> Mat { vec![vec![0; m[0].len()]; m.len()] }

fn cohomology(groups: &[Vec<Mat>], maps: &[Map]) -> Vec<i64> { // dims of ker(maps[n]) / im(maps[n-1])
    let mut dims = vec![];
    for (n, g) in groups.iter().enumerate() {
        let ker = if n == maps.len() { g.len() } else {
            let z = zero_like(&maps[n](&g[0]));
            g.iter().filter(|f| maps[n](f) == z).count()
        };
        let im = if n == 0 { 1 } else { groups[n - 1].iter().map(|f| maps[n - 1](f)).collect::<BTreeSet<_>>().len() };
        dims.push(log2(ker) - log2(im));
    }
    dims
}
fn rep<'a>(f: impl Fn(&Mat) -> Mat + Clone + 'a, k: usize) -> Vec<Map<'a>> {
    (0..k).map(|_| Box::new(f.clone()) as Map).collect()
}
fn tf(b: bool) -> &'static str { if b { "True" } else { "False" } }
fn list(v: &[i64]) -> String { format!("[{}]", v.iter().map(|d| d.to_string()).collect::<Vec<_>>().join(", ")) }
fn mat(m: &Mat) -> String { format!("[{}]", m.iter().map(|r| format!("[{}]", r.iter().map(|d| d.to_string()).collect::<Vec<_>>().join(", "))).collect::<Vec<_>>().join(", ")) }

fn main() {
    let f2 = Module { dim: 1, x: vec![vec![0]] };
    let a = Module { dim: 2, x: vec![vec![0, 0], vec![1, 0]] };
    let s = Module { dim: 2, x: vec![vec![0, 0], vec![0, 0]] };
    let eps: Mat = vec![vec![1, 0]];
    let first: Mat = vec![vec![1], vec![0]];
    let x = a.x.clone();
    let top = 7usize;

    println!("ring A = F2[x]/(x^2): {} members; x times x is zero: {}", mats(2, 1).len(), tf(mul(&x, &x) == vec![vec![0, 0], vec![0, 0]]));
    println!("sizes: Hom(A,F2) = {}  Hom(F2,A) = {}  Hom(A,A) = {}", homs(&a, &f2).len(), homs(&f2, &a).len(), homs(&a, &a).len());
    let vecs = mats(2, 1);
    let ker_x: BTreeSet<Mat> = vecs.iter().filter(|v| mul(&x, v) == vec![vec![0], vec![0]]).cloned().collect();
    let im_x: BTreeSet<Mat> = vecs.iter().map(|v| mul(&x, v)).collect();
    let ker_eps: BTreeSet<Mat> = vecs.iter().filter(|v| mul(&eps, v) == vec![vec![0]]).cloned().collect();
    println!("resolution: ker(eps) = im(x): {}  ker(x) = im(x): {}  size {} = {{0, x}}", tf(ker_eps == im_x), tf(ker_x == im_x), im_x.len());
    assert!(ker_eps == im_x && ker_x == im_x && ker_x.len() == 2);
    let kernel = |e: &Mat| -> (Module, Mat) {  // ker(e : A -> M): its x-action and its inclusion into A
        let vs: Vec<Mat> = vecs.iter().filter(|v| mul(e, v).iter().all(|r| r.iter().all(|&b| b == 0))).cloned().collect();
        let v = vs.iter().max().unwrap().clone();
        let xv = mul(&x, &v);
        let z = vec![vec![0], vec![0]];
        assert!(vs.len() == 2 && (xv == z || xv == v));  // one-dimensional, and x maps it into itself
        (Module { dim: 1, x: vec![vec![if xv == z { 0 } else { 1 }]] }, v)
    };
    let (k, iota) = kernel(&eps);             // K = ker(eps), found, not typed in
    let same = k.dim == f2.dim && k.x == f2.x;
    println!("K = ker(eps) is spanned by {} in the basis 1, x;  x acts on K as {};  same as on F2: {}", mat(&iota), mat(&k.x), tf(same));
    assert!(same && iota == vec![vec![0], vec![1]]);

    let ext_by_projective = |n: &Module, t: usize| {
        let xx = x.clone();
        cohomology(&vec![homs(&a, n); t + 2], &rep(move |f: &Mat| mul(f, &xx), t + 1))[..t + 1].to_vec()
    };
    let ext_by_injective = |m: &Module, t: usize| {
        let xx = x.clone();
        cohomology(&vec![homs(m, &a); t + 2], &rep(move |g: &Mat| mul(&xx, g), t + 1))[..t + 1].to_vec()
    };
    let proj = ext_by_projective(&f2, top);
    let inj = ext_by_injective(&f2, top);
    let mut shift = vec![log2(homs(&f2, &f2).len())];  // Ext^0 = Hom(F2, F2), listed
    let mut cover = eps.clone();
    for _ in 1..=top {                        // Ext^n(F2) = Ext^1(M), M the kernel found one step earlier
        let (kn, inc) = kernel(&cover);
        shift.push(cohomology(&[homs(&a, &f2), homs(&kn, &f2)], &rep(move |f: &Mat| mul(f, &inc), 1))[1]);
        cover = homs(&a, &kn).into_iter().find(|g| vecs.iter().map(|v| mul(g, v)).collect::<BTreeSet<_>>().len() == 1 << kn.dim).unwrap();
    }

    let to_t = |v: &Mat| -> Vec<u8> { v.iter().map(|r| r[0]).collect() };
    let xa: Vec<Vec<u8>> = vecs.iter().map(|v| to_t(&mul(&x, v))).collect();
    let coset = |v: &Vec<u8>| -> Vec<u8> { xa.iter().map(|w| v.iter().zip(w).map(|(p, q)| (p + q) % 2).collect::<Vec<u8>>()).min().unwrap() };
    let cos: BTreeSet<Vec<u8>> = vecs.iter().map(|v| coset(&to_t(v))).collect();
    let dx = |c: &Vec<u8>| coset(&to_t(&mul(&x, &vec![vec![c[0]], vec![c[1]]])));
    let z0 = coset(&vec![0, 0]);
    let im_d = cos.iter().map(|c| dx(c)).collect::<BTreeSet<_>>().len();
    let tor: Vec<i64> = (0..=top).map(|n| log2(if n > 0 { cos.iter().filter(|c| dx(c) == z0).count() } else { cos.len() }) - log2(im_d)).collect();

    let length_one = |size: u8, times: u8| {
        let g: Vec<Mat> = (0..size).map(|v| vec![vec![v]]).collect();
        cohomology(&[g.clone(), g], &rep(move |m: &Mat| vec![vec![times * m[0][0] % size]], 1))
    };
    let mut ext_z = length_one(2, 2);
    ext_z.extend(vec![0; top - 1]);
    let mut ext_kx = length_one(2, 0);
    ext_kx.extend(vec![0; top - 1]);
    println!("dimension over F2 of Ext^n(F2, F2), and of Tor_n(F2, F2) over A");
    println!("n   over Z   over F2[x]   over A: projective injective shift   Tor over A");
    for n in 0..=top {
        println!("{}   {}        {}                    {}         {}       {}       {}", n, ext_z[n], ext_kx[n], proj[n], inj[n], shift[n], tor[n]);
    }
    let ones = vec![1i64; top + 1];
    assert!(proj == ones && inj == ones && shift == ones && tor == ones);
    assert!(ext_z[2] == 0 && ext_kx[2] == 0 && ext_z[..2] == [1, 1] && ext_kx[..2] == [1, 1] && proj[2] == 1);

    let extends = |j: &Module, inc: &Mat, t: &Module| {
        homs(&a, t).iter().map(|f| mul(f, inc)).collect::<BTreeSet<_>>() == homs(j, t).into_iter().collect::<BTreeSet<_>>()
    };
    let ideals = [(Module { dim: 1, x: vec![vec![0]] }, iota.clone()), (Module { dim: 2, x: a.x.clone() }, vec![vec![1, 0], vec![0, 1]])];
    let inj_a = ideals.iter().all(|(j, i)| extends(j, i, &a));
    let inj_f2 = ideals.iter().all(|(j, i)| extends(j, i, &f2));
    let proj_f2 = homs(&f2, &a).iter().any(|g| mul(&eps, g) == vec![vec![1]]);
    println!("Baer test: A injective: {}  F2 injective: {}  F2 projective: {}", tf(inj_a), tf(inj_f2), tf(proj_f2));
    assert!(inj_a && !inj_f2 && !proj_f2);
    let vanish_a = ext_by_projective(&a, 4);
    let vanish_p = cohomology(&[homs(&a, &f2)], &[]);
    println!("effaceable: Ext^n(F2, A) for n = 0..4: {}  Ext^0(A, F2): {} and A resolves itself", list(&vanish_a), vanish_p[0]);
    assert!(vanish_a == vec![1, 0, 0, 0, 0]);
    let i_star = homs(&f2, &f2).iter().map(|g| mul(&iota, g)).collect::<BTreeSet<_>>().len();
    let p_star = homs(&f2, &a).iter().map(|g| mul(&eps, g)).collect::<BTreeSet<_>>().len();
    let delta0 = proj[0] - log2(p_star);
    println!("long exact sequence of 0 -> F2 -> A -> F2 -> 0: rank iota_* = {}  rank pi_* = {}  rank delta_0 = {} = dim Ext^1 = {}",
             log2(i_star), log2(p_star), delta0, proj[1]);
    assert!(log2(i_star) == 1 && delta0 == proj[1] && vanish_a[1] == 0);

    let io2 = iota.clone();
    let mut bad_res = cohomology(&[homs(&a, &f2), homs(&k, &f2)], &rep(move |f: &Mat| mul(f, &io2), 1));
    bad_res.push(0);
    let (e2, x2) = (eps.clone(), x.clone());
    let mut aug_maps: Vec<Map> = vec![Box::new(move |f: &Mat| mul(f, &e2))];
    aug_maps.extend(rep(move |f: &Mat| mul(f, &x2), 2));
    let aug = cohomology(&[homs(&f2, &f2), homs(&a, &f2), homs(&a, &f2), homs(&a, &f2)], &aug_maps);
    let fs = first.clone();
    let split = cohomology(&[homs(&s, &f2), homs(&f2, &f2)], &rep(move |f: &Mat| mul(f, &fs), 1))[1];
    println!("mistake 1, stop at the non-projective K: Ext^2 = {} not {}", bad_res[2], proj[2]);
    println!("mistake 2, keep M in the complex: Ext^0 = {} not {}", aug[0], proj[0]);
    println!("mistake 3, shift through F2 + F2, not A: Ext^1 = {} not {}", split, proj[1]);
    println!("mistake 4, borrow the F2[x] answer: Ext^2 = {} not {}", ext_kx[2], proj[2]);
    assert!(bad_res[..2] == proj[..2] && aug[0] == 0 && split == 0 && ext_kx[2] != proj[2]);
    println!("ALL CHECKS PASS");
}

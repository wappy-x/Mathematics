// Symmetric cones -- the same check as the Python, in Rust.  No crates.
// The spin factor R + R^2: an element is x = (x0, a, b), the scalar part x0 and
// the vector part (a, b).  The same element is the symmetric 2-by-2 matrix
// [[x0 + a, b], [b, x0 - a]].  Every number is reached twice: by the Jordan
// algebra's own formulas, and by matrix arithmetic with a Jacobi rotation.
use std::f64::consts::PI;
type V = [f64; 3];
type M = [[f64; 2]; 2];

fn jp(x: V, y: V) -> V {                     // Jordan product of the spin factor
    [x[0]*y[0] + x[1]*y[1] + x[2]*y[2], x[0]*y[1] + y[0]*x[1], x[0]*y[2] + y[0]*x[2]]
}
fn inner(x: V, y: V) -> f64 { 2.0 * (x[0]*y[0] + x[1]*y[1] + x[2]*y[2]) }  // tr(x o y)
fn lin(s: f64, p: V, t: f64, q: V) -> V { [s*p[0] + t*q[0], s*p[1] + t*q[1], s*p[2] + t*q[2]] }
fn frame(x: V) -> (f64, f64, V, V) {         // eigenvalues and Jordan frame of x
    let n = (x[1]*x[1] + x[2]*x[2]).sqrt();
    (x[0] + n, x[0] - n, [0.5, x[1]/(2.0*n), x[2]/(2.0*n)], [0.5, -x[1]/(2.0*n), -x[2]/(2.0*n)])
}
fn quad(w: V, y: V) -> V { lin(2.0, jp(w, jp(w, y)), -1.0, jp(jp(w, w), y)) }  // P(w)y
fn mat(x: V) -> M { [[x[0] + x[1], x[2]], [x[2], x[0] - x[1]]] }
fn mmul(a: M, b: M) -> M {
    let mut c = [[0.0; 2]; 2];
    for i in 0..2 { for j in 0..2 { for k in 0..2 { c[i][j] += a[i][k]*b[k][j] } } }
    c
}
fn jacobi(a: M) -> (f64, f64) {              // one rotation diagonalises a symmetric 2-by-2 matrix
    let t = 0.5 * (2.0*a[0][1]).atan2(a[0][0] - a[1][1]);
    let (c, s) = (t.cos(), t.sin());
    let l1 = c*c*a[0][0] + 2.0*s*c*a[0][1] + s*s*a[1][1];
    let l2 = s*s*a[0][0] - 2.0*s*c*a[0][1] + c*c*a[1][1];
    (l1.max(l2), l1.min(l2))
}
fn mdet(a: M) -> f64 { a[0][0]*a[1][1] - a[0][1]*a[1][0] }
fn minv(a: M) -> M { let d = mdet(a); [[a[1][1]/d, -a[0][1]/d], [-a[1][0]/d, a[0][0]/d]] }
fn msqrt(a: M) -> M {                        // (A + sqrt(det) I) / sqrt(tr + 2 sqrt(det)), 2-by-2 only
    let r = mdet(a).sqrt();
    let k = (a[0][0] + a[1][1] + 2.0*r).sqrt();
    [[(a[0][0] + r)/k, a[0][1]/k], [a[1][0]/k, (a[1][1] + r)/k]]
}
fn close(p: &[f64], q: &[f64]) -> bool { p.iter().zip(q).all(|(u, v)| (u - v).abs() < 1e-12) }
fn flat(a: M) -> [f64; 4] { [a[0][0], a[0][1], a[1][0], a[1][1]] }
fn f(v: &[f64]) -> String {
    v.iter().map(|&t| format!("{:.6}", if t.abs() >= 5e-7 { t } else { 0.0 })).collect::<Vec<_>>().join(", ")
}
fn m(a: M) -> String { format!("[[{:.6}, {:.6}], [{:.6}, {:.6}]]", a[0][0], a[0][1], a[1][0], a[1][1]) }
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }

fn main() {
    let rim: Vec<V> = (0..3600).map(|i| { let t = 2.0*PI*(i as f64)/3600.0; [1.0, t.cos(), t.sin()] }).collect();
    let least = |z: V, h: f64| rim.iter().map(|k| inner([h*k[0], k[1], k[2]], z)).fold(f64::INFINITY, f64::min);
    let (e, x, y): (V, V, V) = ([1.0, 0.0, 0.0], [3.0, 1.0, 2.0], [2.0, 1.0, 0.0]);
    let xm = mat(x);
    let (l1, l2, c1, c2) = frame(x);
    let (j1, j2) = jacobi(xm);
    println!("x = ({}); as a matrix X = {}", f(&x), m(xm));
    let nx = (x[1]*x[1] + x[2]*x[2]).sqrt();
    println!("table: mean variance {:.6}, half the gap {:.6}, covariance {:.6}; |(a, b)| = {:.6}, a^2 + b^2 = {:.6} <= x0^2 = {:.6}: {}",
             (xm[0][0] + xm[1][1])/2.0, (xm[0][0] - xm[1][1])/2.0, xm[0][1], nx, nx*nx, x[0]*x[0], yn(nx <= x[0]));
    println!("eigenvalues by the Jordan frame: {:.6} and {:.6}", l1, l2);
    println!("eigenvalues of X by a Jacobi rotation: {:.6} and {:.6}", j1, j2);
    println!("frame c1 = ({}), c2 = ({})", f(&c1), f(&c2));
    println!("c1 o c1 = c1: {}; c2 o c2 = c2: {}; c1 o c2 = 0: {}; c1 + c2 = e: {}",
             yn(close(&jp(c1, c1), &c1)), yn(close(&jp(c2, c2), &c2)),
             yn(close(&jp(c1, c2), &[0.0; 3])), yn(close(&lin(1.0, c1, 1.0, c2), &e)));
    println!("l1 c1 + l2 c2 = ({})", f(&lin(l1, c1, l2, c2)));
    println!("c1 as a matrix = {}, a projection: {}", m(mat(c1)),
             yn(close(&flat(mmul(mat(c1), mat(c1))), &flat(mat(c1)))));
    let w: V = [0.0, -c1[2], c1[1]];
    let sc: Vec<String> = [c1, c2, w].iter().map(|&v| format!("{:.6}", inner(jp(c1, v), v) / inner(v, v))).collect();
    println!("L(c1) scales c1, c2, (0, {:.6}, {:.6}) by {}", w[1], w[2], sc.join(", "));
    println!("trace: l1 + l2 = {:.6}, 2 x0 = {:.6}, tr X = {:.6}", l1 + l2, 2.0*x[0], xm[0][0] + xm[1][1]);
    println!("det: l1 l2 = {:.6}, x0^2 - a^2 - b^2 = {:.6}, det X = {:.6}",
             l1*l2, x[0].powi(2) - x[1].powi(2) - x[2].powi(2), mdet(xm));
    println!("x o x - 6 x + 4 e = ({})", f(&lin(1.0, lin(1.0, jp(x, x), -6.0, x), 4.0, e)));
    let xinv = lin(1.0/l1, c1, 1.0/l2, c2);
    println!("inverse by the frame: ({}); x o x^-1 = ({})", f(&xinv), f(&jp(x, xinv)));
    println!("X^-1 = {}, matches the frame's inverse: {}", m(minv(xm)), yn(close(&flat(minv(xm)), &flat(mat(xinv)))));
    let half = lin(l1.sqrt(), c1, l2.sqrt(), c2);
    println!("square root by the frame: ({}); as a matrix {}", f(&half), m(mat(half)));
    println!("square root of X by the 2-by-2 formula: {}", m(msqrt(xm)));
    let gy = quad(half, y);
    let g = mmul(mmul(msqrt(xm), mat(y)), msqrt(xm));
    println!("P(x^1/2) e = ({}); P(x^1/2) y for y = ({}) is ({})", f(&quad(half, e)), f(&y), f(&gy));
    println!("X^1/2 Y X^1/2 = {}", m(g));
    println!("det y = {:.6}, det P(x^1/2) y = {:.6} = det x times det y", mdet(mat(y)), mdet(mat(gy)));
    println!("P(x^-1/2) sends x back to ({})", f(&quad(lin(1.0/l1.sqrt(), c1, 1.0/l2.sqrt(), c2), x)));
    let mut grid: Vec<V> = Vec::new();
    for p in -3..4 { for q in -3..4 { for r in -3..4 { grid.push([p as f64, q as f64, r as f64]) } } }
    let by_eig: Vec<V> = grid.iter().copied().filter(|z| z[0] - (z[1]*z[1] + z[2]*z[2]).sqrt() >= 0.0).collect();
    let by_mat: Vec<V> = grid.iter().copied()
        .filter(|&z| mat(z)[0][0] + mat(z)[1][1] >= 0.0 && mdet(mat(z)) >= 0.0).collect();
    let by_dual: Vec<V> = grid.iter().copied().filter(|&z| least(z, 1.0) >= -1e-9).collect();
    println!("grid of {} points; in the cone by eigenvalues {}, by the matrix test {}, by <k, z> >= 0 on the rim {}; same points: {}",
             grid.len(), by_eig.len(), by_mat.len(), by_dual.len(), yn(by_eig == by_mat && by_mat == by_dual));
    println!("least <k, x> on the rim: sampled {:.4}, exact 2 l2 = {:.4}", least(x, 1.0), 2.0*l2);
    let bad: V = [1.0, 1.0, 2.0];
    let (b1, b2, _, _) = frame(bad);
    println!("mistake 1, (1, 1, 2) has positive coordinates: matrix {}, eigenvalues {:.6} and {:.6}, det {:.6}",
             m(mat(bad)), b1, b2, mdet(mat(bad)));
    let naive: V = [1.0/3.0, 1.0, 0.5];
    println!("mistake 2, inverse entry by entry ({}): x o it = ({}), not e", f(&naive), f(&jp(x, naive)));
    let (xy, yx) = (flat(mmul(xm, mat(y))), flat(mmul(mat(y), xm)));
    let sym: Vec<f64> = (0..4).map(|i| (xy[i] + yx[i]) / 2.0).collect();
    let jy = flat(mat(jp(x, y)));
    println!("mistake 3, ordinary product XY = {}; Jordan x o y = {} = (XY + YX)/2: {}",
             m(mmul(xm, mat(y))), m(mat(jp(x, y))), yn(close(&sym, &jy)));
    let jm: M = [[0.0, 1.0], [-1.0, 0.0]];
    println!("not Euclidean: J = {} has J o J = {}, minus the identity", m(jm), m(mmul(jm, jm)));
    let z: V = [1.0, 1.5, 0.0];
    let nd = least(z, 2.0);
    println!("mistake 4, narrow cone x0 >= 2|(a, b)|: least <k, z> for z = ({}) is {:.4}, yet z in the narrow cone: {}",
             f(&z), nd, yn(z[0] >= 2.0*(z[1]*z[1] + z[2]*z[2]).sqrt()));
    let u = [x[1]/5f64.sqrt(), x[2]/5f64.sqrt()];
    println!("figure, slice radius at x0 = 3: 3.000000, at x0 = 1: 1.000000; point ({:.6}, {:.6}); rim along u: ({:.6}, {:.6}) and ({:.6}, {:.6})",
             x[1], x[2], 3.0*u[0], 3.0*u[1], -3.0*u[0], -3.0*u[1]);
    assert!((l1 - j1).abs() < 1e-12 && (l2 - j2).abs() < 1e-12);           // frame against Jacobi
    assert!((l1*l2 - mdet(xm)).abs() < 1e-12 && close(&jp(x, xinv), &e));  // det and inverse, two roads
    assert!(close(&flat(minv(xm)), &flat(mat(xinv))));                     // inverse against the matrix inverse
    let txy = mmul(xm, mat(y));
    assert!((inner(x, y) - txy[0][0] - txy[1][1]).abs() < 1e-12);           // <x, y> = tr XY
    assert!(close(&flat(mat(half)), &flat(msqrt(xm))) && close(&flat(mat(gy)), &flat(g)));
    assert!(by_eig == by_mat && by_mat == by_dual && !by_eig.is_empty());  // self-dual on the grid
    assert!(b2 < 0.0 && nd > 0.0 && !close(&jp(x, naive), &e) && close(&sym, &jy));
    println!("ALL CHECKS PASS");
}

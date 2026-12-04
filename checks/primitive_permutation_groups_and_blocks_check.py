# Primitive permutation groups and blocks -- the check behind the card.
# Standard library only.  A permutation of n points is a tuple p with p[i] the
# image of point i (points 0..n-1 here, printed as 1..n).  Blocks are found
# twice: by testing every subset against every move (road one), and from the
# subgroups that sit between a point stabiliser and the group (road two).
from itertools import combinations, permutations

def mul(p, q):                                # p after q: q acts first
    return tuple(p[q[i]] for i in range(len(q)))

def closure(gens):                            # every product of the generators
    e = tuple(range(len(gens[0])))
    group, todo = {e}, [e]
    while todo:
        g = todo.pop()
        for s in gens:
            h = mul(s, g)
            if h not in group:
                group.add(h)
                todo.append(h)
    return group

def cyc(n, *cycles):                          # build a permutation from 1-based cycles
    p = list(range(n))
    for c in cycles:
        for a, b in zip(c, c[1:] + c[:1]):
            p[a - 1] = b - 1
    return tuple(p)

def even(p):                                  # parity by counting out-of-order pairs
    return sum(p[i] > p[j] for i, j in combinations(range(len(p)), 2)) % 2 == 0

def yn(claim):
    return "yes" if claim else "no"

def show(points):
    return "{" + ", ".join(str(x + 1) for x in sorted(points)) + "}"

def blocks_by_test(G, n):                     # road one: gB = B or gB misses B, for every g
    out = []
    for k in range(2, n):
        for rest in combinations(range(1, n), k - 1):
            B = {0, *rest}
            if all({g[x] for x in B} == B or not ({g[x] for x in B} & B) for g in G):
                out.append(frozenset(B))
    return out

def blocks_by_subgroups(G, n):                # road two: subgroups H with G_0 < H < G
    out, stab = [], {g for g in G if g[0] == 0}
    for k in range(2, n):
        for rest in combinations(range(1, n), k - 1):
            T = {0, *rest}
            H = {g for g in G if g[0] in T}   # union of the cosets of G_0 landing in T
            if all(mul(a, b) in H for a in H for b in H):
                out.append((frozenset(T), len(H), len(stab)))
    return out

def transitive(G, n):
    return {g[0] for g in G} == set(range(n))

def two_transitive(G, n):                     # does (1, 2) reach every ordered pair?
    return len({(g[0], g[1]) for g in G}) == n * (n - 1)

def normal_closures(G):                       # smallest normal subgroup holding each g
    inv = {g: next(h for h in G if mul(g, h) == tuple(range(len(g)))) for g in G}
    return [closure(sorted({mul(mul(x, g), inv[x]) for x in G})) for g in G if g != tuple(range(len(g)))]

def three_cycles(G):
    return [g for g in G if sum(g[i] != i for i in range(len(g))) == 3 and mul(g, mul(g, g)) == tuple(range(len(g)))]

D4 = closure([cyc(4, [1, 2, 3, 4]), cyc(4, [2, 4])])            # the square's corners, in order
S4 = closure([cyc(4, [1, 2, 3, 4]), cyc(4, [1, 2])])
D5 = closure([cyc(5, [1, 2, 3, 4, 5]), cyc(5, [2, 5], [3, 4])])  # the pentagon's corners
J = closure([cyc(5, [1, 2, 3, 4, 5]), cyc(5, [1, 2, 3])])       # Jordan's example
W = closure([cyc(6, [1, 2, 3]), cyc(6, [1, 2]), cyc(6, [1, 4], [2, 5], [3, 6])])
groups = [("D4 on the square", D4, 4), ("S4", S4, 4), ("D5 on the pentagon", D5, 5),
          ("<(1 2 3 4 5), (1 2 3)>", J, 5), ("S3 wr S2", W, 6)]

print("group                    | order | transitive | 2-transitive | blocks with 1 | primitive")
verdict = {}
for name, G, n in groups:
    road1 = blocks_by_test(G, n)
    road2 = blocks_by_subgroups(G, n)
    assert sorted(map(sorted, road1)) == sorted(sorted(T) for T, _, _ in road2)  # two roads agree
    for T, h, s in road2:                     # |B| = [G_B : G_1], G_B = the moves carrying B onto itself
        GB = {g for g in G if {g[x] for x in T} == T}
        assert GB == {g for g in G if g[0] in T} and len(GB) == len(T) * s
    verdict[name] = transitive(G, n) and not road1
    print(f"{name:24} | {len(G):5} | {yn(transitive(G, n)):10} | {yn(two_transitive(G, n)):12} | "
          f"{', '.join(show(B) for B in road1) or 'none':13} | {yn(verdict[name])}")
    for T, h, s in road2:
        print(f"  block {show(T)} <-> subgroup of order {h} over the stabiliser's {s}: index {h // s}")

sys4 = sorted({frozenset(g[x] for x in (0, 2)) for g in D4}, key=sorted)
print("D4's block system, the orbit of {1, 3}:", ", ".join(show(B) for B in sys4))
st1, stB = len({g for g in D4 if g[0] == 0}), len({g for g in D4 if {g[0], g[2]} == {0, 2}})
print("in D4: stabiliser of corner 1 has", st1, "members; stabiliser of the block {1, 3} has", stB)
r2 = closure([cyc(4, [1, 3], [2, 4])])
print("D4's normal subgroup {e, (1 3)(2 4)}: orbits", ", ".join(show({g[x] for g in r2}) for x in (0, 1)))
for name, G, n in groups[1:4]:
    sizes = sorted({len(N) for N in normal_closures(G)})
    print(f"{name}: normal closures of size {sizes}, all transitive: "
          f"{yn(all(transitive(N, n) for N in normal_closures(G)))}")
    assert all(transitive(N, n) for N in normal_closures(G))       # primitive => normal is transitive

A5 = {p for p in permutations(range(5)) if even(p)}
print("Jordan: <(1 2 3 4 5), (1 2 3)> has", len(J), "members; all even:", yn(all(even(g) for g in J)),
      "| even shuffles of 5:", len(A5), "| equal:", yn(J == A5))
share1 = closure([cyc(5, [1, 2, 3]), cyc(5, [3, 4, 5])])
share2 = closure([cyc(5, [1, 2, 3]), cyc(5, [2, 3, 4])])
print("two 3-cycles sharing one point generate", len(share1), "| sharing two points:", len(share2))
quintic = closure([cyc(5, [1, 2, 3, 4, 5]), cyc(5, [1, 2])])
all5 = len(list(permutations(range(5))))
A6 = sum(even(p) for p in permutations(range(6)))
print("5-cycle and a swap (primitive, prime degree) generate", len(quintic), "| all shuffles of 5:", all5)
print("drop primitive, S3 wr S2: has (1 2 3):", yn(cyc(6, [1, 2, 3]) in W), "| order", len(W),
      "against A6's", A6, "| holds (1 2 4):", yn(cyc(6, [1, 2, 4]) in W))
print("drop the 3-cycle, D5: primitive", yn(verdict["D5 on the pentagon"]), "| 3-cycles",
      len(three_cycles(D5)), "| order", len(D5), "against", len(A5))
C3 = closure([cyc(5, [1, 2, 3])])
print("drop transitive, <(1 2 3)> on 5 points: transitive", yn(transitive(C3, 5)), "| order", len(C3))
assert len(D4) == 8 and len(D5) == 10 and len(S4) == 24 and len(W) == 72 and (st1, stB) == (2, 4)  # orders against counts
assert J == A5 and len(share1) == 60 and len(share2) == 12 and len(quintic) == all5
assert [verdict[k] for k, _, _ in groups] == [False, True, True, True, False]
assert [two_transitive(G, n) for _, G, n in groups] == [False, True, False, True, False]
assert not three_cycles(D5) and cyc(6, [1, 2, 4]) not in W and not transitive(C3, 5)
print("ALL CHECKS PASS")

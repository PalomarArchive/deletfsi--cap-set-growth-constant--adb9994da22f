# Reweighting the two obstructions

The row alphabet, A/B convention, boundary holes, cone filling and matrix checker are inherited from the [reference construction](../../NOTICE.md). The change here is the choice of walks admitted by the two score tests. The argument below uses the same sign convention for both tests. In the Lean file the second score and its head threshold are negated to fit the inherited upper-window predicate.

## 1. Classify a row

Number bits from zero, least significant first. For a row $r$ put $i=b_0$, $j=1-b_1$, $h=1-b_4$ and let $m$ count marked bits in positions $2,3,5,6,7$. The A transition is $i\to j$, the B transition is $1-j\to1-i$. Exclude row 236 temporarily. In lexicographic order the possible $(i,j,m,h)$ are

| Class | Tuple | $P$ | $Q$ | $D=i-j$ |
|---|---|---:|---:|---:|
| 0 | (0,0,0,0) | −2 | 0 | 0 |
| 1 | (0,0,3,1) | −2 | 2 | 0 |
| 2 | (0,1,3,0) | 1 | 1 | −1 |
| 3 | (1,0,2,1) | 1 | 1 | 1 |
| 4 | (1,1,2,0) | 4 | 0 | 0 |
| 5 | (1,1,4,1) | 4 | −2 | 0 |

Here $P=3(i+j)-2$ and $Q=|i-j|-2h(i+j-1)$. A closed walk uses 14 A transitions followed by 14 B transitions. The first step supplies the scalar output hole and the last supplies the seven-dimensional recursion hole, leaving $28\cdot36-1-7=1000$ dimensions per level.

## 2. Use the A-block boundary

The sum of $D$ on the A block equals the starting port minus the port at the switch. A full-cycle potential difference would vanish. Using just the A block permits a change to the weight of switch configurations. For a locked triple, the sum of $D$ over the three rows is zero at each A step because the source and target sums agree.

Choose the following rules, listed in class order. A path containing row 236 is admitted outright. Otherwise both total scores must reach their respective thresholds for the first row.

| Test | A score | B score | First-row thresholds |
|---|---|---|---|
| 1 | $4P-2D$ | $3Q$ | (2, 2, −4, 3, −3, −3) |
| 2 | $3Q-4D$ | $4P$ | (13, 8, 1, 1, −6, −1) |

For test 1 the possible locked triples on an A step have sorted classes 004, 114, 115 or 123. Their threshold sums are all 1. For test 2 the classes are 044, 145, 155 or 235. Their threshold sums are 1, 1, 6 and 1. On B the roles swap. Every applicable local triple has total score at most zero, and no locked triple contains 236. Thus if three paths form a locked triple, the sum of their scores must be both nonpositive and strictly positive. Propagation to one of the locked cases, local tests and synchronization are proved in [Gadget28Sync.lean](CapSetLowerBound/Gadget28Sync.lean).

## 3. Find the rule

[search.py](search.py) keeps a joint histogram of three additive statistics on the 26 interior steps, indexed by ports. For each test it enumerates small primitive integer coefficients $(p,q,g)$ for $pP,qQ,gD$. It weights the lost entries of the transfer matrix by a fixed approximation to the left and right Perron vectors. For fixed coefficients, loss is monotone in each head threshold. As an example, test 1 requires $2h_0+h_4\ge1$, $2h_1+h_4\ge1$, $2h_1+h_5\ge1$, $h_1+h_2+h_3\ge1$. Fixing $h_0,h_1$ reduces the rest to two substitutions and a one-dimensional minimum. The code measures the first-row port correction separately and adds it back to both sides of the threshold inequality.

This is a bounded search with a heuristic objective. No optimality claim is made. Run `python3 search.py` with NumPy (tested with 2.3.5). Run `python3 discover.py` with the standard library to reconstruct the four witnesses. Neither program is trusted by the theorem.

## 4. Certify the growth rate

[Solution.lean](Solution.lean) uses the inherited 64-bit fixed-point interval checker with exact natural numbers. The main matrix is bounded below by all walks minus the two sets of rejected live walks. An intersection can be subtracted twice, giving a valid lower bound. Two tilted matrices bound the tails outside the filling cone. The proof verifies the eight loss matrices as separate equalities to reduce peak memory. Each certificate is recombined with `bootstrapStep_sound`. The starting inequality $2<\Lambda$ comes from the nine-point paraboloid. Every later input is strictly below the preceding conclusion.

| Stage | Input | Certified lower bound |
|---:|---:|---:|
| 1 | 2 | 2.22933401760 |
| 2 | 2.22933401759 | 2.22967528141 |
| 3 | 2.22967528140 | 2.22967576524 |
| 4 | 2.22967576523 | 2.22967576593 |

[Growth.lean](Growth.lean) proves convergence. For any positive $z$ below the supremum, product padding gives $r_3(n)\ge z^n/L_z$ with a fixed positive $L_z$. For any $0<x<z$, eventually $(z/x)^n>L_z$, hence the roots eventually exceed $x$. The supremum is already an upper bound on every positive-dimensional root.

## 5. Cross-check

[verify.py](verify.py) computes the cone inequalities as exact fractions, then works backwards over the 28 transitions with integer rounding on a $10^{-26}$ grid. It bounds the unrestricted matrix downwards and each rejected-walk matrix upwards. It checks determinants on both sides of the Perron threshold and checks the supplied positive vectors. Its three negative controls change the target to 2.30, invalidate a filling price, and distort one eigenvector. The program also checks the 19,683 ordered row triples and compares every certificate field with its Lean literal.

The reverse implementation shares the mathematical model and input data with the formal proof. It is a computational cross-check by the same project. The [timestamped replay](verification.txt) records UTC clock readings, per-module source hashes, exit codes and the kernel axiom report. These timestamps are machine records without an external timestamping authority.

# A four-pivot window for the cap set constant

The new ingredient in v2 is a matching on the subsets of 10 positions. It raises the uniform acceptance guarantee for a ternary word with one zero from $0.313235968350$ to $0.313456390457$. The 28-step score tests are unchanged. All four bootstrap witnesses are recomputed. The resulting theorem gives $\Lambda\ge 2.22967738323$.

## Selecting an extra pivot

For a binary matrix with $s$ data columns and an extra column, let $P$ be the set of pivot rows of the data. A match predicts the new pivot introduced by the extra column. When $s\ge3$, skip the first $\max(0,s-4)$ pivots. Start just after the last skipped pivot, or at the beginning if none is skipped. Read a window of 10 positions as a bit mask $H$. Each entry $(H,t)$ selects a missing position $t$ and associates $H$ with $U(H)=H\cup\{t\}$. An out-of-range prediction is rejected.

The [table](pivot.json) has 386 entries. Lower masks and upper masks are each distinct. Put an arc $H\to K$ when $K\ne H$ is a codimension-one face of $U(H)$ in the table. There is no directed triangle. These conditions exclude the local collisions and six-cycles used in the synchronization argument. [WindowDPAndMatching.lean](CapSetLowerBound/WindowDPAndMatching.lean) proves the lifted statements, including the agreement of the starting positions. Its four-bit lookup index is proved extensionally equal to the list, including missing keys.

### Search and counting

[search_pivot.py](search_pivot.py) treats each rank separately. A binary variable selects an incidence $(H,H\cup\{t\})$. Each endpoint can be used at most once. Whenever a candidate contains a directed triangle, the three corresponding variables are constrained to sum to at most two. The objective weights each incidence by its exact acceptance count at $m=4$. Incidences of different ranks cannot share a lower endpoint, share an upper endpoint or lie on the same directed cycle. Feasibility and the resulting counts suffice for the proof. No optimality guarantee from the solver is used.

For the count, scan the rows and let $r$ be the remaining data rank, initially $m$. A pivot has $(2^r-1)2^{m+1-r}$ choices and reduces $r$ by one. Prior to the first extra pivot, a non-pivot has two possible outcomes of $2^{m-r}$ choices each. Once the extra pivot is fixed it has $2^{m+1-r}$ choices. The last step accepts exactly when the mask predicts the recorded extra pivot.

| Remaining rank $m$ | Accepted matrices | All matrices | Rate |
|---:|---:|---:|---:|
| 3 | 367422078976 | $2^{40}$ | $350401/1048576$ |
| 4 | 364305053745152 | $2^{50}$ | $11117707939/34359738368$ |

### Why the uniform estimate holds

For $b\ge144$ and $1\le s\le (b-1)/2$, [PreAcceptSoundAndEta.lean](CapSetLowerBound/PreAcceptSoundAndEta.lean) treats the four ranges separately. The one-pivot case gives $1/3$. The two-pivot case retains the six-position rule and gives at least $10199/28672-4/2^{138}$. When $s=3$ the window starts at zero and the lower bound is $350401/1048576-8/2^{134}$. For $s\ge4$ the prefix argument gives

$$
\frac{R_4(1-2^{-5})}{1-2^{-(s+1)}}-\frac{2^s}{2^{b-10}}
\ \ge\ \frac{344648946109}{1099511627776}-2^{-63}
\ \ge\ \frac{313456390457}{10^{12}}.
$$

Here $R_4$ is the last rate in the table. The bound uses $b-s\ge73$. The full pointwise one-zero conclusion follows by binary change of basis and the inherited duality argument. The parameter is also changed in both directions of the fixed-point interval calculation. This is a local acceptance probability. The growth bound follows only after the filling, spectral and bootstrap arguments below.

### Reproduce the pivot search

Run `python3 search_pivot.py 4 10 > candidate.json` with NumPy 2.3.5 and SciPy 1.17.0. Solver tie breaking or time limits can give different tables. The checked proof uses the exact table in this directory. Verifying that table, including the independent forward count and the reverse walk calculation, requires only Python's standard library and the pinned Lean project. [verify_tables.py](verify_tables.py) also enumerates all 262,144 six-position matrices and checks all 1024 entries of the new packed index.

## The inherited 28-step scoring rule

The row alphabet, A/B convention, boundary holes, cone filling and matrix checker are inherited from the [reference construction](../../NOTICE.md). Version 1 changed the choice of walks admitted by the two score tests. Version 2 retains those tests. The argument below uses the same sign convention for both tests. In the Lean file the second score and its head threshold are negated to fit the inherited upper-window predicate.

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

## 3. Reproduce the v1 score search

[search.py](search.py) keeps a joint histogram of three additive statistics on the 26 interior steps, indexed by ports. For each test it enumerates small primitive integer coefficients $(p,q,g)$ for $pP,qQ,gD$. It weights the lost entries of the transfer matrix by a fixed approximation to the left and right Perron vectors. For fixed coefficients, loss is monotone in each head threshold. As an example, test 1 requires $2h_0+h_4\ge1$, $2h_1+h_4\ge1$, $2h_1+h_5\ge1$, $h_1+h_2+h_3\ge1$. Fixing $h_0,h_1$ reduces the rest to two substitutions and a one-dimensional minimum. The code measures the first-row port correction separately and adds it back to both sides of the threshold inequality.

This is a bounded search with a heuristic objective. No optimality claim is made. Run `python3 search.py` with NumPy (tested with 2.3.5). Run `python3 discover.py` with the standard library to reconstruct the four witnesses. Neither program is trusted by the theorem.

## 4. Certify the growth rate

[Solution.lean](Solution.lean) uses the inherited 64-bit fixed-point interval checker with exact natural numbers. The main matrix is bounded below by all walks minus the two sets of rejected live walks. An intersection can be subtracted twice, giving a valid lower bound. Two tilted matrices bound the tails outside the filling cone. The proof verifies the eight loss matrices as separate equalities to reduce peak memory. Each certificate is recombined with `bootstrapStep_sound`. The starting inequality $2<\Lambda$ comes from the nine-point paraboloid. Every later input is strictly below the preceding conclusion.

| Stage | Input | Certified lower bound |
|---:|---:|---:|
| 1 | 2 | 2.22933563097 |
| 2 | 2.22933563096 | 2.22967689870 |
| 3 | 2.22967689869 | 2.22967738254 |
| 4 | 2.22967738253 | 2.22967738323 |

[Growth.lean](Growth.lean) proves convergence. For any positive $z$ below the supremum, product padding gives $r_3(n)\ge z^n/L_z$ with a fixed positive $L_z$. For any $0<x<z$, eventually $(z/x)^n>L_z$, hence the roots eventually exceed $x$. The supremum is already an upper bound on every positive-dimensional root.

## 5. Cross-check

[verify.py](verify.py) computes the cone inequalities as exact fractions, then works backwards over the 28 transitions with integer rounding on a $10^{-26}$ grid. It bounds the unrestricted matrix downwards and each rejected-walk matrix upwards. It checks determinants on both sides of the Perron threshold and checks the supplied positive vectors. Three spectral and cone negative controls change the target to 2.30, invalidate a filling price, and distort one eigenvector. It also rejects three malformed pivot tables, checks the 19,683 ordered row triples and compares every certificate field with its Lean literal.

The reverse implementation shares the mathematical model and input data with the formal proof. It is a computational cross-check by the same project. The [timestamped replay](verification.txt) records UTC clock readings, per-module source hashes, exit codes and the kernel axiom report. These timestamps are machine records without an external timestamping authority.

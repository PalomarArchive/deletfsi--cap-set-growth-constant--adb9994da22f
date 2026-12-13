# Cap set growth constant

**v2 · Lean 4.36.0 · $\Lambda \ge 2.22967738323$**

Let $r_3(n)$ be the largest size of a subset of $\mathbb F_3^n$ in which $a+b+c=0$ implies $a=b=c$. The [v2 theorem](versions/v2/Solution.lean) proves

$$
\Lambda=\lim_{n\to\infty}r_3(n)^{1/n}
=\sup_{n\ge1}r_3(n)^{1/n}
\ \ge\ \frac{222967738323}{10^{11}}
\ >\ \frac{222967576593}{10^{11}}.
$$

The gain over [v1](https://github.com/deletfsi/cap-set-growth-constant/tree/9ec6ab64b0dc072205dbf4f0bcfd67527def1a12/versions/v1) is exactly $161730/10^{11}=0.00000161730$. The gain over the [reference theorem](https://github.com/math-optimization-problems/c4a-cap-set-constant/blob/97f60ca091d9f6f9d5df9c82771bfe30b957b50b/lower-bound-lean/CapSetLowerBound/BootstrapCertsAndMain.lean#L583-L585), which proves $\Lambda\ge 2.22967366751$, is $0.00000371572$. These comparisons are pinned to specific commits. No claim of global priority or independent peer review is made.

### What changed in v2

We changed how a binary pivot pattern predicts an extra pivot. A matching on 10 positions with 386 entries replaces the seven-position table. Its correctness and exact counts raise the uniform acceptance guarantee for words with one zero from $0.313235968350$ to $0.313456390457$. The 28-step synchronizer and its two v1 score tests stay fixed. Four new rational certificates carry the improvement to the growth constant.

[Mathematical details](versions/v2/METHOD.md) · [Matching table](versions/v2/pivot.json) · [Search](versions/v2/search_pivot.py) · [Certificates](versions/v2/certificate.json) · [Axiom audit](versions/v2/Audit.lean)

### Reproduce v2

Use the [pinned toolchain](versions/v2/lean-toolchain), Git, Python 3.11 or newer, and the mathlib cache. Start at the repository root.

```bash
sha256sum -c SHA256SUMS
cd versions/v2
python3 verify_tables.py
python3 verify.py
lake exe cache get $(awk '/^public import Mathlib\./ {print $3}' CapSetLowerBound/*.lean | sort -u)
lake env python3 replay.py
```

The replay compiles all 25 local Lean modules into a fresh directory. It requires exactly `propext`, `Classical.choice` and `Quot.sound` for each of `C4aCapSet.lower_v2`, `C4aCapSet.growth_v2` and `C4aCapSet.strict_v2`. The first theorem gives the displayed weak inequality. The second includes convergence and comparison to v1. The third proves $\Lambda>2.22967738322$. Python independently checks the finite data using integer counts, fractions and directed rounding. Lean uses no external optimization result as an assumption.

### Versions

| Version | Certified lower bound | Proof and method | Verification |
| --- | ---: | --- | --- |
| [v2](versions/v2/) | 2.22967738323 | [Method](versions/v2/METHOD.md) · [Lean](versions/v2/Solution.lean) | [UTC replay](versions/v2/verification.txt) · [Provenance](versions/v2/provenance.json) |
| [v1](versions/v1/) | 2.22967576593 | [Method](versions/v1/METHOD.md) · [Lean](versions/v1/Solution.lean) · [Search](versions/v1/search.py) | [UTC replay](versions/v1/verification.txt) · [Provenance](versions/v1/provenance.json) |

New certified improvements belong in successive version directories. Each entry retains its proof, parameters and verification record.

### Sources and license

- ZeHua Lu, [arXiv:2611.30110](https://arxiv.org/abs/2611.30110), for the two-color recursion, cone filling and spectral framework.
- [math-optimization-problems/c4a-cap-set-constant](https://github.com/math-optimization-problems/c4a-cap-set-constant/tree/ed2d37c4b7e28f88e3c1242acb6db4d3c2bd34d4/lower-bound-lean), for the 28-step gadget and the underlying Lean formalization. See [NOTICE](NOTICE.md) for attribution and the exact changes.
- [Optimization Problems, constant 4a](https://teorth.github.io/optimizationproblems/constants/4a.html), for background.

Prepared with AI assistance. Distributed under [CC BY-NC-SA 4.0](LICENSE).

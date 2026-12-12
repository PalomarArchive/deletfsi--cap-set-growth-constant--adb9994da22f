# Cap set growth constant

**v1 · Lean 4.36.0 · $\Lambda \ge 2.22967576593$**

Let $r_3(n)$ be the largest size of a subset of $\mathbb F_3^n$ in which $a+b+c=0$ implies $a=b=c$. The [formal theorem](versions/v1/Solution.lean) proves

$$
\Lambda=\lim_{n\to\infty}r_3(n)^{1/n}
=\sup_{n\ge1}r_3(n)^{1/n}
\ \ge\ \frac{222967576593}{10^{11}}
\ >\ \frac{222967366751}{10^{11}}.
$$

The last fraction is the stronger intermediate bound in the [reference proof at ed2d37c](https://github.com/math-optimization-problems/c4a-cap-set-constant/blob/ed2d37c4b7e28f88e3c1242acb6db4d3c2bd34d4/lower-bound-lean/Solution.lean). The exact gain is $209842/10^{11}=0.00000209842$. This is a comparison with a pinned result. No claim of global priority or independent peer review is made.

### What changed

We retained the 28-step closed walk, the slot alphabets, and the filling and spectral arguments of the reference development. A bounded search optimized the two score tests separately. It assigns different weights to the two types of local obstruction and adds a port difference only on the A block. That difference telescopes to a boundary term. Changing the boundary term changes which walks survive, while each forbidden local triple still has a nonpositive total score.

The new rule, four rational certificates, the exact comparison and the convergence of the full sequence are checked in Lean. A separate Python implementation checks the finite certificates in reverse order of traversal using directed integer rounding.

### Reproduce v1

Use the [pinned toolchain](versions/v1/lean-toolchain), Git, Python 3.11 or newer and the mathlib cache. Run from the repository root.

```bash
sha256sum -c SHA256SUMS
cd versions/v1
python3 verify.py
lake exe cache get $(awk '/^public import Mathlib\./ {print $3}' CapSetLowerBound/*.lean | sort -u)
lake env python3 replay.py
```

The full replay builds 25 local modules in a fresh output directory, one at a time. It fails unless the axiom lists of `C4aCapSet.growth_v1` and `C4aCapSet.strict_v1` contain exactly `propext`, `Classical.choice` and `Quot.sound`. The more precise bound is a weak inequality. The separate strict theorem proves $\Lambda>2.2296757659$.

### Versions

| Version | Certified lower bound | Proof and discovery | Verification |
| --- | ---: | --- | --- |
| [v1](versions/v1/) | 2.22967576593 | [Method](versions/v1/METHOD.md) · [Lean](versions/v1/Solution.lean) · [Search](versions/v1/search.py) | [UTC replay](versions/v1/verification.txt) · [Provenance](versions/v1/provenance.json) |

New certified improvements belong in successive version directories. Each entry retains its proof, parameters and verification record.

### Sources and license

- ZeHua Lu, [arXiv:2611.30110](https://arxiv.org/abs/2611.30110), for the two-color recursion, cone filling and spectral framework.
- [math-optimization-problems/c4a-cap-set-constant](https://github.com/math-optimization-problems/c4a-cap-set-constant/tree/ed2d37c4b7e28f88e3c1242acb6db4d3c2bd34d4/lower-bound-lean), for the 28-step gadget and the underlying Lean formalization. See [NOTICE](NOTICE.md) for attribution and the exact changes.
- [Optimization Problems, constant 4a](https://teorth.github.io/optimizationproblems/constants/4a.html), for background.

Prepared with AI assistance. Distributed under [CC BY-NC-SA 4.0](LICENSE).

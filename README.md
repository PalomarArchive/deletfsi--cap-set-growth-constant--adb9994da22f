# A lower bound of 2.22967738323 on the cap set growth constant via a ten-position pivot matching

WU ([deletfsi](https://github.com/deletfsi))

Let r(n) be the largest size of a subset of the n-dimensional vector space over the field of three elements in which every zero-sum triple is diagonal. The sequence r(n)^(1/n) converges to its supremum over positive dimensions. Its limit is at least 2.22967738323, strictly improving the earlier lower bound 2.22967576593.

A matching on ten pivot positions selects 386 extensions. The proof checks the matching, rules out forbidden cycles and bounds the probability of accepting a word with one zero. Four bootstrap steps based on a reweighted 28-step walk transfer the finite count to an exponential lower bound. Product padding gives convergence over all dimensions.

The [source release](https://github.com/deletfsi/cap-set-growth-constant/tree/31f13067357a8e237af064b931f5fd94bdba61dc/versions/v2) includes the [construction](https://github.com/deletfsi/cap-set-growth-constant/tree/31f13067357a8e237af064b931f5fd94bdba61dc/versions/v2/METHOD.md) and separate certificate checks. The development adapts the [28-step formalization](https://github.com/math-optimization-problems/c4a-cap-set-constant/tree/ed2d37c4b7e28f88e3c1242acb6db4d3c2bd34d4/lower-bound-lean) and uses the two-colour construction of [ZeHua Lu](https://arxiv.org/abs/2611.30110) as described in the notice. The problem is [constant 4a](https://teorth.github.io/optimizationproblems/constants/4a.html).

## Scope and verification

The primary result is growth_v2. The old_bound declarations give weaker numerical consequences by transitivity. They do not reproduce earlier versions of the construction. The exact growth constant and optimality of the search remain open.

The [statement](Challenge.lean) imports only Mathlib modules. Its deliberate proof holes specify the tasks for Comparator. The [proof](Solution.lean) uses the included Lean sources. [Comparator](comparator.json) checks `C4aCapSet.growth_v2`, `C4aCapSet.old_bound_v1`. Its only permitted axioms are `propext`, `Quot.sound` and `Classical.choice`.

With Lean 4.36.0 and the committed dependency manifest, run the following from the project root.

```sh
lake exe cache get $(git grep -h '^public import Mathlib[.]' -- '*.lean' | awk '{print $3}' | sort -u)
lake build Challenge Solution
lake comparator --config comparator.json
```

The GitHub workflow calls the full Palomar mechanical preflight on the exact branch commit. A successful run is distinct from a public registration. This branch is a standalone verification snapshot. It is not intended to be merged into the multiversion release tree.

## Provenance

The original release includes a Lean axiom audit and numerical replay. No independent human review of this comparison snapshot is claimed.

WU used OpenAI Codex in the research, formalization, checks, and presentation. See [metadata](formalization.yaml) and [credit and licensing](NOTICE.md). The project license is [CC-BY-NC-SA-4.0](LICENSE). Upstream rights and notices are preserved.

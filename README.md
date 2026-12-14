# Reweighted 28-step walks give a cap set growth lower bound of 2.22967576593

WU ([deletfsi](https://github.com/deletfsi))

Let r(n) be the largest size of a subset of the n-dimensional vector space over the field of three elements in which every zero-sum triple is diagonal. The sequence r(n)^(1/n) converges to its supremum over positive dimensions. This limit is at least 2.22967576593, strictly above the comparison value 2.22967366751.

For the original 28-step walk, two tests use the port difference on the first 14 transitions to adjust the scores. The proof checks eight loss matrices in four stages. The soundness theorem turns each certificate into a bound that supplies the input to the next stage. Product padding identifies the supremum with the limit over all dimensions.

The [method and certificate](https://github.com/deletfsi/cap-set-growth-constant/tree/9ec6ab64b0dc072205dbf4f0bcfd67527def1a12/versions/v1/METHOD.md) belong to the [v1 release](https://github.com/deletfsi/cap-set-growth-constant/tree/9ec6ab64b0dc072205dbf4f0bcfd67527def1a12/versions/v1). The [proof](Solution.lean) uses the original construction, including the propagation, synchronization and filling arguments. The precise upstream changes are listed in [NOTICE.md](NOTICE.md).

## Scope and verification

This verification addresses the v1 construction and its growth theorem. It makes no assertion of optimality and uses no later WU bound.

The [statement](Challenge.lean) imports only Mathlib modules. Its deliberate proof holes specify the tasks for Comparator. The [proof](Solution.lean) uses the included Lean sources. [Comparator](cap-v1.json) checks `C4aCapSet.growth_v1`. Its only permitted axioms are `propext`, `Quot.sound` and `Classical.choice`.

With Lean 4.36.0 and the committed dependency manifest, run the following from the project root.

```sh
lake exe cache get $(git grep -h '^public import Mathlib[.]' -- '*.lean' | awk '{print $3}' | sort -u)
lake build Challenge Solution
lake comparator --config cap-v1.json
```

The GitHub workflow calls the full Palomar mechanical preflight on the exact branch commit. A successful run is distinct from a public registration. This branch is a standalone verification snapshot. It is not intended to be merged into the multiversion release tree.

## Provenance

The original v1 release has a numerical replay by A. Canli and an automated Lean replay by Will Kirschenman. See https://github.com/teorth/optimizationproblems/pull/737#issuecomment-7657300007 and https://github.com/teorth/optimizationproblems/pull/737#issuecomment-7679431957. The reports describe different checks. No human review of this comparison snapshot is claimed.

WU used OpenAI Codex in the research, formalization, checks, and presentation. See [metadata](formalization.yaml) and [credit and licensing](NOTICE.md). The project license is [CC-BY-NC-SA-4.0](LICENSE). Upstream rights and notices are preserved.

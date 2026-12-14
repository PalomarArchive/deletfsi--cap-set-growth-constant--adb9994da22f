# WU verification snapshot of version 1

The branch moves the original v1 Lean development to the root, retains the v1 proof unchanged and supplies an independent statement and comparison configuration. The notice below describes the original release.

# Attribution and changes

The Lean development adapts *Cap Set Constant Lower Bound (C_4a)* by the contributors to [math-optimization-problems/c4a-cap-set-constant](https://github.com/math-optimization-problems/c4a-cap-set-constant), commit [ed2d37c4b7e28f88e3c1242acb6db4d3c2bd34d4](https://github.com/math-optimization-problems/c4a-cap-set-constant/commit/ed2d37c4b7e28f88e3c1242acb6db4d3c2bd34d4), published under [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/). The [license](LICENSE) is reproduced from that commit. The upstream authors retain their rights. No endorsement is implied.

The source directory was [lower-bound-lean](https://github.com/math-optimization-problems/c4a-cap-set-constant/tree/ed2d37c4b7e28f88e3c1242acb6db4d3c2bd34d4/lower-bound-lean). In v1, 20 files under `CapSetLowerBound/` are unchanged. Two modules have been modified.

- `Gadget28Sync.lean` replaces the local step scores and head functions with six-class tables. The triple test and synchronization argument are inherited.
- `BootstrapCertsAndMain.lean` retains the checker and its soundness proof. The old numeric instances and conclusion have been removed.

`Solution.lean` gives new witnesses, eight kernel-checked loss matrices, the resulting inequalities and the final comparison. `Growth.lean` connects the supremum with the ordinary limit. The project configuration uses the earlier dependency revisions and updates the package name in the lockfile. The original challenge template is outside the proof and is omitted.

The Python discovery and replay code, method note, and verification records accompany the new proof. The original work and this adaptation used AI assistance. The entire adaptation is available under the same license. The material is provided without warranty.

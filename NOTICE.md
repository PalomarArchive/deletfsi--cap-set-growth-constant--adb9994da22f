# Verification snapshot

The original notice below describes the source release. This branch collects the proof modules at the root, adds an independent statement, and deduces earlier numerical bounds as corollaries. The source release retains the search and separate numerical checks.

# Attribution and changes

The Lean development adapts *Cap Set Constant Lower Bound (C_4a)* by the contributors to [math-optimization-problems/c4a-cap-set-constant](https://github.com/math-optimization-problems/c4a-cap-set-constant), commit [ed2d37c4b7e28f88e3c1242acb6db4d3c2bd34d4](https://github.com/math-optimization-problems/c4a-cap-set-constant/commit/ed2d37c4b7e28f88e3c1242acb6db4d3c2bd34d4), published under [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/). The [license](LICENSE) is reproduced from that commit. The upstream authors retain their rights. No endorsement is implied.

The source directory was [lower-bound-lean](https://github.com/math-optimization-problems/c4a-cap-set-constant/tree/ed2d37c4b7e28f88e3c1242acb6db4d3c2bd34d4/lower-bound-lean). In v1, 20 files under `CapSetLowerBound/` are unchanged. Two modules have been modified.

- `Gadget28Sync.lean` replaces the local step scores and head functions with six-class tables. The triple test and synchronization argument are inherited.
- `BootstrapCertsAndMain.lean` retains the checker and its soundness proof. The old numeric instances and conclusion have been removed.

`Solution.lean` gives new witnesses, eight kernel-checked loss matrices, the resulting inequalities and the final comparison. `Growth.lean` connects the supremum with the ordinary limit. The project configuration uses the earlier dependency revisions and updates the package name in the lockfile. The original challenge template is outside the proof and is omitted.

The Python discovery and replay code, method note, and verification records accompany the new proof. The original work and this adaptation used AI assistance. The entire adaptation is available under the same license. The material is provided without warranty.

## Version 2

Version 2 adapts [v1](https://github.com/deletfsi/cap-set-growth-constant/tree/9ec6ab64b0dc072205dbf4f0bcfd67527def1a12/versions/v1), under the same CC BY-NC-SA 4.0 license. The inherited formalization and the changes listed for v1 remain in effect. Relative to v1, 18 of 22 modules in `CapSetLowerBound/` are byte-identical. The four changes are as follows.

- `WindowDPAndMatching.lean` introduces the matching on 10 positions, proves equality of the packed lookup and the list, checks the counts at two ranks, and adapts the prefix and synchronization proofs.
- `PreAcceptSoundAndEta.lean` uses the new window, distinguishes the three-pivot case, and proves the larger uniform acceptance bound.
- `BinGLFullRankAndS1.lean` sets that parameter in the mathematical statement.
- `WeightsAndStepMatrix.lean` updates the corresponding two-sided fixed-point bounds.

The version includes its own search, numerical witnesses, independent verification programs, theorem, audit and verification record. The v1 scoring method and convergence proof remain unchanged. The comparison with the more recent reference commit is numerical. The source attribution above still identifies the original adaptation.

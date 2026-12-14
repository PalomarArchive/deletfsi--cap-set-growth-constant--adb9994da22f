module

public import Growth
public import CapSetLowerBound.BootstrapCertsAndMain

/-!
# Growth bound from a ten-position pivot window and a reweighted 28-step synchronizer
The four certificates are verified by kernel reduction.
The inherited checker and step theorem are credited in the repository README.
-/

@[expose] public section
namespace C4aCapSet
open Filter Topology

def stage1 : StepCert :=
  { zn := 2, zd := 1
    sn := 5017477770817, sd := 5000000000000
    vn := 5006839297017, vd := 5000000000000
    pn := 2514210051581, pd := 2500000000000
    qn := 10048092482647, qd := 10000000000000
    v00 := 1000000000000, v01 := 894365635312
    vm0 := 1000000000000, vm1 := 616935735071
    vp0 := 1000000000000, vp1 := 949735715945
    tn := 222933563097, td := 100000000000 }

theorem stage1_loss1 :
    computeKBad1DUp
      (fmulUp (48 * fpScale + 2 * fmulUp (12 * fpScale + 44 * ratUp stage1.sn stage1.sd) (ratUp stage1.vn stage1.vd)) (ratUp stage1.pn stage1.pd))
      (128 * ratUp stage1.qn stage1.qd)
      sc0_S1 scA_S1 scB_S1 (fun s => decide (s < 0)) =
      ⟨68029837472536062, 116916831043058064, 101473835274888149, 165357098934201071⟩ := by decide +kernel

theorem stage1_loss2 :
    computeKBad1DUp
      (fmulUp (48 * fpScale + 2 * fmulUp (12 * fpScale + 44 * ratUp stage1.sn stage1.sd) (ratUp stage1.vn stage1.vd)) (ratUp stage1.pn stage1.pd))
      (128 * ratUp stage1.qn stage1.qd)
      sc0_S2 scA_S2 scB_S2 (fun s => decide (0 < s)) =
      ⟨110396957547886948, 139091407886363057, 99763882058093985, 131179744170759038⟩ := by decide +kernel

theorem stage1_ok : checkBootstrapStep stage1 = true := by
  unfold checkBootstrapStep
  dsimp only
  rw [stage1_loss1, stage1_loss2]
  decide +kernel

def stage2 : StepCert :=
  { zn := 27866695387, zd := 12500000000
    sn := 5019648278041, sd := 5000000000000
    vn := 10015372004489, vd := 10000000000000
    pn := 5034837837349, pd := 5000000000000
    qn := 5027036183957, qd := 5000000000000
    v00 := 1000000000000, v01 := 895584732700
    vm0 := 1000000000000, vm1 := 617702253192
    vp0 := 1000000000000, vp1 := 951012815744
    tn := 222967689870, td := 100000000000 }

theorem stage2_loss1 :
    computeKBad1DUp
      (fmulUp (48 * fpScale + 2 * fmulUp (12 * fpScale + 44 * ratUp stage2.sn stage2.sd) (ratUp stage2.vn stage2.vd)) (ratUp stage2.pn stage2.pd))
      (128 * ratUp stage2.qn stage2.qd)
      sc0_S1 scA_S1 scB_S1 (fun s => decide (s < 0)) =
      ⟨78967502464201071, 135687638821238883, 117920119136568887, 192107592125265516⟩ := by decide +kernel

theorem stage2_loss2 :
    computeKBad1DUp
      (fmulUp (48 * fpScale + 2 * fmulUp (12 * fpScale + 44 * ratUp stage2.sn stage2.sd) (ratUp stage2.vn stage2.vd)) (ratUp stage2.pn stage2.pd))
      (128 * ratUp stage2.qn stage2.qd)
      sc0_S2 scA_S2 scB_S2 (fun s => decide (0 < s)) =
      ⟨128177201687721353, 161423371370257982, 115966135081880628, 152429997455604288⟩ := by decide +kernel

theorem stage2_ok : checkBootstrapStep stage2 = true := by
  unfold checkBootstrapStep
  dsimp only
  rw [stage2_loss1, stage2_loss2]
  decide +kernel

def stage3 : StepCert :=
  { zn := 222967689869, zd := 100000000000
    sn := 2007860535681, sd := 2000000000000
    vn := 625960899529, vd := 625000000000
    pn := 10069693927337, pd := 10000000000000
    qn := 10054080805271, qd := 10000000000000
    v00 := 1000000000000, v01 := 895586466670
    vm0 := 1000000000000, vm1 := 617703343605
    vp0 := 1000000000000, vp1 := 951014632158
    tn := 222967738254, td := 100000000000 }

theorem stage3_loss1 :
    computeKBad1DUp
      (fmulUp (48 * fpScale + 2 * fmulUp (12 * fpScale + 44 * ratUp stage3.sn stage3.sd) (ratUp stage3.vn stage3.vd)) (ratUp stage3.pn stage3.pd))
      (128 * ratUp stage3.qn stage3.qd)
      sc0_S1 scA_S1 scB_S1 (fun s => decide (s < 0)) =
      ⟨78984193798550164, 135716280982814439, 117945230826902516, 192148431820994759⟩ := by decide +kernel

theorem stage3_loss2 :
    computeKBad1DUp
      (fmulUp (48 * fpScale + 2 * fmulUp (12 * fpScale + 44 * ratUp stage3.sn stage3.sd) (ratUp stage3.vn stage3.vd)) (ratUp stage3.pn stage3.pd))
      (128 * ratUp stage3.qn stage3.qd)
      sc0_S2 scA_S2 scB_S2 (fun s => decide (0 < s)) =
      ⟨128204338274088806, 161457447338737639, 115990877840150811, 152462443094453438⟩ := by decide +kernel

theorem stage3_ok : checkBootstrapStep stage3 = true := by
  unfold checkBootstrapStep
  dsimp only
  rw [stage3_loss1, stage3_loss2]
  decide +kernel

def stage4 : StepCert :=
  { zn := 222967738253, zd := 100000000000
    sn := 2509825671771, sd := 2500000000000
    vn := 200307487917, vd := 200000000000
    pn := 10069693953213, pd := 10000000000000
    qn := 628380051077, qd := 625000000000
    v00 := 1000000000000, v01 := 895586469128
    vm0 := 1000000000000, vm1 := 617703345151
    vp0 := 1000000000000, vp1 := 951014634733
    tn := 222967738323, td := 100000000000 }

theorem stage4_loss1 :
    computeKBad1DUp
      (fmulUp (48 * fpScale + 2 * fmulUp (12 * fpScale + 44 * ratUp stage4.sn stage4.sd) (ratUp stage4.vn stage4.vd)) (ratUp stage4.pn stage4.pd))
      (128 * ratUp stage4.qn stage4.qd)
      sc0_S1 scA_S1 scB_S1 (fun s => decide (s < 0)) =
      ⟨78984217463714494, 135716321591991426, 117945266430575548, 192148489724021009⟩ := by decide +kernel

theorem stage4_loss2 :
    computeKBad1DUp
      (fmulUp (48 * fpScale + 2 * fmulUp (12 * fpScale + 44 * ratUp stage4.sn stage4.sd) (ratUp stage4.vn stage4.vd)) (ratUp stage4.pn stage4.pd))
      (128 * ratUp stage4.qn stage4.qd)
      sc0_S2 scA_S2 scB_S2 (fun s => decide (0 < s)) =
      ⟨128204376748657945, 161457495652026589, 115990912920755635, 152462489096288973⟩ := by decide +kernel

theorem stage4_ok : checkBootstrapStep stage4 = true := by
  unfold checkBootstrapStep
  dsimp only
  rw [stage4_loss1, stage4_loss2]
  decide +kernel

/-- A certified rational lower bound. -/
theorem lower_v2 : (222967738323 / 100000000000 : ℝ) ≤ capSetConstant := by
  have h1 : (222933563097 / 100000000000 : ℝ) ≤ capSetConstant := by
    simpa [stage1] using bootstrapStep_sound stage1 stage1_ok (by simpa [stage1] using two_lt_capSetConstant)
  have h2 : (222967689870 / 100000000000 : ℝ) ≤ capSetConstant := by
    simpa [stage2] using bootstrapStep_sound stage2 stage2_ok (by dsimp [stage2]; norm_num; linarith only [h1])
  have h3 : (222967738254 / 100000000000 : ℝ) ≤ capSetConstant := by
    simpa [stage3] using bootstrapStep_sound stage3 stage3_ok (by dsimp [stage3]; norm_num; linarith only [h2])
  have h4 : (222967738323 / 100000000000 : ℝ) ≤ capSetConstant := by
    simpa [stage4] using bootstrapStep_sound stage4 stage4_ok (by dsimp [stage4]; norm_num; linarith only [h3])
  exact h4

/-- Compare with the certified bound of v1,
and identify the supremum with the limit specified in the cap set problem. -/
theorem growth_v2 :
    Tendsto rootRate atTop (𝓝 capSetConstant) ∧
    (222967576593 / 100000000000 : ℝ) < 222967738323 / 100000000000 ∧
    (222967738323 / 100000000000 : ℝ) ≤ capSetConstant :=
  ⟨rootRate_tendsto, by norm_num, lower_v2⟩

theorem strict_v2 : (222967738322 / 100000000000 : ℝ) < capSetConstant :=
  lt_of_lt_of_le (by norm_num) lower_v2


/-- The earlier numerical lower bound, here deduced from the stronger theorem. -/
theorem old_bound_v1 : (222967576593 / 100000000000 : ℝ) ≤ capSetConstant :=
  le_trans (by norm_num) lower_v2

end C4aCapSet

module

public import Growth
public import CapSetLowerBound.BootstrapCertsAndMain

/-!
# Growth bound from a reweighted 28-step synchronizer
The four certificates are verified by kernel reduction.
The inherited checker and step theorem are credited in the repository README.
-/

@[expose] public section
namespace C4aCapSet
open Filter Topology

def stage1 : StepCert :=
  { zn := 2, zd := 1
    sn := 10034927612963, sd := 10000000000000
    vn := 10013667697893, vd := 10000000000000
    pn := 10056790826899, pd := 10000000000000
    qn := 10048053999907, qd := 10000000000000
    v00 := 1000000000000, v01 := 894361049543
    vm0 := 1000000000000, vm1 := 616932853139
    vp0 := 1000000000000, vp1 := 949730887056
    tn := 222933401760, td := 100000000000 }

theorem stage1_loss1 :
    computeKBad1DUp
      (fmulUp (48 * fpScale + 2 * fmulUp (12 * fpScale + 44 * ratUp stage1.sn stage1.sd) (ratUp stage1.vn stage1.vd)) (ratUp stage1.pn stage1.pd))
      (128 * ratUp stage1.qn stage1.qd)
      sc0_S1 scA_S1 scB_S1 (fun s => decide (s < 0)) =
      ⟨67981640336971038, 116834085683467015, 101401517432910234, 165239413567115841⟩ := by decide +kernel

theorem stage1_loss2 :
    computeKBad1DUp
      (fmulUp (48 * fpScale + 2 * fmulUp (12 * fpScale + 44 * ratUp stage1.sn stage1.sd) (ratUp stage1.vn stage1.vd)) (ratUp stage1.pn stage1.pd))
      (128 * ratUp stage1.qn stage1.qd)
      sc0_S2 scA_S2 scB_S2 (fun s => decide (0 < s)) =
      ⟨110318644155664494, 138992964969083002, 99692675938889969, 131086289840479906⟩ := by decide +kernel

theorem stage1_ok : checkBootstrapStep stage1 = true := by
  unfold checkBootstrapStep
  dsimp only
  rw [stage1_loss1, stage1_loss2]
  decide +kernel

def stage2 : StepCert :=
  { zn := 222933401759, zd := 100000000000
    sn := 10039268586383, sd := 10000000000000
    vn := 2503840273817, vd := 2500000000000
    pn := 503481304669, pd := 500000000000
    qn := 2513508455721, qd := 2500000000000
    v00 := 1000000000000, v01 := 895580127129
    vm0 := 1000000000000, vm1 := 617699357959
    vp0 := 1000000000000, vp1 := 951007965872
    tn := 222967528141, td := 100000000000 }

theorem stage2_loss1 :
    computeKBad1DUp
      (fmulUp (48 * fpScale + 2 * fmulUp (12 * fpScale + 44 * ratUp stage2.sn stage2.sd) (ratUp stage2.vn stage2.vd)) (ratUp stage2.pn stage2.pd))
      (128 * ratUp stage2.qn stage2.qd)
      sc0_S1 scA_S1 scB_S1 (fun s => decide (s < 0)) =
      ⟨78911428943240071, 135591390341300527, 117835889892009558, 191970558791182850⟩ := by decide +kernel

theorem stage2_loss2 :
    computeKBad1DUp
      (fmulUp (48 * fpScale + 2 * fmulUp (12 * fpScale + 44 * ratUp stage2.sn stage2.sd) (ratUp stage2.vn stage2.vd)) (ratUp stage2.pn stage2.pd))
      (128 * ratUp stage2.qn stage2.qd)
      sc0_S2 scA_S2 scB_S2 (fun s => decide (0 < s)) =
      ⟨128086068901175183, 161308864147013298, 115883176356267991, 152321158210810436⟩ := by decide +kernel

theorem stage2_ok : checkBootstrapStep stage2 = true := by
  unfold checkBootstrapStep
  dsimp only
  rw [stage2_loss1, stage2_loss2]
  decide +kernel

def stage3 : StepCert :=
  { zn := 11148376407, zd := 5000000000
    sn := 10039274708623, sd := 10000000000000
    vn := 2003072696643, vd := 2000000000000
    pn := 503482217283, pd := 500000000000
    qn := 5027021130059, qd := 5000000000000
    v00 := 1000000000000, v01 := 895581861063
    vm0 := 1000000000000, vm1 := 617700448349
    vp0 := 1000000000000, vp1 := 951009782249
    tn := 222967576524, td := 100000000000 }

theorem stage3_loss1 :
    computeKBad1DUp
      (fmulUp (48 * fpScale + 2 * fmulUp (12 * fpScale + 44 * ratUp stage3.sn stage3.sd) (ratUp stage3.vn stage3.vd)) (ratUp stage3.pn stage3.pd))
      (128 * ratUp stage3.qn stage3.qd)
      sc0_S1 scA_S1 scB_S1 (fun s => decide (s < 0)) =
      ⟨78928108177959266, 135620011761482648, 117860983274655735, 192011368753065599⟩ := by decide +kernel

theorem stage3_loss2 :
    computeKBad1DUp
      (fmulUp (48 * fpScale + 2 * fmulUp (12 * fpScale + 44 * ratUp stage3.sn stage3.sd) (ratUp stage3.vn stage3.vd)) (ratUp stage3.pn stage3.pd))
      (128 * ratUp stage3.qn stage3.qd)
      sc0_S2 scA_S2 scB_S2 (fun s => decide (0 < s)) =
      ⟨128113185792392162, 161342915440218806, 115907901048323604, 152353580204073664⟩ := by decide +kernel

theorem stage3_ok : checkBootstrapStep stage3 = true := by
  unfold checkBootstrapStep
  dsimp only
  rw [stage3_loss1, stage3_loss2]
  decide +kernel

def stage4 : StepCert :=
  { zn := 222967576523, zd := 100000000000
    sn := 5019637358651, sd := 5000000000000
    vn := 10015363486601, vd := 10000000000000
    pn := 629352773221, pd := 625000000000
    qn := 10054042272079, qd := 10000000000000
    v00 := 1000000000000, v01 := 895581863522
    vm0 := 1000000000000, vm1 := 617700449895
    vp0 := 1000000000000, vp1 := 951009784824
    tn := 222967576593, td := 100000000000 }

theorem stage4_loss1 :
    computeKBad1DUp
      (fmulUp (48 * fpScale + 2 * fmulUp (12 * fpScale + 44 * ratUp stage4.sn stage4.sd) (ratUp stage4.vn stage4.vd)) (ratUp stage4.pn stage4.pd))
      (128 * ratUp stage4.qn stage4.qd)
      sc0_S1 scA_S1 scB_S1 (fun s => decide (s < 0)) =
      ⟨78928131826384806, 135620052341966393, 117861018852998547, 192011426614953805⟩ := by decide +kernel

theorem stage4_loss2 :
    computeKBad1DUp
      (fmulUp (48 * fpScale + 2 * fmulUp (12 * fpScale + 44 * ratUp stage4.sn stage4.sd) (ratUp stage4.vn stage4.vd)) (ratUp stage4.pn stage4.pd))
      (128 * ratUp stage4.qn stage4.qd)
      sc0_S2 scA_S2 scB_S2 (fun s => decide (0 < s)) =
      ⟨128113224239714079, 161342963719372491, 115907936103931502, 152353626173193833⟩ := by decide +kernel

theorem stage4_ok : checkBootstrapStep stage4 = true := by
  unfold checkBootstrapStep
  dsimp only
  rw [stage4_loss1, stage4_loss2]
  decide +kernel

/-- A certified rational lower bound. -/
theorem lower_v1 : (222967576593 / 100000000000 : ℝ) ≤ capSetConstant := by
  have h1 : (222933401760 / 100000000000 : ℝ) ≤ capSetConstant := by
    simpa [stage1] using bootstrapStep_sound stage1 stage1_ok (by simpa [stage1] using two_lt_capSetConstant)
  have h2 : (222967528141 / 100000000000 : ℝ) ≤ capSetConstant := by
    simpa [stage2] using bootstrapStep_sound stage2 stage2_ok (by dsimp [stage2]; norm_num; linarith only [h1])
  have h3 : (222967576524 / 100000000000 : ℝ) ≤ capSetConstant := by
    simpa [stage3] using bootstrapStep_sound stage3 stage3_ok (by dsimp [stage3]; norm_num; linarith only [h2])
  have h4 : (222967576593 / 100000000000 : ℝ) ≤ capSetConstant := by
    simpa [stage4] using bootstrapStep_sound stage4 stage4_ok (by dsimp [stage4]; norm_num; linarith only [h3])
  exact h4

/-- Compare with the larger intermediate rational in the pinned reference,
and identify the supremum with the limit specified in the cap set problem. -/
theorem growth_v1 :
    Tendsto rootRate atTop (𝓝 capSetConstant) ∧
    (222967366751 / 100000000000 : ℝ) < 222967576593 / 100000000000 ∧
    (222967576593 / 100000000000 : ℝ) ≤ capSetConstant :=
  ⟨rootRate_tendsto, by norm_num, lower_v1⟩

theorem strict_v1 : (22296757659 / 10000000000 : ℝ) < capSetConstant :=
  lt_of_lt_of_le (by norm_num) lower_v1

end C4aCapSet

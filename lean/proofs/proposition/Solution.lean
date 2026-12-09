-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S3.Quantum.Matrix.HiaiSpectralGeometricRenyi

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply D5.S3.Quantum.Matrix.HiaiSpectralGeometricRenyi.result
  intro α p q hα hp hq A B hA hB hS hR
  have hFirst := (h α p q hα hp hq 2 (by decide) A B hA hB hS hR).1 1 (by decide)
  have hZero : Fin.castLE (show 1 ≤ Fintype.card (Fin 2) by decide) (0 : Fin 1) =
      (0 : Fin (Fintype.card (Fin 2))) := by decide
  simp only [Fin.prod_univ_one, hZero] at hFirst
  exact hFirst

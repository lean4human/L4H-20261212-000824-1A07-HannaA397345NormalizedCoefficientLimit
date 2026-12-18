import Target
import HannaScaledFinal
import HannaSeries

open Hanna

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro satisfiesSource
  have ha := (series_iff 5 (by decide) (a 5)).mpr
    ⟨a_zero 5, a_one 5, fun n hn => a_rec 5 n (by decide) hn⟩
  refine ⟨a 5, ?_, fun w hw => series_unique 5 (by decide) w (a 5) ?_ ha, ?_⟩
  · simpa only [satisfiesSource, Nat.cast_ofNat] using ha
  · simpa only [satisfiesSource, Nat.cast_ofNat] using hw
  · simpa only [Nat.cast_ofNat] using scaled_result 5 (by decide)

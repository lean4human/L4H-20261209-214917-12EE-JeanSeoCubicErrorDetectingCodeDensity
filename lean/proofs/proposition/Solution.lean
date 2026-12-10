-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Combinatorics.Graph.Domination.JeanSeoCubicErrorDetectingCode

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro hBound
  apply D5.S3.Combinatorics.Graph.Domination.JeanSeoCubicErrorDetectingCode.result
  intro V instFintype instDecidableEq G instAdj hCubic hConnected S hCode
  obtain ⟨v, _⟩ := (SimpleGraph.connected_iff_exists_forall_reachable G).mp hConnected
  exact hBound V G ⟨v⟩ hCubic S hCode

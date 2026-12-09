-- trureturing-ref: ad806b89c9a22e42c4a5438180489b2db4c3a250
import Target
import D5.S3.Combinatorics.Graph.Conductance.UpperInterval

theorem wishpool_solution : wishpool_target_prop := by
  intro V fintypeV decEqV G decAdj hdeg hcard
  exact @ConductanceUpper.no_attained_rational_min_in_open_gap V fintypeV decEqV G decAdj hdeg hcard

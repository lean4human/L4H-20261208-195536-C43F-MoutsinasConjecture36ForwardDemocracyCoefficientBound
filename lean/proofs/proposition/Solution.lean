-- trureturing-ref: 0f32282effa807a75103fd2a4049cebab2bf2f71
import Target
import D5.S3.Combinatorics.Graph.HierarchyDemocracyRefutation

open D5.S3.Combinatorics.Graph.HierarchyDemocracyRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro bound
  apply result
  intro n A hNonneg hDiagonal hConnected g hLevels
  have hWeight : 0 ≤ moutsinasTotalWeight A :=
    Finset.sum_nonneg fun i _ => Finset.sum_nonneg fun j _ => hNonneg i j
  change moutsinasForwardDemocracy A g ≤ 1
  rcases hWeight.lt_or_eq with hPositive | hZero
  · exact bound n A hNonneg hDiagonal hConnected hPositive g hLevels
  · simp [moutsinasForwardDemocracy, hZero.symm]

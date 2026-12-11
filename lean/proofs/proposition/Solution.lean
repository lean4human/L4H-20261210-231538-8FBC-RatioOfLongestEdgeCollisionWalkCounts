-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Combinatorics.Graph.Walks.CollisionPrefix

open D5.S3.Combinatorics.Graph.Walks.CollisionPrefix

private theorem target_card (n : ℕ) (v : Fin n) (k : ℕ) :
    Nat.card {e : OrderedEdges (Fin n) v k // SourceCollision e} =
      collisionCount n v (k + 1) := by
  classical
  change Nat.card {e : OrderedEdges (Fin n) v k // SourceCollision e} =
    Fintype.card {e : OrderedEdges (Fin n) v k // SourceCollision e}
  rw [Nat.card_eq_fintype_card]

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn v
  change
    0 < Nat.card {e : OrderedEdges (Fin n) v (n * n) // SourceCollision e} ∧
      (Nat.card {e : OrderedEdges (Fin n) v (n * n - 1) // SourceCollision e} : ℚ) /
        (Nat.card {e : OrderedEdges (Fin n) v (n * n) // SourceCollision e} : ℚ) =
        (2 * (n : ℚ) - 1) / (n : ℚ)
  have hlength : n * n - 1 + 1 = n * n := by
    have : 0 < n * n := by positivity
    omega
  rw [target_card n v (n * n), target_card n v (n * n - 1), hlength]
  exact ⟨long_count_positive hn v, collision_ratio hn v⟩

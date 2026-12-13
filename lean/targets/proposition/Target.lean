import Mathlib

/-- The positive, weakly decreasing lists of parts with sum `n`.
Each part is at most `n` and each list has length at most `n`, so it
can be obtained from a tuple of length `n` by dropping zero entries. -/
private def ballantinePartitions (n : ℕ) : Finset (List ℕ) :=
  let tuples : Finset (Fin n → Fin (n + 1)) := Finset.univ
  let positiveLists := tuples.image fun tuple =>
    (List.ofFn fun i => (tuple i).val).filter fun part => decide (0 < part)
  positiveLists.filter fun parts =>
    parts.sum = n ∧ parts.Pairwise (fun a b => b ≤ a)

/-- The degree-`j` elementary symmetric polynomial evaluated at the parts.
Index subsets count repeated parts according to their distinct positions. -/
private def ballantineElementarySymmetric (j : ℕ) (parts : List ℕ) : ℕ :=
  let positions : Finset (Fin parts.length) := Finset.univ
  (positions.powersetCard j).sum fun indices => indices.prod parts.get

/-- The sum of the degree-`j` evaluations over all partitions of `n`. -/
private def ballantineElementaryPartitionSum (j n : ℕ) : ℕ :=
  (ballantinePartitions n).sum (ballantineElementarySymmetric j)

/-- Ballantine, Beck and Merca, arXiv version one, Conjecture Four, third line. -/
def wishpool_target_prop : Prop :=
  ∀ j n : ℕ, 2 < j → 0 < n →
    ballantineElementaryPartitionSum j (n - 1) *
        ballantineElementaryPartitionSum j (n + 1) ≤
      ballantineElementaryPartitionSum j n ^ 2

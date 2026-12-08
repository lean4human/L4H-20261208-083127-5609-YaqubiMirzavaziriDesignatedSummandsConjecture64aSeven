import Mathlib.Combinatorics.Enumerative.Partition.GenFun
import Mathlib.SetTheory.Cardinal.Finite

/- The marked partition and tuple types follow TrureTuring (Apache-2.0),
   D5/S3/Combinatorics/Partitions/DesignatedSummands.lean at
   83f09341cbb0bcc9a12ebf34cc5329ef751faf20. -/

/-- Choose one occurrence of each part size present in the partition. -/
def YaqubiMirzavaziri64aSeven.MarkedPartition (m : ℕ) :=
  Σ p : m.Partition, (i : p.parts.toFinset) → Fin (p.parts.count i.1)

/-- Ordered marked partitions with total size `m`, allowing empty components. -/
def YaqubiMirzavaziri64aSeven.MarkedTuple (k m : ℕ) :=
  Σ sizes : (Finset.range k).finsuppAntidiag m,
    (i : Finset.range k) → YaqubiMirzavaziri64aSeven.MarkedPartition (sizes.1 i.1)

/-- The count `A_k(m)` in Definition 2.1. -/
noncomputable def YaqubiMirzavaziri64aSeven.A (k m : ℕ) : ℕ :=
  Nat.card (YaqubiMirzavaziri64aSeven.MarkedTuple k m)

/-- arXiv:2611.05623v2, Conjecture 6.4(a), first congruence. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 3 ^ 4 ∣ YaqubiMirzavaziri64aSeven.A 3 (12 * n + 7)

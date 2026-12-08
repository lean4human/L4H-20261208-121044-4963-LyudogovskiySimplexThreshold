import Mathlib.Combinatorics.Enumerative.Partition.YoungDiagram
import Mathlib.Combinatorics.SimpleGraph.Clique
import Mathlib.Data.Finset.Powerset
import Mathlib.Tactic

/-- A zero part is omitted, and a positive part contributes one occurrence. -/
def simplexPart (k : ℕ) : Multiset ℕ := if k = 0 then 0 else {k}

/-- Transfer one unit from a positive occurrence to a distinct occurrence,
allowing a virtual zero recipient. The common multiset retains every other part. -/
def simplexTransfer {n : ℕ} (p q : Nat.Partition n) : Prop :=
  p ≠ q ∧ ∃ (s : Multiset ℕ) (a b : ℕ),
    p.parts = {a + 1} + simplexPart b + s ∧
    q.parts = simplexPart a + {b + 1} + s

/-- The elementary unit-transfer graph on partitions of n. -/
def simplexGraph (n : ℕ) : SimpleGraph (Nat.Partition n) where
  Adj := simplexTransfer
  symm := ⟨by
    rintro p q ⟨hne, s, a, b, hp, hq⟩
    refine ⟨hne.symm, s, b, a, ?_, ?_⟩
    · simpa [add_comm, add_left_comm, add_assoc] using hq
    · simpa [add_comm, add_left_comm, add_assoc] using hp⟩
  loopless := ⟨fun _ h => h.1 rfl⟩

/-- All finite cliques of the graph. -/
noncomputable def simplexCliques (n : ℕ) : Finset (Finset (Nat.Partition n)) := by
  classical
  exact Finset.univ.powerset.filter (fun s => (simplexGraph n).IsClique (s : Set (Nat.Partition n)))

/-- Largest clique dimension through a partition. -/
noncomputable def simplexLocalDimension {n : ℕ} (p : Nat.Partition n) : ℕ :=
  ((simplexCliques n).filter (p ∈ ·)).sup (fun s => s.card - 1)

/-- Exact local simplex dimension layer. -/
noncomputable def simplexLayer (r n : ℕ) : Finset (Nat.Partition n) :=
  Finset.univ.filter (fun p => simplexLocalDimension p = r)

/-- Maximum local simplex dimension over partitions of n. -/
noncomputable def simplexMaxDimension (n : ℕ) : ℕ :=
  Finset.univ.sup (fun p : Nat.Partition n => simplexLocalDimension p)

/-- First positive size of a nonempty exact layer. Existence is required below. -/
noncomputable def simplexThreshold (r : ℕ) : ℕ :=
  sInf {n : ℕ | 0 < n ∧ (simplexLayer r n).Nonempty}

def simplexTriangular (r : ℕ) : ℕ := r * (r + 1) / 2

/-- Lyudogovskiy, arXiv:2603.23228v1, Conjecture 5.1 and Problem 6.1. -/
def wishpool_target_prop : Prop :=
  (∀ r : ℕ, simplexThreshold r = simplexTriangular r + 1 ∧
    IsLeast {n : ℕ | 0 < n ∧ (simplexLayer r n).Nonempty} (simplexTriangular r + 1)) ∧
  (∀ n : ℕ, 0 < n → simplexMaxDimension n =
    ((Finset.range (n + 1)).filter (fun r => simplexTriangular r + 1 ≤ n)).sup id)

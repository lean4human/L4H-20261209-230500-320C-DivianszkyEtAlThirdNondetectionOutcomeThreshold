import Mathlib

open scoped BigOperators

/-- Pure qubit preparations and rank-one projective binary measurements,
    represented by their unit Bloch vectors in three real dimensions. -/
def DivianszkyThirdOutcome.unitVectors {n : ℕ} (a : Fin n → Fin 3 → ℝ) : Prop :=
  ∀ x, ∑ i : Fin 3, (a x i) ^ 2 = 1

noncomputable def DivianszkyThirdOutcome.correlation (a b : Fin 3 → ℝ) : ℝ :=
  ∑ i, a i * b i

/-- A classical one-bit behavior is a probability mixture of deterministic encodings
    of the preparation input and deterministic decoders of the bit and measurement input. -/
def DivianszkyThirdOutcome.classicalBit {n m : ℕ} {O : Type}
    [Fintype O] [DecidableEq O] (p : Fin n → Fin m → O → ℝ) : Prop :=
  ∃ w : ((Fin n → Bool) × (Bool → Fin m → O)) → ℝ,
    (∀ s, 0 ≤ w s) ∧
    (∑ s, w s = 1) ∧
    ∀ x y o, p x y o = ∑ s, w s * (if s.2 (s.1 x) y = o then 1 else 0)

/-- Binary outcomes, with every failed detection assigned to +1 (true). -/
noncomputable def DivianszkyThirdOutcome.binary {n m : ℕ} (η : ℝ)
    (a : Fin n → Fin 3 → ℝ) (b : Fin m → Fin 3 → ℝ) :
    Fin n → Fin m → Bool → ℝ :=
  fun x y o => match o with
    | true => η * (1 + DivianszkyThirdOutcome.correlation (a x) (b y)) / 2 + (1 - η)
    | false => η * (1 - DivianszkyThirdOutcome.correlation (a x) (b y)) / 2

/-- The same detection process, keeping failed detections as a separate outcome. -/
noncomputable def DivianszkyThirdOutcome.ternary {n m : ℕ} (η : ℝ)
    (a : Fin n → Fin 3 → ℝ) (b : Fin m → Fin 3 → ℝ) :
    Fin n → Fin m → Option Bool → ℝ :=
  fun x y o => match o with
    | some true => η * (1 + DivianszkyThirdOutcome.correlation (a x) (b y)) / 2
    | some false => η * (1 - DivianszkyThirdOutcome.correlation (a x) (b y)) / 2
    | none => 1 - η

/-- The binary-output threshold of Eq. (38), expressed as an infimum over
    efficiencies for which a finite experiment cannot be simulated with one bit. -/
noncomputable def DivianszkyThirdOutcome.binaryThreshold : ℝ :=
  sInf {η : ℝ | 0 ≤ η ∧ η ≤ 1 ∧
    ∃ (n m : ℕ) (a : Fin n → Fin 3 → ℝ) (b : Fin m → Fin 3 → ℝ),
      0 < n ∧ 0 < m ∧ DivianszkyThirdOutcome.unitVectors a ∧
      DivianszkyThirdOutcome.unitVectors b ∧
      ¬ DivianszkyThirdOutcome.classicalBit (DivianszkyThirdOutcome.binary η a b)}

/-- The corresponding threshold when failed detections are retained as an outcome. -/
noncomputable def DivianszkyThirdOutcome.ternaryThreshold : ℝ :=
  sInf {η : ℝ | 0 ≤ η ∧ η ≤ 1 ∧
    ∃ (n m : ℕ) (a : Fin n → Fin 3 → ℝ) (b : Fin m → Fin 3 → ℝ),
      0 < n ∧ 0 < m ∧ DivianszkyThirdOutcome.unitVectors a ∧
      DivianszkyThirdOutcome.unitVectors b ∧
      ¬ DivianszkyThirdOutcome.classicalBit (DivianszkyThirdOutcome.ternary η a b)}

/-- Does retaining non-detection as a third outcome strictly lower the threshold? -/
def wishpool_target_prop : Prop :=
  DivianszkyThirdOutcome.ternaryThreshold < DivianszkyThirdOutcome.binaryThreshold

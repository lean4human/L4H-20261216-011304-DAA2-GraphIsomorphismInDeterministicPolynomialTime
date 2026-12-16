import Mathlib.Computability.TuringMachine.Tape
import Mathlib.Data.Set.Basic

/-!
László Babai, Graph Isomorphism in Quasipolynomial Time, arXiv:1512.03547v2,
§13.2, printed and PDF p. 81. https://arxiv.org/pdf/1512.03547v2

The machine model follows the admitted Lean4Human NP versus coNP target
L4H-20261215-225058-96D6-NPDiffersFromCoNP.
-/

/-- One deterministic single-tape step. The two halting states are absorbing. -/
private def graphIsoStep {symbolCount stateCount : ℕ} (accept reject : Fin stateCount)
    (transition : Fin stateCount → Option (Fin symbolCount) →
      Fin stateCount × Option (Fin symbolCount) × Turing.Dir)
    (config : Fin stateCount × Turing.Tape (Option (Fin symbolCount))) :
    Fin stateCount × Turing.Tape (Option (Fin symbolCount)) :=
  if config.1 = accept ∨ config.1 = reject then
    config
  else
    let (nextState, symbol, direction) := transition config.1 config.2.head
    (nextState, Turing.Tape.move direction (Turing.Tape.write symbol config.2))

/-- Membership in a binary language is decided on every input within a uniform polynomial bound. -/
private def graphIsoHasPolynomialTimeDecider (language : Set (List Bool)) : Prop :=
  ∃ (symbolCount stateCount : ℕ) (encode : Bool → Fin symbolCount)
    (start accept reject : Fin stateCount),
    Function.Injective encode ∧ start ≠ accept ∧ start ≠ reject ∧ accept ≠ reject ∧
      ∃ (transition : Fin stateCount → Option (Fin symbolCount) →
          Fin stateCount × Option (Fin symbolCount) × Turing.Dir)
        (k : ℕ),
        ∀ input : List Bool,
          let initial : Fin stateCount × Turing.Tape (Option (Fin symbolCount)) :=
            (start, Turing.Tape.mk₁ (input.map fun symbol => some (encode symbol)))
          let final :=
            Nat.rec
              (motive := fun _ => Fin stateCount × Turing.Tape (Option (Fin symbolCount)))
              initial (fun _ config => graphIsoStep accept reject transition config)
              (input.length ^ k + k)
          (final.1 = accept ∨ final.1 = reject) ∧ (final.1 = accept ↔ input ∈ language)

/-- Encode one graph by its unary order, a zero delimiter and all matrix entries in row order. -/
private def graphIsoGraphCode {n : ℕ} (adj : Fin n → Fin n → Bool) : List Bool :=
  List.replicate n true ++ [false] ++ (List.ofFn fun i : Fin n => List.ofFn (adj i)).flatten

/-- The adjacency matrix of a finite simple undirected graph is symmetric with zero diagonal. -/
private def graphIsoIsSimple {n : ℕ} (adj : Fin n → Fin n → Bool) : Prop :=
  (∀ i j, adj i j = adj j i) ∧ ∀ i, adj i i = false

/-- Accept exactly the concatenated codes of two isomorphic simple graphs of the same order.
Malformed strings and distinct orders lie outside the language. The empty-graph pair is 00. -/
private def graphIsoLanguage : Set (List Bool) :=
  {input | ∃ (n : ℕ) (adj₁ adj₂ : Fin n → Fin n → Bool) (σ : Equiv.Perm (Fin n)),
    graphIsoIsSimple adj₁ ∧ graphIsoIsSimple adj₂ ∧
      input = graphIsoGraphCode adj₁ ++ graphIsoGraphCode adj₂ ∧
      ∀ i j, adj₁ i j = adj₂ (σ i) (σ j)}

/-- General finite simple graph isomorphism is in deterministic polynomial time. -/
def wishpool_target_prop : Prop :=
  graphIsoHasPolynomialTimeDecider graphIsoLanguage

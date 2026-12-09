import Mathlib

open Finset
open scoped BigOperators

universe u

/-- The sum of the degrees in the ambient graph over one side of a cut. -/
def BassanConductanceUpper.volume {V : Type u} [Fintype V]
    (G : SimpleGraph V) [DecidableRel G.Adj] (S : Finset V) : ℕ :=
  ∑ v ∈ S, G.degree v

/-- A crossing edge is represented once, with its endpoint in `S` first. -/
def BassanConductanceUpper.crossing {V : Type u} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] (S : Finset V) : ℕ :=
  ((S ×ˢ Sᶜ).filter fun p : V × V => G.Adj p.1 p.2).card

def BassanConductanceUpper.cutConductance {V : Type u} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] (S : Finset V) : ℚ :=
  (BassanConductanceUpper.crossing G S : ℚ) /
    (min (BassanConductanceUpper.volume G S) (BassanConductanceUpper.volume G Sᶜ) : ℚ)

def BassanConductanceUpper.nontrivialSplit {V : Type u} [Fintype V] [DecidableEq V]
    (S : Finset V) : Prop := S.Nonempty ∧ Sᶜ.Nonempty

/-- Bassan–Simon–Skerman–Spiro, Question 1.7, the interval `(5/7, 3/4)`. -/
def wishpool_target_prop : Prop :=
  ∀ (V : Type u) [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj],
    (∀ v, 0 < G.degree v) → 2 ≤ Fintype.card V →
      ¬ ∃ S : Finset V, BassanConductanceUpper.nontrivialSplit S ∧
        (∀ T : Finset V, BassanConductanceUpper.nontrivialSplit T →
          BassanConductanceUpper.cutConductance G S ≤ BassanConductanceUpper.cutConductance G T) ∧
        (5 / 7 : ℚ) < BassanConductanceUpper.cutConductance G S ∧
        BassanConductanceUpper.cutConductance G S < (3 / 4 : ℚ)

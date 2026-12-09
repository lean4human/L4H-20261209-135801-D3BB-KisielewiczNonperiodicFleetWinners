import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Data.Int.CardIntervalMod
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.FinCases

open Finset
open scoped BigOperators

abbrev KisielewiczFleetGame.Origin := ℤ × ℤ × ℤ
abbrev KisielewiczFleetGame.Shift := Bool × Bool × Bool

open KisielewiczFleetGame

def KisielewiczFleetGame.bit (b : Bool) : ℤ := if b then 1 else 0

def KisielewiczFleetGame.axis (a : ℕ) (s : Bool) : Finset ℤ :=
  Ico (bit s) (bit s + (a : ℤ))

def KisielewiczFleetGame.box (a : ℕ) (s : Shift) : Finset Origin :=
  (axis a s.1) ×ˢ ((axis a s.2.1) ×ˢ (axis a s.2.2))

/-- The number of closed unit cubes contained in the shifted window of side a. -/
open Classical in
noncomputable def KisielewiczFleetGame.score (F : Set Origin) (a : ℕ) (s : Shift) : ℕ :=
  ((box a s).filter (· ∈ F)).card

/-- Wins minus losses over the 64 ordered pairs of shifts. -/
noncomputable def KisielewiczFleetGame.margin (F G : Set Origin) (a : ℕ) : ℤ :=
  ∑ e : Shift × Shift, Int.sign ((score F a e.1 : ℤ) - (score G a e.2 : ℤ))

def KisielewiczFleetGame.Covers (origin point : Origin) : Prop :=
  (origin.1 ≤ point.1 ∧ point.1 < origin.1 + 2) ∧
  (origin.2.1 ≤ point.2.1 ∧ point.2.1 < origin.2.1 + 2) ∧
  (origin.2.2 ≤ point.2.2 ∧ point.2.2 < origin.2.2 + 2)

def KisielewiczFleetGame.UniqueCover (F : Set Origin) : Prop :=
  ∀ point, ∃! origin, origin ∈ F ∧ Covers origin point

def KisielewiczFleetGame.TrivialStabilizer (F : Set Origin) : Prop :=
  ∀ dx dy dz : ℤ, (∀ x y z : ℤ,
    ((x + dx, y + dy, z + dz) ∈ F ↔ (x, y, z) ∈ F)) →
    dx = 0 ∧ dy = 0 ∧ dz = 0

/-- The sign of the margin records a strict win for either fleet or equal win probabilities. -/
noncomputable def KisielewiczFleetGame.outcome (F G : Set Origin) (a : ℕ) : ℤ :=
  Int.sign (margin F G a)

/-- Kisielewicz, Problem 4, final question, in dimension three at base zero. -/
def wishpool_target_prop : Prop :=
  ∃ F G : Set Origin,
    UniqueCover F ∧ UniqueCover G ∧ TrivialStabilizer F ∧ TrivialStabilizer G ∧
    (∀ B : ℕ, ∃ a b : ℕ, max 1 B ≤ a ∧ max 1 B ≤ b ∧
      outcome F G a = 1 ∧ outcome F G b = -1) ∧
    (∀ P : ℕ, 0 < P → ∀ B : ℕ, ∃ c : ℕ, max 1 B ≤ c ∧
      outcome F G (c + P) ≠ outcome F G c)

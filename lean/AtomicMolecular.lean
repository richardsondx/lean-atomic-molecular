import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp

/-!
# lean-atomic-molecular, Tier 1 pilot

This library builds the layer beyond the Physlib hydrogen
start in Lean: the recorded hydrogen level class, the
recorded Rydberg wavenumber class, and a recorded molecular
binding class, and it states the full hydrogen spectrum
class, the Born-Oppenheimer molecular binding class, and
the beryllium triplet polarizability class as recorded
schema forms in the same file.

The proved layer is elementary real algebra. A hydrogen
level is recorded by the Rydberg constant R and a positive
integer n, with level -R / n^2. For this class this file
proves that the first level is -R, that every level with
n at least 1 is negative, and that the levels rise toward
0 as n grows. The Rydberg wavenumber for a pair n1 < n2 is
recorded as R * (1 / n1^2 - 1 / n2^2). For this class this
file proves that the wavenumber is positive, and it
computes the Balmer value for the pair 2, 3 as R * 5 / 36
and the Lyman value for the pair 1, 2 as R * 3 / 4. A
molecular binding energy is recorded by a quadratic well
with depth De, stiffness k, and displacement x, with value
(1/2) * k * x^2 - De. For this class this file proves that
the value at equilibrium is -De, that the value is at
least -De when the stiffness is nonnegative, and that the
value is 0 at the recorded dissociation displacement, where
x^2 = 2 * De / k.

The stated layer records the full claims. The full hydrogen
spectrum class, the Born-Oppenheimer molecular binding
class, and the beryllium triplet polarizability class of
the bench task be-triplet-polarizability are stated as
recorded schema forms with named parameters. Each one is
labelled a recorded schema form in its docstring. No
operator spectrum, no Born-Oppenheimer theorem, and no
polarizability value is proved here. That layer is the GAP
step.

Physlib holds QuantumMechanics/Hydrogen/Basic.lean, the
hydrogen atom basics, QuantumMechanics/Hydrogen/
Rydberg.lean, the Rydberg spectral series, and
QuantumMechanics/Hydrogen/LaplaceRungeLenzVector.lean,
the Laplace-Runge-Lenz vector for the hydrogen atom.
This library
never rebuilds that start. It builds the layer beyond it:
recorded level algebra, a molecular binding class, and a
polarizability class. The audit counts for the audit terms
are in the expansion run workspace, file
evidence/audit-x1.txt.

The OpenRSI problem classes this library records: the
atomic and molecular field. This file covers the hydrogen
spectrum side, the molecular binding side, and the
beryllium triplet polarizability side, the bench task
be-triplet-polarizability. The benzene bench task
benzene-sci-variational, a variational wavefunction search,
is a different problem shape and is not stated here. GAP.md
names each gap.

This file proves the first theorems of the recorded level
and binding classes. It states recorded schema forms of the
full spectrum, binding, and polarizability classes. It does
not prove them. GAP.md names each gap.
-/

namespace AtomicMolecular

/-- The recorded hydrogen level class: the level with
Rydberg constant R and index n is -R / n^2. -/
noncomputable def level (R : ℝ) (n : ℕ) : ℝ := -R / (n : ℝ) ^ 2

/-- The recorded Rydberg wavenumber class: the wavenumber
for the pair n1, n2 is R * (1 / n1^2 - 1 / n2^2). -/
noncomputable def rydberg (R : ℝ) (n1 n2 : ℕ) : ℝ :=
  R * (1 / (n1 : ℝ) ^ 2 - 1 / (n2 : ℝ) ^ 2)

/-- The recorded molecular binding class: a quadratic well
with depth De, stiffness k, and displacement x has binding
energy (1/2) * k * x^2 - De. -/
noncomputable def bindingEnergy (De k x : ℝ) : ℝ := (1 / 2) * k * x ^ 2 - De

/-- A recorded schema form of the full hydrogen spectrum
class. `IsOperatorLevel` is a parameter: `IsOperatorLevel
E` marks E as a level of the hydrogen operator. The schema
says the levels of the hydrogen operator are exactly the
recorded levels: each recorded level with index at least 1
is an operator level, and each operator level is a recorded
level with index at least 1. Physlib holds the hydrogen
basics in QuantumMechanics/Hydrogen/Basic.lean and the
Rydberg series in QuantumMechanics/Hydrogen/Rydberg.lean.
This schema records the full spectral claim. The operator
and its spectral theorem are not built here. That layer is
the GAP step. This file does not prove this statement. -/
def HydrogenSpectrumStatement (R : ℝ)
    (IsOperatorLevel : ℝ → Prop) : Prop :=
  (∀ n : ℕ, 1 ≤ n → IsOperatorLevel (level R n)) ∧
    ∀ E : ℝ, IsOperatorLevel E →
      ∃ n : ℕ, 1 ≤ n ∧ E = level R n

/-- A recorded schema form of the Born-Oppenheimer molecular
binding class. `IsBoundEnergy` is a parameter:
`IsBoundEnergy E` marks E as a bound molecular energy in
the Born-Oppenheimer sense, with well depth De and
stiffness k. The schema says each recorded binding energy
at a displacement x is a bound energy, and each bound
energy lies in the range from -De up to 0. The
Born-Oppenheimer approximation itself, Born and Oppenheimer
(1927), is not built here. That layer is the GAP step. This
file does not prove this statement. -/
def MolecularBindingStatement (De k : ℝ)
    (IsBoundEnergy : ℝ → Prop) : Prop :=
  (∀ x : ℝ, IsBoundEnergy (bindingEnergy De k x)) ∧
    ∀ E : ℝ, IsBoundEnergy E → -De ≤ E ∧ E ≤ 0

/-- A recorded schema form of the beryllium triplet
polarizability class, the bench task
be-triplet-polarizability. `IsTripletPolarizability` is a
parameter: `IsTripletPolarizability α` marks α as the
dipole polarizability of one of the two lowest triplet
states of beryllium. The schema says a polarizability value
exists for each of the two states and each value is
positive. The polarizability values themselves are not
computed here. That layer is the GAP step. This file does
not prove this statement. -/
def TripletPolarizabilityStatement
    (IsTripletPolarizability : ℕ → ℝ → Prop) : Prop :=
  ∀ s : ℕ, s < 2 → ∃ α : ℝ,
    IsTripletPolarizability s α ∧ 0 < α

/-- The first recorded hydrogen level is -R. -/
theorem level_one (R : ℝ) : level R 1 = -R := by
  simp [level]

/-- A recorded hydrogen level with positive R and index at
least 1 is negative. -/
theorem level_neg {R : ℝ} {n : ℕ} (hR : 0 < R) (hn : 1 ≤ n) :
    level R n < 0 := by
  have hn0 : (0 : ℝ) < (n : ℝ) := by
    have h1 : (1 : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
    linarith
  have hpos : 0 < R / (n : ℝ) ^ 2 :=
    div_pos hR (pow_pos hn0 2)
  have hEq : level R n = -(R / (n : ℝ) ^ 2) := by
    rw [level, neg_div]
  rw [hEq]
  exact neg_lt_zero.mpr hpos

/-- The recorded hydrogen levels rise toward 0: with
positive R and 1 ≤ n ≤ m, the level at n is at most the
level at m. -/
theorem level_mono {R : ℝ} {n m : ℕ} (hR : 0 < R)
    (hn : 1 ≤ n) (hnm : n ≤ m) : level R n ≤ level R m := by
  have hn0 : (0 : ℝ) < (n : ℝ) := by
    have h1 : (1 : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
    linarith
  have hm0 : (0 : ℝ) < (m : ℝ) := by
    have hnm' : (n : ℝ) ≤ (m : ℝ) := by exact_mod_cast hnm
    linarith
  have hsq : (n : ℝ) ^ 2 ≤ (m : ℝ) ^ 2 := by
    apply pow_le_pow_left₀ (le_of_lt hn0)
    exact_mod_cast hnm
  have hna : (0 : ℝ) < (n : ℝ) ^ 2 := pow_pos hn0 2
  have hma : (0 : ℝ) < (m : ℝ) ^ 2 := pow_pos hm0 2
  rw [level, level, div_le_div_iff₀ hna hma]
  exact mul_le_mul_of_nonpos_left hsq (neg_nonpos.mpr (le_of_lt hR))

/-- The recorded Rydberg wavenumber for a pair n1 < n2 with
positive R is positive. -/
theorem rydberg_pos {R : ℝ} {n1 n2 : ℕ} (hR : 0 < R)
    (hn1 : 1 ≤ n1) (h : n1 < n2) : 0 < rydberg R n1 n2 := by
  have h10 : (0 : ℝ) < (n1 : ℝ) := by
    have h1 : (1 : ℝ) ≤ (n1 : ℝ) := by exact_mod_cast hn1
    linarith
  have hc : (n1 : ℝ) < (n2 : ℝ) := by exact_mod_cast h
  have h20 : (0 : ℝ) < (n2 : ℝ) := lt_trans h10 hc
  have hsq : (n1 : ℝ) ^ 2 < (n2 : ℝ) ^ 2 := by
    rw [pow_two, pow_two]
    exact mul_lt_mul hc (le_of_lt hc) h10 (le_of_lt h20)
  have h1a : (0 : ℝ) < (n1 : ℝ) ^ 2 := pow_pos h10 2
  have hlt : 1 / (n2 : ℝ) ^ 2 < 1 / (n1 : ℝ) ^ 2 :=
    one_div_lt_one_div_of_lt h1a hsq
  have hsub : 0 < 1 / (n1 : ℝ) ^ 2 - 1 / (n2 : ℝ) ^ 2 :=
    sub_pos.mpr hlt
  rw [rydberg]
  exact mul_pos hR hsub

/-- The recorded Rydberg wavenumber for the Balmer pair
2, 3 is R * 5 / 36. -/
theorem rydberg_balmer (R : ℝ) :
    rydberg R 2 3 = R * 5 / 36 := by
  rw [rydberg]
  norm_num
  ring

/-- The recorded Rydberg wavenumber for the Lyman pair
1, 2 is R * 3 / 4. -/
theorem rydberg_lyman (R : ℝ) :
    rydberg R 1 2 = R * 3 / 4 := by
  rw [rydberg]
  norm_num
  ring

/-- The recorded binding energy at equilibrium, displacement
0, is -De. -/
theorem binding_at_equilibrium (De k : ℝ) :
    bindingEnergy De k 0 = -De := by
  simp [bindingEnergy]

/-- The recorded binding energy is at least -De when the
stiffness is nonnegative. -/
theorem binding_lower_bound {De k x : ℝ} (hk : 0 ≤ k) :
    -De ≤ bindingEnergy De k x := by
  have hsq : 0 ≤ x ^ 2 := pow_two_nonneg x
  have hterm : 0 ≤ (1 / 2) * k * x ^ 2 := by
    apply mul_nonneg _ hsq
    apply mul_nonneg _ hk
    norm_num
  rw [bindingEnergy]
  linarith

/-- The recorded binding energy is 0 at the dissociation
displacement, where x^2 = 2 * De / k, with positive
stiffness and positive depth. -/
theorem binding_dissociation {De k x : ℝ} (hk : 0 < k)
    (hDe : 0 < De) (hx : x ^ 2 = 2 * De / k) :
    bindingEnergy De k x = 0 := by
  have hk0 : k ≠ 0 := ne_of_gt hk
  rw [bindingEnergy, hx]
  field_simp
  ring

end AtomicMolecular

#print axioms AtomicMolecular.level_one
#print axioms AtomicMolecular.level_neg
#print axioms AtomicMolecular.level_mono
#print axioms AtomicMolecular.rydberg_pos
#print axioms AtomicMolecular.rydberg_balmer
#print axioms AtomicMolecular.rydberg_lyman
#print axioms AtomicMolecular.binding_at_equilibrium
#print axioms AtomicMolecular.binding_lower_bound
#print axioms AtomicMolecular.binding_dissociation

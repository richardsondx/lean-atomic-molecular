# lean-atomic-molecular

[![Lean](https://github.com/richardsondx/lean-atomic-molecular/actions/workflows/lean.yml/badge.svg)](https://github.com/richardsondx/lean-atomic-molecular/actions/workflows/lean.yml)
[![Lean 4](https://img.shields.io/badge/Lean-v4.36.0-blue)](https://github.com/leanprover/lean4/releases/tag/v4.36.0)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)


Atomic and molecular physics in Lean. The library builds the layer beyond the Physlib hydrogen start: the recorded hydrogen level class, with level -R / n^2 for Rydberg constant R and index n, the recorded Rydberg wavenumber class, and a recorded molecular binding class, a quadratic well with depth, stiffness, and displacement. It proves that the first level is -R, that each level is negative, and that the levels rise toward 0. It proves that the Rydberg wavenumber is positive for a pair n1 < n2, and it computes the Balmer value R * 5 / 36 and the Lyman value R * 3 / 4. It proves that the binding energy at equilibrium is minus the depth, that the binding energy is at least minus the depth, and that the binding energy is 0 at the recorded dissociation displacement. It states the full hydrogen spectrum class, the Born-Oppenheimer molecular binding class, and the beryllium triplet polarizability class as recorded schema forms with named parameters. No operator spectrum and no polarizability value is proved. Lean checks every theorem.

## Part of Physics in Lean

This project is part of [Physics in Lean](https://github.com/richardsondx/physics-in-lean). Physics in Lean builds the Lean libraries that physics needs. Lean checks every definition in the program.

## Where it sits

| **UPSTREAM** · [Mathlib](https://github.com/leanprover-community/mathlib4) ↑ |
| --- |
| Mathlib gives the base: manifolds, analysis, and algebra. This project builds on that base. |
| **THIS PROJECT** |
| A Tier 1 pilot. It builds on Mathlib v4.36.0. It builds the layer beyond the Physlib hydrogen start, and its scope is narrowed to that layer: recorded level algebra, a molecular binding class, and a polarizability class. It never rebuilds the Physlib hydrogen start. |
| **ADJACENT** · [Physlib](https://github.com/leanprover-community/physlib) → · [CSLib](https://github.com/leanprover/cslib) → |
| Physlib is the community physics library in Lean. CSLib is the community computer science library in Lean. This project is separate from both. Physlib holds QuantumMechanics/Hydrogen/Basic.lean, the hydrogen atom basics, and QuantumMechanics/Hydrogen/Rydberg.lean, the Rydberg spectral series. This library builds the layer beyond that start. |

## Status

Pilot done. Tier 1, 2 Dec 2026, independent checker verdict v01.

Audit, 2 Dec 2026: hydrogen 3 files in Physlib, 0 in Mathlib. Rydberg 1 and 0. Polarizability 0 and 0. Molecular 0 and 0. Beryllium 0 and 0. Benzene 0 and 0. Born-Oppenheimer 0 and 0. Spectrum 29 and 118. The three Physlib hydrogen files are QuantumMechanics/Hydrogen/Basic.lean, QuantumMechanics/Hydrogen/Rydberg.lean, and QuantumMechanics/Hydrogen/LaplaceRungeLenzVector.lean. The spectrum hits are the generic word: operator spectra and spectral theory in other fields, with no recorded hydrogen level class. Physlib holds the hydrogen start: QuantumMechanics/Hydrogen/Basic.lean holds the hydrogen atom basics and QuantumMechanics/Hydrogen/Rydberg.lean holds the Rydberg spectral series. This library is narrowed to the layer beyond that start. It never rebuilds the Physlib hydrogen start.

## What Lean has checked

Nine named theorems, all inside the axiom allowlist. Each one depends on exactly these axioms: propext, Classical.choice, Quot.sound.

- `level_one` in [lean/AtomicMolecular.lean](lean/AtomicMolecular.lean): the first recorded hydrogen level is -R.
- `level_neg` in [lean/AtomicMolecular.lean](lean/AtomicMolecular.lean): a recorded hydrogen level is negative. The positivity of R and the index bound, 1 at most n, are hypotheses of the theorem.
- `level_mono` in [lean/AtomicMolecular.lean](lean/AtomicMolecular.lean): the recorded hydrogen levels rise toward 0. The positivity of R, the index bound 1 at most n, and the order n at most m are hypotheses of the theorem.
- `rydberg_pos` in [lean/AtomicMolecular.lean](lean/AtomicMolecular.lean): the recorded Rydberg wavenumber for a pair n1 < n2 is positive. The positivity of R, the index bound 1 at most n1, and the order n1 < n2 are hypotheses of the theorem.
- `rydberg_balmer` in [lean/AtomicMolecular.lean](lean/AtomicMolecular.lean): the recorded Rydberg wavenumber for the Balmer pair 2, 3 is R * 5 / 36.
- `rydberg_lyman` in [lean/AtomicMolecular.lean](lean/AtomicMolecular.lean): the recorded Rydberg wavenumber for the Lyman pair 1, 2 is R * 3 / 4.
- `binding_at_equilibrium` in [lean/AtomicMolecular.lean](lean/AtomicMolecular.lean): the recorded binding energy at equilibrium, displacement 0, is -De.
- `binding_lower_bound` in [lean/AtomicMolecular.lean](lean/AtomicMolecular.lean): the recorded binding energy is at least -De. The nonnegativity of the stiffness k is a hypothesis of the theorem.
- `binding_dissociation` in [lean/AtomicMolecular.lean](lean/AtomicMolecular.lean): the recorded binding energy is 0 at the dissociation displacement. The positivity of the stiffness k, the positivity of the depth De, and the displacement fact, x^2 = 2 * De / k, are hypotheses of the theorem.

Three statements sit in the same file, stated and not proved:

- `HydrogenSpectrumStatement`: a recorded schema form of the full hydrogen spectrum class. `IsOperatorLevel` is a parameter that marks a level of the hydrogen operator. The schema says the levels of the hydrogen operator are exactly the recorded levels. Physlib holds the hydrogen basics, and this schema records the full spectral claim.
- `MolecularBindingStatement`: a recorded schema form of the Born-Oppenheimer molecular binding class. `IsBoundEnergy` is a parameter that marks a bound molecular energy. The schema says each recorded binding energy is a bound energy, and each bound energy lies in the range from -De up to 0.
- `TripletPolarizabilityStatement`: a recorded schema form of the beryllium triplet polarizability class, the bench task be-triplet-polarizability. `IsTripletPolarizability` is a parameter that marks the dipole polarizability of one of the two lowest triplet states of beryllium. The schema says a positive polarizability value exists for each of the two states.

Lean exits 0, no sorry, no admit.

## What this project covers

- The recorded hydrogen level class: the first level value, the sign of the levels, and the rise of the levels toward 0.
- The recorded Rydberg wavenumber class: its sign, and its Balmer and Lyman values.
- The recorded molecular binding class: the equilibrium value, the lower bound, and the dissociation value of a quadratic well.
- Recorded schema forms, in Lean, of the full hydrogen spectrum class, the Born-Oppenheimer molecular binding class, and the beryllium triplet polarizability class.

## What this project does not claim

- It does not rebuild or reprove the Physlib hydrogen files QuantumMechanics/Hydrogen/Basic.lean and QuantumMechanics/Hydrogen/Rydberg.lean.
- It does not prove the spectrum of the hydrogen operator. The full spectrum claim is stated as a recorded schema form only.
- It does not compute the beryllium polarizability. The polarizability class is stated as a recorded schema form only.
- It does not solve the bench task be-triplet-polarizability. It is stated as a recorded schema form only.
- It does not state the benzene bench task benzene-sci-variational. That task is a variational wavefunction search, a different problem shape. GAP.md names the gaps.

Those items stay open. See [GAP.md](GAP.md).

## How to build and check it

Baseline: Lean v4.36.0, Mathlib v4.36.0.

```bash
lake build AtomicMolecular
```

Exit 0, no sorry. The check script in the expansion kit compiles lean/AtomicMolecular.lean against the pinned Mathlib and prints the axioms.

Every file must pass with exit 0. Every file must have no sorry. Every file may use only three axioms: propext, Classical.choice, and Quot.sound.

## The rules

- Every item needs Lean exit 0, no sorry, and only three axioms: propext, Classical.choice, and Quot.sound.
- A definition with no theorem is a definition. We label a theorem about algebra as algebra.
- We claim no proof unless Lean checks it. Each gap file lists every hypothesis with no Lean proof. For each one, it names the paper and theorem that prove it in mathematics. If no paper proves it, the file says `open`.
- AI tools draft the Lean code. Lean checks every claim. An independent judge pass checks each claim against the files. A human approves each push.

## Prior work

Physlib holds the hydrogen start: QuantumMechanics/Hydrogen/Basic.lean holds the hydrogen atom basics and QuantumMechanics/Hydrogen/Rydberg.lean holds the Rydberg spectral series. This project builds the layer beyond that start: recorded level algebra, a molecular binding class, and a polarizability class, and it proves the first theorems of the recorded classes. The audit is in the expansion run workspace, file evidence/audit-x1.txt.

## Citing the project

To cite this library, use:

```bibtex
@misc{lean-atomic-molecular,
  author = {Dackam, Richardson and the Physics in Lean community},
  title = {lean-atomic-molecular: Atomic and molecular physics in Lean},
  year = {2026},
  publisher = {GitHub},
  journal = {GitHub repository},
  howpublished = {\url{https://github.com/richardsondx/lean-atomic-molecular}},
}
```

Cite the hub for the program as a whole. Cite this repo for this library only.

## Author

Richardson Dackam, independent researcher, Toronto, Canada.
LinkedIn: https://linkedin.com/in/richardsondx
X: https://x.com/RichardsonDx

## License

MIT. See LICENSE.

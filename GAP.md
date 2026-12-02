# GAP, lean-atomic-molecular

One line per unproved hypothesis. Each line names a paper and a theorem, or the word open.

- G1: The hydrogen operator spectral theorem: the levels of the hydrogen operator are exactly the recorded levels -R / n^2. Source: Teschl, Mathematical Methods in Quantum Mechanics, American Mathematical Society (2009), the hydrogen atom chapter. Status: stated in Lean as a recorded schema form, HydrogenSpectrumStatement, with `IsOperatorLevel` as a parameter, not proved. No hydrogen operator is built in this file. Physlib holds the hydrogen basics and the Rydberg series, and this file never rebuilds them.
- G2: The Rydberg formula as an operator theorem: the spectral lines of the hydrogen operator sit at the recorded wavenumbers R * (1 / n1^2 - 1 / n2^2). Source: Teschl, Mathematical Methods in Quantum Mechanics, American Mathematical Society (2009), the hydrogen atom chapter. Status: the recorded wavenumber algebra is proved in this file, as `rydberg_pos`, `rydberg_balmer`, and `rydberg_lyman`. The operator form is not proved here.
- G3: The Born-Oppenheimer approximation: molecular energies follow from the electronic problem at fixed nuclear positions, with the recorded quadratic well as the local binding class. Source: Born and Oppenheimer, Zur Quantentheorie der Molekeln, Annalen der Physik 389 (1927). Status: stated in Lean as a recorded schema form, MolecularBindingStatement, with `IsBoundEnergy` as a parameter, not proved. The recorded well algebra is proved in this file. The approximation theorem is not built here.
- G4: The beryllium triplet polarizability value: the dipole polarizabilities of the two lowest triplet states of beryllium, the bench task be-triplet-polarizability. Source: open in Lean. Status: stated in Lean as a recorded schema form, TripletPolarizabilityStatement, with `IsTripletPolarizability` as a parameter, not proved. No polarizability value is computed in this file, and the bench task is not solved here.
- G5: The geometry link: from the recorded level class of this file, a formula -R / n^2, to the spectrum of the hydrogen operator as a self-adjoint operator on a Hilbert space. Source: open in Lean. The recorded class is proved in this file. The operator and Hilbert space layer is not built here.

## Non-claims

- This library proves recorded level and binding algebra: the first level value, the sign of the levels, the rise of the levels toward 0, the sign and two values of the recorded Rydberg wavenumber, and the equilibrium value, lower bound, and dissociation value of the recorded binding energy.
- It states the full hydrogen spectrum class, the Born-Oppenheimer molecular binding class, and the beryllium triplet polarizability class as recorded schema forms. It does not prove them.
- It does not rebuild or reprove the Physlib hydrogen files QuantumMechanics/Hydrogen/Basic.lean and QuantumMechanics/Hydrogen/Rydberg.lean.
- It does not prove the spectrum of the hydrogen operator.
- It does not compute the beryllium polarizability.
- It does not solve the bench task be-triplet-polarizability.

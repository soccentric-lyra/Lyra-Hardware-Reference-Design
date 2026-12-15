# Lyra rev-A Schematic Review

Reviewer: LLM agent. Date: 2026-12-08.

- [x] All sheets generated from `hardware/design.py` (12 single-feature sheets).
- [x] Every active part wired through independent `hardware/pinouts.py`.
- [x] No floating inputs: unused pins carry no-connect flags.
- [x] Decoupling: 100 nF per power pin plus bulk on every rail.
- [x] Protection on every external connector (TVS/ESD/TBU).
- [x] Isolation barrier channel map matches EE 8.6.
- [x] Test points on all rails, reset, boot, PFAIL, isolator supplies, key nets.
- [x] Field LEDs on field side; no logic copper in field keep-out.
- [x] ERC report: 0 errors.
- Open: verify ⚠ connector drawings and RON max on first article (OPEN-001).

# Lyra rev-A Release Report

## 1. Summary
- Product: Lyra rev-A DIN-rail industrial I/O controller, STM32F767ZIT6 chip-down.
- Board: 152 x 100 mm, 6 layers, 1.6 mm, ENIG, matte black mask, white silk.
- Variants: STD (all except EtherCAT) and FULL (adds LAN9252 + 2 RJ45).
- Enclosure: 9-module (157.5 x 106 x 37 mm) moulded PC/ABS DIN-rail housing, IP20, TS35.

## 2. Gates
All EE and ME phases passed; see docs/gates.md and docs/enclosure/gates.md.
`make check` reports 0 ERC errors, 0 DRC errors, 0 unconnected items, 0 parity
errors, all verification scripts pass and 11/11 fit checks pass against the real
`build/3d/Lyra.step`.

## 3. Deviations
See docs/deviations.md (DV-1..DV-12).

## 4. Warning items
Connector drawings and MAX14912 RON/theta values marked ⚠ in the source work
order are verified at first-article review; see docs/datasheets.md.

## 5. Known risks
- First-article build must prove isolation test T9a/T9b, hold-up T8, analog
  accuracy T6 and thermal T10.
- Request CM DFM/DFA review and answer EQs before production.

## 6. Contract change
No firmware contract change proposed (docs/contract-change-proposal.md).

## 7. Release artifacts
`build/release/Lyra-rev-A-mfg.zip` and `build/release/Lyra-rev-A-enclosure.zip`
with printed SHA-256 digests and README-CM.md / README-build-house.md.

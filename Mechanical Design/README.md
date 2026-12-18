# Lyra — Mechanical Design

Lyra rev-A: STM32F767 industrial I/O controller and DIN-rail enclosure. This folder holds the mechanical design: the FreeCAD enclosure model with STEP and STL exports, drawings, labels, a mechanical BOM and the board-to-enclosure fit check. The board is in [Electrical Design](../Electrical%20Design/). [Back to overview](../README.md).

![Lyra enclosure, 3D view](images/Lyra-enclosure.png)

## Enclosure

|  |  |
|---|---|
| Overall size | 157.5 x 106.0 x 37.0 mm (X x Y x Z, no plugs) |
| Parts | base, fe-spring, flap, front-cover, light-pipe-com, light-pipe-di, light-pipe-st, plunger-b1 |
| Model | Lyra-Enclosure-FULL.FCStd, Lyra-Enclosure.FCStd |

## Mechanical bill of materials

| Part | Qty | Description |
|---|---|---|
| base | 1 | PC/ABS UL 94 V-0, RAL 7035, injection moulded (prototype MJF PA12) |
| front-cover | 1 | PC/ABS UL 94 V-0, RAL 7016, moulded |
| flap | 1 | Smoke PC UL 94 V-0 |
| light-pipe-di | 1 | Clear PC optical, black separators |
| light-pipe-st | 1 | Clear PC optical |
| light-pipe-com | 1 | Clear PC optical |
| plunger-b1 | 1 | PC V-0 / POM |
| fe-spring | 1 | Stainless 1.4310 0.3 mm stamped |
| insert-m3 | 3 | M3 brass heat-set/ultrasonic insert OD 4.0 |
| screw-M3x6 | 3 | M3x6 ISO 14580 A2 Torx T10 |
| terminal-plug-3.5 | 12 | Phoenix FMC 1,5/n-ST-3,5 push-in plug |
| terminal-plug-5.08 | 1 | Phoenix MSTB 2,5/5-ST-5,08 plug |
| fe-spring-wire | 1 | Stainless contact spring to DIN rail and H1 pad |
| rating-label | 1 | Laser/3M 7871 60 x 34 mm side rating label |
| dust-cap-usb | 2 | USB-C dust cap |
| dust-cap-rj45 | 1 | RJ45 dust cap (STD) / 3 (FULL) |

The full list is in [`Lyra-mech-bom.csv`](Lyra-mech-bom.csv).

## Board-to-enclosure fit check

11 of 11 checks pass. Results are published as reported; details and measured values are in [`fit-check.txt`](fit-check.txt).

| # | Check | Result |
|---|---|---|
| 01 | Envelope matches YAML 157.5 x 106.0 x 37.0 | PASS |
| 02 | Real PCB STEP imported and placed at PCB datum | PASS |
| 03 | Board fits guide slots and Y end clearance | PASS |
| 04 | PCB sits on bosses and has no interference with housing solids | PASS |
| 05 | Terminal windows, webs and front openings match YAML | PASS |
| 06 | Service bay / flap access and USB-C plug reliefs | PASS |
| 07 | 37 light pipes aligned to LEDs, entry gap 0.2 mm, length 26.1 mm | PASS |
| 08 | IP20 vent slots <= 2.0 mm, areas and forbidden zones | PASS |
| 09 | DIN rail TS35 hooks and latch geometry | PASS |
| 10 | Side label recess 60 x 34, rating string and warning marks | PASS |
| 11 | Outer X/Y envelope and 0 NOT VERIFIED connectors | PASS |

## Folder guide

| Path | Contents |
|---|---|
| `*.FCStd` | FreeCAD parametric enclosure model |
| `*.step` | Part and assembly STEP models |
| `*.stl` | Part STL meshes |
| `*mech-bom.csv` | Mechanical bill of materials |
| `drawings/` | 2D drawings of each part and the assembly (PDF) |
| `labels/` | Label and legend artwork (PDF/SVG) |
| `reference/` | The board's STEP model the enclosure was fitted against |
| `fit-check.txt` | Board-to-enclosure fit check results and assumptions |
| `images/` | Images used by this README |
| `interface.yaml` | Electrical-to-mechanical interface contract (identical to the copy in the electrical folder) |

## Drawings

- [`Lyra-assembly-instructions.pdf`](drawings/Lyra-assembly-instructions.pdf)
- [`base.pdf`](drawings/base.pdf)
- [`fe-spring.pdf`](drawings/fe-spring.pdf)
- [`flap.pdf`](drawings/flap.pdf)
- [`front-cover.pdf`](drawings/front-cover.pdf)
- [`light-pipe-com.pdf`](drawings/light-pipe-com.pdf)
- [`light-pipe-di.pdf`](drawings/light-pipe-di.pdf)
- [`light-pipe-st.pdf`](drawings/light-pipe-st.pdf)
- [`plunger-b1.pdf`](drawings/plunger-b1.pdf)

## Using this as a starting point

This is a complete reference design. To build your own product from it:

1. Open the `.FCStd` model in FreeCAD, or start from the STEP files in any CAD tool.
2. Change the enclosure to match your board: outline, openings and mounting positions.
3. Replace `reference/*.step` with your own board's STEP export from Electrical Design/3d/ and check the board against the enclosure for interference.
4. Keep `interface.yaml` identical in both folders; it is the contract between them.

The design files are native KiCad and FreeCAD projects, so they can be edited directly. The scripts that generated them are not part of this repository. Re-verify everything before you order boards or tooling.

## Changelog

### rev-A

- Initial release: schematic, routed PCB, fabrication and assembly outputs, and enclosure model.

## License

Copyright 2026 Soccentric. This source describes Open Hardware and is licensed under the CERN-OHL-P v2 (permissive). You may use, modify and distribute it, including commercially, provided the license text and notices are kept. See [LICENSE](../LICENSE) for the full text.

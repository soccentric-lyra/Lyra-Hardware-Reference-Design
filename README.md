# Lyra-Hardware-Reference-Design

STM32F767 industrial I/O controller board and DIN-rail enclosure, revision A.

This repository holds the KiCad electrical design, the FreeCAD enclosure and the files made from them: fabrication outputs, bills of materials, drawings and check reports. It is for hardware engineers who want to review, change or build the design. It contains no software.

![Lyra board](Electrical%20Design/images/Lyra-pcb.png)

## Features

- STM32F767ZIT6 with eMMC, 16 MB QSPI NOR and microSD; 24 V input with hold-up
- Ethernet (LAN8742Ai), USB-C user port and a service port (FT4232H)
- 16 isolated digital inputs, 8 digital outputs, 4 relays
- 4 analog inputs, 2 analog outputs, 2 RTD and 2 thermocouple inputs
- 3 CAN ports (2 isolated), 2 isolated RS-485, RS-232, 2 encoder inputs, PWM
- Two build variants: `STD`, and `FULL`, which adds EtherCAT (LAN9252)

## Status

Revision A is a reference design. No built board, bring-up, first-article inspection or certification is recorded in this repository.

Known gaps:

- **The layout is not finished.** The last DRC report lists 50 unconnected items. Do not order boards from the files in `fab/` as they stand.
- **One DRC violation.** A clearance at U3 is 0.148 mm where the rule asks for 0.150 mm.
- **Open values.** 49 values in `interface.yaml` carry a warning sign because they still need to be confirmed.
- **Reports list errors only.** ERC and DRC warnings are not included.

## Design data

| Item | Value |
|---|---|
| Board | 6-layer, 152 x 100 mm, 1.6 mm thick |
| Schematic | 12 sheets, 341 parts, 389 nets |
| BOM `STD`, lines / placed parts | 216 / 329 |
| BOM `FULL`, lines / placed parts | 221 / 337 |
| ERC | 0 violations |
| DRC | 1 violation, 50 unconnected items |
| Enclosure | 157.5 x 106.0 x 37.0 mm |
| Fit check | 11 of 11 checks pass |
| Design ambient range | -25 to +50 C (not tested) |

The ERC and DRC reports were made with KiCad 10.0.8 on 2026-12-16.

## Requirements

- KiCad 10 for the schematic and board; older versions cannot open these files
- FreeCAD for the enclosure. The models were saved with a 26.3 development build, so an older release may not open them correctly
- Any STEP, STL or PDF viewer if you only want to look

## Quick start

```bash
git clone https://github.com/soccentric-lyra/Lyra-Hardware-Reference-Design.git
cd Lyra-Hardware-Reference-Design
```

Then open these files:

| To see | Open |
|---|---|
| Schematic and board | [`kicad/Lyra.kicad_pro`](Electrical%20Design/kicad/Lyra.kicad_pro) in KiCad |
| Schematic without KiCad | [`docs/schematic.pdf`](Electrical%20Design/docs/schematic.pdf) |
| Enclosure | [`Lyra-Enclosure.FCStd`](Mechanical%20Design/Lyra-Enclosure.FCStd) in FreeCAD |
| Enclosure, `FULL` variant | [`Lyra-Enclosure-FULL.FCStd`](Mechanical%20Design/Lyra-Enclosure-FULL.FCStd) in FreeCAD |
| Board and enclosure together | [`Lyra-assembly.step`](Mechanical%20Design/Lyra-assembly.step) |

`Lyra_fill.kicad_pro` and `Lyra.kicad_pcb.kicad_pro` in the same folder are leftovers. Use `Lyra.kicad_pro`.

## Outputs

Paths are inside `Electrical Design/`:

| Output | Path |
|---|---|
| Gerber and drill files | `fab/gerbers/`, `fab/drill/` |
| Other fabrication formats | `fab/Lyra.ipc2581.xml`, `fab/Lyra-odb.zip` |
| Electrical test netlist | `fab/Lyra.ipc356` |
| Pick-and-place, test points | `assembly/pos.csv`, `assembly/testpoints.csv` |
| Bills of materials | `bom/Lyra-rev-A-bom-STD.csv`, `bom/Lyra-rev-A-bom-FULL.csv` (also `.xlsx`) |
| Approved vendors | `bom/avl.csv` |
| Fabrication and assembly drawings | `docs/fab-drawing.pdf`, `docs/assembly-top.pdf`, `docs/assembly-bottom.pdf` |
| 3D model and outline | `3d/Lyra.step`, `3d/Lyra-outline.dxf` |
| Check reports | `reports/erc.rpt`, `reports/drc.rpt` (also `.json`) |

In `Mechanical Design/`, each enclosure part has a STEP and an STL file. The parts list is `Lyra-mech-bom.csv`, the drawings are in `drawings/` and the label artwork is in `labels/`.

## Changing the design

The board and the enclosure share one contract, `interface.yaml`, with the outline, holes, connectors and heights. A copy sits in each design folder, and the two must stay identical.

1. Change the schematic or board in KiCad, and run ERC and DRC again.
2. Update both `interface.yaml` copies if anything mechanical moved.
3. Export the board STEP and copy it to `Mechanical Design/reference/`.
4. Update the enclosure and check the fit again.
5. Export the fabrication files, BOMs and drawings again.

The scripts that generated the outputs and ran the fit check are not in this repository.

## Commands

| Command | Purpose |
|---|---|
| `make help` | List the targets |
| `make ci` | Run `bootstrap.sh`, which runs the pipeline stages in `.basecamp.yml` |

`make build`, `make rebuild`, `make clean`, `make setup`, `make test` and `make lint` only print a message. They do not check the design.

## Checks

There are no automated tests. The recorded checks are:

- [ERC report](Electrical%20Design/reports/erc.rpt) and [DRC report](Electrical%20Design/reports/drc.rpt)
- [Electrical verification](Electrical%20Design/docs/verification.md): summary of the ERC, DRC and fit-check results
- [Fit check](Mechanical%20Design/fit-check.txt): board against enclosure

## Repository layout

| Path | Contents |
|---|---|
| `Electrical Design/kicad/` | KiCad project, symbol library, pinout and placement data |
| `Electrical Design/fab/`, `assembly/`, `bom/`, `3d/` | Manufacturing outputs |
| `Electrical Design/docs/`, `reports/` | Schematic PDF, drawings, verification notes, ERC and DRC reports |
| `Mechanical Design/` | FreeCAD model, part files, drawings, labels and fit check |
| `docs/` | Overview, getting started, system diagram |

## How it fits

![How Lyra-Hardware-Reference-Design fits in](docs/diagrams/system.drawio.svg)

No code or build connection to the other repositories was confirmed, so it is unconnected in the diagram. `automated_test_and_validation_agent` keeps test lists for it (not drawn).

## Documentation

- [Electrical design](Electrical%20Design/README.md) and [electrical overview](Electrical%20Design/docs/overview.md)
- [Mechanical design](Mechanical%20Design/README.md)
- [BOM summary](Electrical%20Design/docs/bom-summary.md)
- [Overview](docs/overview.md), [getting started](docs/getting-started.md) and [changelog](CHANGELOG.md)

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Report security problems as described in [SECURITY.md](SECURITY.md).

## License

Dual licensed: CERN-OHL-P-2.0 ([LICENSE](LICENSE)) or a [proprietary license](LICENSE-PROPRIETARY.md). Third-party code keeps its own license.

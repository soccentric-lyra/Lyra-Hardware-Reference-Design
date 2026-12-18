# Lyra — Electrical Design

Lyra rev-A: STM32F767 industrial I/O controller and DIN-rail enclosure. This folder holds the electrical design: the KiCad project for the 6-layer 152 × 100 mm 1.6 mm thick PCB, with the fabrication, assembly, BOM, 3D and ERC/DRC outputs generated from it. The enclosure is in [Mechanical Design](../Mechanical%20Design/). [Back to overview](../README.md).

![Lyra PCB, 3D view](images/Lyra-pcb.png)

## Board

- Size: 152 × 100 mm, 6 layers, 1.6 mm thick
- Corner radius: 1.5 mm
- Max component height: 20.0 mm top, 2.5 mm bottom
- Mounting holes: 3

The design has 341 parts and 389 nets across 12 schematic sheets.

## Schematic sheets

| # | Sheet | Content |
|---|---|---|
| 8.1 | Power | 24 V input, protection, hold-up, 5 V / 3.3 V / analog / field rails (64 parts) |
| 8.2 | MCU | STM32F767ZIT6, clocks, reset, boot, SWD, LEDs and decoupling (25 parts) |
| 8.3 | Memory | eMMC 4-bit, QSPI NOR 16 MB, microSD on SPI4 (11 parts) |
| 8.4 | Ethernet | LAN8742Ai + RJ45 and LAN9252 EtherCAT option (FULL) (18 parts) |
| 8.5 | USB_Service | FT4232H service port, back-power isolation, user USB-C (33 parts) |
| 8.6 | Field_DIO | Isolated 16 DI, 8 DO, field 3.3 V and field LEDs (60 parts) |
| 8.7 | Relays | ULQ2003A relay driver, K1-K4, relay terminals (8 parts) |
| 8.8 | Analog_In | AI protection / shunts / buffers, RTD x2, TC x2, loop supply (39 parts) |
| 8.9 | Analog_Out | DAC8760 x2, AVDD filters and AO terminals (11 parts) |
| 8.10 | Comms | Isolated CAN x2, CAN3, isolated RS-485 x2, RS-232 (30 parts) |
| 8.11 | Motion | AM26LV32 x2 encoders, encoder supply, PWM / J_EXP (23 parts) |
| 8.12 | UI | TCA6416A, PCA9955B, EEPROM, temperature sensor, status LEDs (19 parts) |

## Bill of materials

| Variant | Line items | Parts placed | Manufacturers |
|---|---|---|---|
| STD | 216 | 329 | 28 |
| FULL | 221 | 337 | 28 |

CSV and XLSX lists are in [`bom/`](bom/). The same data is in `docs/bom-summary.md`.

## Verification

| Check | Result |
|---|---|
| ERC | 0 violations |
| DRC | 1 violation, 50 unconnected items, 0 schematic parity errors |

Full reports are in [`reports/`](reports/). Results are published as reported.

## Folder guide

| Path | Contents |
|---|---|
| `kicad/` | KiCad project: hierarchical schematic, PCB, symbol and footprint libraries, design rules |
| `fab/` | Fabrication data: Gerbers and drill files, IPC-2581, IPC-D-356 netlist, ODB++ |
| `assembly/` | Pick-and-place and test-point lists |
| `bom/` | Bills of materials per variant (CSV, XLSX) and the approved vendor list |
| `3d/` | 3D model (STEP), board outline (DXF) and renders |
| `reports/` | ERC and DRC reports (JSON and text) |
| `docs/` | Schematic, fabrication and assembly PDFs, plus generated overview, BOM and verification summaries |
| `images/` | Images used by this README |
| `interface.yaml` | Electrical-to-mechanical interface contract (identical to the copy in the mechanical folder) |

## Using this as a starting point

This is a complete reference design. To build your own product from it:

1. Open `kicad/Lyra.kicad_pro` in KiCad.
2. Change the board outline, connectors and parts for your product, then update the schematic and layout.
3. Re-run ERC and DRC and regenerate the Gerbers, drill files, BOM and pick-and-place.
4. If the outline, mounting holes or connector positions moved, update `interface.yaml` in both folders (Electrical Design and Mechanical Design), then re-run the enclosure fit check.

The design files are native KiCad and FreeCAD projects, so they can be edited directly. The scripts that generated them are not part of this repository. Re-verify everything before you order boards or tooling.

## Changelog

### rev-A

- Initial release: schematic, routed PCB, fabrication and assembly outputs, and enclosure model.

## License

Copyright 2026 Soccentric. This source describes Open Hardware and is licensed under the CERN-OHL-P v2 (permissive). You may use, modify and distribute it, including commercially, provided the license text and notices are kept. See [LICENSE](../LICENSE) for the full text.

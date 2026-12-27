# Getting started

## Prerequisites

- KiCad for the electrical design
- FreeCAD (or any STEP-capable CAD tool) for the enclosure

## Build

Not applicable: there is no build script or Makefile. The generator scripts are not part of this repository.

## Run

Open `Electrical Design/kicad/Lyra.kicad_pro` in KiCad, or the `.FCStd` models under `Mechanical Design` in FreeCAD.

## Test

Not applicable: there are no automated tests. Re-run ERC, DRC and the enclosure fit check after changes.

## Troubleshooting

- The published DRC result is 1 violation and 50 unconnected items.

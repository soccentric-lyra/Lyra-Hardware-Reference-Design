# Lyra rev-A Enclosure Requirements

| ID | Requirement | Verification |
|---|---|---|
| REQ-001 | 9-module DIN housing 157.5 x 106 x 37 mm from YAML envelope | check_openings.py |
| REQ-002 | Base PC/ABS V-0 RAL 7035, 2.0 mm wall, TS35 DIN latch/hooks, FE spring at H1 | enclosure/export.py |
| REQ-003 | FrontCover PC/ABS V-0 RAL 7016, service bay, flap, USB/RJ45 openings, pipe seats | check_openings.py |
| REQ-004 | Board fits guide slots (152.5 span, 1.9 slot, engagement >= 0.52 per side) | fit-check 2 |
| REQ-005 | 13 terminal windows with 0.5 mm moulded gap and webs >= 1.5 mm | check_openings.py |
| REQ-006 | Every front item opening/access per YAML; USB-C relief 13.35 x 7.5; RJ45 17 x 14.5 | check_openings.py |
| REQ-007 | Flap opening x134-154.75 y6-37 gives access to SD, DIP, BOOT0, RST, SWD | fit-check 4 |
| REQ-008 | Light pipes for all 37 LEDs, length 26.1 mm, entry gap 0.2 mm | fit-check 5 |
| REQ-009 | Vents <= 2.0 mm slots, inlet 340 mm2, outlet 712 mm2, outside forbidden zones | check_openings.py |
| REQ-010 | IP20, SELV/PELV, UL 94 V-0, rating -25..+50 C with 50 % derate above +40 C | labels / docs |
| REQ-011 | Side rating label 60 x 34 mm with 1.5 mm margin | check_openings.py |
| REQ-012 | Drawings, STEP/STL, BOM, labels and 11-point fit check in release zip | make release |

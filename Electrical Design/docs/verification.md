# Verification

- ERC: 0 violations
- DRC: 1 violations, 50 unconnected, 0 parity errors

## Enclosure fit check: 11/11 pass

- [PASS] 01 Envelope matches YAML 157.5 x 106.0 x 37.0: X -2.75..154.75, Y -3.00..103.00, Zmax 37.00, derived depth 37.00
- [PASS] 02 Real PCB STEP imported and placed at PCB datum: step=Lyra.step sha256=5ccbda5e083ff26d bbox=(0.0..152.0, -0.8..100.8, 5.9..27.1) datum z=8.5
- [PASS] 03 Board fits guide slots and Y end clearance: slot span 152.50, board 152.0, play 0.50 (range 0.15..0.95), end clearance 1.0 per side
- [PASS] 04 PCB sits on bosses and has no interference with housing solids: 3 bosses contact within 0.02 mm; common volumes={'Base': 0.0, 'FrontCover': 0.0, 'Flap': 0.0, 'FESpring': 0.0, 'Plunger_B1': 0.0, 'LightPipeArray_DI': 0.0, 'LightPipeArray_ST': 0.0, 'LightPipeArray_COM': 0.0}; failing={}
- [PASS] 05 Terminal windows, webs and front openings match YAML: 13 terminal windows, min web 1.50 mm >= 1.5; RJ45 17.0 x 14.5; USB reliefs 13.35 x 7.5
- [PASS] 06 Service bay / flap access and USB-C plug reliefs: flap opening x134.0..154.75 y6.0..37.0; 5 service items accessible; USB air gap >=2.5 mm
- [PASS] 07 37 light pipes aligned to LEDs, entry gap 0.2 mm, length 26.1 mm: 37 LEDs, pipes={'LightPipeArray_DI': 24, 'LightPipeArray_ST': 9, 'LightPipeArray_COM': 4}, entry z=10.90, length=26.10 mm, LED top z=10.70
- [PASS] 08 IP20 vent slots <= 2.0 mm, areas and forbidden zones: inlet 340 mm2, outlet 712 mm2; all slots <=2.0 mm; no bottom-wall vents
- [PASS] 09 DIN rail TS35 hooks and latch geometry: rail TS35 EN 60715 centre Y=50, hooks y=67.5, latch y=32.5, Base ZMin=-6.0
- [PASS] 10 Side label recess 60 x 34, rating string and warning marks: side face 106 x 37 with 1.5 mm margins; rating + RS-232 warning present
- [PASS] 11 Outer X/Y envelope and 0 NOT VERIFIED connectors: all manufactured parts within X -2.75..154.75 and Y -3.0..103.0; NOT VERIFIED=0

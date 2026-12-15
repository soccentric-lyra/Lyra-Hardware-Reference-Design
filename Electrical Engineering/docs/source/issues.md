# Lyra rev-A Issue Log

| ID | Status | Item | Resolution |
|---|---|---|---|
| ISS-001 | Resolved | MCU pin budget | All 112 port pins + PH0 allocated; PH1 NC (check_mcu_pins.py) |
| ISS-002 | Resolved | Field isolation barrier | Field domain x72-149.5 y68-100, barrier y=68, 3 isolators straddle |
| ISS-003 | Resolved | Analog LDO headroom | +3V3A fed from +5 V, 1.7 V headroom |
| ISS-004 | Resolved | LED count / field LEDs | 37 LEDs, DI/DO on field side |
| ISS-006 | Resolved | Relay SELV rating | K1-K4 TQ2SA-5V, label and silk "SELV <= 30 V 2 A" |
| ISS-008 | Resolved | Light pipe array | 24 channel LEDs at y85/81.5, 3.5 pitch |
| ISS-012 | Resolved | Reset switch access | SW_RST under service flap |
| ISS-017 | Resolved | Relay/PIO/AI terminal counts | 6+6, 4, 11 pins per YAML |
| ISS-022 | Resolved | Hold-up | 4 x 470 uF, 14.2 ms at 14.4 W from 20.4 V |
| ISS-028 | Resolved | RS-485/CAN common | GND_ISOx is signal common, not FE |
| ISS-030 | Resolved | Temperature rating | -25..+50 C, full rated to +40 C, linear derate to 50 % |
| ISS-038 | Resolved | Service back-power | SN74AXC4T774 Ioff shifters + 2N7002 open-drain |
| ISS-051 | Resolved | DI Type 3 | Single Type 3 configuration |
| OPEN-001 | Open | ⚠ items marked in source spec (connector drawings, RON max) | Verify on first-article CM/EE review before production |

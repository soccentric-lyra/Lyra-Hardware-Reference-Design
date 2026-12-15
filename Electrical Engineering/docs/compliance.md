# Lyra rev-A Compliance Summary

- Safety: IEC 61010-2-201 / UL 61010-2-201, SELV/PELV <= 30 V, relay contacts SELV <= 30 V 2 A only.
- PLC equipment: IEC 61131-2, DI Type 3, DO 0.5 A short-circuit protected, PS2 hold-up 10 ms.
- EMC: IEC 61000-6-2 / IEC 61000-6-4 Class A, ESD +/-6 kV contact / +/-8 kV air port test; protection parts rated +/-8 kV / +/-15 kV.
- Functional isolation: field DI/DO domain 500 V AC 60 s; CAN/RS-485 1 kV DC; analog terminals are not isolated by design (DV-6).
- Materials: RoHS 3, REACH, WEEE, UL 94 V-0 housing and PCB laminate Tg >= 150 C.
- Marks: CE, UKCA, WEEE, cULus later, no FCC mark (industrial Class A).
- Rating: -25..+50 C ambient; full rated load to +40 C; total DO and relay current derated linearly to 50 % at +50 C.
- Labels: RS-232 NOT ISOLATED; SELV <= 30 V 2 A relay; IP20; 24 V DC 0.6 A (0.8 A at 18 V) logic, 24 V 4.2 A I/O.
- Cybersecurity target: IEC 62443-4-2 SL1, signed images, RDP level 1 provisioned at production.

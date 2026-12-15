# Lyra rev-A Production Test Specification

| Test | Limit |
|---|---|
| T1 Supply 18/24/32 V, reverse -32 V, OVP 33 V, input current | Operates/protected; <= 0.8 A at 18 V, <= 0.6 A at 24 V |
| T2 Rails: +5V, +3V3, +3V3A, VREF, +3V3_F, +3V3_SVC back-power | 5.0 +/-3 %, 3.3 +/-2 %, 3V3A +/-1 %, VREF 3.000 +/-0.1 %; < 10 uA into +3V3_SVC without VBUS |
| T3 Program bootloader + validation firmware via J_SVC | Banner on FT ch B, bootctl.py info on ch A |
| T4 GPIO short, eMMC/NOR/SD, Ethernet+PTP, USB, RTC/LSE, watchdog | All pass |
| T5 DI Type 3 ON >= 11 V / 2 mA, OFF <= 5 V; DO 0.5 A + short trip; relays 2 A; LEDs | Pass |
| T6 Analog two-point calibration: AI 0/5/10 V, 4/12/20 mA +/-0.2 % FS; RTD +/-0.3 C; TC +/-1.5 C; AO +/-0.2 % FS | Pass |
| T7 CAN1/2/3 1 Mbps loopback, RS-485 x2, RS-232 RTS/CTS, encoders 1 MHz, PWM, EtherCAT FULL | Pass |
| T8 Hold-up 10 ms from 20.4 V at full load | No reset, PFAIL interrupt seen, USB/encoder shed |
| T9a Field DI/DO/J_PIO vs logic 500 V AC 60 s | < 1 mA |
| T9b CAN/RS-485 vs logic 1 kV DC | < 10 uA |
| T9c Analog terminals excluded from isolation test | N/A (do not connect) |
| T10 Thermal +40 C rated / +50 C derated | Internal air <= 75 C, parts >= 5 K below DS limit |

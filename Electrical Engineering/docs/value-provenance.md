# Lyra rev-A Value Provenance

| Part / parameter | Value | Source |
|---|---|---|
| U_MCU MCU | STM32F767ZIT6 | ST DS11532 Table 11, KiCad MCU_ST_STM32F7 |
| +5V feedback | 100 k / 24k9, 1.0 V VREF -> 5.016 V | TI LMR33630 datasheet, 0.3 % |
| +3V3 feedback | 100 k / 22k1, 0.6 V VREF -> 3.315 V | TI TPS62826 datasheet, 0.45 % |
| +3V3_F feedback | 100 k / 59k0, 1.225 V VREF -> 3.302 V | TI LM5017 datasheet |
| Analog LDO headroom | 5.0 - 3.3 = 1.7 V >= 0.14 + 0.2 V | TI TPS7A2033 datasheet |
| Hold-up bank | 4 x 470 uF 35 V = 1.88 mF; E = 0.205 J -> 14.2 ms at 14.4 W from 20.4 V | Panasonic EEH-ZA datasheet |
| LSE load caps | 8.2 pF, CL 7 pF, Cstray 3 pF: C = 2(7-3) = 8 pF | ST AN2867 |
| LAN8742A RBIAS | 12.1 k 1 % | Microchip DS00001989A Table 2-6 |
| LAN8742A nINTSEL strap | 10 k to GND = REF_CLK out mode | DS00001989A 3.7.4 |
| HSE oscillator | 8.000 MHz into PH0 (bypass) | spec/electrical.md D1 |
| DI Type 3 | MAX22190, REFDI 10 k | ADI MAX22190 datasheet |
| RTD reference | 400 R 0.1 % 10 ppm | ADI MAX31865 datasheet |
| Relay coil | 5 V, TQ2SA-5V, 2 A contacts | Panasonic TQ2SA datasheet |
| Impedance classes | RMII 50 SE, USB 90 diff, ETH 100 diff, QSPI/SD 50 SE | JLCPCB 6-layer 1.6 mm stackup |
| Copper current widths | 24 V field >= 0.8 mm, relay contacts >= 1.2 mm, logic rails >= 0.4 mm | IPC-2152 <= 20 C rise |
| Enclosure vents | inlet 340 mm2, outlet 712 mm2, slots <= 2.0 mm | spec/interface.yaml vents |

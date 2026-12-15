# Lyra rev-A Deviations

| ID | Item | Change | Reason | Source |
|---|---|---|---|---|
| DV-1 | Qwiic connector on I2C4 | Removed; I2C4 on J_EXP pins 11/12 | No front opening specified | spec/product.md |
| DV-2 | "Rest to header" (USART1, UART4/5, SPI5/6, capture) | Not brought out; J_EXP carries 6 PWM, CAN3, I2C4, PPS_OUT and 2 spares | Pin budget after firmware-fixed pins | spec/electrical.md 1.5 |
| DV-3 | RTC tamper input / supercap | Deleted; CR2032 + BAT54C only | PC13 is B1 (TAMP1) | spec/electrical.md 1.5 |
| DV-4 | Product rating -40..85 C | -25..+50 C ambient with 50 % derate above +40 C; -40..85 C is component grade | Thermal model | spec/electrical.md 1.5 |
| DV-5 | STM32F767ZIT7 alternate | Removed | 216 MHz only on -40..85 C grade | spec/electrical.md 1.5 |
| DV-6 | Two PCA9955B devices | One PCA9955B (U_LED); DI/DO LEDs on field side | LEDs may not sit in isolation keep-out with logic copper | spec/electrical.md 1.5 |
| DV-7 | 12-pin J_RLY, 5-pin J_PIO with FE, 18-pin J_AI | J_RLY1/2 (6+6), J_PIO 4 pins, J_AI 11 pins with 2 LOOP24 | Zoning and loop supply | spec/electrical.md 1.5 |
| DV-8 | Analog LDO from 3.3 V buck | +3V3A LDO fed from +5 V | Headroom | spec/electrical.md 1.5 |
| DV-9 | DI Type 1/3 | Type 3 only | One REFDI value | spec/electrical.md 1.5 |
| DV-10 | SW_RST pinhole | Tact switch under the flap | Flap is removable floor | spec/electrical.md 1.5 |
| DV-11 | FMC SDRAM, LTDC, DCMI, USB HS ULPI, SDMMC2 | Dropped in rev-A | Firmware-fixed pin conflicts | spec/electrical.md 1.2 |
| DV-12 | Warnings marked in spec | MPN and package alternates tracked in docs/datasheets.md; first-article CM/EE review mandatory | Rev-A prototype phase | spec/electrical.md 19 |

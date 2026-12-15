# Lyra rev-A Analog Accuracy Budget

Target: +/-0.2 % full scale at 25 C after per-unit two-point calibration
(zero and full scale stored in EEPROM).

| Stage | Error contribution |
|---|---|
| AI voltage divider 22k1 / 10k, 0.1 % | 0.10 % gain |
| OPA4197 offset / drift | 25 uV typical, < 0.05 % FS after calibration |
| STM32 12-bit ADC INL/DNL + VREF 3.000 V 0.1 % | +/-0.05 % FS |
| 150 R 0.1 % shunt (4-20 mA -> 3.0 V) | 0.10 % |
| RTD MAX31865 + 400 R 0.1 % 10 ppm reference | +/-0.3 C |
| TC MAX31856 + cold-junction isothermal copper | +/-1.5 C |
| AO DAC8760 16-bit INL + 0.1 % reference | +/-0.2 % FS |

Calibration removes offset and gain errors; residual linearity and
temperature drift stay inside the targets over the product rating range.

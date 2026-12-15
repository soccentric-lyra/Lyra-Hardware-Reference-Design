# Lyra rev-A Requirements

| ID | Domain | Requirement | Quantitative Limit | Source | Verification Gate |
|---|---|---|---|---|---|
| R-001 | Product | STM32F767ZIT6 chip-down industrial I/O controller, rev-A | LQFP-144, -40..85 C component grade | spec/product.md | check_mcu_pins.py |
| R-002 | Product | Board outline and thickness | 152 x 100 mm, 1.6 +/-0.10 mm, 6 layers | spec/interface.yaml | check_placement.py |
| R-003 | Product | Assembly variants STD and FULL (FULL adds EtherCAT) | 2 variants | spec/electrical.md 1.2 | check_bom.py |
| R-004 | Power | Logic supply input 18-32 V DC, reverse and surge protected | 0.6 A at 24 V / 0.8 A at 18 V | spec/electrical.md 6.1 | check_power.py |
| R-005 | Power | +5 V and +3V3 rails | 5.0 V +/-3 %, 3.3 V +/-2 % | spec/electrical.md 6.1 | check_power.py |
| R-006 | Power | Analog 3.3 V LDO and 3.000 V reference | LDO headroom >= Vdo+0.2 V; VREF 3.000 V +/-0.1 % | spec/electrical.md 6.1 | check_power.py |
| R-007 | Power | Hold-up 10 ms from 20.4 V at 14.4 W | 4 x 470 uF 35 V | spec/electrical.md 6.2 | check_power.py |
| R-008 | Debug | SWD/SWO via TC2030 pads, 10-pin DNP header and FT4232H | 10-pin Cortex + TC2030 | spec/electrical.md 2 | check_pin_map.py |
| R-009 | Programming | HWLINK USART3, SWD, USB DFU via BOOT0 switch | PD8/PD9, BOOT0 | spec/electrical.md 7.1 | check_mcu_pins.py |
| R-010 | Debug UART | USART6 debug console and USART3 HWLINK through FT4232H | PG14/PG9, PD8/PD9 | spec/electrical.md 7.1 | check_pin_map.py |
| R-011 | Storage | 4 GB industrial eMMC on SDMMC1 4-bit | 4-bit, 4 GB | spec/electrical.md 5.1 | check_bom.py |
| R-012 | Storage | 16 MB QSPI NOR and microSD on SPI4 | SOIC-8, SPI mode | spec/electrical.md 5.1 | check_pin_map.py |
| R-013 | Ethernet | LAN8742Ai 10/100 PHY with RMII and IEEE 1588 PPS | industrial -40..85 C | spec/electrical.md 5.1 | check_straps.py |
| R-014 | Ethernet | Optional EtherCAT LAN9252 and two RJ45 (FULL) | SPI3, 2 ports | spec/electrical.md 8.4 | check_bom.py |
| R-015 | Field I/O | 16 isolated 24 V DI, IEC 61131-2 Type 3 | 2 x MAX22190 | spec/electrical.md 8.6 | check_creepage.py |
| R-016 | Field I/O | 8 isolated 24 V high-side DO 0.5 A | MAX14912 | spec/electrical.md 8.6 | check_pinouts.py |
| R-017 | Relays | 4 x 2 A SELV relays, K1-K4, terminals J_RLY1/2 | <= 30 V, 2 A | spec/electrical.md 5.1 | check_bom.py |
| R-018 | Analog In | 4 AI 0-10 V / 4-20 mA, 2 RTD, 2 TC, loop supply | OPA4197, MAX31865, MAX31856 | spec/electrical.md 8.8 | check_pinouts.py |
| R-019 | Analog Out | 2 AO 0-10 V / 4-20 mA with DAC8760 | 16-bit, V/I output | spec/electrical.md 8.9 | check_pinouts.py |
| R-020 | Comms | 2 isolated CAN (ISOW1044), CAN3 header, 2 isolated RS-485 (ADM2587E) | 1 kV DC isolation | spec/electrical.md 8.10 | check_creepage.py |
| R-021 | Comms | 1 RS-232 local non-isolated link (TRS3232E) | local equipment only | spec/electrical.md 8.10 | check_pinouts.py |
| R-022 | Motion | 2 RS-422 encoders (AM26LV32), 6 PWM and CAN3 on J_EXP | timer encoder mode | spec/electrical.md 8.11 | check_pin_map.py |
| R-023 | UI | 37 status LEDs, TCA6416A expander, PCA9955B driver, EEPROM, TMP1075 | I2C2 0x20/0x48/0x50/0x60 | spec/electrical.md 7.2 | check_i2c.py, check_leds.py |
| R-024 | Mechanical | 152 x 100 PCB in 9-module 157.5 x 106 x 37 DIN housing | IP20, TS35 rail | spec/mechanical.md | check_openings.py |
| R-025 | Mechanical | Real PCB STEP fit check 11/11 against real enclosure solids | 0 NOT VERIFIED connectors | spec/mechanical.md 9 | fit-check.txt |
| R-026 | Compliance | IEC 61131-2, IEC 61010-2-201, EMC, RoHS/REACH, CE/UKCA/WEEE | SELV/PELV only | spec/electrical.md 3 | check_docs.py |
| R-027 | Verification | 0 ERC errors, 0 DRC errors, 0 unconnected, 0 parity | 0 | spec/electrical.md 19 | check_reports.py |
| R-028 | Verification | All 19 verification scripts exist and pass | 19/19 | spec/electrical.md 19.1 | check_tools.py |
| R-029 | Thermal | -25..+50 C ambient, rated to +40 C, 50 % derate +40..+50 C | internal air <= 75 C | spec/mechanical.md 8 | check_openings.py |
| R-030 | Release | CM and enclosure release zips with SHA-256 and README | 2 zips | spec/electrical.md 17 | make release |

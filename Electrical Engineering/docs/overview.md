# Lyra rev-A

Product: Lyra  
Revision: A

## Board

- Size: 152.0 x 100.0 mm, 6 layers, 1.6 mm
- Corner radius: 1.5 mm
- Max component height: 20.0 mm top, 2.5 mm bottom
- Mounting holes: 3
- Edge connectors: 0
- LEDs: 37

## Design

- Parts: 341 (ALL, FULL variants)
- Nets: 389

## Schematic sheets

| # | Sheet | Content |
|---|---|---|
| 8.1 | Power | 24 V input, protection, hold-up, 5 V / 3.3 V / analog / field rails (64 parts) |
| 8.2 | MCU | STM32F767ZIT6, clocks, reset, boot, SWD, LEDs and decoupling (25 parts) |
| 8.3 | Memory | eMMC 4-bit, QSPI NOR 16 MB, microSD on SPI4 (11 parts) |
| 8.4 | Ethernet | LAN8742Ai + RJ45 and LAN9252 EtherCAT option (FULL) (18 parts) |
| 8.5 | USB_Service | FT4232H service port, back-power isolation, user USB-C (33 parts) |
| 8.6 | Field_DIO | Isolated 16 DI, 8 DO, field 3.3 V and field LEDs (60 parts) |
| 8.7 | Relays | ULQ2003A relay driver, K1-K4, relay terminals (8 parts) |
| 8.8 | Analog_In | AI protection / shunts / buffers, RTD x2, TC x2, loop supply (39 parts) |
| 8.9 | Analog_Out | DAC8760 x2, AVDD filters and AO terminals (11 parts) |
| 8.10 | Comms | Isolated CAN x2, CAN3, isolated RS-485 x2, RS-232 (30 parts) |
| 8.11 | Motion | AM26LV32 x2 encoders, encoder supply, PWM / J_EXP (23 parts) |
| 8.12 | UI | TCA6416A, PCA9955B, EEPROM, temperature sensor, status LEDs (19 parts) |

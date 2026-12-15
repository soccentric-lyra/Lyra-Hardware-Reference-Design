# Lyra rev-A Bring-Up

1. Inspect for shorts on 24V, +5V, +3V3, +3V3A, +3V3_F, 24V_IO_F, LOOP24.
2. Apply 24 V current-limited (100 mA) to J_PWR; confirm +5 V (TP_5V), +3V3 (TP_3V3), +3V3A, VREF (3.000 V), NRST released.
3. Connect service USB-C: +3V3_SVC present, FT4232H enumerates, FT ch A HWLINK and ch B debug USART6 respond.
4. Flash bootloader/factory test image over SWD or DFU; check BOOT0 switch and B1.
5. Check eMMC, QSPI NOR, microSD, Ethernet link + PTP, EtherCAT (FULL).
6. Apply 24 V to J_PIO current-limited; confirm 24V_IO_F, +3V3_F, field DI/DO LEDs.
7. Run analog, comms (CAN/RS-485/RS-232), encoder, PWM and relay tests per docs/test-spec.md.
8. Perform isolation tests T9a/T9b; never apply isolation test to analog terminals (T9c).

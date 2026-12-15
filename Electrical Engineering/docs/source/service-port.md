# Lyra rev-A Service Port

| FT4232H channel | Function | MCU pin |
|---|---|---|
| A | HWLINK USART3 update/factory protocol | PD8 TX / PD9 RX |
| B | Debug console USART6 | PG14 TX / PG9 RX |
| C | MPSSE SWD + SWO | PA13 SWDIO / PA14 SWCLK / PB3 SWO |
| D | Open-drain control: NRST, BOOT0, B1 | NRST / BOOT0 / PC13 |

The FT4232H is cable-powered from J_SVC VBUS (+3V3_SVC). SN74AXC4T774 Ioff
shifters keep the MCU lines high-Z when VBUS is absent; 2N7002 open-drain FETs
prevent back-powering. FTDI EEPROM string is `Lyra-SVC`; the port mapping is
ch A HWLINK, ch B debug, ch C SWD, ch D control.

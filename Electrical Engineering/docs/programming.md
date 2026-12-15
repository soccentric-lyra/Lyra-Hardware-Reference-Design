# Lyra rev-A Programming

- Production path: `provision.sh` over service USB-C (FT4232H).
  - FT ch A (`/dev/ttyUSB0` / COMx): USART3 HWLINK at 115200 into the A/B bootloader (`bootctl.py`).
  - FT ch B: USART6 debug console.
  - FT ch C: MPSSE SWD (OpenOCD) for bootloader/option bytes/RDP.
  - FT ch D: open-drain NRST, BOOT0, B1 control.
- Recovery: BOOT0 switch high + user USB-C ST ROM DFU, or SWD via Tag-Connect TC2030 under the service flap.
- Production programming sets RDP level 1, installs signed bootloader + factory image, reads MAC from 24AA025E48, prints/writes serial label.
- FTDI EEPROM product string: `Lyra-SVC`.

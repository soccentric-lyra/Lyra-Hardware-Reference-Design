# Lyra rev-A Contract Change Proposal

No org firmware contract change is proposed for rev-A. The firmware-fixed pin
assignments in spec/electrical.md D1 are implemented unchanged. Proposed rev-B
items: bring out UART4/UART5/SPI5/SPI6 if a larger package or different pin-mux
is accepted; add analog isolation option; add 4-bit SDMMC2 if firmware frees
PB14/PG9. None are required for rev-A.

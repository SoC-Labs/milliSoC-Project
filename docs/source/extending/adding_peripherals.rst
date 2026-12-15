Adding peripherals
==================

Adding a peripheral requires a complete hardware/software path:

1. Instantiate the RTL and connect the correct bus protocol/bridge.
2. Add the address decode and define initiator permissions and error behavior.
3. Connect clocks, reset, interrupt source/polarity, and any external pins.
4. Update configuration/file lists and the board wrapper/constraints if pins
   are involved.
5. Add core-appropriate base-address and IRQ definitions, then a driver with
   explicit initialization, status, and timeout/error handling.
6. Add a directed simulation that checks register reads/writes, reset values,
   interrupt behavior, and relevant error paths.
7. Verify the peripheral on the target bitstream before documenting hardware
   availability.

Do not treat a register header as proof of integration. Document whether the
block is reachable by R5, M85, DMA, or NPU masters, and whether its external
signals are routed.

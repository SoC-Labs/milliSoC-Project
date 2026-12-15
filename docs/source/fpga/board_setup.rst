Board setup
===========

There is no board-independent FPGA compatibility claim for this repository.
The checked-in board wrapper, XDC/Tcl constraints, generated bitstream, and
physical board revision must match one another.

Before using a board, record the board model/revision, bitstream source commit,
clock frequencies, reset wiring, QSPI device/size, UART connectors and baud
rate, DSTREAM connection, and enabled peripherals. Use the board's reviewed
pinout and recovery procedure; do not infer pin routing from a top-level RTL
port or SDK header.

The firmware verification procedure in
``millisoc_sdk/plans/firmware_verification_procedure.md`` identifies interfaces
that are not routed or not yet verified in the current FPGA wrapper. Confirm
that document and the current constraints before running any test that writes
memory or asserts reset.

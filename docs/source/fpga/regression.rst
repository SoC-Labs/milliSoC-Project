FPGA regression
===============

The SDK includes ``tools/run_fpga_regression.sh`` for running the configured
FPGA app set through the hardware runner. First ensure the target connection,
serial ports, and flash setup are correct, then inspect the script's current
``--list`` output before launching it:

.. code-block:: sh

   cd millisoc_sdk
   bash tools/run_fpga_regression.sh --list
   bash tools/run_fpga_regression.sh

The script's default app list is deliberately narrower than all directories
under ``apps/``. It supports ``--include-reset-control`` to opt into
``reset_control``, which is excluded by default because the script identifies
it as incompatible with the current FPGA boot ROM. Do not opt in without
checking the board image and recovery procedure. Use the script's current
options and app READMEs as authoritative, since the list can change.

Treat each app's exit status and both UART logs as evidence. A timeout, missing
end marker, partial UART, or absent per-core PASS result is not a pass. Review
each test's preconditions before running it on a shared or valuable board.

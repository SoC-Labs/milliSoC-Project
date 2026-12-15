Hardware reset procedures
=========================

Use the reset procedure specified for the exact board and debug setup:

* **Cold start:** power-cycle the board when the test requires a known POR
  state or when the state after a failed test is unknown.
* **Software system reset:** use only when the test is designed to reboot
  through the ROM/QSPI boot path and both UART captures can remain open.
* **Local processor reset:** use only for a test explicitly covering that
  path. Outstanding bus traffic is not documented as safely drained.
* **DAP/debug reset:** behavior depends on the DSTREAM configuration and may
  reset the system; do not assume it is equivalent to POR.
* **Watchdog reset:** test only on a board profile with an approved recovery
  sequence.

Do not use repeated resets as a generic recovery strategy. Preserve logs, note
the reset type and cause, and use the board owner's recovery instructions if
the bootloader does not resume. The reset controller's source-level behavior
is described in :doc:`../boot_and_reset/reset_behavior`.

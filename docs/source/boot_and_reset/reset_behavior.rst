Reset behavior
==============

Reset types
-----------

* **Power-on reset (POR):** Initializes SYSCTRL state and the reset controller.
  It is distinct from a debugger-triggered reset.
* **System reset:** Shared reset path requested by supported system-level
  sources, including watchdog and software SYSCTRL request.
* **R5-local reset:** Resets the R5 processor without intentionally resetting
  the M85.
* **M85-local reset:** Available through the SYSCTRL software reset command.
* **DAP reset:** The debug system can request system reset; the reset controller
  returns an acknowledgement after the reset sequence.

The R5 firmware SYSCTRL view uses reset cause at ``+0x00``, CPUWAIT at
``+0x04``, and the write-one reset command at ``+0x08``. Bit definitions and
reset-cause flags are in ``millisoc_sdk/libs/Drivers/Include/sysctrl.h``.
The reset controller holds requested reset for four input-clock cycles.

Important limitations
---------------------

Local-reset transaction draining is not implemented/verified. Do not use a
local reset while the core has outstanding bus traffic. The reset-control
application is a staged test, not a general recovery mechanism. The checked-in
simulation log reached the software-system-reset phase and watchdog request
but does not demonstrate completion of the final watchdog reset.

For board tests, keep both UART captures active across reboot and use a
board-profile-approved recovery method. The ``warm_boot`` application has
source-level instructions in ``millisoc_sdk/apps/warm_boot/README.md``; it has
not itself been demonstrated on FPGA.

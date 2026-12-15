Reset and clocking
==================

Reset sources
-------------

The reset controller distinguishes shared system reset from local processor
reset. In the current RTL, M85 ``SYSRESETREQ``, watchdog, DAP system-reset, and
SYSCTRL software system-reset requests feed the system-reset path. R5 debug and
software requests can reset the R5 locally; the SYSCTRL software command also
supports an M85-local reset. System reset dominates both local reset outputs.

The reset controller holds a requested reset for four input-clock cycles.
Reset state is initialized by active-low ``nPORESET``. The SYSCTRL register
layout is ``reset_info`` at offset ``0x00``, ``cpu_mx_wait`` at ``0x04``, and
``reset_command`` at ``0x08``. Software reset-command bits are defined in
``millisoc_sdk/libs/Drivers/Include/sysctrl.h``; use those definitions rather
than hard-coded writes.

The bootloader owns the normal M85 release sequence through CPUWAIT. Local
reset should not be requested during active traffic: the current design does
not establish that outstanding bus transactions drain first. Warm-reset
retention, DAP acknowledgement, and watchdog recovery must be verified for the
selected board and bitstream before relying on them.

Clocking
--------

The subsystem and external-memory/peripheral clocks are configured by the
system/board integration. Simulation models and an FPGA wrapper may use
different clock rates. Do not infer real-time frequency or timing closure from
firmware progress alone; record actual clocks from the board configuration.

See :doc:`../boot_and_reset/reset_behavior` for the boot/reset procedure and
the project's reset test limitations.

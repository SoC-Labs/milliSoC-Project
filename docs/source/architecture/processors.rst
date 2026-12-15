Processors
==========

The baseline integrates two processor classes with different responsibilities
and memory views.

Arm Cortex-R5
-------------

The R5 is the system master. It starts at the boot ROM, runs the second-stage
bootloader, initializes the boot path, preloads both application images, and
then branches into the R5 application. Its local code view is at ``0x00000000``;
the bootloader's DMA-visible ATCM alias is ``0x80000000``.

The current R5 configuration uses 64 KiB ATCM and 32 KiB BTCM. The R5 firmware
uses the Arm mode build, PL192 VIC driver, DMA350 driver, and R5-specific
memory/interrupt headers.

Arm Cortex-M85
--------------

The M85 is the programmable application and data-processing core. It starts
held by SYSCTRL CPUWAIT and is released by the R5 bootloader after ITCM is
loaded. The current RTL configures 64 KiB ITCM and 64 KiB DTCM. Firmware is
built in Thumb mode with the in-tree M85 CMSIS/device startup.

Coordination
------------

Both cores can run application code concurrently. The SDK includes MHU-based
tests and bounded handshakes, but applications must define their own protocol,
ownership rules, memory barriers, and timeout behavior. Do not assume shared
memory is coherent or that either core can access the other's private TCM.

See :doc:`../boot_and_reset/index` for the boot sequence and
:doc:`memory` for the distinct address maps.

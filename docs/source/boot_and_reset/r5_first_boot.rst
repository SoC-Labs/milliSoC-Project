R5-first boot
=============

1. On reset, the R5 fetches the bootloader from the boot ROM at
   ``0xFFFF0000``. The boot-ROM RTL source is generated from
   ``millisoc_sdk/bootloader/``.
2. The bootloader initializes UART and caches, configures the QSPI path, and
   enables vectored interrupts in the R5 system-control register.
3. It reads M85 offset/size from flash address ``0x60000000`` and copies the
   M85 payload to ITCM address ``0x00000000`` using DMA350.
4. It reads the R5 offset/size and copies the R5 payload to the ATCM alias at
   ``0x80000000``. DMA completion is handled by the R5 VIC path.
5. After both copies complete, the bootloader holds and resets the M85, then
   clears SYSCTRL CPUWAIT to release it from its freshly loaded ITCM image.
6. The R5 invalidates its instruction cache and branches to its own image at
   address zero.

The M85 can start before the preload has finished; the bootloader's final
hold/reset/release sequence ensures it restarts against the newly loaded
payload. UART messages such as ``Preload ITCM...`` are useful stage indicators,
but a stuck processor must be diagnosed with transaction logs as well as UART.

See :doc:`flash_image` for the payload offsets and
:doc:`m85_release` for CPUWAIT behavior.

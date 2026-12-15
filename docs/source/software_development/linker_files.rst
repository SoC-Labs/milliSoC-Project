Linker and scatter files
========================

Arm Compiler uses scatter files rather than GNU linker scripts in the
supported flow:

* ``millisoc_sdk/scatter/M85/armclang.scat`` places M85 code/rodata in ITCM
  from address zero and writable data in M85 DTCM.
* ``millisoc_sdk/scatter/R5/armclang.scat`` places the R5 application in its
  ATCM view at address zero and writable sections in BTCM.
* ``millisoc_sdk/scatter/R5/armclang_bootrom.scat`` builds the second-stage
  bootloader for the boot-ROM image.

The Makefiles currently refer to these scatter files through hard-coded
absolute paths. Relocating the checkout can therefore break linking until the
paths are corrected.

If TCM capacities or origins change, update processor integration, SDK
memory-map headers, scatter files, bootloader DMA destinations, and tests
together. A linker success does not prove that the configured memory is
present or visible on the chosen bus.

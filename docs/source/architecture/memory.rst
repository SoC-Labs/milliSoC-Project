Memory map
==========

The processors have distinct private TCMs plus a shared-SRAM window. The
addresses below are source configuration, not a guarantee that every access
path is connected or that a programmed FPGA bitstream matches the current
checkout.

.. list-table::
   :header-rows: 1
   :widths: 20 24 24 32

   * - Region
     - M85 view
     - R5 view
     - Source capacity / notes
   * - M85 ITCM
     - ``0x00000000``
     - Not the R5 application view
     - 64 KiB; M85 vectors and code.
   * - M85 DTCM
     - ``0x20000000``
     - Not assumed visible
     - 64 KiB; private data and stack.
   * - R5 ATCM
     - Not assumed visible
     - ``0x00000000``
     - 64 KiB; R5 code and vectors.
   * - R5 BTCM
     - Not assumed visible
     - ``0x20000000``
     - 32 KiB; R5 local data memory.
   * - Shared SRAM
     - ``0x30000000``
     - ``0x30000000``
     - Generic wrapper source implies 128 KiB, while NIC400 decodes a 1 MiB window. Capacity and alias behavior require bitstream qualification.
   * - QSPI XiP
     - ``0x60000000``
     - ``0x60000000``
     - SDK map exposes a 4 MiB window. Core and NPU access rights differ.
   * - R5 ATCM DMA alias
     - Not applicable
     - ``0x80000000``
     - Bootloader uses this alias to preload the R5 image.
   * - Boot ROM
     - Not applicable
     - ``0xFFFF0000``
     - Reset/boot image location for the R5.

The TCM capacities are configured in the Cortex-M85 and R5 subsystem RTL. The
shared-SRAM depth is derived from the wrapper's ``ADDR_WIDTH=17`` generic
64-bit memory slicing; the decoded bus window is larger. The 128 KiB figure is
therefore a source-derived expectation, not a measured FPGA limit. Do not use
the decoded window size as physical capacity or characterize aliases on a
board without an approved test range.

The SDK scatter files place M85 read-only sections at address zero and M85
read/write data in DTCM. R5 code is linked at zero and writable data in its
local data-memory view. See :doc:`../software_development/linker_files`.

No system-wide cache-coherency guarantee is documented. Apply the relevant
cache maintenance and barriers when DMA or another bus master shares buffers.
For the detailed source maps, see the two core-specific
``sys_memory_map.h`` files in ``millisoc_sdk/libs/Device/``.

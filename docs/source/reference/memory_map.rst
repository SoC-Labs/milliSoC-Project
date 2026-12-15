Memory map
==========

The maps in firmware are core-specific. These are base addresses and
source-derived capacities for the current configuration; decode/visibility
must be verified for the target bitstream.

.. list-table::
   :header-rows: 1
   :widths: 18 20 20 42

   * - Region
     - Base
     - Capacity/window
     - Notes
   * - M85 ITCM
     - ``0x00000000``
     - 64 KiB
     - M85 private instruction memory; M85 application origin.
   * - M85 DTCM
     - ``0x20000000``
     - 64 KiB
     - M85 private data memory.
   * - R5 ATCM
     - ``0x00000000`` local; ``0x80000000`` DMA alias
     - 64 KiB
     - R5 app is linked at its local address zero.
   * - R5 BTCM
     - ``0x20000000``
     - 32 KiB
     - R5 private data memory.
   * - Shared SRAM
     - ``0x30000000``
     - 128 KiB source-derived; 1 MiB decoded
     - Capacity and alias behavior require bitstream qualification.
   * - Timers/UART/GPIO/SPI
     - ``0x40000000`` region
     - Peripheral windows
     - Header entries do not guarantee each block or its pins are integrated.
   * - DMA/QSPI/VIC/SYSCTRL
     - ``0x44000000`` region
     - Peripheral windows
     - See per-core headers for exact bases.
   * - QSPI XiP
     - ``0x60000000``
     - 4 MiB current SDK window
     - External flash itself may be larger; target access varies by master.
   * - Boot ROM
     - ``0xFFFF0000``
     - Decode capacity is not stated in the SDK header
     - R5 boot image location; generated source image is smaller.

For detailed definitions use
``millisoc_sdk/libs/Device/M85/exectb_mcu/Include/sys_memory_map.h`` and
``millisoc_sdk/libs/Device/R5/Include/sys_memory_map.h``, then reconcile those
with RTL decode, processor access, DMA/NPU visibility, and the scatter files.
The shared-SRAM figure is derived from the wrapper's 64-bit memory slicing;
the larger decoded window does not establish physical capacity.

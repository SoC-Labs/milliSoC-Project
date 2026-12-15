Changing memory
===============

Treat a memory-size or address change as a cross-layer interface change. Update
and verify, as applicable:

1. RTL memory parameters, wrapper slicing, generated interconnect decode,
   initiator permissions, arbitration, and reset/initialization behavior.
2. M85 and R5 memory-map headers independently; they need not have identical
   visibility.
3. Arm scatter files, bootloader copy destination and size units, image
   preamble/tooling, and any model or application placement.
4. Simulation models, testbench preload/range checks, firmware tests, and
   board constraints/configuration.
5. Cacheability, DMA/NPU visibility, alignment, synchronization, and any
   required data-cache clean/invalidate operations.

Use source elaboration and directed tests to confirm the exact byte capacity
and boundaries. A decode window is not necessarily the physical memory size:
the current shared-SRAM wrapper's source-derived 128 KiB capacity is smaller
than its 1 MiB decoded window. Do not claim physical sizing or alias behavior
from the map alone.

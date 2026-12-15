Interconnect and peripherals
============================

The current system integrates a NIC400 main interconnect with AXI connections
for the R5, M85, DMA350, debug access, QSPI, shared SRAM, and other targets.
The R5 real-time peripheral subsystem also has its own peripheral-facing path.
The QSPI controller exposes an AHB flash path and a separate configuration
interface. SYSCTRL and peripheral register blocks are accessed through APB
bridges.

The main firmware-visible windows include shared SRAM at ``0x30000000``, the
peripheral region beginning at ``0x40000000``, system/DMA control around
``0x44000000``, and the QSPI XiP window beginning at ``0x60000000``. Exact
decode sizes and initiator permissions must be taken from the generated
interconnect configuration for the selected build.

Do not infer access rights from an address existing in a software header.
Private TCMs, DMA, debug APs, and the NPU have different master ports and
reachability. In particular, the SDK documents that M85 QSPI-controller
register access is unavailable in the current FPGA configuration and that
Ethos-U85 XiP access is not available in the current target path.

Address decoding does not itself prove a peripheral is connected to external
pins, initialized, or safe to exercise. See
:doc:`../reference/peripherals` and the FPGA feasibility notes in
``millisoc_sdk/plans/firmware_verification_procedure.md``.

Interrupts
==========

The R5 uses a PL192 Vectored Interrupt Controller (VIC), not a GIC-400. The
bootloader enables vectored interrupts and services DMA350 channel-0 completion
through the VIC. Firmware uses the SDK PL192 driver and R5 interrupt map.

The M85 uses its NVIC for processor external interrupts. Its device header has
an M85-specific interrupt enumeration; these IRQ numbers are not interchangeable
with the R5 PL192 source numbers.

The R5 SDK interrupt map lists peripheral sources through IRQ 63, but the
current driver and integration must be checked for VIC0/VIC1 support before
using high-numbered sources. The firmware verification notes identify R5 VIC1
delivery as an unresolved integration/testing item. Confirm source wiring,
polarity, level/edge semantics, clearing behavior, and destination core in RTL
before enabling an interrupt.

Use the IRQ definitions in ``millisoc_sdk/libs/Device/R5/Include/irq_map.h``
and the M85 device header for the relevant core. Do not copy a number from one
map into the other.

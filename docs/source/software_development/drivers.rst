Drivers
=======

The SDK includes in-tree CMSIS headers and device/startup support for M85 and
R5. Relevant platform drivers include PL192 VIC (R5), DMA350, QSPI, SYSCTRL,
UART, timers, MHU, and Ethos-U85 support. Include the header for the processor
being built; don't mix R5 and M85 interrupt or memory-map definitions.

The R5 bootloader uses DMA350 and the PL192 VIC to copy the images and service
the transfer-completion interrupt. The M85 device uses the NVIC. SYSCTRL
register offsets and reset bits are declared in
``millisoc_sdk/libs/Drivers/Include/sysctrl.h``.

Register definitions are only a software contract. In particular, firmware
verification notes say some FPGA wrapper interfaces (including UART1/GPIO/SPI
pins) are not routed, and PL011 is not integrated. Check the current RTL,
board wrapper, pin constraints, clock/reset, and initiator permissions before
using a driver on hardware.

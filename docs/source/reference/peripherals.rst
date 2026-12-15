Peripheral reference
====================

The R5 and M85 headers contain platform register definitions. The following
addresses are a navigation aid, not a statement that all blocks are usable on
every target:

.. list-table::
   :header-rows: 1
   :widths: 27 24 49

   * - Block
     - Base address
     - Integration note
   * - CMSDK UART0
     - ``0x40005000``
     - Used for firmware console output; core UARTs are separately routed in the FPGA wrapper.
   * - CMSDK UART1
     - ``0x40006000``
     - SDK map entry; current wrapper pins are not routed.
   * - Watchdog / RTC / SPI
     - ``0x40007000`` / ``0x40008000`` / ``0x40009000``
     - SPI pins are not routed in the documented wrapper; watchdog/RTC tests need board-specific recovery/timebase.
   * - PL011 UART
     - ``0x4000A000``
     - Not integrated in the current peripheral RTL; map entry is not evidence of availability.
   * - GPIO0 / GPIO1
     - ``0x40010000`` / ``0x40020000``
     - Current wrapper GPIO pins are not routed.
   * - MHU send/receive
     - ``0x40040000`` / ``0x40060000``
     - Used for interprocessor signaling; verify channel/source mapping.
   * - DMA350
     - ``0x44000000``
     - Bootloader uses channel 0 completion; channel reachability is master-specific.
   * - QSPI controller
     - ``0x44010000``
     - Controller/register visibility differs by initiator.
   * - PL192 VIC
     - ``0x44020000``
     - R5 interrupt controller; check VIC0/VIC1 routing.
   * - SYSCTRL
     - ``0x44030000``
     - CPUWAIT, reset command and reset-cause registers.
   * - Ethos-U85 control
     - ``0x44032000``
     - Presence of the register window does not establish working inference.

The firmware verification procedure identifies current wrapper limitations
and test preconditions. Always check the selected RTL, board wrapper,
constraints, core-specific IRQ map, and target bitstream before using a
peripheral.

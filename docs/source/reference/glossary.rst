Glossary
========

.. glossary::

   SoC
      System-on-Chip: a system that combines processors, memories, and
      peripheral/accelerator hardware on one integrated design.

   RTL
      Register-transfer level: Verilog/SystemVerilog source that describes
      hardware behavior and structure.

   Firmware
      Software, usually C in this project, that runs on a processor inside the
      SoC.

   Testbench
      A simulation program that instantiates the design, drives inputs, and
      checks or records behavior.

   Submodule
      A Git repository nested inside another Git repository. The parent
      records a specific submodule commit rather than the submodule's files.

   Bootloader
      Program that runs early after reset and loads or starts the main
      application. Here the R5 bootloader copies both core images from QSPI
      into TCM.

   DMA
      Direct Memory Access: a hardware engine that transfers data between
      memory/peripheral addresses without the CPU copying each word.

   AXI
      Advanced eXtensible Interface: a bus protocol used for high-performance
      transfers between processors, DMA, memory, and peripherals.

   AHB
      Advanced High-performance Bus: a bus protocol used by the QSPI flash
      data path in this design.

   APB
      Advanced Peripheral Bus: a simpler bus used for many control/status
      registers.

   Bitstream
      Configuration data programmed into an FPGA to implement a hardware
      design.

   CPUWAIT
      Processor hold input. In milliSoC, SYSCTRL uses it to keep the M85 from
      starting until the R5 bootloader releases it.

   Core
      A processor unit that executes instructions. milliSoC has an R5 core and
      an M85 core; the word ``core`` is often used as shorthand for either
      processor in the firmware and simulation logs.

   Bus
      A hardware connection and protocol used to transfer data between
      processors, memories, and peripherals.

   Memory-mapped register
      A peripheral control/status value accessed by reading or writing a
      particular address, rather than by calling an ordinary software
      function.

   milliSoC
      Configurable SoC reference platform maintained by SoC Labs.

   ATCM
      TCM A. The R5 uses it as its local instruction/code memory in this
      configuration.

   BTCM
      TCM B. The R5 uses it as its local data memory in this configuration.

   ITCM
      Instruction tightly coupled memory; used by the M85 application.

   DTCM
      Data tightly coupled memory; used by the M85 application.

   TCM
      Tightly coupled memory, a low-latency processor-local memory resource.

   TCMC
      Tightly Coupled Memory Controller; specific behavior depends on the
      processor integration.

   QSPI
      Quad Serial Peripheral Interface; used here for external flash access.

   VIC
      Vectored Interrupt Controller; the R5 uses a PL192 VIC.

   NVIC
      Nested Vectored Interrupt Controller integrated with the M85.

   MHU
      Message Handling Unit; provides interprocessor signaling channels.

   DAP
      Debug Access Port used by external debug tooling.

   NPU
      Neural Processing Unit or other configurable accelerator subsystem.

   Tarmac
      Arm processor instruction/trace logging format used by simulation
      integrations.

   XiP
      Execute in Place; fetching instructions or accelerator data directly
      from a memory-mapped flash window.

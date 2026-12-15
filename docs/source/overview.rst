milliSoC overview
=================

milliSoC is a reusable, configurable real-time Edge AI System-on-Chip
reference platform developed by SoCLabs at the University of Southampton.

The baseline platform integrates:

* An Arm Cortex-R5 system master.
* An Arm Cortex-M85 application processor.
* A replaceable AI accelerator interface, with an Ethos-U85 demonstrator being
  integrated.
* Boot ROM, QSPI flash, private TCMs, shared SRAM, system peripherals, DMA,
  and a PL192 vectored interrupt controller.

The verified baseline uses an R5-first boot flow. The R5 runs a second-stage
bootloader from boot ROM, reads a flash preamble, DMA-loads both core images,
and releases the M85 from CPUWAIT.

What this means when you work in the repository
-----------------------------------------------

The project has two kinds of source that newcomers often edit:

* **Firmware:** C code for the R5 or M85, usually under
  ``millisoc_sdk/apps/``. It is compiled into images that the bootloader loads.
* **Hardware (RTL):** Verilog/SystemVerilog and integration configuration,
  mainly in ``millisoc_tech/``. RTL changes affect what the simulated or
  synthesized SoC actually contains.

The top-level testbench connects the RTL to simulation models and loads the
firmware image. A normal development loop is: build and run the known-good
``hello`` simulation, change one thing, run the smallest relevant test, then
inspect both processor UART logs and the full simulation log.

You can use the platform without first learning every bus or memory detail.
Start with :doc:`getting_started/index`, then follow
:doc:`getting_started/development_workflow`. For short definitions, see the
:doc:`reference/glossary`.

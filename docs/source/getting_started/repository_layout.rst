Repository layout
=================

The repository is a top-level integration project. Most RTL and flow technology
is maintained in Git submodules.

.. list-table::
   :header-rows: 1
   :widths: 30 70

   * - Path
     - Purpose
   * - ``millisoc_tech/``
     - milliSoC RTL and licensed-IP integration.
   * - ``millisoc_sdk/``
     - Bare-metal applications, bootloader, CMSIS/device headers, and drivers.
   * - ``soctools_flow/``
     - Project setup, filelist compilation, and shared build scripts.
   * - ``rtl_primitives_tech/``
     - RTL primitives.
   * - ``generic_lib_tech/``
     - Generic library components.
   * - ``asic_library_tech/`` and ``asic_flow/``
     - ASIC library and flow dependencies.
   * - ``makefile`` and ``flows/``
     - Top-level make targets and flow includes.
   * - ``flist/``
     - Top-level simulation filelists.
   * - ``verif/``
     - Simulation testbench, reset/control support, and trace monitors.
   * - ``top/`` and ``system/``
     - Generated defines and generated boot-ROM sources.
   * - ``simulate/``
     - Simulation build and per-test output.

Important source and output paths
-----------------------------------------

The normal hello simulation uses:

* ``millisoc_sdk/apps/hello/`` for the Cortex-M85 and Cortex-R5 sources.
* ``millisoc_sdk/build/hello/`` for SDK build artifacts.
* ``simulate/sim/build/`` for the compiled RTL simulation.
* ``simulate/sim/hello/image.hex`` for the combined flash image.
* ``simulate/sim/hello/logs/run_hello.log`` for the combined run log.
* ``simulate/sim/hello/logs/uart_R5.log`` and ``uart_M85.log`` for core UART
  output.

``top/logical/gen_defines.v``, ``system/src/bootrom/``, and ``simulate/`` are
generated or build-dependent paths. Do not edit or commit generated boot-ROM
or simulation files.

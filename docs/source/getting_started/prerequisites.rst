Prerequisites
=============

Required for RTL simulation
---------------------------

The default verified environment requires:

* A Unix-like shell, Make, Python 3, and Git.
* Synopsys VCS.
* The licensed Arm IP library selected by ``ARM_IP_LIBRARY_PATH``.
* Arm DS-6 tools, including ``armclang``, ``armlink``, and ``fromelf``.
* Python 3 with ``jinja2`` available to generate the boot ROM during the RTL
  compile flow.

The ``ARM_IP_LIBRARY_PATH`` must provide the Cortex-M85, Cortex-R5,
Corstone-101, and SIE300 IP referenced by ``millisoc.config``. In particular,
the configuration uses:

* Cortex-M85 AT640 for the application processor.
* Cortex-R5 AT575 for the real-time system processor.
* Cortex-M85 and R5 ETM components for trace support.
* Corstone-101 peripheral components.
* BP301 SIE300 for shared-SRAM integration.

Arm IP is not included in this repository. Build and simulation failures that
report missing licensed RTL or Tarmac libraries are environment problems, not
application problems.

These are licensed commercial tools and IP, not Python packages that can be
installed from this repository. If you do not already have access, ask your
project or laboratory administrator for the supported tool versions, license
setup, and Arm IP directory. Do not copy IP into the repository.

Required for firmware builds
----------------------------

Add Arm DS-6 to ``PATH`` and use the SDK ``ds6`` flow. The SDK Makefile defines
the working toolchain directly; the old DS-5, GCC, and Keil branches are not
supported build paths.

Python 3 is used for flash-image concatenation and boot-ROM generation.

Optional for FPGA workflows
---------------------------

Hardware bring-up additionally requires:

* A milliSoC FPGA board and programmed target bitstream.
* An Arm DSTREAM or compatible debugger connection.
* Serial ports for the Cortex-M85 and Cortex-R5 UARTs.
* PySerial for Python-based UART capture.
* Optional Vela 5.2 tooling for compiling Ethos-U85 model images.

FPGA availability does not by itself establish that a firmware test is
verified on a particular bitstream. Record the board profile and bitstream
with hardware results.

FPGA workflows
==============

The repository includes FPGA-oriented software and scripts, but a successful
firmware build is not FPGA validation. Board availability, matching bitstream,
Arm DSTREAM configuration, UART routing, and IP licensing are prerequisites.

The documented hardware runner can flash a combined image and capture two
UARTs. Follow the board-specific setup and recovery process supplied with your
target; the serial/debug defaults in the Makefile are environment-specific.

The project-root target ``make fpga_build`` invokes the current MPS3 Vivado
script. It is a board-specific implementation flow, not a hardware test or
qualification result. Review its device part, top module, constraints, and
board configuration before using it; see :doc:`../reference/commands`.

.. toctree::
   :maxdepth: 2

   board_setup
   flashing
   uart_capture
   hardware_reset
   regression

FPGA workflows
==============

The repository includes FPGA-oriented software and scripts, but a successful
firmware build is not FPGA validation. Board availability, matching bitstream,
Arm DSTREAM configuration, UART routing, and IP licensing are prerequisites.

The documented hardware runner can flash a combined image and capture two
UARTs. Follow the board-specific setup and recovery process supplied with your
target; the serial/debug defaults in the Makefile are environment-specific.

.. toctree::
   :maxdepth: 2

   board_setup
   flashing
   uart_capture
   hardware_reset
   regression

RTL simulation
==============

The simulation flow builds the RTL testbench and a dual-core firmware image,
then runs the design against behavioral models for external devices such as
QSPI flash. VCS is the repository's verified simulator workflow.

Start with :doc:`build_and_run` and the ``hello`` application. Inspect the
complete run log and both UART logs before concluding that a test passed.

The testbench includes a DAP functional test, UART capture, and per-port AXI
transaction logs. These are useful diagnostics, but they do not establish
FPGA behavior or qualify bitstream-specific memory limits.

.. toctree::
   :maxdepth: 2

   build_and_run
   testbench
   logs_and_traces
   available_tests

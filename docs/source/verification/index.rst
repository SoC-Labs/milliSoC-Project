Verification
============

Verification claims must identify their evidence level and exact source,
configuration, and test artifact. A source review, successful firmware build,
RTL simulation, and FPGA run answer different questions; none implies the
others passed.

The firmware verification procedure is a test plan, not a result report. Use
the application catalogue for test intent and the FPGA procedure for board
preconditions. Record blocked tests as blocked rather than silently omitting
them.

.. toctree::
   :maxdepth: 2

   evidence_levels
   test_catalog
   reporting

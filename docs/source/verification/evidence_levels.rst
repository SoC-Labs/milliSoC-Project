Evidence levels
===============

Use precise labels when describing platform status:

* **Source-derived:** behavior or capacity inferred from checked-in RTL,
  configuration, or firmware. It may differ from the programmed bitstream.
* **Build-checked:** the stated command completed for the stated inputs.
  Compilation does not prove runtime behavior.
* **RTL-simulated:** the named test passed in the stated simulator with logs
  reviewed. This does not establish FPGA timing, board routing, or silicon
  behavior.
* **FPGA-executed:** the named image ran on a specified board and bitstream
  with retained logs. This still does not imply synthesis/timing sign-off.
* **Synthesized/timing-checked:** the stated implementation flow completed
  with reports reviewed for the exact target and constraints.
* **Hardware-qualified:** the behavior was validated under a documented
  hardware procedure with configuration, instrumentation, and pass criteria.

Always state scope and limits. For example, a successful in-range SRAM smoke
access is not a capacity or alias test. A firmware source file containing
inference vectors is not evidence that inference passed.

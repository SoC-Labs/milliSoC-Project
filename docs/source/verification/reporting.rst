Reporting results
=================

For each run, record:

* source revision/submodule revisions, firmware image hash/build ID, simulator
  or board/bitstream identity, configuration, and tool versions;
* exact command, operator, date/time, test preconditions, and any board
  fixtures;
* process exit status, complete console log, and all per-core UART logs;
* test ID, per-core terminal PASS/FAIL result, timeout or recovery events, and
  unresolved issues.

For RTL simulation, preserve ``run_<TESTNAME>.log``, UART logs, and relevant
AXI/trace logs under ``simulate/sim/<TESTNAME>/logs/`` (the AXI logs may be
alongside the run directory depending on the flow). For FPGA, the hardware
runner writes ``flash.log`` and UART logs under
``millisoc_sdk/build/<TESTNAME>/``.

A PASS requires the test's own terminal criteria and successful flow exit. A
boot banner, end marker, or absence of a printed FAIL line is not sufficient
by itself. Treat missing UARTs, missing per-core results, missing end marker,
or timeout as failure/incomplete evidence. If preconditions are unknown,
report BLOCKED and explain what is missing.

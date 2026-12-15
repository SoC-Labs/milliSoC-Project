Testbench
=========

Top-level and inputs
--------------------

The simulation top is ``millisoc_tb`` in
``verif/testbench/millisoc_tb.sv``. It instantiates the milliSoC DUT,
clock/reset support, the behavioral SST26VF064B QSPI flash model, and a DAP
SWD/JTAG functional model. The combined firmware image must be present as
``image.hex`` in the per-test run directory; the testbench loads it into the
flash model at startup.

The DAP BFM checks the debug port and selected AP register/memory accesses.
Its checks run alongside the firmware and have a bounded completion timeout.
A DAP-BFM failure or timeout terminates simulation with a fatal error.

UART capture and test completion
--------------------------------

The testbench captures the R5 UART and M85 UART separately:

* ``logs/uart_R5.log``
* ``logs/uart_M85.log``

The UART monitor writes decoded text both to its log and to the simulator
console. The firmware test-end byte is ``0x04``. The testbench synchronizes
and latches each core's end indication, and calls ``$stop`` only after both
cores have signaled completion. Consequently, a core's end marker alone is
not proof that the other core completed.

The normal ``run_vcs`` target feeds ``quit`` to the simulator's interactive
stop prompt, allowing the batch command to finish after the testbench reaches
``$stop``.

Bus and trace instrumentation
-----------------------------

The testbench instantiates AXI loggers on five ports: R5 master, R5
subordinate, R5 peripheral, M85 master, and DMA. See
:doc:`logs_and_traces` for filenames and interpreting their events.

Trace signals from the trace port and internal M85 ITM/M85 ETM/R5 ETM paths
are sampled by the testbench. Passing the ``TRACE`` plusarg enables
end-of-test checks that each trace source produced accepted samples. This is
additional trace-path evidence; it does not replace physical trace capture
on hardware.

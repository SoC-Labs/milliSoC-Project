Adding applications
===================

Create ``millisoc_sdk/apps/<name>/`` with the core-specific source files
``<name>_M.c`` and ``<name>_R.c`` when both processors participate. Use each
core's platform header and keep private-memory and interrupt definitions
separate. If one core is intentionally unused, follow an existing supported
single-core pattern rather than assuming the paired build rule accepts an
absent source.

Build with ``make TESTNAME=<name> all_ds6`` from the SDK. Check that the
combined ``build/<name>/<name>.hex`` contains both images and has the expected
preamble. For simulation, use the root ``make testcode``/``make run`` flow.

Tests should report independent results on each participating UART, use
bounded waits, define any required initial board state, and emit the host
end-of-test marker only after the final result is printed. Register an app in
``tools/run_fpga_regression.sh`` only after its board preconditions and
recovery behavior are known.

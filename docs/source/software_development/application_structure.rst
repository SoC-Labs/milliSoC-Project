Application structure
=====================

Paired applications use ``<name>_M.c`` for the M85 and ``<name>_R.c`` for the
R5, with core-specific startup and device headers supplied by the SDK. Keep
assumptions about peripheral initialization, caches, and memory ownership
explicit in each core's source.

The build output is ``millisoc_sdk/build/<TESTNAME>/``. It contains each
per-core ELF/hex and the combined ``<TESTNAME>.hex`` flash image. The combined
image, rather than either per-core file, is the input expected by the root
simulation and board-flashing flows.

Not every directory is a paired application. For example, ``reset_demo`` is
still a single-file legacy test and fails the normal paired ``all_ds6`` build.
Check the app's README and its Makefile inputs before treating an app as a
working example.

Tests often emit human-readable PASS/FAIL lines on each core's UART. Capture
both UARTs, since one core's result does not prove the other core passed. The
simulation and hardware runners use a separate M85 end marker to decide when
capture is complete; it is not itself a test result.

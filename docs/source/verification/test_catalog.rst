Test catalogue
==============

The checked-in firmware plan enumerates planned coverage for:

* cold boot/core release and supported warm boot;
* private TCM, shared SRAM, DMA reachability, and memory boundaries;
* R5 VIC/M85 NVIC interrupts, MHU, and timers;
* local/system/watchdog reset and QSPI/XiP behavior;
* peripheral function, Ethos-U85 inference, DAP/debug, stress, and performance.

This list includes tests that are planned or blocked as well as implemented
applications. Use :doc:`../simulation/available_tests` to see current app
scope. The authoritative test-case table, preconditions, and blockers are in
``millisoc_sdk/plans/firmware_verification_procedure.md`` and
``millisoc_sdk/plans/firmware_test_plans.md``. A test plan is not a pass
record.

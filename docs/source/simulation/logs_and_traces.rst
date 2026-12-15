Logs and traces
===============

The simulator writes files relative to the per-test run directory,
``simulate/sim/<TESTNAME>/``.

Primary logs
------------

.. list-table::
   :header-rows: 1
   :widths: 35 65

   * - File
     - What it contains
   * - ``logs/run_<TESTNAME>.log``
     - Combined VCS console output, DAP-BFM checks, UART output, and simulation termination.
   * - ``logs/uart_R5.log``
     - Decoded Cortex-R5 UART output.
   * - ``logs/uart_M85.log``
     - Decoded Cortex-M85 UART output.
   * - ``axi3_r5_master.log``
     - R5 AXI3 master-port activity.
   * - ``axi3_r5_subord.log``
     - AXI3 accesses entering the R5 subordinate port.
   * - ``axi3_r5_peri.log``
     - R5 real-time peripheral AXI3 activity.
   * - ``axi4_m85_master.log``
     - M85 AXI4 master-port activity.
   * - ``axi4_dma.log``
     - DMA350 AXI4 master-port activity.

Bus logger format
-----------------

AXI logs include one event per accepted channel handshake:

* ``AW`` and ``AR``: write and read addresses.
* ``W`` and ``R``: write data and read data.
* ``B``: write response.
* ``STALL``: a channel held ``VALID`` while ``READY`` was low for the logger's
  64-cycle threshold.
* ``-- ARESETn=...``: observed reset changes.

A logged request address with no corresponding response can help locate a
transaction that did not complete. A ``STALL`` event indicates that a channel
was not accepted for at least 64 cycles. Follow the relevant ID and address
through the channels and compare with the bootloader's last UART message.
These logs are hierarchical simulation taps and should be treated as
diagnostic evidence, not as protocol sign-off.

Trace and build logs
--------------------

The testbench and processor models may also produce Tarmac, trace, waveform,
and simulator diagnostic files in the build or test run directories. The
exact files depend on the enabled simulator options and licensed Arm model.
VCS compile output is in ``simulate/sim/build/compile_vcs.log``.

To find a transaction to a known address, search one or more AXI logs, for
example:

.. code-block:: console

   rg 'addr=0000000044020000' simulate/sim/hello/axi3_*.log simulate/sim/hello/axi4_*.log

For reset debugging, correlate the reset markers in bus logs, the bootloader
messages in ``uart_R5.log``, both cores' UART output, and reset-cause
diagnostics from the selected firmware test.

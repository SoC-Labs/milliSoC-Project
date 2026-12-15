Quick start
===========

The smallest verified baseline is the dual-core ``hello`` RTL simulation.
Run these commands from the project root after
:doc:`environment setup <environment_setup>`.

Configure the environment
-------------------------

.. code-block:: console

   export ARM_IP_LIBRARY_PATH=/path/to/arm/ip_library
   source set_env.sh

Confirm that ``armclang``, ``armlink``, ``fromelf``, and ``vcs`` are available:

.. code-block:: console

   command -v armclang armlink fromelf vcs

Build and run
-------------

.. code-block:: console

   make compile SIMULATOR=vcs
   make run TESTNAME=hello SIMULATOR=vcs

``SIMULATOR`` is required by the top-level ``compile``, ``run``, and ``sim``
targets. Omitting it leaves targets such as ``compile_`` undefined.

The first command generates:

* ``top/logical/gen_defines.v``
* ``system/src/bootrom/verilog/bootrom.sv``
* ``system/src/bootrom/bintxt/bootrom.bintxt``
* ``simulate/sim/build/tbench.vc``
* the compiled VCS executable ``simulate/sim/build/simv``

The run target builds the ``hello`` firmware, combines the M85 and R5 payloads,
copies the combined flash image to ``simulate/sim/hello/image.hex``, and starts
the simulation.

If a command fails, stop and inspect its output rather than editing generated
files. Common setup and build problems are listed in
:doc:`../troubleshooting`.

Expected baseline
-----------------

A passing run writes the R5 and M85 output to:

* ``simulate/sim/hello/logs/uart_R5.log``
* ``simulate/sim/hello/logs/uart_M85.log``

The R5 log should show the bootloader stages and the R5 application banner:

.. code-block:: text

   Bootloader starting...
   Flash started...
   Preload ITCM...
   Start main program
   Hello SoCLabs MilliSoC

The M85 log should show its trace checks and application banner:

.. code-block:: text

   M85 ETM config PASS
   R5 ETM programming writes PASS
   Hello SoCLabs MilliSoC

The UART logger records ``Test Ended`` after it sees that core's end-of-test
byte. The simulation stops only after both cores have signaled completion.
Treat the per-test results and the successful simulator exit as the pass
criteria, not just the presence of a banner or end marker.

The complete console output is retained in
``simulate/sim/hello/logs/run_hello.log``.

If the simulation does not end
------------------------------

Check ``run_hello.log`` first, then inspect:

* ``simulate/sim/build/compile_vcs.log`` for compile errors.
* The UART logs for the bootloader's last reported stage.
* ``simulate/sim/hello/axi3_*.log`` and ``axi4_*.log`` for bus activity.

A processor banner alone does not prove that an application or memory system
fully passed. Interpret the test's own PASS/FAIL output and the complete
simulation log.

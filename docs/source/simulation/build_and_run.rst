Building and running
====================

All commands below are run from the project root after sourcing
``set_env.sh``. See :doc:`../getting_started/environment_setup` for licensed
IP and tool setup.

The verified path is Synopsys VCS. The top-level ``compile``, ``run``, and
``sim`` targets dispatch using ``SIMULATOR``; set it explicitly because the
top-level ``SIM`` variable is not used for this dispatch.

Compile the RTL
---------------

.. code-block:: console

   make compile SIMULATOR=vcs

The compile target generates the boot ROM, generated defines, and simulator
filelist before invoking VCS. It writes the VCS build under
``simulate/sim/build/``. Important outputs include:

* ``simulate/sim/build/compile_vcs.log``: compile output.
* ``simulate/sim/build/tbench.vc``: generated simulator filelist.
* ``simulate/sim/build/simv``: compiled simulation executable.

Run a firmware test
-------------------

.. code-block:: console

   make run TESTNAME=hello SIMULATOR=vcs

Compile RTL first. ``run_vcs`` builds the selected SDK application through
``testcode``, copies its combined flash image to
``simulate/sim/<TESTNAME>/image.hex``, and invokes the already-compiled
``simv`` executable. The default ``TESTNAME`` is ``hello``. The application
must have sources and build rules compatible with the SDK's paired M85/R5
image flow.

Run output is stored under ``simulate/sim/<TESTNAME>/``; the top-level console
log is ``logs/run_<TESTNAME>.log``.

Open the simulator GUI
----------------------

.. code-block:: console

   make sim TESTNAME=hello SIMULATOR=vcs

As with batch mode, compile the RTL first. The GUI target builds the firmware
and launches VCS interactively.

Build only firmware or boot ROM
-------------------------------

.. code-block:: console

   make testcode TESTNAME=hello
   make bootrom
   make gen_defs

``testcode`` builds the SDK images and copies the combined image into the
selected simulation directory. ``bootrom`` generates the boot-ROM source used
by the RTL simulation. ``gen_defs`` regenerates the top-level configuration
defines; it is also run automatically during compile.

Simulator support
-----------------

The makefile contains VCS and Questa/ModelSim targets, but VCS is the
documented, verified workflow. The ``xm`` name is used in dispatch and
configuration but does not have a corresponding compile/run implementation in
the current simulation makefile. Do not assume another simulator is supported
without validating its build and run flow in the current checkout.

Generated files
---------------

The boot-ROM source, ``top/logical/gen_defines.v``, generated filelist, VCS
build, and per-test simulation outputs are generated artifacts. Do not edit
generated files by hand. Build outputs under ``simulate/`` are gitignored.

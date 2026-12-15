Development workflow
====================

This page is the short version of how to work safely in this repository. Start
from the project root unless a step says otherwise.

Understand the two Makefiles
----------------------------

There are two common working directories:

* The **project root** Makefile runs RTL simulation and stages firmware for
  that simulation. Its common targets are ``compile``, ``run``, and
  ``testcode``.
* The SDK Makefile in ``millisoc_sdk/`` builds firmware and provides the
  hardware runner. Its common targets are ``all_ds6``, ``run_hw``,
  ``flash_hw``, and ``uart_hw``.

The root simulation flow calls the SDK build as needed. FPGA commands are not
root Makefile targets in this checkout.

1. Establish a clean baseline
-----------------------------

From the project root, source the environment and run the documented example
before changing code. Set ``ARM_IP_LIBRARY_PATH`` as described in
:doc:`prerequisites`:

.. code-block:: sh

   export ARM_IP_LIBRARY_PATH=/path/to/arm/ip_library
   source set_env.sh
   make compile SIMULATOR=vcs
   make run TESTNAME=hello SIMULATOR=vcs

Read :doc:`quick_start` for prerequisites and expected output. Save or note
the baseline logs if the change may affect boot, buses, interrupts, or memory.

2. Find the right source
------------------------

* For an R5 or M85 application/test, start in
  ``millisoc_sdk/apps/<app>/``. Most applications have separate ``_R.c`` and
  ``_M.c`` files.
* For SoC hardware or integration, start in ``millisoc_tech/`` and check its
  local build/configuration instructions. Some project glue and verification
  files are in the top-level ``flist/``, ``millisoc.config``, and ``verif/``.
* For this guide, edit the corresponding page under ``docs/source/``.

When uncertain, search for a similar working application or peripheral before
adding a new pattern. Keep a hardware change, its software definitions, and
its test consistent.

3. Make one focused change and test it
--------------------------------------

For a firmware-only build, run the SDK command from the SDK directory:

.. code-block:: sh

   cd millisoc_sdk
   make TESTNAME=hello all_ds6
   cd ..

For RTL or integrated firmware changes, rebuild and run from the project root:

.. code-block:: sh

   make compile SIMULATOR=vcs
   make run TESTNAME=hello SIMULATOR=vcs

Replace ``hello`` with an existing application that exercises the changed
behavior. Read :doc:`../simulation/available_tests` before choosing a test;
an application directory is not proof that its test is complete or passing.
Run a broader regression only when the focused test passes and the change
affects additional subsystems.

4. Check the result, not just the command exit
----------------------------------------------

Inspect ``simulate/sim/<TESTNAME>/logs/run_<TESTNAME>.log`` and both
``uart_R5.log`` and ``uart_M85.log``. Confirm the test's own PASS/FAIL output,
the expected boot/application stages, and a clean simulator exit. A banner or
end marker alone is not a pass. If it hangs, use the AXI logs and the last
bootloader message as diagnostics; see :doc:`../simulation/logs_and_traces`.

5. Keep Git and submodules understandable
-----------------------------------------

Most source lives in Git submodules. A change inside ``millisoc_sdk/`` or
``millisoc_tech/`` belongs to that submodule's Git worktree; the top-level
repository records the selected submodule commit, not each changed source
file. Before and after editing, inspect both the root and relevant submodule
status:

.. code-block:: sh

   git status --short
   git -C millisoc_sdk status --short
   git -C millisoc_tech status --short

Do not force-reinitialize submodules or switch their branches while they
contain work you have not saved. See :doc:`environment_setup` before using
``set_env.sh -f`` or changing submodule setup.

For each change, keep the exact test command and its result with your review.
Source inspection, a successful compile, RTL simulation, and FPGA execution
are different evidence levels; do not describe one as another. See
:doc:`../verification/evidence_levels`.

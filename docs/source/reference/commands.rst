Commands
========

Project-root simulation commands (after environment setup):

.. code-block:: sh

   make compile SIMULATOR=vcs
   make run TESTNAME=hello SIMULATOR=vcs

``SIMULATOR`` is required for top-level compile/run dispatch. The VCS run flow
expects compilation first.

Build firmware from ``millisoc_sdk/``:

.. code-block:: sh

   cd millisoc_sdk
   make TESTNAME=hello all_ds6

Return to the project root for ``make testcode TESTNAME=hello`` to build and
stage an image for simulation:

.. code-block:: sh

   cd ..
   make testcode TESTNAME=hello

FPGA targets are in the SDK Makefile (not the project-root Makefile). From
the project root, and only with a configured board:

.. code-block:: sh

   cd millisoc_sdk
   make run_hw TESTNAME=hello
   make flash_hw TESTNAME=hello
   make uart_hw TESTNAME=hello

For options and required connections, see :doc:`../fpga/index`.

Build the user guide in a shell where ``pyenv`` is initialized and the
``sphinx-env`` virtual environment is available:

.. code-block:: sh

   pyenv activate sphinx-env
   make -C docs clean html SPHINXOPTS=-W

This command treats Sphinx warnings as errors.

Project-root targets from ``flows/``
====================================

The following targets are included by the project-root Makefile. Run them
from the project root after :doc:`../getting_started/environment_setup`.
``gen_defs`` is a root Makefile prerequisite used by several of these flows;
it is not defined in ``flows/``.

Software and image targets
--------------------------

.. list-table::
   :header-rows: 1
   :widths: 28 72

   * - Target
     - What it does / important inputs
   * - ``bootrom``
     - Builds the SDK bootloader and generates the boot-ROM Verilog and binary text used by simulation. Requires the DS-6 toolchain and Python ``jinja2``.
   * - ``testcode``
     - Builds the selected SDK application and stages its combined image as ``simulate/sim/<TESTNAME>/image.hex``. Set ``TESTNAME`` to an application directory; default is ``hello``.
   * - ``debugtester``
     - Builds and copies the configured debug-tester little-/big-endian images. Intended as a flow helper; requires its SDK/software build inputs.
   * - ``compile_all_code``
     - Builds the boot ROM, debug tester, and each name in ``TEST_LIST``. Set ``TEST_LIST`` explicitly; this is a bulk-build helper, not the normal single-test command.
   * - ``clean_all_code``
     - Calls the SDK ``clean`` target and removes generated SDK build outputs. Use only when you intend to rebuild them.
   * - ``clean_code``
     - Legacy selective-clean helper for the configured bootloader/test and common software. Its paths depend on flow variables; inspect them before use.

Simulation targets
------------------

The short targets dispatch through the ``SIMULATOR`` variable. For example,
``make compile SIMULATOR=vcs`` selects ``compile_vcs``. ``SIMULATOR`` is
separate from the ``SIM`` variable used by parts of the Cocotb flow.

.. list-table::
   :header-rows: 1
   :widths: 30 70

   * - Target
     - What it does / important inputs
   * - ``compile``
     - Dispatches to ``compile_<SIMULATOR>``. Use ``SIMULATOR=vcs`` for the verified workflow.
   * - ``run``
     - Dispatches to ``run_<SIMULATOR>``. Compile the RTL first; the VCS run target builds/stages firmware but does not compile the simulator executable.
   * - ``sim``
     - Dispatches to ``sim_<SIMULATOR>`` for an interactive simulator session. Compile first.
   * - ``compile_vcs``
     - Generates required files and compiles the RTL with Synopsys VCS.
   * - ``run_vcs``
     - Runs the compiled VCS executable in batch mode after staging the selected firmware image.
   * - ``sim_vcs``
     - Stages the selected firmware image and launches the compiled VCS executable with its GUI.
   * - ``compile_mti``
     - Compiles with Questa/ModelSim. The target exists, but VCS is the documented workflow; validate MTI support against the current checkout before relying on it.
   * - ``run_mti``
     - Runs the Questa/ModelSim testbench in batch mode after staging firmware. It expects a successful ``compile_mti`` first.
   * - ``sim_mti``
     - Starts the Questa/ModelSim GUI. It expects a prepared work library and compiled design.
   * - ``run_mti_to``
     - Debug helper that wraps ``run_mti`` in a two-second timeout; it is not a full regression run.
   * - ``run_mti_wrap``
     - Wrapper that invokes ``run_mti_to``.
   * - ``lib_mti``
     - Creates the Questa/ModelSim ``work`` library if it does not exist.
   * - ``flist_vfiles_millisoc``
     - Generates the simulator Verilog file list under ``simulate/sim/build/``.
   * - ``build_soc400``
     - Invokes the milliSoC technology submodule's ``build_soc400`` target to prepare generated SoC-400 sources.

The makefile has only a variable-setting declaration for ``compile_xm``; it
does not provide an Xcelium compile recipe. ``run_xm`` and ``sim_xm`` are not
implemented. Do not select ``SIMULATOR=xm`` expecting a working simulation
flow.

Cocotb targets
--------------

.. list-table::
   :header-rows: 1
   :widths: 30 70

   * - Target
     - What it does / important inputs
   * - ``flist_makefile_millisoc``
     - Generates a Makefile-style file list for Cocotb under ``simulate/sim/cocotb/``.
   * - ``run_cocotb``
     - Runs the Cocotb ``sim`` target with ``MODULE``, ``TESTNAME`` (passed as the Cocotb test case), ``SIMULATOR``, and ``ACCELERATOR`` settings.
   * - ``sim_cocotb``
     - Runs ``run_cocotb`` with ``GUI=1``.

These targets require ``verif/cocotb/``. That directory is absent in this
checkout, so the Cocotb run targets cannot currently complete.

Lint and FPGA targets
---------------------

.. list-table::
   :header-rows: 1
   :widths: 30 70

   * - Target
     - What it does / important inputs
   * - ``lint_hal``
     - Runs the ``hal`` lint tool on ``lint/milliSoC_lint.f`` and writes log/XML output under ``lint/build/``. Requires the tool and a compatible lint setup.
   * - ``flist_fpga_millisoc``
     - Generates the FPGA file list at ``fpga/ARM_MPS3/flist/fpga_flist.f``.
   * - ``fpga_build``
     - Generates the FPGA file list and runs Vivado in batch mode using ``fpga/ARM_MPS3/build.tcl``. Review the FPGA part, top module, constraints, and board setup in that script before use. This target was not executed while preparing this command reference.

The ``$(MODELSIM_INI)`` file target and ``$(LINT_DIR)`` directory target are
generated prerequisites used by the MTI and lint targets; they are not
normally invoked directly. The current ``flows/regression.mk`` and
``flows/asic.mk`` files define no targets.

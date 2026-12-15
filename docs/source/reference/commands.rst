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

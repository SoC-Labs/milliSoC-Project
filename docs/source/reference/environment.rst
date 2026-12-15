Environment variables
=====================

Source ``set_env.sh`` from the project root to discover and export
``SOCLABS_PROJECT_DIR`` and the submodule paths. Do not execute it as a
subprocess if the current shell needs the resulting environment.

Important inputs include:

* ``ARM_IP_LIBRARY_PATH`` — licensed Arm IP tree required for RTL compilation
  and simulation.
* ``SIMULATOR`` — root make dispatch selector; use ``vcs`` for the verified
  path documented in this guide.
* ``TESTNAME`` — SDK app directory selected by the firmware/simulation flow.
* ``CPU_TYPE`` / ``R_CPU_TYPE`` — processor configuration from
  ``millisoc.config``.
* ``M85_COM``, ``R5_COM``, ``UART_BAUD``, ``DSTREAM_CONN``, ``CDB_ROOT``,
  ``CDB_ENTRY``, ``FLASH_BASE``, ``BOOT_TIMEOUT``, ``FLASH_TIMEOUT`` — board
  runner settings; defaults are environment-specific.
* ``MODEL``, ``MODEL_FLASH_BASE``, ``APPEND_MODEL``,
  ``MODEL_RUN_FROM_FLASH``, ``VELA`` — SDK model build/runtime settings.

Do not treat an exported value as proof that the corresponding IP, board port,
or tool is installed. See :doc:`../getting_started/environment_setup` for the
required setup and :doc:`../fpga/flashing` for board-specific values.

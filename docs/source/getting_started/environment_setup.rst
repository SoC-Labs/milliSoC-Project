Environment setup
=================

Start every shell used for milliSoC builds or simulations by sourcing the
environment script:

.. code-block:: console

   cd /path/to/millisoc_project
   export ARM_IP_LIBRARY_PATH=/path/to/arm/ip_library
   source set_env.sh

Source the script; do not execute it. ``set_env.sh`` delegates to
``soctools_flow/bin/project_setup.sh``, which locates the project by walking up
to the ``.slprojroot`` marker and exports ``SOCLABS_PROJECT_DIR`` and the
``SOCLABS_*`` dependency variables.

The resulting environment points Make and other scripts at:

* ``SOCLABS_MILLISOC_TECH_DIR``: ``millisoc_tech``
* ``SOCLABS_MILLISOC_SDK_DIR``: ``millisoc_sdk``
* ``SOCLABS_SOCTOOLS_FLOW_DIR``: ``soctools_flow``
* ``SOCLABS_AHB_QSPI_DIR``: the AHB QSPI implementation
* ``SOCLABS_SLDMA350_TECH_DIR``: the DMA350 implementation
* ``SOCLABS_PROJECT_DIR``: the top-level project

Submodule initialization
------------------------

Clone the project with submodules where possible:

.. code-block:: console

   git clone --recurse-submodules <repository-url>
   cd millisoc_project

If submodules were not initialized during cloning, run the normal setup once:

.. code-block:: console

   SOCLABS_SETUP_SUBMODULES=1 source set_env.sh

The setup process uses ``git submodule update --recursive`` and may check out
submodule branch pointers. It can revert uncommitted work in submodules.
Do not use it on a dirty submodule worktree without preserving your changes.

The ``.socinit`` marker prevents repeated initialization. The ``-f`` option
forces project reinitialization and also has the branch-checkout side effect:

.. code-block:: console

   source set_env.sh -f

Do not use ``-f`` as a routine environment refresh.

CPU configuration
-----------------

The default configuration is selected in ``millisoc.config``:

.. code-block:: text

   CPU_TYPE=CM85
   R_CPU_TYPE=CR5

It selects the Cortex-M85 and Cortex-R5 RTL and points Make at their licensed
logical directories. Example configurations are stored in
``millisoc.config_examples/``.

After changing ``millisoc.config``, source the environment again if the
configuration or Arm-IP paths affect ``ARM_IP_LIBRARY_PATH`` resolution.

Getting started
===============

This section prepares a new workspace and runs the smallest verified milliSoC
simulation. It is intentionally focused on the current VCS and Arm
Development Studio 6 (DS-6) paths.

The repository does not include all required Arm IP. A licensed
``ARM_IP_LIBRARY_PATH`` is needed for builds and RTL simulation.

Before changing the RTL or firmware, complete the environment setup and run
the ``hello`` simulation. This establishes the baseline for later work.
You can skip the detailed architecture pages until a change requires them.

.. toctree::
   :maxdepth: 2

   prerequisites
   repository_layout
   environment_setup
   quick_start
   development_workflow

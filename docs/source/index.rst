Welcome to the milliSoC user guide
==================================

milliSoC is a reusable, configurable real-time Edge AI System-on-Chip
reference platform developed by SoCLabs at the University of Southampton.

If this is your first milliSoC project, start with
:doc:`getting_started/index`. It takes you from the required tools through a
baseline simulation. You do not need to understand every hardware block before
you can build and run the example.

In this guide, **RTL** means the source that describes the hardware,
**firmware** means the C programs that run on the processors, and a
**simulation** runs that RTL in a software testbench. A successful simulation
is a useful development check, but it does not prove that an FPGA board works.

After the baseline, use :doc:`getting_started/development_workflow` to choose
the right source tree, make a focused change, and test it. The
:doc:`reference/glossary` defines hardware terms used throughout the guide.

.. toctree::
   :maxdepth: 2
   :caption: Contents:

   overview
   getting_started/index
   architecture/index
   boot_and_reset/index
   software_development/index
   simulation/index
   fpga/index
   npu_integration/index
   extending/index
   verification/index
   reference/index
   troubleshooting

.. toctree::
   :hidden:

   millisoc
   setup
    
Indices and tables
==================

* :ref:`genindex`
* :ref:`modindex`
* :ref:`search`

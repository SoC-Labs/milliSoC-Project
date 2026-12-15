Building applications
=====================

Build a paired application from the project root by entering the SDK directory:

.. code-block:: sh

   cd millisoc_sdk
   make TESTNAME=hello all_ds6
   cd ..

The output is ``build/hello/hello.hex`` plus ``hello_M.hex`` and
``hello_R.hex``. From the project root, ``make testcode TESTNAME=hello``
builds the SDK app and copies the combined image to
``simulate/sim/hello/image.hex`` for simulation.

``TESTNAME`` must name a directory under ``millisoc_sdk/apps/``. A directory
existing is not sufficient to guarantee it builds: apps with missing
core-specific sources or unsupported dependencies can fail. The root
``testcode`` recipe currently waits for output files instead of immediately
propagating every SDK build failure, so inspect the build output if it stalls.

The Ethos-U model flow uses ``APPEND_MODEL=1`` and a ``MODEL`` selection; see
:doc:`../npu_integration/model_flow`. A normal combined app image does not
include a model unless requested.

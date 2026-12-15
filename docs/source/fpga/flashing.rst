Flashing images
===============

The SDK hardware runner wraps the Arm debugger flash programmer. Build the
combined application image first. Run these commands from the project root:

.. code-block:: sh

   cd millisoc_sdk
   make TESTNAME=hello all_ds6
   make flash_hw TESTNAME=hello

``flash_hw`` uses ``build/<TESTNAME>/<TESTNAME>.hex`` and the configured flash
base. The default ``FLASH_BASE`` is zero. For a model-containing image, build
with ``APPEND_MODEL=1`` before flashing; see
:doc:`../npu_integration/model_flow`.

The runner uses the configured Arm debugger connection database and
``DSTREAM_CONN``. It reports success only if the flash programmer exits
successfully and emits its success marker. Inspect ``flash.log`` under the app
build directory when programming fails.

Flash erase/program behavior and safe address ranges are target dependent.
Confirm the board's QSPI device, flash geometry, reserved regions, and
recovery procedure before changing the flash base or programming a model
separately.

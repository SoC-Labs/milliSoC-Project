Model compilation and runtime images
====================================

The SDK model flow uses Arm Vela to compile a TensorFlow Lite model for
``ethos-u85-128`` and packs the command stream, weights, memory-region
metadata, and CRC into a self-describing runtime image. The default model is
``hello_world_int8``; ``micro_speech_int8`` is also documented with committed
test vectors. Other models require compatible operators and matching vectors.

Build from the project root, entering the SDK directory first:

.. code-block:: sh

   cd millisoc_sdk
   make TESTNAME=u85_model APPEND_MODEL=1 all_ds6
   make TESTNAME=u85_model APPEND_MODEL=1 MODEL=micro_speech_int8 all_ds6

``APPEND_MODEL=1`` places the runtime model image in the combined flash image
at ``MODEL_FLASH_BASE`` (default ``0x008000``), after the code payloads. The
model packer checks overlap and produces a binary, hex, JSON metadata, and C
header under ``build/models/``. Vela must be installed and match the SDK's
expected configuration.

At runtime, the M85 validates the image header and CRC, then—by default—copies
it to shared SRAM for the NPU. Flash XiP mode requires additional RTL
reachability and is not the current default. Model arena size must fit the
verified shared-SRAM capacity along with other live buffers.

Build completion verifies compilation/packing only. Run the application on
the intended target and retain both UART logs before reporting inference
results. See ``millisoc_sdk/apps/u85_model/README.md`` for image fields and
model-specific vector details.

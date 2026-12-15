Ethos-U85 status
================

Ethos-U85 is the planned demonstrator implementation of the configurable NPU
subsystem; milliSoC is not architecturally tied to it. The root project
describes the demonstrator integration as in progress.

The SDK contains U85 control/test applications and a model pipeline that
converts TensorFlow Lite models with Vela, packs a runtime image, and provides
reference vectors. This confirms software/build infrastructure exists; it
does not prove an inference passed in RTL simulation or on FPGA. The model app
README describes expected outputs and throughput calculations, not a
qualification report.

The SDK Makefile's current default is ``MODEL_RUN_FROM_FLASH=0``: the M85
copies the packed model into NPU-visible shared SRAM before invocation. Its
comment says flash XiP requires a missing RTL change that gives the Ethos-U
bus access to the QSPI XiP window. Do not select XiP mode unless the target RTL
and bus permissions have been updated and verified.

Before claiming end-to-end status, confirm the exact bitstream, model/runtime
image, NPU clock, shared-memory range, test vectors, and logs from both cores.

SDK layout
==========

The main SDK directories are:

* ``apps/`` — bare-metal applications, normally with separate M85 and R5
  source files.
* ``bootloader/`` — the R5 second-stage loader and boot-ROM generation input.
* ``libs/CMSIS/`` — in-tree CMSIS core and device headers.
* ``libs/Device/`` — processor startup, device configuration, and core-specific
  memory/interrupt headers.
* ``libs/Drivers/`` — platform peripheral drivers and register definitions.
* ``scatter/`` — Arm scatter files for M85 apps, R5 apps, and the bootloader.
* ``tools/`` — flash-image/model utilities, regression runner, and hardware
  runner.
* ``models/`` — source ML models and vectors used by the U85 application.
* ``armdbg/`` — debugger scripts used by hardware workflows.
* ``build/`` — generated build products; do not edit or commit these as source.

The SDK is a submodule in this repository. Check its current working-tree
state and branch before modifying SDK files.

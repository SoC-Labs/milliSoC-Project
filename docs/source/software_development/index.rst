Software development
====================

The SDK builds paired Cortex-M85 and Cortex-R5 images and combines them into
the flash image consumed by the bootloader. The working toolchain in this
checkout is Arm Development Studio 6 (Arm Compiler 6).

Use the pages here for app structure, build commands, memory placement, and
driver caveats. Source code and headers describe software interfaces; they do
not independently prove a peripheral is connected or usable on a specific
FPGA.

.. toctree::
   :maxdepth: 2

   sdk_layout
   building_applications
   application_structure
   drivers
   linker_files

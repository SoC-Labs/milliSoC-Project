Boot and reset
==============

The supported baseline is R5-first: boot ROM starts the R5 bootloader, which
reads the flash-image preamble, preloads both TCM images with DMA350, releases
the M85, and branches to the R5 application.

This section describes the image format and control sequence. It does not
replace a board-specific reset/recovery procedure. Distinguish a board
power-cycle from a debugger reset, a system reset, and a local processor reset.

.. toctree::
   :maxdepth: 2

   flash_image
   r5_first_boot
   m85_release
   reset_behavior

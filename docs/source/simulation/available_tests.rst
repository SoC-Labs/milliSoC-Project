Available tests
===============

Each application under ``millisoc_sdk/apps/`` is selected with
``TESTNAME=<directory>``. The list below describes application intent; it is
not a claim that every app has passed simulation or FPGA validation.

.. list-table::
   :header-rows: 1
   :widths: 25 75

   * - Application
     - Scope
   * - ``hello``
     - Boot-path smoke test, UART output, and trace/debug setup.
   * - ``cold_boot``
     - Startup-image and local-TCM checks with a bounded MHU handshake. Requires a deliberate power-on test procedure.
   * - ``warm_boot``
     - Two image generations across one software system reset, coordinated over MHU.
   * - ``mhu_tests``
     - MHU doorbell/fast-channel transport and interrupt behavior between cores.
   * - ``timer_tests``
     - CMSDK timers on each core.
   * - ``sram_tests``
     - Bounded shared-SRAM access patterns; do not infer capacity or alias behavior beyond the tested range.
   * - ``dma_tests``
     - DMA350 transfers on assigned R5 and M85 channels, with completion/error checks.
   * - ``core_extensions``
     - M85 integer-MVE smoke checks.
   * - ``debug_access``
     - CoreSight APBIC checks, an SRAM signature, and trace setup.
   * - ``bus_access``
     - Placeholder application.
   * - ``u85_tests``, ``u85_control``
     - Ethos-U85 register/control experiments; do not treat these as end-to-end inference verification.
   * - ``u85_model``
     - Model-loading and inference test; depends on model build/runtime assets and a working NPU memory route.
   * - ``reset_control``
     - Multi-stage local/system/watchdog reset test; final watchdog stage is not demonstrated by the checked-in run log.

For detailed hardware procedures and limitations, see the per-app SDK
documentation and :doc:`../fpga/index`. The default FPGA regression list is
not the same as the full application directory list.

Troubleshooting
===============

Environment and licensed IP
---------------------------

* **Missing ``SOCLABS_*`` paths or make targets:** source ``set_env.sh`` from
  the repository root in the current shell. Check submodules are initialized.
* **Cortex/IP source or DPI library missing:** set ``ARM_IP_LIBRARY_PATH`` to
  the licensed Arm IP tree matching ``millisoc.config``. The IP is not shipped
  in this repository.
* **Wrong SDK compiler:** use the SDK's ``all_ds6`` target and confirm
  ``armclang``, ``armlink``, and ``fromelf`` are on ``PATH``. The GCC/Keil
  branches are not supported in this checkout.

Firmware and image build
------------------------

* **Linker cannot find scatter file:** the SDK Makefiles use hard-coded
  absolute scatter-file paths. Check paths in the moved checkout and update
  them consistently.
* **Missing ``<app>_M.c`` or ``<app>_R.c``:** verify the selected app actually
  follows the paired-source convention; ``reset_demo`` is a known legacy
  single-file app.
* **Root ``testcode`` appears stuck:** inspect the SDK build output and
  ``millisoc_sdk/build/<TESTNAME>/``. The root recipe waits for expected hex
  output instead of failing fast on every build error.
* **Model build cannot find Vela/model/vector header:** check ``VELA``,
  ``MODEL``, ``APPEND_MODEL=1``, and the matching file under ``models/`` or
  ``models/vectors/``.

Simulation
----------

* **``compile_`` target missing:** specify ``SIMULATOR=vcs`` for the root
  ``compile``/``run`` targets.
* **Boot ROM or generated defines missing:** run the documented compile flow,
  which generates those files. Check Python/Jinja dependencies only if the
  generator reports them missing.
* **Run does not complete:** read ``run_<TESTNAME>.log``, both UART logs, then
  the AXI logs for unmatched address/response handshakes or stalls. A last
  bootloader banner narrows the stage but does not identify the cause by
  itself.
* **One UART says PASS but the run fails:** require all participating cores'
  results and the final M85 end marker.

FPGA and peripherals
--------------------

* **Hardware runner cannot open a serial port:** confirm device names,
  permissions, baud rate, and that no terminal owns the ports. See the error's
  available-port list.
* **Flash runner fails:** inspect ``flash.log``, verify DSTREAM/CDB settings,
  connection string, flash base, and board QSPI configuration.
* **No end marker:** check that the board booted, that the M85/R5 UART ports
  are not swapped, and that baud matches. The runner treats missing EOT as a
  failure by default.
* **Unexpected memory/interrupt behavior:** reconcile the source headers with
  the exact bitstream, master reachability, actual memory depth, and IRQ wiring.
  Do not probe unknown boundaries or trigger destructive reset/flash tests to
  diagnose it.

UART capture
============

``run_hw`` captures both UARTs while the board boots and runs. By default the
SDK Makefile uses ``M85_COM=COM3``, ``R5_COM=COM7``, and ``UART_BAUD=250000``;
these values are board/host specific. On Linux, override them with the
appropriate device paths.

.. code-block:: sh

   cd millisoc_sdk
   make uart_hw TESTNAME=hello M85_COM=/dev/ttyUSB0 R5_COM=/dev/ttyUSB1

``uart_hw`` captures without flashing; ``run_hw`` flashes before capture.
Output logs are ``uart_M85.log`` and ``uart_R5.log`` under
``millisoc_sdk/build/<TESTNAME>/``. The runner waits for the M85 end-of-test
byte (``0x04``), then allows a short grace period for remaining UART output.
A missing end marker causes a failure unless the explicitly named
``--no-require-eot`` option is used.

Check both UARTs for per-core results. The end marker signals that capture may
stop; it does not mean all test assertions passed. A UART open error, timeout,
or missing expected core result must be treated as incomplete/failed evidence.

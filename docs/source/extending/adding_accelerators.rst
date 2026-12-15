Adding accelerator IP
=====================

Start by defining an implementation-independent accelerator contract:
configuration/status registers, clock/reset, interrupt, memory interfaces,
legal addresses, errors, and software-visible completion. Keep the platform
boundary separate from accelerator-specific registers so another IP block can
replace it without changing unrelated boot code.

For a bus-master accelerator, explicitly map each reachable memory and verify
its arbitration, transaction attributes, error response, bandwidth
competition, and reset behavior. Document buffer alignment, ownership,
ordering, and cache-maintenance requirements; do not assume the processor and
accelerator are coherent.

Integration work normally touches:

1. RTL module/interface instantiation, interconnect master/slave ports, decode,
   interrupts, reset, and clocks.
2. Configuration/file lists and any generated address/interrupt definitions.
3. Firmware register definitions, driver, initialization, timeout, and error
   handling.
4. Linker or image placement if the accelerator consumes a dedicated region.
5. Directed simulation for register access, memory traffic, completion/error,
   reset, and boundary cases.
6. Board constraints/clock setup and target validation where applicable.

See :doc:`../npu_integration/integration_boundary` for the expected contract.

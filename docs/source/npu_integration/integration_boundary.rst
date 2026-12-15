Integration boundary
====================

An accelerator integration must define the following contracts before
firmware or application code depends on it:

* **Control/status:** register address window, access width, reset values,
  configuration sequence, completion indication, and error reporting.
* **Interrupts:** source number, destination, trigger type, pending/clear
  semantics, masking, and behavior on reset.
* **Data access:** address width, legal memory regions, access permissions,
  burst/ordering rules, and whether the accelerator is a bus master.
* **Memory ownership:** buffer lifetime, producer/consumer synchronization,
  cache maintenance, alignment, and protection against simultaneous writes.
* **Reset and clock:** clock domain, reset polarity/sequence, outstanding
  transaction behavior, and whether reset loses in-flight state.
* **Verification:** directed control, success, error, timeout, reset, and
  memory-boundary tests, plus observable status/logging.

The current Ethos-U85 register base is declared in the SDK map, but the
documentation does not define a generic accelerator ABI. Treat an alternate
accelerator as a new integration requiring RTL, bus/decode, interrupt, reset,
firmware, build, and test changes.

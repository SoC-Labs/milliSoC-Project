Shared memory and DMA
=====================

The default model path places the packed model in QSPI flash and copies it
into NPU-visible SRAM at ``0x30000000`` before execution. The software
verification must account for the model's command stream, weights, scratch
arena, input, and output regions together; fitting weights alone is not enough.

The SRAM wrapper source implies 128 KiB physical capacity, while the
interconnect decodes a 1 MiB window. The aliasing/capacity relationship is
source-derived and has not been measured on every target bitstream. Keep the
model and buffers inside the verified physical range until the actual
implementation has been characterized.

``MODEL_RUN_FROM_FLASH=1`` asks the NPU to fetch command/weight data from the
flash XiP window. The SDK Makefile explicitly notes this requires an RTL
change to provide Ethos-U bus access to that window. It is not the supported
default path.

No system-wide coherency should be assumed. The software must ensure data is
visible before starting the NPU and must not reuse/modify input or output
buffers until completion. Confirm cache settings, memory attributes, address
reachability, and NPU bus errors against the selected RTL and bitstream.

Flash-image format
==================

The SDK combines the M85 and R5 images into a byte-per-line hexadecimal flash
image using ``millisoc_sdk/tools/concat_hex.py``. The first 16 bytes are four
little-endian 32-bit words. Offsets are bytes relative to the beginning of the
flash image; sizes are counts of 32-bit words.

.. list-table::
   :header-rows: 1
   :widths: 18 15 67

   * - File offset
     - Width
     - Field
   * - ``0x00``
     - 4 bytes
     - M85 image offset (currently ``0x10``).
   * - ``0x04``
     - 4 bytes
     - M85 image size, in 32-bit words.
   * - ``0x08``
     - 4 bytes
     - R5 image offset, in bytes.
   * - ``0x0C``
     - 4 bytes
     - R5 image size, in 32-bit words.
   * - ``0x10``
     - Variable
     - M85 payload, followed by the R5 payload at the offset recorded above.

Both payloads are padded to whole words because the preamble sizes use words.
An optional model blob may be appended at ``MODEL_FLASH_BASE`` (default
``0x008000``); the packer fills any gap with erased-flash bytes and rejects
overlap with the code image. The combined image is padded with ``0xFF`` to a
16-byte boundary for the QSPI programmer's four-word FIFO burst.

Do not flash the per-core hex or a ``.bin`` produced by the per-core build rules
as if it were the combined image. Use ``<app>.hex`` from
``millisoc_sdk/build/<app>/``.

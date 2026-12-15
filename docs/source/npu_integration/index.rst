NPU integration
===============

The accelerator is a replaceable platform resource. Ethos-U85 support in this
checkout comprises RTL/software integration and a Vela model flow, but this
must not be mistaken for a fully qualified NPU interface or FPGA validation.
The R5/M85 boot path is independent of the selected accelerator.

.. toctree::
   :maxdepth: 2

   integration_boundary
   ethos_u85_status
   memory_dma
   model_flow

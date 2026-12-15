M85 release
===========

SYSCTRL ``cpu_mx_wait`` drives the M85 CPUWAIT control. It is asserted after
power-on reset. The R5 bootloader first copies the M85 image into ITCM at
``0x00000000`` and the R5 image into the R5 ATCM alias.

The bootloader then:

1. Sets CPUWAIT to hold the M85.
2. Issues the SYSCTRL M85-local reset command.
3. Clears CPUWAIT after the reset request.
4. Executes data and instruction synchronization barriers before continuing
   with the R5 branch.

The purpose is to restart the M85 from the newly populated ITCM, rather than
continue any execution that began from reset-time contents. This does not imply
that M85 can access R5 ATCM or vice versa. For changes to this sequence, verify
the CPUWAIT signal, reset pulse, image destination, and startup order together
in RTL simulation.

# milliSoC Sphinx user-guide plan

## Purpose

Create a practical user guide for people who want to build, understand, run,
modify, and extend milliSoC. The guide should distinguish verified behavior
from source-derived expectations and from proposals that have not been tested.

## Audience

- New users bringing up the repository for the first time
- Firmware developers adding or debugging bare-metal applications
- RTL and verification engineers changing SoC integration
- FPGA users flashing and running images
- Researchers replacing or extending the NPU and platform IP

## Proposed structure

1. **Getting started**
   - Project overview
   - Prerequisites
   - Environment setup
   - First VCS build and hello simulation
   - Repository layout
2. **Architecture**
   - Processor roles
   - Memory and address maps
   - Interconnect and peripherals
   - Interrupts
   - Reset and clocking
3. **Boot and startup**
   - Flash-image format
   - R5-first boot
   - TCM preload
   - M85 release
   - Reset and reboot behavior
4. **Software development**
   - SDK layout
   - Building dual-core applications
   - Application source conventions
   - Linker/scatter files
   - Drivers and UART output
5. **Simulation and verification**
   - VCS workflow
   - Testbench behavior
   - AXI, UART, and trace logs
   - Available firmware tests
   - Known limitations and evidence levels
6. **FPGA workflows**
   - Board setup
   - DSTREAM and serial-port configuration
   - Flashing and UART capture
   - Regression runner
   - Cold and warm reset procedures
7. **Accelerator integration**
   - Platform/NPU integration boundary
   - Ethos-U85 demonstrator status
   - Shared-memory and DMA interactions
   - Model compilation and runtime image flow
8. **Extending and maintaining milliSoC**
   - Adding peripherals and memory
   - Adding applications
   - Updating address maps and linker files
   - Adding interrupt sources
   - Updating documentation and verification evidence
9. **Reference and troubleshooting**
   - Commands
   - Environment variables
   - Memory and peripheral maps
   - Common build/simulation failures
   - Glossary

## Writing principles

- Keep commands reproducible and run from the stated working directory.
- Separate **verified**, **source-derived**, and **proposal** claims.
- Link to source files and existing plans where a limit is not yet verified.
- Update address maps, linker files, firmware headers, RTL, and documentation
  together.
- Do not present simulation or source inspection as FPGA verification.
- Avoid architectural claims that are not supported by the target RTL and
  bitstream.

## Initial evidence sources

- Root `README.md` for project status and first-run workflow
- `millisoc_sdk/README.md` for SDK and FPGA conventions
- `millisoc_sdk/Makefile` and root `makefile` for supported commands
- `flows/simulate.mk` and `flows/software.mk` for build behavior
- RTL in `millisoc_tech/logical/`
- Bootloader and SDK applications under `millisoc_sdk/`
- Existing simulation logs under `simulate/sim/`
- `plans/` for proposals and remaining verification work

## Implementation status

The complete navigable structure is now populated with a first content pass
covering onboarding, RTL simulation, architecture, boot/reset, firmware,
FPGA workflows, accelerator integration, extension guidance, verification,
reference, and troubleshooting. Technical claims are bounded by current
repository evidence and board/bitstream caveats; source-level statements are
not presented as FPGA qualification.

The guide should be kept synchronized with RTL, SDK, configuration, and
verified test logs. Re-run the strict Sphinx build after documentation edits,
and update evidence status when new simulation or hardware results are
available.

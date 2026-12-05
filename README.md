# Student-Led FPGA GPU

![Target resolution: 720p](https://img.shields.io/badge/target-720p-blue)
![Target 1% low: at least 30 fps](https://img.shields.io/badge/1%25%20low-30%2B%20fps-blue)
![Implementation: Vivado](https://img.shields.io/badge/implementation-Vivado-orange)
![Display: VGA](https://img.shields.io/badge/display-VGA-green)

A student-led project to design and verify a GPU in RTL. The goal is to render **1280 × 720 (720p) with 1% lows of at least 30 fps** on a high-end FPGA and demonstrate the output on a physical monitor over VGA. The performance target is meant to keep gameplay smooth and stable even during slower frames.

## Features and Goals

- FPGA-based GPU with a target of 1% lows of at least 30 fps at 720p running early 2010s level games.
- Module-level and integrated GPU testbenches before FPGA implementation.
- Synthesis, implementation, and bitstream generation in Vivado.
- Hardware validation with a physical monitor connected over VGA.

## Hardware

| Component | Role |
| --- | --- |
| High-end FPGA board | Runs the GPU RTL after Vivado implementation |
| VGA connection | Carries video from the FPGA to the monitor |
| Physical monitor | Displays the rendered output for hardware validation |

## Quick Start

1. From your local checkout, fetch the latest branches, switch to your subteam's branch, and pull its latest changes. Replace `SUBTEAM_BRANCH` with your branch name.

   ```sh
   git fetch origin
   git switch SUBTEAM_BRANCH
   git pull --ff-only
   ```

2. Use `main` as the reference for directory layout and naming. Set up your subteam's RTL modules, testbenches, and `.core` files in the corresponding locations on your branch.
3. Follow the existing `.core` files on `main` when listing source files and wiring up simulation targets for your modules.

## Ideal Function

The finished GPU will render gameplay at **720p with 1% lows of at least 30 fps** and display the output on a physical monitor over VGA.

1. Verify the individual RTL modules and the integrated GPU with testbenches.
2. Once the integrated design passes simulation, synthesize and implement it in Vivado, generate the bitstream, and program the high-end FPGA.
3. Connect the FPGA to the monitor over VGA and check that it displays the expected 720p output. Measure the 1% lows using the timing of newly rendered gameplay frames to check that gameplay stays smooth and stable.

## Verification

Use module testbenches to check individual RTL blocks and an integrated testbench to check that they work together. Complete testbench verification before FPGA implementation. Run `make vlint` automatically on every pull request. If a testbench is available, CI also runs it with Verilator and reports simulation failures.

## Status and Milestones

Track completion and blockers in GitHub Issues.

| Milestone | Completion criterion |
| --- | --- |
| RTL verification | Module and integrated GPU testbenches pass |
| FPGA implementation | Vivado generates a bitstream for the target FPGA |
| VGA bring-up | The programmed FPGA displays the expected output on a physical monitor |
| Performance validation | Hardware demonstrates 720p gameplay with 1% lows of at least 30 fps |

## Repository Workflow

- **Issues** track tasks, bugs, verification work, and progress. Post updates and blockers on the relevant issue, and link the issue in the pull request.
- **Subteam branches** are where each subteam develops and tests its changes. Open a pull request from the subteam branch when the work is ready to integrate.
- **`main`** is protected. Merge through a reviewed and approved pull request after resolving failing checks.

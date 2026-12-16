# DV-Forge

**From RTL Design to Coverage-Driven Verification**

[![Learning track: 8 weeks](https://img.shields.io/badge/Learning_Track-8_weeks-1D4ED8?style=flat-square)](ROADMAP.md)
[![License: MIT](https://img.shields.io/badge/License-MIT-047857?style=flat-square)](LICENSE)

![SystemVerilog](https://img.shields.io/badge/SystemVerilog-0F766E?style=flat-square)
[![UVM 1.2](https://img.shields.io/badge/UVM-1.2-0369A1?style=flat-square)](labs/00_environment/README.md)
[![Vivado 2022.2](https://img.shields.io/badge/Vivado-2022.2-4338CA?style=flat-square)](labs/00_environment/README.md)
![Python](https://img.shields.io/badge/Python-1D4ED8?style=flat-square)
![SVA](https://img.shields.io/badge/SVA-0E7490?style=flat-square)

A hands-on learning repository for reusable verification environments, independent reference models, functional coverage, and reproducible regressions. The eight-week track starts with a self-checking ALU testbench and builds toward bus verification IP and an FP32 capstone.

[Start with Week 0](#start-here) · [Full roadmap](ROADMAP.md)

## Learning Progress

### 0% complete

**0 / 9 core gates accepted**

| Gate | Milestone | Status |
| :--- | :--- | :--- |
| G0 | [Simulator Qualification](labs/00_environment/README.md) | Pending (scoped smoke test passed) |
| G1 | ALU Verification | Pending |
| G2 | FIFO Verification | Pending |
| G3 | UVM Fundamentals | Pending |
| G4 | FIFO UVM | Pending |
| G5 | APB VIP | Pending |
| G6 | UVM Register Abstraction Layer (RAL) | Pending |
| G7 | AXI4-Lite VIP | Pending |
| G8 | FPU32 Verification | Pending |

A gate counts only after its acceptance criteria have been met and the evidence reviewed. G0's scoped smoke result is evidence toward the gate, not full simulator qualification. Weeks 1–8 are planned; their lab implementations are not yet published here.

## Verification Metrics

| Metric | Verified result |
| :--- | ---: |
| Accepted core gates | 0 / 9 |
| Verified transactions | — |
| Mutants detected | — |
| Functional coverage | — |
| Regression pass rate | — |

Results are reported only after execution and evidence review. A dash means no verified result is published; it does not mean zero.

## Start Here

1. Open the [Week 0 lab guide](labs/00_environment/README.md) for setup, run commands, and expected results.
2. When starting Week 1, define the 8-bit ALU behavior, calculate the expected results for a few directed vectors by hand, and then write the self-checking testbench.
3. For each lab, record the simulator version, seed, test IDs, expected behavior, checked count, and the result of a negative control. Keep generated logs and waveforms out of Git.

## License

[MIT](LICENSE)

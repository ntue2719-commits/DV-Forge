# Week 03 - UVM fundamentals with ALU

**Status: scaffold only. No implementation or results yet.**

Reuse the Week 1 ALU and bring up the UVM components one layer at a time.

Reuse `../01_sv_alu/rtl/alu.sv` once it has been implemented; do not duplicate it.

## Where code and evidence go

- `tb/`: Testbench and verification components.
- `evidence/`: Short evidence summaries, not generated logs.

## Session plan

These are planned files. Create each file when its session calls for it.

| Session | Files to write or update | Verification focus |
| :--- | :--- | :--- |
| 13 | `tb/tb_top.sv`, `tb/alu_test.sv` | Trace build, run, check, and the end of a minimal test. |
| 14 | `tb/alu_pkg.sv`, `tb/alu_test.sv` | Observe the factory-selected type and a scoped override. |
| 15 | `tb/alu_item.sv` | Model stimulus in a sequence item; keep expected values independent. |
| 16 | `tb/alu_sequence.sv` | Send directed transactions through a sequencer. |
| 17 | `tb/alu_if.sv`, `tb/alu_driver.sv` | Connect the virtual interface and observe drive/sample timing. |
| 18 | `tb/alu_test.sv`, `TESTPLAN.md`, `evidence/summary.md` | Demonstrate that an early finish or incorrect ALU result cannot pass. |

Use the [repo roadmap](../../ROADMAP.md) for the sequence and the [Week 0 guide](../00_environment/README.md) for the simulator workflow. Keep raw logs and snapshots outside the repository.

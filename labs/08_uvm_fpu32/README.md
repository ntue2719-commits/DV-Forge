# Week 08 - FP32 verification capstone

**Status: scaffold only. No implementation or results yet.**

Qualify a permitted DUT against an independent, pinned reference model for its documented subset.

Select the DUT at Session 43. Add an RTL directory only if the DUT is yours to publish.

## Where code and evidence go

- `tb/tests/`: Scenario-specific tests.
- `model/`: Independent oracle and its provenance.
- `evidence/`: Short evidence summaries, not generated logs.

## Session plan

These are planned files. Create each file when its session calls for it.

| Session | Files to write or update | Verification focus |
| :--- | :--- | :--- |
| 43 | `SPEC.md`, `TESTPLAN.md` | Identify the DUT revision, supported operations, rounding, flags, and latency contract. |
| 44 | `tb/fpu_if.sv`, `tb/fpu_item.sv`, `tb/tb_top.sv`, `tb/fpu_driver.sv`, `tb/fpu_monitor.sv`, `tb/fpu_env.sv`, `tb/tests/fpu_smoke_test.sv` | Check accepted requests and completed results before comparing values. |
| 45 | `model/oracle_wrapper.py`, `model/ORACLE.md`, `tb/fpu_scoreboard.sv` | Pin the oracle and compare raw HEX under the written policy. |
| 46 | `tb/tests/fpu_corner_test.sv`, `tb/fpu_sequences.sv` | Use directed corners and constrained stimulus within the supported subset. |
| 47 | `coverage_plan.md`, `evidence/summary.md` | Report gaps, counts, latency, and regression scope. |
| 48 | `README.md`, `SPEC.md`, `TESTPLAN.md`, `evidence/summary.md` | Package only permitted inputs and replayable evidence; do not claim full IEEE-754 coverage. |

Use the [repo roadmap](../../ROADMAP.md) for the sequence and the [Week 0 guide](../00_environment/README.md) for the simulator workflow. Keep raw logs and snapshots outside the repository.

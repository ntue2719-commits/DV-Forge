# Week 07 - Reusable AXI4-Lite verification IP

**Status: scaffold only. No implementation or results yet.**

Verify transfers by channel handshakes; do not assume that AW and W arrive together.

## Where code and evidence go

- `rtl/`: DUT source.
- `tb/tests/`: Scenario-specific tests.
- `assertions/`: Protocol or temporal checks.
- `evidence/`: Short evidence summaries, not generated logs.

## Session plan

These are planned files. Create each file when its session calls for it.

| Session | Files to write or update | Verification focus |
| :--- | :--- | :--- |
| 37 | `SPEC.md`, `TESTPLAN.md`, `tb/axi_lite_if.sv`, `tb/tb_top.sv` | Draw all five channels and identify the DUT and its supported subset. |
| 38 | `tb/axi_lite_item.sv`, `tb/axi_lite_driver.sv`, `tb/tests/axi_write_test.sv` | Drive AW-before-W, W-before-AW, and same-cycle cases. |
| 39 | `tb/tests/axi_read_test.sv`, `tb/axi_lite_monitor.sv`, `tb/axi_lite_scoreboard.sv` | Check completed reads and compare response and data independently. |
| 40 | `tb/tests/axi_stall_test.sv`, `tb/axi_lite_agent.sv`, `tb/axi_lite_env.sv` | Exercise backpressure and separate channel stalls. |
| 41 | `assertions/axi_lite_checks.sv`, `tb/axi_lite_scoreboard.sv` | Separate protocol checks from functional checking. |
| 42 | `tb/tests/axi_regression_test.sv`, `coverage_plan.md`, `evidence/summary.md` | Record coverage gaps, mutations, and the reproducible regression. |

Use the [repo roadmap](../../ROADMAP.md) for the sequence and the [Week 0 guide](../00_environment/README.md) for the simulator workflow. Keep raw logs and snapshots outside the repository.

# Week 04 - UVM FIFO environment

**Status: scaffold only. No implementation or results yet.**

Reuse the Week 2 FIFO and check what the monitor sees, not what the driver intended.

Reuse `../02_sv_fifo/rtl/sync_fifo.sv` once it has been implemented; do not duplicate it.

## Where code and evidence go

- `tb/`: Testbench and verification components.
- `evidence/`: Short evidence summaries, not generated logs.

## Session plan

These are planned files. Create each file when its session calls for it.

| Session | Files to write or update | Verification focus |
| :--- | :--- | :--- |
| 19 | `SPEC.md`, `tb/fifo_item.sv`, `tb/fifo_monitor.sv` | Publish the transactions that the FIFO accepted. |
| 20 | `tb/fifo_monitor.sv`, `tb/fifo_env.sv` | Fan out independent transaction snapshots through analysis TLM. |
| 21 | `tb/fifo_scoreboard.sv` | Compare FIFO order and require the scoreboard to drain. |
| 22 | `tb/fifo_agent.sv` | Separate active stimulus from passive monitoring. |
| 23 | `tb/fifo_env.sv`, `tb/fifo_cov.sv` | Connect the environment, configure the interface, and observe coverage. |
| 24 | `tb/fifo_test.sv`, `TESTPLAN.md`, `evidence/summary.md` | Run testbench negative controls and record the regression result. |

Use the [repo roadmap](../../ROADMAP.md) for the sequence and the [Week 0 guide](../00_environment/README.md) for the simulator workflow. Keep raw logs and snapshots outside the repository.

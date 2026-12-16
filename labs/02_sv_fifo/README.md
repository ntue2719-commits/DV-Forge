# Week 02 - SystemVerilog FIFO verification

**Status: scaffold only. No implementation or results yet.**

Verify a synchronous FIFO using an independent queue and an explicit sampling contract.

## Where code and evidence go

- `rtl/`: DUT source.
- `tb/`: Testbench and verification components.
- `assertions/`: Protocol or temporal checks.
- `evidence/`: Short evidence summaries, not generated logs.

## Session plan

These are planned files. Create each file when its session calls for it.

| Session | Files to write or update | Verification focus |
| :--- | :--- | :--- |
| 07 | `SPEC.md`, `TESTPLAN.md`, `rtl/sync_fifo.sv`, `tb/fifo_if.sv`, `tb/tb_fifo.sv` | Define accepted pushes and pops before drawing the first data trace. |
| 08 | `tb/fifo_timing_probe.sv` | Compare the intended drive and sample windows. |
| 09 | `tb/fifo_txn.sv`, `tb/fifo_generator.sv`, `tb/fifo_driver.sv` | Pass transactions through a typed mailbox and count accepted requests separately. |
| 10 | `tb/fifo_monitor.sv`, `tb/fifo_scoreboard.sv` | Build an independent queue model using monitor events. |
| 11 | `assertions/fifo_sva.sv` | Check a property with both activation and deliberate violation. |
| 12 | `tb/fifo_coverage.sv`, `evidence/summary.md` | Record bin gaps, checked counts, and a mutation result. |

Use the [repo roadmap](../../ROADMAP.md) for the sequence and the [Week 0 guide](../00_environment/README.md) for the simulator workflow. Keep raw logs and snapshots outside the repository.

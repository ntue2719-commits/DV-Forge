# Week 05 - Reusable APB verification IP

**Status: scaffold only. No implementation or results yet.**

Build a small APB target and reusable parts that do not rely on that target's internals.

## Where code and evidence go

- `rtl/`: DUT source.
- `tb/`: Testbench and verification components.
- `evidence/`: Short evidence summaries, not generated logs.

## Session plan

These are planned files. Create each file when its session calls for it.

| Session | Files to write or update | Verification focus |
| :--- | :--- | :--- |
| 25 | `SPEC.md`, `TESTPLAN.md`, `rtl/apb_mem.sv`, `tb/apb_item.sv` | Define the APB subset and the DUT contract before creating traffic. |
| 26 | `tb/apb_if.sv`, `tb/apb_driver.sv` | Drive SETUP, hold ACCESS during wait states, and observe completion. |
| 27 | `tb/apb_sequence.sv`, `tb/apb_vseq.sv` | Compose directed and back-to-back requests. |
| 28 | `tb/apb_cfg.sv`, `SPEC.md` | Configure explicit, documented error cases. |
| 29 | `tb/apb_monitor.sv`, `tb/apb_protocol_check.sv` | Observe completed transfers and check protocol violations separately. |
| 30 | `tb/apb_pkg.sv`, `tb/apb_agent.sv`, `evidence/summary.md` | Package the VIP and demonstrate active and passive use. |

Use the [repo roadmap](../../ROADMAP.md) for the sequence and the [Week 0 guide](../00_environment/README.md) for the simulator workflow. Keep raw logs and snapshots outside the repository.

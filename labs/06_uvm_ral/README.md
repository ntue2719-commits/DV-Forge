# Week 06 - UVM register abstraction layer

**Status: scaffold only. No implementation or results yet.**

Reuse the Week 5 APB path and keep register-model expectations independent of the DUT.

Reuse the target and VIP from `../05_uvm_apb/` once implemented; do not duplicate them.

## Where code and evidence go

- `tb/ral/`: Register model and APB adapter.
- `tb/tests/`: Scenario-specific tests.
- `evidence/`: Short evidence summaries, not generated logs.

## Session plan

These are planned files. Create each file when its session calls for it.

| Session | Files to write or update | Verification focus |
| :--- | :--- | :--- |
| 31 | `SPEC.md`, `TESTPLAN.md`, `tb/ral/apb_regs.sv` | Document field access policies and reset values. |
| 32 | `tb/ral/apb_reg_block.sv`, `tb/tests/ral_map_test.sv` | Map register offsets to bus addresses and check them at the pins. |
| 33 | `tb/ral/apb_reg_adapter.sv`, `tb/ral_env.sv` | Translate APB transactions and predict only completed operations per the contract. |
| 34 | `tb/tests/ral_access_test.sv` | Compare frontdoor, mirror, and backdoor only where supported. |
| 35 | `coverage_plan.md`, `tb/ral_cov.sv` | Sample observed transactions and classify missing bins. |
| 36 | `TESTPLAN.md`, `evidence/summary.md` | Record the affected regression, mutation outcome, and tool limitations. |

Use the [repo roadmap](../../ROADMAP.md) for the sequence and the [Week 0 guide](../00_environment/README.md) for the simulator workflow. Keep raw logs and snapshots outside the repository.

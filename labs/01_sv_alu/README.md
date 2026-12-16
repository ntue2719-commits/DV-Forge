# Week 01 - SystemVerilog ALU verification

**Status: scaffold only. No implementation or results yet.**

Write an 8-bit ALU and a self-checking testbench before introducing UVM.

## Where code and evidence go

- `rtl/`: DUT source.
- `tb/`: Testbench and verification components.
- `mutants/`: Intentional fault descriptions, never the baseline RTL.
- `evidence/`: Short evidence summaries, not generated logs.

## Session plan

These are planned files. Create each file when its session calls for it.

| Session | Files to write or update | Verification focus |
| :--- | :--- | :--- |
| 01 | `SPEC.md`, `TESTPLAN.md`, `rtl/alu.sv`, `tb/tb_directed.sv` | Write the contract and expected vectors first; then implement and check the ALU. |
| 02 | `tb/alu_txn.sv`, `tb/tb_copy.sv` | Distinguish a handle assignment from an independent copy. |
| 03 | `tb/alu_corner_txn.sv`, `tb/tb_dispatch.sv` | Observe virtual-method dispatch through base handles. |
| 04 | `tb/tb_random.sv` | Check the solver return and the ALU result separately. |
| 05 | `tb/alu_constraints.sv`, `TESTPLAN.md` | Plan directed and constrained cases for the boundaries. |
| 06 | `tb/tb_exhaustive.sv`, `mutants/manifest.md`, `evidence/summary.md` | Count exhaustive comparisons and check the XOR-to-OR mutant on a separate copy. |

Use the [repo roadmap](../../ROADMAP.md) for the sequence and the [Week 0 guide](../00_environment/README.md) for the simulator workflow. Keep raw logs and snapshots outside the repository.

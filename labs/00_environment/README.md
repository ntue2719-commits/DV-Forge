# Week 0 - Simulator Qualification

Target: Vivado Simulator 2022.2 on Windows, using the bundled UVM 1.2 library.

Observed: version checks and the scoped UVM smoke test passed. The negative control raised the expected CHECK fatal.

## Run the UVM smoke test manually

Use Vivado Simulator (XSim) 2022.2 and its bundled UVM 1.2 library. Make sure `xvlog`, `xelab`, and `xsim` are on your `PATH`. Run from the repository root:

```powershell
$repo = (Get-Location).Path
$tb = (Resolve-Path 'labs/00_environment/uvm_smoke.sv').Path
$stamp = Get-Date -Format 'yyyyMMdd_HHmmss_fff'
$run = Join-Path ($repo + '-Runs') ('uvm_smoke_' + $stamp)

New-Item -ItemType Directory -Path $run -Force | Out-Null
Push-Location -LiteralPath $run
try {
    xvlog -sv -L uvm $tb -log compile.log
    if ($LASTEXITCODE -ne 0) { throw 'Compile failed; see compile.log.' }

    xelab -L uvm -timescale '1ns/1ps' work.tb -s uvm_smoke -log elaborate.log
    if ($LASTEXITCODE -ne 0) { throw 'Elaboration failed; see elaborate.log.' }

    xsim uvm_smoke -R -onerror quit -sv_seed 101 -log positive.log
    xsim uvm_smoke -R -onerror quit -sv_seed 101 -testplusarg NEGATIVE -log negative.log

    Select-String -Path positive.log,negative.log -Pattern 'QUAL_UVM_PASS|QUAL_TIMEOUT|UVM_ERROR|UVM_FATAL|\[CHECK\]'
} finally {
    Pop-Location
}
Write-Host "Run folder: $run"
```

| Run | Expected log evidence |
| :--- | :--- |
| Positive | `QUAL_UVM_PASS checked=1`, zero UVM errors and fatals, and no timeout. |
| Negative control | One expected `[CHECK]` fatal, no pass marker, and no timeout. |

Read the log markers: both runs returned exit code `0` in the documented run. The explicit timescale resolves the testbench/bundled-package mismatch. This test checks basic factory creation and the UVM build, run, and check phases; it does not establish full simulator or UVM feature support.

The sibling `DV-Forge-Runs` folder keeps output separate from source. To clean up one run, remove only its timestamped subfolder.

## Run with the PowerShell runner

From the repository root, on a machine with Vivado installed at the path configured in [`scripts/run-xsim.ps1`](../../scripts/run-xsim.ps1):

```powershell
.\scripts\run-xsim.ps1 -Source 'labs/00_environment/uvm_smoke.sv' -Top work.tb -Uvm
.\scripts\run-xsim.ps1 -Source 'labs/00_environment/constraint_smoke.sv' -Top work.tb_constraint
```

The first command runs the UVM positive case only. Use the manual steps above for the UVM negative control.

For [`constraint_smoke.sv`](constraint_smoke.sv), check `run.log` for `QUAL_RANDOM_SAT_PASS checked=32` and `QUAL_RANDOM_UNSAT_PASS returned=0`. The deliberately unsatisfiable case may emit a solver warning. Both markers were observed with seed `101` on XSim 2022.2. This covers one constraint probe, not general solver qualification.

Broader constrained random support, assertions, functional coverage, TLM, and RAL are not yet qualified. G0 remains pending.

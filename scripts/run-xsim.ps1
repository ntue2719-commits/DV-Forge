param(
    [Parameter(Mandatory)][string[]]$Source,
    [Parameter(Mandatory)][string]$Top,
    [int]$Seed = 101,
    [switch]$Uvm
)

$ErrorActionPreference = 'Stop'
$repo = Split-Path -Parent $PSScriptRoot
$bin  = 'D:\vivado_2022.2\Vivado\2022.2\bin'
$src  = @($Source | ForEach-Object {
    (Resolve-Path -LiteralPath (Join-Path $repo $_)).Path
})
$topName = ($Top -split '\.')[-1]
$stamp = Get-Date -Format 'yyyyMMdd_HHmmss_fff'
$run = Join-Path (Join-Path (Split-Path -Parent $repo) 'DV-Forge-Runs') "${topName}_$stamp"
New-Item -ItemType Directory -Path $run | Out-Null
Write-Host "Output: $run"

$lib = @()
if ($Uvm) { $lib = @('-L', 'uvm') }

Push-Location -LiteralPath $run
try {
    & (Join-Path $bin 'xvlog.bat') -sv @lib @src -log compile.log
    if ($LASTEXITCODE -ne 0) { throw 'Compile failed; see compile.log.' }

    & (Join-Path $bin 'xelab.bat') @lib -timescale '1ns/1ps' $Top -s sim -log elaborate.log
    if ($LASTEXITCODE -ne 0) { throw 'Elaboration failed; see elaborate.log.' }

    & (Join-Path $bin 'xsim.bat') sim -R -onerror quit -sv_seed $Seed -log run.log
    if ($LASTEXITCODE -ne 0) { throw 'Simulation failed; see run.log.' }
} finally {
    Pop-Location
}
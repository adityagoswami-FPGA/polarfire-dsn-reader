param(
    [string]$SimulatorPath = "C:\Microchip\Libero_SoC_2025.1\Libero_SoC\ModelSim_Pro\win32acoem\vsim.exe"
)

$ErrorActionPreference = "Stop"
if (!(Test-Path -LiteralPath $SimulatorPath -PathType Leaf)) {
    throw "Simulator executable not found: $SimulatorPath"
}
if (!(Test-Path -LiteralPath $PSScriptRoot -PathType Container)) {
    throw "Simulation directory not found: $PSScriptRoot"
}

Push-Location -LiteralPath $PSScriptRoot
try {
    if (!(Test-Path -LiteralPath "$PSScriptRoot\modelsim.ini" -PathType Leaf)) {
        $vmapPath = Join-Path (Split-Path -Parent $SimulatorPath) "vmap.exe"
        if (!(Test-Path -LiteralPath $vmapPath -PathType Leaf)) {
            throw "Simulator library-mapping tool not found: $vmapPath"
        }
        & $vmapPath -c
        if ($LASTEXITCODE -ne 0) { throw "Could not create project-local modelsim.ini" }
    }
    & $SimulatorPath -version
    if ($LASTEXITCODE -ne 0) { throw "Simulator version query failed" }
    & $SimulatorPath -c -modelsimini "$PSScriptRoot\modelsim.ini" -l "tb_dsn_reader_simulation.log" -do "do run.do"
    $simulationExit = $LASTEXITCODE
    if ($simulationExit -ne 0) {
        throw "DSN regression failed (exit $simulationExit); see simulation/tb_dsn_reader_simulation.log"
    }
} finally {
    Pop-Location
}
exit 0

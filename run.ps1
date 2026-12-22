#requires -Version 7.7
[CmdletBinding()]
param(
    [ValidateSet('play','verify','build','smoke','shots')][string]$Mode = 'play',
    [switch]$Prepare,
    [ValidateRange(10,86400)][int]$Seconds = 1800
)
$ErrorActionPreference = 'Stop'
$engine = Join-Path $PSScriptRoot '../BlackEngine'
$window = Join-Path $PSScriptRoot 'window'
. (Join-Path $engine 'scripts/guard.ps1')
. (Join-Path $engine 'tools/resolve-gui.ps1')
$wang = Get-Wang

function Initialize-TidewatchGui {
    # Resolve our own tag in a disposable package. Neither the engine editor's
    # GUI version nor an update to the published tag can rewrite our lock.
    $manifest = Get-Content (Join-Path $window 'wang.toml') -Raw
    $pin = Read-BeGuiPin $manifest (Get-Content (Join-Path $window 'wang.lock') -Raw)
    $store = if ($env:WANG_HOME) { $env:WANG_HOME } else { Join-Path $HOME '.wang' }
    if (![IO.Path]::IsPathFullyQualified($store)) { throw 'Expected an absolute WANG_HOME' }
    $slot = Join-Path $store 'pkg' (Get-BeGuiSlot $pin)
    if ($Prepare -and !(Test-Path -LiteralPath $slot)) {
        $lease = New-BeRunCache
        try {
            Set-Content (Join-Path $lease.FullName 'wang.toml') $manifest
            [void][IO.Directory]::CreateDirectory((Join-Path $lease.FullName 'src'))
            Set-Content (Join-Path $lease.FullName 'src/main.wang') 'fn main() {}'
            Invoke-BeProcess $wang @('get','--update',$lease.FullName) 180 -SlotWaitSeconds 30
        } finally {
            Close-BeRunCache $lease
        }
    }
    if (!(Test-Path -LiteralPath $slot)) { throw 'Missing wang-gui. Add -Prepare on first launch.' }
    [void](Get-BeGuiRoot -Editor $window)
}

function Build-Tidewatch {
    if ($Mode -in 'build','verify') {
        Invoke-BeProcess $wang @('check','src/main.wang') 90 -SlotWaitSeconds 30 | Out-Host
    }
    if ($Mode -eq 'verify') {
        $cases = @(Get-ChildItem -LiteralPath tests -Filter '*.test.wang' -File)
        if (!$cases.Count) { throw "No tests in $PWD/tests" }
        foreach ($case in $cases) {
            Invoke-BeProcess $wang @('test',$case.FullName) 120 -SlotWaitSeconds 30 | Out-Host
            Invoke-BeProcess $wang @('test',$case.FullName,'--native') 180 -SlotWaitSeconds 30 | Out-Host
        }
    }
    $output = Invoke-BeBuildBin -Wang $wang -Entry 'src/main.wang' -Root $PWD.Path -OutDir 'build/bin' -ExtraArgs @('--backend','native','--no-plugins') -TimeoutSeconds 240 -SlotWaitSeconds 30
    Write-Host "$($output.Exe.Name) cached=$($output.Cached) elapsedMs=$($output.ElapsedMs)"
    return $output.Exe.FullName
}

Push-Location $PSScriptRoot
try {
    $plan = & (Join-Path $engine 'tools/project-graph.ps1') -Project $PSScriptRoot
    & (Join-Path $engine 'tools/read-scene.ps1') $plan.MainScene | Out-Null
    if ($Mode -in 'shots','smoke') {
        [void][IO.Directory]::CreateDirectory((Join-Path $PSScriptRoot 'build/shots'))
    }
    if ($Mode -in 'build','verify','shots') {
        $offline = Build-Tidewatch
        if ($Mode -eq 'verify') { Invoke-BeProcess $offline @('--soak') 120 -SlotWaitSeconds 30 }
        if ($Mode -eq 'shots') {
            Invoke-BeProcess $offline @() 120 -SlotWaitSeconds 30
            return
        }
    }
    Initialize-TidewatchGui
    Set-Location $window
    $desktop = Build-Tidewatch
    if ($Mode -in 'build','verify') { return }
    Set-Location $PSScriptRoot
    if ($Mode -eq 'smoke') {
        Invoke-BeProcess $desktop @('--smoke') 120 -SlotWaitSeconds 30
    } else {
        Invoke-BeProcess $desktop @() $Seconds -SlotWaitSeconds 30
    }
} finally {
    Pop-Location
}

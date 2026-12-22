#requires -Version 7.7
[CmdletBinding()]
param(
    [ValidateSet('play','verify','build','smoke','shots','soak')][string]$Mode = 'play',
    [switch]$Prepare,
    [switch]$NativeTests,
    [string]$Language = (Get-UICulture).Name,
    [ValidateRange(10,86400)][int]$Seconds = 1800
)
$ErrorActionPreference = 'Stop'
$engine = Join-Path $PSScriptRoot '../BlackEngine'
$window = Join-Path $PSScriptRoot 'window'
. (Join-Path $engine 'scripts/guard.ps1')
. (Join-Path $engine 'tools/resolve-gui.ps1')
$wang = Get-Wang
if ([string]::IsNullOrWhiteSpace($Language)) { $Language = 'en' }

function Initialize-PvzGui {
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

function Invoke-PvzTests {
    $cases = @(Get-ChildItem -LiteralPath tests -Filter '*.test.wang' -File) +
             @(Get-ChildItem -LiteralPath (Join-Path $window 'tests') -Filter '*.test.wang' -File)
    if (!$cases.Count) { throw 'No PvZ test files found' }
    foreach ($case in $cases) {
        Invoke-BeProcess $wang @('test',$case.FullName) 300 -SlotWaitSeconds 30 | Out-Host
        if ($NativeTests) {
            Invoke-BeProcess $wang @('test',$case.FullName,'--native') 300 -SlotWaitSeconds 30 | Out-Host
        }
    }
}

function Build-Offline {
    Invoke-BeProcess $wang @('check','src/main.wang') 90 -SlotWaitSeconds 30 | Out-Host
    $output = Invoke-BeBuildBin -Wang $wang -Entry 'src/main.wang' -Root $PSScriptRoot -OutDir 'build/bin' -ExtraArgs @('--backend','native','--no-plugins') -TimeoutSeconds 300 -SlotWaitSeconds 30
    Write-Host "$($output.Exe.Name) cached=$($output.Cached) elapsedMs=$($output.ElapsedMs)"
    return $output.Exe.FullName
}

function Build-Gui {
    Initialize-PvzGui
    Push-Location $window
    try {
        Invoke-BeProcess $wang @('check','src/main.wang') 120 -SlotWaitSeconds 30 | Out-Host
        $output = Invoke-BeBuildBin -Wang $wang -Entry 'src/main.wang' -Root $window -OutDir 'build/bin' -ExtraArgs @('--backend','native','--no-plugins') -TimeoutSeconds 300 -SlotWaitSeconds 30
        Write-Host "$($output.Exe.Name) cached=$($output.Cached) elapsedMs=$($output.ElapsedMs)"
        return $output.Exe.FullName
    } finally {
        Pop-Location
    }
}

Push-Location $PSScriptRoot
try {
    $plan = & (Join-Path $engine 'tools/project-graph.ps1') -Project $PSScriptRoot
    & (Join-Path $engine 'tools/read-scene.ps1') $plan.MainScene | Out-Null
    if ($Mode -in 'shots','smoke') {
        [void][IO.Directory]::CreateDirectory((Join-Path $PSScriptRoot 'build/shots'))
    }
    if ($Mode -eq 'verify') {
        Invoke-PvzTests
        [void](Build-Offline)
        [void](Build-Gui)
        return
    }
    if ($Mode -eq 'build') {
        [void](Build-Offline)
        [void](Build-Gui)
        return
    }
    if ($Mode -eq 'shots') {
        $offline = Build-Offline
        Invoke-BeProcess $offline @('--lang',$Language) 240 -SlotWaitSeconds 30
        return
    }
    if ($Mode -eq 'soak') {
        $offline = Build-Offline
        Invoke-BeProcess $offline @('--soak') 240 -SlotWaitSeconds 30
        return
    }
    $desktop = Build-Gui
    Set-Location $PSScriptRoot
    if ($Mode -eq 'smoke') {
        Invoke-BeProcess $desktop @('--smoke','--lang',$Language) 180 -SlotWaitSeconds 30
    } else {
        Invoke-BeProcess $desktop @('--lang',$Language,'--seconds',$Seconds) ($Seconds + 60) -SlotWaitSeconds 30
    }
} finally {
    Pop-Location
}

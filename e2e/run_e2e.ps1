[CmdletBinding()]
param(
    [ValidateSet('1', '2', '3', '4', 'all')]
    [string]$Tier = 'all',
    [switch]$DryRun,
    [switch]$SelfCheck,
    [string]$DeviceSerial = '13313704A7002002',
    [string]$ApkPath = '',
    [string]$PackageName = 'com.lightweight.launcher',
    [string]$ActivityName = 'com.lightweight.launcher.ui.MainActivity',
    [string]$OutputDir = 'e2e\results',
    [switch]$KeepAppInstalled,
    [string]$FilterId = ''
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$e2eRoot = $PSScriptRoot
$projectRoot = Split-Path -Parent $e2eRoot
$resolvedOutputDir = if ([System.IO.Path]::IsPathRooted($OutputDir)) {
    $OutputDir
} else {
    Join-Path $projectRoot $OutputDir
}

function Import-E2ELibraries {
    param([Parameter(Mandatory = $true)][string]$RootDir)
    $libDir = Join-Path $RootDir 'lib'
    foreach ($mod in @('common.psm1', 'apk_inspect.psm1', 'assertions.psm1', 'adb_helpers.psm1', 'uiautomator_helpers.psm1')) {
        $modPath = Join-Path $libDir $mod
        if (-not (Test-Path $modPath)) {
            throw "Required E2E library module missing: $modPath"
        }
        Import-Module $modPath -Force -DisableNameChecking -Scope Global
    }
}

function Get-MergedActionRegistry {
    $merged = @{}
    $registries = @(
        (Get-Tier1ActionRegistry),
        (Get-Tier2ActionRegistry),
        (Get-Tier3ActionRegistry),
        (Get-Tier4ActionRegistry)
    )
    foreach ($reg in $registries) {
        foreach ($k in $reg.Keys) {
            if ($merged.ContainsKey($k)) {
                throw "Duplicate action registration detected: $k"
            }
            $merged[$k] = $reg[$k]
        }
    }
    return $merged
}

function Read-E2EManifest {
    param([Parameter(Mandatory = $true)][string]$RootDir)
    $manifestPath = Join-Path $RootDir 'manifests\e2e_cases.json'
    if (-not (Test-Path $manifestPath)) {
        throw "Manifest not found: $manifestPath"
    }
    $raw = Get-Content -Path $manifestPath -Raw -Encoding UTF8
    $manifest = $raw | ConvertFrom-Json
    if ($null -eq $manifest -or $null -eq $manifest.cases) {
        throw "Invalid manifest JSON in $manifestPath"
    }
    return $manifest
}

function Select-ManifestCases {
    param(
        [Parameter(Mandatory = $true)]$Manifest,
        [Parameter(Mandatory = $true)][string]$TierFilter,
        [string]$IdFilter = ''
    )
    $selected = @($Manifest.cases)
    if ($TierFilter -ne 'all') {
        $selected = @($selected | Where-Object { [string]$_.tier -eq $TierFilter })
    }
    if (-not [string]::IsNullOrWhiteSpace($IdFilter)) {
        $selected = @($selected | Where-Object { $_.id -eq $IdFilter -or $_.id -like $IdFilter })
    }
    return ,$selected
}

function Invoke-SelfCheckMode {
    param(
        [Parameter(Mandatory = $true)][string]$RootDir,
        [Parameter(Mandatory = $true)]$Manifest,
        [Parameter(Mandatory = $true)][hashtable]$Registry
    )
    Write-Output '[SelfCheck] 1/4 Checking PowerShell 5.1 AST syntax across e2e/...'
    $psFiles = @(Get-ChildItem -Path $RootDir -Recurse -File | Where-Object { $_.Extension -in @('.ps1', '.psm1') } | Sort-Object FullName)
    $parseFailures = New-Object System.Collections.Generic.List[string]
    foreach ($f in $psFiles) {
        $tokens = $null
        $errors = $null
        [void][System.Management.Automation.Language.Parser]::ParseFile($f.FullName, [ref]$tokens, [ref]$errors)
        if ($null -ne $errors -and $errors.Count -gt 0) {
            foreach ($e in $errors) {
                $parseFailures.Add("$($f.FullName):$($e.Extent.StartLineNumber): $($e.Message)")
            }
        }
    }
    if ($parseFailures.Count -gt 0) {
        throw ("PS 5.1 AST parse errors:`n" + ($parseFailures -join "`n"))
    }
    Write-Output "[SelfCheck]   OK: $($psFiles.Count) PowerShell files parsed with 0 errors."

    Write-Output '[SelfCheck] 2/4 Checking manifest schema and 140-case registry parity...'
    $cases = @($Manifest.cases)
    if ($cases.Count -ne 140) {
        throw "Expected 140 manifest cases, got $($cases.Count)"
    }
    $idSet = New-Object 'System.Collections.Generic.HashSet[string]'
    $actionSet = New-Object 'System.Collections.Generic.HashSet[string]'
    $tierCounts = @{ 1 = 0; 2 = 0; 3 = 0; 4 = 0 }
    foreach ($c in $cases) {
        foreach ($reqProp in @('id', 'tier', 'feature', 'title', 'action', 'requires_device', 'params')) {
            if (-not ($c.PSObject.Properties.Name -contains $reqProp)) {
                throw "Case missing required property '$reqProp'"
            }
        }
        if (-not $idSet.Add([string]$c.id)) { throw "Duplicate case id: $($c.id)" }
        if (-not $actionSet.Add([string]$c.action)) { throw "Duplicate case action: $($c.action)" }
        if ([string]$c.feature -notmatch '^F([1-9]|10)$') { throw "Invalid feature '$($c.feature)' on $($c.id)" }
        if ($c.requires_device -isnot [bool]) { throw "requires_device must be boolean on $($c.id)" }
        $t = [int]$c.tier
        if (-not $tierCounts.ContainsKey($t)) { throw "Unexpected tier $t on $($c.id)" }
        $tierCounts[$t]++
        if (-not $Registry.ContainsKey([string]$c.action)) {
            throw "Manifest action '$($c.action)' ($($c.id)) missing from tier registry"
        }
    }
    if ($tierCounts[1] -ne 60 -or $tierCounts[2] -ne 60 -or $tierCounts[3] -ne 14 -or $tierCounts[4] -ne 6) {
        throw "Unexpected tier counts: T1=$($tierCounts[1]), T2=$($tierCounts[2]), T3=$($tierCounts[3]), T4=$($tierCounts[4])"
    }
    foreach ($rk in $Registry.Keys) {
        if (-not $actionSet.Contains([string]$rk)) {
            throw "Extra registry action not in manifest: $rk"
        }
    }
    Write-Output "[SelfCheck]   OK: 140/140 cases verified (T1=60, T2=60, T3=14, T4=6), 1:1 registry parity."

    Write-Output '[SelfCheck] 3/4 Running opaque-box static scan...'
    $forbiddenPatterns = @(
        ('R' + '\.' + 'id' + '\.'),
        ('Home' + 'ViewController'),
        ('Drawer' + 'ViewController'),
        ('Drawer' + 'Adapter'),
        ('Settings' + 'ViewController'),
        ('App' + 'ActionsDialog'),
        ('Theme' + 'Tokens'),
        ('Prefs' + 'Codec'),
        ('Android' + 'AppCatalog'),
        ('SharedPrefs' + 'Repository'),
        ('Activity' + 'Launcher'),
        ('Favorites' + 'Store'),
        ('App' + 'FilterSort'),
        ('Search' + 'Reducer'),
        ('Launch' + 'IntentPlanner'),
        ('com\.lightweight\.launcher\.' + 'core')
    )
    $scanFiles = @(Get-ChildItem -Path $RootDir -Recurse -File | Where-Object { $_.Extension -in @('.ps1', '.psm1', '.json') -and $_.FullName -notlike '*\results\*' })
    $violations = New-Object System.Collections.Generic.List[string]
    foreach ($sf in $scanFiles) {
        $text = Get-Content -Path $sf.FullName -Raw -Encoding UTF8
        foreach ($pat in $forbiddenPatterns) {
            if ($text -match $pat) {
                $violations.Add("$($sf.FullName) matched forbidden pattern '$pat'")
            }
        }
    }
    if ($violations.Count -gt 0) {
        throw ("Opaque-box violation(s) detected:`n" + ($violations -join "`n"))
    }
    Write-Output "[SelfCheck]   OK: 0 opaque-box violations across $($scanFiles.Count) files."

    Write-Output '[SelfCheck] 4/4 Verifying offline SDK/Gradle tool paths...'
    $tools = Get-SdkToolPaths
    foreach ($toolName in @('Aapt2', 'ApkAnalyzer', 'ApkSigner', 'Gradle', 'AndroidJar')) {
        $p = [string]$tools.$toolName
        if ([string]::IsNullOrWhiteSpace($p) -or -not (Test-Path $p)) {
            throw "Required offline SDK/Gradle tool '$toolName' missing at: $p"
        }
    }
    Write-Output '[SelfCheck]   OK: Offline SDK/Gradle tools verified (no ADB required).'
    Write-Output '[SelfCheck] PASSED.'
}

try {
    Import-E2ELibraries -RootDir $e2eRoot
    $testsDir = Join-Path $e2eRoot 'tests'
    foreach ($tf in @('tier1_feature_coverage.ps1', 'tier2_boundary_corner.ps1', 'tier3_cross_feature.ps1', 'tier4_real_world.ps1')) {
        $tfPath = Join-Path $testsDir $tf
        if (-not (Test-Path $tfPath)) {
            throw "Required E2E tier script missing: $tfPath"
        }
        . $tfPath
    }
    $manifest = Read-E2EManifest -RootDir $e2eRoot
    $registry = Get-MergedActionRegistry

    if ($SelfCheck) {
        Invoke-SelfCheckMode -RootDir $e2eRoot -Manifest $manifest -Registry $registry
        exit 0
    }

    $selectedCases = Select-ManifestCases -Manifest $manifest -TierFilter $Tier -IdFilter $FilterId
    if ($selectedCases.Count -eq 0) {
        [Console]::Error.WriteLine("No test cases matched Tier='$Tier' FilterId='$FilterId'.")
        exit 2
    }
    foreach ($sc in $selectedCases) {
        if (-not $registry.ContainsKey([string]$sc.action)) {
            [Console]::Error.WriteLine("Selected case '$($sc.id)' references unregistered action '$($sc.action)'.")
            exit 2
        }
    }

    $apkInfo = Resolve-TargetApkPath -ProjectRoot $projectRoot -ExplicitApkPath $ApkPath
    if (-not [string]::IsNullOrWhiteSpace($ApkPath) -and -not $apkInfo.Found) {
        [Console]::Error.WriteLine("Explicit -ApkPath not found: $ApkPath")
        exit 2
    }

    if ($DryRun) {
        $outDirs = New-E2EOutputDirectories -OutputDir $resolvedOutputDir
        $devCount = @($selectedCases | Where-Object { $_.requires_device }).Count
        $offCount = $selectedCases.Count - $devCount
        Write-Output "[DryRun] Tier=$Tier FilterId='$FilterId' Selected=$($selectedCases.Count) (offline=$offCount, device=$devCount)"
        Write-Output "[DryRun] Target APK: $($apkInfo.Path) (Found=$($apkInfo.Found), Size=$($apkInfo.SizeBytes) B)"

        $dryResults = New-Object System.Collections.Generic.List[object]
        foreach ($c in $selectedCases) {
            Write-Output ("  [{0}] T{1} {2} (device={3}) {4} - {5}" -f $c.id, $c.tier, $c.feature, $c.requires_device, $c.action, $c.title)
            $dryResults.Add((New-TestResult -Id ([string]$c.id) -Tier ([int]$c.tier) -Feature ([string]$c.feature) -Title ([string]$c.title) -Action ([string]$c.action) -Status 'SKIP' -DurationMs 0 -Message 'Dry-run: execution skipped'))
        }

        $summary = [PSCustomObject]@{
            timestamp_utc = (Get-Date).ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ')
            device_serial = $DeviceSerial
            package_name  = $PackageName
            activity_name = $ActivityName
            apk_path      = $apkInfo.Path
            tier          = $Tier
            filter_id     = $FilterId
            counts        = [PSCustomObject]@{
                total   = $selectedCases.Count
                passed  = 0
                failed  = 0
                errors  = 0
                skipped = $selectedCases.Count
            }
            results       = [object[]]$dryResults.ToArray()
        }
        $jsonOut = Write-ResultsJson -OutputDir $outDirs.Root -SummaryObject $summary
        $mdOut = Write-SummaryMarkdown -OutputDir $outDirs.Root -SummaryObject $summary
        Write-Output "[DryRun] Wrote $jsonOut and $mdOut"
        exit 0
    }

    # Live execution preflight
    $tools = Get-SdkToolPaths
    $needsDevice = @($selectedCases | Where-Object { $_.requires_device }).Count -gt 0
    $willBuildApk = @($selectedCases | Where-Object { $_.action -eq 'Test-T1-F1-GradleReleaseBuild' }).Count -gt 0

    foreach ($reqTool in @('Aapt2', 'ApkAnalyzer', 'ApkSigner', 'Gradle')) {
        $tp = [string]$tools.$reqTool
        if ([string]::IsNullOrWhiteSpace($tp) -or -not (Test-Path $tp)) {
            [Console]::Error.WriteLine("Required tool '$reqTool' missing: $tp")
            exit 2
        }
    }
    if ($needsDevice) {
        if ([string]::IsNullOrWhiteSpace([string]$tools.Adb) -or -not (Test-Path $tools.Adb)) {
            [Console]::Error.WriteLine("adb.exe missing: $($tools.Adb)")
            exit 2
        }
        if (-not $apkInfo.Found -and -not $willBuildApk) {
            [Console]::Error.WriteLine("Target APK not found at $($apkInfo.Path) and build step is not included.")
            exit 2
        }
        $conn = Get-DeviceConnectionState -Serial $DeviceSerial -Tools $tools
        if (-not $conn.Connected) {
            [Console]::Error.WriteLine("ADB device '$DeviceSerial' is not connected (state='$($conn.State)', err='$($conn.StdErr)').")
            exit 2
        }
    } elseif (-not $apkInfo.Found -and -not $willBuildApk) {
        [Console]::Error.WriteLine("Target APK not found at $($apkInfo.Path).")
        exit 2
    }

    $outDirs = New-E2EOutputDirectories -OutputDir $resolvedOutputDir
    $logFile = Join-Path $outDirs.Logs 'run_e2e.log'
    $savedState = $null
    $runStartTs = ''
    $apkInstalledForRun = $false
    $results = New-Object System.Collections.Generic.List[object]

    $Ctx = [PSCustomObject]@{
        ProjectRoot      = $projectRoot
        E2ERoot          = $e2eRoot
        DeviceSerial     = $DeviceSerial
        PackageName      = $PackageName
        ActivityName     = $ActivityName
        Component        = "$PackageName/$ActivityName"
        Tools            = $tools
        ApkInfo          = $apkInfo
        ExplicitApkPath  = $ApkPath
        OutputDirs       = $outDirs
        State            = $null
        RunStartDeviceTs = ''
    }

    try {
        if ($needsDevice) {
            Write-E2ELog -Message "Saving device state for $DeviceSerial..." -LogFile $logFile
            $savedState = Save-DeviceState -Serial $DeviceSerial -PackageName $PackageName -Tools $tools
            $Ctx.State = $savedState
            Ensure-DeviceAwakeAndUnlocked -Serial $DeviceSerial -Tools $tools
            $runStartTs = Get-DeviceTimestamp -Serial $DeviceSerial -Tools $tools
            $Ctx.RunStartDeviceTs = $runStartTs
            Clear-Logcat -Serial $DeviceSerial -Tools $tools
        }

        Write-E2ELog -Message "Starting E2E execution: Tier=$Tier FilterId='$FilterId' Cases=$($selectedCases.Count)" -LogFile $logFile

        foreach ($tc in $selectedCases) {
            if ($tc.requires_device -and -not $apkInstalledForRun) {
                if (-not $Ctx.ApkInfo.Found) {
                    throw "Target APK not available before device test $($tc.id)"
                }
                if ([string]$tc.action -ne 'Test-T1-F1-InstallAndHomeRegistration') {
                    Write-E2ELog -Message "Installing target APK ($($Ctx.ApkInfo.Path)) before $($tc.id)..." -LogFile $logFile
                    $instRes = Install-ApkOnDevice -Serial $DeviceSerial -ApkPath $Ctx.ApkInfo.Path -Tools $tools -GrantPermissions
                    if (-not $instRes.Success) {
                        throw "Pre-test APK installation failed: $($instRes.Output)"
                    }
                    $apkInstalledForRun = $true
                }
            }

            Write-E2ELog -Message "Running [$($tc.id)] $($tc.action)..." -LogFile $logFile
            $res = Invoke-TestCaseWrapper -TestCase $tc -Handler $registry[[string]$tc.action] -Context $Ctx
            $results.Add($res)
            Write-E2ELog -Message "Result [$($tc.id)] $($res.status) ($($res.duration_ms)ms): $($res.message)" -Level $(if ($res.status -eq 'PASS') { 'INFO' } else { 'WARN' }) -LogFile $logFile

            if ([string]$tc.action -eq 'Test-T1-F1-InstallAndHomeRegistration' -and $res.status -eq 'PASS') {
                $apkInstalledForRun = $true
            }
        }
    } finally {
        if ($null -ne $savedState) {
            Write-E2ELog -Message "Restoring device state for $DeviceSerial (KeepAppInstalled=$KeepAppInstalled)..." -LogFile $logFile
            Restore-DeviceState -State $savedState -Tools $tools -KeepAppInstalled:$KeepAppInstalled
        }
    }

    $resultsArr = [object[]]$results.ToArray()
    $passedCount = @($resultsArr | Where-Object { $_.status -eq 'PASS' }).Count
    $failedCount = @($resultsArr | Where-Object { $_.status -eq 'FAIL' }).Count
    $errorCount = @($resultsArr | Where-Object { $_.status -eq 'ERROR' }).Count
    $skippedCount = @($resultsArr | Where-Object { $_.status -eq 'SKIP' }).Count

    $summaryObj = [PSCustomObject]@{
        timestamp_utc = (Get-Date).ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ')
        device_serial = $DeviceSerial
        package_name  = $PackageName
        activity_name = $ActivityName
        apk_path      = $Ctx.ApkInfo.Path
        tier          = $Tier
        filter_id     = $FilterId
        counts        = [PSCustomObject]@{
            total   = $resultsArr.Count
            passed  = $passedCount
            failed  = $failedCount
            errors  = $errorCount
            skipped = $skippedCount
        }
        results       = $resultsArr
    }
    $jsonOut = Write-ResultsJson -OutputDir $outDirs.Root -SummaryObject $summaryObj
    $mdOut = Write-SummaryMarkdown -OutputDir $outDirs.Root -SummaryObject $summaryObj
    Write-E2ELog -Message "Completed: PASS=$passedCount FAIL=$failedCount ERROR=$errorCount SKIP=$skippedCount | Report: $mdOut" -LogFile $logFile

    if ($failedCount -gt 0 -or $errorCount -gt 0) {
        exit 1
    }
    exit 0
} catch {
    [Console]::Error.WriteLine("E2E Runner Infrastructure Error: $($_.Exception.Message)")
    exit 2
}

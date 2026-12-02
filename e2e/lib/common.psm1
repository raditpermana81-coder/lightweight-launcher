Set-StrictMode -Version Latest

function Get-E2ERootPath {
    param([string]$ScriptRoot = $PSScriptRoot)
    return (Split-Path -Parent $ScriptRoot)
}

function Get-ProjectRootPath {
    param([string]$E2ERoot)
    if ([string]::IsNullOrWhiteSpace($E2ERoot)) {
        $E2ERoot = Get-E2ERootPath
    }
    return (Split-Path -Parent $E2ERoot)
}

function Get-SdkToolPaths {
    $localAndroid = Join-Path $env:LOCALAPPDATA 'Android'
    $sdkRoot = Join-Path $localAndroid 'Sdk'
    $buildToolsRoot = Join-Path $sdkRoot 'build-tools'
    $buildToolsVer = '35.0.0'
    if (Test-Path $buildToolsRoot) {
        if (-not (Test-Path (Join-Path $buildToolsRoot $buildToolsVer))) {
            $firstVer = Get-ChildItem -Path $buildToolsRoot -Directory | Sort-Object Name -Descending | Select-Object -First 1
            if ($null -ne $firstVer) {
                $buildToolsVer = $firstVer.Name
            }
        }
    }
    $btDir = Join-Path $buildToolsRoot $buildToolsVer
    $platformJar = Join-Path $sdkRoot 'platforms\android-35\android.jar'
    if (-not (Test-Path $platformJar)) {
        $platformsDir = Join-Path $sdkRoot 'platforms'
        if (Test-Path $platformsDir) {
            $pDir = Get-ChildItem -Path $platformsDir -Directory | Sort-Object Name -Descending | Select-Object -First 1
            if ($null -ne $pDir) {
                $candidateJar = Join-Path $pDir.FullName 'android.jar'
                if (Test-Path $candidateJar) {
                    $platformJar = $candidateJar
                }
            }
        }
    }

    $javaExe = ''
    $javacExe = ''
    $keytoolExe = ''
    $jdkCandidates = @()
    if (-not [string]::IsNullOrWhiteSpace($env:JAVA_HOME)) {
        $jdkCandidates += $env:JAVA_HOME
    }
    $jdkCandidates += (Join-Path $localAndroid 'jdk-17')
    foreach ($jdk in $jdkCandidates) {
        $candJava = Join-Path $jdk 'bin\java.exe'
        if (Test-Path $candJava) {
            $javaExe = $candJava
            $javacExe = Join-Path $jdk 'bin\javac.exe'
            $keytoolExe = Join-Path $jdk 'bin\keytool.exe'
            break
        }
    }

    $gradleBat = Join-Path $localAndroid 'gradle-8.10.2\bin\gradle.bat'
    if (-not (Test-Path $gradleBat)) {
        $gMatch = Get-ChildItem -Path $localAndroid -Directory -Filter 'gradle-*' -ErrorAction SilentlyContinue | Sort-Object Name -Descending | Select-Object -First 1
        if ($null -ne $gMatch) {
            $gradleBat = Join-Path $gMatch.FullName 'bin\gradle.bat'
        }
    }

    return [PSCustomObject]@{
        SdkRoot        = $sdkRoot
        BuildToolsDir  = $btDir
        Adb            = (Join-Path $sdkRoot 'platform-tools\adb.exe')
        Aapt2          = (Join-Path $btDir 'aapt2.exe')
        ApkAnalyzer    = (Join-Path $sdkRoot 'cmdline-tools\latest\bin\apkanalyzer.bat')
        ApkSigner      = (Join-Path $btDir 'apksigner.bat')
        DexDump        = (Join-Path $btDir 'dexdump.exe')
        D8             = (Join-Path $btDir 'd8.bat')
        ZipAlign       = (Join-Path $btDir 'zipalign.exe')
        AndroidJar     = $platformJar
        Gradle         = $gradleBat
        Java           = $javaExe
        Javac          = $javacExe
        Keytool        = $keytoolExe
    }
}

function ConvertTo-QuotedArg {
    param([string]$Arg)
    if ($null -eq $Arg) { return '""' }
    if ($Arg -eq '') { return '""' }
    if ($Arg -match '[\s"]') {
        $escaped = $Arg -replace '(\\*)"', '$1$1\"'
        $escaped = $escaped -replace '(\\+)$', '$1$1'
        return ('"' + $escaped + '"')
    }
    return $Arg
}

function Invoke-NativeTool {
    param(
        [Parameter(Mandatory = $true)][string]$FilePath,
        [string[]]$Arguments = @(),
        [string]$WorkingDirectory = '',
        [int]$TimeoutMs = 60000,
        [hashtable]$EnvironmentOverrides = $null
    )

    if (-not (Test-Path $FilePath)) {
        throw "Native tool not found: $FilePath"
    }

    $argList = @()
    foreach ($a in $Arguments) {
        $argList += (ConvertTo-QuotedArg -Arg $a)
    }
    $joinedArgs = ($argList -join ' ')

    $psi = [System.Diagnostics.ProcessStartInfo]::new()
    $ext = [System.IO.Path]::GetExtension($FilePath).ToLowerInvariant()
    if ($ext -eq '.bat' -or $ext -eq '.cmd') {
        $psi.FileName = 'cmd.exe'
        $cmdTarget = ConvertTo-QuotedArg -Arg $FilePath
        if ([string]::IsNullOrEmpty($joinedArgs)) {
            $psi.Arguments = "/d /c $cmdTarget"
        } else {
            $psi.Arguments = "/d /c `"$cmdTarget $joinedArgs`""
        }
    } else {
        $psi.FileName = $FilePath
        $psi.Arguments = $joinedArgs
    }

    if (-not [string]::IsNullOrWhiteSpace($WorkingDirectory)) {
        $psi.WorkingDirectory = $WorkingDirectory
    }
    $psi.UseShellExecute = $false
    $psi.CreateNoWindow = $true
    $psi.RedirectStandardOutput = $true
    $psi.RedirectStandardError = $true
    $psi.StandardOutputEncoding = [System.Text.Encoding]::UTF8
    $psi.StandardErrorEncoding = [System.Text.Encoding]::UTF8

    if ($null -ne $EnvironmentOverrides) {
        foreach ($k in $EnvironmentOverrides.Keys) {
            $v = $EnvironmentOverrides[$k]
            if ($null -eq $v) {
                $psi.EnvironmentVariables.Remove($k)
            } else {
                $psi.EnvironmentVariables[$k] = [string]$v
            }
        }
    }

    $proc = [System.Diagnostics.Process]::new()
    $proc.StartInfo = $psi
    $timedOut = $false
    try {
        [void]$proc.Start()
        $outTask = $proc.StandardOutput.ReadToEndAsync()
        $errTask = $proc.StandardError.ReadToEndAsync()
        $exited = $proc.WaitForExit($TimeoutMs)
        if (-not $exited) {
            $timedOut = $true
            try { $proc.Kill() } catch {}
        } else {
            $proc.WaitForExit()
        }
        $stdout = ''
        $stderr = ''
        try {
            if ($outTask.Wait(3000)) { $stdout = $outTask.Result }
        } catch {}
        try {
            if ($errTask.Wait(3000)) { $stderr = $errTask.Result }
        } catch {}
        $exitCode = -1
        if (-not $timedOut) {
            $exitCode = $proc.ExitCode
        }
        return [PSCustomObject]@{
            ExitCode = $exitCode
            StdOut   = $stdout
            StdErr   = $stderr
            TimedOut = $timedOut
            Command  = "$FilePath $joinedArgs"
        }
    } finally {
        $proc.Dispose()
    }
}

function Invoke-NativeBinaryCapture {
    param(
        [Parameter(Mandatory = $true)][string]$FilePath,
        [string[]]$Arguments = @(),
        [Parameter(Mandatory = $true)][string]$OutputFilePath,
        [int]$TimeoutMs = 30000
    )

    if (-not (Test-Path $FilePath)) {
        throw "Native tool not found: $FilePath"
    }
    $outDir = Split-Path -Parent $OutputFilePath
    if (-not [string]::IsNullOrWhiteSpace($outDir) -and -not (Test-Path $outDir)) {
        New-Item -ItemType Directory -Force -Path $outDir | Out-Null
    }

    $argList = @()
    foreach ($a in $Arguments) {
        $argList += (ConvertTo-QuotedArg -Arg $a)
    }

    $psi = [System.Diagnostics.ProcessStartInfo]::new()
    $psi.FileName = $FilePath
    $psi.Arguments = ($argList -join ' ')
    $psi.UseShellExecute = $false
    $psi.CreateNoWindow = $true
    $psi.RedirectStandardOutput = $true
    $psi.RedirectStandardError = $true

    $proc = [System.Diagnostics.Process]::new()
    $proc.StartInfo = $psi
    $timedOut = $false
    try {
        [void]$proc.Start()
        $errTask = $proc.StandardError.ReadToEndAsync()
        $fs = [System.IO.File]::Create($OutputFilePath)
        try {
            $copyTask = $proc.StandardOutput.BaseStream.CopyToAsync($fs)
            if (-not $proc.WaitForExit($TimeoutMs)) {
                $timedOut = $true
                try { $proc.Kill() } catch {}
            } else {
                $proc.WaitForExit()
            }
            try { [void]$copyTask.Wait(3000) } catch {}
        } finally {
            $fs.Dispose()
        }
        $stderr = ''
        try {
            if ($errTask.Wait(3000)) { $stderr = $errTask.Result }
        } catch {}
        $exitCode = -1
        if (-not $timedOut) {
            $exitCode = $proc.ExitCode
        }
        return [PSCustomObject]@{
            ExitCode   = $exitCode
            OutputFile = $OutputFilePath
            StdErr     = $stderr
            TimedOut   = $timedOut
            Command    = "$FilePath $($psi.Arguments)"
        }
    } finally {
        $proc.Dispose()
    }
}

function Resolve-TargetApkPath {
    param(
        [string]$ProjectRoot,
        [string]$ExplicitApkPath = ''
    )

    if (-not [string]::IsNullOrWhiteSpace($ExplicitApkPath)) {
        if (Test-Path $ExplicitApkPath) {
            $item = Get-Item -Path $ExplicitApkPath
            return [PSCustomObject]@{
                Found     = $true
                Path      = $item.FullName
                SizeBytes = [int64]$item.Length
                Variant   = 'explicit'
            }
        }
        return [PSCustomObject]@{
            Found     = $false
            Path      = $ExplicitApkPath
            SizeBytes = [int64]0
            Variant   = 'explicit'
        }
    }

    $candidates = @(
        @{ Path = (Join-Path $ProjectRoot 'app\build\outputs\apk\release\app-release.apk'); Variant = 'release' },
        @{ Path = (Join-Path $ProjectRoot 'app\build\outputs\apk\release\*.apk'); Variant = 'release-glob' },
        @{ Path = (Join-Path $ProjectRoot 'app\build\outputs\apk\debug\app-debug.apk'); Variant = 'debug' },
        @{ Path = (Join-Path $ProjectRoot 'app\build\outputs\apk\debug\*.apk'); Variant = 'debug-glob' }
    )

    foreach ($c in $candidates) {
        if ($c.Path.Contains('*')) {
            $match = Get-ChildItem -Path $c.Path -ErrorAction SilentlyContinue | Sort-Object LastWriteTime -Descending | Select-Object -First 1
            if ($null -ne $match) {
                return [PSCustomObject]@{
                    Found     = $true
                    Path      = $match.FullName
                    SizeBytes = [int64]$match.Length
                    Variant   = $c.Variant
                }
            }
        } elseif (Test-Path $c.Path) {
            $item = Get-Item -Path $c.Path
            return [PSCustomObject]@{
                Found     = $true
                Path      = $item.FullName
                SizeBytes = [int64]$item.Length
                Variant   = $c.Variant
            }
        }
    }

    return [PSCustomObject]@{
        Found     = $false
        Path      = (Join-Path $ProjectRoot 'app\build\outputs\apk\release\app-release.apk')
        SizeBytes = [int64]0
        Variant   = 'pending'
    }
}

function New-E2EOutputDirectories {
    param([Parameter(Mandatory = $true)][string]$OutputDir)
    $dirs = @(
        $OutputDir,
        (Join-Path $OutputDir 'screenshots'),
        (Join-Path $OutputDir 'dumps'),
        (Join-Path $OutputDir 'logs')
    )
    foreach ($d in $dirs) {
        if (-not (Test-Path $d)) {
            New-Item -ItemType Directory -Force -Path $d | Out-Null
        }
    }
    return [PSCustomObject]@{
        Root        = (Resolve-Path $OutputDir).Path
        Screenshots = (Resolve-Path (Join-Path $OutputDir 'screenshots')).Path
        Dumps       = (Resolve-Path (Join-Path $OutputDir 'dumps')).Path
        Logs        = (Resolve-Path (Join-Path $OutputDir 'logs')).Path
    }
}

function Write-E2ELog {
    param(
        [Parameter(Mandatory = $true)][string]$Message,
        [string]$Level = 'INFO',
        [string]$LogFile = ''
    )
    $ts = (Get-Date).ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ')
    $line = "[$ts][$Level] $Message"
    Write-Output $line
    if (-not [string]::IsNullOrWhiteSpace($LogFile)) {
        Add-Content -Path $LogFile -Value $line -Encoding UTF8
    }
}

function Get-NormalizedLabel {
    param([string]$InputText)
    if ([string]::IsNullOrWhiteSpace($InputText)) { return '' }
    $nfkd = $InputText.Normalize([System.Text.NormalizationForm]::FormKD)
    $sb = [System.Text.StringBuilder]::new()
    foreach ($ch in $nfkd.ToCharArray()) {
        $cat = [System.Globalization.CharUnicodeInfo]::GetUnicodeCategory($ch)
        if ($cat -ne [System.Globalization.UnicodeCategory]::NonSpacingMark) {
            [void]$sb.Append($ch)
        }
    }
    return $sb.ToString().ToLowerInvariant().Trim()
}

function Get-Median {
    param([double[]]$Values)
    if ($null -eq $Values -or $Values.Count -eq 0) { return 0.0 }
    $sorted = @($Values | Sort-Object)
    $count = $sorted.Count
    if (($count % 2) -eq 1) {
        return [double]$sorted[[int][Math]::Floor($count / 2)]
    }
    $mid1 = [double]$sorted[($count / 2) - 1]
    $mid2 = [double]$sorted[$count / 2]
    return ($mid1 + $mid2) / 2.0
}

function Get-Percentile {
    param(
        [double[]]$Values,
        [double]$Percent
    )
    if ($null -eq $Values -or $Values.Count -eq 0) { return 0.0 }
    $sorted = @($Values | Sort-Object)
    $idx = [int][Math]::Ceiling(($Percent / 100.0) * $sorted.Count) - 1
    if ($idx -lt 0) { $idx = 0 }
    if ($idx -ge $sorted.Count) { $idx = $sorted.Count - 1 }
    return [double]$sorted[$idx]
}

function Write-Utf8File {
    param(
        [Parameter(Mandatory = $true)][string]$Path,
        [Parameter(Mandatory = $true)][string]$Content,
        [switch]$WithBom
    )
    $dir = Split-Path -Parent $Path
    if (-not [string]::IsNullOrWhiteSpace($dir) -and -not (Test-Path $dir)) {
        New-Item -ItemType Directory -Force -Path $dir | Out-Null
    }
    $enc = [System.Text.UTF8Encoding]::new([bool]$WithBom)
    [System.IO.File]::WriteAllText($Path, $Content, $enc)
}

function Write-ResultsJson {
    param(
        [Parameter(Mandatory = $true)][string]$OutputDir,
        [Parameter(Mandatory = $true)]$SummaryObject
    )
    $path = Join-Path $OutputDir 'results.json'
    $json = $SummaryObject | ConvertTo-Json -Depth 10
    Write-Utf8File -Path $path -Content $json
    return $path
}

function Write-SummaryMarkdown {
    param(
        [Parameter(Mandatory = $true)][string]$OutputDir,
        [Parameter(Mandatory = $true)]$SummaryObject
    )
    $path = Join-Path $OutputDir 'summary.md'
    $sb = [System.Text.StringBuilder]::new()
    [void]$sb.AppendLine('# E2E Test Run Summary - lightweight_launcher')
    [void]$sb.AppendLine('')
    [void]$sb.AppendLine("- **Timestamp (UTC)**: $($SummaryObject.timestamp_utc)")
    [void]$sb.AppendLine("- **Device**: $($SummaryObject.device_serial)")
    [void]$sb.AppendLine("- **Package**: $($SummaryObject.package_name)")
    [void]$sb.AppendLine("- **APK Path**: $($SummaryObject.apk_path)")
    [void]$sb.AppendLine("- **Total**: $($SummaryObject.counts.total) | **PASS**: $($SummaryObject.counts.passed) | **FAIL**: $($SummaryObject.counts.failed) | **ERROR**: $($SummaryObject.counts.errors) | **SKIP**: $($SummaryObject.counts.skipped)")
    [void]$sb.AppendLine('')
    [void]$sb.AppendLine('| ID | Tier | Feature | Status | Duration (ms) | Message |')
    [void]$sb.AppendLine('|---|---|---|---|---|---|')
    foreach ($r in $SummaryObject.results) {
        $msg = ($r.message -replace '\|', ' ') -replace "[\r\n]+", ' '
        [void]$sb.AppendLine("| $($r.id) | $($r.tier) | $($r.feature) | $($r.status) | $($r.duration_ms) | $msg |")
    }
    Write-Utf8File -Path $path -Content $sb.ToString()
    return $path
}

function Write-BenchmarkOutputs {
    param(
        [Parameter(Mandatory = $true)][string]$OutputDir,
        [Parameter(Mandatory = $true)]$ReportObject
    )
    $jsonPath = Join-Path $OutputDir 'benchmark_report.json'
    $mdPath = Join-Path $OutputDir 'benchmark_comparison.md'
    Write-Utf8File -Path $jsonPath -Content ($ReportObject | ConvertTo-Json -Depth 10)

    $sb = [System.Text.StringBuilder]::new()
    [void]$sb.AppendLine('# Apples-to-Apples Benchmark Comparison: lightweight_launcher vs app.olauncher')
    [void]$sb.AppendLine('')
    [void]$sb.AppendLine("- **Timestamp (UTC)**: $($ReportObject.timestamp_utc)")
    [void]$sb.AppendLine("- **Device**: $($ReportObject.device_serial)")
    [void]$sb.AppendLine("- **Display Parity**: Refresh=$($ReportObject.parity.refresh_hz) Hz, NightMode=$($ReportObject.parity.night_mode)")
    [void]$sb.AppendLine('')
    [void]$sb.AppendLine('| Metric | app.olauncher | com.lightweight.launcher | Hard Gate |')
    [void]$sb.AppendLine('|---|---|---|---|')
    [void]$sb.AppendLine("| Local/Split APK Bytes | $($ReportObject.baseline.apk_bytes) | $($ReportObject.candidate.apk_bytes) | < 512,000 B |")
    [void]$sb.AppendLine("| Cold Start Median TotalTime (ms) | $($ReportObject.baseline.cold_start_median_ms) | $($ReportObject.candidate.cold_start_median_ms) | < 150 ms & < baseline |")
    [void]$sb.AppendLine("| Foreground Home Total PSS (KB) | $($ReportObject.baseline.meminfo.total_pss_kb) | $($ReportObject.candidate.meminfo.total_pss_kb) | < 40,960 KB |")
    [void]$sb.AppendLine("| SQL Memory / Open DBs | $($ReportObject.baseline.meminfo.sql_memory_kb) KB | $($ReportObject.candidate.meminfo.sql_memory_kb) KB | 0 DBs / 0 KB |")
    [void]$sb.AppendLine("| Scripted Janky Frames (%) | $($ReportObject.baseline.gfxinfo.jank_percent)% | $($ReportObject.candidate.gfxinfo.jank_percent)% | < 2.0% |")
    [void]$sb.AppendLine("| Frame 95th / 99th (ms) | $($ReportObject.baseline.gfxinfo.p95_ms) / $($ReportObject.baseline.gfxinfo.p99_ms) | $($ReportObject.candidate.gfxinfo.p95_ms) / $($ReportObject.candidate.gfxinfo.p99_ms) | <= 16 / < 32 ms |")
    Write-Utf8File -Path $mdPath -Content $sb.ToString()
    return [PSCustomObject]@{ JsonPath = $jsonPath; MarkdownPath = $mdPath }
}

function Write-VisualRubricBundle {
    param(
        [Parameter(Mandatory = $true)][string]$OutputDir,
        [Parameter(Mandatory = $true)]$BundleObject
    )
    $bundlePath = Join-Path $OutputDir 'visual_rubric_bundle.json'
    Write-Utf8File -Path $bundlePath -Content ($BundleObject | ConvertTo-Json -Depth 10)
    return $bundlePath
}

Export-ModuleMember -Function *
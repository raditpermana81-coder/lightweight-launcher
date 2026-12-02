Set-StrictMode -Version Latest

function Invoke-Adb {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)][string[]]$Arguments,
        [Parameter(Mandatory = $true)]$Tools,
        [int]$TimeoutMs = 30000
    )
    $allArgs = @('-s', $Serial) + $Arguments
    return (Invoke-NativeTool -FilePath $Tools.Adb -Arguments $allArgs -TimeoutMs $TimeoutMs)
}

function Invoke-AdbShell {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)][string]$Command,
        [Parameter(Mandatory = $true)]$Tools,
        [int]$TimeoutMs = 30000
    )
    return (Invoke-Adb -Serial $Serial -Arguments @('shell', $Command) -Tools $Tools -TimeoutMs $TimeoutMs)
}

function Get-DeviceConnectionState {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)]$Tools
    )
    $res = Invoke-Adb -Serial $Serial -Arguments @('get-state') -Tools $Tools -TimeoutMs 10000
    return [PSCustomObject]@{
        Connected = ($res.ExitCode -eq 0 -and $res.StdOut.Trim() -eq 'device')
        State     = $res.StdOut.Trim()
        StdErr    = $res.StdErr.Trim()
    }
}

function Save-DeviceState {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)][string]$PackageName,
        [Parameter(Mandatory = $true)]$Tools
    )
    $stayOn = (Invoke-AdbShell -Serial $Serial -Command 'settings get global stay_on_while_plugged_in' -Tools $Tools).StdOut.Trim()
    $roleHolders = (Invoke-AdbShell -Serial $Serial -Command 'cmd role get-role-holders android.app.role.HOME' -Tools $Tools).StdOut.Trim()
    $homeResolveRaw = (Invoke-AdbShell -Serial $Serial -Command 'cmd package resolve-activity --brief -a android.intent.action.MAIN -c android.intent.category.HOME' -Tools $Tools).StdOut.Trim()
    $homeComponent = ''
    foreach ($line in ($homeResolveRaw -split "\r?\n")) {
        $t = $line.Trim()
        if ($t -match '^[A-Za-z0-9_.]+/[A-Za-z0-9_.$]+$') {
            $homeComponent = $t
        }
    }
    $nightRaw = (Invoke-AdbShell -Serial $Serial -Command 'cmd uimode night' -Tools $Tools).StdOut.Trim()
    $nightVal = 'yes'
    if ($nightRaw -match 'Night mode:\s*(\w+)') {
        $nightVal = $Matches[1].ToLowerInvariant()
    }
    $fontScale = (Invoke-AdbShell -Serial $Serial -Command 'settings get system font_scale' -Tools $Tools).StdOut.Trim()
    $pmPath = (Invoke-AdbShell -Serial $Serial -Command "pm path $PackageName" -Tools $Tools).StdOut.Trim()
    $wasInstalled = (-not [string]::IsNullOrWhiteSpace($pmPath) -and $pmPath -match 'package:')

    return [PSCustomObject]@{
        DeviceSerial            = $Serial
        PackageName             = $PackageName
        InitialStayOn           = $stayOn
        InitialHomeRoleHolders  = $roleHolders
        InitialHomeComponent    = $homeComponent
        InitialNightMode        = $nightVal
        InitialFontScale        = $fontScale
        WasTargetInstalled      = $wasInstalled
    }
}

function Restore-DeviceState {
    param(
        [Parameter(Mandatory = $true)]$State,
        [Parameter(Mandatory = $true)]$Tools,
        [switch]$KeepAppInstalled
    )
    $serial = $State.DeviceSerial
    try {
        [void](Invoke-AdbShell -Serial $serial -Command 'wm user-rotation free' -Tools $Tools -TimeoutMs 10000)
    } catch {}
    try {
        if (-not [string]::IsNullOrWhiteSpace($State.InitialNightMode)) {
            [void](Invoke-AdbShell -Serial $serial -Command "cmd uimode night $($State.InitialNightMode)" -Tools $Tools -TimeoutMs 10000)
        }
    } catch {}
    try {
        if ([string]::IsNullOrWhiteSpace($State.InitialFontScale) -or $State.InitialFontScale -eq 'null') {
            [void](Invoke-AdbShell -Serial $serial -Command 'settings delete system font_scale' -Tools $Tools -TimeoutMs 10000)
        } else {
            [void](Invoke-AdbShell -Serial $serial -Command "settings put system font_scale $($State.InitialFontScale)" -Tools $Tools -TimeoutMs 10000)
        }
    } catch {}
    try {
        if (-not [string]::IsNullOrWhiteSpace($State.InitialHomeRoleHolders)) {
            $origPkg = ($State.InitialHomeRoleHolders -split '\s+')[0].Trim()
            if (-not [string]::IsNullOrWhiteSpace($origPkg)) {
                [void](Invoke-AdbShell -Serial $serial -Command "cmd role add-role-holder --user 0 android.app.role.HOME $origPkg" -Tools $Tools -TimeoutMs 10000)
            }
        }
        if (-not [string]::IsNullOrWhiteSpace($State.InitialHomeComponent)) {
            [void](Invoke-AdbShell -Serial $serial -Command "cmd package set-home-activity --user 0 $($State.InitialHomeComponent)" -Tools $Tools -TimeoutMs 10000)
        }
    } catch {}
    try {
        [void](Invoke-AdbShell -Serial $serial -Command 'svc power stayon false' -Tools $Tools -TimeoutMs 10000)
        if ([string]::IsNullOrWhiteSpace($State.InitialStayOn) -or $State.InitialStayOn -eq 'null') {
            [void](Invoke-AdbShell -Serial $serial -Command 'settings delete global stay_on_while_plugged_in' -Tools $Tools -TimeoutMs 10000)
        } else {
            [void](Invoke-AdbShell -Serial $serial -Command "settings put global stay_on_while_plugged_in $($State.InitialStayOn)" -Tools $Tools -TimeoutMs 10000)
        }
    } catch {}
    try {
        if (-not $KeepAppInstalled -and -not $State.WasTargetInstalled) {
            [void](Invoke-Adb -Serial $serial -Arguments @('uninstall', $State.PackageName) -Tools $Tools -TimeoutMs 20000)
        }
    } catch {}
    try {
        [void](Invoke-AdbShell -Serial $serial -Command 'rm -f /data/local/tmp/e2e_uidump.xml /sdcard/e2e_ui.xml /sdcard/ui.xml' -Tools $Tools -TimeoutMs 10000)
    } catch {}
    try {
        [void](Invoke-AdbShell -Serial $serial -Command 'input keyevent 3' -Tools $Tools -TimeoutMs 10000)
    } catch {}
}

function Ensure-DeviceAwakeAndUnlocked {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)]$Tools
    )
    [void](Invoke-AdbShell -Serial $Serial -Command 'svc power stayon usb' -Tools $Tools)
    $pwr = (Invoke-AdbShell -Serial $Serial -Command 'dumpsys power' -Tools $Tools).StdOut
    if ($pwr -notmatch 'mWakefulness=Awake') {
        [void](Invoke-AdbShell -Serial $Serial -Command 'input keyevent 224' -Tools $Tools)
        Start-Sleep -Milliseconds 500
    }
    $win = (Invoke-AdbShell -Serial $Serial -Command 'dumpsys window' -Tools $Tools).StdOut
    if ($win -match 'isKeyguardShowing=true') {
        [void](Invoke-AdbShell -Serial $Serial -Command 'wm dismiss-keyguard' -Tools $Tools)
        Start-Sleep -Milliseconds 600
        $win2 = (Invoke-AdbShell -Serial $Serial -Command 'dumpsys window' -Tools $Tools).StdOut
        if ($win2 -match 'isKeyguardShowing=true') {
            [void](Invoke-AdbShell -Serial $Serial -Command 'input swipe 540 2000 540 600 250' -Tools $Tools)
            Start-Sleep -Milliseconds 600
            $win3 = (Invoke-AdbShell -Serial $Serial -Command 'dumpsys window' -Tools $Tools).StdOut
            if ($win3 -match 'isKeyguardShowing=true') {
                throw 'Device keyguard could not be dismissed automatically (PIN/pattern lock may be active).'
            }
        }
    }
}

function Install-ApkOnDevice {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)][string]$ApkPath,
        [Parameter(Mandatory = $true)]$Tools,
        [switch]$GrantPermissions
    )
    if (-not (Test-Path $ApkPath)) {
        throw "APK not found for install: $ApkPath"
    }
    $args = @('install', '-r', '-t')
    if ($GrantPermissions) {
        $args += '-g'
    }
    $args += $ApkPath
    $res = Invoke-Adb -Serial $Serial -Arguments $args -Tools $Tools -TimeoutMs 60000
    $combined = ($res.StdOut + "`n" + $res.StdErr).Trim()
    return [PSCustomObject]@{
        Success  = ($res.ExitCode -eq 0 -and $combined -match 'Success')
        Output   = $combined
        ExitCode = $res.ExitCode
    }
}

function Uninstall-PackageOnDevice {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)][string]$PackageName,
        [Parameter(Mandatory = $true)]$Tools
    )
    $res = Invoke-Adb -Serial $Serial -Arguments @('uninstall', $PackageName) -Tools $Tools -TimeoutMs 30000
    return [PSCustomObject]@{
        Success  = ($res.ExitCode -eq 0 -and $res.StdOut -match 'Success')
        Output   = ($res.StdOut + "`n" + $res.StdErr).Trim()
        ExitCode = $res.ExitCode
    }
}

function Start-ActivityCold {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)][string]$Component,
        [Parameter(Mandatory = $true)]$Tools
    )
    $res = Invoke-AdbShell -Serial $Serial -Command "am start -W -S $Component" -Tools $Tools -TimeoutMs 30000
    $out = $res.StdOut + "`n" + $res.StdErr
    $status = ''
    $launchState = ''
    $activity = ''
    $thisTime = -1
    $totalTime = -1
    $waitTime = -1
    if ($out -match 'Status:\s*(\S+)') { $status = $Matches[1] }
    if ($out -match 'LaunchState:\s*(\S+)') { $launchState = $Matches[1] }
    if ($out -match 'Activity:\s*(\S+)') { $activity = $Matches[1] }
    if ($out -match 'ThisTime:\s*(\d+)') { $thisTime = [int]$Matches[1] }
    if ($out -match 'TotalTime:\s*(\d+)') { $totalTime = [int]$Matches[1] }
    if ($out -match 'WaitTime:\s*(\d+)') { $waitTime = [int]$Matches[1] }
    return [PSCustomObject]@{
        ExitCode    = $res.ExitCode
        Status      = $status
        LaunchState = $launchState
        Activity    = $activity
        ThisTimeMs  = $thisTime
        TotalTimeMs = $totalTime
        WaitTimeMs  = $waitTime
        RawOutput   = $out.Trim()
    }
}

function Start-ActivityWarm {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)][string]$Component,
        [Parameter(Mandatory = $true)]$Tools
    )
    return (Invoke-AdbShell -Serial $Serial -Command "am start -W $Component" -Tools $Tools -TimeoutMs 30000)
}

function ForceStop-Package {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)][string]$PackageName,
        [Parameter(Mandatory = $true)]$Tools
    )
    return (Invoke-AdbShell -Serial $Serial -Command "am force-stop $PackageName" -Tools $Tools)
}

function Clear-PackageData {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)][string]$PackageName,
        [Parameter(Mandatory = $true)]$Tools
    )
    return (Invoke-AdbShell -Serial $Serial -Command "pm clear $PackageName" -Tools $Tools)
}

function Get-CurrentFocusWindow {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)]$Tools
    )
    $currentFocus = ''
    $focusedApp = ''
    $text = ''
    for ($attempt = 1; $attempt -le 2; $attempt++) {
        $text = (Invoke-AdbShell -Serial $Serial -Command 'dumpsys window displays' -Tools $Tools).StdOut
        if ($text -match 'mCurrentFocus=Window\{[^\}]*\s([^\s\}]+)\}') {
            $cand = $Matches[1]
            if (-not [string]::IsNullOrWhiteSpace($cand) -and $cand -ne 'null') {
                $currentFocus = $cand
            }
        }
        if ([string]::IsNullOrWhiteSpace($focusedApp) -and $text -match 'mFocusedApp=ActivityRecord\{[^\}]*\s([^\s\}]+)\st\d+\}') {
            $focusedApp = $Matches[1]
        }
        if ([string]::IsNullOrWhiteSpace($currentFocus)) {
            $winText = (Invoke-AdbShell -Serial $Serial -Command 'dumpsys window windows' -Tools $Tools).StdOut
            if ($winText -match 'mCurrentFocus=Window\{[^\}]*\s([^\s\}]+)\}') {
                $cand = $Matches[1]
                if (-not [string]::IsNullOrWhiteSpace($cand) -and $cand -ne 'null') {
                    $currentFocus = $cand
                }
            }
            if ([string]::IsNullOrWhiteSpace($focusedApp) -and $winText -match 'mFocusedApp=ActivityRecord\{[^\}]*\s([^\s\}]+)\st\d+\}') {
                $focusedApp = $Matches[1]
            }
            if (-not [string]::IsNullOrWhiteSpace($winText)) {
                $text = $winText
            }
        }
        if (-not [string]::IsNullOrWhiteSpace($currentFocus)) {
            break
        }
        if ($attempt -lt 2) {
            Start-Sleep -Milliseconds 200
        }
    }
    $snippetLines = @($text -split "\r?\n" | Where-Object { $_ -match 'mCurrentFocus|mFocusedApp' })
    return [PSCustomObject]@{
        CurrentFocus = $currentFocus
        FocusedApp   = $focusedApp
        RawSnippet   = ($snippetLines -join "`n")
    }
}

function Get-ImeShownState {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)]$Tools
    )
    $out = (Invoke-AdbShell -Serial $Serial -Command 'dumpsys input_method' -Tools $Tools).StdOut
    if ($out -match 'mInputShown=(true|false)') {
        return ($Matches[1] -eq 'true')
    }
    return $false
}

function Get-NotificationShadeExpanded {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)]$Tools
    )
    $win = (Invoke-AdbShell -Serial $Serial -Command 'dumpsys window windows' -Tools $Tools).StdOut
    if ($win -match 'mCurrentFocus=Window\{[^\}]*NotificationShade') {
        return $true
    }
    $sb = (Invoke-AdbShell -Serial $Serial -Command 'dumpsys statusbar' -Tools $Tools).StdOut
    if ($sb -match 'mPanelExpanded=true') {
        return $true
    }
    return $false
}

function Get-StatusBarVisible {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)]$Tools
    )
    $win = (Invoke-AdbShell -Serial $Serial -Command 'dumpsys window windows' -Tools $Tools).StdOut
    if ($win -match 'Window\{[^\}]*\sStatusBar\}:[\s\S]{0,600}?mHasSurface=true[\s\S]{0,300}?isOnScreen=true') {
        return $true
    }
    if ($win -match 'StatusBar[\s\S]{0,400}?isVisible=true') {
        return $true
    }
    return $false
}

function Get-DisplayParityInfo {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)]$Tools
    )
    $disp = (Invoke-AdbShell -Serial $Serial -Command 'dumpsys display' -Tools $Tools).StdOut
    $modeId = ''
    $fps = ''
    if ($disp -match 'mActiveModeId=(\d+)') { $modeId = $Matches[1] }
    if ($disp -match 'mActiveRenderFrameRate=([0-9.]+)') { $fps = $Matches[1] }
    $night = (Invoke-AdbShell -Serial $Serial -Command 'cmd uimode night' -Tools $Tools).StdOut.Trim()
    $winScale = (Invoke-AdbShell -Serial $Serial -Command 'settings get global window_animation_scale' -Tools $Tools).StdOut.Trim()
    $transScale = (Invoke-AdbShell -Serial $Serial -Command 'settings get global transition_animation_scale' -Tools $Tools).StdOut.Trim()
    $animScale = (Invoke-AdbShell -Serial $Serial -Command 'settings get global animator_duration_scale' -Tools $Tools).StdOut.Trim()
    return [PSCustomObject]@{
        ActiveModeId             = $modeId
        RefreshHz                = $fps
        NightMode                = $night
        WindowAnimationScale     = $winScale
        TransitionAnimationScale = $transScale
        AnimatorDurationScale    = $animScale
    }
}

function Get-BatteryLevel {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)]$Tools
    )
    $out = (Invoke-AdbShell -Serial $Serial -Command 'dumpsys battery' -Tools $Tools).StdOut
    if ($out -match 'level:\s*(\d+)') {
        return [int]$Matches[1]
    }
    return -1
}

function Get-LaunchableActivities {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)]$Tools
    )
    $out = (Invoke-AdbShell -Serial $Serial -Command 'cmd package query-activities --brief -a android.intent.action.MAIN -c android.intent.category.LAUNCHER' -Tools $Tools).StdOut
    $list = New-Object System.Collections.Generic.List[string]
    foreach ($line in ($out -split "\r?\n")) {
        $t = $line.Trim()
        if ($t -match '^[A-Za-z0-9_.]+/[A-Za-z0-9_.$]+$') {
            $list.Add($t)
        }
    }
    return ,$list.ToArray()
}

function Get-UserPackages {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)]$Tools
    )
    $out = (Invoke-AdbShell -Serial $Serial -Command 'pm list packages -3' -Tools $Tools).StdOut
    $pkgs = New-Object System.Collections.Generic.List[string]
    foreach ($line in ($out -split "\r?\n")) {
        if ($line -match '^package:(\S+)') {
            $pkgs.Add($Matches[1].Trim())
        }
    }
    return ,$pkgs.ToArray()
}

function Get-SystemPackages {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)]$Tools
    )
    $out = (Invoke-AdbShell -Serial $Serial -Command 'pm list packages -s' -Tools $Tools).StdOut
    $pkgs = New-Object System.Collections.Generic.List[string]
    foreach ($line in ($out -split "\r?\n")) {
        if ($line -match '^package:(\S+)') {
            $pkgs.Add($Matches[1].Trim())
        }
    }
    return ,$pkgs.ToArray()
}

function Get-DeviceApkSizeAndDiskStats {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)][string]$PackageName,
        [Parameter(Mandatory = $true)]$Tools
    )
    $pmOut = (Invoke-AdbShell -Serial $Serial -Command "pm path $PackageName" -Tools $Tools).StdOut
    $totalApkBytes = [int64]0
    foreach ($line in ($pmOut -split "\r?\n")) {
        if ($line -match '^package:(\S+)') {
            $p = $Matches[1].Trim()
            $szOut = (Invoke-AdbShell -Serial $Serial -Command "stat -c %s $p" -Tools $Tools).StdOut.Trim()
            $parsed = [int64]0
            if ([int64]::TryParse($szOut, [ref]$parsed)) {
                $totalApkBytes += $parsed
            }
        }
    }
    $diskOut = (Invoke-AdbShell -Serial $Serial -Command 'dumpsys diskstats' -Tools $Tools).StdOut
    $appSize = [int64]0
    $dataSize = [int64]0
    $cacheSize = [int64]0
    $idx = $diskOut.IndexOf('"' + $PackageName + '"')
    if ($idx -ge 0) {
        $start = [Math]::Max(0, $idx - 100)
        $len = [Math]::Min(450, $diskOut.Length - $start)
        $slice = $diskOut.Substring($start, $len)
        if ($slice -match '"appSize":\s*(\d+)') { $appSize = [int64]$Matches[1] }
        if ($slice -match '"dataSize":\s*(\d+)') { $dataSize = [int64]$Matches[1] }
        if ($slice -match '"cacheSize":\s*(\d+)') { $cacheSize = [int64]$Matches[1] }
    }
    return [PSCustomObject]@{
        DeviceApkBytes = $totalApkBytes
        AppSizeBytes   = $appSize
        DataSizeBytes  = $dataSize
        CacheSizeBytes = $cacheSize
    }
}

function Get-PackageMemInfo {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)][string]$PackageName,
        [Parameter(Mandatory = $true)]$Tools
    )
    $out = (Invoke-AdbShell -Serial $Serial -Command "dumpsys meminfo $PackageName" -Tools $Tools).StdOut
    $totalPss = 0
    $totalRss = 0
    $swapPss = 0
    $javaHeap = 0
    $nativeHeap = 0
    $graphics = 0
    $views = 0
    $viewRootImpl = 0
    $activities = 0
    $sqlMem = 0

    if ($out -match 'TOTAL\s+PSS:\s*(\d+)') { $totalPss = [int]$Matches[1] }
    elseif ($out -match 'TOTAL\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)') {
        $totalPss = [int]$Matches[1]
        $swapPss = [int]$Matches[4]
    }
    if ($out -match 'TOTAL\s+RSS:\s*(\d+)') { $totalRss = [int]$Matches[1] }
    if ($out -match 'TOTAL\s+SWAP\s+PSS:\s*(\d+)') { $swapPss = [int]$Matches[1] }
    if ($out -match 'Java Heap:\s*(\d+)') { $javaHeap = [int]$Matches[1] }
    if ($out -match 'Native Heap:\s*(\d+)') { $nativeHeap = [int]$Matches[1] }
    if ($out -match 'Graphics:\s*(\d+)') { $graphics = [int]$Matches[1] }
    if ($out -match 'Views:\s*(\d+)') { $views = [int]$Matches[1] }
    if ($out -match 'ViewRootImpl:\s*(\d+)') { $viewRootImpl = [int]$Matches[1] }
    if ($out -match 'Activities:\s*(\d+)') { $activities = [int]$Matches[1] }
    if ($out -match 'MEMORY_USED:\s*(\d+)') { $sqlMem = [int]$Matches[1] }

    $openDbs = New-Object System.Collections.Generic.List[string]
    foreach ($m in ([regex]::Matches($out, '([^\s]+\.db)\b'))) {
        $dbName = $m.Groups[1].Value
        if (-not $openDbs.Contains($dbName)) {
            $openDbs.Add($dbName)
        }
    }

    return [PSCustomObject]@{
        total_pss_kb   = $totalPss
        total_rss_kb   = $totalRss
        swap_pss_kb    = $swapPss
        java_heap_kb   = $javaHeap
        native_heap_kb = $nativeHeap
        graphics_kb    = $graphics
        views          = $views
        view_root_impl = $viewRootImpl
        activities     = $activities
        sql_memory_kb  = $sqlMem
        open_databases = $openDbs.ToArray()
        raw            = $out
    }
}

function Reset-PackageGfxInfo {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)][string]$PackageName,
        [Parameter(Mandatory = $true)]$Tools
    )
    [void](Invoke-AdbShell -Serial $Serial -Command "dumpsys gfxinfo $PackageName reset" -Tools $Tools)
}

function Get-PackageGfxInfo {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)][string]$PackageName,
        [Parameter(Mandatory = $true)]$Tools
    )
    $out = (Invoke-AdbShell -Serial $Serial -Command "dumpsys gfxinfo $PackageName" -Tools $Tools).StdOut
    $totalFrames = 0
    $jankyFrames = 0
    $jankPct = 0.0
    $p50 = 0
    $p90 = 0
    $p95 = 0
    $p99 = 0

    if ($out -match 'Total frames rendered:\s*(\d+)') { $totalFrames = [int]$Matches[1] }
    if ($out -match 'Janky frames:\s*(\d+)\s*\(([0-9.]+)%\)') {
        $jankyFrames = [int]$Matches[1]
        $jankPct = [double]$Matches[2]
    }
    if ($out -match '50th percentile:\s*(\d+)ms') { $p50 = [int]$Matches[1] }
    if ($out -match '90th percentile:\s*(\d+)ms') { $p90 = [int]$Matches[1] }
    if ($out -match '95th percentile:\s*(\d+)ms') { $p95 = [int]$Matches[1] }
    if ($out -match '99th percentile:\s*(\d+)ms') { $p99 = [int]$Matches[1] }

    return [PSCustomObject]@{
        total_frames = $totalFrames
        janky_frames = $jankyFrames
        jank_percent = $jankPct
        p50_ms       = $p50
        p90_ms       = $p90
        p95_ms       = $p95
        p99_ms       = $p99
        raw          = $out
    }
}

function Get-ActivityServicesAndJobs {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)][string]$PackageName,
        [Parameter(Mandatory = $true)]$Tools
    )
    $svcOut = (Invoke-AdbShell -Serial $Serial -Command "dumpsys activity services $PackageName" -Tools $Tools).StdOut
    $jobOut = (Invoke-AdbShell -Serial $Serial -Command 'dumpsys jobscheduler' -Tools $Tools).StdOut
    $hasActiveService = ($svcOut -match 'ServiceRecord\{[^\}]*' + [regex]::Escape($PackageName))
    $hasScheduledJob = ($jobOut -match [regex]::Escape($PackageName))
    return [PSCustomObject]@{
        HasActiveService = $hasActiveService
        HasScheduledJob  = $hasScheduledJob
        ServicesRaw      = $svcOut
    }
}

function Clear-Logcat {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)]$Tools
    )
    [void](Invoke-Adb -Serial $Serial -Arguments @('logcat', '-c') -Tools $Tools)
}

function Get-DeviceTimestamp {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)]$Tools
    )
    return (Invoke-AdbShell -Serial $Serial -Command "date +'%m-%d %H:%M:%S.000'" -Tools $Tools).StdOut.Trim()
}

function Get-LogcatFatalErrors {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)][string]$PackageName,
        [string]$SinceTs = '',
        [Parameter(Mandatory = $true)]$Tools
    )
    $args = @('logcat', '-d')
    if (-not [string]::IsNullOrWhiteSpace($SinceTs)) {
        $args += @('-T', $SinceTs)
    }
    $args += @('AndroidRuntime:E', 'ActivityManager:E', '*:S')
    $out = (Invoke-Adb -Serial $Serial -Arguments $args -Tools $Tools).StdOut
    $hits = New-Object System.Collections.Generic.List[string]
    $lines = $out -split "\r?\n"
    for ($i = 0; $i -lt $lines.Count; $i++) {
        $line = $lines[$i]
        if ($line -match 'FATAL EXCEPTION' -or $line -match ('ANR in ' + [regex]::Escape($PackageName))) {
            $windowEnd = [Math]::Min($lines.Count - 1, $i + 5)
            $block = ($lines[$i..$windowEnd]) -join ' | '
            if ($block -match [regex]::Escape($PackageName) -or $line -match 'FATAL EXCEPTION') {
                $hits.Add($block)
            }
        }
    }
    return [PSCustomObject]@{
        Count = $hits.Count
        Hits  = $hits.ToArray()
        Raw   = $out
    }
}

function Capture-DeviceScreenshot {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)][string]$OutputPngPath,
        [Parameter(Mandatory = $true)]$Tools
    )
    $cap = Invoke-NativeBinaryCapture -FilePath $Tools.Adb -Arguments @('-s', $Serial, 'exec-out', 'screencap', '-p') -OutputFilePath $OutputPngPath -TimeoutMs 20000
    if ($cap.ExitCode -ne 0 -or -not (Test-Path $OutputPngPath)) {
        throw "screencap failed for $OutputPngPath (exit $($cap.ExitCode)): $($cap.StdErr)"
    }
    return $OutputPngPath
}

function Invoke-Tap {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)][int]$X,
        [Parameter(Mandatory = $true)][int]$Y,
        [Parameter(Mandatory = $true)]$Tools
    )
    [void](Invoke-AdbShell -Serial $Serial -Command "input tap $X $Y" -Tools $Tools)
}

function Invoke-Swipe {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)][int]$X1,
        [Parameter(Mandatory = $true)][int]$Y1,
        [Parameter(Mandatory = $true)][int]$X2,
        [Parameter(Mandatory = $true)][int]$Y2,
        [int]$DurationMs = 250,
        [Parameter(Mandatory = $true)]$Tools
    )
    [void](Invoke-AdbShell -Serial $Serial -Command "input swipe $X1 $Y1 $X2 $Y2 $DurationMs" -Tools $Tools)
}

function Invoke-LongPress {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)][int]$X,
        [Parameter(Mandatory = $true)][int]$Y,
        [int]$DurationMs = 850,
        [Parameter(Mandatory = $true)]$Tools
    )
    [void](Invoke-AdbShell -Serial $Serial -Command "input swipe $X $Y $X $Y $DurationMs" -Tools $Tools)
}

function Invoke-KeyEvent {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)][int]$KeyCode,
        [Parameter(Mandatory = $true)]$Tools
    )
    [void](Invoke-AdbShell -Serial $Serial -Command "input keyevent $KeyCode" -Tools $Tools)
}

function Invoke-InputText {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)][string]$Text,
        [Parameter(Mandatory = $true)]$Tools
    )
    if ([string]::IsNullOrEmpty($Text)) { return }
    $escaped = $Text.Replace('\', '\\').Replace('"', '\"').Replace("'", "\'").Replace(' ', '%s').Replace('&', '\&').Replace('<', '\<').Replace('>', '\>').Replace('(', '\(').Replace(')', '\)').Replace('|', '\|').Replace(';', '\;').Replace('$', '\$').Replace('@', '\@').Replace('#', '\#')
    [void](Invoke-AdbShell -Serial $Serial -Command "input text `"$escaped`"" -Tools $Tools)
}

function Invoke-LauncherGesture {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)][ValidateSet('OpenDrawer','OpenShade','SwipeLeft','SwipeRight','ScrollDrawerDown','ScrollDrawerUp','LongPressHomeEmpty')][string]$Gesture,
        [Parameter(Mandatory = $true)]$Tools
    )
    switch ($Gesture) {
        'OpenDrawer'        { Invoke-Swipe -Serial $Serial -X1 540 -Y1 1900 -X2 540 -Y2 600 -DurationMs 260 -Tools $Tools }
        'OpenShade'         { Invoke-Swipe -Serial $Serial -X1 540 -Y1 400 -X2 540 -Y2 1600 -DurationMs 260 -Tools $Tools }
        'SwipeLeft'         { Invoke-Swipe -Serial $Serial -X1 880 -Y1 1230 -X2 200 -Y2 1230 -DurationMs 220 -Tools $Tools }
        'SwipeRight'        { Invoke-Swipe -Serial $Serial -X1 200 -Y1 1230 -X2 880 -Y2 1230 -DurationMs 220 -Tools $Tools }
        'ScrollDrawerDown'  { Invoke-Swipe -Serial $Serial -X1 540 -Y1 1800 -X2 540 -Y2 700 -DurationMs 280 -Tools $Tools }
        'ScrollDrawerUp'    { Invoke-Swipe -Serial $Serial -X1 540 -Y1 700 -X2 540 -Y2 1800 -DurationMs 280 -Tools $Tools }
        'LongPressHomeEmpty'{ Invoke-LongPress -Serial $Serial -X 900 -Y 1200 -DurationMs 900 -Tools $Tools }
    }
}

function Ensure-E2EDummyApk {
    param(
        [Parameter(Mandatory = $true)][string]$E2ERoot,
        [string]$OutputApkPath = (Join-Path $env:TEMP 'e2edummy\e2edummy.apk')
    )
    if (-not (Test-Path $OutputApkPath) -or (Get-Item -Path $OutputApkPath).Length -le 0) {
        $builder = Join-Path $E2ERoot 'fixtures\build_dummy_apk.ps1'
        if (-not (Test-Path $builder)) {
            throw "Dummy APK builder not found: $builder"
        }
        & $builder -OutputApkPath $OutputApkPath | Out-Null
    }
    if (-not (Test-Path $OutputApkPath)) {
        throw "Failed to build disposable e2edummy.apk at $OutputApkPath"
    }
    return $OutputApkPath
}

function Install-E2EDummyApp {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)][string]$E2ERoot,
        [Parameter(Mandatory = $true)]$Tools,
        [string]$ApkPath = (Join-Path $env:TEMP 'e2edummy\e2edummy.apk')
    )
    $builtPath = Ensure-E2EDummyApk -E2ERoot $E2ERoot -OutputApkPath $ApkPath
    $res = Install-ApkOnDevice -Serial $Serial -ApkPath $builtPath -Tools $Tools
    return [PSCustomObject]@{
        Success     = $res.Success
        Output      = $res.Output
        ExitCode    = $res.ExitCode
        ApkPath     = $builtPath
        PackageName = 'com.lightweight.launcher.e2edummy'
        Label       = 'E2EDummy'
    }
}

function Uninstall-E2EDummyApp {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)]$Tools,
        [string]$PackageName = 'com.lightweight.launcher.e2edummy'
    )
    try {
        return (Uninstall-PackageOnDevice -Serial $Serial -PackageName $PackageName -Tools $Tools)
    } catch {
        return [PSCustomObject]@{
            Success  = $false
            Output   = $_.Exception.Message
            ExitCode = -1
        }
    }
}

Export-ModuleMember -Function *

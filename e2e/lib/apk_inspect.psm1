Set-StrictMode -Version Latest

function Get-ApkFileSizeBytes {
    param([Parameter(Mandatory = $true)][string]$ApkPath)
    if (-not (Test-Path $ApkPath)) {
        throw "APK file not found: $ApkPath"
    }
    return [int64](Get-Item -Path $ApkPath).Length
}

function Get-ApkManifestXmlTree {
    param(
        [Parameter(Mandatory = $true)][string]$ApkPath,
        [Parameter(Mandatory = $true)]$Tools
    )
    $res = Invoke-NativeTool -FilePath $Tools.Aapt2 -Arguments @('dump', 'xmltree', $ApkPath, '--file', 'AndroidManifest.xml')
    if ($res.ExitCode -ne 0) {
        throw "aapt2 dump xmltree failed (exit $($res.ExitCode)): $($res.StdErr)"
    }
    return $res.StdOut
}

function Get-ApkPermissions {
    param(
        [Parameter(Mandatory = $true)][string]$ApkPath,
        [Parameter(Mandatory = $true)]$Tools
    )
    $res = Invoke-NativeTool -FilePath $Tools.Aapt2 -Arguments @('dump', 'permissions', $ApkPath)
    if ($res.ExitCode -ne 0) {
        throw "aapt2 dump permissions failed (exit $($res.ExitCode)): $($res.StdErr)"
    }
    return $res.StdOut
}

function Get-ApkBadging {
    param(
        [Parameter(Mandatory = $true)][string]$ApkPath,
        [Parameter(Mandatory = $true)]$Tools
    )
    $res = Invoke-NativeTool -FilePath $Tools.Aapt2 -Arguments @('dump', 'badging', $ApkPath)
    if ($res.ExitCode -ne 0) {
        throw "aapt2 dump badging failed (exit $($res.ExitCode)): $($res.StdErr)"
    }
    return $res.StdOut
}

function Test-ApkSignature {
    param(
        [Parameter(Mandatory = $true)][string]$ApkPath,
        [Parameter(Mandatory = $true)]$Tools
    )
    $res = Invoke-NativeTool -FilePath $Tools.ApkSigner -Arguments @('verify', '--verbose', $ApkPath)
    return [PSCustomObject]@{
        Valid    = ($res.ExitCode -eq 0)
        ExitCode = $res.ExitCode
        StdOut   = $res.StdOut
        StdErr   = $res.StdErr
    }
}

function Get-ApkDexPackages {
    param(
        [Parameter(Mandatory = $true)][string]$ApkPath,
        [Parameter(Mandatory = $true)]$Tools
    )
    $res = Invoke-NativeTool -FilePath $Tools.ApkAnalyzer -Arguments @('dex', 'packages', $ApkPath) -TimeoutMs 60000
    if ($res.ExitCode -ne 0) {
        throw "apkanalyzer dex packages failed (exit $($res.ExitCode)): $($res.StdErr)"
    }
    return $res.StdOut
}

function Get-ApkDexDump {
    param(
        [Parameter(Mandatory = $true)][string]$ApkPath,
        [Parameter(Mandatory = $true)]$Tools
    )
    if (Test-Path $Tools.DexDump) {
        $res = Invoke-NativeTool -FilePath $Tools.DexDump -Arguments @('-f', $ApkPath) -TimeoutMs 60000
        if ($res.ExitCode -eq 0) {
            return $res.StdOut
        }
    }
    $fallback = Invoke-NativeTool -FilePath $Tools.ApkAnalyzer -Arguments @('dex', 'list', $ApkPath) -TimeoutMs 60000
    if ($fallback.ExitCode -ne 0) {
        throw "dexdump/apkanalyzer dex list failed: $($fallback.StdErr)"
    }
    return $fallback.StdOut
}

function Parse-ApkManifestSections {
    param(
        [Parameter(Mandatory = $true)][string]$XmlTree,
        [string]$PackageName = 'com.lightweight.launcher',
        [string]$ActivityName = 'com.lightweight.launcher.ui.MainActivity'
    )

    $lines = $XmlTree -split "\r?\n"
    $inTargetActivity = $false
    $targetIndent = -1
    $activityLines = New-Object System.Collections.Generic.List[string]
    $inQueries = $false
    $queriesIndent = -1
    $queriesLines = New-Object System.Collections.Generic.List[string]

    for ($i = 0; $i -lt $lines.Count; $i++) {
        $line = $lines[$i]
        if ($line -match '^(\s*)E:\s+activity\s+') {
            $indent = $Matches[1].Length
            $block = New-Object System.Collections.Generic.List[string]
            $block.Add($line)
            $j = $i + 1
            while ($j -lt $lines.Count) {
                $next = $lines[$j]
                if ($next -match '^(\s*)E:\s+' -and $Matches[1].Length -le $indent) {
                    break
                }
                $block.Add($next)
                $j++
            }
            $joined = $block -join "`n"
            if ($joined -match [regex]::Escape($ActivityName) -or $joined -match '\.ui\.MainActivity') {
                $inTargetActivity = $true
                $targetIndent = $indent
                $activityLines = $block
            }
        }
        if ($line -match '^(\s*)E:\s+queries\b') {
            $qIndent = $Matches[1].Length
            $qBlock = New-Object System.Collections.Generic.List[string]
            $qBlock.Add($line)
            $k = $i + 1
            while ($k -lt $lines.Count) {
                $nextQ = $lines[$k]
                if ($nextQ -match '^(\s*)E:\s+' -and $Matches[1].Length -le $qIndent) {
                    break
                }
                $qBlock.Add($nextQ)
                $k++
            }
            $inQueries = $true
            $queriesIndent = $qIndent
            $queriesLines = $qBlock
        }
    }

    $actText = $activityLines -join "`n"
    $qText = $queriesLines -join "`n"

    $hasExportedTrue = ($actText -match 'A:\s+.*exported\(0x[0-9a-fA-F]+\)=(?:true|\(type 0x12\)0xffffffff)')
    $hasActionMain = ($actText -match 'android\.intent\.action\.MAIN')
    $hasCatHome = ($actText -match 'android\.intent\.category\.HOME')
    $hasCatDefault = ($actText -match 'android\.intent\.category\.DEFAULT')
    $hasSingleTask = ($actText -match 'launchMode\(0x[0-9a-fA-F]+\)=(?:\(type 0x10\)0x2|0x2|singleTask)')
    $hasClearTask = ($actText -match 'clearTaskOnLaunch\(0x[0-9a-fA-F]+\)=(?:true|\(type 0x12\)0xffffffff)')
    $hasStateNotNeeded = ($actText -match 'stateNotNeeded\(0x[0-9a-fA-F]+\)=(?:true|\(type 0x12\)0xffffffff)')
    $hasExcludeRecents = ($actText -match 'excludeFromRecents\(0x[0-9a-fA-F]+\)=(?:true|\(type 0x12\)0xffffffff)')

    $queriesHasMain = ($qText -match 'android\.intent\.action\.MAIN')
    $queriesHasLauncher = ($qText -match 'android\.intent\.category\.LAUNCHER')

    return [PSCustomObject]@{
        FoundTargetActivity = $inTargetActivity
        ActivityBlock       = $actText
        QueriesBlock        = $qText
        HasExportedTrue     = $hasExportedTrue
        HasActionMain       = $hasActionMain
        HasCategoryHome     = $hasCatHome
        HasCategoryDefault  = $hasCatDefault
        HasSingleTask       = $hasSingleTask
        HasClearTaskOnLaunch = $hasClearTask
        HasStateNotNeeded   = $hasStateNotNeeded
        HasExcludeRecents   = $hasExcludeRecents
        HasQueriesLauncher  = ($inQueries -and $queriesHasMain -and $queriesHasLauncher)
    }
}

function Invoke-GradleReleaseBuild {
    param(
        [Parameter(Mandatory = $true)][string]$ProjectRoot,
        [Parameter(Mandatory = $true)]$Tools,
        [switch]$UnsetAndroidHome
    )
    if (-not (Test-Path $Tools.Gradle)) {
        throw "gradle.bat not found at $($Tools.Gradle)"
    }
    $localProps = Join-Path $ProjectRoot 'local.properties'
    if (-not (Test-Path $localProps)) {
        throw "local.properties not found at $localProps"
    }

    $origHome = $env:ANDROID_HOME
    $origSdkRoot = $env:ANDROID_SDK_ROOT
    try {
        if ($UnsetAndroidHome) {
            Remove-Item Env:ANDROID_HOME -ErrorAction SilentlyContinue
            Remove-Item Env:ANDROID_SDK_ROOT -ErrorAction SilentlyContinue
        }
        $res = Invoke-NativeTool -FilePath $Tools.Gradle -Arguments @('assembleRelease', '--offline', '--no-daemon', '--console=plain') -WorkingDirectory $ProjectRoot -TimeoutMs 300000
        return $res
    } finally {
        if ($null -ne $origHome) {
            $env:ANDROID_HOME = $origHome
        } else {
            Remove-Item Env:ANDROID_HOME -ErrorAction SilentlyContinue
        }
        if ($null -ne $origSdkRoot) {
            $env:ANDROID_SDK_ROOT = $origSdkRoot
        } else {
            Remove-Item Env:ANDROID_SDK_ROOT -ErrorAction SilentlyContinue
        }
    }
}

Export-ModuleMember -Function *
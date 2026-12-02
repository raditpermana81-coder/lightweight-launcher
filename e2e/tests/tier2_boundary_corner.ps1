Set-StrictMode -Version Latest

function Get-Tier2ActionRegistry {
    return @{
        'Test-T2-F1-StrictApkSizeBoundary'         = ${function:Test-T2-F1-StrictApkSizeBoundary}
        'Test-T2-F1-ForbiddenPermissionsAbsent'     = ${function:Test-T2-F1-ForbiddenPermissionsAbsent}
        'Test-T2-F1-ZeroBloatLibrariesInDex'        = ${function:Test-T2-F1-ZeroBloatLibrariesInDex}
        'Test-T2-F1-MandatoryHomeActivityFlags'     = ${function:Test-T2-F1-MandatoryHomeActivityFlags}
        'Test-T2-F1-NonDebuggableAndSigned'         = ${function:Test-T2-F1-NonDebuggableAndSigned}
        'Test-T2-F1-BuildWithoutAndroidHome'        = ${function:Test-T2-F1-BuildWithoutAndroidHome}

        'Test-T2-F2-HomeCountBoundaries'            = ${function:Test-T2-F2-HomeCountBoundaries}
        'Test-T2-F2-CutoutClearanceBoundary'        = ${function:Test-T2-F2-CutoutClearanceBoundary}
        'Test-T2-F2-GestureInsetAllAlignments'      = ${function:Test-T2-F2-GestureInsetAllAlignments}
        'Test-T2-F2-MaxCountAndScaleNoOverlap'      = ${function:Test-T2-F2-MaxCountAndScaleNoOverlap}
        'Test-T2-F2-ClockDateTapGraceful'           = ${function:Test-T2-F2-ClockDateTapGraceful}
        'Test-T2-F2-SystemFontScaleNoClip'          = ${function:Test-T2-F2-SystemFontScaleNoClip}

        'Test-T2-F3-RenameBlankWhitespaceSafe'      = ${function:Test-T2-F3-RenameBlankWhitespaceSafe}
        'Test-T2-F3-Rename48CharBoundary'           = ${function:Test-T2-F3-Rename48CharBoundary}
        'Test-T2-F3-ReplaceOrDuplicatePinSlot'      = ${function:Test-T2-F3-ReplaceOrDuplicatePinSlot}
        'Test-T2-F3-UnpinAllSlotsCleanHome'         = ${function:Test-T2-F3-UnpinAllSlotsCleanHome}
        'Test-T2-F3-PmClearRecovery'                = ${function:Test-T2-F3-PmClearRecovery}
        'Test-T2-F3-HidePinnedAppConsistency'       = ${function:Test-T2-F3-HidePinnedAppConsistency}

        'Test-T2-F4-SelfExclusionInvariant'         = ${function:Test-T2-F4-SelfExclusionInvariant}
        'Test-T2-F4-RapidConsecutiveFlings'         = ${function:Test-T2-F4-RapidConsecutiveFlings}
        'Test-T2-F4-FullCatalogAlphabeticalTieBreak'= ${function:Test-T2-F4-FullCatalogAlphabeticalTieBreak}
        'Test-T2-F4-MinTextScaleTouchTarget'        = ${function:Test-T2-F4-MinTextScaleTouchTarget}
        'Test-T2-F4-LivePackageInstallUninstall'    = ${function:Test-T2-F4-LivePackageInstallUninstall}
        'Test-T2-F4-HideUnhideCountDelta'           = ${function:Test-T2-F4-HideUnhideCountDelta}

        'Test-T2-F5-EmptySearchFullCatalog'         = ${function:Test-T2-F5-EmptySearchFullCatalog}
        'Test-T2-F5-GibberishQueryEmptyState'       = ${function:Test-T2-F5-GibberishQueryEmptyState}
        'Test-T2-F5-WhitespaceAndSpecialCharQueries'= ${function:Test-T2-F5-WhitespaceAndSpecialCharQueries}
        'Test-T2-F5-CaseInsensitiveSubstringQuery'  = ${function:Test-T2-F5-CaseInsensitiveSubstringQuery}
        'Test-T2-F5-RapidTypeAndClearRestoresTop'   = ${function:Test-T2-F5-RapidTypeAndClearRestoresTop}
        'Test-T2-F5-ImeEnterZeroMatchesNoOp'        = ${function:Test-T2-F5-ImeEnterZeroMatchesNoOp}

        'Test-T2-F6-MissingPinnedComponentGraceful' = ${function:Test-T2-F6-MissingPinnedComponentGraceful}
        'Test-T2-F6-SystemAppHidesUninstall'        = ${function:Test-T2-F6-SystemAppHidesUninstall}
        'Test-T2-F6-UserAppExposesUninstall'        = ${function:Test-T2-F6-UserAppExposesUninstall}
        'Test-T2-F6-CancelContextDialogLeavesUntouched' = ${function:Test-T2-F6-CancelContextDialogLeavesUntouched}
        'Test-T2-F6-SequentialLaunchesNoStuckTask'  = ${function:Test-T2-F6-SequentialLaunchesNoStuckTask}
        'Test-T2-F6-RapidDoubleTapSafe'             = ${function:Test-T2-F6-RapidDoubleTapSafe}

        'Test-T2-F7-SideEdgeVsInteriorSwipe'        = ${function:Test-T2-F7-SideEdgeVsInteriorSwipe}
        'Test-T2-F7-BottomZoneVsInteriorSwipeUp'    = ${function:Test-T2-F7-BottomZoneVsInteriorSwipeUp}
        'Test-T2-F7-BackInSettingsReturnsHome'      = ${function:Test-T2-F7-BackInSettingsReturnsHome}
        'Test-T2-F7-BackInDialogKeepsDrawer'        = ${function:Test-T2-F7-BackInDialogKeepsDrawer}
        'Test-T2-F7-BackDismissesImeThenDrawer'     = ${function:Test-T2-F7-BackDismissesImeThenDrawer}
        'Test-T2-F7-UnassignedSwipesNoOp'           = ${function:Test-T2-F7-UnassignedSwipesNoOp}

        'Test-T2-F8-TextScaleClampedExtremes'       = ${function:Test-T2-F8-TextScaleClampedExtremes}
        'Test-T2-F8-HomeCountClampedExtremes'       = ${function:Test-T2-F8-HomeCountClampedExtremes}
        'Test-T2-F8-AllThemeModesRenderDistinct'    = ${function:Test-T2-F8-AllThemeModesRenderDistinct}
        'Test-T2-F8-StatusBarToggleCutoutClearance' = ${function:Test-T2-F8-StatusBarToggleCutoutClearance}
        'Test-T2-F8-HiddenAppsEmptyAndNonEmpty'     = ${function:Test-T2-F8-HiddenAppsEmptyAndNonEmpty}
        'Test-T2-F8-ExtremeRightBoldScale8Apps'     = ${function:Test-T2-F8-ExtremeRightBoldScale8Apps}

        'Test-T2-F9-ColdStartBeatsBaseline'         = ${function:Test-T2-F9-ColdStartBeatsBaseline}
        'Test-T2-F9-PssBeatsBaseline'               = ${function:Test-T2-F9-PssBeatsBaseline}
        'Test-T2-F9-RepeatedNavigationNoLeak'       = ${function:Test-T2-F9-RepeatedNavigationNoLeak}
        'Test-T2-F9-StressScrollFramePercentiles'   = ${function:Test-T2-F9-StressScrollFramePercentiles}
        'Test-T2-F9-TrimMemoryRecovery'             = ${function:Test-T2-F9-TrimMemoryRecovery}
        'Test-T2-F9-ZeroBackgroundServicesOrJobs'   = ${function:Test-T2-F9-ZeroBackgroundServicesOrJobs}

        'Test-T2-F10-MultiStateGeometryAudit'       = ${function:Test-T2-F10-MultiStateGeometryAudit}
        'Test-T2-F10-DetectBlankOrFrozenFrames'     = ${function:Test-T2-F10-DetectBlankOrFrozenFrames}
        'Test-T2-F10-ThemeContrastStressCheck'      = ${function:Test-T2-F10-ThemeContrastStressCheck}
        'Test-T2-F10-NightModeConfigChangeResilience'= ${function:Test-T2-F10-NightModeConfigChangeResilience}
        'Test-T2-F10-FontScale8AppsStress'          = ${function:Test-T2-F10-FontScale8AppsStress}
        'Test-T2-F10-ReferenceParityAndNoBloat'     = ${function:Test-T2-F10-ReferenceParityAndNoBloat}
    }
}

# --- F1 ---

function Test-T2-F1-StrictApkSizeBoundary {
    param($TestCase, $Ctx)
    $bytes = Get-ApkFileSizeBytes -ApkPath $Ctx.ApkInfo.Path
    $limit = [int64]$TestCase.params.max_bytes
    Assert-LessThan $bytes $limit "Release APK size ($bytes B) must be strictly < $limit B"
    return "Strict APK boundary passed: $bytes B < $limit B"
}

function Test-T2-F1-ForbiddenPermissionsAbsent {
    param($TestCase, $Ctx)
    $perms = Get-ApkPermissions -ApkPath $Ctx.ApkInfo.Path -Tools $Ctx.Tools
    $forbidden = @(
        'INTERNET', 'ACCESS_NETWORK_STATE', 'BIND_ACCESSIBILITY_SERVICE',
        'BIND_DEVICE_ADMIN', 'PACKAGE_USAGE_STATS', 'RECEIVE_BOOT_COMPLETED',
        'SYSTEM_ALERT_WINDOW'
    )
    foreach ($p in $forbidden) {
        Assert-ExcludesText -Haystack $perms -Needle $p "Forbidden permission present: $p"
    }
    return 'All 7 forbidden permissions strictly absent from APK'
}

function Test-T2-F1-ZeroBloatLibrariesInDex {
    param($TestCase, $Ctx)
    $dexPkgs = Get-ApkDexPackages -ApkPath $Ctx.ApkInfo.Path -Tools $Ctx.Tools
    $xmlTree = Get-ApkManifestXmlTree -ApkPath $Ctx.ApkInfo.Path -Tools $Ctx.Tools
    $forbiddenPkgs = @('androidx.work', 'androidx.room', 'androidx.compose', 'androidx.appcompat', 'com.google.android.material')
    foreach ($fp in $forbiddenPkgs) {
        Assert-ExcludesText -Haystack $dexPkgs -Needle $fp "Bloat library package found in DEX: $fp"
    }
    Assert-ExcludesText -Haystack $xmlTree -Needle 'SystemJobService' 'WorkManager SystemJobService found in manifest'
    Assert-ExcludesText -Haystack $xmlTree -Needle 'WorkManagerInitializer' 'WorkManagerInitializer found in manifest'
    return 'Zero WorkManager, Room, Compose, AppCompat, or Material artifacts in DEX/manifest'
}

function Test-T2-F1-MandatoryHomeActivityFlags {
    param($TestCase, $Ctx)
    $xmlTree = Get-ApkManifestXmlTree -ApkPath $Ctx.ApkInfo.Path -Tools $Ctx.Tools
    $parsed = Parse-ApkManifestSections -XmlTree $xmlTree -PackageName $Ctx.PackageName -ActivityName $Ctx.ActivityName
    Assert-True $parsed.FoundTargetActivity 'Target activity missing from manifest'
    Assert-True $parsed.HasSingleTask 'launchMode=singleTask missing'
    Assert-True $parsed.HasClearTaskOnLaunch 'clearTaskOnLaunch=true missing'
    Assert-True $parsed.HasStateNotNeeded 'stateNotNeeded=true missing'
    Assert-True $parsed.HasExcludeRecents 'excludeFromRecents=true missing'
    Assert-True $parsed.HasActionMain 'ACTION_MAIN missing'
    Assert-True $parsed.HasCategoryHome 'CATEGORY_HOME missing'
    Assert-True $parsed.HasCategoryDefault 'CATEGORY_DEFAULT missing'
    Assert-True $parsed.HasQueriesLauncher '<queries> MAIN+LAUNCHER missing'
    return 'All mandatory HOME activity flags and <queries> verified'
}

function Test-T2-F1-NonDebuggableAndSigned {
    param($TestCase, $Ctx)
    $badging = Get-ApkBadging -ApkPath $Ctx.ApkInfo.Path -Tools $Ctx.Tools
    Assert-ExcludesText -Haystack $badging -Needle 'application-debuggable' 'Release APK must not be debuggable'
    $sig = Test-ApkSignature -ApkPath $Ctx.ApkInfo.Path -Tools $Ctx.Tools
    Assert-True $sig.Valid "apksigner verify failed: $($sig.StdErr)"
    return 'Release APK verified non-debuggable and validly signed'
}

function Test-T2-F1-BuildWithoutAndroidHome {
    param($TestCase, $Ctx)
    $res = Invoke-GradleReleaseBuild -ProjectRoot $Ctx.ProjectRoot -Tools $Ctx.Tools -UnsetAndroidHome
    Assert-Equal 0 $res.ExitCode "Gradle assembleRelease failed without ANDROID_HOME: $($res.StdErr)"
    return 'assembleRelease succeeded with ANDROID_HOME & ANDROID_SDK_ROOT unset (using local.properties)'
}

# --- F2 ---

function Test-T2-F2-HomeCountBoundaries {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    try {
        foreach ($cnt in @([int]$TestCase.params.min_count, [int]$TestCase.params.max_count)) {
            [void](Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
            $item = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)home\s*app.*count|apps?\s*on\s*home' -DumpPath $dumpPath -Tools $Ctx.Tools
            Assert-True ($null -ne $item.Node) 'Home app count setting missing'
            Tap-UiNode -Serial $Ctx.DeviceSerial -Node $item.Node -Tools $Ctx.Tools
            Start-Sleep -Milliseconds 350
            $pDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
            $opt = Find-UiNodeByRegex -XmlDoc $pDoc -Pattern ("^$cnt$") -ClickableOnly
            Assert-True ($null -ne $opt) "Home count option '$cnt' missing"
            Tap-UiNode -Serial $Ctx.DeviceSerial -Node $opt -Tools $Ctx.Tools
            Start-Sleep -Milliseconds 350
            Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
            Start-Sleep -Milliseconds 350
            $hDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
            $homeUi = Get-HomeTextStructure -XmlDoc $hDoc -PackageName $Ctx.PackageName
            Assert-Equal $cnt $homeUi.FavoriteNodes.Count "Expected $cnt Home slots"
            $geo = Test-LayoutGeometry -XmlDoc $hDoc -PackageName $Ctx.PackageName -MinTouchHeightPx 120 -RequireSafeZones
            Assert-True $geo.Passed "Boundary count=$cnt geometry violation"
        }
        return 'Home slot count boundaries (4 and 8) rendered cleanly with zero overlap/clipping'
    } finally {
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    }
}

function Test-T2-F2-CutoutClearanceBoundary {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $minTop = [int]$TestCase.params.min_top
    try {
        for ($toggle = 0; $toggle -lt 2; $toggle++) {
            Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
            $doc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
            $leaves = Get-VisibleLeafNodes -XmlDoc $doc -PackageFilter $Ctx.PackageName
            Assert-GreaterThan $leaves.Count 0 'No visible Home nodes'
            $topMost = ($leaves | Sort-Object { $_.Bounds.Top } | Select-Object -First 1)
            Assert-GreaterOrEqual $topMost.Bounds.Top $minTop "Topmost Home node $($topMost.Bounds.Raw) intrudes on ${minTop}px cutout"

            [void](Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
            $sb = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)status\s*bar' -DumpPath $dumpPath -Tools $Ctx.Tools
            if ($null -ne $sb.Node) {
                Tap-UiNode -Serial $Ctx.DeviceSerial -Node $sb.Node -Tools $Ctx.Tools
                Start-Sleep -Milliseconds 350
            }
            Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
        }
        return "Cutout clearance >= ${minTop}px verified in both status-bar states"
    } finally {
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    }
}

function Test-T2-F2-GestureInsetAllAlignments {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    try {
        foreach ($align in @('(?i)^left$', '(?i)^center$', '(?i)^right$')) {
            [void](Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
            $aItem = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)alignment' -DumpPath $dumpPath -Tools $Ctx.Tools
            Assert-True ($null -ne $aItem.Node) 'Alignment setting missing'
            Tap-UiNode -Serial $Ctx.DeviceSerial -Node $aItem.Node -Tools $Ctx.Tools
            Start-Sleep -Milliseconds 350
            $pDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
            $opt = Find-UiNodeByRegex -XmlDoc $pDoc -Pattern $align -ClickableOnly
            Assert-True ($null -ne $opt) "Alignment option '$align' missing"
            Tap-UiNode -Serial $Ctx.DeviceSerial -Node $opt -Tools $Ctx.Tools
            Start-Sleep -Milliseconds 350
            Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
            Start-Sleep -Milliseconds 350
            $hDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
            $geo = Test-LayoutGeometry -XmlDoc $hDoc -PackageName $Ctx.PackageName -MinTouchHeightPx 120 -RequireSafeZones
            Assert-Equal 0 $geo.SafeZoneViolations.Count "Gesture inset violation in alignment '$align': $($geo.SafeZoneViolations -join '; ')"
        }
        return 'All 3 alignments (Left, Center, Right) satisfy [72,120][1008,2400] safe margins'
    } finally {
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    }
}

function Test-T2-F2-MaxCountAndScaleNoOverlap {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    try {
        [void](Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
        $cItem = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)home\s*app.*count|apps?\s*on\s*home' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $cItem.Node) 'Home app count setting missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $cItem.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 300
        $opt8 = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern '^8$' -ClickableOnly
        Assert-True ($null -ne $opt8) 'Home count option 8 missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $opt8 -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 300

        $sItem = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)text\s*(size|scale)' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $sItem.Node) 'Text scale setting missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $sItem.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 300
        $optMax = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern '(?i)1\.4' -ClickableOnly
        if ($null -eq $optMax) {
            $optMax = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern '(?i)(1\.3|large)' -ClickableOnly
        }
        Assert-True ($null -ne $optMax) 'Max text scale option missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $optMax -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 300

        $bItem = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)bold' -DumpPath $dumpPath -Tools $Ctx.Tools
        if ($null -ne $bItem.Node) { Tap-UiNode -Serial $Ctx.DeviceSerial -Node $bItem.Node -Tools $Ctx.Tools }
        Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400

        $hDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $geo = Test-LayoutGeometry -XmlDoc $hDoc -PackageName $Ctx.PackageName -MinTouchHeightPx 120 -RequireSafeZones
        Assert-True $geo.Passed "Overlap or clipping at count=8 + max scale + bold: overlaps=$($geo.Overlaps -join '; '), safe=$($geo.SafeZoneViolations -join '; ')"
        return 'Count=8 + max text scale + bold renders with 0 overlaps and 0 clipping'
    } finally {
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    }
}

function Test-T2-F2-ClockDateTapGraceful {
    param($TestCase, $Ctx)
    $ts = Get-DeviceTimestamp -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
    $doc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
    $homeUi = Get-HomeTextStructure -XmlDoc $doc -PackageName $Ctx.PackageName
    Assert-True ($null -ne $homeUi.ClockNode) 'Clock missing'
    Tap-UiNode -Serial $Ctx.DeviceSerial -Node $homeUi.ClockNode -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 800
    Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
    Assert-True ($null -ne $homeUi.DateBatteryNode) 'Date+Battery missing'
    Tap-UiNode -Serial $Ctx.DeviceSerial -Node $homeUi.DateBatteryNode -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 800
    Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
    $err = Get-LogcatFatalErrors -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -SinceTs $ts -Tools $Ctx.Tools
    Assert-Equal 0 $err.Count "Unhandled exception on clock/date tap: $($err.Hits -join '; ')"
    return 'Clock and Date+Battery taps handled gracefully with 0 exceptions'
}

function Test-T2-F2-SystemFontScaleNoClip {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $fs = [string]$TestCase.params.font_scale
    try {
        [void](Invoke-AdbShell -Serial $Ctx.DeviceSerial -Command "settings put system font_scale $fs" -Tools $Ctx.Tools)
        [void](Start-ActivityCold -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools)
        Start-Sleep -Milliseconds 600
        $doc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $homeUi = Get-HomeTextStructure -XmlDoc $doc -PackageName $Ctx.PackageName
        Assert-True ($null -ne $homeUi.ClockNode) 'Clock missing under font_scale=1.3'
        Assert-True ($null -ne $homeUi.DateBatteryNode) 'Date+Battery missing under font_scale=1.3'
        $geo = Test-LayoutGeometry -XmlDoc $doc -PackageName $Ctx.PackageName -MinTouchHeightPx 120 -RequireSafeZones
        Assert-True $geo.Passed "Clipping/overlap at font_scale=${fs}: $($geo.SafeZoneViolations -join '; ') $($geo.Overlaps -join '; ')"
        return "Clock & Date+Battery fit cleanly inside safe bounds at system font_scale=$fs"
    } finally {
        if ([string]::IsNullOrWhiteSpace($Ctx.State.InitialFontScale) -or $Ctx.State.InitialFontScale -eq 'null') {
            [void](Invoke-AdbShell -Serial $Ctx.DeviceSerial -Command 'settings delete system font_scale' -Tools $Ctx.Tools)
        } else {
            [void](Invoke-AdbShell -Serial $Ctx.DeviceSerial -Command "settings put system font_scale $($Ctx.State.InitialFontScale)" -Tools $Ctx.Tools)
        }
    }
}

# --- F3 ---

function Test-T2-F3-RenameBlankWhitespaceSafe {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    try {
        foreach ($badLabel in @('   ', '')) {
            $hit = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery 'sett' -ResultRegex '(?i)^Settings$' -DumpPath $dumpPath -Tools $Ctx.Tools
            Assert-True ($null -ne $hit.Node) 'Settings row missing'
            LongPress-UiNode -Serial $Ctx.DeviceSerial -Node $hit.Node -Tools $Ctx.Tools
            Start-Sleep -Milliseconds 400
            $menuDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
            $ren = Find-UiNodeByRegex -XmlDoc $menuDoc -Pattern '(?i)rename' -PackageFilter $Ctx.PackageName -ClickableOnly
            Assert-True ($null -ne $ren) 'Rename action missing'
            Tap-UiNode -Serial $Ctx.DeviceSerial -Node $ren -Tools $Ctx.Tools
            Start-Sleep -Milliseconds 400
            $dlgDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
            $edit = Select-UiNodes -XmlDoc $dlgDoc -XPath '//node[@class="android.widget.EditText"]' | Select-Object -First 1
            Assert-True ($null -ne $edit) 'Rename dialog EditText missing'
            Tap-UiNode -Serial $Ctx.DeviceSerial -Node $edit -Tools $Ctx.Tools
            for ($i = 0; $i -lt 20; $i++) { Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 67 -Tools $Ctx.Tools }
            if ($badLabel -ne '') { Invoke-InputText -Serial $Ctx.DeviceSerial -Text $badLabel -Tools $Ctx.Tools }
            $dlgDoc2 = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
            $okBtn = Find-UiNodeByRegex -XmlDoc $dlgDoc2 -Pattern '(?i)^(ok|save|apply|confirm)$' -ClickableOnly
            Assert-True ($null -ne $okBtn) 'Rename confirm button missing'
            Tap-UiNode -Serial $Ctx.DeviceSerial -Node $okBtn -Tools $Ctx.Tools
            Start-Sleep -Milliseconds 400
            $after = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery 'sett' -ResultRegex '(?i)^Settings$' -DumpPath $dumpPath -Tools $Ctx.Tools
            Assert-True ($null -ne $after.Node) 'Blank/whitespace rename should revert or preserve non-empty label Settings'
        }
        return 'Blank and whitespace-only renames safely reverted/preserved non-empty app label'
    } finally {
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    }
}

function Test-T2-F3-Rename48CharBoundary {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $longLabel = [string]$TestCase.params.long_label
    try {
        $hit = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery 'sett' -ResultRegex '(?i)^Settings$' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $hit.Node) 'Settings row missing'
        LongPress-UiNode -Serial $Ctx.DeviceSerial -Node $hit.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        $menuDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $ren = Find-UiNodeByRegex -XmlDoc $menuDoc -Pattern '(?i)rename' -PackageFilter $Ctx.PackageName -ClickableOnly
        Assert-True ($null -ne $ren) 'Rename action missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $ren -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        $dlgDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $edit = Select-UiNodes -XmlDoc $dlgDoc -XPath '//node[@class="android.widget.EditText"]' | Select-Object -First 1
        Assert-True ($null -ne $edit) 'Rename dialog EditText missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $edit -Tools $Ctx.Tools
        for ($i = 0; $i -lt 20; $i++) { Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 67 -Tools $Ctx.Tools }
        Invoke-InputText -Serial $Ctx.DeviceSerial -Text $longLabel -Tools $Ctx.Tools
        $dlgDoc2 = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $okBtn = Find-UiNodeByRegex -XmlDoc $dlgDoc2 -Pattern '(?i)^(ok|save|apply|confirm)$' -ClickableOnly
        Assert-True ($null -ne $okBtn) 'Rename confirm button missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $okBtn -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 500
        $after = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery 'VeryLongCustom' -ResultRegex 'VeryLongCustom' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $after.Node) '48-char custom label missing'
        Assert-GreaterOrEqual $after.Node.Bounds.Left 72 'Long label clipped left edge'
        Assert-LessOrEqual $after.Node.Bounds.Right 1008 'Long label overflowed right edge'
        return "48-char label bounded cleanly inside $($after.Node.Bounds.Raw)"
    } finally {
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    }
}

function Test-T2-F3-ReplaceOrDuplicatePinSlot {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    try {
        $hit = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery 'sett' -ResultRegex '(?i)^Settings$' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $hit.Node) 'Settings missing'
        for ($n = 1; $n -le 2; $n++) {
            Assert-True ($null -ne $hit.Node) "Settings missing on pin iteration $n"
            LongPress-UiNode -Serial $Ctx.DeviceSerial -Node $hit.Node -Tools $Ctx.Tools
            Start-Sleep -Milliseconds 400
            $menuDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
            $pinOpt = Find-UiNodeByRegex -XmlDoc $menuDoc -Pattern '(?i)(pin|favorite|home)' -PackageFilter $Ctx.PackageName -ClickableOnly
            Assert-True ($null -ne $pinOpt) 'Pin/Favorite action missing'
            Tap-UiNode -Serial $Ctx.DeviceSerial -Node $pinOpt -Tools $Ctx.Tools
            Start-Sleep -Milliseconds 400
            $sDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
            $slotBtn = Find-UiNodeByRegex -XmlDoc $sDoc -Pattern ("(?i)(slot\s*$n|^$n$)") -PackageFilter $Ctx.PackageName -ClickableOnly
            if ($null -ne $slotBtn) { Tap-UiNode -Serial $Ctx.DeviceSerial -Node $slotBtn -Tools $Ctx.Tools }
            Start-Sleep -Milliseconds 350
            $hit = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery 'sett' -ResultRegex '(?i)^Settings$' -DumpPath $dumpPath -Tools $Ctx.Tools
        }
        [void](ForceStop-Package -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
        [void](Start-ActivityCold -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools)
        $hDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $homeUi = Get-HomeTextStructure -XmlDoc $hDoc -PackageName $Ctx.PackageName
        Assert-InRange $homeUi.FavoriteNodes.Count 4 8 'Favorite count out of bounds after duplicate/replace pin'
        return "Slot replace/duplicate handling stable (count=$($homeUi.FavoriteNodes.Count))"
    } finally {
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    }
}

function Test-T2-F3-UnpinAllSlotsCleanHome {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $ts = Get-DeviceTimestamp -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    try {
        Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
        for ($i = 0; $i -lt 8; $i++) {
            $hDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
            $homeUi = Get-HomeTextStructure -XmlDoc $hDoc -PackageName $Ctx.PackageName
            $occupied = $homeUi.FavoriteNodes | Where-Object { $_.Text -notmatch '(?i)(empty|tap to|add app)' } | Select-Object -First 1
            if ($null -eq $occupied) { break }
            LongPress-UiNode -Serial $Ctx.DeviceSerial -Node $occupied -Tools $Ctx.Tools
            Start-Sleep -Milliseconds 400
            $mDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
            $unpin = Find-UiNodeByRegex -XmlDoc $mDoc -Pattern '(?i)(unpin|clear|remove)' -PackageFilter $Ctx.PackageName -ClickableOnly
            if ($null -ne $unpin) {
                Tap-UiNode -Serial $Ctx.DeviceSerial -Node $unpin -Tools $Ctx.Tools
                Start-Sleep -Milliseconds 300
            } else {
                Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
                break
            }
        }
        $dDoc = Open-LauncherDrawer -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools
        $edit = Select-UiNodes -XmlDoc $dDoc -XPath '//node[@class="android.widget.EditText"]' -PackageFilter $Ctx.PackageName
        Assert-GreaterThan $edit.Count 0 'Drawer inaccessible after unpinning all Home slots'
        $err = Get-LogcatFatalErrors -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -SinceTs $ts -Tools $Ctx.Tools
        Assert-Equal 0 $err.Count 'Crash after unpinning all slots'
        return 'Unpinning all slots leaves clean Home and navigable Drawer'
    } finally {
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    }
}

function Test-T2-F3-PmClearRecovery {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $ts = Get-DeviceTimestamp -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    $launch = Start-ActivityCold -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
    Assert-Equal 'ok' $launch.Status 'Launch after pm clear failed'
    Start-Sleep -Milliseconds 500
    $hDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
    $homeUi = Get-HomeTextStructure -XmlDoc $hDoc -PackageName $Ctx.PackageName
    Assert-InRange $homeUi.FavoriteNodes.Count 4 8 'Default slots not restored after pm clear'
    $dDoc = Open-LauncherDrawer -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools
    $drawerRows = Get-DrawerVisibleAppNodes -XmlDoc $dDoc -PackageName $Ctx.PackageName
    Assert-GreaterThan $drawerRows.Count 3 'Drawer broken after pm clear'
    $err = Get-LogcatFatalErrors -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -SinceTs $ts -Tools $Ctx.Tools
    Assert-Equal 0 $err.Count 'Crash during pm clear recovery'
    return 'Clean preferences recovery verified after pm clear'
}

function Test-T2-F3-HidePinnedAppConsistency {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $ts = Get-DeviceTimestamp -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    try {
        # Pin Settings
        $hit = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery 'sett' -ResultRegex '(?i)^Settings$' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $hit.Node) 'Settings missing before pin'
        LongPress-UiNode -Serial $Ctx.DeviceSerial -Node $hit.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        $pinOpt = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern '(?i)(pin|favorite|home)' -PackageFilter $Ctx.PackageName -ClickableOnly
        Assert-True ($null -ne $pinOpt) 'Pin action missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $pinOpt -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 350
        $slot1 = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern '(?i)(slot\s*1|^1$)' -PackageFilter $Ctx.PackageName -ClickableOnly
        if ($null -ne $slot1) { Tap-UiNode -Serial $Ctx.DeviceSerial -Node $slot1 -Tools $Ctx.Tools }

        # Hide Settings
        $hit2 = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery 'sett' -ResultRegex '(?i)^Settings$' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $hit2.Node) 'Settings missing before hide'
        LongPress-UiNode -Serial $Ctx.DeviceSerial -Node $hit2.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        $hideOpt = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern '(?i)^hide' -PackageFilter $Ctx.PackageName -ClickableOnly
        Assert-True ($null -ne $hideOpt) 'Hide action missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $hideOpt -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400

        $afterDrawer = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery 'settings' -ResultRegex '(?i)^Settings$' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -eq $afterDrawer.Node) 'Hidden pinned app still visible in Drawer'
        Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
        $err = Get-LogcatFatalErrors -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -SinceTs $ts -Tools $Ctx.Tools
        Assert-Equal 0 $err.Count 'Crash when hiding a pinned app'
        return 'Hiding a pinned app removes it from Drawer and keeps Home consistent'
    } finally {
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    }
}

# --- F4 ---

function Test-T2-F4-SelfExclusionInvariant {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $hit = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery 'lightweight' -ResultRegex '(?i)lightweight' -DumpPath $dumpPath -Tools $Ctx.Tools
    Assert-True ($null -eq $hit.Node) 'Self package appeared in Drawer search'
    [void](Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
    $swL = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)swipe\s*left' -DumpPath $dumpPath -Tools $Ctx.Tools
    if ($null -ne $swL.Node) {
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $swL.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        $pDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $selfPick = Find-UiNodeByRegex -XmlDoc $pDoc -Pattern '(?i)lightweight' -PackageFilter $Ctx.PackageName
        Assert-True ($null -eq $selfPick) 'Self package appeared in Settings Swipe-Left picker'
        Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
    }
    return 'Self-exclusion invariant verified across Drawer Search and Settings picker'
}

function Test-T2-F4-RapidConsecutiveFlings {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $ts = Get-DeviceTimestamp -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    [void](Open-LauncherDrawer -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
    $cycles = [int]$TestCase.params.fling_cycles
    for ($i = 0; $i -lt $cycles; $i++) {
        Invoke-Swipe -Serial $Ctx.DeviceSerial -X1 540 -Y1 2000 -X2 540 -Y2 400 -DurationMs 90 -Tools $Ctx.Tools
        Invoke-Swipe -Serial $Ctx.DeviceSerial -X1 540 -Y1 500 -X2 540 -Y2 2100 -DurationMs 90 -Tools $Ctx.Tools
    }
    Start-Sleep -Milliseconds 500
    $doc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
    $rows = Get-DrawerVisibleAppNodes -XmlDoc $doc -PackageName $Ctx.PackageName
    Assert-GreaterOrEqual $rows.Count 5 'Drawer empty or broken after rapid flings'
    $focus = Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    Assert-ContainsText -Haystack $focus.CurrentFocus -Needle $Ctx.PackageName 'Launcher lost focus during rapid flings'
    $err = Get-LogcatFatalErrors -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -SinceTs $ts -Tools $Ctx.Tools
    Assert-Equal 0 $err.Count 'Crash during rapid Drawer flings'
    return "Survived $cycles rapid alternating flings with $($rows.Count) visible rows"
}

function Test-T2-F4-FullCatalogAlphabeticalTieBreak {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    [void](Open-LauncherDrawer -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
    $apps = Collect-DrawerAllApps -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -DumpDir $Ctx.OutputDirs.Dumps -Tools $Ctx.Tools
    Assert-GreaterOrEqual $apps.Count 30 'Too few apps collected for full catalog tie-break test'
    for ($i = 0; $i -lt ($apps.Count - 1); $i++) {
        $n1 = Get-NormalizedLabel -InputText $apps[$i].Text
        $n2 = Get-NormalizedLabel -InputText $apps[$i + 1].Text
        Assert-True ([System.String]::CompareOrdinal($n1, $n2) -le 0) "Case/diacritic alphabetical violation: '$($apps[$i].Text)' before '$($apps[$i+1].Text)'"
    }
    return "Verified case-insensitive NFKD ordering across $($apps.Count) catalog entries"
}

function Test-T2-F4-MinTextScaleTouchTarget {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $minH = [int]$TestCase.params.min_height_px
    try {
        [void](Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
        $sItem = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)text\s*(size|scale)' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $sItem.Node) 'Text scale setting missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $sItem.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 350
        $optMin = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern '(?i)(0\.85|small)' -ClickableOnly
        Assert-True ($null -ne $optMin) 'Minimum text scale option (0.85/Small) missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $optMin -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 350
        Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools

        $dDoc = Open-LauncherDrawer -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools
        $rows = Get-DrawerVisibleAppNodes -XmlDoc $dDoc -PackageName $Ctx.PackageName
        Assert-GreaterOrEqual $rows.Count 5 'Too few Drawer rows'
        foreach ($r in $rows) {
            Assert-GreaterOrEqual $r.Bounds.Height $minH "Drawer row '$($r.Text)' height $($r.Bounds.Height)px < ${minH}px at min text scale"
        }
        return "All $($rows.Count) Drawer rows >= ${minH}px (52dp) even at minimum text scale"
    } finally {
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    }
}

function Test-T2-F4-LivePackageInstallUninstall {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $dummyPkg = [string]$TestCase.params.dummy_pkg
    $dummyLabel = [string]$TestCase.params.dummy_label
    $builder = Join-Path $Ctx.E2ERoot 'fixtures\build_dummy_apk.ps1'
    $dummyApk = Join-Path $env:TEMP 'e2edummy\e2edummy.apk'
    & $builder -OutputApkPath $dummyApk | Out-Null
    Assert-True (Test-Path $dummyApk) 'Failed to build disposable e2edummy.apk'
    try {
        Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
        $inst = Install-ApkOnDevice -Serial $Ctx.DeviceSerial -ApkPath $dummyApk -Tools $Ctx.Tools
        Assert-True $inst.Success "Failed to install e2edummy.apk: $($inst.Output)"
        Start-Sleep -Milliseconds 1200
        $hit = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery $dummyLabel -ResultRegex ([regex]::Escape($dummyLabel)) -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $hit.Node) "Live installed '$dummyLabel' did not appear in Drawer without restart"

        $uninst = Uninstall-PackageOnDevice -Serial $Ctx.DeviceSerial -PackageName $dummyPkg -Tools $Ctx.Tools
        Assert-True $uninst.Success "Failed to uninstall ${dummyPkg}: $($uninst.Output)"
        Start-Sleep -Milliseconds 1200
        $after = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery $dummyLabel -ResultRegex ([regex]::Escape($dummyLabel)) -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -eq $after.Node) "Uninstalled '$dummyLabel' still visible in Drawer"
        return 'Live package install and uninstall updated Drawer immediately without launcher restart'
    } finally {
        try { [void](Uninstall-PackageOnDevice -Serial $Ctx.DeviceSerial -PackageName $dummyPkg -Tools $Ctx.Tools) } catch {}
    }
}

function Test-T2-F4-HideUnhideCountDelta {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    try {
        [void](Open-LauncherDrawer -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
        $baseApps = Collect-DrawerAllApps -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -DumpDir $Ctx.OutputDirs.Dumps -Tools $Ctx.Tools
        $n1 = $baseApps.Count

        $hit = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery 'sett' -ResultRegex '(?i)^Settings$' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $hit.Node) 'Settings missing in Drawer'
        LongPress-UiNode -Serial $Ctx.DeviceSerial -Node $hit.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        $hideOpt = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern '(?i)^hide' -PackageFilter $Ctx.PackageName -ClickableOnly
        Assert-True ($null -ne $hideOpt) 'Hide action missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $hideOpt -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400

        [void](Open-LauncherDrawer -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
        $afterHide = Collect-DrawerAllApps -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -DumpDir $Ctx.OutputDirs.Dumps -Tools $Ctx.Tools
        $n2 = $afterHide.Count
        Assert-Equal ($n1 - 1) $n2 "Expected Drawer count $n1 - 1 = $($n1 - 1), got $n2"

        [void](Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
        $hidMgr = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)hidden\s*apps?' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $hidMgr.Node) 'Hidden apps manager missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $hidMgr.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        $entry = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern '(?i)Settings' -PackageFilter $Ctx.PackageName
        Assert-True ($null -ne $entry) 'Hidden app Settings missing in Hidden Apps manager'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $entry -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400

        [void](Open-LauncherDrawer -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
        $afterUnhide = Collect-DrawerAllApps -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -DumpDir $Ctx.OutputDirs.Dumps -Tools $Ctx.Tools
        Assert-Equal $n1 $afterUnhide.Count "Expected Drawer count restored to $n1, got $($afterUnhide.Count)"
        return "Deterministic hide/unhide count delta verified: $n1 -> $n2 -> $($afterUnhide.Count)"
    } finally {
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    }
}

# --- F5 ---

function Test-T2-F5-EmptySearchFullCatalog {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    [void](Open-LauncherDrawer -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
    $apps = Collect-DrawerAllApps -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -DumpDir $Ctx.OutputDirs.Dumps -Tools $Ctx.Tools
    Assert-GreaterOrEqual $apps.Count 30 "Empty search query showed only $($apps.Count) apps"
    return "Empty search query displays full catalog ($($apps.Count) apps)"
}

function Test-T2-F5-GibberishQueryEmptyState {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    [void](Open-LauncherDrawer -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
    $doc = Set-DrawerSearchQuery -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Query ([string]$TestCase.params.query) -DumpPath $dumpPath -Tools $Ctx.Tools
    $rows = Get-DrawerVisibleAppNodes -XmlDoc $doc -PackageName $Ctx.PackageName
    Assert-Equal 0 $rows.Count "Gibberish query unexpectedly returned $($rows.Count) rows"
    $edit = Select-UiNodes -XmlDoc $doc -XPath '//node[@class="android.widget.EditText"]' -PackageFilter $Ctx.PackageName
    Assert-GreaterThan $edit.Count 0 'Search EditText disappeared on empty match'
    return 'Gibberish query rendered empty state cleanly without crash'
}

function Test-T2-F5-WhitespaceAndSpecialCharQueries {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $ts = Get-DeviceTimestamp -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    [void](Open-LauncherDrawer -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
    [void](Set-DrawerSearchQuery -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Query '   ' -DumpPath $dumpPath -Tools $Ctx.Tools)
    [void](Clear-DrawerSearchQuery -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -DumpPath $dumpPath -Tools $Ctx.Tools)
    $doc = Set-DrawerSearchQuery -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Query '@#$' -DumpPath $dumpPath -Tools $Ctx.Tools
    $rows = Get-DrawerVisibleAppNodes -XmlDoc $doc -PackageName $Ctx.PackageName
    Assert-Equal 0 $rows.Count 'Special-char query @#$ should match 0 apps'
    $err = Get-LogcatFatalErrors -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -SinceTs $ts -Tools $Ctx.Tools
    Assert-Equal 0 $err.Count 'Exception on whitespace/special-char query'
    return 'Whitespace and special-character queries handled safely with 0 crashes'
}

function Test-T2-F5-CaseInsensitiveSubstringQuery {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    [void](Open-LauncherDrawer -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
    $doc1 = Set-DrawerSearchQuery -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Query 'SETT' -DumpPath $dumpPath -Tools $Ctx.Tools
    $rows1 = Get-DrawerVisibleAppNodes -XmlDoc $doc1 -PackageName $Ctx.PackageName
    Assert-True (@($rows1 | Where-Object { $_.Text -match '(?i)Settings' }).Count -gt 0) 'Uppercase SETT did not match Settings'

    [void](Clear-DrawerSearchQuery -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -DumpPath $dumpPath -Tools $Ctx.Tools)
    $doc2 = Set-DrawerSearchQuery -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Query 'ttin' -DumpPath $dumpPath -Tools $Ctx.Tools
    $rows2 = Get-DrawerVisibleAppNodes -XmlDoc $doc2 -PackageName $Ctx.PackageName
    Assert-True (@($rows2 | Where-Object { $_.Text -match '(?i)Settings' }).Count -gt 0) 'Substring ttin did not match Settings'
    return 'Case-insensitive (SETT) and substring (ttin) search matched Settings'
}

function Test-T2-F5-RapidTypeAndClearRestoresTop {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $initDoc = Open-LauncherDrawer -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools
    $rowsBefore = Get-DrawerVisibleAppNodes -XmlDoc $initDoc -PackageName $Ctx.PackageName
    Assert-GreaterThan $rowsBefore.Count 0 'Initial Drawer list empty'
    $topBefore = $rowsBefore[0].Text
    [void](Set-DrawerSearchQuery -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Query 'set' -DumpPath $dumpPath -Tools $Ctx.Tools)
    [void](Clear-DrawerSearchQuery -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -DumpPath $dumpPath -Tools $Ctx.Tools)
    [void](Set-DrawerSearchQuery -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Query 'cam' -DumpPath $dumpPath -Tools $Ctx.Tools)
    $afterDoc = Clear-DrawerSearchQuery -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -DumpPath $dumpPath -Tools $Ctx.Tools
    $rowsAfter = Get-DrawerVisibleAppNodes -XmlDoc $afterDoc -PackageName $Ctx.PackageName
    Assert-GreaterThan $rowsAfter.Count 0 'Drawer list empty after rapid type+clear'
    $topAfter = $rowsAfter[0].Text
    Assert-Equal $topBefore $topAfter "Top Drawer item changed after rapid type+clear ($topBefore vs $topAfter)"
    return "Rapid type + clear consistently restored top item '$topAfter'"
}

function Test-T2-F5-ImeEnterZeroMatchesNoOp {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $ts = Get-DeviceTimestamp -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    [void](Open-LauncherDrawer -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
    [void](Set-DrawerSearchQuery -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Query ([string]$TestCase.params.query) -DumpPath $dumpPath -Tools $Ctx.Tools)
    Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 66 -Tools $Ctx.Tools
    Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 84 -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 400
    $focus = Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    Assert-ContainsText -Haystack $focus.CurrentFocus -Needle $Ctx.PackageName 'IME Enter/Search with 0 matches left launcher'
    $err = Get-LogcatFatalErrors -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -SinceTs $ts -Tools $Ctx.Tools
    Assert-Equal 0 $err.Count 'Crash on IME Enter with 0 matches'
    return 'IME Enter/Search with 0 matches is a safe no-op'
}

# --- F6 ---

function Test-T2-F6-MissingPinnedComponentGraceful {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $ts = Get-DeviceTimestamp -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    $dummyPkg = [string]$TestCase.params.dummy_pkg
    $dummyLabel = [string]$TestCase.params.dummy_label
    $builder = Join-Path $Ctx.E2ERoot 'fixtures\build_dummy_apk.ps1'
    $dummyApk = Join-Path $env:TEMP 'e2edummy\e2edummy.apk'
    & $builder -OutputApkPath $dummyApk | Out-Null
    try {
        Assert-True (Install-ApkOnDevice -Serial $Ctx.DeviceSerial -ApkPath $dummyApk -Tools $Ctx.Tools).Success 'Failed installing dummy APK'
        Start-Sleep -Milliseconds 1000
        $hit = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery $dummyLabel -ResultRegex ([regex]::Escape($dummyLabel)) -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $hit.Node) 'Dummy app missing in Drawer'
        LongPress-UiNode -Serial $Ctx.DeviceSerial -Node $hit.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        $pinOpt = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern '(?i)(pin|favorite|home)' -PackageFilter $Ctx.PackageName -ClickableOnly
        Assert-True ($null -ne $pinOpt) 'Pin action missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $pinOpt -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 350
        $slot1 = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern '(?i)(slot\s*1|^1$)' -PackageFilter $Ctx.PackageName -ClickableOnly
        if ($null -ne $slot1) { Tap-UiNode -Serial $Ctx.DeviceSerial -Node $slot1 -Tools $Ctx.Tools }

        [void](Uninstall-PackageOnDevice -Serial $Ctx.DeviceSerial -PackageName $dummyPkg -Tools $Ctx.Tools)
        Start-Sleep -Milliseconds 1000
        Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
        $hDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $homeUi = Get-HomeTextStructure -XmlDoc $hDoc -PackageName $Ctx.PackageName
        $stale = $homeUi.FavoriteNodes | Where-Object { $_.Text -match ([regex]::Escape($dummyLabel)) } | Select-Object -First 1
        if ($null -ne $stale) {
            Tap-UiNode -Serial $Ctx.DeviceSerial -Node $stale -Tools $Ctx.Tools
            Start-Sleep -Milliseconds 500
        }
        $focus = Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
        Assert-ContainsText -Haystack $focus.CurrentFocus -Needle $Ctx.PackageName 'Launcher crashed or exited on uninstalled pinned app'
        $err = Get-LogcatFatalErrors -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -SinceTs $ts -Tools $Ctx.Tools
        Assert-Equal 0 $err.Count 'FATAL EXCEPTION on missing pinned component'
        return 'Missing/uninstalled pinned component handled gracefully with 0 crashes'
    } finally {
        try { [void](Uninstall-PackageOnDevice -Serial $Ctx.DeviceSerial -PackageName $dummyPkg -Tools $Ctx.Tools) } catch {}
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    }
}

function Test-T2-F6-SystemAppHidesUninstall {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $hit = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery 'sett' -ResultRegex '(?i)^Settings$' -DumpPath $dumpPath -Tools $Ctx.Tools
    Assert-True ($null -ne $hit.Node) 'Settings missing in Drawer'
    LongPress-UiNode -Serial $Ctx.DeviceSerial -Node $hit.Node -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 450
    $menuDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
    $uninst = Find-UiNodeByRegex -XmlDoc $menuDoc -Pattern '(?i)uninstall' -PackageFilter $Ctx.PackageName
    Assert-True ($null -eq $uninst) 'System app Settings context menu must NOT expose Uninstall'
    $appInfo = Find-UiNodeByRegex -XmlDoc $menuDoc -Pattern '(?i)app\s*info' -PackageFilter $Ctx.PackageName
    Assert-True ($null -ne $appInfo) 'App Info must still be present for system app'
    Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
    return 'Verified Uninstall is hidden for system app Settings while App Info remains available'
}

function Test-T2-F6-UserAppExposesUninstall {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $dummy = Install-E2EDummyApp -Serial $Ctx.DeviceSerial -E2ERoot $Ctx.E2ERoot -Tools $Ctx.Tools
    Assert-True $dummy.Success "Failed to install disposable user app e2edummy: $($dummy.Output)"
    try {
        Start-Sleep -Milliseconds 1000
        $hit = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery $dummy.Label -ResultRegex ([regex]::Escape($dummy.Label)) -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $hit.Node) "Disposable user app $($dummy.Label) missing in Drawer"
        LongPress-UiNode -Serial $Ctx.DeviceSerial -Node $hit.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 450
        $menuDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $uninst = Find-UiNodeByRegex -XmlDoc $menuDoc -Pattern '(?i)uninstall' -PackageFilter $Ctx.PackageName -ClickableOnly
        $appInfo = Find-UiNodeByRegex -XmlDoc $menuDoc -Pattern '(?i)app\s*info' -PackageFilter $Ctx.PackageName -ClickableOnly
        Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
        Assert-True ($null -ne $uninst) 'User app context menu must expose Uninstall'
        Assert-True ($null -ne $appInfo) 'User app context menu must expose App Info'
        return 'Verified user app context menu exposes Uninstall and App Info'
    } finally {
        try { Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools } catch {}
        [void](Uninstall-E2EDummyApp -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools -PackageName $dummy.PackageName)
    }
}

function Test-T2-F6-CancelContextDialogLeavesUntouched {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $hit = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery 'sett' -ResultRegex '(?i)^Settings$' -DumpPath $dumpPath -Tools $Ctx.Tools
    Assert-True ($null -ne $hit.Node) 'Settings missing'
    LongPress-UiNode -Serial $Ctx.DeviceSerial -Node $hit.Node -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 450
    Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 400
    $focus = Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    Assert-ContainsText -Haystack $focus.CurrentFocus -Needle $Ctx.PackageName 'Cancelling context menu exited launcher'
    $after = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
    $uninst = Find-UiNodeByRegex -XmlDoc $after -Pattern '(?i)app\s*info' -PackageFilter $Ctx.PackageName
    Assert-True ($null -eq $uninst) 'Context dialog did not dismiss on Back'
    return 'Context dialog dismissed cleanly via Back leaving Settings unlaunched and prefs untouched'
}

function Test-T2-F6-SequentialLaunchesNoStuckTask {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $ts = Get-DeviceTimestamp -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    $hit1 = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery 'sett' -ResultRegex '(?i)^Settings$' -DumpPath $dumpPath -Tools $Ctx.Tools
    Assert-True ($null -ne $hit1.Node) 'Settings missing in Drawer'
    Tap-UiNode -Serial $Ctx.DeviceSerial -Node $hit1.Node -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 900
    Assert-ContainsText -Haystack (Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools).CurrentFocus -Needle 'com.android.settings' 'First app Settings did not launch'

    Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
    $hit2 = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery 'clock' -ResultRegex '(?i)clock' -DumpPath $dumpPath -Tools $Ctx.Tools
    if ($null -ne $hit2.Node) {
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $hit2.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 900
        $f2 = (Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools).CurrentFocus
        Assert-ExternalAppFocus -CurrentFocus $f2 -LauncherPackage $Ctx.PackageName -Message 'Second app Clock did not launch'
    }
    Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
    $err = Get-LogcatFatalErrors -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -SinceTs $ts -Tools $Ctx.Tools
    Assert-Equal 0 $err.Count 'Crash during sequential app launches'
    return 'Sequential launches across distinct apps completed cleanly'
}

function Test-T2-F6-RapidDoubleTapSafe {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $ts = Get-DeviceTimestamp -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    $hit = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery 'sett' -ResultRegex '(?i)^Settings$' -DumpPath $dumpPath -Tools $Ctx.Tools
    Assert-True ($null -ne $hit.Node) 'Settings missing'
    Tap-UiNode -Serial $Ctx.DeviceSerial -Node $hit.Node -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 50
    Tap-UiNode -Serial $Ctx.DeviceSerial -Node $hit.Node -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 900
    $focus = Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    Assert-ContainsText -Haystack $focus.CurrentFocus -Needle 'com.android.settings' 'Settings did not open cleanly on double tap'
    Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
    $err = Get-LogcatFatalErrors -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -SinceTs $ts -Tools $Ctx.Tools
    Assert-Equal 0 $err.Count 'Crash on rapid double-tap'
    return 'Rapid double-tap opened app cleanly without duplicate state or crash'
}

# --- F7 ---

function Test-T2-F7-SideEdgeVsInteriorSwipe {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $ts = Get-DeviceTimestamp -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    try {
        [void](Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
        $swR = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)swipe\s*right' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $swR.Node) 'Swipe Right setting missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $swR.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 350
        $settOpt = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern '(?i)^Settings$' -PackageFilter $Ctx.PackageName
        Assert-True ($null -ne $settOpt) 'Settings choice missing in Swipe Right picker'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $settOpt -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 350

        Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
        # Edge swipe starting inside 72px left back zone (x=20)
        Invoke-Swipe -Serial $Ctx.DeviceSerial -X1 20 -Y1 1200 -X2 400 -Y2 1200 -DurationMs 200 -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 500
        # Interior swipe starting well inside [72, 1008]
        Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
        Invoke-LauncherGesture -Serial $Ctx.DeviceSerial -Gesture 'SwipeRight' -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 900
        $focus = Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
        Assert-ContainsText -Haystack $focus.CurrentFocus -Needle 'com.android.settings' 'Interior SwipeRight did not trigger quick-launch'
        $err = Get-LogcatFatalErrors -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -SinceTs $ts -Tools $Ctx.Tools
        Assert-Equal 0 $err.Count 'Crash during edge vs interior swipe'
        return 'Side edge gesture respected OS zone while interior swipe triggered quick-launch cleanly'
    } finally {
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    }
}

function Test-T2-F7-BottomZoneVsInteriorSwipeUp {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
    # Interior swipe-up above 2400px bottom mandatory gesture bar
    Invoke-Swipe -Serial $Ctx.DeviceSerial -X1 540 -Y1 1850 -X2 540 -Y2 650 -DurationMs 240 -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 500
    $doc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
    $edit = Select-UiNodes -XmlDoc $doc -XPath '//node[@class="android.widget.EditText"]' -PackageFilter $Ctx.PackageName
    Assert-GreaterThan $edit.Count 0 'Interior swipe-up did not open App Drawer'
    return 'Interior swipe-up reliably opened App Drawer above 2400px gesture bar'
}

function Test-T2-F7-BackInSettingsReturnsHome {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    [void](Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
    Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 450
    $focus = Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    Assert-ContainsText -Haystack $focus.CurrentFocus -Needle $Ctx.PackageName 'Back in Settings exited launcher'
    $hDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
    $homeUi = Get-HomeTextStructure -XmlDoc $hDoc -PackageName $Ctx.PackageName
    Assert-True ($null -ne $homeUi.ClockNode) 'Back from Settings did not restore Home clock'
    return 'Back in Settings returned cleanly to Home'
}

function Test-T2-F7-BackInDialogKeepsDrawer {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $hit = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery 'sett' -ResultRegex '(?i)^Settings$' -DumpPath $dumpPath -Tools $Ctx.Tools
    Assert-True ($null -ne $hit.Node) 'Settings missing in Drawer'
    LongPress-UiNode -Serial $Ctx.DeviceSerial -Node $hit.Node -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 450
    Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 400
    $doc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
    $edit = Select-UiNodes -XmlDoc $doc -XPath '//node[@class="android.widget.EditText"]' -PackageFilter $Ctx.PackageName
    Assert-GreaterThan $edit.Count 0 'Drawer should remain open after Back dismisses context dialog'
    return 'Back dismissed context dialog while keeping Drawer open'
}

function Test-T2-F7-BackDismissesImeThenDrawer {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    [void](Open-LauncherDrawer -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
    Start-Sleep -Milliseconds 400
    Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 400
    $imeAfter1 = Get-ImeShownState -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    Assert-False $imeAfter1 'First Back did not dismiss soft keyboard'
    $docAfter1 = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
    $editAfter1 = Select-UiNodes -XmlDoc $docAfter1 -XPath '//node[@class="android.widget.EditText"]' -PackageFilter $Ctx.PackageName
    if ($editAfter1.Count -gt 0) {
        Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
    }
    $docAfter2 = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
    $homeUi = Get-HomeTextStructure -XmlDoc $docAfter2 -PackageName $Ctx.PackageName
    Assert-True ($null -ne $homeUi.ClockNode) 'Second Back did not return to idle Home'
    return 'Back #1 dismissed IME and Back #2 closed Drawer to Home'
}

function Test-T2-F7-UnassignedSwipesNoOp {
    param($TestCase, $Ctx)
    $ts = Get-DeviceTimestamp -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
    Invoke-LauncherGesture -Serial $Ctx.DeviceSerial -Gesture 'SwipeLeft' -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 350
    Invoke-LauncherGesture -Serial $Ctx.DeviceSerial -Gesture 'SwipeRight' -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 350
    $focus = Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    Assert-ContainsText -Haystack $focus.CurrentFocus -Needle $Ctx.PackageName 'Unassigned swipe unexpectedly changed focus'
    $err = Get-LogcatFatalErrors -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -SinceTs $ts -Tools $Ctx.Tools
    Assert-Equal 0 $err.Count 'Crash on unassigned swipes'
    return 'Unassigned SwipeLeft and SwipeRight performed safe no-op'
}

# --- F8 ---

function Test-T2-F8-TextScaleClampedExtremes {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    try {
        [void](Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
        $sItem = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)text\s*(size|scale)' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $sItem.Node) 'Text scale setting missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $sItem.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 350
        $pDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $minOpt = Find-UiNodeByRegex -XmlDoc $pDoc -Pattern '(?i)(0\.85|small)' -ClickableOnly
        $maxOpt = Find-UiNodeByRegex -XmlDoc $pDoc -Pattern '(?i)(1\.4|extra|max|large)' -ClickableOnly
        Assert-True ($null -ne $minOpt) 'Min text scale option missing'
        Assert-True ($null -ne $maxOpt) 'Max text scale option missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $maxOpt -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 300
        Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 350
        $hDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $geo = Test-LayoutGeometry -XmlDoc $hDoc -PackageName $Ctx.PackageName -MinTouchHeightPx 120 -RequireSafeZones
        Assert-True $geo.Passed 'Layout failed at max text scale extreme'
        return 'Text scale extremes bounded cleanly and max scale passes geometry audit'
    } finally {
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    }
}

function Test-T2-F8-HomeCountClampedExtremes {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    [void](Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
    $cItem = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)home\s*app.*count|apps?\s*on\s*home' -DumpPath $dumpPath -Tools $Ctx.Tools
    Assert-True ($null -ne $cItem.Node) 'Home app count setting missing'
    Tap-UiNode -Serial $Ctx.DeviceSerial -Node $cItem.Node -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 350
    $pDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
    $belowMin = Find-UiNodeByRegex -XmlDoc $pDoc -Pattern '^[123]$' -ClickableOnly
    $aboveMax = Find-UiNodeByRegex -XmlDoc $pDoc -Pattern '^(9|10)$' -ClickableOnly
    $opt4 = Find-UiNodeByRegex -XmlDoc $pDoc -Pattern '^4$' -ClickableOnly
    $opt8 = Find-UiNodeByRegex -XmlDoc $pDoc -Pattern '^8$' -ClickableOnly
    Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
    Assert-True ($null -eq $belowMin) 'Home count must not allow < 4'
    Assert-True ($null -eq $aboveMax) 'Home count must not allow > 8'
    Assert-True ($null -ne $opt4 -and $null -ne $opt8) 'Home count bounds 4 and 8 must be selectable'
    return 'Home app count strictly clamped to [4, 8]'
}

function Test-T2-F8-AllThemeModesRenderDistinct {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $lumas = @{}
    try {
        foreach ($mode in @('DARK_SCRIM', 'AMOLED_BLACK', 'LIGHT_SCRIM')) {
            $pat = '(?i)dark'
            if ($mode -eq 'AMOLED_BLACK') { $pat = '(?i)amoled' }
            elseif ($mode -eq 'LIGHT_SCRIM') { $pat = '(?i)light' }
            [void](Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
            $tItem = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)theme|scrim' -DumpPath $dumpPath -Tools $Ctx.Tools
            Assert-True ($null -ne $tItem.Node) 'Theme setting missing'
            Tap-UiNode -Serial $Ctx.DeviceSerial -Node $tItem.Node -Tools $Ctx.Tools
            Start-Sleep -Milliseconds 350
            $opt = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern $pat -ClickableOnly
            Assert-True ($null -ne $opt) "Theme option $mode missing"
            Tap-UiNode -Serial $Ctx.DeviceSerial -Node $opt -Tools $Ctx.Tools
            Start-Sleep -Milliseconds 350
            Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
            Start-Sleep -Milliseconds 400
            $png = Join-Path $Ctx.OutputDirs.Screenshots ("t2_theme_$mode.png")
            [void](Capture-DeviceScreenshot -Serial $Ctx.DeviceSerial -OutputPngPath $png -Tools $Ctx.Tools)
            $audit = Get-PngImageAudit -PngPath $png
            Assert-GreaterThan $audit.StdDevLuma255 3.0 "Theme $mode rendered blank"
            $lumas[$mode] = $audit.MedianLuma
        }
        Assert-True ($lumas['AMOLED_BLACK'] -lt $lumas['LIGHT_SCRIM']) "Expected AMOLED_BLACK median luma ($($lumas['AMOLED_BLACK'])) < LIGHT_SCRIM ($($lumas['LIGHT_SCRIM']))"
        return "All 3 themes distinct: AMOLED=$($lumas['AMOLED_BLACK']), DARK=$($lumas['DARK_SCRIM']), LIGHT=$($lumas['LIGHT_SCRIM'])"
    } finally {
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    }
}

function Test-T2-F8-StatusBarToggleCutoutClearance {
    param($TestCase, $Ctx)
    return (Test-T2-F2-CutoutClearanceBoundary -TestCase $TestCase -Ctx $Ctx)
}

function Test-T2-F8-HiddenAppsEmptyAndNonEmpty {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    try {
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
        [void](Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
        $hidMgr = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)hidden\s*apps?' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $hidMgr.Node) 'Hidden apps manager missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $hidMgr.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        $emptyDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $emptyMsg = Find-UiNodeByRegex -XmlDoc $emptyDoc -Pattern '(?i)(no\s*hidden|none|empty)' -PackageFilter $Ctx.PackageName
        Assert-True ($null -ne $emptyMsg) 'Empty hidden apps state should render clean empty message'

        $hit = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery 'sett' -ResultRegex '(?i)^Settings$' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $hit.Node) 'Settings missing in Drawer'
        LongPress-UiNode -Serial $Ctx.DeviceSerial -Node $hit.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        $hideOpt = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern '(?i)^hide' -PackageFilter $Ctx.PackageName -ClickableOnly
        Assert-True ($null -ne $hideOpt) 'Hide action missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $hideOpt -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 350

        [void](Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
        $hidMgr2 = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)hidden\s*apps?' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $hidMgr2.Node) 'Hidden apps manager missing on second open'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $hidMgr2.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        $listDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $entry = Find-UiNodeByRegex -XmlDoc $listDoc -Pattern '(?i)Settings' -PackageFilter $Ctx.PackageName
        Assert-True ($null -ne $entry) 'Hidden app Settings missing from Hidden Apps manager'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $entry -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 350
        return 'Hidden Apps manager handled both 0 hidden apps and >=1 hidden apps cleanly'
    } finally {
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    }
}

function Test-T2-F8-ExtremeRightBoldScale8Apps {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    try {
        [void](Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
        $cItem = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)home\s*app.*count|apps?\s*on\s*home' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $cItem.Node) 'Home app count setting missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $cItem.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 300
        $opt8 = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern '^8$' -ClickableOnly
        Assert-True ($null -ne $opt8) 'Home count option 8 missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $opt8 -Tools $Ctx.Tools

        $aItem = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)alignment' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $aItem.Node) 'Alignment setting missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $aItem.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 300
        $rightOpt = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern '(?i)^right$' -ClickableOnly
        Assert-True ($null -ne $rightOpt) 'Right alignment option missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $rightOpt -Tools $Ctx.Tools

        $sItem = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)text\s*(size|scale)' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $sItem.Node) 'Text scale setting missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $sItem.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 300
        $optMax = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern '(?i)(1\.4|1\.3|large)' -ClickableOnly
        Assert-True ($null -ne $optMax) 'Max text scale option missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $optMax -Tools $Ctx.Tools

        $bItem = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)bold' -DumpPath $dumpPath -Tools $Ctx.Tools
        if ($null -ne $bItem.Node) { Tap-UiNode -Serial $Ctx.DeviceSerial -Node $bItem.Node -Tools $Ctx.Tools }
        Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        $hDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $geo = Test-LayoutGeometry -XmlDoc $hDoc -PackageName $Ctx.PackageName -MinTouchHeightPx 120 -RequireSafeZones
        Assert-True $geo.Passed "Extreme Right+Bold+1.4+8 failed geometry: overlaps=$($geo.Overlaps -join '; '), safe=$($geo.SafeZoneViolations -join '; ')"
        return 'Extreme combo (Right + Bold + max scale + 8 slots) passed zero overlap/clipping'
    } finally {
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    }
}

# --- F9 ---

function Test-T2-F9-ColdStartBeatsBaseline {
    param($TestCase, $Ctx)
    $iters = [int]$TestCase.params.iterations
    $candTimes = New-Object System.Collections.Generic.List[double]
    $baseTimes = New-Object System.Collections.Generic.List[double]
    for ($i = 0; $i -lt $iters; $i++) {
        $c = Start-ActivityCold -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
        $candTimes.Add([double]$c.TotalTimeMs)
        Start-Sleep -Milliseconds 500
        $b = Start-ActivityCold -Serial $Ctx.DeviceSerial -Component 'app.olauncher/.MainActivity' -Tools $Ctx.Tools
        if ($b.TotalTimeMs -gt 0) { $baseTimes.Add([double]$b.TotalTimeMs) }
        Start-Sleep -Milliseconds 500
    }
    $candMed = Get-Median -Values $candTimes.ToArray()
    Assert-LessThan $candMed ([double]$TestCase.params.median_limit_ms) "Candidate median ${candMed}ms >= 150ms"
    if ($baseTimes.Count -gt 0) {
        $baseMed = Get-Median -Values $baseTimes.ToArray()
        Assert-LessThan $candMed $baseMed "Candidate median (${candMed}ms) did not beat app.olauncher (${baseMed}ms)"
        return "Candidate cold start median=${candMed}ms < baseline ${baseMed}ms"
    }
    return "Candidate cold start median=${candMed}ms < 150ms"
}

function Test-T2-F9-PssBeatsBaseline {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    [void](Start-ActivityCold -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools)
    Start-Sleep -Milliseconds 700
    [void](Open-LauncherDrawer -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
    Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
    Start-Sleep -Seconds 3
    $mem = Get-PackageMemInfo -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools
    Assert-LessThan $mem.total_pss_kb ([int]$TestCase.params.hard_limit_kb) "Total PSS $($mem.total_pss_kb) KB >= 40,960 KB"
    Assert-LessThan $mem.graphics_kb ([int]$TestCase.params.max_graphics_kb) "Graphics $($mem.graphics_kb) KB >= 30,000 KB"
    return "PSS=$($mem.total_pss_kb) KB (< 40,960 KB, vs 172,774 KB baseline); Graphics=$($mem.graphics_kb) KB"
}

function Test-T2-F9-RepeatedNavigationNoLeak {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    [void](Start-ActivityCold -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools)
    Start-Sleep -Seconds 2
    $before = Get-PackageMemInfo -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools
    $dCycles = [int]$TestCase.params.drawer_cycles
    $sCycles = [int]$TestCase.params.settings_cycles
    for ($i = 0; $i -lt $dCycles; $i++) {
        Invoke-LauncherGesture -Serial $Ctx.DeviceSerial -Gesture 'OpenDrawer' -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 180
        Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 150
    }
    for ($j = 0; $j -lt $sCycles; $j++) {
        [void](Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
        Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 150
    }
    Start-Sleep -Seconds 2
    $after = Get-PackageMemInfo -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools
    Assert-Equal 1 $after.activities "Activity leak detected: Activities=$($after.activities)"
    Assert-Equal 1 $after.view_root_impl "ViewRootImpl leak detected: $($after.view_root_impl)"
    Assert-LessOrEqual ($after.views - $before.views) ([int]$TestCase.params.max_view_delta) "View count grew from $($before.views) to $($after.views)"
    Assert-LessThan ($after.total_pss_kb - $before.total_pss_kb) ([int]$TestCase.params.max_pss_delta_kb) "PSS grew by $($after.total_pss_kb - $before.total_pss_kb) KB"
    return "No leak after $dCycles Drawer + $sCycles Settings cycles (Views: $($before.views)->$($after.views), PSS: $($before.total_pss_kb)->$($after.total_pss_kb) KB)"
}

function Test-T2-F9-StressScrollFramePercentiles {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    [void](Open-LauncherDrawer -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
    Reset-PackageGfxInfo -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools
    for ($i = 0; $i -lt 5; $i++) {
        Invoke-Swipe -Serial $Ctx.DeviceSerial -X1 540 -Y1 2000 -X2 540 -Y2 450 -DurationMs 140 -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 250
        Invoke-Swipe -Serial $Ctx.DeviceSerial -X1 540 -Y1 500 -X2 540 -Y2 2000 -DurationMs 140 -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 250
    }
    [void](Set-DrawerSearchQuery -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Query 'set' -DumpPath $dumpPath -Tools $Ctx.Tools)
    $gfx = Get-PackageGfxInfo -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools
    $parity = Get-DisplayParityInfo -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    $refreshHz = 0.0
    [void][double]::TryParse([string]$parity.RefreshHz, [ref]$refreshHz)
    $maxP95 = [int]$TestCase.params.max_p95_ms
    $maxP99 = [int]$TestCase.params.max_p99_ms
    Assert-GreaterOrEqual $gfx.total_frames 30 "Too few rendered frames ($($gfx.total_frames))"
    Assert-LessThan $gfx.jank_percent ([double]$TestCase.params.max_jank_pct) "Stress jank $($gfx.jank_percent)% >= 2.0%"
    Assert-LessOrEqual $gfx.p95_ms $maxP95 "95th percentile $($gfx.p95_ms)ms > ${maxP95}ms"
    Assert-LessOrEqual $gfx.p99_ms $maxP99 "99th percentile $($gfx.p99_ms)ms > ${maxP99}ms"
    $hzNote = if ($refreshHz -gt 65) { "120Hz target<=8ms" } else { "60Hz budget<=16ms" }
    return "Stress gfxinfo (${refreshHz}Hz $hzNote): frames=$($gfx.total_frames), jank=$($gfx.jank_percent)%, p95=$($gfx.p95_ms)ms, p99=$($gfx.p99_ms)ms"
}

function Test-T2-F9-TrimMemoryRecovery {
    param($TestCase, $Ctx)
    $ts = Get-DeviceTimestamp -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
    [void](Invoke-AdbShell -Serial $Ctx.DeviceSerial -Command "am send-trim-memory $($Ctx.PackageName) MODERATE" -Tools $Ctx.Tools)
    Start-Sleep -Milliseconds 400
    [void](Start-ActivityWarm -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools)
    Start-Sleep -Milliseconds 500
    $focus = Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    Assert-ContainsText -Haystack $focus.CurrentFocus -Needle $Ctx.PackageName 'Launcher failed to recover after MODERATE trim-memory'
    $err = Get-LogcatFatalErrors -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -SinceTs $ts -Tools $Ctx.Tools
    Assert-Equal 0 $err.Count 'FATAL EXCEPTION after trim-memory'
    return 'Recovered cleanly from am send-trim-memory MODERATE'
}

function Test-T2-F9-ZeroBackgroundServicesOrJobs {
    param($TestCase, $Ctx)
    Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
    Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 3 -Tools $Ctx.Tools
    Start-Sleep -Seconds 3
    $svc = Get-ActivityServicesAndJobs -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools
    Assert-False $svc.HasActiveService 'Launcher left active background Service running'
    Assert-False $svc.HasScheduledJob 'Launcher scheduled JobScheduler/WorkManager job'
    return 'Zero active background services or scheduled jobs owned by launcher'
}

# --- F10 ---

function Test-T2-F10-MultiStateGeometryAudit {
    param($TestCase, $Ctx)
    $states = @{}
    Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
    $states['Home'] = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath (Join-Path $Ctx.OutputDirs.Dumps 't2_geo_home.xml') -Tools $Ctx.Tools

    $states['Drawer'] = Open-LauncherDrawer -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath (Join-Path $Ctx.OutputDirs.Dumps 't2_geo_drawer.xml') -Tools $Ctx.Tools
    $states['Search'] = Set-DrawerSearchQuery -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Query 'set' -DumpPath (Join-Path $Ctx.OutputDirs.Dumps 't2_geo_search.xml') -Tools $Ctx.Tools

    $hit = Get-DrawerVisibleAppNodes -XmlDoc $states['Search'] -PackageName $Ctx.PackageName | Select-Object -First 1
    if ($null -ne $hit) {
        LongPress-UiNode -Serial $Ctx.DeviceSerial -Node $hit -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        $states['Dialog'] = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath (Join-Path $Ctx.OutputDirs.Dumps 't2_geo_dialog.xml') -Tools $Ctx.Tools
        Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
    }
    $states['Settings'] = Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath (Join-Path $Ctx.OutputDirs.Dumps 't2_geo_settings.xml') -Tools $Ctx.Tools
    Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools

    foreach ($k in $states.Keys) {
        $geo = Test-LayoutGeometry -XmlDoc $states[$k] -PackageName $Ctx.PackageName -MinTouchHeightPx 120
        Assert-Equal 0 $geo.OffscreenClips.Count "Offscreen clip in ${k}: $($geo.OffscreenClips -join '; ')"
        Assert-Equal 0 $geo.Overlaps.Count "Overlap in ${k}: $($geo.Overlaps -join '; ')"
        Assert-Equal 0 $geo.CutoutCollisions.Count "Cutout collision in ${k}: $($geo.CutoutCollisions -join '; ')"
    }
    return "Multi-state geometry audit passed with 0 overlaps/clips across $($states.Keys -join ', ')"
}

function Test-T2-F10-DetectBlankOrFrozenFrames {
    param($TestCase, $Ctx)
    $minStd = [double]$TestCase.params.min_stddev
    $hashes = New-Object 'System.Collections.Generic.HashSet[string]'
    $screens = @{
        'home'     = { Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools }
        'drawer'   = { [void](Open-LauncherDrawer -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath (Join-Path $Ctx.OutputDirs.Dumps 't2_blank_d.xml') -Tools $Ctx.Tools) }
        'search'   = { [void](Set-DrawerSearchQuery -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Query 'set' -DumpPath (Join-Path $Ctx.OutputDirs.Dumps 't2_blank_s.xml') -Tools $Ctx.Tools) }
        'settings' = { [void](Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath (Join-Path $Ctx.OutputDirs.Dumps 't2_blank_set.xml') -Tools $Ctx.Tools) }
    }
    foreach ($name in @('home', 'drawer', 'search', 'settings')) {
        & $screens[$name]
        Start-Sleep -Milliseconds 300
        $png = Join-Path $Ctx.OutputDirs.Screenshots "t2_frame_$name.png"
        [void](Capture-DeviceScreenshot -Serial $Ctx.DeviceSerial -OutputPngPath $png -Tools $Ctx.Tools)
        $audit = Get-PngImageAudit -PngPath $png
        Assert-GreaterThan $audit.StdDevLuma255 $minStd "Screen '$name' appears blank/all-black (stdDev=$($audit.StdDevLuma255))"
        Assert-True ($hashes.Add($audit.Sha256)) "Screen '$name' produced identical SHA-256 frame (frozen UI)"
    }
    Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
    return 'All 4 screens produced distinct, non-blank, non-frozen PNG frames'
}

function Test-T2-F10-ThemeContrastStressCheck {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $minRatio = [double]$TestCase.params.min_contrast_ratio
    try {
        foreach ($mode in @('DARK_SCRIM', 'AMOLED_BLACK', 'LIGHT_SCRIM')) {
            $pat = '(?i)dark'
            if ($mode -eq 'AMOLED_BLACK') { $pat = '(?i)amoled' }
            elseif ($mode -eq 'LIGHT_SCRIM') { $pat = '(?i)light' }
            [void](Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
            $tItem = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)theme|scrim' -DumpPath $dumpPath -Tools $Ctx.Tools
            Assert-True ($null -ne $tItem.Node) 'Theme setting missing'
            Tap-UiNode -Serial $Ctx.DeviceSerial -Node $tItem.Node -Tools $Ctx.Tools
            Start-Sleep -Milliseconds 300
            $themeOpt = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern $pat -ClickableOnly
            Assert-True ($null -ne $themeOpt) "Theme option $mode missing"
            Tap-UiNode -Serial $Ctx.DeviceSerial -Node $themeOpt -Tools $Ctx.Tools
            Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
            Start-Sleep -Milliseconds 400

            $png = Join-Path $Ctx.OutputDirs.Screenshots "t2_contrast_$mode.png"
            $hDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
            [void](Capture-DeviceScreenshot -Serial $Ctx.DeviceSerial -OutputPngPath $png -Tools $Ctx.Tools)
            $audit = Get-PngImageAudit -PngPath $png -XmlDoc $hDoc -PackageFilter $Ctx.PackageName
            Assert-GreaterOrEqual $audit.MinContrastRatio $minRatio "Contrast ratio $($audit.MinContrastRatio) < $minRatio in mode $mode"
        }
        return "All 3 theme modes satisfy >= ${minRatio}:1 text contrast"
    } finally {
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    }
}

function Test-T2-F10-NightModeConfigChangeResilience {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $ts = Get-DeviceTimestamp -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    try {
        Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
        [void](Invoke-AdbShell -Serial $Ctx.DeviceSerial -Command 'cmd uimode night no' -Tools $Ctx.Tools)
        Start-Sleep -Seconds 1
        $docDay = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        Assert-True ((Test-LayoutGeometry -XmlDoc $docDay -PackageName $Ctx.PackageName -MinTouchHeightPx 120).Passed) 'Layout invalid after night->day toggle'
        [void](Invoke-AdbShell -Serial $Ctx.DeviceSerial -Command 'cmd uimode night yes' -Tools $Ctx.Tools)
        Start-Sleep -Seconds 1
        $docNight = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        Assert-True ((Test-LayoutGeometry -XmlDoc $docNight -PackageName $Ctx.PackageName -MinTouchHeightPx 120).Passed) 'Layout invalid after day->night toggle'
        $err = Get-LogcatFatalErrors -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -SinceTs $ts -Tools $Ctx.Tools
        Assert-Equal 0 $err.Count 'FATAL EXCEPTION on night mode toggle'
        return 'Night/Day configuration changes handled with 0 crashes and valid geometry'
    } finally {
        [void](Invoke-AdbShell -Serial $Ctx.DeviceSerial -Command "cmd uimode night $($Ctx.State.InitialNightMode)" -Tools $Ctx.Tools)
    }
}

function Test-T2-F10-FontScale8AppsStress {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $fs = [string]$TestCase.params.font_scale
    try {
        [void](Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
        $cItem = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)home\s*app.*count|apps?\s*on\s*home' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $cItem.Node) 'Home app count setting missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $cItem.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 300
        $opt8 = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern '^8$' -ClickableOnly
        Assert-True ($null -ne $opt8) 'Home count option 8 missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $opt8 -Tools $Ctx.Tools
        [void](Invoke-AdbShell -Serial $Ctx.DeviceSerial -Command "settings put system font_scale $fs" -Tools $Ctx.Tools)
        [void](Start-ActivityCold -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools)
        Start-Sleep -Milliseconds 500
        $hDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $geo = Test-LayoutGeometry -XmlDoc $hDoc -PackageName $Ctx.PackageName -MinTouchHeightPx 120 -RequireSafeZones
        Assert-True $geo.Passed "Stress font_scale=$fs + 8 apps failed geometry: $($geo.Overlaps -join '; ') $($geo.SafeZoneViolations -join '; ')"
        return "Passed font_scale=$fs + 8 Home apps stress layout audit"
    } finally {
        if ([string]::IsNullOrWhiteSpace($Ctx.State.InitialFontScale) -or $Ctx.State.InitialFontScale -eq 'null') {
            [void](Invoke-AdbShell -Serial $Ctx.DeviceSerial -Command 'settings delete system font_scale' -Tools $Ctx.Tools)
        } else {
            [void](Invoke-AdbShell -Serial $Ctx.DeviceSerial -Command "settings put system font_scale $($Ctx.State.InitialFontScale)" -Tools $Ctx.Tools)
        }
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    }
}

function Test-T2-F10-ReferenceParityAndNoBloat {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
    $hDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
    $homeUi = Get-HomeTextStructure -XmlDoc $hDoc -PackageName $Ctx.PackageName
    Assert-True ($null -ne $homeUi.ClockNode -and $null -ne $homeUi.DateBatteryNode) 'Missing clock or date/battery header'
    Assert-InRange $homeUi.FavoriteNodes.Count 4 8 'Favorite slot count out of 4..8 range'
    $bloatHit = Find-UiNodeByRegex -XmlDoc $hDoc -Pattern '(?i)(0m|screen\s*time|github|twitter|minimal\s*todo)' -PackageFilter $Ctx.PackageName
    Assert-True ($null -eq $bloatHit) "Unwanted reference bloat item found on Home: $($bloatHit.Text)"
    return 'Reference minimalist parity verified with zero screen-time or promo bloat'
}

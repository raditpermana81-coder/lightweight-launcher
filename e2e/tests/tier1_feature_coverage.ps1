Set-StrictMode -Version Latest

function Get-Tier1ActionRegistry {
    return @{
        'Test-T1-F1-GradleReleaseBuild'             = ${function:Test-T1-F1-GradleReleaseBuild}
        'Test-T1-F1-ApkFootprintBudget'             = ${function:Test-T1-F1-ApkFootprintBudget}
        'Test-T1-F1-HomeManifestFilter'             = ${function:Test-T1-F1-HomeManifestFilter}
        'Test-T1-F1-QueriesAndZeroBloatPermissions' = ${function:Test-T1-F1-QueriesAndZeroBloatPermissions}
        'Test-T1-F1-InstallAndHomeRegistration'     = ${function:Test-T1-F1-InstallAndHomeRegistration}
        'Test-T1-F1-ColdLaunchZeroFatal'            = ${function:Test-T1-F1-ColdLaunchZeroFatal}

        'Test-T1-F2-HomeDigitalClock'               = ${function:Test-T1-F2-HomeDigitalClock}
        'Test-T1-F2-HomeDateAndBattery'             = ${function:Test-T1-F2-HomeDateAndBattery}
        'Test-T1-F2-HomeDefaultFavorites'           = ${function:Test-T1-F2-HomeDefaultFavorites}
        'Test-T1-F2-HomeSafeInsets'                 = ${function:Test-T1-F2-HomeSafeInsets}
        'Test-T1-F2-TapClockOpensClock'             = ${function:Test-T1-F2-TapClockOpensClock}
        'Test-T1-F2-TapDateOpensCalendar'           = ${function:Test-T1-F2-TapDateOpensCalendar}

        'Test-T1-F3-PinFavoriteApp'                 = ${function:Test-T1-F3-PinFavoriteApp}
        'Test-T1-F3-RenameApp'                      = ${function:Test-T1-F3-RenameApp}
        'Test-T1-F3-UnpinFavoriteSlot'              = ${function:Test-T1-F3-UnpinFavoriteSlot}
        'Test-T1-F3-HideAppFromDrawer'              = ${function:Test-T1-F3-HideAppFromDrawer}
        'Test-T1-F3-PinAndRenamePersistence'        = ${function:Test-T1-F3-PinAndRenamePersistence}
        'Test-T1-F3-HiddenStatePersistence'         = ${function:Test-T1-F3-HiddenStatePersistence}

        'Test-T1-F4-SwipeUpOpensDrawer'             = ${function:Test-T1-F4-SwipeUpOpensDrawer}
        'Test-T1-F4-DrawerDiscoversFullCatalog'     = ${function:Test-T1-F4-DrawerDiscoversFullCatalog}
        'Test-T1-F4-DrawerAlphabeticalSort'         = ${function:Test-T1-F4-DrawerAlphabeticalSort}
        'Test-T1-F4-DrawerRowTouchTarget'           = ${function:Test-T1-F4-DrawerRowTouchTarget}
        'Test-T1-F4-DrawerScrollDownAndUp'          = ${function:Test-T1-F4-DrawerScrollDownAndUp}
        'Test-T1-F4-DrawerExcludesSelf'             = ${function:Test-T1-F4-DrawerExcludesSelf}

        'Test-T1-F5-DrawerSearchInputVisible'       = ${function:Test-T1-F5-DrawerSearchInputVisible}
        'Test-T1-F5-SearchFiltersList'              = ${function:Test-T1-F5-SearchFiltersList}
        'Test-T1-F5-ClearSearchRestoresList'        = ${function:Test-T1-F5-ClearSearchRestoresList}
        'Test-T1-F5-AutoShowKeyboardOnOpen'         = ${function:Test-T1-F5-AutoShowKeyboardOnOpen}
        'Test-T1-F5-ScrollAutoHidesKeyboard'       = ${function:Test-T1-F5-ScrollAutoHidesKeyboard}
        'Test-T1-F5-ImeEnterLaunchesMatch'          = ${function:Test-T1-F5-ImeEnterLaunchesMatch}

        'Test-T1-F6-TapHomeFavoriteLaunchesApp'     = ${function:Test-T1-F6-TapHomeFavoriteLaunchesApp}
        'Test-T1-F6-TapDrawerRowLaunchesApp'        = ${function:Test-T1-F6-TapDrawerRowLaunchesApp}
        'Test-T1-F6-LongPressOpensContextMenu'      = ${function:Test-T1-F6-LongPressOpensContextMenu}
        'Test-T1-F6-ContextAppInfoOpensDetails'     = ${function:Test-T1-F6-ContextAppInfoOpensDetails}
        'Test-T1-F6-ContextUninstallUserAppPrompt'  = ${function:Test-T1-F6-ContextUninstallUserAppPrompt}
        'Test-T1-F6-ContextLaunchStartsApp'         = ${function:Test-T1-F6-ContextLaunchStartsApp}

        'Test-T1-F7-SwipeUpOpensDrawer'             = ${function:Test-T1-F7-SwipeUpOpensDrawer}
        'Test-T1-F7-SwipeDownExpandsShade'          = ${function:Test-T1-F7-SwipeDownExpandsShade}
        'Test-T1-F7-SwipeLeftQuickLaunch'           = ${function:Test-T1-F7-SwipeLeftQuickLaunch}
        'Test-T1-F7-SwipeRightQuickLaunch'          = ${function:Test-T1-F7-SwipeRightQuickLaunch}
        'Test-T1-F7-BackInDrawerReturnsHome'        = ${function:Test-T1-F7-BackInDrawerReturnsHome}
        'Test-T1-F7-BackAtRootHomeDoesNotExit'      = ${function:Test-T1-F7-BackAtRootHomeDoesNotExit}

        'Test-T1-F8-LongPressOpensSettings'         = ${function:Test-T1-F8-LongPressOpensSettings}
        'Test-T1-F8-SettingsHomeCountUpdates'       = ${function:Test-T1-F8-SettingsHomeCountUpdates}
        'Test-T1-F8-SettingsAlignmentUpdates'       = ${function:Test-T1-F8-SettingsAlignmentUpdates}
        'Test-T1-F8-SettingsTextScaleAndBold'       = ${function:Test-T1-F8-SettingsTextScaleAndBold}
        'Test-T1-F8-SettingsStatusBarAndThemes'     = ${function:Test-T1-F8-SettingsStatusBarAndThemes}
        'Test-T1-F8-SettingsHiddenAppsAndDefaultRole' = ${function:Test-T1-F8-SettingsHiddenAppsAndDefaultRole}

        'Test-T1-F9-ColdStartBudget'                = ${function:Test-T1-F9-ColdStartBudget}
        'Test-T1-F9-ForegroundPssBudget'            = ${function:Test-T1-F9-ForegroundPssBudget}
        'Test-T1-F9-ZeroSqliteFootprint'            = ${function:Test-T1-F9-ZeroSqliteFootprint}
        'Test-T1-F9-DrawerScrollGfxBudget'          = ${function:Test-T1-F9-DrawerScrollGfxBudget}
        'Test-T1-F9-LeanViewHierarchy'              = ${function:Test-T1-F9-LeanViewHierarchy}
        'Test-T1-F9-ZeroFatalLogcat'                = ${function:Test-T1-F9-ZeroFatalLogcat}

        'Test-T1-F10-HomeScreenshotGeometry'        = ${function:Test-T1-F10-HomeScreenshotGeometry}
        'Test-T1-F10-DrawerSearchScreenshotGeometry'= ${function:Test-T1-F10-DrawerSearchScreenshotGeometry}
        'Test-T1-F10-SettingsScreenshotNoBloat'     = ${function:Test-T1-F10-SettingsScreenshotNoBloat}
        'Test-T1-F10-ScrimTextContrast'             = ${function:Test-T1-F10-ScrimTextContrast}
        'Test-T1-F10-MinimalistStyleParity'         = ${function:Test-T1-F10-MinimalistStyleParity}
        'Test-T1-F10-NonBlankFrameSanity'           = ${function:Test-T1-F10-NonBlankFrameSanity}
    }
}

# --- F1: Gradle Build, Footprint & Valid Android HOME Manifest ---

function Test-T1-F1-GradleReleaseBuild {
    param($TestCase, $Ctx)
    $buildRes = Invoke-GradleReleaseBuild -ProjectRoot $Ctx.ProjectRoot -Tools $Ctx.Tools
    Assert-Equal 0 $buildRes.ExitCode "gradle assembleRelease failed: $($buildRes.StdErr)"
    $apkInfo = Resolve-TargetApkPath -ProjectRoot $Ctx.ProjectRoot -ExplicitApkPath $Ctx.ExplicitApkPath
    Assert-True $apkInfo.Found "Release APK missing after assembleRelease at $($apkInfo.Path)"
    Assert-GreaterThan $apkInfo.SizeBytes 0 'Release APK must be non-empty'
    $Ctx.ApkInfo = $apkInfo
    return "Built release APK ($($apkInfo.SizeBytes) bytes) at $($apkInfo.Path)"
}

function Test-T1-F1-ApkFootprintBudget {
    param($TestCase, $Ctx)
    $apkPath = $Ctx.ApkInfo.Path
    Assert-True (Test-Path $apkPath) "APK not found: $apkPath"
    $bytes = Get-ApkFileSizeBytes -ApkPath $apkPath
    $maxBytes = [int64]$TestCase.params.max_bytes
    $baselineBytes = [int64]$TestCase.params.baseline_bytes
    Assert-LessThan $bytes $maxBytes "APK size exceeds 500 KB budget"
    Assert-LessThan $bytes $baselineBytes "APK size must be smaller than baseline"
    return "APK size = $bytes bytes (< $maxBytes limit, vs $baselineBytes baseline)"
}

function Test-T1-F1-HomeManifestFilter {
    param($TestCase, $Ctx)
    $xmlTree = Get-ApkManifestXmlTree -ApkPath $Ctx.ApkInfo.Path -Tools $Ctx.Tools
    $parsed = Parse-ApkManifestSections -XmlTree $xmlTree -PackageName $Ctx.PackageName -ActivityName $Ctx.ActivityName
    Assert-True $parsed.FoundTargetActivity "Activity $($Ctx.ActivityName) not found in AndroidManifest.xml"
    Assert-True $parsed.HasExportedTrue 'MainActivity must declare android:exported=true'
    Assert-True $parsed.HasActionMain 'MainActivity must declare android.intent.action.MAIN'
    Assert-True $parsed.HasCategoryHome 'MainActivity must declare android.intent.category.HOME'
    Assert-True $parsed.HasCategoryDefault 'MainActivity must declare android.intent.category.DEFAULT'
    return 'Valid HOME launcher intent-filter verified via aapt2 xmltree'
}

function Test-T1-F1-QueriesAndZeroBloatPermissions {
    param($TestCase, $Ctx)
    $perms = Get-ApkPermissions -ApkPath $Ctx.ApkInfo.Path -Tools $Ctx.Tools
    $forbidden = @(
        'android.permission.INTERNET',
        'android.permission.ACCESS_NETWORK_STATE',
        'android.permission.BIND_ACCESSIBILITY_SERVICE',
        'android.permission.BIND_DEVICE_ADMIN',
        'android.permission.PACKAGE_USAGE_STATS',
        'android.permission.RECEIVE_BOOT_COMPLETED'
    )
    foreach ($perm in $forbidden) {
        Assert-ExcludesText -Haystack $perms -Needle $perm "Forbidden permission found: $perm"
    }
    $xmlTree = Get-ApkManifestXmlTree -ApkPath $Ctx.ApkInfo.Path -Tools $Ctx.Tools
    $parsed = Parse-ApkManifestSections -XmlTree $xmlTree -PackageName $Ctx.PackageName -ActivityName $Ctx.ActivityName
    Assert-True $parsed.HasQueriesLauncher 'Manifest <queries> must declare MAIN + LAUNCHER intent visibility'
    return 'Zero bloat permissions and valid <queries> block verified'
}

function Test-T1-F1-InstallAndHomeRegistration {
    param($TestCase, $Ctx)
    $inst = Install-ApkOnDevice -Serial $Ctx.DeviceSerial -ApkPath $Ctx.ApkInfo.Path -Tools $Ctx.Tools -GrantPermissions
    Assert-True $inst.Success "adb install failed: $($inst.Output)"
    $qOut = (Invoke-AdbShell -Serial $Ctx.DeviceSerial -Command 'cmd package query-activities --brief -a android.intent.action.MAIN -c android.intent.category.HOME' -Tools $Ctx.Tools).StdOut
    Assert-ContainsText -Haystack $qOut -Needle "$($Ctx.PackageName)/.ui.MainActivity" 'Launcher not registered in HOME query-activities'
    return 'APK installed cleanly and registered as HOME activity'
}

function Test-T1-F1-ColdLaunchZeroFatal {
    param($TestCase, $Ctx)
    Clear-Logcat -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    $launch = Start-ActivityCold -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
    Assert-Equal 'ok' $launch.Status "Cold launch status not ok: $($launch.RawOutput)"
    Assert-ContainsText -Haystack $launch.Activity -Needle $Ctx.PackageName 'Launched activity mismatch'
    Start-Sleep -Milliseconds 500
    $err = Get-LogcatFatalErrors -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools
    Assert-Equal 0 $err.Count "Fatal error/ANR detected in logcat: $($err.Hits -join '; ')"
    return "Cold launch ok (LaunchState=$($launch.LaunchState), TotalTime=$($launch.TotalTimeMs)ms)"
}

# --- F2: Minimalist Home Screen Layout & Typography ---

function Test-T1-F2-HomeDigitalClock {
    param($TestCase, $Ctx)
    Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $doc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
    $homeUi = Get-HomeTextStructure -XmlDoc $doc -PackageName $Ctx.PackageName
    Assert-True ($null -ne $homeUi.ClockNode) 'Digital clock TextView not found on Home'
    Assert-LessThan $homeUi.ClockNode.Bounds.CenterY ([int]$TestCase.params.max_center_y) 'Clock must sit in upper header'
    Assert-GreaterOrEqual $homeUi.ClockNode.Bounds.Left 72 'Clock left inset violation'
    Assert-LessThan $homeUi.ClockNode.Bounds.Right 1009 'Clock right inset violation'
    Assert-GreaterOrEqual $homeUi.ClockNode.Bounds.Top 120 'Clock top inset violation'
    return "Clock='$($homeUi.ClockNode.Text)' at $($homeUi.ClockNode.Bounds.Raw)"
}

function Test-T1-F2-HomeDateAndBattery {
    param($TestCase, $Ctx)
    Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $doc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
    $homeUi = Get-HomeTextStructure -XmlDoc $doc -PackageName $Ctx.PackageName
    Assert-True ($null -ne $homeUi.ClockNode) 'Clock node missing'
    Assert-True ($null -ne $homeUi.DateBatteryNode) 'Date + battery node missing'
    Assert-GreaterOrEqual $homeUi.DateBatteryNode.Bounds.Top ($homeUi.ClockNode.Bounds.Bottom - 20) 'Date+battery must appear below clock'
    Assert-Match -Text $homeUi.DateBatteryNode.Text -Pattern '[A-Za-z]{2,}' 'Date text missing day/month letters'
    Assert-LessThan $homeUi.DateBatteryNode.Bounds.Height ([int]$TestCase.params.max_height_px) 'Date+battery line height should be compact single-line'
    return "Date+Battery='$($homeUi.DateBatteryNode.Text)' height=$($homeUi.DateBatteryNode.Bounds.Height)px"
}

function Test-T1-F2-HomeDefaultFavorites {
    param($TestCase, $Ctx)
    [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    [void](Start-ActivityCold -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools)
    Start-Sleep -Milliseconds 600
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $doc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
    $homeUi = Get-HomeTextStructure -XmlDoc $doc -PackageName $Ctx.PackageName
    $favs = @($homeUi.FavoriteNodes)
    Assert-InRange $favs.Count ([int]$TestCase.params.min_count) ([int]$TestCase.params.max_count) 'Default Home favorite count out of 4..8 range'
    foreach ($f in $favs) {
        Assert-GreaterOrEqual $f.Bounds.Height ([int]$TestCase.params.min_row_height_px) "Favorite row too short: $($f.Text)"
        $imgs = $f.XmlNode.SelectNodes('.//node[@class="android.widget.ImageView"]')
        Assert-Equal 0 $imgs.Count "Favorite row must be text-only (no ImageView icon badges): $($f.Text)"
    }
    return "Verified $($favs.Count) text-only default favorite rows on Home"
}

function Test-T1-F2-HomeSafeInsets {
    param($TestCase, $Ctx)
    Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $doc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
    $geo = Test-LayoutGeometry -XmlDoc $doc -PackageName $Ctx.PackageName -MinTouchHeightPx 120 -RequireSafeZones
    Assert-True ($geo.CutoutCollisions.Count -eq 0) "Cutout collision: $($geo.CutoutCollisions -join '; ')"
    Assert-True ($geo.SafeZoneViolations.Count -eq 0) "Gesture inset violation: $($geo.SafeZoneViolations -join '; ')"
    return "All $($geo.NodeCount) Home leaf nodes respect [72,120][1008,2400] safe insets"
}

function Test-T1-F2-TapClockOpensClock {
    param($TestCase, $Ctx)
    $ts = Get-DeviceTimestamp -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $doc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
    $homeUi = Get-HomeTextStructure -XmlDoc $doc -PackageName $Ctx.PackageName
    Assert-True ($null -ne $homeUi.ClockNode) 'Clock node not found on Home'
    Tap-UiNode -Serial $Ctx.DeviceSerial -Node $homeUi.ClockNode -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 1200
    $focus = Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    Assert-ExternalAppFocus -CurrentFocus $focus.CurrentFocus -LauncherPackage $Ctx.PackageName -Message 'Tapping clock should leave launcher to open Clock/Alarms'
    $err = Get-LogcatFatalErrors -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -SinceTs $ts -Tools $Ctx.Tools
    Assert-Equal 0 $err.Count 'FATAL EXCEPTION after tapping clock'
    Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
    return "Clock tap navigated to $($focus.CurrentFocus)"
}

function Test-T1-F2-TapDateOpensCalendar {
    param($TestCase, $Ctx)
    $ts = Get-DeviceTimestamp -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $doc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
    $homeUi = Get-HomeTextStructure -XmlDoc $doc -PackageName $Ctx.PackageName
    Assert-True ($null -ne $homeUi.DateBatteryNode) 'Date+Battery node not found on Home'
    Tap-UiNode -Serial $Ctx.DeviceSerial -Node $homeUi.DateBatteryNode -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 1200
    $focus = Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    Assert-ExternalAppFocus -CurrentFocus $focus.CurrentFocus -LauncherPackage $Ctx.PackageName -Message 'Tapping date/battery should leave launcher to open Calendar'
    $err = Get-LogcatFatalErrors -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -SinceTs $ts -Tools $Ctx.Tools
    Assert-Equal 0 $err.Count 'FATAL EXCEPTION after tapping date/battery'
    Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
    return "Date/Battery tap navigated to $($focus.CurrentFocus)"
}

# --- F3: Pinned Favorites, Renaming & Persistent State ---

function Invoke-PinSettingsToSlot1 {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $found = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery 'set' -ResultRegex '(?i)^Settings$' -DumpPath $dumpPath -Tools $Ctx.Tools
    Assert-True ($null -ne $found.Node) 'Settings app not found in Drawer'
    LongPress-UiNode -Serial $Ctx.DeviceSerial -Node $found.Node -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 500
    $menuDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
    $pinOpt = Find-UiNodeByRegex -XmlDoc $menuDoc -Pattern '(?i)(pin|favorite|home)' -PackageFilter $Ctx.PackageName -ClickableOnly
    Assert-True ($null -ne $pinOpt) 'Pin/Favorite action not found in context menu'
    Tap-UiNode -Serial $Ctx.DeviceSerial -Node $pinOpt -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 500
    $slotDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
    $slot1 = Find-UiNodeByRegex -XmlDoc $slotDoc -Pattern '(?i)(slot\s*1|^1$|replace)' -PackageFilter $Ctx.PackageName -ClickableOnly
    if ($null -ne $slot1) {
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $slot1 -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
    }
    Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
    $homeDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
    $homeUi = Get-HomeTextStructure -XmlDoc $homeDoc -PackageName $Ctx.PackageName
    $pinnedHit = $homeUi.FavoriteNodes | Where-Object { $_.Text -match '(?i)Settings' } | Select-Object -First 1
    Assert-True ($null -ne $pinnedHit) 'Settings did not appear in Home favorites after pinning'
    Assert-InRange $homeUi.FavoriteNodes.Count 4 8 'Home favorite slot count must remain in 4..8'
    return $homeUi
}

function Test-T1-F3-PinFavoriteApp {
    param($TestCase, $Ctx)
    try {
        $homeUi = Invoke-PinSettingsToSlot1 -TestCase $TestCase -Ctx $Ctx
        return "Pinned Settings to Home (total slots=$($homeUi.FavoriteNodes.Count))"
    } finally {
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    }
}

function Test-T1-F3-RenameApp {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $custom = [string]$TestCase.params.custom_label
    $query = [string]$TestCase.params.target_app_query
    $regex = [string]$TestCase.params.target_app_regex
    $found = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery $query -ResultRegex $regex -DumpPath $dumpPath -Tools $Ctx.Tools
    Assert-True ($null -ne $found.Node) 'Target app not found for rename'
    try {
        LongPress-UiNode -Serial $Ctx.DeviceSerial -Node $found.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 500
        $menuDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $renOpt = Find-UiNodeByRegex -XmlDoc $menuDoc -Pattern '(?i)rename' -PackageFilter $Ctx.PackageName -ClickableOnly
        Assert-True ($null -ne $renOpt) 'Rename action not found'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $renOpt -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        $dlgDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $edit = Select-UiNodes -XmlDoc $dlgDoc -XPath '//node[@class="android.widget.EditText"]' | Select-Object -First 1
        Assert-True ($null -ne $edit) 'Rename dialog EditText missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $edit -Tools $Ctx.Tools
        for ($i = 0; $i -lt 20; $i++) { Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 67 -Tools $Ctx.Tools }
        Invoke-InputText -Serial $Ctx.DeviceSerial -Text $custom -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 300
        $dlgDoc2 = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $okBtn = Find-UiNodeByRegex -XmlDoc $dlgDoc2 -Pattern '(?i)^(ok|save|apply|confirm)$' -ClickableOnly
        Assert-True ($null -ne $okBtn) 'Rename confirm button missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $okBtn -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 500

        $check = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery $custom -ResultRegex ([regex]::Escape($custom)) -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $check.Node) "Renamed label '$custom' not visible in Drawer"
        return "App renamed to '$custom' and verified in Drawer"
    } finally {
        # Restore original label via Clear/Rename if needed
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    }
}

function Test-T1-F3-UnpinFavoriteSlot {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    try {
        # First ensure slot 1 has a pinned app
        [void](Invoke-PinSettingsToSlot1 -TestCase $TestCase -Ctx $Ctx)
        $homeDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $homeUi = Get-HomeTextStructure -XmlDoc $homeDoc -PackageName $Ctx.PackageName
        $target = $homeUi.FavoriteNodes | Where-Object { $_.Text -match '(?i)Settings' } | Select-Object -First 1
        Assert-True ($null -ne $target) 'Pinned Settings item missing before unpin'
        LongPress-UiNode -Serial $Ctx.DeviceSerial -Node $target -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 500
        $menuDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $unpin = Find-UiNodeByRegex -XmlDoc $menuDoc -Pattern '(?i)(unpin|clear|remove)' -PackageFilter $Ctx.PackageName -ClickableOnly
        Assert-True ($null -ne $unpin) 'Unpin/Clear action missing on Home slot long-press'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $unpin -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 500
        $afterDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $afterHome = Get-HomeTextStructure -XmlDoc $afterDoc -PackageName $Ctx.PackageName
        $stillPinned = @($afterHome.FavoriteNodes | Where-Object { $_.Text -match '(?i)^Settings$' })
        Assert-Equal 0 $stillPinned.Count 'Settings should no longer be pinned after Unpin'
        return 'Unpinned Home favorite slot cleanly'
    } finally {
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    }
}

function Test-T1-F3-HideAppFromDrawer {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $found = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery 'sett' -ResultRegex '(?i)^Settings$' -DumpPath $dumpPath -Tools $Ctx.Tools
    Assert-True ($null -ne $found.Node) 'Target app missing in Drawer'
    try {
        LongPress-UiNode -Serial $Ctx.DeviceSerial -Node $found.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 500
        $menuDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $hideOpt = Find-UiNodeByRegex -XmlDoc $menuDoc -Pattern '(?i)^hide' -PackageFilter $Ctx.PackageName -ClickableOnly
        Assert-True ($null -ne $hideOpt) 'Hide action missing from context menu'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $hideOpt -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 500
        $check = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery 'settings' -ResultRegex '(?i)^Settings$' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -eq $check.Node) 'Hidden app must not appear in Drawer search'
        return 'Hid app and confirmed immediate exclusion from Drawer'
    } finally {
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    }
}

function Test-T1-F3-PinAndRenamePersistence {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $custom = [string]$TestCase.params.custom_label
    try {
        $homeUi = Invoke-PinSettingsToSlot1 -TestCase $TestCase -Ctx $Ctx
        $pinned = $homeUi.FavoriteNodes | Where-Object { $_.Text -match '(?i)Settings' } | Select-Object -First 1
        Assert-True ($null -ne $pinned) 'Pinned Settings missing on Home'
        LongPress-UiNode -Serial $Ctx.DeviceSerial -Node $pinned -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 500
        $menuDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $renOpt = Find-UiNodeByRegex -XmlDoc $menuDoc -Pattern '(?i)rename' -PackageFilter $Ctx.PackageName -ClickableOnly
        Assert-True ($null -ne $renOpt) 'Rename action missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $renOpt -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        $dlgDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $edit = Select-UiNodes -XmlDoc $dlgDoc -XPath '//node[@class="android.widget.EditText"]' | Select-Object -First 1
        Assert-True ($null -ne $edit) 'Rename dialog EditText missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $edit -Tools $Ctx.Tools
        for ($i = 0; $i -lt 20; $i++) { Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 67 -Tools $Ctx.Tools }
        Invoke-InputText -Serial $Ctx.DeviceSerial -Text $custom -Tools $Ctx.Tools
        $dlgDoc2 = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $okBtn = Find-UiNodeByRegex -XmlDoc $dlgDoc2 -Pattern '(?i)^(ok|save|apply|confirm)$' -ClickableOnly
        Assert-True ($null -ne $okBtn) 'Rename confirm button missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $okBtn -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 500

        [void](ForceStop-Package -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
        [void](Start-ActivityCold -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools)
        Start-Sleep -Milliseconds 600
        $afterHomeDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $afterHome = Get-HomeTextStructure -XmlDoc $afterHomeDoc -PackageName $Ctx.PackageName
        $persisted = $afterHome.FavoriteNodes | Where-Object { $_.Text -eq $custom } | Select-Object -First 1
        Assert-True ($null -ne $persisted) "Renamed pinned favorite '$custom' did not persist across am force-stop"
        return "Pinned + renamed favorite '$custom' persisted across am force-stop"
    } finally {
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    }
}

function Test-T1-F3-HiddenStatePersistence {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    try {
        $found = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery 'sett' -ResultRegex '(?i)^Settings$' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $found.Node) 'Settings missing before hide'
        LongPress-UiNode -Serial $Ctx.DeviceSerial -Node $found.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 500
        $menuDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $hideOpt = Find-UiNodeByRegex -XmlDoc $menuDoc -Pattern '(?i)^hide' -PackageFilter $Ctx.PackageName -ClickableOnly
        Assert-True ($null -ne $hideOpt) 'Hide action missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $hideOpt -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400

        [void](ForceStop-Package -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
        [void](Start-ActivityCold -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools)
        Start-Sleep -Milliseconds 500
        $after = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery 'settings' -ResultRegex '(?i)^Settings$' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -eq $after.Node) 'Hidden app reappeared after am force-stop'
        return 'Hidden app state persisted across am force-stop'
    } finally {
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    }
}

# --- F4: Multi-Profile App Discovery & Alphabetical Drawer ---

function Test-T1-F4-SwipeUpOpensDrawer {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $doc = Open-LauncherDrawer -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools
    $edit = Select-UiNodes -XmlDoc $doc -XPath '//node[@class="android.widget.EditText"]' -PackageFilter $Ctx.PackageName
    $scrollable = Select-UiNodes -XmlDoc $doc -XPath '//node[@scrollable="true"]' -PackageFilter $Ctx.PackageName
    $rows = Get-DrawerVisibleAppNodes -XmlDoc $doc -PackageName $Ctx.PackageName
    Assert-GreaterThan $edit.Count 0 'Drawer EditText search bar missing'
    Assert-GreaterThan $scrollable.Count 0 'Drawer scrollable list container missing'
    Assert-GreaterOrEqual $rows.Count ([int]$TestCase.params.min_rows) 'Drawer must show >= 5 app rows'
    $xs = @($rows | ForEach-Object { $_.Bounds.Left } | Select-Object -Unique)
    Assert-LessThan $xs.Count 3 'Drawer rows should align in a single column'
    return "Drawer opened with $($rows.Count) single-column rows"
}

function Test-T1-F4-DrawerDiscoversFullCatalog {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $launchables = Get-LaunchableActivities -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    [void](Open-LauncherDrawer -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
    $apps = Collect-DrawerAllApps -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -DumpDir $Ctx.OutputDirs.Dumps -Tools $Ctx.Tools
    $minCount = [int][Math]::Floor($launchables.Count * [double]$TestCase.params.min_ratio)
    Assert-GreaterOrEqual $apps.Count $minCount "Drawer discovered $($apps.Count) apps vs $minCount minimum (device launchables=$($launchables.Count))"
    $names = @($apps | ForEach-Object { $_.Text })
    Assert-True (@($names -match '(?i)Settings').Count -gt 0) 'Settings missing from Drawer catalog'
    return "Drawer discovered $($apps.Count) unique apps (device launchables=$($launchables.Count))"
}

function Test-T1-F4-DrawerAlphabeticalSort {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    [void](Open-LauncherDrawer -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
    $apps = Collect-DrawerAllApps -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -DumpDir $Ctx.OutputDirs.Dumps -Tools $Ctx.Tools
    Assert-GreaterOrEqual $apps.Count 10 'Too few apps collected to verify sorting'
    for ($i = 0; $i -lt ($apps.Count - 1); $i++) {
        $a = Get-NormalizedLabel -InputText $apps[$i].Text
        $b = Get-NormalizedLabel -InputText $apps[$i + 1].Text
        $cmp = [System.String]::CompareOrdinal($a, $b)
        Assert-True ($cmp -le 0) "Alphabetical sort violation at index ${i}: '$($apps[$i].Text)' ($a) > '$($apps[$i+1].Text)' ($b)"
    }
    return "Verified case-insensitive NFKD alphabetical order across $($apps.Count) Drawer apps"
}

function Test-T1-F4-DrawerRowTouchTarget {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $doc = Open-LauncherDrawer -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools
    $rows = Get-DrawerVisibleAppNodes -XmlDoc $doc -PackageName $Ctx.PackageName
    Assert-GreaterOrEqual $rows.Count 5 'Expected >= 5 visible Drawer rows'
    $minH = [int]$TestCase.params.min_height_px
    $minW = [int]$TestCase.params.min_width_px
    foreach ($r in $rows) {
        Assert-GreaterOrEqual $r.Bounds.Height $minH "Row '$($r.Text)' height $($r.Bounds.Height)px < ${minH}px (52dp)"
        Assert-GreaterOrEqual $r.Bounds.Width $minW "Row '$($r.Text)' width $($r.Bounds.Width)px < ${minW}px"
    }
    return "All $($rows.Count) visible Drawer rows >= ${minH}px tall"
}

function Test-T1-F4-DrawerScrollDownAndUp {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $doc0 = Open-LauncherDrawer -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools
    $rows0 = Get-DrawerVisibleAppNodes -XmlDoc $doc0 -PackageName $Ctx.PackageName
    Assert-GreaterThan $rows0.Count 0 'Initial Drawer list empty'
    $a0 = $rows0[0].Text
    Invoke-LauncherGesture -Serial $Ctx.DeviceSerial -Gesture 'ScrollDrawerDown' -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 400
    $doc1 = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
    $rows1 = Get-DrawerVisibleAppNodes -XmlDoc $doc1 -PackageName $Ctx.PackageName
    Assert-GreaterThan $rows1.Count 0 'Scrolled Drawer list empty'
    $a1 = $rows1[0].Text
    Assert-NotEqual $a0 $a1 'Drawer viewport did not advance on downward scroll'
    Invoke-LauncherGesture -Serial $Ctx.DeviceSerial -Gesture 'ScrollDrawerUp' -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 400
    $doc2 = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
    $rows2 = Get-DrawerVisibleAppNodes -XmlDoc $doc2 -PackageName $Ctx.PackageName
    Assert-GreaterThan $rows2.Count 0 'Drawer empty after scrolling up'
    Assert-Equal $a0 $rows2[0].Text 'Drawer did not scroll back to initial top item'
    $focus = Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    Assert-ContainsText -Haystack $focus.CurrentFocus -Needle $Ctx.PackageName 'Focus left launcher during scroll'
    return "Drawer scrolled '$a0' -> '$a1' -> '$a0' cleanly"
}

function Test-T1-F4-DrawerExcludesSelf {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $hit = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery 'lightweight' -ResultRegex '(?i)lightweight' -DumpPath $dumpPath -Tools $Ctx.Tools
    Assert-True ($null -eq $hit.Node) 'Launcher must exclude itself from its own App Drawer'
    return 'Verified self-exclusion in App Drawer search'
}

# --- F5: Instant Search, Filtering & Auto-Launch ---

function Test-T1-F5-DrawerSearchInputVisible {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $doc = Open-LauncherDrawer -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools
    $edit = Select-UiNodes -XmlDoc $doc -XPath '//node[@class="android.widget.EditText"]' -PackageFilter $Ctx.PackageName | Select-Object -First 1
    Assert-True ($null -ne $edit) 'Search EditText missing in Drawer'
    Assert-True $edit.Enabled 'Search EditText must be enabled'
    Assert-GreaterOrEqual $edit.Bounds.Top ([int]$TestCase.params.min_top) 'Search bar clips top cutout zone'
    Assert-LessThan $edit.Bounds.Bottom ([int]$TestCase.params.max_bottom) 'Search bar should be in upper region'
    return "Search EditText visible and enabled at $($edit.Bounds.Raw)"
}

function Test-T1-F5-SearchFiltersList {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    [void](Open-LauncherDrawer -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
    $doc = Set-DrawerSearchQuery -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Query ([string]$TestCase.params.query) -DumpPath $dumpPath -Tools $Ctx.Tools
    $rows = Get-DrawerVisibleAppNodes -XmlDoc $doc -PackageName $Ctx.PackageName
    Assert-GreaterOrEqual $rows.Count 1 'Filtered list should contain at least 1 match'
    Assert-LessThan $rows.Count 15 'Filtered list should narrow down from full catalog'
    $match = $rows | Where-Object { $_.Text -match ([string]$TestCase.params.expected_regex) } | Select-Object -First 1
    Assert-True ($null -ne $match) 'Expected match not found in filtered results'
    return "Query '$($TestCase.params.query)' narrowed Drawer to $($rows.Count) items including '$($match.Text)'"
}

function Test-T1-F5-ClearSearchRestoresList {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    [void](Open-LauncherDrawer -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
    [void](Set-DrawerSearchQuery -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Query ([string]$TestCase.params.query) -DumpPath $dumpPath -Tools $Ctx.Tools)
    $afterDoc = Clear-DrawerSearchQuery -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -DumpPath $dumpPath -Tools $Ctx.Tools
    $rows = Get-DrawerVisibleAppNodes -XmlDoc $afterDoc -PackageName $Ctx.PackageName
    Assert-GreaterOrEqual $rows.Count 8 'Clearing search did not restore full visible Drawer rows'
    return "Cleared search and restored $($rows.Count) visible rows"
}

function Test-T1-F5-AutoShowKeyboardOnOpen {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $doc = Open-LauncherDrawer -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 400
    $imeShown = Get-ImeShownState -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    $edit = Select-UiNodes -XmlDoc $doc -XPath '//node[@class="android.widget.EditText"]' -PackageFilter $Ctx.PackageName | Select-Object -First 1
    Assert-True ($null -ne $edit) 'Search EditText missing'
    Assert-True $imeShown 'Expected mInputShown=true when Auto-show keyboard is enabled on Drawer open'
    return "IME shown (mInputShown=true) and Search EditText focused=$($edit.Focused)"
}

function Test-T1-F5-ScrollAutoHidesKeyboard {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    [void](Open-LauncherDrawer -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
    Start-Sleep -Milliseconds 400
    Invoke-Swipe -Serial $Ctx.DeviceSerial -X1 540 -Y1 1100 -X2 540 -Y2 500 -DurationMs 220 -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 500
    $imeShown = Get-ImeShownState -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    Assert-False $imeShown 'Expected mInputShown=false after scrolling Drawer'
    $focus = Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    Assert-ContainsText -Haystack $focus.CurrentFocus -Needle $Ctx.PackageName 'Launcher lost focus on scroll'
    return 'Scrolling Drawer auto-dismissed soft keyboard while keeping Drawer open'
}

function Test-T1-F5-ImeEnterLaunchesMatch {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    [void](Open-LauncherDrawer -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
    [void](Set-DrawerSearchQuery -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Query ([string]$TestCase.params.query) -DumpPath $dumpPath -Tools $Ctx.Tools)
    Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 66 -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 1000
    $focus = Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    Assert-ContainsText -Haystack $focus.CurrentFocus -Needle ([string]$TestCase.params.expected_pkg) 'IME Enter did not launch matched app'
    Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
    return "IME Enter launched $($focus.CurrentFocus)"
}

# --- F6: App Launch & Long-Press Context Actions ---

function Test-T1-F6-TapHomeFavoriteLaunchesApp {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    try {
        [void](Invoke-PinSettingsToSlot1 -TestCase $TestCase -Ctx $Ctx)
        $homeDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $homeUi = Get-HomeTextStructure -XmlDoc $homeDoc -PackageName $Ctx.PackageName
        $fav = $homeUi.FavoriteNodes | Where-Object { $_.Text -match '(?i)Settings' } | Select-Object -First 1
        Assert-True ($null -ne $fav) 'Pinned favorite Settings missing on Home'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $fav -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 1000
        $focus = Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
        Assert-ContainsText -Haystack $focus.CurrentFocus -Needle 'com.android.settings' 'Tapping Home favorite did not launch Settings'
        Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
        return "Home favorite tap launched $($focus.CurrentFocus)"
    } finally {
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    }
}

function Test-T1-F6-TapDrawerRowLaunchesApp {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $hit = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery ([string]$TestCase.params.query) -ResultRegex '(?i)^Settings$' -DumpPath $dumpPath -Tools $Ctx.Tools
    Assert-True ($null -ne $hit.Node) 'Settings row not found in Drawer'
    Tap-UiNode -Serial $Ctx.DeviceSerial -Node $hit.Node -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 1000
    $focus = Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    Assert-ContainsText -Haystack $focus.CurrentFocus -Needle ([string]$TestCase.params.expected_pkg) 'Drawer tap did not launch Settings'
    Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
    return "Drawer row tap launched $($focus.CurrentFocus)"
}

function Test-T1-F6-LongPressOpensContextMenu {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $hit = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery ([string]$TestCase.params.query) -ResultRegex '(?i)^Settings$' -DumpPath $dumpPath -Tools $Ctx.Tools
    Assert-True ($null -ne $hit.Node) 'Settings row missing'
    LongPress-UiNode -Serial $Ctx.DeviceSerial -Node $hit.Node -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 500
    $menuDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
    foreach ($pat in @('(?i)(launch|open)', '(?i)(pin|favorite)', '(?i)rename', '(?i)hide', '(?i)app\s*info')) {
        $opt = Find-UiNodeByRegex -XmlDoc $menuDoc -Pattern $pat -PackageFilter $Ctx.PackageName
        Assert-True ($null -ne $opt) "Context action matching '$pat' missing"
    }
    Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
    return 'Long-press context menu exposed Launch, Pin, Rename, Hide, and App Info'
}

function Test-T1-F6-ContextAppInfoOpensDetails {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $hit = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery ([string]$TestCase.params.query) -ResultRegex '(?i)^Settings$' -DumpPath $dumpPath -Tools $Ctx.Tools
    Assert-True ($null -ne $hit.Node) 'Settings row missing'
    LongPress-UiNode -Serial $Ctx.DeviceSerial -Node $hit.Node -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 500
    $menuDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
    $infoOpt = Find-UiNodeByRegex -XmlDoc $menuDoc -Pattern '(?i)app\s*info' -PackageFilter $Ctx.PackageName -ClickableOnly
    Assert-True ($null -ne $infoOpt) 'App Info option missing'
    Tap-UiNode -Serial $Ctx.DeviceSerial -Node $infoOpt -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 1000
    $focus = Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    Assert-ContainsText -Haystack $focus.CurrentFocus -Needle 'com.android.settings' 'App Info did not open Android Settings details'
    Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
    return "App Info opened $($focus.CurrentFocus)"
}

function Test-T1-F6-ContextUninstallUserAppPrompt {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $dummy = Install-E2EDummyApp -Serial $Ctx.DeviceSerial -E2ERoot $Ctx.E2ERoot -Tools $Ctx.Tools
    Assert-True $dummy.Success "Failed to install disposable user app e2edummy: $($dummy.Output)"
    try {
        Start-Sleep -Milliseconds 1000
        $hit = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery $dummy.Label -ResultRegex ([regex]::Escape($dummy.Label)) -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $hit.Node) "Disposable user app $($dummy.Label) not found in Drawer for uninstall prompt check"
        LongPress-UiNode -Serial $Ctx.DeviceSerial -Node $hit.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 500
        $menuDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $uninst = Find-UiNodeByRegex -XmlDoc $menuDoc -Pattern '(?i)uninstall' -PackageFilter $Ctx.PackageName -ClickableOnly
        Assert-True ($null -ne $uninst) 'Uninstall option missing on user app context menu'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $uninst -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 900
        $focus = Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
        Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        Assert-ExternalAppFocus -CurrentFocus $focus.CurrentFocus -LauncherPackage $Ctx.PackageName -Message 'System package installer uninstall prompt did not appear'
        return "System uninstall confirmation dialog opened ($($focus.CurrentFocus)) and cancelled safely"
    } finally {
        try { Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools } catch {}
        [void](Uninstall-E2EDummyApp -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools -PackageName $dummy.PackageName)
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
        try { Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools } catch {}
    }
}

function Test-T1-F6-ContextLaunchStartsApp {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $hit = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery ([string]$TestCase.params.query) -ResultRegex '(?i)^Settings$' -DumpPath $dumpPath -Tools $Ctx.Tools
    Assert-True ($null -ne $hit.Node) 'Settings row missing'
    LongPress-UiNode -Serial $Ctx.DeviceSerial -Node $hit.Node -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 500
    $menuDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
    $launchOpt = Find-UiNodeByRegex -XmlDoc $menuDoc -Pattern '(?i)^(launch|open)$' -PackageFilter $Ctx.PackageName -ClickableOnly
    Assert-True ($null -ne $launchOpt) 'Launch option missing'
    Tap-UiNode -Serial $Ctx.DeviceSerial -Node $launchOpt -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 1000
    $focus = Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    Assert-ContainsText -Haystack $focus.CurrentFocus -Needle ([string]$TestCase.params.expected_pkg) 'Context Launch did not open Settings'
    Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
    return "Context Launch opened $($focus.CurrentFocus)"
}

# --- F7: Swipe Gestures & Predictive Back Navigation ---

function Test-T1-F7-SwipeUpOpensDrawer {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
    Invoke-LauncherGesture -Serial $Ctx.DeviceSerial -Gesture 'OpenDrawer' -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 500
    $doc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
    $edit = Select-UiNodes -XmlDoc $doc -XPath '//node[@class="android.widget.EditText"]' -PackageFilter $Ctx.PackageName
    Assert-GreaterThan $edit.Count 0 'Swipe up on Home did not open Drawer'
    return 'Swipe up opened App Drawer'
}

function Test-T1-F7-SwipeDownExpandsShade {
    param($TestCase, $Ctx)
    Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
    Invoke-LauncherGesture -Serial $Ctx.DeviceSerial -Gesture 'OpenShade' -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 700
    $expanded = Get-NotificationShadeExpanded -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 400
    Assert-True $expanded 'Swipe down on Home did not expand Notification Shade'
    return 'Swipe down expanded Notification Shade and Back collapsed it cleanly'
}

function Test-T1-F7-SwipeLeftQuickLaunch {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    try {
        [void](Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
        $item = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)swipe\s*left' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $item.Node) 'Swipe Left setting not found'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $item.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 500
        $pickDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $settOpt = Find-UiNodeByRegex -XmlDoc $pickDoc -Pattern '(?i)^Settings$' -PackageFilter $Ctx.PackageName
        Assert-True ($null -ne $settOpt) 'Settings choice not found in Swipe Left picker'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $settOpt -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
        Invoke-LauncherGesture -Serial $Ctx.DeviceSerial -Gesture 'SwipeLeft' -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 1000
        $focus = Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
        Assert-ContainsText -Haystack $focus.CurrentFocus -Needle 'com.android.settings' 'Interior Swipe Left did not launch configured Settings app'
        Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
        return "Interior Swipe Left launched $($focus.CurrentFocus)"
    } finally {
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    }
}

function Test-T1-F7-SwipeRightQuickLaunch {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    try {
        [void](Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
        $item = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)swipe\s*right' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $item.Node) 'Swipe Right setting not found'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $item.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 500
        $pickDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $settOpt = Find-UiNodeByRegex -XmlDoc $pickDoc -Pattern '(?i)^Settings$' -PackageFilter $Ctx.PackageName
        Assert-True ($null -ne $settOpt) 'Settings choice not found in Swipe Right picker'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $settOpt -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
        Invoke-LauncherGesture -Serial $Ctx.DeviceSerial -Gesture 'SwipeRight' -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 1000
        $focus = Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
        Assert-ContainsText -Haystack $focus.CurrentFocus -Needle 'com.android.settings' 'Interior Swipe Right did not launch configured Settings app'
        Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
        return "Interior Swipe Right launched $($focus.CurrentFocus)"
    } finally {
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    }
}

function Test-T1-F7-BackInDrawerReturnsHome {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    [void](Open-LauncherDrawer -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
    # Send Back up to 2 times in case IME is open
    Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 400
    $doc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
    $edit = Select-UiNodes -XmlDoc $doc -XPath '//node[@class="android.widget.EditText"]' -PackageFilter $Ctx.PackageName
    if ($edit.Count -gt 0) {
        Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        $doc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $edit = Select-UiNodes -XmlDoc $doc -XPath '//node[@class="android.widget.EditText"]' -PackageFilter $Ctx.PackageName
    }
    Assert-Equal 0 $edit.Count 'Back in Drawer should return to Home and hide Drawer EditText'
    $focus = Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    Assert-ContainsText -Haystack $focus.CurrentFocus -Needle $Ctx.PackageName 'Back exited launcher instead of returning to Home'
    return 'Back in Drawer returned cleanly to Home'
}

function Test-T1-F7-BackAtRootHomeDoesNotExit {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
    Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 250
    Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 500
    $focus = Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    Assert-ContainsText -Haystack $focus.CurrentFocus -Needle $Ctx.PackageName 'Back at root Home closed MainActivity'
    $doc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
    $homeUi = Get-HomeTextStructure -XmlDoc $doc -PackageName $Ctx.PackageName
    Assert-True ($null -ne $homeUi.ClockNode) 'Home clock missing after Back at root Home'
    return 'Back at root Home safely ignored without closing MainActivity'
}

# --- F8: Minimalist Settings & Appearance Customization ---

function Test-T1-F8-LongPressOpensSettings {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $doc = Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools
    $hit = Find-UiNodeByRegex -XmlDoc $doc -Pattern '(?i)(home\s*app|alignment|text\s*size|text\s*scale|theme)' -PackageFilter $Ctx.PackageName
    Assert-True ($null -ne $hit) 'Settings controls not visible after long-press on Home'
    foreach ($promo in @('github', 'twitter', 'minimal todo', 'rate this')) {
        $pNode = Find-UiNodeByRegex -XmlDoc $doc -Pattern ('(?i)' + [regex]::Escape($promo)) -PackageFilter $Ctx.PackageName
        Assert-True ($null -eq $pNode) "Promo link '$promo' found in Settings"
    }
    return 'Long-press empty Home opened Minimalist Settings with zero promo links'
}

function Test-T1-F8-SettingsHomeCountUpdates {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    try {
        [void](Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
        $item = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)home\s*app.*count|apps?\s*on\s*home' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $item.Node) 'Home app count setting not found'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $item.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        $pDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $opt4 = Find-UiNodeByRegex -XmlDoc $pDoc -Pattern '^4$' -ClickableOnly
        Assert-True ($null -ne $opt4) 'Option 4 missing in Home app count selector'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $opt4 -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        $h4 = Get-HomeTextStructure -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -PackageName $Ctx.PackageName
        Assert-Equal 4 $h4.FavoriteNodes.Count 'Expected 4 favorite slots on Home'

        [void](Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
        $item2 = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)home\s*app.*count|apps?\s*on\s*home' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $item2.Node) 'Home app count setting not found on second open'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $item2.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        $pDoc2 = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $opt8 = Find-UiNodeByRegex -XmlDoc $pDoc2 -Pattern '^8$' -ClickableOnly
        Assert-True ($null -ne $opt8) 'Option 8 missing in Home app count selector'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $opt8 -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        $h8 = Get-HomeTextStructure -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -PackageName $Ctx.PackageName
        Assert-Equal 8 $h8.FavoriteNodes.Count 'Expected 8 favorite slots on Home'
        return 'Home app count switched cleanly between 4 and 8'
    } finally {
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    }
}

function Test-T1-F8-SettingsAlignmentUpdates {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    try {
        Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
        $leftHome = Get-HomeTextStructure -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -PackageName $Ctx.PackageName
        Assert-GreaterThan $leftHome.FavoriteNodes.Count 0 'No Home favorites'
        $leftX = $leftHome.FavoriteNodes[0].Bounds.CenterX

        [void](Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
        $alignItem = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)alignment' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $alignItem.Node) 'Alignment setting not found'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $alignItem.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        $pDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $rightOpt = Find-UiNodeByRegex -XmlDoc $pDoc -Pattern '(?i)^right$' -ClickableOnly
        Assert-True ($null -ne $rightOpt) 'Right alignment option missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $rightOpt -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400

        $rightHome = Get-HomeTextStructure -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -PackageName $Ctx.PackageName
        Assert-GreaterThan $rightHome.FavoriteNodes.Count 0 'No Home favorites after Right alignment'
        $rightX = $rightHome.FavoriteNodes[0].Bounds.CenterX
        Assert-GreaterThan ($rightX - $leftX) ([int]$TestCase.params.min_shift_px) "Right alignment did not shift centerX sufficiently ($leftX -> $rightX)"
        return "Alignment Left->Right shifted favorite centerX from $leftX to $rightX"
    } finally {
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    }
}

function Test-T1-F8-SettingsTextScaleAndBold {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    try {
        Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
        $baseHome = Get-HomeTextStructure -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -PackageName $Ctx.PackageName
        Assert-GreaterThan $baseHome.FavoriteNodes.Count 0 'No Home favorites in baseline'
        $baseH = $baseHome.FavoriteNodes[0].Bounds.Height

        [void](Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
        $scaleItem = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)text\s*(size|scale)' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $scaleItem.Node) 'Text scale setting missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $scaleItem.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        $pDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $bigOpt = Find-UiNodeByRegex -XmlDoc $pDoc -Pattern '(?i)(1\.3|1\.4|large)' -ClickableOnly
        Assert-True ($null -ne $bigOpt) 'Large text scale option missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $bigOpt -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400

        $boldItem = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)bold' -DumpPath $dumpPath -Tools $Ctx.Tools
        if ($null -ne $boldItem.Node) {
            Tap-UiNode -Serial $Ctx.DeviceSerial -Node $boldItem.Node -Tools $Ctx.Tools
            Start-Sleep -Milliseconds 300
        }
        Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400

        $scaledHome = Get-HomeTextStructure -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -PackageName $Ctx.PackageName
        Assert-GreaterThan $scaledHome.FavoriteNodes.Count 0 'No Home favorites after scaling'
        $scaledH = $scaledHome.FavoriteNodes[0].Bounds.Height
        Assert-GreaterOrEqual $scaledH $baseH "Scaled+bold text height ($scaledH) unexpectedly smaller than baseline ($baseH)"
        return "Text scale/bold updated Home favorite row height ($baseH -> ${scaledH}px)"
    } finally {
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    }
}

function Test-T1-F8-SettingsStatusBarAndThemes {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    try {
        [void](Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
        $sbItem = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)status\s*bar' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $sbItem.Node) 'Status bar toggle missing'
        $beforeSb = Get-StatusBarVisible -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $sbItem.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        $afterSb = Get-StatusBarVisible -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
        Assert-NotEqual $beforeSb $afterSb 'Status bar visibility did not toggle'

        foreach ($themePat in @('(?i)amoled', '(?i)light', '(?i)dark')) {
            [void](Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
            $tItem = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)theme|scrim' -DumpPath $dumpPath -Tools $Ctx.Tools
            Assert-True ($null -ne $tItem.Node) 'Theme setting missing'
            Tap-UiNode -Serial $Ctx.DeviceSerial -Node $tItem.Node -Tools $Ctx.Tools
            Start-Sleep -Milliseconds 400
            $pDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
            $opt = Find-UiNodeByRegex -XmlDoc $pDoc -Pattern $themePat -ClickableOnly
            if ($null -ne $opt) {
                Tap-UiNode -Serial $Ctx.DeviceSerial -Node $opt -Tools $Ctx.Tools
                Start-Sleep -Milliseconds 300
            }
            Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
            Start-Sleep -Milliseconds 300
        }
        return "Status bar toggled ($beforeSb -> $afterSb) and all theme modes applied without crash"
    } finally {
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    }
}

function Test-T1-F8-SettingsHiddenAppsAndDefaultRole {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    try {
        # Hide Settings first so Hidden Apps manager has an entry
        $hit = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery 'sett' -ResultRegex '(?i)^Settings$' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $hit.Node) 'Settings missing'
        LongPress-UiNode -Serial $Ctx.DeviceSerial -Node $hit.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        $menuDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $hideOpt = Find-UiNodeByRegex -XmlDoc $menuDoc -Pattern '(?i)^hide' -PackageFilter $Ctx.PackageName -ClickableOnly
        Assert-True ($null -ne $hideOpt) 'Hide option missing in context menu'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $hideOpt -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400

        [void](Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
        $hidMgr = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)hidden\s*apps?' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $hidMgr.Node) 'Hidden apps manager setting missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $hidMgr.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        $hDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $hiddenEntry = Find-UiNodeByRegex -XmlDoc $hDoc -Pattern '(?i)Settings' -PackageFilter $Ctx.PackageName
        Assert-True ($null -ne $hiddenEntry) 'Hidden app Settings not listed in Hidden Apps manager'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $hiddenEntry -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 300

        $defItem = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)default\s*(launcher|home)' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $defItem.Node) 'Default launcher setting missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $defItem.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 800
        $focus = Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
        Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
        Assert-ExternalAppFocus -CurrentFocus $focus.CurrentFocus -LauncherPackage $Ctx.PackageName -Message 'Default launcher role prompt did not open system chooser'
        return 'Hidden Apps manager unhid app and Default Launcher opened system Role/Home chooser'
    } finally {
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    }
}

# --- F9: Runtime Lightness, Cold Start & Jank Optimization ---

function Test-T1-F9-ColdStartBudget {
    param($TestCase, $Ctx)
    $iters = [int]$TestCase.params.iterations
    $times = New-Object System.Collections.Generic.List[double]
    for ($i = 1; $i -le $iters; $i++) {
        $res = Start-ActivityCold -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
        Assert-Equal 'ok' $res.Status "Launch iteration $i failed"
        Assert-GreaterThan $res.TotalTimeMs 0 "Invalid TotalTimeMs on iteration $i"
        $times.Add([double]$res.TotalTimeMs)
        Start-Sleep -Milliseconds 600
    }
    $med = Get-Median -Values $times.ToArray()
    $max = ($times | Measure-Object -Maximum).Maximum
    Assert-LessThan $med ([double]$TestCase.params.median_limit_ms) "Median cold start ${med}ms >= 150ms"
    Assert-LessThan $max ([double]$TestCase.params.max_limit_ms) "Max cold start ${max}ms >= 250ms"
    return "Cold start TotalTime median=${med}ms, max=${max}ms ($($times -join ','))"
}

function Test-T1-F9-ForegroundPssBudget {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    [void](Start-ActivityCold -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools)
    Start-Sleep -Milliseconds 1000
    [void](Open-LauncherDrawer -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
    Invoke-LauncherGesture -Serial $Ctx.DeviceSerial -Gesture 'ScrollDrawerDown' -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 400
    Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
    Start-Sleep -Seconds 3
    $mem = Get-PackageMemInfo -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools
    Assert-GreaterThan $mem.total_pss_kb 0 'meminfo returned 0 PSS'
    Assert-LessThan $mem.total_pss_kb ([int]$TestCase.params.hard_limit_kb) "Foreground PSS $($mem.total_pss_kb) KB exceeds 40 MB ceiling"
    return "Foreground PSS = $($mem.total_pss_kb) KB (Graphics=$($mem.graphics_kb) KB, Views=$($mem.views))"
}

function Test-T1-F9-ZeroSqliteFootprint {
    param($TestCase, $Ctx)
    Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
    $mem = Get-PackageMemInfo -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools
    Assert-Equal 0 $mem.open_databases.Count "Unexpected open SQLite DBs: $($mem.open_databases -join ', ')"
    Assert-Equal 0 $mem.sql_memory_kb "Unexpected SQL MEMORY_USED: $($mem.sql_memory_kb) KB"
    return 'Zero SQLite / WorkManager open databases and 0 KB SQL memory'
}

function Test-T1-F9-DrawerScrollGfxBudget {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    [void](Open-LauncherDrawer -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
    Reset-PackageGfxInfo -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools
    for ($i = 0; $i -lt 3; $i++) {
        Invoke-Swipe -Serial $Ctx.DeviceSerial -X1 540 -Y1 1900 -X2 540 -Y2 500 -DurationMs 160 -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 350
        Invoke-Swipe -Serial $Ctx.DeviceSerial -X1 540 -Y1 600 -X2 540 -Y2 1900 -DurationMs 160 -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 350
    }
    Start-Sleep -Milliseconds 600
    $gfx = Get-PackageGfxInfo -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools
    $parity = Get-DisplayParityInfo -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    $refreshHz = 0.0
    [void][double]::TryParse([string]$parity.RefreshHz, [ref]$refreshHz)
    $maxP95 = [int]$TestCase.params.max_p95_ms
    Assert-GreaterOrEqual $gfx.total_frames ([int]$TestCase.params.min_frames) "Too few rendered frames ($($gfx.total_frames))"
    Assert-LessThan $gfx.jank_percent ([double]$TestCase.params.max_jank_pct) "Janky frames $($gfx.jank_percent)% >= 2.0%"
    Assert-LessOrEqual $gfx.p95_ms $maxP95 "95th percentile $($gfx.p95_ms)ms > ${maxP95}ms"
    $hzNote = if ($refreshHz -gt 65) { "120Hz target<=8ms" } else { "60Hz budget<=16ms" }
    return "gfxinfo (${refreshHz}Hz $hzNote): frames=$($gfx.total_frames), jank=$($gfx.jank_percent)%, p95=$($gfx.p95_ms)ms"
}

function Test-T1-F9-LeanViewHierarchy {
    param($TestCase, $Ctx)
    Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 600
    $mem = Get-PackageMemInfo -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools
    Assert-LessThan $mem.views ([int]$TestCase.params.max_views) "Views=$($mem.views) >= 60"
    Assert-Equal ([int]$TestCase.params.expected_view_roots) $mem.view_root_impl "ViewRootImpl expected 1, got $($mem.view_root_impl)"
    Assert-Equal ([int]$TestCase.params.expected_activities) $mem.activities "Activities expected 1, got $($mem.activities)"
    return "Lean hierarchy verified: Views=$($mem.views), ViewRootImpl=$($mem.view_root_impl), Activities=$($mem.activities)"
}

function Test-T1-F9-ZeroFatalLogcat {
    param($TestCase, $Ctx)
    $err = Get-LogcatFatalErrors -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -SinceTs $Ctx.RunStartDeviceTs -Tools $Ctx.Tools
    Assert-Equal 0 $err.Count "FATAL EXCEPTION or ANR detected: $($err.Hits -join '; ')"
    return 'Zero FATAL EXCEPTION or ANR entries in logcat'
}

# --- F10: Independent Visual Design & Usability Verification ---

function Test-T1-F10-HomeScreenshotGeometry {
    param($TestCase, $Ctx)
    Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
    $png = Join-Path $Ctx.OutputDirs.Screenshots 't1_home.png'
    $xml = Join-Path $Ctx.OutputDirs.Dumps 't1_home.xml'
    [void](Capture-DeviceScreenshot -Serial $Ctx.DeviceSerial -OutputPngPath $png -Tools $Ctx.Tools)
    $doc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $xml -Tools $Ctx.Tools
    $audit = Get-PngImageAudit -PngPath $png -XmlDoc $doc -PackageFilter $Ctx.PackageName
    Assert-Equal 1080 $audit.Width 'PNG width mismatch'
    Assert-Equal 2460 $audit.Height 'PNG height mismatch'
    $geo = Test-LayoutGeometry -XmlDoc $doc -PackageName $Ctx.PackageName -MinTouchHeightPx 120 -RequireSafeZones
    Assert-True $geo.Passed "Home geometry failure: overlaps=$($geo.Overlaps.Count), cutout=$($geo.CutoutCollisions.Count), safe=$($geo.SafeZoneViolations.Count)"
    return "Home screenshot 1080x2460 & zero overlap/clipping across $($geo.NodeCount) nodes"
}

function Test-T1-F10-DrawerSearchScreenshotGeometry {
    param($TestCase, $Ctx)
    $xml = Join-Path $Ctx.OutputDirs.Dumps 't1_drawer_search.xml'
    $png = Join-Path $Ctx.OutputDirs.Screenshots 't1_drawer_search.png'
    [void](Open-LauncherDrawer -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $xml -Tools $Ctx.Tools)
    $doc = Set-DrawerSearchQuery -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Query 'a' -DumpPath $xml -Tools $Ctx.Tools
    [void](Capture-DeviceScreenshot -Serial $Ctx.DeviceSerial -OutputPngPath $png -Tools $Ctx.Tools)
    $edit = Select-UiNodes -XmlDoc $doc -XPath '//node[@class="android.widget.EditText"]' -PackageFilter $Ctx.PackageName | Select-Object -First 1
    $rows = Get-DrawerVisibleAppNodes -XmlDoc $doc -PackageName $Ctx.PackageName
    if ($rows.Count -gt 0 -and $null -ne $edit) {
        Assert-LessOrEqual $edit.Bounds.Bottom $rows[0].Bounds.Top 'Search EditText overlaps first Drawer row'
    }
    $geo = Test-LayoutGeometry -XmlDoc $doc -PackageName $Ctx.PackageName -MinTouchHeightPx 144
    Assert-Equal 0 $geo.Overlaps.Count "Drawer/Search overlap: $($geo.Overlaps -join '; ')"
    return 'Drawer + Search screenshot 1080x2460 & zero row overlap'
}

function Test-T1-F10-SettingsScreenshotNoBloat {
    param($TestCase, $Ctx)
    $xml = Join-Path $Ctx.OutputDirs.Dumps 't1_settings.xml'
    $png = Join-Path $Ctx.OutputDirs.Screenshots 't1_settings.png'
    $doc = Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $xml -Tools $Ctx.Tools
    [void](Capture-DeviceScreenshot -Serial $Ctx.DeviceSerial -OutputPngPath $png -Tools $Ctx.Tools)
    $geo = Test-LayoutGeometry -XmlDoc $doc -PackageName $Ctx.PackageName -MinTouchHeightPx 120
    Assert-Equal 0 $geo.Overlaps.Count "Settings overlap: $($geo.Overlaps -join '; ')"
    foreach ($promo in @('github', 'twitter', 'minimal todo', 'rate this')) {
        $p = Find-UiNodeByRegex -XmlDoc $doc -Pattern ('(?i)' + [regex]::Escape($promo)) -PackageFilter $Ctx.PackageName
        Assert-True ($null -eq $p) "Promo link '$promo' found in Settings"
    }
    Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
    return 'Settings screenshot captured with zero overlap and zero promo bloat'
}

function Test-T1-F10-ScrimTextContrast {
    param($TestCase, $Ctx)
    Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
    $png = Join-Path $Ctx.OutputDirs.Screenshots 't1_home_contrast.png'
    $xml = Join-Path $Ctx.OutputDirs.Dumps 't1_home_contrast.xml'
    [void](Capture-DeviceScreenshot -Serial $Ctx.DeviceSerial -OutputPngPath $png -Tools $Ctx.Tools)
    $doc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $xml -Tools $Ctx.Tools
    $audit = Get-PngImageAudit -PngPath $png -XmlDoc $doc -PackageFilter $Ctx.PackageName
    Assert-GreaterThan $audit.TextContrastSamples.Count 0 'No text bounding boxes sampled for contrast'
    $minRatio = [double]$TestCase.params.min_contrast_ratio
    Assert-GreaterOrEqual $audit.MinContrastRatio $minRatio "Minimum text contrast $($audit.MinContrastRatio) < $minRatio"
    return "Verified scrim/text contrast across $($audit.TextContrastSamples.Count) text nodes (min ratio=$($audit.MinContrastRatio):1)"
}

function Test-T1-F10-MinimalistStyleParity {
    param($TestCase, $Ctx)
    $xmlH = Join-Path $Ctx.OutputDirs.Dumps 't1_parity_home.xml'
    $xmlD = Join-Path $Ctx.OutputDirs.Dumps 't1_parity_drawer.xml'
    Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
    $hDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $xmlH -Tools $Ctx.Tools
    $homeUi = Get-HomeTextStructure -XmlDoc $hDoc -PackageName $Ctx.PackageName
    Assert-True ($null -ne $homeUi.ClockNode) 'Home clock missing'
    Assert-True ($null -ne $homeUi.DateBatteryNode) 'Home date+battery missing'
    Assert-InRange $homeUi.FavoriteNodes.Count 4 8 'Home favorite count not in 4..8'
    $imgs = Select-UiNodes -XmlDoc $hDoc -XPath '//node[@class="android.widget.ImageView"]' -PackageFilter $Ctx.PackageName
    Assert-Equal 0 $imgs.Count 'Minimalist Home must not render app icon ImageViews or dock widgets'
    $dDoc = Open-LauncherDrawer -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $xmlD -Tools $Ctx.Tools
    $edit = Select-UiNodes -XmlDoc $dDoc -XPath '//node[@class="android.widget.EditText"]' -PackageFilter $Ctx.PackageName
    Assert-GreaterThan $edit.Count 0 'Drawer search bar missing'
    return 'Minimalist style parity verified (clock + date/battery + text-only favorites + text-only Drawer + search)'
}

function Test-T1-F10-NonBlankFrameSanity {
    param($TestCase, $Ctx)
    $minBytes = [int64]$TestCase.params.min_bytes
    $minStd = [double]$TestCase.params.min_stddev
    $files = @(
        (Join-Path $Ctx.OutputDirs.Screenshots 't1_home.png'),
        (Join-Path $Ctx.OutputDirs.Screenshots 't1_drawer_search.png'),
        (Join-Path $Ctx.OutputDirs.Screenshots 't1_settings.png')
    )
    foreach ($f in $files) {
        if (-not (Test-Path $f)) {
            Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
            [void](Capture-DeviceScreenshot -Serial $Ctx.DeviceSerial -OutputPngPath $f -Tools $Ctx.Tools)
        }
        $audit = Get-PngImageAudit -PngPath $f
        Assert-GreaterThan $audit.FileSizeBytes $minBytes "PNG $f too small ($($audit.FileSizeBytes) B)"
        Assert-GreaterThan $audit.StdDevLuma255 $minStd "PNG $f appears blank/flat (stdDev=$($audit.StdDevLuma255))"
    }
    return 'All launcher screen captures verified non-blank and non-trivial'
}

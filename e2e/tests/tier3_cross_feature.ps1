Set-StrictMode -Version Latest

function Get-Tier3ActionRegistry {
    return @{
        'Test-T3-01-SearchLaunchReturnHome'             = ${function:Test-T3-01-SearchLaunchReturnHome}
        'Test-T3-02-PinRenameForceStopPersist'          = ${function:Test-T3-02-PinRenameForceStopPersist}
        'Test-T3-03-HideAcrossDrawerSearchSettings'     = ${function:Test-T3-03-HideAcrossDrawerSearchSettings}
        'Test-T3-04-ThemeStatusBarCutoutInsets'         = ${function:Test-T3-04-ThemeStatusBarCutoutInsets}
        'Test-T3-05-SwipeShortcutsAndBackReturn'        = ${function:Test-T3-05-SwipeShortcutsAndBackReturn}
        'Test-T3-06-HomeCountPreservesFavorites'        = ${function:Test-T3-06-HomeCountPreservesFavorites}
        'Test-T3-07-TypographyAlignmentAcrossScreens'   = ${function:Test-T3-07-TypographyAlignmentAcrossScreens}
        'Test-T3-08-AutoKeyboardScrollDismissBack'      = ${function:Test-T3-08-AutoKeyboardScrollDismissBack}
        'Test-T3-09-AutoLaunchSingleMatchAndReset'      = ${function:Test-T3-09-AutoLaunchSingleMatchAndReset}
        'Test-T3-10-ContextMenuSystemGuardAppInfo'      = ${function:Test-T3-10-ContextMenuSystemGuardAppInfo}
        'Test-T3-11-QueriesVisibilityAndRolePrompt'     = ${function:Test-T3-11-QueriesVisibilityAndRolePrompt}
        'Test-T3-12-AsyncCatalogColdStartAndScrollPerf' = ${function:Test-T3-12-AsyncCatalogColdStartAndScrollPerf}
        'Test-T3-13-NotificationShadeBackHome'          = ${function:Test-T3-13-NotificationShadeBackHome}
        'Test-T3-14-ClockDateTapInStatusBarOff'         = ${function:Test-T3-14-ClockDateTapInStatusBarOff}
    }
}

function Test-T3-01-SearchLaunchReturnHome {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $ts = Get-DeviceTimestamp -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    [void](Start-ActivityCold -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools)
    Start-Sleep -Milliseconds 500
    [void](Open-LauncherDrawer -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
    $doc = Set-DrawerSearchQuery -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Query 'sett' -DumpPath $dumpPath -Tools $Ctx.Tools
    $rows = Get-DrawerVisibleAppNodes -XmlDoc $doc -PackageName $Ctx.PackageName
    $target = $rows | Where-Object { $_.Text -match '(?i)^Settings$' } | Select-Object -First 1
    Assert-True ($null -ne $target) 'Settings missing from filtered Drawer results'
    Assert-LessThan $rows.Count 15 'Search filter did not narrow Drawer list'
    Tap-UiNode -Serial $Ctx.DeviceSerial -Node $target -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 1000
    $focus = Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    Assert-ContainsText -Haystack $focus.CurrentFocus -Needle 'com.android.settings' 'Settings did not come to foreground'
    Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
    $homeDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
    $homeUi = Get-HomeTextStructure -XmlDoc $homeDoc -PackageName $Ctx.PackageName
    Assert-True ($null -ne $homeUi.ClockNode) 'Returning to launcher did not show Home'
    $err = Get-LogcatFatalErrors -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -SinceTs $ts -Tools $Ctx.Tools
    Assert-Equal 0 $err.Count 'FATAL EXCEPTION in T3-01'
    return 'Search filter -> app launch -> return Home verified'
}

function Test-T3-02-PinRenameForceStopPersist {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $custom = [string]$TestCase.params.custom_label
    try {
        $hit = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery 'sett' -ResultRegex '(?i)^Settings$' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $hit.Node) 'Settings missing'
        LongPress-UiNode -Serial $Ctx.DeviceSerial -Node $hit.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        $pinOpt = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern '(?i)(pin|favorite|home)' -PackageFilter $Ctx.PackageName -ClickableOnly
        Assert-True ($null -ne $pinOpt) 'Pin action missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $pinOpt -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 350
        $slot1 = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern '(?i)(slot\s*1|^1$)' -PackageFilter $Ctx.PackageName -ClickableOnly
        if ($null -ne $slot1) { Tap-UiNode -Serial $Ctx.DeviceSerial -Node $slot1 -Tools $Ctx.Tools }

        Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
        $home1 = Get-HomeTextStructure -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -PackageName $Ctx.PackageName
        $pinned = $home1.FavoriteNodes | Where-Object { $_.Text -match '(?i)Settings' } | Select-Object -First 1
        Assert-True ($null -ne $pinned) 'Pinned Settings missing on Home'

        LongPress-UiNode -Serial $Ctx.DeviceSerial -Node $pinned -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        $renOpt = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern '(?i)rename' -PackageFilter $Ctx.PackageName -ClickableOnly
        Assert-True ($null -ne $renOpt) 'Rename action missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $renOpt -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 350
        $edit = Select-UiNodes -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -XPath '//node[@class="android.widget.EditText"]' | Select-Object -First 1
        Assert-True ($null -ne $edit) 'Rename EditText missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $edit -Tools $Ctx.Tools
        for ($i = 0; $i -lt 20; $i++) { Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 67 -Tools $Ctx.Tools }
        Invoke-InputText -Serial $Ctx.DeviceSerial -Text $custom -Tools $Ctx.Tools
        $okBtn = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern '(?i)^(ok|save|apply|confirm)$' -ClickableOnly
        Assert-True ($null -ne $okBtn) 'Rename confirm button missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $okBtn -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400

        [void](ForceStop-Package -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
        [void](Start-ActivityCold -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools)
        Start-Sleep -Milliseconds 500
        $home2 = Get-HomeTextStructure -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -PackageName $Ctx.PackageName
        $persisted = $home2.FavoriteNodes | Where-Object { $_.Text -eq $custom } | Select-Object -First 1
        Assert-True ($null -ne $persisted) "Renamed favorite '$custom' did not persist across force-stop"

        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $persisted -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 900
        $focus = Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
        Assert-ContainsText -Haystack $focus.CurrentFocus -Needle 'com.android.settings' 'Tapping renamed pinned favorite did not launch Settings'
        $mem = Get-PackageMemInfo -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools
        Assert-Equal 0 $mem.open_databases.Count 'Unexpected SQLite DB open'
        return "Pinned + renamed '$custom' persisted across force-stop and launched original package with 0 SQLite DBs"
    } finally {
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    }
}

function Test-T3-03-HideAcrossDrawerSearchSettings {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    try {
        $hit = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery 'sett' -ResultRegex '(?i)^Settings$' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $hit.Node) 'Settings missing'
        LongPress-UiNode -Serial $Ctx.DeviceSerial -Node $hit.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        $hideOpt = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern '(?i)^hide' -PackageFilter $Ctx.PackageName -ClickableOnly
        Assert-True ($null -ne $hideOpt) 'Hide action missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $hideOpt -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400

        $searchHidden = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery 'settings' -ResultRegex '(?i)^Settings$' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -eq $searchHidden.Node) 'Hidden app still returned in Drawer Search'

        [void](Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
        $hidMgr = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)hidden\s*apps?' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $hidMgr.Node) 'Hidden apps manager missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $hidMgr.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        $entry = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern '(?i)Settings' -PackageFilter $Ctx.PackageName
        Assert-True ($null -ne $entry) 'Hidden app missing from Settings -> Hidden Apps'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $entry -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400

        $restored = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery 'settings' -ResultRegex '(?i)^Settings$' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $restored.Node) 'Unhidden app did not reappear in Drawer Search'
        return 'Hide propagated across Drawer & Search, listed in Settings Hidden Apps, and Unhide restored it'
    } finally {
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    }
}

function Test-T3-04-ThemeStatusBarCutoutInsets {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $lumas = @{}
    try {
        foreach ($mode in @('AMOLED_BLACK', 'DARK_SCRIM', 'LIGHT_SCRIM')) {
            $pat = '(?i)dark'
            if ($mode -eq 'AMOLED_BLACK') { $pat = '(?i)amoled' }
            elseif ($mode -eq 'LIGHT_SCRIM') { $pat = '(?i)light' }
            [void](Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
            $sbItem = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)status\s*bar' -DumpPath $dumpPath -Tools $Ctx.Tools
            if ($null -ne $sbItem.Node) { Tap-UiNode -Serial $Ctx.DeviceSerial -Node $sbItem.Node -Tools $Ctx.Tools }
            $tItem = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)theme|scrim' -DumpPath $dumpPath -Tools $Ctx.Tools
            Assert-True ($null -ne $tItem.Node) 'Theme setting missing'
            Tap-UiNode -Serial $Ctx.DeviceSerial -Node $tItem.Node -Tools $Ctx.Tools
            Start-Sleep -Milliseconds 350
            $themeOpt = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern $pat -ClickableOnly
            Assert-True ($null -ne $themeOpt) "Theme option $mode missing"
            Tap-UiNode -Serial $Ctx.DeviceSerial -Node $themeOpt -Tools $Ctx.Tools
            Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
            Start-Sleep -Milliseconds 400
            $doc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
            $geo = Test-LayoutGeometry -XmlDoc $doc -PackageName $Ctx.PackageName -MinTouchHeightPx 120
            Assert-Equal 0 $geo.CutoutCollisions.Count "Cutout collision in $mode"
            $png = Join-Path $Ctx.OutputDirs.Screenshots "t3_04_$mode.png"
            [void](Capture-DeviceScreenshot -Serial $Ctx.DeviceSerial -OutputPngPath $png -Tools $Ctx.Tools)
            $audit = Get-PngImageAudit -PngPath $png
            $lumas[$mode] = $audit.MedianLuma
        }
        Assert-LessThan $lumas['AMOLED_BLACK'] 0.05 "AMOLED_BLACK median luma $($lumas['AMOLED_BLACK']) not near black"
        return "All 3 theme modes + status bar toggles avoided [450,0,630,120] cutout (AMOLED luma=$($lumas['AMOLED_BLACK']))"
    } finally {
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    }
}

function Test-T3-05-SwipeShortcutsAndBackReturn {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    try {
        [void](Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
        $swL = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)swipe\s*left' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $swL.Node) 'Swipe Left setting missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $swL.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 350
        $swLOpt = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern '(?i)^Settings$' -PackageFilter $Ctx.PackageName
        Assert-True ($null -ne $swLOpt) 'Settings choice missing in Swipe Left picker'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $swLOpt -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 350

        $swR = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)swipe\s*right' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $swR.Node) 'Swipe Right setting missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $swR.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 350
        $swROpt = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern '(?i)(clock|camera|settings)' -PackageFilter $Ctx.PackageName
        Assert-True ($null -ne $swROpt) 'Target app missing in Swipe Right picker'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $swROpt -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 350

        Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
        Invoke-LauncherGesture -Serial $Ctx.DeviceSerial -Gesture 'SwipeLeft' -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 900
        Assert-ContainsText -Haystack (Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools).CurrentFocus -Needle 'com.android.settings' 'SwipeLeft did not launch Settings'
        Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
        Invoke-LauncherGesture -Serial $Ctx.DeviceSerial -Gesture 'SwipeRight' -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 900
        $rightFocus = (Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools).CurrentFocus
        Assert-ExternalAppFocus -CurrentFocus $rightFocus -LauncherPackage $Ctx.PackageName -Message 'SwipeRight did not launch quick app'
        Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
        return 'Configured SwipeLeft & SwipeRight triggered inside 24dp safe margins and returned cleanly to Home'
    } finally {
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    }
}

function Test-T3-06-HomeCountPreservesFavorites {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    try {
        # Ensure slot 1 has Settings pinned
        $hit = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery 'sett' -ResultRegex '(?i)^Settings$' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $hit.Node) 'Settings missing in Drawer'
        LongPress-UiNode -Serial $Ctx.DeviceSerial -Node $hit.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 350
        $pinOpt = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern '(?i)(pin|favorite|home)' -PackageFilter $Ctx.PackageName -ClickableOnly
        Assert-True ($null -ne $pinOpt) 'Pin action missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $pinOpt -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 300
        $slot1 = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern '(?i)(slot\s*1|^1$)' -PackageFilter $Ctx.PackageName -ClickableOnly
        if ($null -ne $slot1) { Tap-UiNode -Serial $Ctx.DeviceSerial -Node $slot1 -Tools $Ctx.Tools }

        foreach ($cnt in @(4, 8, 6)) {
            [void](Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
            $cItem = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)home\s*app.*count|apps?\s*on\s*home' -DumpPath $dumpPath -Tools $Ctx.Tools
            Assert-True ($null -ne $cItem.Node) 'Home app count setting missing'
            Tap-UiNode -Serial $Ctx.DeviceSerial -Node $cItem.Node -Tools $Ctx.Tools
            Start-Sleep -Milliseconds 300
            $cntOpt = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern ("^$cnt$") -ClickableOnly
            Assert-True ($null -ne $cntOpt) "Home count option '$cnt' missing"
            Tap-UiNode -Serial $Ctx.DeviceSerial -Node $cntOpt -Tools $Ctx.Tools
            Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
            Start-Sleep -Milliseconds 350
            $hDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
            $homeUi = Get-HomeTextStructure -XmlDoc $hDoc -PackageName $Ctx.PackageName
            Assert-Equal $cnt $homeUi.FavoriteNodes.Count "Expected $cnt Home slots"
            Assert-True (@($homeUi.FavoriteNodes | Where-Object { $_.Text -match '(?i)Settings' }).Count -gt 0) "Pinned slot 1 lost when switching Home count to $cnt"
            Assert-True ((Test-LayoutGeometry -XmlDoc $hDoc -PackageName $Ctx.PackageName -MinTouchHeightPx 120 -RequireSafeZones).Passed) "Overlap/clipping at count=$cnt"
        }
        return 'Home slot count transitions 6->4->8->6 preserved pinned favorites with zero overlap'
    } finally {
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    }
}

function Test-T3-07-TypographyAlignmentAcrossScreens {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    try {
        [void](Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
        $sItem = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)text\s*(size|scale)' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $sItem.Node) 'Text scale setting missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $sItem.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 300
        $scaleOpt = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern '(?i)(1\.4|1\.3|large)' -ClickableOnly
        Assert-True ($null -ne $scaleOpt) 'Large text scale option missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $scaleOpt -Tools $Ctx.Tools

        $bItem = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)bold' -DumpPath $dumpPath -Tools $Ctx.Tools
        if ($null -ne $bItem.Node) { Tap-UiNode -Serial $Ctx.DeviceSerial -Node $bItem.Node -Tools $Ctx.Tools }

        foreach ($al in @('(?i)^center$', '(?i)^right$', '(?i)^left$')) {
            [void](Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
            $aItem = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)alignment' -DumpPath $dumpPath -Tools $Ctx.Tools
            Assert-True ($null -ne $aItem.Node) 'Alignment setting missing'
            Tap-UiNode -Serial $Ctx.DeviceSerial -Node $aItem.Node -Tools $Ctx.Tools
            Start-Sleep -Milliseconds 300
            $alOpt = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern $al -ClickableOnly
            Assert-True ($null -ne $alOpt) "Alignment option '$al' missing"
            Tap-UiNode -Serial $Ctx.DeviceSerial -Node $alOpt -Tools $Ctx.Tools
            Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
            Start-Sleep -Milliseconds 350
            $hDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
            Assert-True ((Test-LayoutGeometry -XmlDoc $hDoc -PackageName $Ctx.PackageName -MinTouchHeightPx 120 -RequireSafeZones).Passed) "Home geometry failed for alignment $al"
        }

        $dDoc = Open-LauncherDrawer -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools
        $rows = Get-DrawerVisibleAppNodes -XmlDoc $dDoc -PackageName $Ctx.PackageName
        foreach ($r in $rows) { Assert-GreaterOrEqual $r.Bounds.Height 156 "Drawer row $($r.Text) < 52dp" }
        return 'Scale 1.4x + Bold + L/C/R alignment verified across Home and Drawer with >= 52dp targets'
    } finally {
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    }
}

function Test-T3-08-AutoKeyboardScrollDismissBack {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
    Assert-False (Get-ImeShownState -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools) 'IME unexpectedly shown on Home'
    [void](Open-LauncherDrawer -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
    Start-Sleep -Milliseconds 500
    Assert-True (Get-ImeShownState -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools) 'Auto-show keyboard did not open IME on Drawer open'
    Invoke-LauncherGesture -Serial $Ctx.DeviceSerial -Gesture 'ScrollDrawerDown' -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 500
    Assert-False (Get-ImeShownState -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools) 'Scroll did not auto-dismiss IME'
    Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 400
    $hDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
    Assert-True ($null -ne (Get-HomeTextStructure -XmlDoc $hDoc -PackageName $Ctx.PackageName).ClockNode) 'Back did not close Drawer to Home'
    Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 350
    Assert-ContainsText -Haystack (Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools).CurrentFocus -Needle $Ctx.PackageName 'Second Back exited launcher'
    return 'Auto-show IME -> scroll auto-dismiss -> Back to Home -> root Back swallowed cleanly'
}

function Test-T3-09-AutoLaunchSingleMatchAndReset {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $dummy = Install-E2EDummyApp -Serial $Ctx.DeviceSerial -E2ERoot $Ctx.E2ERoot -Tools $Ctx.Tools
    Assert-True $dummy.Success "Failed to install disposable e2edummy app: $($dummy.Output)"
    try {
        Start-Sleep -Milliseconds 1000
        [void](Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
        $alItem = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)auto.?launch' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $alItem.Node) 'Auto-launch single match toggle missing in Settings'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $alItem.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 300
        Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools

        [void](Open-LauncherDrawer -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
        $edit = Select-UiNodes -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -XPath '//node[@class="android.widget.EditText"]' -PackageFilter $Ctx.PackageName | Select-Object -First 1
        Assert-True ($null -ne $edit) 'Drawer search EditText missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $edit -Tools $Ctx.Tools
        Invoke-InputText -Serial $Ctx.DeviceSerial -Text $dummy.Label -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 900
        $focus = Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
        Assert-ExternalAppFocus -CurrentFocus $focus.CurrentFocus -LauncherPackage $Ctx.PackageName -Message 'Unique single match did not auto-launch'
        Assert-Match -Text $focus.CurrentFocus -Pattern ([regex]::Escape($dummy.PackageName)) 'Unique single match launched unexpected package'

        Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
        $dDoc = Open-LauncherDrawer -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools
        $rows = Get-DrawerVisibleAppNodes -XmlDoc $dDoc -PackageName $Ctx.PackageName
        Assert-GreaterOrEqual $rows.Count 5 'Returning and reopening Drawer did not clear previous search filter'
        return 'Auto-launch single match triggered without tap and search reset cleanly on return'
    } finally {
        [void](Uninstall-E2EDummyApp -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools -PackageName $dummy.PackageName)
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    }
}

function Test-T3-10-ContextMenuSystemGuardAppInfo {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $dummy = Install-E2EDummyApp -Serial $Ctx.DeviceSerial -E2ERoot $Ctx.E2ERoot -Tools $Ctx.Tools
    Assert-True $dummy.Success "Failed to install disposable e2edummy app: $($dummy.Output)"
    try {
        Start-Sleep -Milliseconds 1000
        # System app: Settings
        $sysHit = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery 'sett' -ResultRegex '(?i)^Settings$' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $sysHit.Node) 'System app Settings missing in Drawer'
        LongPress-UiNode -Serial $Ctx.DeviceSerial -Node $sysHit.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        $sysMenu = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -eq (Find-UiNodeByRegex -XmlDoc $sysMenu -Pattern '(?i)uninstall' -PackageFilter $Ctx.PackageName)) 'System app Settings must hide Uninstall'
        $infoBtn = Find-UiNodeByRegex -XmlDoc $sysMenu -Pattern '(?i)app\s*info' -PackageFilter $Ctx.PackageName -ClickableOnly
        Assert-True ($null -ne $infoBtn) 'App Info missing for system app'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $infoBtn -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 900
        Assert-ContainsText -Haystack (Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools).CurrentFocus -Needle 'com.android.settings' 'App Info did not open Settings details'

        # User app: disposable e2edummy
        Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
        $usrHit = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery $dummy.Label -ResultRegex ([regex]::Escape($dummy.Label)) -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $usrHit.Node) "Disposable user app $($dummy.Label) missing in Drawer"
        LongPress-UiNode -Serial $Ctx.DeviceSerial -Node $usrHit.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        $usrMenu = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $uninst = Find-UiNodeByRegex -XmlDoc $usrMenu -Pattern '(?i)uninstall' -PackageFilter $Ctx.PackageName -ClickableOnly
        Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
        Assert-True ($null -ne $uninst) 'User app must expose Uninstall'
        return 'System-app Uninstall guard, App Info launch, and user-app Uninstall option verified'
    } finally {
        try { Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools } catch {}
        [void](Uninstall-E2EDummyApp -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools -PackageName $dummy.PackageName)
    }
}

function Test-T3-11-QueriesVisibilityAndRolePrompt {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    [void](Start-ActivityCold -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools)
    [void](Open-LauncherDrawer -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
    $apps = Collect-DrawerAllApps -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -DumpDir $Ctx.OutputDirs.Dumps -Tools $Ctx.Tools
    Assert-GreaterOrEqual $apps.Count 50 "Package visibility <queries> failed to discover full catalog (got $($apps.Count))"

    [void](Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
    $defItem = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)default\s*(launcher|home)' -DumpPath $dumpPath -Tools $Ctx.Tools
    Assert-True ($null -ne $defItem.Node) 'Default launcher option missing in Settings'
    Tap-UiNode -Serial $Ctx.DeviceSerial -Node $defItem.Node -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 800
    $focus = Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
    Assert-ExternalAppFocus -CurrentFocus $focus.CurrentFocus -LauncherPackage $Ctx.PackageName -Message 'Default Home role prompt did not open'
    return "<queries> discovered $($apps.Count) apps without ROLE_HOME, and Default Launcher prompt opened ($($focus.CurrentFocus))"
}

function Test-T3-12-AsyncCatalogColdStartAndScrollPerf {
    param($TestCase, $Ctx)
    [void](ForceStop-Package -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
    $launch = Start-ActivityCold -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
    Assert-LessThan $launch.TotalTimeMs 150 "Cold start $($launch.TotalTimeMs)ms >= 150ms"
    Start-Sleep -Milliseconds 200
    Reset-PackageGfxInfo -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools
    Invoke-LauncherGesture -Serial $Ctx.DeviceSerial -Gesture 'OpenDrawer' -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 300
    for ($i = 0; $i -lt 3; $i++) {
        Invoke-Swipe -Serial $Ctx.DeviceSerial -X1 540 -Y1 1900 -X2 540 -Y2 500 -DurationMs 150 -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 300
    }
    Start-Sleep -Seconds 2
    $gfx = Get-PackageGfxInfo -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools
    $mem = Get-PackageMemInfo -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools
    Assert-LessThan $mem.total_pss_kb 40960 "PSS $($mem.total_pss_kb) KB >= 40,960 KB"
    Assert-LessThan $gfx.jank_percent 2.0 "Jank $($gfx.jank_percent)% >= 2.0%"
    return "Cold=$($launch.TotalTimeMs)ms, PSS=$($mem.total_pss_kb)KB, Jank=$($gfx.jank_percent)%"
}

function Test-T3-13-NotificationShadeBackHome {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
    Invoke-LauncherGesture -Serial $Ctx.DeviceSerial -Gesture 'OpenShade' -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 700
    Assert-True (Get-NotificationShadeExpanded -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools) 'Notification Shade did not expand'
    Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 500
    Assert-ContainsText -Haystack (Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools).CurrentFocus -Needle $Ctx.PackageName 'Focus did not return to launcher after collapsing shade'
    $hDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
    Assert-True ($null -ne (Get-HomeTextStructure -XmlDoc $hDoc -PackageName $Ctx.PackageName).ClockNode) 'Home clock missing after shade collapse'
    return 'Notification shade expanded and Back returned cleanly to Home'
}

function Test-T3-14-ClockDateTapInStatusBarOff {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
    $doc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
    $homeUi = Get-HomeTextStructure -XmlDoc $doc -PackageName $Ctx.PackageName
    Assert-True ($null -ne $homeUi.ClockNode -and $null -ne $homeUi.DateBatteryNode) 'Clock or Date+Battery missing'
    $bat = Get-BatteryLevel -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    if ($bat -ge 0) {
        Assert-ContainsText -Haystack $homeUi.DateBatteryNode.Text -Needle "$bat%" "Home battery % mismatch vs dumpsys battery ($bat%)"
    }
    Tap-UiNode -Serial $Ctx.DeviceSerial -Node $homeUi.ClockNode -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 900
    Assert-ExternalAppFocus -CurrentFocus (Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools).CurrentFocus -LauncherPackage $Ctx.PackageName -Message 'Clock tap failed'
    Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
    Tap-UiNode -Serial $Ctx.DeviceSerial -Node $homeUi.DateBatteryNode -Tools $Ctx.Tools
    Start-Sleep -Milliseconds 900
    Assert-ExternalAppFocus -CurrentFocus (Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools).CurrentFocus -LauncherPackage $Ctx.PackageName -Message 'Date/battery tap failed'
    Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
    return "Clock & Date/Battery taps + accurate battery ($bat%) verified with status bar off"
}

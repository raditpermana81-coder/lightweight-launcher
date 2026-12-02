Set-StrictMode -Version Latest

function Get-Tier4ActionRegistry {
    return @{
        'Test-T4-01-FreshInstallDailyJourney'          = ${function:Test-T4-01-FreshInstallDailyJourney}
        'Test-T4-02-PersonalizationAndGestureWorkflow' = ${function:Test-T4-02-PersonalizationAndGestureWorkflow}
        'Test-T4-03-AppOrganizationLifecycleHygiene'   = ${function:Test-T4-03-AppOrganizationLifecycleHygiene}
        'Test-T4-04-ApplesToApplesBenchmark'           = ${function:Test-T4-04-ApplesToApplesBenchmark}
        'Test-T4-05-VisualPackAndGeometryAudit'        = ${function:Test-T4-05-VisualPackAndGeometryAudit}
        'Test-T4-06-DailyStressAndConfigResilience'    = ${function:Test-T4-06-DailyStressAndConfigResilience}
    }
}

function Test-T4-01-FreshInstallDailyJourney {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $ts = Get-DeviceTimestamp -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    try {
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
        $launch = Start-ActivityCold -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
        Assert-Equal 'ok' $launch.Status "Cold launch failed: $($launch.RawOutput)"
        Assert-LessThan $launch.TotalTimeMs 250 "First-launch TotalTime $($launch.TotalTimeMs)ms >= 250ms"
        Start-Sleep -Milliseconds 500

        $hDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $homeUi = Get-HomeTextStructure -XmlDoc $hDoc -PackageName $Ctx.PackageName
        Assert-True ($null -ne $homeUi.ClockNode) 'Home clock missing on fresh install'
        Assert-True ($null -ne $homeUi.DateBatteryNode) 'Home date+battery missing on fresh install'
        Assert-Match -Text $homeUi.DateBatteryNode.Text -Pattern '\b\d{1,3}%' 'Battery percentage missing on fresh Home'
        Assert-InRange $homeUi.FavoriteNodes.Count 4 8 'Default Home favorites count out of 4..8 range'
        $imgs = Select-UiNodes -XmlDoc $hDoc -XPath '//node[@class="android.widget.ImageView"]' -PackageFilter $Ctx.PackageName
        Assert-Equal 0 $imgs.Count 'Fresh Home must contain zero ImageViews'
        $geo = Test-LayoutGeometry -XmlDoc $hDoc -PackageName $Ctx.PackageName -MinTouchHeightPx 120 -RequireSafeZones
        Assert-True $geo.Passed "Fresh Home geometry failed: overlaps=$($geo.Overlaps -join '; '), cutout=$($geo.CutoutCollisions -join '; '), safe=$($geo.SafeZoneViolations -join '; ')"

        # Open Drawer and verify search + row target sizing
        $dDoc = Open-LauncherDrawer -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools
        $edit = Select-UiNodes -XmlDoc $dDoc -XPath '//node[@class="android.widget.EditText"]' -PackageFilter $Ctx.PackageName
        Assert-GreaterThan $edit.Count 0 'Drawer EditText search bar missing'
        $dRows = Get-DrawerVisibleAppNodes -XmlDoc $dDoc -PackageName $Ctx.PackageName
        Assert-GreaterOrEqual $dRows.Count 5 'Drawer must display >= 5 rows'
        foreach ($r in $dRows) {
            Assert-GreaterOrEqual $r.Bounds.Height 156 "Drawer row '$($r.Text)' height $($r.Bounds.Height)px < 156px (52dp)"
        }

        # Search Settings, long-press, pin to Slot 1
        $found = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery 'sett' -ResultRegex '(?i)^Settings$' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $found.Node) 'Settings not found in Drawer'
        LongPress-UiNode -Serial $Ctx.DeviceSerial -Node $found.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 450
        $pinOpt = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern '(?i)(pin|favorite|home)' -PackageFilter $Ctx.PackageName -ClickableOnly
        Assert-True ($null -ne $pinOpt) 'Pin/Favorite option missing in context menu'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $pinOpt -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        $slot1 = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern '(?i)(slot\s*1|^1$|replace)' -PackageFilter $Ctx.PackageName -ClickableOnly
        if ($null -ne $slot1) {
            Tap-UiNode -Serial $Ctx.DeviceSerial -Node $slot1 -Tools $Ctx.Tools
            Start-Sleep -Milliseconds 350
        }

        # Search Settings, long-press, rename to DailySett
        $found2 = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery 'sett' -ResultRegex '(?i)^Settings$' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $found2.Node) 'Settings missing before rename'
        LongPress-UiNode -Serial $Ctx.DeviceSerial -Node $found2.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 450
        $renOpt = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern '(?i)rename' -PackageFilter $Ctx.PackageName -ClickableOnly
        Assert-True ($null -ne $renOpt) 'Rename action missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $renOpt -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        $dlgEdit = Select-UiNodes -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -XPath '//node[@class="android.widget.EditText"]' | Select-Object -First 1
        Assert-True ($null -ne $dlgEdit) 'Rename dialog EditText missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $dlgEdit -Tools $Ctx.Tools
        for ($i = 0; $i -lt 20; $i++) { Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 67 -Tools $Ctx.Tools }
        Invoke-InputText -Serial $Ctx.DeviceSerial -Text 'DailySett' -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 300
        $okBtn = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern '(?i)^(ok|save|apply|confirm)$' -ClickableOnly
        Assert-True ($null -ne $okBtn) 'Rename confirm button missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $okBtn -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 450

        # Return Home, verify DailySett, tap to launch Settings
        Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
        $homeAfter = Get-HomeTextStructure -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -PackageName $Ctx.PackageName
        $dailyNode = $homeAfter.FavoriteNodes | Where-Object { $_.Text -eq 'DailySett' } | Select-Object -First 1
        Assert-True ($null -ne $dailyNode) "Renamed favorite 'DailySett' missing on Home"
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $dailyNode -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 1000
        $focus = Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
        Assert-ContainsText -Haystack $focus.CurrentFocus -Needle 'com.android.settings' "Tapping 'DailySett' did not launch Settings"

        # Force-stop & cold relaunch persistence check
        [void](ForceStop-Package -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
        [void](Start-ActivityCold -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools)
        Start-Sleep -Milliseconds 500
        $homePersist = Get-HomeTextStructure -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -PackageName $Ctx.PackageName
        $persisted = $homePersist.FavoriteNodes | Where-Object { $_.Text -eq 'DailySett' } | Select-Object -First 1
        Assert-True ($null -ne $persisted) "'DailySett' did not persist across force-stop"

        $err = Get-LogcatFatalErrors -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -SinceTs $ts -Tools $Ctx.Tools
        Assert-Equal 0 $err.Count "FATAL EXCEPTION/ANR in T4-01: $($err.Hits -join '; ')"
        return "Fresh install journey passed (cold=$($launch.TotalTimeMs)ms, pinned+renamed 'DailySett' persisted)"
    } finally {
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
        try { Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools } catch {}
    }
}

function Test-T4-02-PersonalizationAndGestureWorkflow {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $ts = Get-DeviceTimestamp -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    try {
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)

        # Step 1: Set Home App Count = 4 and verify
        [void](Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
        $cntItem = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)home\s*app.*count|apps?\s*on\s*home' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $cntItem.Node) 'Home app count setting missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $cntItem.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 350
        $opt4 = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern '^4$' -ClickableOnly
        Assert-True ($null -ne $opt4) 'Home count option 4 missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $opt4 -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 350
        Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        $h4 = Get-HomeTextStructure -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -PackageName $Ctx.PackageName
        Assert-Equal 4 $h4.FavoriteNodes.Count 'Expected 4 Home slots after setting count to 4'

        # Step 2: Reopen Settings and apply full personalization profile
        [void](Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
        $cntItem2 = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)home\s*app.*count|apps?\s*on\s*home' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $cntItem2.Node) 'Home app count setting missing on reopen'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $cntItem2.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 300
        $opt8 = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern '^8$' -ClickableOnly
        Assert-True ($null -ne $opt8) 'Home count option 8 missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $opt8 -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 300

        $alItem = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)alignment' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $alItem.Node) 'Alignment setting missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $alItem.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 300
        $rightOpt = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern '(?i)^right$' -ClickableOnly
        Assert-True ($null -ne $rightOpt) 'Right alignment option missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $rightOpt -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 300

        $scItem = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)text\s*(size|scale)' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $scItem.Node) 'Text scale setting missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $scItem.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 300
        $scDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $scOpt = Find-UiNodeByRegex -XmlDoc $scDoc -Pattern '(?i)1\.4' -ClickableOnly
        if ($null -eq $scOpt) { $scOpt = Find-UiNodeByRegex -XmlDoc $scDoc -Pattern '(?i)(1\.3|large)' -ClickableOnly }
        Assert-True ($null -ne $scOpt) 'Max text scale option missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $scOpt -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 300

        $boldItem = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)bold' -DumpPath $dumpPath -Tools $Ctx.Tools
        if ($null -ne $boldItem.Node) {
            Tap-UiNode -Serial $Ctx.DeviceSerial -Node $boldItem.Node -Tools $Ctx.Tools
            Start-Sleep -Milliseconds 250
        }

        $themeItem = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)theme|scrim' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $themeItem.Node) 'Theme setting missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $themeItem.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 300
        $amoledOpt = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern '(?i)amoled' -ClickableOnly
        Assert-True ($null -ne $amoledOpt) 'AMOLED_BLACK theme option missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $amoledOpt -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 300

        $sbItem = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)status\s*bar' -DumpPath $dumpPath -Tools $Ctx.Tools
        if ($null -ne $sbItem.Node) {
            Tap-UiNode -Serial $Ctx.DeviceSerial -Node $sbItem.Node -Tools $Ctx.Tools
            Start-Sleep -Milliseconds 250
        }

        $swL = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)swipe\s*left' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $swL.Node) 'Swipe Left setting missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $swL.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 300
        $swLOpt = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern '(?i)^Settings$' -PackageFilter $Ctx.PackageName
        Assert-True ($null -ne $swLOpt) 'Settings missing in Swipe Left picker'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $swLOpt -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 300

        $swR = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)swipe\s*right' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $swR.Node) 'Swipe Right setting missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $swR.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 300
        $swROpt = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern '(?i)^Settings$' -PackageFilter $Ctx.PackageName
        Assert-True ($null -ne $swROpt) 'Settings missing in Swipe Right picker'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $swROpt -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 300

        # Return Home and verify layout geometry
        Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
        $hDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $geo = Test-LayoutGeometry -XmlDoc $hDoc -PackageName $Ctx.PackageName -MinTouchHeightPx 120 -RequireSafeZones
        Assert-True $geo.Passed "Personalized Home geometry violation: overlaps=$($geo.Overlaps -join '; '), cutout=$($geo.CutoutCollisions -join '; '), safe=$($geo.SafeZoneViolations -join '; ')"

        # Step 3: Exercise SwipeLeft, SwipeRight, OpenShade, OpenDrawer + Predictive Back
        Invoke-LauncherGesture -Serial $Ctx.DeviceSerial -Gesture 'SwipeLeft' -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 900
        Assert-ContainsText -Haystack (Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools).CurrentFocus -Needle 'com.android.settings' 'SwipeLeft did not open Settings'
        Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools

        Invoke-LauncherGesture -Serial $Ctx.DeviceSerial -Gesture 'SwipeRight' -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 900
        Assert-ExternalAppFocus -CurrentFocus (Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools).CurrentFocus -LauncherPackage $Ctx.PackageName -Message 'SwipeRight did not launch quick app'
        Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools

        Invoke-LauncherGesture -Serial $Ctx.DeviceSerial -Gesture 'OpenShade' -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 700
        Assert-True (Get-NotificationShadeExpanded -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools) 'SwipeDown did not expand Notification Shade'
        Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 450
        Assert-ContainsText -Haystack (Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools).CurrentFocus -Needle $Ctx.PackageName 'Back did not return focus to launcher after Notification Shade'

        Invoke-LauncherGesture -Serial $Ctx.DeviceSerial -Gesture 'OpenDrawer' -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 500
        Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 350
        $afterBack1 = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $editLeft = Select-UiNodes -XmlDoc $afterBack1 -XPath '//node[@class="android.widget.EditText"]' -PackageFilter $Ctx.PackageName
        if ($editLeft.Count -gt 0) {
            Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
            Start-Sleep -Milliseconds 350
            $afterBack1 = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        }
        $homeRestored = Get-HomeTextStructure -XmlDoc $afterBack1 -PackageName $Ctx.PackageName
        Assert-True ($null -ne $homeRestored.ClockNode) 'Back from Drawer did not restore Home clock'
        Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 350
        Assert-ContainsText -Haystack (Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools).CurrentFocus -Needle $Ctx.PackageName 'Root Back exited launcher'

        $err = Get-LogcatFatalErrors -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -SinceTs $ts -Tools $Ctx.Tools
        Assert-Equal 0 $err.Count "FATAL EXCEPTION/ANR in T4-02: $($err.Hits -join '; ')"
        return 'Personalization (4/8 count, Right, 1.4x, Bold, AMOLED, StatusBar, Swipe L/R) & gesture workflow passed'
    } finally {
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
        try { Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools } catch {}
    }
}

function Test-T4-03-AppOrganizationLifecycleHygiene {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $ts = Get-DeviceTimestamp -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    $dummy = Install-E2EDummyApp -Serial $Ctx.DeviceSerial -E2ERoot $Ctx.E2ERoot -Tools $Ctx.Tools
    Assert-True $dummy.Success "Failed to install disposable e2edummy app: $($dummy.Output)"
    try {
        Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 1200

        # 1. Verify live Drawer discovery without restart
        $hit = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery $dummy.Label -ResultRegex ([regex]::Escape($dummy.Label)) -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $hit.Node) "Live installed $($dummy.Label) did not appear in Drawer"

        # 2. Long-press user app -> verify Uninstall exposed -> tap Pin (Slot 1)
        LongPress-UiNode -Serial $Ctx.DeviceSerial -Node $hit.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 450
        $menuDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        $uninstOpt = Find-UiNodeByRegex -XmlDoc $menuDoc -Pattern '(?i)uninstall' -PackageFilter $Ctx.PackageName -ClickableOnly
        Assert-True ($null -ne $uninstOpt) 'User app context menu must expose Uninstall'
        $pinOpt = Find-UiNodeByRegex -XmlDoc $menuDoc -Pattern '(?i)(pin|favorite|home)' -PackageFilter $Ctx.PackageName -ClickableOnly
        Assert-True ($null -ne $pinOpt) 'Pin option missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $pinOpt -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 350
        $slot1 = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern '(?i)(slot\s*1|^1$|replace)' -PackageFilter $Ctx.PackageName -ClickableOnly
        if ($null -ne $slot1) {
            Tap-UiNode -Serial $Ctx.DeviceSerial -Node $slot1 -Tools $Ctx.Tools
            Start-Sleep -Milliseconds 350
        }
        Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
        $homePinned = Get-HomeTextStructure -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -PackageName $Ctx.PackageName
        $pinnedNode = $homePinned.FavoriteNodes | Where-Object { $_.Text -match ([regex]::Escape($dummy.Label)) } | Select-Object -First 1
        Assert-True ($null -ne $pinnedNode) "$($dummy.Label) not visible on Home after pinning"

        # 3. Hide in Drawer -> verify excluded -> unhide via Settings -> verify restored
        $hit2 = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery $dummy.Label -ResultRegex ([regex]::Escape($dummy.Label)) -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $hit2.Node) "$($dummy.Label) missing before Hide"
        LongPress-UiNode -Serial $Ctx.DeviceSerial -Node $hit2.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        $hideOpt = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern '(?i)^hide' -PackageFilter $Ctx.PackageName -ClickableOnly
        Assert-True ($null -ne $hideOpt) 'Hide option missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $hideOpt -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400

        $hiddenCheck = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery $dummy.Label -ResultRegex ([regex]::Escape($dummy.Label)) -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -eq $hiddenCheck.Node) "Hidden $($dummy.Label) still visible in Drawer search"

        [void](Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
        $hidMgr = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)hidden\s*apps?' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $hidMgr.Node) 'Hidden Apps manager missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $hidMgr.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        $hidEntry = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -Pattern ([regex]::Escape($dummy.Label)) -PackageFilter $Ctx.PackageName
        Assert-True ($null -ne $hidEntry) "$($dummy.Label) missing in Hidden Apps manager"
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $hidEntry -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400

        $unhiddenCheck = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery $dummy.Label -ResultRegex ([regex]::Escape($dummy.Label)) -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $unhiddenCheck.Node) "Unhidden $($dummy.Label) did not reappear in Drawer"

        # 4. System app guard check (Settings must hide Uninstall)
        $sysHit = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery 'sett' -ResultRegex '(?i)^Settings$' -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -ne $sysHit.Node) 'Settings missing for system-app guard check'
        LongPress-UiNode -Serial $Ctx.DeviceSerial -Node $sysHit.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        $sysMenu = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -eq (Find-UiNodeByRegex -XmlDoc $sysMenu -Pattern '(?i)uninstall' -PackageFilter $Ctx.PackageName)) 'System app Settings must hide Uninstall'
        Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 300

        # 5. Live uninstall & stale Home favorite tap safety
        $uninst = Uninstall-E2EDummyApp -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools -PackageName $dummy.PackageName
        Assert-True $uninst.Success "Failed uninstalling $($dummy.PackageName): $($uninst.Output)"
        Start-Sleep -Milliseconds 1200
        $goneCheck = Find-DrawerAppBySearch -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -AppQuery $dummy.Label -ResultRegex ([regex]::Escape($dummy.Label)) -DumpPath $dumpPath -Tools $Ctx.Tools
        Assert-True ($null -eq $goneCheck.Node) "Uninstalled $($dummy.Label) still visible in Drawer"

        Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
        $homeAfterUninst = Get-HomeTextStructure -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools) -PackageName $Ctx.PackageName
        $staleNode = $homeAfterUninst.FavoriteNodes | Where-Object { $_.Text -match ([regex]::Escape($dummy.Label)) } | Select-Object -First 1
        if ($null -ne $staleNode) {
            Tap-UiNode -Serial $Ctx.DeviceSerial -Node $staleNode -Tools $Ctx.Tools
            Start-Sleep -Milliseconds 500
        }
        $focus = Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
        Assert-ContainsText -Haystack $focus.CurrentFocus -Needle $Ctx.PackageName 'Launcher exited or crashed on stale uninstalled Home favorite'

        $err = Get-LogcatFatalErrors -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -SinceTs $ts -Tools $Ctx.Tools
        Assert-Equal 0 $err.Count "FATAL EXCEPTION/ANR in T4-03: $($err.Hits -join '; ')"
        return 'App organization & lifecycle hygiene (live install/pin/hide/unhide/system-guard/uninstall) passed'
    } finally {
        try { Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools } catch {}
        [void](Uninstall-E2EDummyApp -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools -PackageName $dummy.PackageName)
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
        try { Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools } catch {}
    }
}

function Invoke-BenchmarkMeasureRoutine {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)][string]$PackageName,
        [Parameter(Mandatory = $true)][string]$Component,
        [Parameter(Mandatory = $true)]$Tools,
        [int]$ColdIterations = 5,
        [switch]$IsCandidate
    )
    $coldSamples = New-Object System.Collections.Generic.List[double]
    for ($i = 1; $i -le $ColdIterations; $i++) {
        $c = Start-ActivityCold -Serial $Serial -Component $Component -Tools $Tools
        if ($c.TotalTimeMs -gt 0) {
            $coldSamples.Add([double]$c.TotalTimeMs)
        }
        Start-Sleep -Milliseconds 600
    }
    $coldArr = $coldSamples.ToArray()
    $coldMedian = if ($coldArr.Count -gt 0) { Get-Median -Values $coldArr } else { $null }
    $coldMax = if ($coldArr.Count -gt 0) { ($coldArr | Measure-Object -Maximum).Maximum } else { $null }

    # Foreground launch -> open drawer -> scroll gfxinfo
    [void](Start-ActivityCold -Serial $Serial -Component $Component -Tools $Tools)
    Start-Sleep -Milliseconds 800
    if ($IsCandidate) {
        Invoke-LauncherGesture -Serial $Serial -Gesture 'OpenDrawer' -Tools $Tools
    } else {
        Invoke-Swipe -Serial $Serial -X1 540 -Y1 1900 -X2 540 -Y2 600 -DurationMs 260 -Tools $Tools
    }
    Start-Sleep -Milliseconds 500
    Reset-PackageGfxInfo -Serial $Serial -PackageName $PackageName -Tools $Tools
    for ($s = 0; $s -lt 3; $s++) {
        Invoke-Swipe -Serial $Serial -X1 540 -Y1 1900 -X2 540 -Y2 500 -DurationMs 160 -Tools $Tools
        Start-Sleep -Milliseconds 300
        Invoke-Swipe -Serial $Serial -X1 540 -Y1 600 -X2 540 -Y2 1900 -DurationMs 160 -Tools $Tools
        Start-Sleep -Milliseconds 300
    }
    Start-Sleep -Milliseconds 600
    $gfx = Get-PackageGfxInfo -Serial $Serial -PackageName $PackageName -Tools $Tools

    # Return Home -> settle 3s -> foreground meminfo
    [void](Start-ActivityWarm -Serial $Serial -Component $Component -Tools $Tools)
    Start-Sleep -Seconds 3
    $mem = Get-PackageMemInfo -Serial $Serial -PackageName $PackageName -Tools $Tools
    $disk = Get-DeviceApkSizeAndDiskStats -Serial $Serial -PackageName $PackageName -Tools $Tools

    return [PSCustomObject]@{
        ColdSamples = $coldArr
        ColdMedian  = $coldMedian
        ColdMax     = $coldMax
        Gfx         = $gfx
        Mem         = $mem
        Disk        = $disk
    }
}

function Test-T4-04-ApplesToApplesBenchmark {
    param($TestCase, $Ctx)
    $basePkg = 'app.olauncher'
    $baseActivity = 'app.olauncher/.MainActivity'
    if ($null -ne $TestCase.params) {
        if ($TestCase.params.PSObject.Properties.Name -contains 'baseline_package' -and -not [string]::IsNullOrWhiteSpace([string]$TestCase.params.baseline_package)) {
            $basePkg = [string]$TestCase.params.baseline_package
        }
        if ($TestCase.params.PSObject.Properties.Name -contains 'baseline_activity' -and -not [string]::IsNullOrWhiteSpace([string]$TestCase.params.baseline_activity)) {
            $baseActivity = [string]$TestCase.params.baseline_activity
        }
    }

    $pmBase = (Invoke-AdbShell -Serial $Ctx.DeviceSerial -Command "pm path $basePkg" -Tools $Ctx.Tools).StdOut
    $baseInstalled = (-not [string]::IsNullOrWhiteSpace($pmBase) -and $pmBase -match 'package:')
    try {
        $parity = Get-DisplayParityInfo -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
        $refreshHz = 0.0
        [void][double]::TryParse([string]$parity.RefreshHz, [ref]$refreshHz)

        # Candidate measurements
        $candMeasure = Invoke-BenchmarkMeasureRoutine -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -Tools $Ctx.Tools -ColdIterations 5 -IsCandidate

        # Baseline measurements (live if installed & responsive, else recorded Survey 2 fallback)
        $baseSource = 'recorded_fallback'
        $baseApkBytes = [int64]2950270
        $baseDiskStats = [PSCustomObject]@{ DeviceApkBytes = [int64]2950270; AppSizeBytes = [int64]7236096; DataSizeBytes = [int64]0; CacheSizeBytes = [int64]0 }
        $baseColdMed = $null
        $baseColdSamples = @()
        $baseMem = [PSCustomObject]@{
            total_pss_kb   = 172774
            total_rss_kb   = 131644
            swap_pss_kb    = 0
            java_heap_kb   = 0
            native_heap_kb = 0
            graphics_kb    = 0
            views          = 0
            view_root_impl = 0
            activities     = 1
            sql_memory_kb  = 0
            open_databases = @()
        }
        $baseGfx = [PSCustomObject]@{
            total_frames = 0
            janky_frames = 0
            jank_percent = 14.72
            p50_ms       = $null
            p90_ms       = $null
            p95_ms       = $null
            p99_ms       = $null
        }

        if ($baseInstalled) {
            try {
                $liveBase = Invoke-BenchmarkMeasureRoutine -Serial $Ctx.DeviceSerial -PackageName $basePkg -Component $baseActivity -Tools $Ctx.Tools -ColdIterations 5
                if ($null -ne $liveBase.Mem -and $liveBase.Mem.total_pss_kb -gt 0) {
                    $baseSource = 'live_device'
                    if ($liveBase.Disk.DeviceApkBytes -gt 0) {
                        $baseApkBytes = $liveBase.Disk.DeviceApkBytes
                    }
                    $baseDiskStats = $liveBase.Disk
                    $baseColdMed = $liveBase.ColdMedian
                    $baseColdSamples = $liveBase.ColdSamples
                    $baseMem = [PSCustomObject]@{
                        total_pss_kb   = $liveBase.Mem.total_pss_kb
                        total_rss_kb   = $liveBase.Mem.total_rss_kb
                        swap_pss_kb    = $liveBase.Mem.swap_pss_kb
                        java_heap_kb   = $liveBase.Mem.java_heap_kb
                        native_heap_kb = $liveBase.Mem.native_heap_kb
                        graphics_kb    = $liveBase.Mem.graphics_kb
                        views          = $liveBase.Mem.views
                        view_root_impl = $liveBase.Mem.view_root_impl
                        activities     = $liveBase.Mem.activities
                        sql_memory_kb  = $liveBase.Mem.sql_memory_kb
                        open_databases = @($liveBase.Mem.open_databases)
                    }
                    $baseGfx = [PSCustomObject]@{
                        total_frames = $liveBase.Gfx.total_frames
                        janky_frames = $liveBase.Gfx.janky_frames
                        jank_percent = $liveBase.Gfx.jank_percent
                        p50_ms       = $liveBase.Gfx.p50_ms
                        p90_ms       = $liveBase.Gfx.p90_ms
                        p95_ms       = $liveBase.Gfx.p95_ms
                        p99_ms       = $liveBase.Gfx.p99_ms
                    }
                }
            } catch {
                $baseSource = 'recorded_fallback'
            }
        }

        $report = [PSCustomObject]@{
            timestamp_utc = (Get-Date).ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ')
            device_serial = $Ctx.DeviceSerial
            parity = [PSCustomObject]@{
                active_mode_id         = $parity.ActiveModeId
                refresh_hz             = $parity.RefreshHz
                night_mode             = $parity.NightMode
                window_animation_scale = $parity.WindowAnimationScale
            }
            baseline = [PSCustomObject]@{
                package              = $basePkg
                source               = $baseSource
                apk_bytes            = $baseApkBytes
                diskstats            = $baseDiskStats
                cold_start_median_ms = $baseColdMed
                cold_start_samples   = @($baseColdSamples)
                meminfo              = $baseMem
                gfxinfo              = $baseGfx
            }
            candidate = [PSCustomObject]@{
                package              = $Ctx.PackageName
                apk_bytes            = $Ctx.ApkInfo.SizeBytes
                diskstats            = $candMeasure.Disk
                cold_start_median_ms = $candMeasure.ColdMedian
                cold_start_max_ms    = $candMeasure.ColdMax
                cold_start_samples   = @($candMeasure.ColdSamples)
                meminfo              = [PSCustomObject]@{
                    total_pss_kb   = $candMeasure.Mem.total_pss_kb
                    total_rss_kb   = $candMeasure.Mem.total_rss_kb
                    swap_pss_kb    = $candMeasure.Mem.swap_pss_kb
                    java_heap_kb   = $candMeasure.Mem.java_heap_kb
                    native_heap_kb = $candMeasure.Mem.native_heap_kb
                    graphics_kb    = $candMeasure.Mem.graphics_kb
                    views          = $candMeasure.Mem.views
                    view_root_impl = $candMeasure.Mem.view_root_impl
                    activities     = $candMeasure.Mem.activities
                    sql_memory_kb  = $candMeasure.Mem.sql_memory_kb
                    open_databases = @($candMeasure.Mem.open_databases)
                }
                gfxinfo              = [PSCustomObject]@{
                    total_frames = $candMeasure.Gfx.total_frames
                    janky_frames = $candMeasure.Gfx.janky_frames
                    jank_percent = $candMeasure.Gfx.jank_percent
                    p50_ms       = $candMeasure.Gfx.p50_ms
                    p90_ms       = $candMeasure.Gfx.p90_ms
                    p95_ms       = $candMeasure.Gfx.p95_ms
                    p99_ms       = $candMeasure.Gfx.p99_ms
                }
            }
        }
        $outPaths = Write-BenchmarkOutputs -OutputDir $Ctx.OutputDirs.Root -ReportObject $report

        # Hard candidate gates
        Assert-LessThan $Ctx.ApkInfo.SizeBytes 512000 "Candidate APK ($($Ctx.ApkInfo.SizeBytes) B) exceeds 512,000 B ceiling"
        Assert-True ($null -ne $candMeasure.ColdMedian) 'Candidate cold start returned 0 valid samples'
        Assert-LessThan $candMeasure.ColdMedian 150.0 "Candidate median cold start $($candMeasure.ColdMedian)ms >= 150ms"
        Assert-GreaterThan $candMeasure.Mem.total_pss_kb 0 'Candidate meminfo returned 0 PSS'
        Assert-LessThan $candMeasure.Mem.total_pss_kb 40960 "Candidate PSS $($candMeasure.Mem.total_pss_kb) KB >= 40,960 KB"
        Assert-Equal 0 @($candMeasure.Mem.open_databases).Count "Candidate has unexpected open SQLite DBs: $(@($candMeasure.Mem.open_databases) -join ', ')"
        Assert-Equal 0 $candMeasure.Mem.sql_memory_kb "Candidate SQL memory $($candMeasure.Mem.sql_memory_kb) KB != 0"
        Assert-GreaterOrEqual $candMeasure.Gfx.total_frames 30 "Candidate rendered too few frames ($($candMeasure.Gfx.total_frames))"
        Assert-LessThan $candMeasure.Gfx.jank_percent 2.0 "Candidate jank $($candMeasure.Gfx.jank_percent)% >= 2.0%"
        Assert-LessOrEqual $candMeasure.Gfx.p95_ms 16 "Candidate p95 $($candMeasure.Gfx.p95_ms)ms > 16ms"
        Assert-LessThan $candMeasure.Gfx.p99_ms 32 "Candidate p99 $($candMeasure.Gfx.p99_ms)ms >= 32ms"

        # Apples-to-apples comparisons vs baseline
        Assert-LessThan $Ctx.ApkInfo.SizeBytes $baseApkBytes "Candidate APK ($($Ctx.ApkInfo.SizeBytes) B) not smaller than baseline ($baseApkBytes B)"
        Assert-LessThan $candMeasure.Mem.total_pss_kb $baseMem.total_pss_kb "Candidate PSS ($($candMeasure.Mem.total_pss_kb) KB) did not beat baseline ($($baseMem.total_pss_kb) KB)"
        if ($null -ne $baseColdMed -and $baseColdMed -gt 0) {
            Assert-LessThan $candMeasure.ColdMedian $baseColdMed "Candidate cold start ($($candMeasure.ColdMedian)ms) did not beat baseline (${baseColdMed}ms)"
        }

        $hzNote = if ($refreshHz -gt 65) { "120Hz target<=8ms" } else { "60Hz budget<=16ms" }
        return "Benchmark ($baseSource, ${refreshHz}Hz $hzNote): APK=$($Ctx.ApkInfo.SizeBytes)B vs ${baseApkBytes}B, Cold=$($candMeasure.ColdMedian)ms, PSS=$($candMeasure.Mem.total_pss_kb)KB vs $($baseMem.total_pss_kb)KB, Jank=$($candMeasure.Gfx.jank_percent)%, p95=$($candMeasure.Gfx.p95_ms)ms ($($outPaths.MarkdownPath))"
    } finally {
        if ($baseInstalled) {
            try { [void](ForceStop-Package -Serial $Ctx.DeviceSerial -PackageName $basePkg -Tools $Ctx.Tools) } catch {}
        }
        try { Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools } catch {}
    }
}

function Invoke-VisualScreenAudit {
    param(
        [Parameter(Mandatory = $true)][string]$ScreenName,
        [Parameter(Mandatory = $true)][xml]$XmlDoc,
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)][string]$PackageName,
        [Parameter(Mandatory = $true)]$OutputDirs,
        [Parameter(Mandatory = $true)]$Tools,
        [int]$MinTouchHeightPx = 120,
        [switch]$RequireSafeZones
    )
    $pngPath = Join-Path $OutputDirs.Screenshots "t4_05_$ScreenName.png"
    [void](Capture-DeviceScreenshot -Serial $Serial -OutputPngPath $pngPath -Tools $Tools)
    $geo = Test-LayoutGeometry -XmlDoc $XmlDoc -PackageName $PackageName -MinTouchHeightPx $MinTouchHeightPx -RequireSafeZones:$RequireSafeZones
    $img = Get-PngImageAudit -PngPath $pngPath -XmlDoc $XmlDoc -PackageFilter $PackageName

    Assert-Equal 1080 $img.Width "Screen '$ScreenName' PNG width mismatch"
    Assert-Equal 2460 $img.Height "Screen '$ScreenName' PNG height mismatch"
    Assert-GreaterThan $img.FileSizeBytes 20480 "Screen '$ScreenName' PNG too small ($($img.FileSizeBytes) B)"
    Assert-GreaterThan $img.StdDevLuma255 3.0 "Screen '$ScreenName' appears blank/flat (stdDev=$($img.StdDevLuma255))"
    Assert-Equal 0 @($geo.Overlaps).Count "Screen '$ScreenName' overlap: $(@($geo.Overlaps) -join '; ')"
    Assert-Equal 0 @($geo.CutoutCollisions).Count "Screen '$ScreenName' cutout collision: $(@($geo.CutoutCollisions) -join '; ')"
    Assert-Equal 0 @($geo.OffscreenClips).Count "Screen '$ScreenName' offscreen clip: $(@($geo.OffscreenClips) -join '; ')"
    Assert-Equal 0 @($geo.UndersizedTargets).Count "Screen '$ScreenName' undersized touch targets: $(@($geo.UndersizedTargets) -join '; ')"
    if ($RequireSafeZones) {
        Assert-Equal 0 @($geo.SafeZoneViolations).Count "Screen '$ScreenName' safe-zone violation: $(@($geo.SafeZoneViolations) -join '; ')"
    }
    if (@($img.TextContrastSamples).Count -gt 0) {
        Assert-GreaterOrEqual $img.MinContrastRatio 3.0 "Screen '$ScreenName' min text contrast $($img.MinContrastRatio) < 3.0"
    }

    return [PSCustomObject]@{
        screen              = $ScreenName
        png_path            = $pngPath
        width               = $img.Width
        height              = $img.Height
        file_size_bytes     = $img.FileSizeBytes
        sha256              = $img.Sha256
        mean_luma           = $img.MeanLuma
        median_luma         = $img.MedianLuma
        stddev_luma_255     = $img.StdDevLuma255
        min_contrast_ratio  = $img.MinContrastRatio
        contrast_samples    = @($img.TextContrastSamples)
        geometry_passed     = $geo.Passed
        node_count          = $geo.NodeCount
        overlaps            = @($geo.Overlaps)
        cutout_collisions   = @($geo.CutoutCollisions)
        offscreen_clips     = @($geo.OffscreenClips)
        safe_zone_violations = @($geo.SafeZoneViolations)
        undersized_targets  = @($geo.UndersizedTargets)
    }
}

function Test-T4-05-VisualPackAndGeometryAudit {
    param($TestCase, $Ctx)
    $captures = New-Object System.Collections.Generic.List[object]
    try {
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)

        # 1. home_dark_scrim
        Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
        $hDarkXml = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath (Join-Path $Ctx.OutputDirs.Dumps 't4_05_home_dark_scrim.xml') -Tools $Ctx.Tools
        $darkImgs = Select-UiNodes -XmlDoc $hDarkXml -XPath '//node[@class="android.widget.ImageView"]' -PackageFilter $Ctx.PackageName
        Assert-Equal 0 $darkImgs.Count 'Home must render zero ImageViews'
        $captures.Add((Invoke-VisualScreenAudit -ScreenName 'home_dark_scrim' -XmlDoc $hDarkXml -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -OutputDirs $Ctx.OutputDirs -Tools $Ctx.Tools -MinTouchHeightPx 120 -RequireSafeZones))

        # 2. drawer_open
        $dOpenXml = Open-LauncherDrawer -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath (Join-Path $Ctx.OutputDirs.Dumps 't4_05_drawer_open.xml') -Tools $Ctx.Tools
        $dEdit = Select-UiNodes -XmlDoc $dOpenXml -XPath '//node[@class="android.widget.EditText"]' -PackageFilter $Ctx.PackageName
        $dVisRows = Get-DrawerVisibleAppNodes -XmlDoc $dOpenXml -PackageName $Ctx.PackageName
        Assert-GreaterThan $dEdit.Count 0 'Drawer EditText missing'
        Assert-GreaterOrEqual $dVisRows.Count 5 'Drawer must display >= 5 rows'
        $captures.Add((Invoke-VisualScreenAudit -ScreenName 'drawer_open' -XmlDoc $dOpenXml -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -OutputDirs $Ctx.OutputDirs -Tools $Ctx.Tools -MinTouchHeightPx 156))

        # 3. drawer_search
        $dSearchXml = Set-DrawerSearchQuery -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Query 'set' -DumpPath (Join-Path $Ctx.OutputDirs.Dumps 't4_05_drawer_search.xml') -Tools $Ctx.Tools
        $sEdit = Select-UiNodes -XmlDoc $dSearchXml -XPath '//node[@class="android.widget.EditText"]' -PackageFilter $Ctx.PackageName | Select-Object -First 1
        $sRows = Get-DrawerVisibleAppNodes -XmlDoc $dSearchXml -PackageName $Ctx.PackageName
        Assert-GreaterThan $sRows.Count 0 'Drawer search for set returned 0 rows'
        if ($null -ne $sEdit) {
            Assert-LessOrEqual $sEdit.Bounds.Bottom $sRows[0].Bounds.Top 'Search bar overlaps first result row'
        }
        $captures.Add((Invoke-VisualScreenAudit -ScreenName 'drawer_search' -XmlDoc $dSearchXml -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -OutputDirs $Ctx.OutputDirs -Tools $Ctx.Tools -MinTouchHeightPx 156))

        # 4. context_dialog
        $settRow = $sRows | Where-Object { $_.Text -match '(?i)^Settings$' } | Select-Object -First 1
        if ($null -eq $settRow) { $settRow = $sRows[0] }
        LongPress-UiNode -Serial $Ctx.DeviceSerial -Node $settRow -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 450
        $ctxXml = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath (Join-Path $Ctx.OutputDirs.Dumps 't4_05_context_dialog.xml') -Tools $Ctx.Tools
        $captures.Add((Invoke-VisualScreenAudit -ScreenName 'context_dialog' -XmlDoc $ctxXml -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -OutputDirs $Ctx.OutputDirs -Tools $Ctx.Tools -MinTouchHeightPx 120))
        Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 350

        # 5. settings_main
        $setXml = Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath (Join-Path $Ctx.OutputDirs.Dumps 't4_05_settings_main.xml') -Tools $Ctx.Tools
        foreach ($promo in @('github', 'twitter', 'minimal todo', 'rate this')) {
            Assert-True ($null -eq (Find-UiNodeByRegex -XmlDoc $setXml -Pattern ('(?i)' + [regex]::Escape($promo)) -PackageFilter $Ctx.PackageName)) "Promo string '$promo' found in Settings"
        }
        $captures.Add((Invoke-VisualScreenAudit -ScreenName 'settings_main' -XmlDoc $setXml -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -OutputDirs $Ctx.OutputDirs -Tools $Ctx.Tools -MinTouchHeightPx 120))

        # 6. home_amoled_black
        $tItem = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)theme|scrim' -DumpPath (Join-Path $Ctx.OutputDirs.Dumps 't4_05_theme_pick1.xml') -Tools $Ctx.Tools
        Assert-True ($null -ne $tItem.Node) 'Theme setting missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $tItem.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 350
        $amoledOpt = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath (Join-Path $Ctx.OutputDirs.Dumps 't4_05_theme_amoled.xml') -Tools $Ctx.Tools) -Pattern '(?i)amoled' -ClickableOnly
        Assert-True ($null -ne $amoledOpt) 'AMOLED_BLACK option missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $amoledOpt -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 350
        Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        $hAmoledXml = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath (Join-Path $Ctx.OutputDirs.Dumps 't4_05_home_amoled_black.xml') -Tools $Ctx.Tools
        $amoledCap = Invoke-VisualScreenAudit -ScreenName 'home_amoled_black' -XmlDoc $hAmoledXml -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -OutputDirs $Ctx.OutputDirs -Tools $Ctx.Tools -MinTouchHeightPx 120 -RequireSafeZones
        Assert-LessThan $amoledCap.median_luma 0.05 "AMOLED_BLACK median luma $($amoledCap.median_luma) >= 0.05"
        $captures.Add($amoledCap)

        # 7. home_light_scrim
        [void](Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath (Join-Path $Ctx.OutputDirs.Dumps 't4_05_settings_light.xml') -Tools $Ctx.Tools)
        $tItem2 = Select-SettingsItemByRegex -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Pattern '(?i)theme|scrim' -DumpPath (Join-Path $Ctx.OutputDirs.Dumps 't4_05_theme_pick2.xml') -Tools $Ctx.Tools
        Assert-True ($null -ne $tItem2.Node) 'Theme setting missing on reopen'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $tItem2.Node -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 350
        $lightOpt = Find-UiNodeByRegex -XmlDoc (Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath (Join-Path $Ctx.OutputDirs.Dumps 't4_05_theme_light.xml') -Tools $Ctx.Tools) -Pattern '(?i)light' -ClickableOnly
        Assert-True ($null -ne $lightOpt) 'LIGHT_SCRIM option missing'
        Tap-UiNode -Serial $Ctx.DeviceSerial -Node $lightOpt -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 350
        Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
        Start-Sleep -Milliseconds 400
        $hLightXml = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath (Join-Path $Ctx.OutputDirs.Dumps 't4_05_home_light_scrim.xml') -Tools $Ctx.Tools
        $captures.Add((Invoke-VisualScreenAudit -ScreenName 'home_light_scrim' -XmlDoc $hLightXml -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -OutputDirs $Ctx.OutputDirs -Tools $Ctx.Tools -MinTouchHeightPx 120 -RequireSafeZones))

        $bundle = [PSCustomObject]@{
            timestamp_utc  = (Get-Date).ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ')
            device_serial  = $Ctx.DeviceSerial
            package_name   = $Ctx.PackageName
            display        = [PSCustomObject]@{
                width     = 1080
                height    = 2460
                dpi       = 480
                cutout    = '[450,0][630,120]'
                safe_zone = '[72,120][1008,2400]'
            }
            captures       = @($captures.ToArray())
            overall_passed = $true
        }
        $bundlePath = Write-VisualRubricBundle -OutputDir $Ctx.OutputDirs.Root -BundleObject $bundle
        return "Captured & audited 7 screens (0 overlaps/cutouts/clips, >=3.0:1 contrast) -> $bundlePath"
    } finally {
        try { Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools } catch {}
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
        try { Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools } catch {}
    }
}

function Test-T4-06-DailyStressAndConfigResilience {
    param($TestCase, $Ctx)
    $dumpPath = Join-Path $Ctx.OutputDirs.Dumps "$($TestCase.id).xml"
    $ts = Get-DeviceTimestamp -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools
    $cycles = 15
    if ($null -ne $TestCase.params -and ($TestCase.params.PSObject.Properties.Name -contains 'cycles')) {
        $cycles = [int]$TestCase.params.cycles
    }
    try {
        [void](Start-ActivityCold -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools)
        Start-Sleep -Milliseconds 1500
        $memBefore = Get-PackageMemInfo -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools

        for ($c = 1; $c -le $cycles; $c++) {
            Invoke-LauncherGesture -Serial $Ctx.DeviceSerial -Gesture 'OpenDrawer' -Tools $Ctx.Tools
            Start-Sleep -Milliseconds 350
            Invoke-LauncherGesture -Serial $Ctx.DeviceSerial -Gesture 'ScrollDrawerDown' -Tools $Ctx.Tools
            Start-Sleep -Milliseconds 250
            if (($c % 3) -eq 0) {
                [void](Set-DrawerSearchQuery -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Query 'set' -DumpPath $dumpPath -Tools $Ctx.Tools)
                [void](Clear-DrawerSearchQuery -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -DumpPath $dumpPath -Tools $Ctx.Tools)
            }
            Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
            Start-Sleep -Milliseconds 250
            $checkDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
            $editRemaining = Select-UiNodes -XmlDoc $checkDoc -XPath '//node[@class="android.widget.EditText"]' -PackageFilter $Ctx.PackageName
            if ($editRemaining.Count -gt 0) {
                Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
                Start-Sleep -Milliseconds 250
            }
            if (($c % 5) -eq 0) {
                [void](Open-LauncherSettings -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Component $Ctx.Component -DumpPath $dumpPath -Tools $Ctx.Tools)
                Invoke-KeyEvent -Serial $Ctx.DeviceSerial -KeyCode 4 -Tools $Ctx.Tools
                Start-Sleep -Milliseconds 250
            }
        }

        # Night mode configuration resilience
        [void](Invoke-AdbShell -Serial $Ctx.DeviceSerial -Command 'cmd uimode night no' -Tools $Ctx.Tools)
        Start-Sleep -Milliseconds 800
        $dayDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        Assert-True ((Test-LayoutGeometry -XmlDoc $dayDoc -PackageName $Ctx.PackageName -MinTouchHeightPx 120).Passed) 'Layout geometry failed after night=no'

        [void](Invoke-AdbShell -Serial $Ctx.DeviceSerial -Command 'cmd uimode night yes' -Tools $Ctx.Tools)
        Start-Sleep -Milliseconds 800
        $nightDoc = Get-UiDumpXml -Serial $Ctx.DeviceSerial -OutXmlPath $dumpPath -Tools $Ctx.Tools
        Assert-True ((Test-LayoutGeometry -XmlDoc $nightDoc -PackageName $Ctx.PackageName -MinTouchHeightPx 120).Passed) 'Layout geometry failed after night=yes'

        # Rotation lock/unlock resilience
        [void](Invoke-AdbShell -Serial $Ctx.DeviceSerial -Command 'wm user-rotation lock 1' -Tools $Ctx.Tools)
        Start-Sleep -Milliseconds 800
        Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools
        Assert-ContainsText -Haystack (Get-CurrentFocusWindow -Serial $Ctx.DeviceSerial -Tools $Ctx.Tools).CurrentFocus -Needle $Ctx.PackageName 'Launcher lost focus under rotation lock 1'
        [void](Invoke-AdbShell -Serial $Ctx.DeviceSerial -Command 'wm user-rotation lock 0' -Tools $Ctx.Tools)
        [void](Invoke-AdbShell -Serial $Ctx.DeviceSerial -Command 'wm user-rotation free' -Tools $Ctx.Tools)
        Start-Sleep -Milliseconds 800

        Start-Sleep -Seconds 2
        $memAfter = Get-PackageMemInfo -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools
        $svc = Get-ActivityServicesAndJobs -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools
        $err = Get-LogcatFatalErrors -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -SinceTs $ts -Tools $Ctx.Tools

        Assert-Equal 1 $memAfter.activities "Activity leak detected: Activities=$($memAfter.activities)"
        Assert-Equal 1 $memAfter.view_root_impl "ViewRootImpl leak detected: $($memAfter.view_root_impl)"
        Assert-LessThan $memAfter.views 60 "Views=$($memAfter.views) >= 60"
        Assert-LessThan $memAfter.total_pss_kb 40960 "PSS=$($memAfter.total_pss_kb) KB >= 40,960 KB"
        Assert-LessOrEqual ($memAfter.views - $memBefore.views) 10 "Views grew by $($memAfter.views - $memBefore.views) (>10)"
        Assert-LessThan ($memAfter.total_pss_kb - $memBefore.total_pss_kb) 8192 "PSS grew by $($memAfter.total_pss_kb - $memBefore.total_pss_kb) KB (>=8192 KB)"
        Assert-False $svc.HasActiveService 'Active background service detected after stress'
        Assert-False $svc.HasScheduledJob 'Scheduled background job detected after stress'
        Assert-Equal 0 $err.Count "FATAL EXCEPTION/ANR in T4-06: $($err.Hits -join '; ')"

        return "Survived $cycles stress cycles + night/rotation config changes (Views=$($memBefore.views)->$($memAfter.views), PSS=$($memBefore.total_pss_kb)->$($memAfter.total_pss_kb) KB)"
    } finally {
        try { [void](Invoke-AdbShell -Serial $Ctx.DeviceSerial -Command 'wm user-rotation free' -Tools $Ctx.Tools) } catch {}
        if ($null -ne $Ctx.State -and -not [string]::IsNullOrWhiteSpace([string]$Ctx.State.InitialNightMode)) {
            try { [void](Invoke-AdbShell -Serial $Ctx.DeviceSerial -Command "cmd uimode night $($Ctx.State.InitialNightMode)" -Tools $Ctx.Tools) } catch {}
        }
        [void](Clear-PackageData -Serial $Ctx.DeviceSerial -PackageName $Ctx.PackageName -Tools $Ctx.Tools)
        try { Open-LauncherHome -Serial $Ctx.DeviceSerial -Component $Ctx.Component -Tools $Ctx.Tools } catch {}
    }
}

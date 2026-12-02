Set-StrictMode -Version Latest

function Parse-UiBounds {
    param([string]$BoundsStr)
    if ($BoundsStr -match '^\[(-?\d+),(-?\d+)\]\[(-?\d+),(-?\d+)\]$') {
        $l = [int]$Matches[1]
        $t = [int]$Matches[2]
        $r = [int]$Matches[3]
        $b = [int]$Matches[4]
        $w = [Math]::Max(0, $r - $l)
        $h = [Math]::Max(0, $b - $t)
        return [PSCustomObject]@{
            Left    = $l
            Top     = $t
            Right   = $r
            Bottom  = $b
            Width   = $w
            Height  = $h
            CenterX = [int](($l + $r) / 2)
            CenterY = [int](($t + $b) / 2)
            Area    = [int64]($w * $h)
            Raw     = $BoundsStr
        }
    }
    return $null
}

function Get-UiDumpXml {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)][string]$OutXmlPath,
        [Parameter(Mandatory = $true)]$Tools,
        [int]$MaxAttempts = 3
    )
    $remotePath = '/data/local/tmp/e2e_uidump.xml'
    $dir = Split-Path -Parent $OutXmlPath
    if (-not [string]::IsNullOrWhiteSpace($dir) -and -not (Test-Path $dir)) {
        New-Item -ItemType Directory -Force -Path $dir | Out-Null
    }
    $lastErr = ''
    try {
        for ($attempt = 1; $attempt -le $MaxAttempts; $attempt++) {
            $dumpRes = Invoke-AdbShell -Serial $Serial -Command "uiautomator dump $remotePath" -Tools $Tools -TimeoutMs 15000
            if ($dumpRes.ExitCode -eq 0 -and ($dumpRes.StdOut -match 'UI hierchary dumped|UI hierarchy dumped')) {
                $pullRes = Invoke-Adb -Serial $Serial -Arguments @('pull', $remotePath, $OutXmlPath) -Tools $Tools -TimeoutMs 15000
                if ($pullRes.ExitCode -eq 0 -and (Test-Path $OutXmlPath)) {
                    $rawXml = Get-Content -Path $OutXmlPath -Raw -Encoding UTF8
                    if (-not [string]::IsNullOrWhiteSpace($rawXml)) {
                        return ([xml]$rawXml)
                    }
                }
                $lastErr = $pullRes.StdOut + ' ' + $pullRes.StdErr
            } else {
                $lastErr = $dumpRes.StdOut + ' ' + $dumpRes.StdErr
            }
            Start-Sleep -Milliseconds (400 * $attempt)
        }
        throw "uiautomator dump failed after $MaxAttempts attempts: $lastErr"
    } finally {
        try {
            [void](Invoke-AdbShell -Serial $Serial -Command "rm -f $remotePath" -Tools $Tools -TimeoutMs 8000)
        } catch {}
    }
}

function Convert-XmlNodeToUiNode {
    param($XmlNode)
    $b = Parse-UiBounds -BoundsStr $XmlNode.GetAttribute('bounds')
    return [PSCustomObject]@{
        Text          = [string]$XmlNode.GetAttribute('text')
        ContentDesc   = [string]$XmlNode.GetAttribute('content-desc')
        Class         = [string]$XmlNode.GetAttribute('class')
        Package       = [string]$XmlNode.GetAttribute('package')
        Clickable     = ($XmlNode.GetAttribute('clickable') -eq 'true')
        LongClickable = ($XmlNode.GetAttribute('long-clickable') -eq 'true')
        Scrollable    = ($XmlNode.GetAttribute('scrollable') -eq 'true')
        Focused       = ($XmlNode.GetAttribute('focused') -eq 'true')
        Enabled       = ($XmlNode.GetAttribute('enabled') -eq 'true')
        Bounds        = $b
        XmlNode       = $XmlNode
    }
}

function Select-UiNodes {
    param(
        [Parameter(Mandatory = $true)][xml]$XmlDoc,
        [string]$XPath = '//node',
        [string]$PackageFilter = ''
    )
    $rawNodes = $XmlDoc.SelectNodes($XPath)
    $list = New-Object System.Collections.Generic.List[object]
    foreach ($n in $rawNodes) {
        $obj = Convert-XmlNodeToUiNode -XmlNode $n
        if ($null -eq $obj.Bounds -or $obj.Bounds.Width -le 0 -or $obj.Bounds.Height -le 0) {
            continue
        }
        if (-not [string]::IsNullOrWhiteSpace($PackageFilter) -and $obj.Package -ne $PackageFilter) {
            continue
        }
        $list.Add($obj)
    }
    return ,$list.ToArray()
}

function Find-UiNodeByRegex {
    param(
        [Parameter(Mandatory = $true)][xml]$XmlDoc,
        [Parameter(Mandatory = $true)][string]$Pattern,
        [string]$PackageFilter = '',
        [switch]$ClickableOnly
    )
    $nodes = Select-UiNodes -XmlDoc $XmlDoc -XPath '//node' -PackageFilter $PackageFilter
    foreach ($n in $nodes) {
        if ($ClickableOnly -and (-not $n.Clickable -and -not $n.LongClickable)) {
            continue
        }
        if ($n.Text -match $Pattern -or $n.ContentDesc -match $Pattern) {
            return $n
        }
    }
    return $null
}

function Tap-UiNode {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)]$Node,
        [Parameter(Mandatory = $true)]$Tools
    )
    Invoke-Tap -Serial $Serial -X $Node.Bounds.CenterX -Y $Node.Bounds.CenterY -Tools $Tools
}

function LongPress-UiNode {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)]$Node,
        [Parameter(Mandatory = $true)]$Tools,
        [int]$DurationMs = 850
    )
    Invoke-LongPress -Serial $Serial -X $Node.Bounds.CenterX -Y $Node.Bounds.CenterY -DurationMs $DurationMs -Tools $Tools
}

function Wait-ForUiNode {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)][string]$DumpPath,
        [Parameter(Mandatory = $true)]$Tools,
        [Parameter(Mandatory = $true)][string]$Pattern,
        [string]$PackageFilter = '',
        [int]$TimeoutMs = 4000
    )
    $sw = [System.Diagnostics.Stopwatch]::StartNew()
    while ($sw.ElapsedMilliseconds -lt $TimeoutMs) {
        $doc = Get-UiDumpXml -Serial $Serial -OutXmlPath $DumpPath -Tools $Tools
        $found = Find-UiNodeByRegex -XmlDoc $doc -Pattern $Pattern -PackageFilter $PackageFilter
        if ($null -ne $found) {
            return [PSCustomObject]@{ Node = $found; XmlDoc = $doc }
        }
        Start-Sleep -Milliseconds 250
    }
    return $null
}

function Get-VisibleLeafNodes {
    param(
        [Parameter(Mandatory = $true)][xml]$XmlDoc,
        [string]$PackageFilter = ''
    )
    $all = Select-UiNodes -XmlDoc $XmlDoc -XPath '//node' -PackageFilter $PackageFilter
    $leaves = New-Object System.Collections.Generic.List[object]
    foreach ($n in $all) {
        $childNodes = $n.XmlNode.SelectNodes('./node')
        $isLeaf = ($childNodes.Count -eq 0)
        $hasText = (-not [string]::IsNullOrWhiteSpace($n.Text) -or -not [string]::IsNullOrWhiteSpace($n.ContentDesc))
        if ($isLeaf -and ($hasText -or $n.Clickable -or $n.LongClickable)) {
            $leaves.Add($n)
        }
    }
    return ,$leaves.ToArray()
}

function Get-RectIntersectionArea {
    param($A, $B)
    $xOverlap = [Math]::Max(0, [Math]::Min($A.Right, $B.Right) - [Math]::Max($A.Left, $B.Left))
    $yOverlap = [Math]::Max(0, [Math]::Min($A.Bottom, $B.Bottom) - [Math]::Max($A.Top, $B.Top))
    return [int64]($xOverlap * $yOverlap)
}

function Test-LayoutGeometry {
    param(
        [Parameter(Mandatory = $true)][xml]$XmlDoc,
        [Parameter(Mandatory = $true)][string]$PackageName,
        [int]$MinTouchHeightPx = 144,
        [switch]$RequireSafeZones
    )
    $cutoutRect = [PSCustomObject]@{ Left = 450; Top = 0; Right = 630; Bottom = 120 }
    $leaves = Get-VisibleLeafNodes -XmlDoc $XmlDoc -PackageFilter $PackageName

    $overlaps = New-Object System.Collections.Generic.List[string]
    $cutoutHits = New-Object System.Collections.Generic.List[string]
    $offscreen = New-Object System.Collections.Generic.List[string]
    $safeViolations = New-Object System.Collections.Generic.List[string]
    $undersized = New-Object System.Collections.Generic.List[string]

    for ($i = 0; $i -lt $leaves.Count; $i++) {
        $a = $leaves[$i]
        $labelA = $a.Text
        if ([string]::IsNullOrWhiteSpace($labelA)) { $labelA = $a.Class }

        if ($a.Bounds.Left -lt 0 -or $a.Bounds.Top -lt 0 -or $a.Bounds.Right -gt 1080 -or $a.Bounds.Bottom -gt 2460) {
            $offscreen.Add("$labelA $($a.Bounds.Raw)")
        }
        if ((Get-RectIntersectionArea -A $a.Bounds -B $cutoutRect) -gt 0) {
            $cutoutHits.Add("$labelA $($a.Bounds.Raw)")
        }
        if ($RequireSafeZones) {
            if ($a.Bounds.Left -lt 72 -or $a.Bounds.Right -gt 1008 -or $a.Bounds.Top -lt 120 -or $a.Bounds.Bottom -gt 2400) {
                $safeViolations.Add("$labelA $($a.Bounds.Raw)")
            }
        }
        if (($a.Clickable -or $a.LongClickable) -and $a.Bounds.Height -lt $MinTouchHeightPx) {
            $undersized.Add("$labelA height=$($a.Bounds.Height)px $($a.Bounds.Raw)")
        }

        for ($j = $i + 1; $j -lt $leaves.Count; $j++) {
            $b = $leaves[$j]
            $area = Get-RectIntersectionArea -A $a.Bounds -B $b.Bounds
            if ($area -gt 0) {
                $labelB = $b.Text
                if ([string]::IsNullOrWhiteSpace($labelB)) { $labelB = $b.Class }
                $overlaps.Add("$labelA $($a.Bounds.Raw) <-> $labelB $($b.Bounds.Raw) area=$area")
            }
        }
    }

    $passed = ($overlaps.Count -eq 0 -and $cutoutHits.Count -eq 0 -and $offscreen.Count -eq 0 -and $undersized.Count -eq 0)
    if ($RequireSafeZones -and $safeViolations.Count -gt 0) {
        $passed = $false
    }

    return [PSCustomObject]@{
        Passed             = $passed
        NodeCount          = $leaves.Count
        Overlaps           = $overlaps.ToArray()
        CutoutCollisions   = $cutoutHits.ToArray()
        OffscreenClips     = $offscreen.ToArray()
        SafeZoneViolations = $safeViolations.ToArray()
        UndersizedTargets  = $undersized.ToArray()
    }
}

function Get-PngImageAudit {
    param(
        [Parameter(Mandatory = $true)][string]$PngPath,
        [xml]$XmlDoc = $null,
        [string]$PackageFilter = ''
    )
    if (-not (Test-Path $PngPath)) {
        throw "PNG file not found: $PngPath"
    }
    Add-Type -AssemblyName System.Drawing
    $fileItem = Get-Item -Path $PngPath
    $sha256 = (Get-FileHash -Path $PngPath -Algorithm SHA256).Hash

    $bmp = [System.Drawing.Bitmap]::new($PngPath)
    try {
        $w = $bmp.Width
        $h = $bmp.Height
        $lumas = New-Object System.Collections.Generic.List[double]
        $stepX = 12
        $stepY = 12
        for ($y = 0; $y -lt $h; $y += $stepY) {
            for ($x = 0; $x -lt $w; $x += $stepX) {
                $px = $bmp.GetPixel($x, $y)
                $l = (0.2126 * $px.R + 0.7152 * $px.G + 0.0722 * $px.B) / 255.0
                $lumas.Add($l)
            }
        }

        $arr = $lumas.ToArray()
        $sum = 0.0
        foreach ($v in $arr) { $sum += $v }
        $mean = $sum / [Math]::Max(1, $arr.Count)
        $varSum = 0.0
        foreach ($v in $arr) {
            $d = $v - $mean
            $varSum += ($d * $d)
        }
        $stdDev = [Math]::Sqrt($varSum / [Math]::Max(1, $arr.Count))
        $sorted = @($arr | Sort-Object)
        $median = $sorted[[int][Math]::Floor($sorted.Count / 2)]
        $stdDev255 = $stdDev * 255.0

        $contrastSamples = New-Object System.Collections.Generic.List[object]
        $minContrast = 999.0
        if ($null -ne $XmlDoc) {
            $leaves = Get-VisibleLeafNodes -XmlDoc $XmlDoc -PackageFilter $PackageFilter
            foreach ($n in $leaves) {
                if ([string]::IsNullOrWhiteSpace($n.Text)) { continue }
                $l = [Math]::Max(0, $n.Bounds.Left)
                $t = [Math]::Max(0, $n.Bounds.Top)
                $r = [Math]::Min($w - 1, $n.Bounds.Right)
                $b = [Math]::Min($h - 1, $n.Bounds.Bottom)
                if ($r -le $l -or $b -le $t) { continue }

                $boxLumas = New-Object System.Collections.Generic.List[double]
                for ($yy = $t; $yy -le $b; $yy += 4) {
                    for ($xx = $l; $xx -le $r; $xx += 4) {
                        $c = $bmp.GetPixel($xx, $yy)
                        $lum = (0.2126 * $c.R + 0.7152 * $c.G + 0.0722 * $c.B) / 255.0
                        $boxLumas.Add($lum)
                    }
                }
                if ($boxLumas.Count -ge 4) {
                    $bSorted = @($boxLumas.ToArray() | Sort-Object)
                    $p10 = $bSorted[[int]([Math]::Floor(0.10 * ($bSorted.Count - 1)))]
                    $p95 = $bSorted[[int]([Math]::Floor(0.95 * ($bSorted.Count - 1)))]
                    $ratio = ($p95 + 0.05) / ($p10 + 0.05)
                    if ($ratio -lt $minContrast) { $minContrast = $ratio }
                    $contrastSamples.Add([PSCustomObject]@{
                        text           = $n.Text
                        p10_luma       = [Math]::Round($p10, 4)
                        p95_luma       = [Math]::Round($p95, 4)
                        luma_span      = [Math]::Round($p95 - $p10, 4)
                        contrast_ratio = [Math]::Round($ratio, 2)
                    })
                }
            }
        }
        if ($contrastSamples.Count -eq 0) { $minContrast = 0.0 }

        return [PSCustomObject]@{
            Width               = $w
            Height              = $h
            FileSizeBytes       = [int64]$fileItem.Length
            Sha256              = $sha256
            MeanLuma            = [Math]::Round($mean, 4)
            MedianLuma          = [Math]::Round($median, 4)
            StdDevLuma255       = [Math]::Round($stdDev255, 2)
            TextContrastSamples = $contrastSamples.ToArray()
            MinContrastRatio    = [Math]::Round($minContrast, 2)
        }
    } finally {
        $bmp.Dispose()
    }
}

function Get-HomeTextStructure {
    param(
        [Parameter(Mandatory = $true)][xml]$XmlDoc,
        [Parameter(Mandatory = $true)][string]$PackageName
    )
    $all = Select-UiNodes -XmlDoc $XmlDoc -XPath '//node' -PackageFilter $PackageName
    $textViews = @($all | Where-Object {
        $_.Class -eq 'android.widget.TextView' -and -not [string]::IsNullOrWhiteSpace($_.Text)
    } | Sort-Object { $_.Bounds.Top })

    $clockNode = $null
    $dateBatteryNode = $null
    $favorites = New-Object System.Collections.Generic.List[object]

    foreach ($tv in $textViews) {
        if ($null -eq $clockNode -and $tv.Bounds.CenterY -lt 850 -and $tv.Text -match '^\d{1,2}[:.]\d{2}(\s?[AP]\.?M\.?)?$') {
            $clockNode = $tv
            continue
        }
        if ($null -eq $dateBatteryNode -and $tv.Bounds.Top -lt 1000 -and $tv.Text -match '\b\d{1,3}%') {
            $dateBatteryNode = $tv
            continue
        }
        $favorites.Add($tv)
    }

    return [PSCustomObject]@{
        ClockNode       = $clockNode
        DateBatteryNode = $dateBatteryNode
        FavoriteNodes   = [object[]]$favorites.ToArray()
        AllNodes        = [object[]]$all
    }
}

function Get-DrawerVisibleAppNodes {
    param(
        [Parameter(Mandatory = $true)][xml]$XmlDoc,
        [Parameter(Mandatory = $true)][string]$PackageName
    )
    $all = Select-UiNodes -XmlDoc $XmlDoc -XPath '//node' -PackageFilter $PackageName
    $rows = New-Object System.Collections.Generic.List[object]
    foreach ($n in $all) {
        if ($n.Class -eq 'android.widget.EditText') { continue }
        if ($n.Scrollable) { continue }
        if ([string]::IsNullOrWhiteSpace($n.Text)) { continue }
        if ($n.Bounds.Top -lt 120) { continue }
        if ($n.Text -match '^(Search|Type to search|No apps|No matching apps)') { continue }
        $rows.Add($n)
    }
    $sortedRows = @($rows.ToArray() | Sort-Object { $_.Bounds.Top })
    return ,$sortedRows
}

function Collect-DrawerAllApps {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)][string]$PackageName,
        [Parameter(Mandatory = $true)][string]$DumpDir,
        [Parameter(Mandatory = $true)]$Tools,
        [int]$MaxScrolls = 22
    )
    $ordered = New-Object System.Collections.Generic.List[object]
    $seen = New-Object 'System.Collections.Generic.HashSet[string]'
    $stagnantCount = 0

    for ($step = 0; $step -le $MaxScrolls; $step++) {
        $xmlPath = Join-Path $DumpDir ("drawer_scan_$step.xml")
        $doc = Get-UiDumpXml -Serial $Serial -OutXmlPath $xmlPath -Tools $Tools
        $rows = Get-DrawerVisibleAppNodes -XmlDoc $doc -PackageName $PackageName
        $addedHere = 0
        foreach ($r in $rows) {
            if (-not $seen.Contains($r.Text)) {
                [void]$seen.Add($r.Text)
                $ordered.Add($r)
                $addedHere++
            }
        }
        if ($addedHere -eq 0) {
            $stagnantCount++
        } else {
            $stagnantCount = 0
        }
        if ($stagnantCount -ge 2) {
            break
        }
        Invoke-LauncherGesture -Serial $Serial -Gesture 'ScrollDrawerDown' -Tools $Tools
        Start-Sleep -Milliseconds 350
    }
    return ,$ordered.ToArray()
}

function Open-LauncherHome {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)][string]$Component,
        [Parameter(Mandatory = $true)]$Tools
    )
    [void](Start-ActivityWarm -Serial $Serial -Component $Component -Tools $Tools)
    Start-Sleep -Milliseconds 500
}

function Open-LauncherDrawer {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)][string]$PackageName,
        [Parameter(Mandatory = $true)][string]$Component,
        [Parameter(Mandatory = $true)][string]$DumpPath,
        [Parameter(Mandatory = $true)]$Tools
    )
    Open-LauncherHome -Serial $Serial -Component $Component -Tools $Tools
    Invoke-LauncherGesture -Serial $Serial -Gesture 'OpenDrawer' -Tools $Tools
    Start-Sleep -Milliseconds 500
    $doc = Get-UiDumpXml -Serial $Serial -OutXmlPath $DumpPath -Tools $Tools
    $edit = Select-UiNodes -XmlDoc $doc -XPath '//node[@class="android.widget.EditText"]' -PackageFilter $PackageName
    if ($edit.Count -eq 0) {
        Invoke-LauncherGesture -Serial $Serial -Gesture 'OpenDrawer' -Tools $Tools
        Start-Sleep -Milliseconds 600
        $doc = Get-UiDumpXml -Serial $Serial -OutXmlPath $DumpPath -Tools $Tools
    }
    return $doc
}

function Open-LauncherSettings {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)][string]$PackageName,
        [Parameter(Mandatory = $true)][string]$Component,
        [Parameter(Mandatory = $true)][string]$DumpPath,
        [Parameter(Mandatory = $true)]$Tools
    )
    Open-LauncherHome -Serial $Serial -Component $Component -Tools $Tools
    Invoke-LauncherGesture -Serial $Serial -Gesture 'LongPressHomeEmpty' -Tools $Tools
    Start-Sleep -Milliseconds 600
    $doc = Get-UiDumpXml -Serial $Serial -OutXmlPath $DumpPath -Tools $Tools
    $hit = Find-UiNodeByRegex -XmlDoc $doc -Pattern '(?i)(settings|home\s*app|alignment|text\s*size|theme)' -PackageFilter $PackageName
    if ($null -eq $hit) {
        Invoke-LongPress -Serial $Serial -X 950 -Y 500 -DurationMs 900 -Tools $Tools
        Start-Sleep -Milliseconds 600
        $doc = Get-UiDumpXml -Serial $Serial -OutXmlPath $DumpPath -Tools $Tools
    }
    return $doc
}

function Set-DrawerSearchQuery {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)][string]$PackageName,
        [Parameter(Mandatory = $true)][string]$Query,
        [Parameter(Mandatory = $true)][string]$DumpPath,
        [Parameter(Mandatory = $true)]$Tools
    )
    $doc = Get-UiDumpXml -Serial $Serial -OutXmlPath $DumpPath -Tools $Tools
    $editNodes = Select-UiNodes -XmlDoc $doc -XPath '//node[@class="android.widget.EditText"]' -PackageFilter $PackageName
    if ($editNodes.Count -eq 0) {
        throw 'Drawer search EditText not found.'
    }
    $edit = $editNodes[0]
    Tap-UiNode -Serial $Serial -Node $edit -Tools $Tools
    Start-Sleep -Milliseconds 250
    if (-not [string]::IsNullOrEmpty($edit.Text) -and $edit.Text -notmatch '^(Search|Type to search)') {
        Clear-DrawerSearchQuery -Serial $Serial -PackageName $PackageName -DumpPath $DumpPath -Tools $Tools
    }
    Invoke-InputText -Serial $Serial -Text $Query -Tools $Tools
    Start-Sleep -Milliseconds 450
    return (Get-UiDumpXml -Serial $Serial -OutXmlPath $DumpPath -Tools $Tools)
}

function Clear-DrawerSearchQuery {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)][string]$PackageName,
        [Parameter(Mandatory = $true)][string]$DumpPath,
        [Parameter(Mandatory = $true)]$Tools
    )
    $doc = Get-UiDumpXml -Serial $Serial -OutXmlPath $DumpPath -Tools $Tools
    $editNodes = Select-UiNodes -XmlDoc $doc -XPath '//node[@class="android.widget.EditText"]' -PackageFilter $PackageName
    if ($editNodes.Count -eq 0) { return $doc }
    $edit = $editNodes[0]
    $clearBtn = (Select-UiNodes -XmlDoc $doc -XPath '//node[@clickable="true"]' -PackageFilter $PackageName) | Where-Object {
        $_.Class -ne 'android.widget.EditText' -and
        $_.Bounds.Top -ge ($edit.Bounds.Top - 30) -and
        $_.Bounds.Bottom -le ($edit.Bounds.Bottom + 30) -and
        $_.Bounds.Left -ge ($edit.Bounds.Right - 180)
    } | Select-Object -First 1
    if ($null -ne $clearBtn) {
        Tap-UiNode -Serial $Serial -Node $clearBtn -Tools $Tools
    } else {
        Tap-UiNode -Serial $Serial -Node $edit -Tools $Tools
        Start-Sleep -Milliseconds 150
        $len = [Math]::Max(12, $edit.Text.Length + 2)
        for ($i = 0; $i -lt $len; $i++) {
            Invoke-KeyEvent -Serial $Serial -KeyCode 67 -Tools $Tools
        }
    }
    Start-Sleep -Milliseconds 400
    return (Get-UiDumpXml -Serial $Serial -OutXmlPath $DumpPath -Tools $Tools)
}

function Find-DrawerAppBySearch {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)][string]$PackageName,
        [Parameter(Mandatory = $true)][string]$Component,
        [Parameter(Mandatory = $true)][string]$AppQuery,
        [Parameter(Mandatory = $true)][string]$ResultRegex,
        [Parameter(Mandatory = $true)][string]$DumpPath,
        [Parameter(Mandatory = $true)]$Tools
    )
    [void](Open-LauncherDrawer -Serial $Serial -PackageName $PackageName -Component $Component -DumpPath $DumpPath -Tools $Tools)
    $doc = Set-DrawerSearchQuery -Serial $Serial -PackageName $PackageName -Query $AppQuery -DumpPath $DumpPath -Tools $Tools
    $rows = Get-DrawerVisibleAppNodes -XmlDoc $doc -PackageName $PackageName
    foreach ($r in $rows) {
        if ($r.Text -match $ResultRegex) {
            return [PSCustomObject]@{ Node = $r; XmlDoc = $doc }
        }
    }
    return [PSCustomObject]@{ Node = $null; XmlDoc = $doc }
}

function Select-SettingsItemByRegex {
    param(
        [Parameter(Mandatory = $true)][string]$Serial,
        [Parameter(Mandatory = $true)][string]$PackageName,
        [Parameter(Mandatory = $true)][string]$Pattern,
        [Parameter(Mandatory = $true)][string]$DumpPath,
        [Parameter(Mandatory = $true)]$Tools,
        [int]$MaxScrolls = 6
    )
    for ($i = 0; $i -le $MaxScrolls; $i++) {
        $doc = Get-UiDumpXml -Serial $Serial -OutXmlPath $DumpPath -Tools $Tools
        $node = Find-UiNodeByRegex -XmlDoc $doc -Pattern $Pattern -PackageFilter $PackageName
        if ($null -ne $node) {
            return [PSCustomObject]@{ Node = $node; XmlDoc = $doc }
        }
        Invoke-Swipe -Serial $Serial -X1 540 -Y1 1800 -X2 540 -Y2 700 -DurationMs 260 -Tools $Tools
        Start-Sleep -Milliseconds 350
    }
    return [PSCustomObject]@{ Node = $null; XmlDoc = $null }
}

Export-ModuleMember -Function *

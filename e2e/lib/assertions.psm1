Set-StrictMode -Version Latest

function New-TestResult {
    param(
        [Parameter(Mandatory = $true)][string]$Id,
        [Parameter(Mandatory = $true)][int]$Tier,
        [Parameter(Mandatory = $true)][string]$Feature,
        [Parameter(Mandatory = $true)][string]$Title,
        [Parameter(Mandatory = $true)][string]$Action,
        [Parameter(Mandatory = $true)][ValidateSet('PASS','FAIL','SKIP','ERROR')][string]$Status,
        [int64]$DurationMs = 0,
        [string]$Message = '',
        $Details = $null
    )
    return [PSCustomObject]@{
        id            = $Id
        tier          = $Tier
        feature       = $Feature
        title         = $Title
        action        = $Action
        status        = $Status
        duration_ms   = $DurationMs
        message       = $Message
        details       = $Details
        timestamp_utc = (Get-Date).ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ')
    }
}

function Fail-Assertion {
    param([Parameter(Mandatory = $true)][string]$Message)
    throw [System.InvalidOperationException]::new("ASSERTION_FAILED: $Message")
}

function Assert-True {
    param(
        [Parameter(Mandatory = $true)][bool]$Condition,
        [string]$Message = 'Expected condition to be true'
    )
    if (-not $Condition) {
        Fail-Assertion -Message $Message
    }
}

function Assert-False {
    param(
        [Parameter(Mandatory = $true)][bool]$Condition,
        [string]$Message = 'Expected condition to be false'
    )
    if ($Condition) {
        Fail-Assertion -Message $Message
    }
}

function Assert-Equal {
    param(
        $Expected,
        $Actual,
        [string]$Message = ''
    )
    if ($Expected -ne $Actual) {
        $prefix = ''
        if (-not [string]::IsNullOrWhiteSpace($Message)) { $prefix = "$Message - " }
        Fail-Assertion -Message "${prefix}Expected '$Expected', got '$Actual'"
    }
}

function Assert-NotEqual {
    param(
        $Disallowed,
        $Actual,
        [string]$Message = ''
    )
    if ($Disallowed -eq $Actual) {
        $prefix = ''
        if (-not [string]::IsNullOrWhiteSpace($Message)) { $prefix = "$Message - " }
        Fail-Assertion -Message "${prefix}Expected value not equal to '$Disallowed'"
    }
}

function Assert-LessThan {
    param(
        [double]$Actual,
        [double]$Limit,
        [string]$Message = ''
    )
    if (-not ($Actual -lt $Limit)) {
        $prefix = ''
        if (-not [string]::IsNullOrWhiteSpace($Message)) { $prefix = "$Message - " }
        Fail-Assertion -Message "${prefix}Expected $Actual < $Limit"
    }
}

function Assert-LessOrEqual {
    param(
        [double]$Actual,
        [double]$Limit,
        [string]$Message = ''
    )
    if (-not ($Actual -le $Limit)) {
        $prefix = ''
        if (-not [string]::IsNullOrWhiteSpace($Message)) { $prefix = "$Message - " }
        Fail-Assertion -Message "${prefix}Expected $Actual <= $Limit"
    }
}

function Assert-GreaterThan {
    param(
        [double]$Actual,
        [double]$Limit,
        [string]$Message = ''
    )
    if (-not ($Actual -gt $Limit)) {
        $prefix = ''
        if (-not [string]::IsNullOrWhiteSpace($Message)) { $prefix = "$Message - " }
        Fail-Assertion -Message "${prefix}Expected $Actual > $Limit"
    }
}

function Assert-GreaterOrEqual {
    param(
        [double]$Actual,
        [double]$Limit,
        [string]$Message = ''
    )
    if (-not ($Actual -ge $Limit)) {
        $prefix = ''
        if (-not [string]::IsNullOrWhiteSpace($Message)) { $prefix = "$Message - " }
        Fail-Assertion -Message "${prefix}Expected $Actual >= $Limit"
    }
}

function Assert-InRange {
    param(
        [double]$Actual,
        [double]$Min,
        [double]$Max,
        [string]$Message = ''
    )
    if ($Actual -lt $Min -or $Actual -gt $Max) {
        $prefix = ''
        if (-not [string]::IsNullOrWhiteSpace($Message)) { $prefix = "$Message - " }
        Fail-Assertion -Message "${prefix}Expected $Actual in [$Min, $Max]"
    }
}

function Assert-Match {
    param(
        [AllowEmptyString()][string]$Text,
        [Parameter(Mandatory = $true)][string]$Pattern,
        [string]$Message = ''
    )
    if ($null -eq $Text) { $Text = '' }
    if (-not ($Text -match $Pattern)) {
        $prefix = ''
        if (-not [string]::IsNullOrWhiteSpace($Message)) { $prefix = "$Message - " }
        Fail-Assertion -Message "${prefix}Text did not match pattern '$Pattern'"
    }
}

function Assert-NotMatch {
    param(
        [AllowEmptyString()][string]$Text,
        [Parameter(Mandatory = $true)][string]$Pattern,
        [string]$Message = ''
    )
    if ($null -eq $Text) { $Text = '' }
    if ($Text -match $Pattern) {
        $prefix = ''
        if (-not [string]::IsNullOrWhiteSpace($Message)) { $prefix = "$Message - " }
        Fail-Assertion -Message "${prefix}Text unexpectedly matched pattern '$Pattern'"
    }
}

function Assert-ExternalAppFocus {
    param(
        [AllowEmptyString()][string]$CurrentFocus = '',
        [Parameter(Mandatory = $true)][string]$LauncherPackage,
        [string]$Message = ''
    )
    $prefix = ''
    if (-not [string]::IsNullOrWhiteSpace($Message)) { $prefix = "$Message - " }
    Assert-True (-not [string]::IsNullOrWhiteSpace($CurrentFocus) -and $CurrentFocus -ne 'null') "${prefix}CurrentFocus was empty/null"
    Assert-Match -Text $CurrentFocus -Pattern '^[A-Za-z0-9_.]+/' "${prefix}CurrentFocus '$CurrentFocus' is not a valid component"
    Assert-NotMatch -Text $CurrentFocus -Pattern ([regex]::Escape($LauncherPackage)) $Message
}

function Assert-ContainsText {
    param(
        [AllowEmptyString()][string]$Haystack,
        [Parameter(Mandatory = $true)][string]$Needle,
        [string]$Message = ''
    )
    if ($null -eq $Haystack) { $Haystack = '' }
    if ($Haystack.IndexOf($Needle, [System.StringComparison]::OrdinalIgnoreCase) -lt 0) {
        $prefix = ''
        if (-not [string]::IsNullOrWhiteSpace($Message)) { $prefix = "$Message - " }
        Fail-Assertion -Message "${prefix}Expected text to contain '$Needle'"
    }
}

function Assert-ExcludesText {
    param(
        [AllowEmptyString()][string]$Haystack,
        [Parameter(Mandatory = $true)][string]$Needle,
        [string]$Message = ''
    )
    if ($null -eq $Haystack) { $Haystack = '' }
    if ($Haystack.IndexOf($Needle, [System.StringComparison]::OrdinalIgnoreCase) -ge 0) {
        $prefix = ''
        if (-not [string]::IsNullOrWhiteSpace($Message)) { $prefix = "$Message - " }
        Fail-Assertion -Message "${prefix}Expected text NOT to contain '$Needle'"
    }
}

function Invoke-TestCaseWrapper {
    param(
        [Parameter(Mandatory = $true)]$TestCase,
        [Parameter(Mandatory = $true)][scriptblock]$Handler,
        [Parameter(Mandatory = $true)]$Context
    )
    $sw = [System.Diagnostics.Stopwatch]::StartNew()
    try {
        $detail = & $Handler $TestCase $Context
        $sw.Stop()
        $msg = 'Passed'
        if ($detail -is [string] -and -not [string]::IsNullOrWhiteSpace($detail)) {
            $msg = $detail
        } elseif ($null -ne $detail -and ($detail.PSObject.Properties.Name -contains 'message')) {
            $msg = [string]$detail.message
        }
        return (New-TestResult -Id $TestCase.id -Tier ([int]$TestCase.tier) -Feature $TestCase.feature -Title $TestCase.title -Action $TestCase.action -Status 'PASS' -DurationMs $sw.ElapsedMilliseconds -Message $msg -Details $detail)
    } catch {
        $sw.Stop()
        $errMsg = $_.Exception.Message
        $status = 'ERROR'
        if ($errMsg.StartsWith('ASSERTION_FAILED:')) {
            $status = 'FAIL'
        }
        return (New-TestResult -Id $TestCase.id -Tier ([int]$TestCase.tier) -Feature $TestCase.feature -Title $TestCase.title -Action $TestCase.action -Status $status -DurationMs $sw.ElapsedMilliseconds -Message $errMsg -Details @{ stack = $_.ScriptStackTrace })
    }
}

Export-ModuleMember -Function *
param(
    [string]$OutputApkPath = (Join-Path $env:TEMP 'e2edummy\e2edummy.apk')
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$e2eRoot = Split-Path -Parent $PSScriptRoot
Import-Module (Join-Path $e2eRoot 'lib\common.psm1') -Force

$tools = Get-SdkToolPaths
foreach ($req in @($tools.Aapt2, $tools.Javac, $tools.D8, $tools.ZipAlign, $tools.ApkSigner, $tools.Keytool, $tools.AndroidJar)) {
    if ([string]::IsNullOrWhiteSpace($req) -or -not (Test-Path $req)) {
        throw "Required SDK/JDK tool missing for dummy APK build: $req"
    }
}

$workDir = Join-Path $env:TEMP 'e2edummy_build'
if (Test-Path $workDir) {
    Remove-Item -Path $workDir -Recurse -Force
}
$srcDir = Join-Path $workDir 'src\com\lightweight\launcher\e2edummy'
$clsDir = Join-Path $workDir 'classes'
$dexDir = Join-Path $workDir 'dex'
$outDir = Split-Path -Parent $OutputApkPath
New-Item -ItemType Directory -Force -Path $srcDir, $clsDir, $dexDir, $outDir | Out-Null

$manifestXml = @'
<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android"
    package="com.lightweight.launcher.e2edummy"
    android:versionCode="1"
    android:versionName="1.0">
    <uses-sdk android:minSdkVersion="31" android:targetSdkVersion="35" />
    <application android:label="E2EDummy" android:allowBackup="false">
        <activity
            android:name=".DummyActivity"
            android:exported="true"
            android:label="E2EDummy">
            <intent-filter>
                <action android:name="android.intent.action.MAIN" />
                <category android:name="android.intent.category.LAUNCHER" />
            </intent-filter>
        </activity>
    </application>
</manifest>
'@

$javaSrc = @'
package com.lightweight.launcher.e2edummy;

import android.app.Activity;
import android.os.Bundle;
import android.widget.TextView;

public class DummyActivity extends Activity {
    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        TextView tv = new TextView(this);
        tv.setText("E2E Dummy App");
        setContentView(tv);
    }
}
'@

$manifestPath = Join-Path $workDir 'AndroidManifest.xml'
$javaPath = Join-Path $srcDir 'DummyActivity.java'
[System.IO.File]::WriteAllText($manifestPath, $manifestXml, [System.Text.UTF8Encoding]::new($false))
[System.IO.File]::WriteAllText($javaPath, $javaSrc, [System.Text.UTF8Encoding]::new($false))

$unalignedApk = Join-Path $workDir 'unaligned.apk'
$alignedApk = Join-Path $workDir 'aligned.apk'
$keystorePath = Join-Path $workDir 'debug.keystore'

$rLink = Invoke-NativeTool -FilePath $tools.Aapt2 -Arguments @('link', '-o', $unalignedApk, '-I', $tools.AndroidJar, '--manifest', $manifestPath)
if ($rLink.ExitCode -ne 0) { throw "aapt2 link failed: $($rLink.StdErr)" }

$rJavac = Invoke-NativeTool -FilePath $tools.Javac -Arguments @('-source', '17', '-target', '17', '-cp', $tools.AndroidJar, '-d', $clsDir, $javaPath)
if ($rJavac.ExitCode -ne 0) { throw "javac failed: $($rJavac.StdErr)" }

$classFile = Join-Path $clsDir 'com\lightweight\launcher\e2edummy\DummyActivity.class'
$rD8 = Invoke-NativeTool -FilePath $tools.D8 -Arguments @('--min-api', '31', '--lib', $tools.AndroidJar, '--output', $dexDir, $classFile)
if ($rD8.ExitCode -ne 0) { throw "d8 failed: $($rD8.StdErr)" }

Add-Type -AssemblyName System.IO.Compression.FileSystem
$zip = [System.IO.Compression.ZipFile]::Open($unalignedApk, [System.IO.Compression.ZipArchiveMode]::Update)
try {
    $dexFile = Join-Path $dexDir 'classes.dex'
    [void][System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, $dexFile, 'classes.dex')
} finally {
    $zip.Dispose()
}

$rZip = Invoke-NativeTool -FilePath $tools.ZipAlign -Arguments @('-f', '4', $unalignedApk, $alignedApk)
if ($rZip.ExitCode -ne 0) { throw "zipalign failed: $($rZip.StdErr)" }

$rKey = Invoke-NativeTool -FilePath $tools.Keytool -Arguments @('-genkeypair', '-v', '-keystore', $keystorePath, '-storepass', 'android', '-alias', 'e2edebug', '-keypass', 'android', '-keyalg', 'RSA', '-keysize', '2048', '-validity', '1000', '-dname', 'CN=E2EDummy,O=Android,C=US')
if ($rKey.ExitCode -ne 0) { throw "keytool failed: $($rKey.StdErr)" }

$rSign = Invoke-NativeTool -FilePath $tools.ApkSigner -Arguments @('sign', '--ks', $keystorePath, '--ks-pass', 'pass:android', '--key-pass', 'pass:android', '--out', $OutputApkPath, $alignedApk)
if ($rSign.ExitCode -ne 0) { throw "apksigner failed: $($rSign.StdErr)" }

Write-Output $OutputApkPath

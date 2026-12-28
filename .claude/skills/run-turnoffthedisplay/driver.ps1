#requires -Version 7.4
# 起動から 5 秒でディスプレイを消すアプリを、撮影して必ず取り消す driver（物理マウス・キーボードは使わない）。
# 使い方: pwsh -NoProfile -File driver.ps1 cancel [出力png]
# 起動・撮影・キャンセルを 1 回で行う。起動から 3.5 秒を超えたら、消灯より前にプロセスを強制終了する。
param(
    [Parameter(Mandatory)][ValidateSet('cancel')][string]$Command,
    [string]$Target,
    [switch]$OnDesktop   # 内部用。別デスクトップの中で動いている印
)

# ── 設定欄 ──
$Name = 'TurnOffTheDisplay'                                            # 一時フォルダー名
$Exe = 'bin/Release/net11.0-windows8.0/TurnOffTheDisplay.exe'          # リポジトリ直下からの相対
$MainTitle = '^ディスプレイ'                                           # 起動完了とみなすウィンドウ名（正規表現）
$Work = Join-Path $env:TEMP "run-skills\$Name"
$ProfileDir = Join-Path $Work 'profile'
$AppEnv = @{ USERPROFILE = $ProfileDir }
$KillAfterMs = 3500                                                    # 消灯は起動の 5 秒より後。これより延ばさない
# ── 設定欄ここまで ──

$ErrorActionPreference = 'Stop'
$Repo = (Resolve-Path (Join-Path $PSScriptRoot '../../..')).Path

Add-Type -AssemblyName System.Drawing.Common
Add-Type -TypeDefinition @'
using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.Runtime.InteropServices;
using System.Text;
using System.Threading;
public static class DesktopHost {
    [StructLayout(LayoutKind.Sequential, CharSet = CharSet.Unicode)] struct SI { public int cb; public string r, desktop, title; public int x, y, xs, ys, xc, yc, fill, flags; public short show, cb2; public IntPtr r2, i, o, e; }
    [StructLayout(LayoutKind.Sequential)] struct PI { public IntPtr p, t; public int pid, tid; }
    [DllImport("user32.dll", CharSet = CharSet.Unicode, SetLastError = true)] static extern IntPtr CreateDesktopW(string n, IntPtr d, IntPtr m, uint f, uint access, IntPtr sa);
    [DllImport("user32.dll")] static extern bool CloseDesktop(IntPtr h);
    [DllImport("kernel32.dll", CharSet = CharSet.Unicode, SetLastError = true)] static extern bool CreateProcessW(string a, StringBuilder c, IntPtr pa, IntPtr ta, bool inherit, uint flags, IntPtr env, string dir, ref SI si, out PI pi);
    [DllImport("kernel32.dll")] static extern uint WaitForSingleObject(IntPtr h, uint ms);
    [DllImport("kernel32.dll")] static extern bool GetExitCodeProcess(IntPtr h, out int code);
    [DllImport("kernel32.dll")] static extern bool CloseHandle(IntPtr h);
    // 指定名のデスクトップ（無ければ作る）でコマンドを実行し、終了コードを返す
    public static int Run(string name, string cmd) {
        IntPtr d = CreateDesktopW(name, IntPtr.Zero, IntPtr.Zero, 0, 0x10000000, IntPtr.Zero);
        if (d == IntPtr.Zero) throw new System.ComponentModel.Win32Exception();
        try {
            var si = new SI { desktop = @"WinSta0\" + name }; si.cb = Marshal.SizeOf<SI>();
            PI pi;
            if (!CreateProcessW(null, new StringBuilder(cmd), IntPtr.Zero, IntPtr.Zero, false, 0x08000000, IntPtr.Zero, null, ref si, out pi)) throw new System.ComponentModel.Win32Exception();
            WaitForSingleObject(pi.p, 0xFFFFFFFF);
            int code; GetExitCodeProcess(pi.p, out code);
            CloseHandle(pi.t); CloseHandle(pi.p);
            return code;
        } finally { CloseDesktop(d); }
    }
}
public static class Watchdog {
    public static volatile bool Fired;
    // PowerShell 側が 処理が止まっていても効くよう、別スレッドで強制終了する
    public static void Arm(Process p, int ms) {
        var t = new Thread(() => { if (!p.WaitForExit(Math.Max(0, ms))) { Fired = true; p.Kill(); } });
        t.IsBackground = false; t.Start();
    }
}
public static class Win {
    delegate bool EnumProc(IntPtr h, IntPtr l);
    [DllImport("user32.dll")] static extern bool EnumWindows(EnumProc p, IntPtr l);
    [DllImport("user32.dll")] static extern bool IsWindowVisible(IntPtr h);
    [DllImport("user32.dll")] static extern uint GetWindowThreadProcessId(IntPtr h, out uint pid);
    [DllImport("user32.dll", CharSet = CharSet.Unicode)] static extern int GetWindowText(IntPtr h, StringBuilder s, int n);
    [DllImport("user32.dll")] public static extern bool SetProcessDpiAwarenessContext(IntPtr v);
    [DllImport("user32.dll")] public static extern bool GetWindowRect(IntPtr h, out RECT r);
    [DllImport("user32.dll")] public static extern bool PrintWindow(IntPtr h, IntPtr hdc, uint flags);
    [DllImport("user32.dll")] public static extern bool PostMessage(IntPtr h, uint m, IntPtr w, IntPtr l);
    [StructLayout(LayoutKind.Sequential)] public struct RECT { public int L, T, R, B; }
    public static IntPtr[] Windows(uint pid) {
        var list = new List<IntPtr>();
        EnumWindows((h, l) => { uint p; GetWindowThreadProcessId(h, out p); if (p == pid && IsWindowVisible(h)) list.Add(h); return true; }, IntPtr.Zero);
        return list.ToArray();
    }
    public static string Title(IntPtr h) { var s = new StringBuilder(512); GetWindowText(h, s, 512); return s.ToString(); }
}
'@
# 本人の画面にウィンドウを出さないため、自分自身を専用の Windows デスクトップで動かし直す。起動したアプリもそこに出る
if (-not $OnDesktop) {
    New-Item -ItemType Directory -Force $Work | Out-Null
    $log = Join-Path $Work "driver-$PID.log"
    $q = { param($s) "'" + ($s -replace "'", "''") + "'" }
    if ($Target) { $Target = [IO.Path]::GetFullPath($Target, $PWD.Path) }
    $call = "& $(& $q $PSCommandPath) $Command -OnDesktop"
    if ($Target) { $call += " -Target $(& $q $Target)" }
    $code = "try { $call *> $(& $q $log); exit 0 } catch { `$_ | Out-String | Add-Content -LiteralPath $(& $q $log); exit 1 }"
    $b64 = [Convert]::ToBase64String([Text.Encoding]::Unicode.GetBytes($code))
    $exit = [DesktopHost]::Run('run-skills', "`"$PSHOME\pwsh.exe`" -NoProfile -EncodedCommand $b64")
    if (Test-Path $log) { Get-Content -LiteralPath $log; Remove-Item -LiteralPath $log }
    exit $exit
}
[void][Win]::SetProcessDpiAwarenessContext([IntPtr](-4))

$path = Join-Path $Repo $Exe
if (-not (Test-Path $path)) { throw "実行ファイルが無い（先にビルドする）: $Exe" }
'AppData\Local', 'AppData\Roaming' | ForEach-Object { New-Item -ItemType Directory -Force (Join-Path $ProfileDir $_) | Out-Null }
$out = if ($Target) { $Target } else { Join-Path $Work 'countdown.png' }
New-Item -ItemType Directory -Force (Split-Path $out) | Out-Null

$clock = [Diagnostics.Stopwatch]::StartNew()
$p = Start-Process -FilePath $path -PassThru -Environment $AppEnv -WorkingDirectory $Work `
    -RedirectStandardOutput (Join-Path $Work 'stdout.log') -RedirectStandardError (Join-Path $Work 'stderr.log')
try {
    [Watchdog]::Arm($p, $KillAfterMs - [int]$clock.ElapsedMilliseconds)
    do {
        if ($p.HasExited) { throw "キャンセル前に終了した（$($clock.ElapsedMilliseconds) ms）" }
        $h = [Win]::Windows($p.Id) | Where-Object { [Win]::Title($_) -match $MainTitle } | Select-Object -First 1
        if (-not $h) { Start-Sleep -Milliseconds 100 }
    } while (-not $h)

    Start-Sleep -Milliseconds 300   # 描画を待つ
    $r = [Win+RECT]::new()
    [void][Win]::GetWindowRect($h, [ref]$r)
    $bmp = [System.Drawing.Bitmap]::new($r.R - $r.L, $r.B - $r.T)
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $hdc = $g.GetHdc()
    [void][Win]::PrintWindow($h, $hdc, 2)
    $g.ReleaseHdc($hdc)
    $g.Dispose()
    $bmp.Save($out)
    $bmp.Dispose()
    "shot: $out"

    # ウィンドウへ ESC のキーメッセージを直接送る（実キーボードは使わない）。lParam はスキャンコード 1
    [void][Win]::PostMessage($h, 0x0100, [IntPtr]0x1B, [IntPtr]0x00010001)           # WM_KEYDOWN
    [void][Win]::PostMessage($h, 0x0101, [IntPtr]0x1B, [IntPtr]([long]0xC0010001))   # WM_KEYUP
    [void]$p.WaitForExit(2000)
    if (-not $p.HasExited -or [Watchdog]::Fired -or $p.ExitCode -ne 0) { throw "キャンセルで終了せず、強制終了した（watchdog=$([Watchdog]::Fired) exited=$($p.HasExited) exit=$(if ($p.HasExited) { $p.ExitCode }) elapsed=$($clock.ElapsedMilliseconds) ms）" }
    "cancelled: pid=$($p.Id) exit=$($p.ExitCode) elapsed=$($clock.ElapsedMilliseconds) ms"
}
finally {
    if (-not $p.HasExited) { $p.Kill(); $p.WaitForExit() }
}

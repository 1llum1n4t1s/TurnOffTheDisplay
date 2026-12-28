---
name: run-turnoffthedisplay
description: TurnOffTheDisplay（ディスプレイ＠OFF、5秒後に画面を消す Avalonia アプリ）のビルド、起動、実行、スクリーンショット、動作確認を行うときに使う。
---

**起動すると 5 秒後にディスプレイが消える。アプリや `dotnet run` を直接起動せず、必ず `.claude/skills/run-turnoffthedisplay/driver.ps1` を使う。**
driver は起動、撮影、ESC のメッセージ送付を 1 回で行い、起動から 3.5 秒を超えたら強制終了する。専用の Windows デスクトップ（`run-skills`）で動くので使用中の画面には出ない（消灯は別デスクトップでも起きるので、3.5 秒は延ばさない）。マウスもキーボードも奪わない。
コマンドはすべてリポジトリ直下の pwsh で実行する。必要なもの: Windows x64、.NET 11 SDK。

## ビルド

lock ファイルが SDK より古く、`--locked-mode` の復元は NU1004 で失敗する。追跡ファイルを変えないよう、lock を一時フォルダーへ逃がして復元する。

```powershell
$w = "$env:TEMP\run-skills\TurnOffTheDisplay"
New-Item -ItemType Directory -Force $w | Out-Null
dotnet restore TurnOffTheDisplay.csproj --force-evaluate -p:NuGetLockFilePath="$w\packages.lock.json"
dotnet build TurnOffTheDisplay.csproj -c Release --no-restore
```

## 起動して取り消す

```powershell
pwsh -NoProfile -File .claude/skills/run-turnoffthedisplay/driver.ps1 cancel "$env:TEMP\run-skills\TurnOffTheDisplay\countdown.png"
```

`cancelled: ... exit=0` が出て、`countdown.png` にカウントダウンの数字と「キャンセル (ESC)」が写れば成功。画像は開いて確かめる。

テストプロジェクトは無い。検証はビルドの成功。

## 注意

- UI Automation の `Invoke` でキャンセルボタンを押すと「認識できないエラーです。」になり取り消せない。ウィンドウへ ESC のキーメッセージを送る。

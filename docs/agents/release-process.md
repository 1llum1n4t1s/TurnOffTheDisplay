# リリース

通常のリリースは GitHub Actions の `.github/workflows/release.yml` で行う。正規の入口は `/vava` スキル（版の更新 → 版タグ → リリース）。ワークフローは `scripts/release-local.ps1` を実行するため、ローカル実行と同じ手順になる。

## 起動と確認

- main の commit に付けた軽量タグ `v<版>` の push で起動する（ブランチでは起動しない）。同じタグの再実行は `gh workflow run release.yml --ref v<版>`。GitHub Release は作らない。
- `-f skip_upload=true` は配信せず、署名済み成果物だけを Actions に残す。
- 完了は `vigilia watch HEAD` で確認する（GraphQL で取得して REST の枠を使わず、複数セッションで結果を共有できるため）。
- `guard` ジョブ（タグの形・軽量タグが同じ commit を指すこと・main の祖先であること・`Directory.Build.props` の版との一致）と `verify` ジョブ（`dotnet-build.yml` を `workflow_call` で実行）が通った場合だけ配信へ進む。
- Environment `release` の Secrets（`SIGILUNE_EMAIL` / `SIGILUNE_TOTP_URI` / `CLOUDFLARE_API_TOKEN`）を読むのはこのワークフローだけ。終了時に `sigilune logout` する。

## 署名と前提

- 署名は [Sigilune](https://github.com/1llum1n4t1s/Sigilune)（Certum SimplySign のクラウド鍵を signtool `/dlib` で使う CLI。SimplySign Desktop とコードの手入力は不要）。共通関数は `scripts/Sigilune.Common.ps1`。
- 実行ファイルは `SIGILUNE_EXE` → PATH → `%USERPROFILE%\.local\Sigilune\bin\sigilune.exe` の順に探す。ローカルは `sigilune setup` 済みであること。
- Velopack は `--signTemplate "<sigilune> sign {{file}}"` で署名し、Sigilune が有効性・署名者・タイムスタンプを検証する。
- `Directory.Build.props` の `<Version>` が目的の版であること。
- Cloudflare の認証は環境変数 `CLOUDFLARE_API_TOKEN`、無ければ `D:\Dev\Secret\secrets.json` の `cloudflare.api_token`。
- `vpk` はリリース時に NuGet の最新安定版へ解決する（版を固定しない）。R2 への配信は `scripts/R2Distribution.Common.ps1`（PowerShell 7.2 以上 / .NET）で行い、Node.js・pnpm・Wrangler は使わない。

## ローカル実行（検証・再開用）

```bash
pwsh -NoProfile -File scripts/release-local.ps1               # ビルド + 署名 + R2 upload + 旧 nupkg の削除
pwsh -NoProfile -File scripts/release-local.ps1 -SkipUpload   # ビルド + 署名のみ
```

先にリポジトリルートでクラウドログインを確認し、成功した場合だけ実行する（スクリプトもビルド前に同じ確認をする）。失敗したら `sigilune status` で登録を確認するよう案内する。ログインの自動再試行と、署名を省いた続行はしない。

```powershell
$sigilune = if ($env:SIGILUNE_EXE) { $env:SIGILUNE_EXE } else { Join-Path $env:USERPROFILE '.local\Sigilune\bin\sigilune.exe' }
& $sigilune login
if ($LASTEXITCODE -eq 0) { pwsh -NoProfile -File scripts/release-local.ps1 } else { throw 'Sigilune でクラウドにログインできなかったよ。sigilune status で登録を確認してから /vava を再実行してね' }
```

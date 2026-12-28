# 変更履歴

Git のバージョン記録・コミット差分と既存の変更履歴をもとに、確認できた版ごとの変更点をまとめています。「Git 記録日」は公開日ではありません。番号の欠番だけから未確認のリリースは補っていません。

## 未リリース

- 旧配信ドメイン nephilim.jp の配信を終了。2.0.32 以前は自動更新できないため、公式サイトの `Setup.exe` で入れ直す必要がある

## [2.0.37] — Git 記録日: 2026-11-18

- 配信の起動を release ブランチから、main のコミットに付けた版タグ（`v<版>`）の push へ変更

## [2.0.36] — Git 記録日: 2026-11-18

- 動作基盤を .NET 11 へ更新

## [2.0.35] — Git 記録日: 2026-08-11

- アプリアイコンを水色基調のネオングラスデザインへ刷新
- 作者表記を屋号 Kagayoi へ統一

出典: [版の記録](https://github.com/1llum1n4t1s/TurnOffTheDisplay/commit/b76a6f876846bcc29c403b45c7616251910dd904) / [変更差分](https://github.com/1llum1n4t1s/TurnOffTheDisplay/compare/3def3ff5677f67379f1c4bc357c18fb6ea74f772...b76a6f876846bcc29c403b45c7616251910dd904)。

## [2.0.34] — Git 記録日: 2026-08-06

- wrangler を 4.114.0 → 4.119.0 へ更新
- Avalonia 12.1.0 → 12.1.1 へ更新

出典: [版の記録](https://github.com/1llum1n4t1s/TurnOffTheDisplay/commit/3def3ff5677f67379f1c4bc357c18fb6ea74f772) / [変更差分](https://github.com/1llum1n4t1s/TurnOffTheDisplay/compare/4125f22a62e642c6f057d274a57f7e8ace1569b8...3def3ff5677f67379f1c4bc357c18fb6ea74f772)。

## [2.0.33] — Git 記録日: 2026-07-27

- R2 の旧配布物 cleanup をバージョン世代ベースへ変更
- AppUserModelId を明示設定してトースト通知の同一性を保つ
- 配信ドメインを nephilim.jp から kagayoi.com へ移行
- ローカルAOTリリースのWindows判定を明示

出典: [版の記録](https://github.com/1llum1n4t1s/TurnOffTheDisplay/commit/4125f22a62e642c6f057d274a57f7e8ace1569b8) / [変更差分](https://github.com/1llum1n4t1s/TurnOffTheDisplay/compare/503a6a89ce71b756ae406ee58d5d56b1e36ec873...4125f22a62e642c6f057d274a57f7e8ace1569b8)。

## [2.0.32] — Git 記録日: 2026-07-18

- スタートメニューと更新配信を改善

出典: [版の記録](https://github.com/1llum1n4t1s/TurnOffTheDisplay/commit/503a6a89ce71b756ae406ee58d5d56b1e36ec873) / [変更差分](https://github.com/1llum1n4t1s/TurnOffTheDisplay/compare/c3eac2d68a2401b80d5288df205ecd8479e11412...503a6a89ce71b756ae406ee58d5d56b1e36ec873)。

## [2.0.31] — Git 記録日: 2026-06-17

- 不要な依存を除いて配布サイズを削減し、ウィンドウ操作と Esc キー処理を整理。サイレント更新にタイムアウトを追加。

出典: [版の記録](https://github.com/1llum1n4t1s/TurnOffTheDisplay/commit/c3eac2d68a2401b80d5288df205ecd8479e11412) / [変更差分](https://github.com/1llum1n4t1s/TurnOffTheDisplay/compare/cb52440ddbf2d8811762302d3ee63b970c06a585...c3eac2d68a2401b80d5288df205ecd8479e11412)。

## [2.0.30] — Git 記録日: 2026-06-12

- 配布物のコード署名を導入し、Velopack と製品紹介ページを更新。

出典: [版の記録](https://github.com/1llum1n4t1s/TurnOffTheDisplay/commit/cb52440ddbf2d8811762302d3ee63b970c06a585) / [変更差分](https://github.com/1llum1n4t1s/TurnOffTheDisplay/compare/ca9c1da313eda9308b1cf42a4d924ba3d74090f7...cb52440ddbf2d8811762302d3ee63b970c06a585)。

## [2.0.29] — Git 記録日: 2026-06-01

- Velopack 配信元を GitHub Releases から Cloudflare R2 に切替

出典: [版の記録](https://github.com/1llum1n4t1s/TurnOffTheDisplay/commit/ca9c1da313eda9308b1cf42a4d924ba3d74090f7) / [変更差分](https://github.com/1llum1n4t1s/TurnOffTheDisplay/compare/95983200310a92738b40963f595442e61e51f675...ca9c1da313eda9308b1cf42a4d924ba3d74090f7)。

## [2.0.28] — Git 記録日: 2026-03-12

- バージョンを 2.0.28 に更新
- スタートメニューのカスタムショートカット処理を削除

出典: [版の記録](https://github.com/1llum1n4t1s/TurnOffTheDisplay/commit/95983200310a92738b40963f595442e61e51f675) / [変更差分](https://github.com/1llum1n4t1s/TurnOffTheDisplay/compare/581eb409cd733f74bc68b8c126f09448275daf2e...95983200310a92738b40963f595442e61e51f675)。

## [2.0.24] — Git 記録日: 2026-03-12

- バージョンを 2.0.24 に更新
- ショートカット作成時のPowerShellエンコーディング問題を修正

出典: [版の記録](https://github.com/1llum1n4t1s/TurnOffTheDisplay/commit/581eb409cd733f74bc68b8c126f09448275daf2e) / [変更差分](https://github.com/1llum1n4t1s/TurnOffTheDisplay/compare/673da4f23e643c9069d1f2de480bd0de8f823a3b...581eb409cd733f74bc68b8c126f09448275daf2e)。

## [2.0.22] — Git 記録日: 2026-03-12

- スタートメニューショートカット作成の信頼性を改善

出典: [版の記録](https://github.com/1llum1n4t1s/TurnOffTheDisplay/commit/673da4f23e643c9069d1f2de480bd0de8f823a3b) / [変更差分](https://github.com/1llum1n4t1s/TurnOffTheDisplay/compare/65a9a64d8794f3bb8936bd134314fbb9473f6fbf...673da4f23e643c9069d1f2de480bd0de8f823a3b)。

## [2.0.20] — Git 記録日: 2026-03-12

- スタートメニューにフォルダ構成でショートカットを作成

出典: [版の記録](https://github.com/1llum1n4t1s/TurnOffTheDisplay/commit/65a9a64d8794f3bb8936bd134314fbb9473f6fbf) / [変更差分](https://github.com/1llum1n4t1s/TurnOffTheDisplay/compare/8c1eb431830265805e07467defec5165e3a189ac...65a9a64d8794f3bb8936bd134314fbb9473f6fbf)。

## [2.0.18] — Git 記録日: 2026-03-12

- Vector申請対応・コード品質改善

出典: [版の記録](https://github.com/1llum1n4t1s/TurnOffTheDisplay/commit/8c1eb431830265805e07467defec5165e3a189ac) / [変更差分](https://github.com/1llum1n4t1s/TurnOffTheDisplay/compare/31c8d04e2176e3bc5bacf87dfde4c891e47545db...8c1eb431830265805e07467defec5165e3a189ac)。

## [2.0.14] — Git 記録日: 2026-02-21

- 画面消灯の起動を待たせないよう、通常起動時の更新確認を外し、Windows ログイン時の更新確認へ統一。Avalonia を更新。

出典: [版の記録](https://github.com/1llum1n4t1s/TurnOffTheDisplay/commit/31c8d04e2176e3bc5bacf87dfde4c891e47545db) / [変更差分](https://github.com/1llum1n4t1s/TurnOffTheDisplay/compare/9a97ec403e6b3e959ca28f94f533b1be707e4d78...31c8d04e2176e3bc5bacf87dfde4c891e47545db)。

## [2.0.12] — Git 記録日: 2026-02-21

- 画面を WPF から Avalonia へ移行し、カウントダウン処理と表示を整理。
- Windows ログイン時の更新確認とスタートアップ登録を追加。

出典: [版の記録](https://github.com/1llum1n4t1s/TurnOffTheDisplay/commit/9a97ec403e6b3e959ca28f94f533b1be707e4d78) / [変更差分](https://github.com/1llum1n4t1s/TurnOffTheDisplay/compare/dd8aef7989b1a2bfe257994c76dd5bf85e659338...9a97ec403e6b3e959ca28f94f533b1be707e4d78)。

## [2.0.1] — Git 記録日: 2026-01-13

- CI用の.NETビルドワークフローを追加
- Velopack更新フローと公開手順を整備
- releasesブランチ向けのVelopack公開フローを追加
- Velopackの自動更新を統合
- Update .gitignore
- .netバージョン変更

出典: [版の記録](https://github.com/1llum1n4t1s/TurnOffTheDisplay/commit/dd8aef7989b1a2bfe257994c76dd5bf85e659338) / [変更差分](https://github.com/1llum1n4t1s/TurnOffTheDisplay/compare/9176a1a9b8d9eb74609313a87211a0091ea0e470...dd8aef7989b1a2bfe257994c76dd5bf85e659338)。

## [2.0.0] — Git 記録日: 2024-10-14

- カウントダウン後にディスプレイを消灯する WPF アプリを追加。

出典: [版の記録](https://github.com/1llum1n4t1s/TurnOffTheDisplay/commit/9176a1a9b8d9eb74609313a87211a0091ea0e470)。

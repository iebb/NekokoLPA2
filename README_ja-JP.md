# NLPA Pro - 高度な eSIM マネージメント
[![Download on the App Store](https://img.shields.io/badge/App%20Store-Download-0D96F6?logo=appstore&logoColor=white&style=for-the-badge)](https://apps.apple.com/en/app/nekokolpa-2/id6757540723)
[![Get it on Google Play](https://img.shields.io/badge/Google%20Play-Download-34A853?logo=googleplay&logoColor=white&style=for-the-badge)](https://play.google.com/store/apps/details?id=ee.nekoko.nlpa)

**Language:** [English](./README.md) | **日本語** | [简体中文](./README_zh-CN.md)

NLPA Pro は、複数のカードリーダーと高度なプロファイル管理機能をサポートする強力なクロスプラットフォームな eSIM 管理アプリです。

## 機能

- **複数のリーダーに対応**: BLE、USB CCID、OMAPI、Telephony API、リモートリーダーに対応
- **カスタムプロファイルアイコン**: ギャラリー、リモートソース、eSIM カードからカスタムアイコンを設定可能
- **スマートタグシステム**: 日付のタグ、メモ、カスタムラベルを使用してプロファイルを整理できます
- **スケジュール通知**: プロファイルの有効期限や重要な日付のリマインダーを受け取れます
- **クロスプラットフォーム**: Android、HarmonyOS、iOS、macOS、Linux、Windows、Web に対応
- **高度な UI**: スマートな折りたたみアプリバー、コンパクトなコンテキストメニュー、レスポンシブデザインを採用しています

## [HarmonyOS](ohos/README.md)（試験対応）

**NekokoLPA** は、対応するスマートフォンの SIM スロットから OMAPI 経由で取り外し可能な eSIM カードにアクセスします。カード側でアプリのアクセスが許可されている必要があります。

カードを挿入し、アプリで SIM スロットを選んで更新すると、プロファイルと空き容量を確認できます。追加するには、通信事業者のアクティベーションコードを入力するか貼り付けてください。QR コードの読み取り、USB および Bluetooth リーダーには未対応です。

## 対応 Bluetooth リーダー

Bluetooth の検索結果で、リーダーや Bluetooth 対応 eSIM カードの名前をご確認ください。末尾の英数字は機器によって異なります。

| ブランド・機種 | Bluetooth デバイス名の例 |
| --- | --- |
| 9eSIM / SimLink（旧型） | `eSIM_Writer` |
| 9eSIM | `9eSIM12AB34`（16 進数 6 桁） |
| 9eSIM B0 Plus | `9eSIM12345678`（10 進数 8 桁） |
| BeeSIM | `BeeSIM`、`BeeSIM-Reader` |
| ESTKme RED | `ESTKme-RED`（第 1 世代）、`ESTKme RED`（第 2 世代） |
| FOESIM / 7eSIM（v2.9.0 以降） | `eSIM-BLE-12345678`、`eSIM-BLER-12345678` |
| GlocalMe | `GlocalMe` |
| Linklan / Linksfield（v2.7.0 以降） | `BLE-eSIM-12345678` |
| Tianyu（TYBLE） | `SCT-BT-12345678`、`TES-BT-12345678` |
| Xesim X7（v2.8.0 以降） | `Xesim123456`（16 進数 6 桁） |

対応状況は機種とファームウェアによって異なります。GlocalMe の検索にはネイティブアプリをお使いください。

## 更新履歴

詳細な更新履歴とリリースノートは、[CHANGELOG.md](CHANGELOG.md) を参照してください。

## ダウンロード

- [![Download on the App Store](https://img.shields.io/badge/App%20Store-Download-0D96F6?logo=appstore&logoColor=white&style=for-the-badge)](https://apps.apple.com/en/app/nekokolpa-2/id6757540723)
- [![Get it on Google Play](https://img.shields.io/badge/Google%20Play-Download-34A853?logo=googleplay&logoColor=white&style=for-the-badge)](https://play.google.com/store/apps/details?id=ee.nekoko.nlpa)
- **Android**: [GitHub リリース](https://github.com/iebb/NekokoLPA2/releases)
- **iOS/macOS**: [TestFlight](https://testflight.apple.com/join/bP38fzC4)
- **Windows**: [GitHub リリース](https://github.com/iebb/NekokoLPA2/releases)
- **Web**: [web.lpa.ee](https://web.lpa.ee) 

## サポート

バグの報告、機能のリクエスト、質問については [GitHub Issues](https://github.com/iebb/NekokoLPA2/issues) をご確認ください。

## ライセンス

プロプライエタリ - コードベースが複雑化していることや開発中のため、現時点ではソースコードを公開していません。<br>
今後数カ月後以内にオープンソースに移行予定です。

---

© 2026 Nekoko. All rights reserved.

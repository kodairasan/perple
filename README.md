# perple

メニューバー常駐の macOS 用ユーティリティです。**Perplexity**（[perplexity.ai](https://www.perplexity.ai/)）を、フローティングの最前面ウィンドウで素早く開いたり閉じたりできます。

## 特徴

- **Dock に出さない**メニューバー常駐（メニューバーに **P** を表示）
- **アプリ内 WebKit（`WKWebView`）**で Perplexity を表示（Safari / Chrome などの別ブラウザは起動しない）
- **グローバルショートカット**で表示／非表示をトグル（設定でキーを記録・保存）
- 初回のみデフォルト: **⌃⌥P**（Control + Option + P）

## 要件

- macOS（プロジェクトは **macOS 26** SDK を想定した設定になっています。古い Xcode ではデプロイメントターゲットの調整が必要な場合があります）
- Xcode 16 以降（Swift Package 解決に対応した環境）

## ビルド

1. `perple.xcodeproj` を Xcode で開く
2. Scheme **perple** を選び **Run**（⌘R）

または:

```bash
xcodebuild -scheme perple -configuration Debug -destination 'platform=macOS' build
```

## 使い方

1. アプリ起動後、メニューバーの **P** をクリック
2. **設定…** からショートカットを記録（変更は自動で保存されます）
3. **Perplexity を開く** またはショートカットでフローティングウィンドウを表示
4. **同じショートカット**をもう一度押すとウィンドウを閉じます（非表示）

## 権限・注意

- ショートカットが効かない場合は、**システム設定 → プライバシーとセキュリティ → 入力監視** で **perple** を許可してください。
- 表示は **埋め込み WebView** のため、Safari / Chrome とは **Cookie・ログイン状態が別**です。ブラウザでログイン済みでも、アプリ内では未ログインになることがあります。
- 「常に最前面」は `NSWindow.Level.floating` によるもので、フルスクリーンや一部システム UI より前に出すことは保証されません。

## 技術スタック

- Swift / SwiftUI / AppKit
- [KeyboardShortcuts](https://github.com/sindresorhus/KeyboardShortcuts)（グローバルショートカットと設定 UI）

## ライセンス

プロジェクトにライセンスファイルが無い場合は、利用・再配布の条件は未設定です。必要に応じてリポジトリに `LICENSE` を追加してください。

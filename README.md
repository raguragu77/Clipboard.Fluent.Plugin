# Clipboard.Fluent.Plugin (unofficial build)

[日本語](#日本語) | [English](#english)

![Clipboard search results in Fluent Search](clipboard_image.jpg)

## 日本語

> [!IMPORTANT]
> このプラグインの更新は終了しました。後継の [ClipShelf](https://github.com/raguragu77/ClipShelf.Fluent.Plugin) を使用してください。「結果を保持」した項目は、ClipShelf の初回の起動時に引き継がれます。

[Fluent Search](https://fluentsearch.net) でクリップボードの履歴を検索するプラグインです。[adirh3/Clipboard.Fluent.Plugin](https://github.com/adirh3/Clipboard.Fluent.Plugin) を基に、画像と OCR 検索への対応などを加えた非公式版です。公式のリリースではないため、不具合をオリジナルの作者に問い合わせないでください。

### 使い方

Fluent Search の起動中にコピーした内容が、履歴に記録されます。コピーした内容の一部を入力するか、`clipboard` タグを付けて検索します。

- **結果を保持**（Ctrl+S）：再起動後も残します。これを使用しない項目は、Fluent Search を終了すると消えます。
- **履歴から削除**（Delete）：履歴から削除します。
- **すべてクリア（保存済みを除く）**（Shift+Delete）：保存した項目以外をすべて削除します。

### 画像

クリップボードにテキストがなく、画像だけがある場合は、画像を記録します。

- 検索結果にサムネイルを表示します。「Paste image」で貼り付け、「Copy image」でコピーできます。
- 画像内の文字を Windows の OCR で読み取るため、その文字で検索できます。Windows の表示言語に対応する OCR 言語パックが必要です。OCR が使えない場合も、`Image 1920x1080` のようにサイズで検索できます。
- 保存していない画像は、最新の30件のみ残します。

### プライバシー

- パスワード管理アプリなどが「履歴に残さない」と指定した内容は記録しません。指定のない内容は、パスワードでも記録されます。
- 画像は PNG ファイルとして `%APPDATA%\Blast\ClipboardImages` に保存されます。保存していない画像は、履歴から削除した時と、次に Fluent Search を起動した時に削除されます。
- 「結果を保持」で保存した内容は、暗号化されずに Fluent Search の設定ファイルに保存されます。

### インストール・更新

1. [Releases](https://github.com/raguragu77/Clipboard.Fluent.Plugin/releases) から zip をダウンロードし、展開します。
2. 展開したフォルダーで次のコマンドを実行します。Fluent Search は自動で再起動します。

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1
```

公式版を含む以前のバージョンは、設定のコピーとともに `%USERPROFILE%\FluentSearch-clipboard-backup` へ移動します。

アンインストールするには、Fluent Search を終了し、`%APPDATA%\Blast\FluentSearchPlugins\Clipboard` を削除します。

## English

> [!IMPORTANT]
> This plugin is no longer updated. Please use its successor, [ClipShelf](https://github.com/raguragu77/ClipShelf.Fluent.Plugin). Items you saved with "Keep result" are imported when ClipShelf starts for the first time.

A [Fluent Search](https://fluentsearch.net) plugin for searching in your clipboard history. This is an unofficial build based on [adirh3/Clipboard.Fluent.Plugin](https://github.com/adirh3/Clipboard.Fluent.Plugin) that adds, among other things, images and OCR search. Please don't report problems with it to the original author.

### Usage

Fluent Search keeps track of what you copy while it is running. Search for anything you copied, or use the `clipboard` search tag.

- **Keep result** (Ctrl+S): keeps the item after a restart. All other items are gone when Fluent Search quits.
- **Remove from history** (Delete): removes the item.
- **Clear all (except saved)** (Shift+Delete): removes everything except kept items.

### Images

Copied images are kept in the history as well (only when there is no text on the clipboard):

- Images are shown with a thumbnail, and can be pasted or copied back with the "Paste image" / "Copy image" actions.
- Text in the image is recognized with the Windows OCR, so you can search for it. The OCR language pack for your Windows display language needs to be installed. If OCR isn't available, images can still be found by their size (e.g. `Image 1920x1080`).
- Only the latest 30 images are kept, not counting the ones you keep with "Keep result".

### Privacy

- Content that password managers and other apps mark as "keep out of clipboard histories" is not recorded. Anything without such a mark is recorded, even if it is a password.
- Images are stored as PNG files in `%APPDATA%\Blast\ClipboardImages`. Images you didn't keep are deleted when they are removed from the history, or the next time Fluent Search starts.
- Items saved with "Keep result" are stored unencrypted in the settings files of Fluent Search.

### Install or update

1. Download the zip from [Releases](https://github.com/raguragu77/Clipboard.Fluent.Plugin/releases) and extract it.
2. Run this in the extracted folder. It restarts Fluent Search.

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1
```

Previous versions, including the official one, are moved to `%USERPROFILE%\FluentSearch-clipboard-backup` together with a copy of the settings.

To uninstall, quit Fluent Search and delete `%APPDATA%\Blast\FluentSearchPlugins\Clipboard`.

### Building

```
dotnet build -c Release
```

builds against the `Blast.API` NuGet package. To build against an installed Fluent Search instead (so the API matches that exact version), use the matching .NET SDK (11 for Fluent Search 1.5.x) and pass its folder:

```
dotnet build -c Release -p:FluentSearchDir="C:\Program Files\Fluent Search"
```

`package.ps1` creates the release zip in `dist`.

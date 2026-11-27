# claude-sonnet-yes-wrap-ja-1

* Tool: Claude Code 2.1.332
* Model: claude-sonnet-5-5
* Turns: 6
* Duration: 40 s
* Prompt: [prompts/wrap-ja.txt](../prompts/wrap-ja.txt)
* Output: [runs/claude-sonnet-yes-wrap-ja-1/index.html](../runs/claude-sonnet-yes-wrap-ja-1/index.html)
* Retrieved guides: `improve-text-layout-and-legibility`, `typography`

## Steps

### 1. Skill

`modern-web-guidance`: Japanese news article page, long headline wrapping nicely over multiple lines (text-wrap: balance, line-break, word-break: auto-phrase), typography for Japanese

### 2. Bash

```
npx -y modern-web-guidance@latest search "balanced heading text wrap" --skill-version 2026_11_16-268fb9ea; npx -y modern-web-guidance@latest search "Japanese line breaking phrases" --skill-version 2026_11_16-268fb9ea
```

### 3. Bash

```
npx -y modern-web-guidance@latest retrieve "improve-text-layout-and-legibility,typography" 2>/dev/null
```

### 4. Write

`./index.html` (content omitted)

### 5. message

`index.html` を作成しました。ブラウザでの表示確認はしていません。

見出しは「国立国会図書館が所蔵資料のデジタルアーカイブ化と全文検索サービスの提供範囲を拡大へ」で、折り返しは次のように処理しています。
- **行の長さ**: `text-wrap: balance` で各行の長さをそろえ、最終行に短い語だけが残らないようにしています。
- **文節の途中で切らない**: 見出しは文節ごとに `<span class="ph">` で包み、`inline-block` にしています。どのブラウザでも文節の途中では折り返しません。
- **禁則処理**: `line-break: strict` で、句読点や小書き文字が行頭に来にくくしています。
- **本文の折り返し**: `word-break: auto-phrase` で文節単位に折り返します。Chromium 系のみ対応で、他のブラウザでは通常の折り返しになります。本文の段落には `text-wrap: pretty` も指定しています。
- **見出しの大きさ**: `clamp()` と `rem` で画面幅に応じて大きさが変わります。

その他、本文は `max-inline-size` を `44rem` にして行を長くしすぎず、ダークモードにも対応しています。記事の中身は、見出しに合わせて私が作った架空のサンプルです。

### Modern Web Guidance
- **`improve-text-layout-and-legibility`**: 見出しには `balance`、本文・キャプション・リストには `pretty` を使い分けました。`balance` は枠や背景のない要素にだけ付け、全体には適用していません ("DO NOT apply `text-wrap: balance` globally")。
- **`typography`**: 見出しの `font-size` は `clamp()` に `rem` を組み合わせ、行の高さは単位なしの数値にしました。拡大しても文字が崩れないようにするためです ("Use font-relative minimum and maximum values")。

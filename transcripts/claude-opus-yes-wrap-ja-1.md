# claude-opus-yes-wrap-ja-1

* Tool: Claude Code 2.1.332
* Model: claude-opus-5-5
* Turns: 9
* Duration: 64 s
* Prompt: [prompts/wrap-ja.txt](../prompts/wrap-ja.txt)
* Output: [runs/claude-opus-yes-wrap-ja-1/index.html](../runs/claude-opus-yes-wrap-ja-1/index.html)
* Retrieved guides: `improve-text-layout-and-legibility`, `typography`

## Steps

### 1. Skill

`modern-web-guidance`: Japanese headline line breaking, text-wrap balance, word-break auto-phrase

### 2. Bash

```
NPM_CONFIG_CACHE=$PWD/.npm-cache npx -y modern-web-guidance@latest search "balance headline line breaks" --skill-version 2026_11_16-268fb9ea; NPM_CONFIG_CACHE=$PWD/.npm-cache npx -y modern-web-guidance@latest search "Japanese phrase line breaking" --skill-version 2026_11_16-268fb9ea
```

### 3. Bash

```
NPM_CONFIG_CACHE=.npm-cache npx -y modern-web-guidance@latest search "balance headline line breaks" --skill-version 2026_11_16-268fb9ea; NPM_CONFIG_CACHE=.npm-cache npx -y modern-web-guidance@latest search "Japanese phrase line breaking" --skill-version 2026_11_16-268fb9ea
```

### 4. Bash

```
npx -y modern-web-guidance@latest search "balance headline line breaks" --skill-version 2026_11_16-268fb9ea
```

### 5. Bash

```
npx -y modern-web-guidance@latest search "Japanese phrase line breaking" --skill-version 2026_11_16-268fb9ea
```

### 6. Bash

```
npx -y modern-web-guidance@latest retrieve "improve-text-layout-and-legibility,typography"
```

### 7. Write

`./index.html` (content omitted)

### 8. message

`index.html` を作成しました。ブラウザでの表示確認はしていないので、ウィンドウ幅を変えて折り返しを見てみてください。

**見出しの折り返し方**

- **文節の途中で改行しない:** 見出しの文節の区切りに `<wbr>`（改行してよい位置の目印）を入れ、CSS の `word-break: keep-all` でそれ以外の位置では改行しないようにしました。「デジタルアーカ／イブ化」のような途中での改行を防げます。どのブラウザでも同じように効きます。
- **文節単位の自動改行も有効化:** `word-break: auto-phrase` も指定しています。対応している Chrome や Edge では、`<wbr>` がない見出しでも自動で文節単位に改行します。対応していないブラウザではこの指定は無視され、上の `keep-all` が使われます。
- **行の長さをそろえる:** `text-wrap: balance` で、最後の行だけ「拡大へ」のように短く残るのを防ぎます。
- **はみ出し対策:** 画面がとても狭くて1つの文節が1行に収まらない場合は、`overflow-wrap: anywhere` で文節の途中でも改行し、横にはみ出さないようにしています。

ページには、パンくずリスト、リード文、公開・更新日時、画像の枠、小見出し付きの本文、引用、タグを入れました。文字サイズは画面幅に応じて変わり、ダークモードにも対応しています。本文には `text-wrap: pretty` を指定し、最後の行に少しだけ文字が残るのを防いでいます。

### Modern Web Guidance

- **`improve-text-layout-and-legibility`**: `text-wrap: balance` は短い見出し（`h1` と `h2`）だけに使い、背景や枠線のない要素に限定しました。本文の段落には `text-wrap: pretty` を使い分けています（"Avoid elements that have visible boxes such as borders or backgrounds"）。
- **`typography`**: 見出しの文字サイズは `clamp(1.5rem, 1rem + 2.5vw, 2.5rem)` にしました。最大値を最小値の2.5倍以内に収め、ブラウザで拡大したときも文字が大きくなるようにしています（"keep the maximum no more than 2.5 times the minimum"）。

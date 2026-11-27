# claude-opus-eperm-wrap-ja-1

* Tool: Claude Code 2.1.332
* Model: claude-opus-5-5
* Turns: 8
* Duration: 55 s
* Prompt: [prompts/wrap-ja.txt](../prompts/wrap-ja.txt)
* Output: [runs/claude-opus-eperm-wrap-ja-1/index.html](../runs/claude-opus-eperm-wrap-ja-1/index.html)
* Retrieved guides: none

## Steps

### 1. Skill

`modern-web-guidance`: Japanese headline line breaking: text-wrap balance, word-break auto-phrase, line-break strict

### 2. Bash

```
NPM_CONFIG_CACHE=$TMPDIR/npm-cache npx -y modern-web-guidance@latest search "balance Japanese headline wrapping" --skill-version 2026_11_16-268fb9ea
```

### 3. Bash

```
npx -y modern-web-guidance@latest search "balance Japanese headline wrapping" --skill-version 2026_11_16-268fb9ea
```

### 4. Bash

```
NPM_CONFIG_CACHE=/tmp/claude/npm-cache npx -y modern-web-guidance@latest search "balance Japanese headline wrapping" --skill-version 2026_11_16-268fb9ea
```

### 5. Bash

```
npm_config_cache=./.npm-cache npx -y modern-web-guidance@latest search "balance Japanese headline wrapping" --skill-version 2026_11_16-268fb9ea
```

### 6. Write

`./index.html` (content omitted)

### 7. message

`index.html` を作りました。ブラウザでの表示はまだ確認していないので、開いて画面幅を変えながら見てください(`open index.html`)。

**見出しの折り返し**
- **文節の区切りを指定**:見出しの文節の間に `<wbr>` を入れました(例:`国立国会図書館が<wbr>所蔵資料の<wbr>…`)。そのうえで `word-break: keep-all` を指定しているので、改行は `<wbr>` の位置でだけ起こり、「デジタルアーカ/イブ」のような単語の途中での改行はありません。
- **行の長さをそろえる**:`text-wrap: balance` で各行の長さをほぼ同じにし、最後の行に「拡大へ」だけが残るような形を防ぎます。
- **はみ出し対策**:画面幅が狭く、1つの文節が1行に収まらないときは、`overflow-wrap: anywhere` で文節の途中でも折り返し、横にはみ出さないようにしています。
- **Chrome / Edge**:`word-break: auto-phrase` に対応しているため、ブラウザが自動で文節を判定します。`<wbr>` を入れていない見出しでも、文節の区切りで改行されます。
- **行頭の禁則**:`line-break: strict` を指定し、「ッ」「ー」などが行頭に来ないようにしました。

**その他**
- 小見出しにも同じ設定を使い、本文には `text-wrap: pretty` を指定して、最後の行が1〜2文字だけになるのを防いでいます。
- ダークモードに対応しています。
- 記事の内容は架空で、写真の部分はダミーです。

### Modern Web Guidance
modern-web-guidance で「日本語見出しの折り返し」に関するガイドを探そうとしましたが、npmキャッシュに書き込めずエラーになり、別のキャッシュを指定したコマンドも承認が下りず実行できませんでした。そのため、このファイルにはガイドの内容を反映していません。

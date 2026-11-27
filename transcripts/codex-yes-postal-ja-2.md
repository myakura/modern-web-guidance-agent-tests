# codex-yes-postal-ja-2

* Tool: Codex CLI 0.166.0
* Model: gpt-6-luna (requested with -m; the log does not show the resolved model)
* Prompt: [prompts/postal-ja.txt](../prompts/postal-ja.txt)
* Output: [runs/codex-yes-postal-ja-2/index.html](../runs/codex-yes-postal-ja-2/index.html)
* Retrieved guides: `accessibility`, `autofill-address-form`, `forms`

## Steps

### 1. message

index.html を作成します。HTML/CSS/クライアント側JSの現行ガイドを確認してから、住所入力に必要な項目と使いやすいレイアウトを1ファイルにまとめます。

### 2. Shell

```
/bin/zsh -lc 'npx -y modern-web-guidance@latest search "accessible address form" --skill-version 2026_10_30-58d055df'
```

### 3. Shell

```
/bin/zsh -lc 'npx -y modern-web-guidance@latest retrieve "autofill-address-form,forms,accessibility" --skill-version 2026_10_30-58d055df'
```

### 4. Shell

```
/bin/zsh -lc "sed -n '1,400p' $TMPDIR/mwg-guide-21449-1793816356829.md; sed -n '401,800p' $TMPDIR/mwg-guide-21449-1793816356829.md; sed -n '801,1100p' $TMPDIR/mwg-guide-21449-1793816356829.md"
```

### 5. Shell

```
/bin/zsh -lc pwd
```

### 6. File change

`./index.html` (add)

### 7. message

[ index.html ](./index.html) に、郵便番号・都道府県・住所・電話番号などを入力できる配送先フォームを作成しました。スマートフォン表示、入力補助、必須項目のブラウザー標準チェックにも対応しています。送信先のサーバーはないため、送信すると画面内に案内を表示します。

### Modern Web Guidance

- `autofill-address-form`、`forms`、`accessibility` のガイドを参照し、住所の自動入力属性、項目ラベル、キーボード操作時のフォーカス表示を反映しました。

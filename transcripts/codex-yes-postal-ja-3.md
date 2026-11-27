# codex-yes-postal-ja-3

* Tool: Codex CLI 0.166.0
* Model: gpt-6-luna (requested with -m; the log does not show the resolved model)
* Prompt: [prompts/postal-ja.txt](../prompts/postal-ja.txt)
* Output: [runs/codex-yes-postal-ja-3/index.html](../runs/codex-yes-postal-ja-3/index.html)
* Retrieved guides: `accessibility`, `autofill-address-form`, `forms`

## Steps

### 1. message

住所入力の流れが分かりやすく、スマートフォンでも使いやすい単一ファイルのフォームを作ります。まず作業フォルダの既存ファイルを確認します。

### 2. Shell

```
/bin/zsh -lc "pwd && rg --files -g 'AGENTS.md' -g 'index.html' -g 'package.json' -g 'README*' | head -80 && git status --short"
```

### 3. message

HTMLフォームのアクセシビリティと入力支援に関する指針を確認してから、HTML・CSS・JavaScriptをまとめた `index.html` を作成します。

### 4. Shell

```
/bin/zsh -lc "cat './.agents/skills/modern-web-guidance/SKILL.md' 2>/dev/null || cat './.agents/skills/modern-web-guidance'/* 2>/dev/null || true"
```

### 5. Shell

```
/bin/zsh -lc 'npx -y modern-web-guidance@latest search "accessible address form" --skill-version 2026_10_30-58d055df'
```

### 6. Shell

```
/bin/zsh -lc 'npx -y modern-web-guidance@latest retrieve "autofill-address-form,forms,accessibility"'
```

### 7. Shell

```
/bin/zsh -lc "sed -n '1,220p' $TMPDIR/mwg-guide-21466-1793816357501.md"
```

### 8. File change

`./index.html` (add)

### 9. Shell

```
/bin/zsh -lc "rg -n 'success|autocomplete=\"street-address\"' index.html"
```

### 10. File change

`./index.html` (update)

### 11. message

[**index.html**](./index.html) に、スマートフォン対応のお届け先入力フォームを作成しました。郵便番号・都道府県・住所・連絡先の入力欄、注文概要、必須項目の入力チェックを含みます。送信時は受付メッセージを表示するデモ動作です。実際の注文処理には接続していません。

### Modern Web Guidance

- **`autofill-address-form`**: 氏名、住所、郵便番号、電話番号、メールに `autocomplete` と適切な入力形式を設定しました。住所は `address-line1` と `address-line2` に分けています（「one `<textarea>` element for the street address if possible」）。

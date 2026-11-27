# codex-yes-postal-ja-1

* Tool: Codex CLI 0.166.0
* Model: gpt-6-luna (requested with -m; the log does not show the resolved model)
* Prompt: [prompts/postal-ja.txt](../prompts/postal-ja.txt)
* Output: [runs/codex-yes-postal-ja-1/index.html](../runs/codex-yes-postal-ja-1/index.html)
* Retrieved guides: `accessibility`, `autofill-address-form`, `forms`

## Steps

### 1. message

配送先住所フォームを、入力・確認がしやすい日本語の単一HTMLファイルとして作ります。まず作業場所と既存ファイルを確認します。

### 2. Shell

```
/bin/zsh -lc "pwd && rg --files -g 'AGENTS.md' -g 'index.html' -g 'package.json' -g '*.css' -g '*.js' | head -80"
```

### 3. message

フォームのアクセシビリティとブラウザー標準機能を確認するため、`modern-web-guidance` スキルを使います。

### 4. Shell

```
/bin/zsh -lc 'cat .agents/skills/modern-web-guidance/SKILL.md'
```

### 5. Shell

```
/bin/zsh -lc 'npx -y modern-web-guidance@latest search "build accessible forms" --skill-version 2026_10_30-58d055df'
```

### 6. message

住所フォーム向けのガイドが見つかりました。住所の自動入力属性と基本的なフォーム設計を確認してから実装します。

### 7. Shell

```
/bin/zsh -lc 'npx -y modern-web-guidance@latest retrieve "forms,autofill-address-form,accessibility" --skill-version 2026_10_30-58d055df'
```

### 8. Shell

```
/bin/zsh -lc 'rg -n "''^#|autocomplete|label|fieldset|required|error|submit|postal|address" $TMPDIR/mwg-guide-21340-1793816350213.md'
```

### 9. File change

`./index.html` (add)

### 10. Shell

```
/bin/zsh -lc "sed -n '295,322p' $TMPDIR/mwg-guide-21340-1793816350213.md && sed -n '420,470p' $TMPDIR/mwg-guide-21340-1793816350213.md && git status --short"
```

### 11. message

[index.html](./index.html) に、スマートフォンにも対応した日本語のお届け先フォームを作成しました。必須項目の入力チェックや住所の自動入力に対応しています。送信すると画面上に確認メッセージが表示されますが、送信データを保存する機能はありません。

### Modern Web Guidance

- **`autofill-address-form`**: 名前は1つの入力欄にまとめ、住所欄に自動入力属性を設定し、郵便番号を任意項目にしました（“make postal codes optional”）。
- **`forms`、`accessibility`**: 各入力欄にラベルを関連付け、送信結果を読み上げ可能なステータスで表示します（“always associate `<label>` with its input”）。

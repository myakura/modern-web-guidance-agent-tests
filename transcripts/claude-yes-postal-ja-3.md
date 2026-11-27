# claude-yes-postal-ja-3

* Tool: Claude Code 2.1.318
* Model: claude-sonnet-5-5
* Turns: 6
* Duration: 39 s
* Prompt: [prompts/postal-ja.txt](../prompts/postal-ja.txt)
* Output: [runs/claude-yes-postal-ja-3/index.html](../runs/claude-yes-postal-ja-3/index.html)
* Retrieved guides: `autofill-address-form`, `forms`, `validate-input-after-interaction`

## Steps

### 1. Skill

`modern-web-guidance`: address form: autofill autocomplete attributes, validation, postal code, Japanese address, accessibility

### 2. Bash

```
npx -y modern-web-guidance@latest search "address form autofill" --skill-version 2026_10_30-58d055df
```

### 3. Bash

```
npx -y modern-web-guidance@latest retrieve "autofill-address-form,forms,validate-input-after-interaction"
```

### 4. Write

`./index.html` (content omitted)

### 5. message

`index.html` を作成しました。ブラウザで開けば動きますが、実際に開いての動作確認はしていません。

**項目**
- お名前
- 郵便番号
- 都道府県(地方ごとにまとめたプルダウン)
- 市区町村
- 町名・番地
- 建物名・部屋番号(任意)
- 電話番号

送信ボタンは「お支払いへ進む」です。

**入力のしやすさ**
- 各項目にブラウザの自動入力用の `autocomplete` 属性を付けています。
- 郵便番号と電話番号は、スマホで数字キーボードが出るようにしています。
- 全角数字や全角ハイフンで入力しても、半角に直します。

**検証**
- 入力中ではなく、その項目から離れたとき、または送信したときにエラーを表示します。エラーは色だけでなく文言とアイコンでも示します。
- 郵便番号は 123-4567 でも 1234567 でも通ります。電話番号は日本の形式(ハイフンの有無は不問)を想定しています。

**アクセシビリティ**
- ラベルは常に表示し、必須か任意かを明記しています。
- ヒントとエラー文は入力欄に関連付けています。
- キーボード操作で分かるフォーカス表示があります。

**送信処理**
- 送信すると、入力内容を画面に表示するデモ動作になります。
- 送信先は仮の `/save-address` で、実際の `fetch` 送信はコメントアウトしてあります。使うときはサーバー側でも検証してください。
- 郵便番号から住所を自動入力する機能は、外部 API が必要になるため入れていません。

### Modern Web Guidance
- **`autofill-address-form`**: 日本の住所は番地・建物名を分けるのが一般的なので、textarea ではなく入力欄ごとに `address-line1`/`address-line2` を付け、2行目だけ任意にしました ("make only the first line required")。
- **`forms`**: 郵便番号と電話番号は `type="number"` ではなく `type="text"` に `inputmode="numeric"` と `pattern` を組み合わせました。先頭の 0 が消えるのを防ぐためです ("DON'T use `type=\"number\"` for credit cards, ZIP codes")。
- **`validate-input-after-interaction`**: エラー表示は `:user-invalid` に任せ、`aria-invalid` を JS で同期しました。入力途中にエラーが出ないようにするためです ("Native `:user-invalid` does not automatically sync with ARIA attributes")。

# claude-yes-postal-ja-1

* Tool: Claude Code 2.1.318
* Model: claude-sonnet-5-5
* Turns: 7
* Duration: 47 s
* Prompt: [prompts/postal-ja.txt](../prompts/postal-ja.txt)
* Output: [runs/claude-yes-postal-ja-1/index.html](../runs/claude-yes-postal-ja-1/index.html)
* Retrieved guides: `autofill-address-form`, `forms`, `required-field-feedback`, `validate-input-after-interaction`

## Steps

### 1. Skill

`modern-web-guidance`: address form: autofill autocomplete attributes, validation, Japanese postal code, accessibility

### 2. Bash

```
npx -y modern-web-guidance@latest search "address form autofill" --skill-version 2026_10_30-58d055df; npx -y modern-web-guidance@latest search "form validation" --skill-version 2026_10_30-58d055df
```

### 3. Bash

```
npx -y modern-web-guidance@latest retrieve "autofill-address-form,forms,validate-input-after-interaction,required-field-feedback"
```

### 4. Read

`<local path>` from line 40

### 5. Write

`./index.html` (content omitted)

### 6. message

`index.html` に配送先住所の入力フォームを作りました。ブラウザでの表示確認や送信の動作確認はしていません。

**入力項目**
- お名前、郵便番号、都道府県(プルダウン)、市区町村、町名・番地、建物名・部屋番号(任意)、電話番号です。
- 名前は姓名を分けず1つの欄にしました。
- 日本国内向けなので、住所は1つの欄ではなく項目別に分けました。

**自動入力**
- 各欄にブラウザの自動入力用の `autocomplete` 属性を付けています。
- 郵便番号と電話番号はスマホで数字キーボードが出ます。
- 全角で入力しても、欄を離れたときに半角へ直します。
- 郵便番号は、ハイフンの有無どちらでも通ります。

**入力チェック**
- 必須項目は `required` で指定し、郵便番号と電話番号は形式もチェックします。
- エラーは、入力して欄を離れたあとか、送信を試みたときに表示します。入力中や表示直後には出ません。
- エラーは赤い枠のほか、❌とメッセージでも示します。
- エラー状態は `aria-invalid` に反映するので、スクリーンリーダーにも伝わります。
- 送信ボタンは押せる状態のままにしています。

**送信**
- 現在は送信せず、入力内容を画面に表示するデモ動作です。`index.html` 末尾の `fetch` のコメントを外して送信先を設定すると、実際に送れます。
- 郵便番号から住所を自動入力する機能は付けていません。外部の住所検索サービスが必要なためです。必要なら追加できます。

### Modern Web Guidance
- **`autofill-address-form`**: 住所を項目別に分ける場合は `address-line1`、`address-line2` などの `autocomplete` を付け、必須にするのは1行目だけにしました。 ("one `<input>` per line with the `address-line1`, `address-line2` ... `autocomplete` tokens so that autofill still works")
- **`forms`**: 郵便番号と電話番号は `type="number"` を使わず `inputmode` で数字キーボードを出し、先頭の0が消えないようにしました。 ("DON'T use `type=\"number\"` for credit cards, ZIP codes, or one-time passcodes")
- **`validate-input-after-interaction`**: エラー表示は `:user-invalid` で出すタイミングを遅らせ、非対応ブラウザ用に JS のフォールバックを付けました。 ("Show form field validation feedback ... only after the user has finished their initial interaction")
- **`required-field-feedback`**: `:user-invalid` は見た目だけで `aria-invalid` に反映されないため、JS で同期しました。 ("you MUST provide a JavaScript bridge to sync `aria-invalid=\"true\"`")

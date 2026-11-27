# claude-yes-postal-ja-2

* Tool: Claude Code 2.1.318
* Model: claude-sonnet-5-5
* Turns: 8
* Duration: 49 s
* Prompt: [prompts/postal-ja.txt](../prompts/postal-ja.txt)
* Output: [runs/claude-yes-postal-ja-2/index.html](../runs/claude-yes-postal-ja-2/index.html)
* Retrieved guides: `accessible-error-announcement`, `autofill-address-form`, `forms`, `validate-input-after-interaction`

## Steps

### 1. Skill

`modern-web-guidance`: address form: autofill autocomplete attributes, validation, Japanese postal code, accessibility

### 2. Bash

```
npx -y modern-web-guidance@latest search "address form autofill" --skill-version 2026_10_30-58d055df
```

### 3. Bash

```
npx -y modern-web-guidance@latest search "form validation errors" --skill-version 2026_10_30-58d055df
```

### 4. Bash

```
npx -y modern-web-guidance@latest retrieve "autofill-address-form,forms,validate-input-after-interaction,accessible-error-announcement"
```

### 5. Read

`<local path>` from line 40

### 6. Write

`./index.html` (content omitted)

### 7. message

`index.html` を作成しました。ブラウザで開いて動作確認するところまではやっていません。

**項目:** お名前、郵便番号、都道府県（選択式）、市区町村、町名・番地、建物名・部屋番号（任意）、電話番号。送信ボタンの文言は「この住所に届ける」にしました。

**入力補助**
- 各項目に `autocomplete` を付けたので、ブラウザの自動入力が使えます。
- 郵便番号と電話番号は、全角で入力しても半角に直します。
- 郵便番号は7桁、ハイフンは省略できます。電話番号の形式も確認します。

**エラー表示**
- エラーは、項目から離れたとき、または送信したときにだけ表示します。入力中には出ません。
- エラーは文字と ❌ アイコンでも示すので、色だけに頼りません。
- スクリーンリーダー向けに `aria-invalid` を、見た目のエラー状態と同じタイミングで切り替えます。
- `:user-invalid` に対応していない古いブラウザ向けの代替処理も入れています。

**送信:** 今は `preventDefault()` で止めて、入力内容をページ内に表示するデモ動作です。実際に使うときは `action="/save-address"` を本物のエンドポイントに変え、検証はサーバー側でも行ってください。

**郵便番号からの住所自動入力:** 外部APIへの依存が増えるので入れていません。必要なら追加できます。

### Modern Web Guidance
- **`autofill-address-form`**: 日本の住所は欄を分けるのが一般的なので、`address-level1`、`address-level2`、`address-line1`、`address-line2` を使いました。すべての欄に `autocomplete` を付け、必須は最初の行だけにしています ("Don't split the street address across inputs that lack these tokens, and make only the first line required")。
- **`forms`**: 郵便番号と電話番号に `type="number"` は使わず、`type="text" inputmode="numeric"` と `type="tel"` にしました。ラベルは入力欄の上に置き、ヒントは `aria-describedby` で欄に関連付けています ("DON'T use `type="number"` for credit cards, ZIP codes, or one-time passcodes")。
- **`validate-input-after-interaction`**: `:user-invalid` でエラー表示を入力後まで遅らせています。ヒントは入力欄の上に置き、非対応ブラウザには `CSS.supports` で判定する代替処理を付けました ("Place format hints above the input so autocomplete popovers don't cover them during editing")。
- **`accessible-error-announcement`**: `blur` と `input` のときに `:user-invalid` を確認して `aria-invalid` を切り替えます。見た目より先にスクリーンリーダーがエラーを読み上げるのを防ぎます ("We want the *programmatic* state (`aria-invalid="true"`) to be applied **at the exact same moment** the *visual* state (`:user-invalid`) applies")。

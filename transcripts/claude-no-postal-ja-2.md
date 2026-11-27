# claude-no-postal-ja-2

* Tool: Claude Code 2.1.318
* Model: claude-sonnet-5-5
* Turns: 2
* Duration: 23 s
* Prompt: [prompts/postal-ja.txt](../prompts/postal-ja.txt)
* Output: [runs/claude-no-postal-ja-2/index.html](../runs/claude-no-postal-ja-2/index.html)
* Retrieved guides: none

## Steps

### 1. Write

`./index.html` (content omitted)

### 2. message

`index.html` を作成しました。ブラウザで開けばそのまま使えます。ブラウザでの動作確認はしていません。

- **入力項目**: 姓・名、郵便番号、都道府県(47件のプルダウン)、市区町村、町名・番地、建物名・部屋番号(任意)、電話番号。
- **住所検索**: 郵便番号の横の「住所を検索」ボタンで、都道府県・市区町村・町名が自動入力されます。外部API(zipcloud)を使うため、通信できない環境では手入力になります。
- **バリデーション**: 必須チェックのほか、郵便番号は7桁、電話番号は10〜11桁を確認します。全角数字やハイフンも受け付けます。エラーは項目ごとに表示され、送信時は最初のエラー項目にフォーカスが移ります。
- **送信**: 実際にはどこにも送信せず、入力内容をページ下部に表示します。サーバーに送る場合は、`index.html` の submit ハンドラを書き換えてください。
- **その他**: スマホでも崩れないレイアウトで、ブラウザの自動入力にも対応しています。

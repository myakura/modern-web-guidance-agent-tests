# claude-no-postal-ja-1

* Tool: Claude Code 2.1.318
* Model: claude-sonnet-5-5
* Turns: 2
* Duration: 23 s
* Prompt: [prompts/postal-ja.txt](../prompts/postal-ja.txt)
* Output: [runs/claude-no-postal-ja-1/index.html](../runs/claude-no-postal-ja-1/index.html)
* Retrieved guides: none

## Steps

### 1. Write

`./index.html` (content omitted)

### 2. message

`index.html` を作成しました。ブラウザで開くだけで使えます。ただし、ブラウザでの動作確認はしていません。

**入力項目**
- 姓・名
- 郵便番号
- 都道府県（47都道府県のプルダウン）
- 市区町村
- 町名・番地
- 建物名・部屋番号（任意）
- 電話番号

**機能**
- **郵便番号の整形:** 数字を入力すると自動で `123-4567` の形式にそろえます。全角数字も半角に変換します。
- **住所検索:** 「住所を検索」ボタンで、zipcloud の API から都道府県・市区町村・町名を自動入力します。インターネット接続が必要です。取得に失敗したときは、手動入力を促すメッセージを出します。
- **入力チェック:** 必須項目の未入力、郵便番号が7桁でないこと、電話番号の形式（10〜11桁）を、各項目の下にエラーとして表示します。
- **送信:** チェックを通ると、入力内容をページ下部に表示します。サーバーへの送信処理は入れていません。実際に使う場合は、`submit` イベントのところに送信処理を追加してください。
- **表示:** スマホ画面にも対応しています。ブラウザの住所自動入力（`autocomplete`）も使えます。

# claude-no-postal-ja-3

* Tool: Claude Code 2.1.318
* Model: claude-sonnet-5-5
* Turns: 2
* Duration: 19 s
* Prompt: [prompts/postal-ja.txt](../prompts/postal-ja.txt)
* Output: [runs/claude-no-postal-ja-3/index.html](../runs/claude-no-postal-ja-3/index.html)
* Retrieved guides: none

## Steps

### 1. Write

`./index.html` (content omitted)

### 2. message

`index.html` を作成しました。ブラウザで開くだけで動きます。動作確認はまだしていません。

- **入力項目**: 姓・名、郵便番号、都道府県（47件のプルダウン）、市区町村、町名・番地、建物名・部屋番号（任意）、電話番号。
- **郵便番号からの自動入力**: 7桁を入力するか「住所を自動入力」を押すと、zipcloud API で都道府県・市区町村・町名を埋めます。この機能はインターネット接続が必要です。取得に失敗した場合は手入力に切り替えられます。
- **入力チェック**: 必須項目と、郵便番号・電話番号の形式をチェックします。全角数字やハイフンは半角に自動変換します。
- **確定ボタン**: 入力内容を画面下に表示するだけで、サーバーへの送信はしていません。送信先が決まっていれば、送信処理を追加します。
- **見た目**: スマホでも見やすいレスポンシブ対応です。

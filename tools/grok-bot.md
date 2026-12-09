# Grok Bot

Grok Bot は、クラウドのパソコンの上で動く bot とチャットで仕事を進めるアプリ。スキルも指示もファイルではなく、チャットと画面から入れる。

| 項目 | 内容 |
|---|---|
| スキルの場所 | アプリの中の「Private skills」。全部の Bot で共有される。サイドバーの **Connect apps** から見られる |
| いつ読まれるか | Bot が説明文を見て、当てはまると判断したとき。名前を言って名指しもできる |
| 毎回読まれる指示 | Bot の記憶。「これから先ずっと」のルールとして伝えて、覚えるよう頼む。個人の Bot に設定画面は無い |
| 外のメッセージ | Gmail（検索・読む・下書き・送信）、Outlook、Slack の連携がある。送信の前に承認のカードが出る。LINE の連携は見つからなかった |

## 入れ方

1. Bot とのチャットで、スキルとして保存するよう頼む。

   ```
   https://github.com/nerori-89/reply-tone の prompt/reply-tone.md を読んで、
   その内容を「reply-tone」という名前のスキルとして保存してください。
   説明文は「人に送る文（返信も、こちらから送る連絡・お知らせ・グループへの投稿も）を作るときは必ず使う。相手との関係とトークの温度感を読み、私の文体に口調を合わせる」にしてください。
   ```

   URL を読めないときは、[prompt/reply-tone.md](../prompt/reply-tone.md) の中身をそのまま貼る。

2. 続けて [snippets/remember.txt](../snippets/remember.txt) の文を送る。Bot が記憶に入れる。
3. Bot がスキルを見つけられないときは、**Connect apps** を開き、タイトルの横の接続数を押し、**Private skills** で今の Bot に対して有効にする。
4. 自分の文体の見本と、相手ごとのメモ（関係、丁寧さ、送る前に確認するか）をチャットで伝えて、覚えるよう頼む。

会社ごとに Bot を分けているなら、相手メモはその会社の Bot にだけ伝える。Bot ごとに記憶は別になっている。ただしパソコンのファイルは全部の Bot から見えるので、相手メモをファイルで置かない。

## 確かめ方

Bot に「取引先への返信を書いて」と頼み、返事が【相手】【読んだ空気】【下書き】の形か見る。「いま覚えているルールを見せて」と頼むと、記憶に入ったかを確かめられる。

## 確かめた範囲

確かめていない。試した Mac に Grok Bot は入っているが、画面の中でしか頼めない作りで、今回は画面を操作していない。上の内容は公式の資料を読んでまとめたもの。URL からスキルを保存させる頼み方は、資料にある「書いた指示からスキルを作るよう Bot に頼む」やり方を当てはめたもので、試していない。

## 出典

- スキルの保存と共有：<https://docs.grok.com/grok-bot/skills-routines-and-automations>
- ずっと守るルールと記憶：<https://docs.grok.com/grok-bot/bots>
- アプリの連携（Gmail、Slack など）：<https://docs.grok.com/grok-bot/computer-and-apps>
- 承認：<https://docs.grok.com/grok-bot/approvals-security-and-privacy>

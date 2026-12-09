# Dots（OpenAI）

Dots は ChatGPT の中で動き続けるエージェント。自分の dot にチャットで頼む。

| 項目 | 内容 |
|---|---|
| スキルの場所 | 2 通り。(1) つないだパソコンの `~/.agents/skills/reply-tone/`（手元のスキルは、パソコンをつないだときだけ使える）。(2) プラグインに入ったスキル |
| いつ読まれるか | 依頼がスキルの説明文に合ったとき |
| 毎回読まれる指示 | dot の custom instructions。チャットで「ずっと守る指示として覚えて」と伝える。モバイルは Customize → Behavior で見直せる。ChatGPT の custom instructions とは別 |
| 外のメッセージ | Gmail などはプラグインをつなぐ（読むだけ許して送信は許さない、という設定ができる）。Slack もつなげる。LINE の連携は見つからなかった |

## 入れ方

パソコンをつなぐ場合（スキルとして使う）：

1. そのパソコンで [Codex の入れ方](codex.md) の 1〜4 をやる。`~/.agents/skills/reply-tone/` にスキルが入る。
2. dot にそのパソコンをつなぐ。
3. dot のチャットに [snippets/remember.txt](../snippets/remember.txt) の文を送る。

パソコンをつながない場合（1 ファイル版を使う）：

1. dot のチャットに [prompt/reply-tone.md](../prompt/reply-tone.md) の中身を貼り、「人に送る文を作るときの手順として覚えて」と頼む。
2. 続けて `snippets/remember.txt` の文を送る。
3. 自分の文体の見本と、よく返信する相手のことをチャットで伝える。

どちらの場合も、送信を止めるルールを足しておく。Settings → Personalization → Custom rules で **Add** を押し、「外の相手にメッセージやメールを送る」に **Ask before taking action** を選ぶ。公式の資料にも、下書きを頼んだだけでは送信の許可にならないと書かれている。

## 確かめ方

dot に「取引先への返信を書いて」と頼み、返事が【相手】【読んだ空気】【下書き】の形か見る。

## 確かめた範囲

確かめていない。試した環境に dot が無かった。上の内容は公式の資料を読んでまとめたもの。custom instructions に入る文字数の上限は資料に書かれていない。1 ファイル版が長すぎて入らないときは、`snippets/remember.txt` だけを覚えさせ、1 ファイル版は返信を頼むたびに貼る。

## 出典

- custom instructions と custom rules：<https://learn.chatgpt.com/docs/dots/controls>
- パソコンとアプリの接続、手元のスキル：<https://learn.chatgpt.com/docs/dots/computers-and-apps>
- dot との連絡手段：<https://learn.chatgpt.com/docs/dots/channels>
- スキルの作り：<https://learn.chatgpt.com/docs/build-skills>

# Claude Duet（Anthropic）

Claude Duet は、人に連絡するように頼める Claude のアプリ。Claude のアカウントに入れたスキル・記憶・コネクタをそのまま使う。

| 項目 | 内容 |
|---|---|
| スキルの場所 | Claude のアカウント。claude.ai の Customize → Skills に ZIP で入れる |
| いつ読まれるか | 依頼が説明文に合ったとき。説明文は 200 字まで（このスキルの説明文は 175 字） |
| 毎回読まれる指示 | Claude Duet 専用の指示ファイルは資料に無い。チャットで「ずっと守るルールとして覚えて」と伝え、記憶に入れる |
| 外のメッセージ | Claude につないだコネクタ（Gmail、Slack など）を使う。承認すればつないだアカウントからメールを送れる。電話と SMS は送れない。Slack は制限つき。LINE のコネクタは見つからなかった |

## 入れ方

1. スキルのフォルダを ZIP にする。ZIP のいちばん上がフォルダになるようにする。

   ```bash
   git clone https://github.com/nerori-89/reply-tone.git
   cd reply-tone/skills
   zip -r reply-tone.zip reply-tone
   ```

   先に `reply-tone/style.md` に自分の文の見本を貼っておくと、見本ごと入る。

2. claude.ai の Settings → Capabilities で、コードの実行（新しい画面では「Create and edit files」）をオンにする。スキルはこれが要る。
3. [Customize → Skills](https://claude.ai/customize/skills) を開き、「+」→「Create skill」→「Upload a skill」で ZIP を入れ、スキルをオンにする。
4. Claude Duet のチャットに [snippets/remember.txt](../snippets/remember.txt) の文を送る。
5. よく返信する相手のこと（関係、丁寧さ、送る前に確認するか）をチャットで伝える。入れたスキルのファイルには Claude 側から書き込めないので、相手メモと「直された点」は記憶に持たせる。

## 確かめ方

Claude Duet に「取引先への返信を書いて」と頼み、返事が【相手】【読んだ空気】【下書き】の形か見る。claude.ai のふつうのチャットでも同じスキルが使われるので、先にそちらで試せる。

## 確かめた範囲

確かめていない。Claude Duet は順番待ちの研究プレビューで、試した環境に無かった。上の内容は公式の資料を読んでまとめたもの。

## 出典

- Claude Duet の概要、コネクタ、送信の承認、制限：<https://support.claude.com/en/articles/17631495-get-started-with-claude-duet>
- スキルの入れ方：<https://support.claude.com/en/articles/12512180-use-skills-in-claude>
- スキルの作り方、説明文の上限、ZIP の形：<https://support.claude.com/en/articles/12512198-how-to-create-custom-skills>

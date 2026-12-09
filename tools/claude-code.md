# Claude Code

| 項目 | 内容 |
|---|---|
| スキルの場所 | 自分用は `~/.claude/skills/reply-tone/`。プロジェクト用は `<プロジェクト>/.claude/skills/reply-tone/` |
| いつ読まれるか | 毎回読まれるのは名前と説明文だけ。本文は、依頼が説明文に合ったとき、または `/reply-tone` と打ったときに読まれる |
| 毎回読まれる指示 | `~/.claude/CLAUDE.md`（全プロジェクト共通）、`<プロジェクト>/CLAUDE.md` |
| 外のメッセージ | Gmail や Slack はコネクタや MCP サーバーをつなげば読める・送れる。LINE の公式の連携は無いので、トークを貼って下書きをもらい、自分で貼り付ける |

## 入れ方

1. このリポジトリを手元に置く。

   ```bash
   git clone https://github.com/nerori-89/reply-tone.git
   cd reply-tone
   ```

2. スキルをコピーし、毎回読まれる指示にも一節を足す。

   ```bash
   ./install.sh claude --with-rule
   ```

   `~/.claude/skills/reply-tone/` にスキルが入り、`~/.claude/CLAUDE.md` の末尾に [snippets/always-on.md](../snippets/always-on.md) の一節が足される。どちらも書き込む前に確認が出る。

3. `~/.claude/skills/reply-tone/style.md` に、自分が実際に送った文を貼る。
4. よく返信する相手のメモを作る。`contact-template.md` を `contacts/<呼び名>.md` に写して埋める。

手でやる場合は、`skills/reply-tone` フォルダを `~/.claude/skills/` にコピーし、`snippets/always-on.md` の中身を `~/.claude/CLAUDE.md` に貼る。

### 会社ごとに分ける

相手メモを会社ごとに分けるなら、その会社の作業フォルダに `memory/contacts/` を作ってメモを置き、そのフォルダの `CLAUDE.md` に `snippets/always-on.md` を貼る。そのフォルダで Claude Code を開いたときだけ、その会社のメモが読まれる。

## 確かめ方

1. Claude Code を開き直す。
2. `/skills` と打ち、一覧に `reply-tone` があるか見る。
3. 「取引先への返信を書いて。Chatwork で山田さんから『お見積りの件、いつ頃いただけそうでしょうか？』と来ています」と頼む。
4. 返事が【相手】【読んだ空気】【下書き】【迷った点】の形で出て、道具の記録に `Skill(reply-tone)` があれば、スキルが使われている。

## 確かめた範囲

Claude Code 2.1.339（macOS）で、プロジェクト用の置き場所（`.claude/skills/reply-tone/`）に入れて試した。

- 指示を足さない状態で「取引先への返信を書いて」と頼む → `reply-tone` が呼ばれ、下書きの形で返った。
- `CLAUDE.md` に一節を足した状態で「『了解です！』に一言返しといて」と頼む → 短い返信でも `reply-tone` が呼ばれた。

自分用の置き場所（`~/.claude/skills/`）への配置は、`install.sh` を仮のホームフォルダで動かしてファイルの置かれ方だけ確かめた。

## 出典

- スキルの場所と読まれ方：<https://code.claude.com/docs/en/skills>
- CLAUDE.md の読まれ方：<https://code.claude.com/docs/en/memory>

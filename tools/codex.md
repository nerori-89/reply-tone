# Codex

| 項目 | 内容 |
|---|---|
| スキルの場所 | 自分用は `~/.agents/skills/reply-tone/`。リポジトリ用は `<リポジトリ>/.agents/skills/reply-tone/` |
| いつ読まれるか | はじめに読まれるのは名前・説明文・ファイルの場所の一覧だけ。本文は、依頼が説明文に合ったとき、または `$reply-tone` と書いたときに読まれる |
| 毎回読まれる指示 | `~/.codex/AGENTS.md`（全体）、`<リポジトリ>/AGENTS.md`。Codex は作業を始める前に必ず読む |
| 外のメッセージ | Gmail などはプラグインや MCP サーバーをつなげば扱える。LINE の公式の連携は無いので、トークを貼って下書きをもらう |

## 入れ方

1. このリポジトリを手元に置く。

   ```bash
   git clone https://github.com/nerori-89/reply-tone.git
   cd reply-tone
   ```

2. スキルをコピーし、毎回読まれる指示にも一節を足す。

   ```bash
   ./install.sh codex --with-rule
   ```

   `~/.agents/skills/reply-tone/` にスキルが入り、`~/.codex/AGENTS.md` の末尾に [snippets/always-on.md](../snippets/always-on.md) の一節が足される。どちらも書き込む前に確認が出る。

3. `~/.agents/skills/reply-tone/style.md` に、自分が実際に送った文を貼る。
4. よく返信する相手のメモを作る。`contact-template.md` を `contacts/<呼び名>.md` に写して埋める。

会社ごとに分けるなら、その会社のリポジトリに `memory/contacts/` を作り、そのリポジトリの `AGENTS.md` に `snippets/always-on.md` を貼る。

## 確かめ方

1. Codex を開き直す（指示は起動のたびに読み直される）。
2. `/skills` または `$` と打ち、一覧に `reply-tone` があるか見る。
3. 「取引先への返信を書いて。Chatwork で山田さんから『お見積りの件、いつ頃いただけそうでしょうか？』と来ています」と頼む。
4. Codex が `reply-tone/SKILL.md` を読む様子が出て、返事が【相手】【読んだ空気】【下書き】の形なら、スキルが使われている。

## 確かめた範囲

Codex CLI 0.173（macOS）で、リポジトリ用の置き場所（`.agents/skills/reply-tone/`）に入れて試した。

- 指示を足さない状態で「取引先への返信を書いて」と頼む → `SKILL.md` を読み、下書きの形で返った。
- `AGENTS.md` に一節を足した状態で「『了解です！』に一言返しといて」と頼む → 短い返信でも `SKILL.md` を読んだ。

自分用の置き場所（`~/.agents/skills/`）への配置は、`install.sh` を仮のホームフォルダで動かしてファイルの置かれ方だけ確かめた。

## 出典

- スキルの場所と読まれ方：<https://learn.chatgpt.com/docs/build-skills>
- AGENTS.md の読まれ方：<https://learn.chatgpt.com/docs/agent-configuration/agents-md>

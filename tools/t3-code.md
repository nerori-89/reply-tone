# T3 Code

T3 Code（<https://t3.codes>）は、手元の Claude Code や Codex などを 1 つの画面から動かすアプリ。スキルや指示の置き場所は T3 Code 自身には無く、中で動かすエージェントのものがそのまま使われる。

| 項目 | 内容 |
|---|---|
| スキルの場所 | 中で動かすエージェントの置き場所。Claude なら `~/.claude/skills/reply-tone/` とプロジェクトの `.claude/skills/`。Codex なら `~/.agents/skills/reply-tone/` |
| いつ読まれるか | エージェントごとの作りに従う（依頼が説明文に合ったとき）。入力欄で `$reply-tone` と打って名指しもできる |
| 毎回読まれる指示 | エージェントごとのファイル。Claude は `~/.claude/CLAUDE.md`、Codex は `~/.codex/AGENTS.md` |
| 外のメッセージ | Settings → Tools で MCP サーバーを足すと、各エージェントに渡る。公式の資料に Gmail の MCP サーバーの設定例がある。LINE は貼り付けの運用 |

## 入れ方

1. [Claude Code の入れ方](claude-code.md)、または [Codex の入れ方](codex.md) の通りにスキルと指示を入れる。T3 Code はそれをそのまま読む。
2. T3 Code のコマンドパレットから **Restart agent session** を実行する。スキルを足したあとは、これをしないと次のメッセージに反映されない。
3. Settings → Tools の設定（`~/.t3/userdata/settings.json`）の `disabledSkills` に `reply-tone` が入っていないことを確かめる。入っているとエージェントから隠される。

## 確かめ方

1. スレッドの入力欄で `$` と打ち、一覧に `reply-tone` があるか見る。
2. 「取引先への返信を書いて」と頼み、返事が【相手】【読んだ空気】【下書き】の形か見る。

## 確かめた範囲

確かめていない。試した Mac に T3 Code が入っていなかった。上の内容は公式の資料を読んでまとめたもの。中で動く Claude Code と Codex は、それぞれ単体で確かめている。

## 出典

- スキルと MCP サーバー：<https://github.com/pingdotgg/t3code/blob/main/docs/user/tools.md>
- Claude の扱い：<https://github.com/pingdotgg/t3code/blob/main/docs/user/providers-claude.md>
- Codex の扱い：<https://github.com/pingdotgg/t3code/blob/main/docs/user/providers-codex.md>
- 入力欄の `$` とセッションの再起動：<https://github.com/pingdotgg/t3code/blob/main/docs/user/composer.md>

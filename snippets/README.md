# 常時読まれる指示に入れる文

スキルは「説明文が依頼に合ったとき」に読まれる作りで、読まれない回がありえる。毎回読ませるには、各ツールが毎回必ず読む指示に、次のどちらかを入れる。

| ファイル | 使う場面 | 入れる先 |
|---|---|---|
| [always-on.md](always-on.md) | 指示ファイルがあるツール | Claude Code の `~/.claude/CLAUDE.md`、Codex の `~/.codex/AGENTS.md`、Orca の bot の `SOUL.md`。T3 Code は中で動く Claude Code や Codex のファイルに入れる |
| [remember.txt](remember.txt) | チャットで覚えさせるツール | Grok Bot、Dots、Muse、Claude Duet のチャットにそのまま送る |

1 行だけ入れるなら、これで足りる。

```
人に送る文（届いた連絡への返信も、こちらから送る連絡・お知らせ・お願い・催促・グループへの投稿も）を作るときは、短い一言でも、書く前に必ず reply-tone スキルを読み、その手順で書く。
```

`always-on.md` の 2 行目（相手メモの場所）は、自分の置き場所に書き換える。会社ごとに分けるなら、その会社の作業フォルダの CLAUDE.md や AGENTS.md に、その会社用の場所を書く。

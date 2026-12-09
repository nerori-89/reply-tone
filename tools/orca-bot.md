# Orca の bot

Orca の bot は、bot ごとにホームのフォルダを持つ。会社ごとに bot を分けていれば、相手メモも自然に会社ごとに分かれる。

| 項目 | 内容 |
|---|---|
| スキルの場所 | bot のホームの `skills/reply-tone/SKILL.md` |
| いつ読まれるか | 依頼が説明文に合ったとき（Orca の公開資料では確かめられていない） |
| 毎回読まれる指示 | bot のホームの `SOUL.md`（bot が何者で、どう動くかを書くファイル） |
| 相手メモの場所 | bot のホームの `memory/contacts/<呼び名>.md` |
| 外のメッセージ | bot につないだ連携による（Slack、Gmail など）。つないでいないツールは貼り付けの運用 |

## 入れ方

1. bot のホームに `skills/reply-tone/` を作り、このリポジトリの `skills/reply-tone/` の中身（SKILL.md、style.md、channels.md、contact-template.md）を置く。
2. bot の `SOUL.md` に [snippets/always-on.md](../snippets/always-on.md) の一節を足す。SOUL.md は持ち主が頼んだときだけ変える決まりなので、bot に「SOUL.md にこの一節を足して」と頼む。
3. 相手メモは bot のホームの `memory/contacts/` に置く。bot の外へ持ち出さない。
4. `style.md` はどの bot でも同じ中身でよい。本人の書き方は会社が違っても変わらないため。

## 確かめ方

bot に「取引先への返信を書いて」と頼み、返事が【相手】【読んだ空気】【下書き】の形か見る。

## 確かめた範囲

確かめていない。このリポジトリを作る作業では bot には入れていない。

## 出典

bot のホームに Orca が書き出す `AGENTS.md` の説明（SOUL.md と MEMORY.md の役割）。公開の資料の URL は見つけていない。

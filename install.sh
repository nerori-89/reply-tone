#!/usr/bin/env bash
# reply-tone スキルを Claude Code と Codex の置き場所へコピーする。
#   ./install.sh                 両方に入れる
#   ./install.sh claude          Claude Code だけ（~/.claude/skills/reply-tone）
#   ./install.sh codex           Codex だけ（~/.agents/skills/reply-tone）
#   ./install.sh --with-rule     常時読まれる指示（CLAUDE.md / AGENTS.md）にも 1 節を足す
#   ./install.sh --yes           確認せずに上書きする
#   ./install.sh --dry-run       何をするかを表示するだけ
#
# 決まり：
#   - SKILL.md と contact-template.md は、違いがあれば確認してから上書きする（前の版は .bak に残す）。
#   - style.md、channels.md は使う人が書き込むファイルなので、既にあれば触らない。
#   - contacts/（相手メモ）は上書きも削除もしない。
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
src="$here/skills/reply-tone"
rule="$here/snippets/always-on.md"

target="all"
with_rule=0
yes=0
dry=0
for a in "$@"; do
  case "$a" in
    claude|codex|all) target="$a" ;;
    --with-rule) with_rule=1 ;;
    --yes|-y) yes=1 ;;
    --dry-run) dry=1 ;;
    -h|--help) sed -n '2,13p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    *) echo "分からない引数です: $a" >&2; exit 2 ;;
  esac
done

[ -f "$src/SKILL.md" ] || { echo "skills/reply-tone/SKILL.md が見つかりません。リポジトリの中で実行してください。" >&2; exit 1; }

confirm() { # $1 = 質問。はいなら 0
  [ "$yes" = 1 ] && return 0
  if [ ! -t 0 ]; then
    echo "  （確認できないので飛ばします。上書きするには --yes を付けてください）"
    return 1
  fi
  printf '%s [y/N] ' "$1"
  read -r ans
  case "$ans" in y|Y|yes) return 0 ;; *) return 1 ;; esac
}

run() { if [ "$dry" = 1 ]; then echo "  （予定）$*"; else "$@"; fi; }

# 確認してから上書きするファイル
copy_managed() { # $1 = ファイル名, $2 = 入れ先
  local f="$1" dest="$2"
  if [ ! -e "$dest/$f" ]; then
    run cp "$src/$f" "$dest/$f"; echo "  入れました: $f"
  elif cmp -s "$src/$f" "$dest/$f"; then
    echo "  同じ内容です: $f"
  elif confirm "  $dest/$f は中身が違います。上書きしますか？（前の版は $f.bak に残します）"; then
    run cp "$dest/$f" "$dest/$f.bak"
    run cp "$src/$f" "$dest/$f"; echo "  上書きしました: $f"
  else
    echo "  そのままにしました: $f"
  fi
}

# 使う人が書き込むファイル。既にあれば触らない
copy_if_absent() { # $1 = ファイル名（相対）, $2 = 入れ先
  local f="$1" dest="$2"
  if [ -e "$dest/$f" ]; then
    echo "  既にあるので触りません: $f"
  else
    run cp "$src/$f" "$dest/$f"; echo "  入れました: $f"
  fi
}

install_to() { # $1 = 表示名, $2 = 入れ先
  local name="$1" dest="$2"
  echo "$name → $dest"
  run mkdir -p "$dest/contacts"
  copy_managed SKILL.md "$dest"
  copy_managed contact-template.md "$dest"
  copy_if_absent style.md "$dest"
  copy_if_absent channels.md "$dest"
  copy_if_absent contacts/README.md "$dest"
}

add_rule() { # $1 = 表示名, $2 = 指示ファイル
  local name="$1" file="$2"
  if [ -f "$file" ] && grep -q 'reply-tone:start' "$file"; then
    echo "$name の指示には既に入っています: $file"
    return 0
  fi
  if confirm "$file に「人に送る文を書くたびに reply-tone を使う」の一節を足しますか？"; then
    run mkdir -p "$(dirname "$file")"
    if [ "$dry" = 1 ]; then
      echo "  （予定）$file の末尾に snippets/always-on.md を足す"
    else
      { [ -s "$file" ] && echo; cat "$rule"; } >> "$file"
    fi
    echo "  足しました: $file"
  else
    echo "  足しませんでした: $file"
  fi
}

claude_home="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
codex_home="${CODEX_HOME:-$HOME/.codex}"

if [ "$target" = claude ] || [ "$target" = all ]; then
  install_to "Claude Code" "$claude_home/skills/reply-tone"
  [ "$with_rule" = 1 ] && add_rule "Claude Code" "$claude_home/CLAUDE.md"
fi
if [ "$target" = codex ] || [ "$target" = all ]; then
  install_to "Codex" "$HOME/.agents/skills/reply-tone"
  [ "$with_rule" = 1 ] && add_rule "Codex" "$codex_home/AGENTS.md"
fi

echo
echo "次にやること："
echo "  1. style.md に自分が実際に送った文を貼る"
echo "  2. よく返信する相手のメモを contact-template.md から作る"
[ "$with_rule" = 1 ] || echo "  3. 毎回必ず使わせるには ./install.sh --with-rule（または snippets/always-on.md を手で貼る）"

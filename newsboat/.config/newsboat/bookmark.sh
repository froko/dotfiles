#!/usr/bin/env bash
# Newsboat bookmark-cmd: append a bookmark to the zk bookmarks note in ~/notes.
# Newsboat calls it with: <url> <title> <description> <feed title>
# Override the target with NEWSBOAT_BOOKMARKS_FILE.
set -euo pipefail

url="${1:?missing url}"
title="${2:-$url}"
feed="${4:-}"

notes_dir="${ZK_NOTEBOOK_DIR:-$HOME/notes}"
file="${NEWSBOAT_BOOKMARKS_FILE:-}"
if [[ -z "$file" ]]; then
  shopt -s nullglob
  matches=("$notes_dir"/*-bookmarks.md)
  if ((${#matches[@]} != 1)); then
    echo "expected exactly one $notes_dir/*-bookmarks.md, found ${#matches[@]}" >&2
    exit 1
  fi
  file="${matches[0]}"
fi

# One line per bookmark: collapse whitespace, escape brackets for the link text
clean() { tr '\n\r\t' '   ' <<<"$1" | sed -e 's/  */ /g' -e 's/^ //' -e 's/ $//'; }
title="$(clean "$title" | sed -e 's/\[/\\[/g' -e 's/\]/\\]/g')"
feed="$(clean "$feed")"

meta="$(date "+%B %-d, %Y")"
[[ -n "$feed" ]] && meta="$feed, $meta"

printf -- '- [%s](%s) (%s)\n' "$title" "$url" "$meta" >>"$file"

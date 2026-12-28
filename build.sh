#!/bin/bash
set -eu

source_file=${1:-index.md}
output=${source_file%.*}.html
theme=$(dirname "$0")/theme

case "$source_file" in
  *.md|*.markdown|*.MD) ;;
  *) echo "Markdown ファイルを指定してください。" >&2; exit 1 ;;
esac

pandoc --from=commonmark_x-implicit_figures --to=html5+task_lists --standalone \
  --template="$theme/page.html" --lua-filter="$theme/title.lua" \
  --include-in-header="$theme/style.html" --toc --toc-depth=3 \
  --wrap=none --output="$output" -- "$source_file"

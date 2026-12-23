#!/bin/sh
set -eu
# Paseo の非対話シェルではユーザー領域が PATH に含まれない場合がある。
if command -v python3 >/dev/null 2>&1; then
    exec python3 "$@"
fi
if [ -n "${HOME:-}" ] && [ -x "$HOME/.local/bin/python3" ]; then
    exec "$HOME/.local/bin/python3" "$@"
fi
echo '不足: python3（Python 3.9 以上）' >&2
exit 127

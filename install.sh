#!/bin/sh
# Deprecated: GitHub Releases in TenzaiLabs/tenzai-cli are retired (last release: 0.3.0).
# Delegates to the managed Tenzai installer at https://static.tenzai.io/dl-static/install.sh.
set -eu

INSTALLER_URL="https://static.tenzai.io/dl-static/install.sh"

printf 'tenzai installer: https://raw.githubusercontent.com/TenzaiLabs/tenzai-cli/main/install.sh is deprecated.\n' >&2
printf 'tenzai installer: Use: curl -sSf %s | sh\n' "$INSTALLER_URL" >&2

command -v curl >/dev/null 2>&1 || {
    printf 'tenzai installer: curl is required\n' >&2
    exit 1
}

tmp_script="$(mktemp "${TMPDIR:-/tmp}/tenzai-dl-static-install.XXXXXX")"
trap 'rm -f "$tmp_script"' EXIT
trap 'exit 1' HUP INT TERM

curl --proto '=https' --tlsv1.2 -sSf "$INSTALLER_URL" -o "$tmp_script"
sh "$tmp_script" --component cli "$@"

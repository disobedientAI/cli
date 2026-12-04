#!/usr/bin/env sh
# Installs the latest disobedient release.
#
#   curl -fsSL https://raw.githubusercontent.com/disobedientAI/cli/master/install.sh | sh
#
# DISOBEDIENT_INSTALL_DIR picks the folder (default ~/.local/bin).
# DISOBEDIENT_VERSION picks a release tag (default the latest).
set -eu

repo=disobedientAI/cli
dir="${DISOBEDIENT_INSTALL_DIR:-$HOME/.local/bin}"

case "$(uname -s)" in
  Linux) os=linux ;;
  Darwin) os=darwin ;;
  *) echo "Unsupported OS $(uname -s). On Windows, download the zip from https://github.com/$repo/releases" >&2; exit 1 ;;
esac
case "$(uname -m)" in
  x86_64 | amd64) arch=amd64 ;;
  arm64 | aarch64) arch=arm64 ;;
  *) echo "Unsupported CPU $(uname -m)" >&2; exit 1 ;;
esac

tag="${DISOBEDIENT_VERSION:-}"
if [ -z "$tag" ]; then
  tag="$(curl -fsSL "https://api.github.com/repos/$repo/releases/latest" | sed -n 's/.*"tag_name": *"\([^"]*\)".*/\1/p' | head -n 1)"
fi
[ -n "$tag" ] || { echo "Couldn't find the latest release of $repo" >&2; exit 1; }

archive="disobedient_${tag#v}_${os}_${arch}.tar.gz"
base="https://github.com/$repo/releases/download/$tag"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

echo "Downloading disobedient $tag ($os/$arch)..."
curl -fsSL -o "$tmp/$archive" "$base/$archive"
curl -fsSL -o "$tmp/checksums.txt" "$base/checksums.txt"

want="$(awk -v f="$archive" '$2 == f { print $1 }' "$tmp/checksums.txt")"
if command -v sha256sum >/dev/null 2>&1; then
  got="$(sha256sum "$tmp/$archive" | awk '{ print $1 }')"
else
  got="$(shasum -a 256 "$tmp/$archive" | awk '{ print $1 }')"
fi
[ -n "$want" ] && [ "$got" = "$want" ] || { echo "Checksum mismatch for $archive" >&2; exit 1; }

tar -xzf "$tmp/$archive" -C "$tmp" disobedient
mkdir -p "$dir"
mv "$tmp/disobedient" "$dir/disobedient"
chmod 755 "$dir/disobedient"
echo "Installed $dir/disobedient"

case ":$PATH:" in
  *":$dir:"*) ;;
  *) echo "Add $dir to your PATH to run it as 'disobedient'." ;;
esac
echo "Next: disobedient login"

#!/bin/sh
# TUI App user install. The latest release always supplies a version-matched installer.
(
  set -eu
  version='v0.2.1'
  base="https://github.com/rogeriosantos/tui-app-releases/releases/download/$version"
  case "$(uname -s)" in
    Darwin) os=macos ;;
    Linux) os=linux ;;
    *) echo 'Use install.ps1 on Windows. This installer supports macOS and Linux.' >&2; exit 1 ;;
  esac
  case "$(uname -m)" in
    arm64|aarch64) arch=arm64 ;;
    x86_64|amd64) arch=x64 ;;
    *) echo "Unsupported CPU: $(uname -m)" >&2; exit 1 ;;
  esac
  asset=tui-app-$os-$arch
  bin="${TUI_APP_BIN_DIR:-$HOME/.local/bin}"
  target="$bin/tui-app"
  mkdir -p "$bin"
  if [ -L "$target" ] || { [ -e "$target" ] && [ ! -f "$target" ]; }; then
    echo "Refusing to overwrite a link or directory at $target" >&2; exit 1
  fi
  tmp=$(mktemp -d "$bin/.tui-app.XXXXXXXX")
  trap 'rm -rf "$tmp"' EXIT
  trap 'exit 1' HUP INT TERM
  fetch() { curl -q --proto '=https' --proto-redir '=https' -fsSL --retry 3 "$base/$1" -o "$tmp/$1"; }
  echo "Downloading $asset $version"
  fetch SHA256SUMS
  fetch "$asset"
  expected=$(awk -v wanted="$asset" '$2==wanted {print $1}' "$tmp/SHA256SUMS")
  if command -v sha256sum >/dev/null 2>&1; then
    actual=$(sha256sum < "$tmp/$asset")
  else
    actual=$(shasum -a 256 < "$tmp/$asset")
  fi
  if [ "${#expected}" -ne 64 ] || [ "$expected" != "${actual%% *}" ]; then
    echo "SHA-256 mismatch for $asset. Installation stopped." >&2; exit 1
  fi
  chmod 755 "$tmp/$asset"
  "$tmp/$asset" --self-test
  if [ -f "$target" ]; then
    cp -p "$target" "$tmp/previous"
    mv -f "$tmp/previous" "$target.previous"
  fi
  mv -f "$tmp/$asset" "$target"
  echo "Installed $version at $target"
  case ":${PATH:-}:" in
    *:"$bin":*) echo 'Run tui-app in your project folder.' ;;
    *) printf 'Run "%s" or add this directory to your PATH:\n  export PATH="%s:$PATH"\n' "$target" "$bin" ;;
  esac
)

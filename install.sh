#!/usr/bin/env sh
set -eu

REPO="forgoneops/blood-craft-anything"
INSTALL_DIR="${INSTALL_DIR:-${HOME}/.local/bin}"
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

mkdir -p "$INSTALL_DIR"

OS="$(uname -s)"
ARCH="$(uname -m)"

case "$OS:$ARCH" in
  Linux:x86_64) platform=linux-x86_64 ;;
  Darwin:arm64) platform=darwin-arm64 ;;
  Darwin:x86_64) platform=darwin-x86_64 ;;
  *) platform= ;;
esac

if [ -n "$platform" ] && [ "${BUILD_FROM_SOURCE:-0}" != 1 ]; then
  asset="blood-craft-anything-$platform"
  base="https://github.com/$REPO/releases/latest/download"
  if curl -fsSL "$base/$asset" -o "$TMP_DIR/$asset"; then
    curl -fsSL "$base/SHA256SUMS.txt" -o "$TMP_DIR/SHA256SUMS.txt"
    (
      cd "$TMP_DIR"
      grep -E "^[[:xdigit:]]{64}  $asset\$" SHA256SUMS.txt > selected.sha256
      test "$(wc -l < selected.sha256)" -eq 1
      case "$OS" in
        Darwin) shasum -a 256 -c selected.sha256 ;;
        Linux) sha256sum -c selected.sha256 ;;
      esac
    )
    install -m 755 "$TMP_DIR/$asset" "$INSTALL_DIR/blood-craft-anything"
    "$INSTALL_DIR/blood-craft-anything" doctor
    exit 0
  fi
  echo "No binary downloaded. Trying a source build." >&2
fi

if [ "$platform" = darwin-x86_64 ]; then
  echo "Blood 0.0.28 has no native Intel Mac compiler. Cross-build on Apple Silicon." >&2
  exit 1
fi

if ! command -v blood >/dev/null 2>&1 && [ ! -x "${HOME}/.blood/bin/blood" ]; then
  echo "Installing Blood toolchain from https://blood-lang.org/install.sh ..."
  curl -fsSL https://blood-lang.org/install.sh -o "$TMP_DIR/blood.sh"
  sh "$TMP_DIR/blood.sh" --version 0.0.28
fi

BLOOD_BIN="$(command -v blood || echo "${HOME}/.blood/bin/blood")"
echo "Cloning ${REPO} ..."
git clone --depth 1 "https://github.com/${REPO}.git" "${TMP_DIR}/src"
cd "${TMP_DIR}/src"
"$BLOOD_BIN" pkg lock
BLOOD_JOBS=${BLOOD_JOBS:-2} "$BLOOD_BIN" build -o "${INSTALL_DIR}/blood-craft-anything"
chmod +x "${INSTALL_DIR}/blood-craft-anything"

echo "Installed to ${INSTALL_DIR}/blood-craft-anything"
"${INSTALL_DIR}/blood-craft-anything" doctor

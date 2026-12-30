#!/usr/bin/env sh
set -eu

REPO="forgoneops/blood-craft-anything"
INSTALL_DIR="${INSTALL_DIR:-${HOME}/.local/bin}"
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

mkdir -p "$INSTALL_DIR"

OS="$(uname -s)"
ARCH="$(uname -m)"

# Fast path: download prebuilt static/native Linux x86_64 binary from GitHub Releases + verify SHA-256
if [ "$OS" = "Linux" ] && [ "$ARCH" = "x86_64" ] && [ "${BUILD_FROM_SOURCE:-0}" != "1" ]; then
  BIN_URL="https://github.com/${REPO}/releases/latest/download/blood-craft-anything-linux-x86_64"
  SUM_URL="https://github.com/${REPO}/releases/latest/download/SHA256SUMS.txt"
  echo "Downloading prebuilt binary from ${BIN_URL} ..."
  if curl -fsSL "$BIN_URL" -o "${TMP_DIR}/blood-craft-anything-linux-x86_64"; then
    if curl -fsSL "$SUM_URL" -o "${TMP_DIR}/SHA256SUMS.txt" && command -v sha256sum >/dev/null 2>&1; then
      (cd "$TMP_DIR" && sha256sum -c SHA256SUMS.txt)
    fi
    install -m 755 "${TMP_DIR}/blood-craft-anything-linux-x86_64" "${INSTALL_DIR}/blood-craft-anything"
    echo "Installed prebuilt binary to ${INSTALL_DIR}/blood-craft-anything"
    "${INSTALL_DIR}/blood-craft-anything" doctor
    exit 0
  fi
  echo "Prebuilt binary unavailable; falling back to source build..."
fi

if ! command -v blood >/dev/null 2>&1 && [ ! -x "${HOME}/.blood/bin/blood" ]; then
  echo "Installing Blood toolchain from https://blood-lang.org/install.sh ..."
  curl -fsSL https://blood-lang.org/install.sh | sh
fi

BLOOD_BIN="$(command -v blood || echo "${HOME}/.blood/bin/blood")"
echo "Cloning ${REPO} ..."
git clone --depth 1 "https://github.com/${REPO}.git" "${TMP_DIR}/src"
cd "${TMP_DIR}/src"
"$BLOOD_BIN" pkg lock
"$BLOOD_BIN" build -o "${INSTALL_DIR}/blood-craft-anything"
chmod +x "${INSTALL_DIR}/blood-craft-anything"

echo "Installed to ${INSTALL_DIR}/blood-craft-anything"
"${INSTALL_DIR}/blood-craft-anything" doctor

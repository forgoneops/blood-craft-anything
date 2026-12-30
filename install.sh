#!/usr/bin/env sh
set -eu

REPO="forgoneops/blood-craft-anything"
INSTALL_DIR="${HOME}/.local/bin"
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

mkdir -p "$INSTALL_DIR"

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

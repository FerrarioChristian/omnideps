#!/usr/bin/env bash
set -euo pipefail

REPO="FerrarioChristian/omnideps"
BIN_NAME="omnideps"
BASE_URL="https://github.com/${REPO}/releases/latest/download"

# Detect OS and CPU architecture
OS="$(uname -s)"
ARCH="$(uname -m)"

case "${OS}" in
  Darwin)
    case "${ARCH}" in
      arm64|aarch64) ASSET="omnideps-macos-aarch64" ;;
      x86_64)        ASSET="omnideps-macos-x86_64" ;;
      *)
        echo "Unsupported macOS architecture: ${ARCH}" >&2
        exit 1
        ;;
    esac
    ;;
  Linux)
    case "${ARCH}" in
      x86_64|amd64) ASSET="omnideps-linux-x86_64" ;;
      *)
        echo "Unsupported Linux architecture: ${ARCH}" >&2
        echo "Please build from source: https://github.com/${REPO}#building-from-source" >&2
        exit 1
        ;;
    esac
    ;;
  *)
    echo "Unsupported operating system: ${OS}" >&2
    echo "For Windows, download omnideps-windows-x86_64.exe from https://github.com/${REPO}/releases/latest" >&2
    exit 1
    ;;
esac

# Choose install directory (override with OMNIDEPS_INSTALL_DIR)
if [ -n "${OMNIDEPS_INSTALL_DIR:-}" ]; then
  INSTALL_DIR="${OMNIDEPS_INSTALL_DIR}"
elif [ -w "/usr/local/bin" ]; then
  INSTALL_DIR="/usr/local/bin"
else
  INSTALL_DIR="${HOME}/.local/bin"
fi

TMP_FILE="$(mktemp)"
trap 'rm -f "${TMP_FILE}"' EXIT

DOWNLOAD_URL="${BASE_URL}/${ASSET}"
echo "Downloading ${ASSET} from ${DOWNLOAD_URL}..."
curl -fsSL "${DOWNLOAD_URL}" -o "${TMP_FILE}"
chmod +x "${TMP_FILE}"

# On macOS, clear quarantine attribute if set so Gatekeeper does not block the downloaded binary
if [ "${OS}" = "Darwin" ] && command -v xattr >/dev/null 2>&1; then
  xattr -d com.apple.quarantine "${TMP_FILE}" 2>/dev/null || true
fi

mkdir -p "${INSTALL_DIR}"
TARGET="${INSTALL_DIR}/${BIN_NAME}"

if [ -w "${INSTALL_DIR}" ]; then
  mv "${TMP_FILE}" "${TARGET}"
else
  echo "Installing to ${TARGET} (requires sudo)..."
  sudo mv "${TMP_FILE}" "${TARGET}"
fi

echo "Installed Omnideps to ${TARGET}"

if ! command -v "${BIN_NAME}" >/dev/null 2>&1; then
  echo ""
  echo "Note: ${INSTALL_DIR} is not currently in your PATH."
  echo "Add it to your shell profile (~/.zshrc or ~/.bashrc):"
  echo "  export PATH=\"${INSTALL_DIR}:\$PATH\""
else
  "${BIN_NAME}" --version
fi

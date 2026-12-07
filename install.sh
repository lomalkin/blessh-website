#!/bin/sh
# Installs blessh on this machine the way its platform installs it:
#
#   curl -fsSL https://blessh.org/install.sh | sh
#   wget -qO- https://blessh.org/install.sh | sh
#
# With --server (| sh -s -- --server) the server is turned on as well.
#
# macOS: Homebrew, `brew install lomalkin/tap/blessh`.
# Debian, Ubuntu, Raspberry Pi OS: the install script of the latest release,
# which checks the package against its checksum and installs it with apt.
# This script only chooses between them; arguments go through unchanged.

set -eu

TAP_FORMULA="lomalkin/tap/blessh"
RELEASE_SCRIPT="https://github.com/lomalkin/blessh/releases/latest/download/install.sh"
DOCS="https://github.com/lomalkin/blessh#installing"

fail() {
    echo "blessh install: $*" >&2
    exit 1
}

# Everything runs from main, called on the last line: a download cut short
# must not run half a script.
main() {
    server=0
    for arg in "$@"; do
        case "$arg" in
        --server) server=1 ;;
        *) fail "unknown option $arg (--server also turns the server on)" ;;
        esac
    done

    case "$(uname -s)" in
    Darwin) install_macos ;;
    Linux) install_linux "$@" ;;
    *) fail "$(uname -s) is not supported yet, see $DOCS" ;;
    esac
}

install_macos() {
    command -v brew > /dev/null ||
        fail "needs Homebrew (https://brew.sh); then: brew install $TAP_FORMULA"
    brew install "$TAP_FORMULA"
    if [ "$server" = 1 ]; then
        echo "To let others log in to this Mac over Bluetooth, run: blessh server enable"
    fi
}

install_linux() {
    command -v apt-get > /dev/null ||
        fail "packages exist for Debian, Ubuntu and Raspberry Pi OS only, see $DOCS"
    script=$(mktemp)
    trap 'rm -f "$script"' EXIT
    if command -v curl > /dev/null; then
        curl -fsSL -o "$script" "$RELEASE_SCRIPT"
    elif command -v wget > /dev/null; then
        wget -q -O "$script" "$RELEASE_SCRIPT"
    else
        fail "needs curl or wget"
    fi
    sh "$script" "$@"
}

main "$@"

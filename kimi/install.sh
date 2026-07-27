#!/usr/bin/env bash
#
# Kimi CLI (code.kimi.com)
#
# Installs to ~/.kimi-code; fish/config.fish.symlink puts ~/.kimi-code/bin on PATH.

if ! command -v kimi >/dev/null 2>&1 && [ ! -x "$HOME/.kimi-code/bin/kimi" ]
then
  echo "  Installing Kimi CLI for you."
  curl -fsSL https://code.kimi.com/kimi-code/install.sh | bash
fi

exit 0

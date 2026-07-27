#!/usr/bin/env bash

# Setup fish shell
FISH_BIN="$(command -v fish)"

if [ -z "${FISH_BIN}" ]; then
  echo "fish is not installed yet (it should be installed via the Brewfile first)"
  exit 1
fi

if [ "$(grep -F "${FISH_BIN}" /etc/shells)" == "" ]; then
  echo "Adding fish to /etc/shells"
  echo "${FISH_BIN}" | sudo tee -a /etc/shells
fi

if ! [ "${SHELL}" == "${FISH_BIN}" ]; then
  chsh -s "${FISH_BIN}"
fi

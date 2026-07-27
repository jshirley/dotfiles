#!/usr/bin/env bash

# Go defaults GOPATH to ~/go; just make sure it exists.
GOPATH="${HOME}/go"

if ! [ -d "$GOPATH" ]; then
  mkdir -p "$GOPATH"
fi

#!/usr/bin/env bash

if [ "$#" -ne 1 ]; then
  echo "Usage: $0 VERSION"
  echo ""
  echo "Copies the last lines from the dune package to its siblings."
  exit 1
fi

source="packages/dune/dune.$1/opam"

for p in $(ls packages); do
  target="packages/$p/$p.$1/opam"
  { head -n -9 "$target"; tail -n 9 "$source"; } | sponge "$target"
done

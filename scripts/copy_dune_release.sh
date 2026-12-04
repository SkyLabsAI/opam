#!/usr/bin/env bash

if [ "$#" -ne 2 ]; then
  echo "Usage: $0 SOURCE_VERSION TARGET_VERSION"
  echo ""
  echo "Copies all packages with the source version to packages with"
  echo "the target version."
  exit 1
fi

for p in $(ls packages); do
  cp -r "packages/$p/$p.$1" "packages/$p/$p.$2"
done

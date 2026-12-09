#!/usr/bin/env bash
set -euo pipefail

rm -rf ./dist ./package-lock.json

for dir in templates examples; do
  [ -d "$dir" ] || continue
  find "$dir" -name ".env" -type f -prune -exec rm -rf '{}' +
  find "$dir" -name "config.yaml" -type f -prune -exec rm -rf '{}' +
  find "$dir" -name "package-lock.json" -type f -prune -exec rm -rf '{}' +
  find "$dir" -name ".idea" -type d -prune -exec rm -rf '{}' +
  find "$dir" -name ".next" -type d -prune -exec rm -rf '{}' +
  find "$dir" -name "dist" -type d -prune -exec rm -rf '{}' +
  find "$dir" -name "node_modules" -type d -prune -exec rm -rf '{}' +
  find "$dir" -name "target" -type d -prune -exec rm -rf '{}' +
  find "$dir" -name "build" -type d -prune -exec rm -rf '{}' +
  find "$dir" -name ".aptos" -type d -prune -exec rm -rf '{}' +
done

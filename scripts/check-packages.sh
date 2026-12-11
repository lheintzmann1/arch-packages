#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
packages_dir="$repo_root/packages"

if [[ ! -d "$packages_dir" ]]; then
  printf 'Packages directory not found: %s\n' "$packages_dir" >&2
  exit 1
fi

shopt -s nullglob
pkgbuilds=("$packages_dir"/*/PKGBUILD)
if (( ${#pkgbuilds[@]} == 0 )); then
  printf 'No PKGBUILD files found under %s\n' "$packages_dir"
  exit 0
fi

failed=0
for pkgbuild in "${pkgbuilds[@]}"; do
  package_dir="$(dirname -- "$pkgbuild")"
  package_name="$(basename -- "$package_dir")"
  printf 'Checking %s ... ' "$package_name"

  if ! bash -n "$pkgbuild"; then
    printf 'FAILED (shell syntax)\n'
    failed=1
    continue
  fi

  if command -v makepkg >/dev/null 2>&1; then
    if ! (cd "$package_dir" && makepkg --printsrcinfo >/dev/null); then
      printf 'FAILED (makepkg parser)\n'
      failed=1
      continue
    fi
  fi

  printf 'OK\n'
done

if (( failed != 0 )); then
  exit 1
fi

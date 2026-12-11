#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"

usage() {
  printf 'Usage: %s <package-directory-name> [makepkg-options...]\n' "$0" >&2
  printf 'Example: %s degenview-git --cleanbuild\n' "$0" >&2
}

if [[ $# -lt 1 ]]; then
  usage
  exit 2
fi

package_name=$1
shift
package_dir="$repo_root/packages/$package_name"

if [[ ! "$package_name" =~ ^[a-zA-Z0-9@._+-]+$ ]]; then
  printf 'Invalid package directory name: %s\n' "$package_name" >&2
  exit 2
fi

if [[ ! -f "$package_dir/PKGBUILD" ]]; then
  printf 'No PKGBUILD found at: %s\n' "$package_dir/PKGBUILD" >&2
  usage
  exit 1
fi

if ! command -v makepkg >/dev/null 2>&1; then
  printf 'makepkg was not found. Install base-devel first.\n' >&2
  exit 127
fi

cd "$package_dir"
exec makepkg -si "$@"

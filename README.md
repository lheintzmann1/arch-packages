# Arch Packages

Personal collection of Arch Linux `PKGBUILD` recipes maintained by [@lheintzmann1](https://github.com/lheintzmann1).

The repository is intentionally independent from the AUR. It can hold packages that are not in the AUR, personal variants, and packaging experiments.

## Repository layout

```text
arch-packages/
├── packages/
│   └── degenview-git/
│       └── PKGBUILD
├── scripts/
│   ├── build-package.sh
│   └── check-packages.sh
├── .github/workflows/
│   └── validate.yml
├── .gitignore
├── CONTRIBUTING.md
├── LICENSE
└── README.md
```

Each directory under `packages/` is a standalone makepkg build directory. Keep package-specific patches and auxiliary files in that package's directory, and reference them from its `PKGBUILD` using relative paths.

## Requirements

Install the Arch build tools:

```bash
sudo pacman -S --needed base-devel git
```

A package's `PKGBUILD` may list additional build or runtime dependencies. The `build-package.sh` helper uses `makepkg -si`, which asks pacman to install missing build dependencies and installs the resulting package. DegenView's upstream build guide currently requires Rust and Cargo 1.95 or newer.

## Build and install a package

From the repository root:

```bash
./scripts/build-package.sh degenview-git
```

Or use makepkg directly:

```bash
cd packages/degenview-git
makepkg -si
```

To force a clean rebuild:

```bash
./scripts/build-package.sh degenview-git --cleanbuild
```

Run the repository checks with:

```bash
./scripts/check-packages.sh
```

The check script validates shell syntax and, when `makepkg` is available, asks makepkg to parse each recipe and generate its `.SRCINFO` output without downloading or building sources.

## Updating Git-based packages

For a `-git` package, update it by rebuilding it from its package directory:

```bash
./scripts/build-package.sh degenview-git
```

`makepkg` fetches the latest commit from the upstream Git repository and rebuilds the package. The package's `pkgver()` function derives the package version from upstream Git tags and commits.

**Important:** this repository is a Git collection of PKGBUILDs, not a configured pacman repository or an AUR repository. Merely cloning it does not make `yay -Syu` discover its packages or rebuild them automatically. To get automatic system-wide upgrades through pacman/yay, a local binary repository (with a generated package database and a matching `[repository]` entry in `pacman.conf`) would need to be configured separately.

## Adding another package

1. Create a directory under `packages/`, using the package name as the directory name.
2. Add a `PKGBUILD` and any package-specific auxiliary files.
3. Run `./scripts/check-packages.sh`.
4. Build and test the package with `./scripts/build-package.sh <package-name>`.
5. Commit the recipe and supporting files, not makepkg's generated `src/`, `pkg/`, package archives, or build logs.

## Scope and upstream licenses

This repository contains packaging recipes and helper scripts. Each packaged project's source code, assets, and license remain governed by that project's own upstream license.

# Contributing

These recipes are intended for Arch Linux and compatible distributions.

- Keep each package self-contained under `packages/<pkgname>/`.
- Follow the Arch Linux packaging standards and use `makepkg` rather than invoking `pacman` from a `PKGBUILD`.
- Prefer pinned release sources for stable packages. Use a `-git` package name when tracking an upstream Git branch.
- Declare runtime dependencies in `depends`, build-only dependencies in `makedepends`, and genuinely optional integrations in `optdepends`.
- Do not commit generated `src/` or `pkg/` directories, package archives, build logs, credentials, or personal configuration.
- Test changes with `./scripts/check-packages.sh` and build the affected package with `./scripts/build-package.sh <pkgname>`.
- Preserve upstream license and attribution requirements for all bundled or installed files.

# Add dependency lockfile

## Objective

Address the repository scanner warning requesting a lockfile.

## Initial state

The repository is a Chocolatey package with a `.nuspec` dependency section that is empty. The installer downloads the Duo Authentication Proxy directly and pins its version and SHA-256 checksum in `tools/chocolateyinstall.ps1`. There is no NuGet project or other package-manager manifest.

## Actions

Added `packages.lock.json` in NuGet lock-file format with version 1 and an empty dependency map, matching the package's declared dependency set. No runtime or build dependencies were introduced.

## Verification

Validated that the lockfile is well-formed JSON and its dependency map is empty, consistent with the nuspec.

## Final state

The repository contains a lockfile documenting that it has no NuGet dependencies. The package's installer version and checksum remain pinned in the install script.

## Remaining work

Rescan the repository in the security tool to confirm it recognizes `packages.lock.json` for this repository type.

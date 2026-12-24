# Brencon Clipsy

Homebrew tap for [clipsy](https://github.com/brencon/clipsy), a lightweight clipboard history manager for macOS.

## Install

```bash
brew install brencon/clipsy/clipsy
clipsy
```

`clipsy` installs a login item and starts the menu bar app. See the [clipsy README](https://github.com/brencon/clipsy#readme) for usage and configuration.

## Upgrade

```bash
brew update && brew upgrade clipsy
```

The upgrade does not stop the copy that is already running. Choose **Quit** from the clipsy menu afterwards, and the login item starts the new version. If `brew upgrade` also updated Homebrew's Python, re-grant Accessibility permission for auto-paste; see [Upgrading](https://github.com/brencon/clipsy#upgrading) in the clipsy README.

## How this tap is maintained

The formula is regenerated automatically by clipsy's release workflow on every release (download URL, checksum, Python version and every Python dependency) and pushed to `main`. Each push that changes the formula runs the install check (`install.yml`): it builds clipsy from source, runs `brew test`, imports its macOS frameworks and checks the version. Pull requests are checked by `brew test-bot`, which also installs and tests any formula they change.

## Documentation

`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).

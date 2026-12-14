# homebrew-noscribe

A [Homebrew](https://brew.sh) tap with a cask for
[noScribe](https://github.com/kaixxx/noScribe), the AI-based audio
transcription tool for qualitative research (built on Whisper and pyannote),
together with its transcript editor **noScribeEdit**.

## Requirements

- Apple Silicon Mac (arm64)
- macOS 14 Sonoma or later
- About 2.4 GB for the download (the models are bundled)

## Install

```sh
brew tap mknudsen/noscribe
brew install --cask noscribe
```

Or in one step: `brew install --cask mknudsen/noscribe/noscribe`.

This installs both `noScribe.app` and `noScribeEdit.app` into `/Applications`.
noScribe expects the editor at `/Applications/noScribeEdit.app`, so don't move
it elsewhere (no `--appdir`).

Both apps are signed and notarized by the developer, so Gatekeeper opens them
without any workaround.

## Upgrade / uninstall

```sh
brew upgrade --cask noscribe
brew uninstall --cask noscribe
brew uninstall --cask --zap noscribe   # also removes settings in ~/Library
```

## Updating the cask (maintainers)

The DMG is served from an unversioned SWITCHdrive share
(<https://drive.switch.ch/index.php/s/otF4MedAW6ymY4R>), so
`livecheck` follows the upstream GitHub releases instead:

```sh
brew livecheck --cask Casks/noscribe.rb
```

When a new version appears:

1. Check the file name in the share. The cask URL assumes
   `noScribe_<version>_macOS_arm64.dmg`. You can list the share with:
   ```sh
   curl -s -u "otF4MedAW6ymY4R:" -X PROPFIND -H "Depth: 1" \
     https://drive.switch.ch/public.php/webdav/ | grep -o '<d:href>[^<]*'
   ```
2. Bump `version` and `sha256` in `Casks/noscribe.rb`:
   ```sh
   brew bump-cask-pr --version <new-version> --write-only Casks/noscribe.rb
   # or download the DMG yourself and run: shasum -a 256 <file>.dmg
   ```
3. Check it:
   ```sh
   brew style --fix Casks/noscribe.rb
   brew audit --cask --strict noscribe
   brew install --cask noscribe
   ```

Upstream replaces the file in the share when it releases a new version, so the
old URL stops working. If installs fail with a 404, the cask needs a bump.

## License

noScribe is licensed under GPL-3.0 by Kai Dröge. This tap only holds
packaging metadata.

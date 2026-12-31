# Monil's Homebrew tap

## Perch

Your coding agents, from the Mac menu bar: what's left of your limits, what it cost, what's running and who needs you. Perch needs macOS 26 or later.

```bash
brew install --cask monilmehta/tap/perch
```

If Perch is already in Applications, quit it and move it to the Trash first. Your settings stay.

Perch is signed ad hoc and isn't notarized by Apple, so macOS can't check it for malware and blocks it the first time. If you trust it:

1. Open Perch from Applications and click **Done** on the warning.
2. Open **System Settings > Privacy & Security**, scroll down to **Security** and click **Open Anyway**.
3. Confirm when the warning comes back. [Apple's instructions](https://support.apple.com/en-us/102445)

To update:

```bash
brew upgrade --cask monilmehta/tap/perch
```

macOS may ask you to allow the new version again.

Before you uninstall, turn off any hooks you enabled in Perch's Settings. Then:

```bash
brew uninstall --cask monilmehta/tap/perch
```

You can also download the DMG from [Releases](https://github.com/MonilMehta/homebrew-tap/releases).

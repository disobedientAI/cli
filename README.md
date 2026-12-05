# disobedient

[opencode](https://github.com/anomalyco/opencode) with every model request going through [disobedient.ai](https://disobedient.ai). This repo hosts the release binaries.

Linux and macOS:

```sh
curl -fsSL https://raw.githubusercontent.com/disobedientAI/cli/master/install.sh | sh && disobedient login
```

Windows: download the zip for your CPU from [Releases](https://github.com/disobedientAI/cli/releases).

Update with `disobedient upgrade`.

Uninstall with `disobedient uninstall`. It revokes the saved API key, then deletes disobedient's config, data and cache folders, the binary and any `disobedient` link on your PATH. It lists everything first and asks before deleting. In a script, use `disobedient uninstall --yes`.

disobedient runs unmodified opencode releases. The licenses of opencode and the Go code in disobedient's binaries are in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

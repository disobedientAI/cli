# disobedient

`disobedient` runs a coding agent in your terminal on [disobedient.ai](https://disobedient.ai)'s model. You pick the agent:

- **opencode** ([opencode](https://github.com/anomalyco/opencode), open source), with disobedient's look
- **Codex** ([OpenAI's Codex](https://github.com/openai/codex), open source)
- **Claude Code** (Anthropic's [Claude Code](https://code.claude.com))

You need a disobedient.ai account. You don't need an OpenAI or Anthropic account: every request goes to disobedient.ai.

## Install

**Linux and macOS:**

```sh
curl -fsSL https://raw.githubusercontent.com/disobedientAI/cli/master/install.sh | sh
```

The script puts `disobedient` in `~/.local/bin` and tells you if that folder isn't on your PATH yet.

**Windows:** download the zip for your CPU from [Releases](https://github.com/disobedientAI/cli/releases) (`windows_amd64` for most PCs, `windows_arm64` for ARM laptops), unzip it, and put `disobedient.exe` in a folder on your PATH.

## Get started

1. Sign in:

   ```sh
   disobedient login
   ```

   Your browser opens disobedient.ai. Click **Connect** and you're done. On a machine without a browser (over SSH, for example) it prints a link to open on any other device.

2. Start it in your project folder:

   ```sh
   cd my-project
   disobedient
   ```

   The first time, it asks which agent you want and remembers your answer. It then downloads that agent once (130 to 300 MB).

## Switch agents

| To | Run |
| --- | --- |
| Pick again | `disobedient --choose-agent` |
| Switch straight to one | `disobedient --choose-agent=codex` (or `opencode`, `claude`) |
| Try one without switching | `disobedient --codex` (or `--opencode`, `--claude`) |

Anything else you type goes to the agent, so its own options work as usual:

```sh
disobedient run "fix the failing tests"            # opencode
disobedient --codex exec "fix the failing tests"   # Codex
disobedient --claude -p "fix the failing tests"    # Claude Code
```

## Other commands

| Command | What it does |
| --- | --- |
| `disobedient doctor` | Checks your sign-in, the connection, and which agents are installed |
| `disobedient models` | Lists the models you can use |
| `disobedient update` | Installs the latest version of disobedient |
| `disobedient logout` | Signs this machine out |
| `disobedient uninstall` | Removes disobedient, see below |
| `disobedient --help` | Shows every command and option |

## Updates

When a new version is out, disobedient asks whether to install it as it starts. Press Enter to update. You can also run `disobedient update` at any time. Each version comes with tested versions of the agents, so they update along with it.

## Your existing setup stays as it is

disobedient keeps its own copy of each agent, with its own settings and history. It doesn't touch an opencode, Codex or Claude Code you already use, and it never passes your own OpenAI or Anthropic keys to disobedient.ai.

## Uninstall

```sh
disobedient uninstall
```

It lists what it will remove and asks before deleting anything: your saved sign-in (revoked on disobedient.ai too), disobedient's folders with the agents and their history, and the `disobedient` program. In a script, use `disobedient uninstall --yes`.

## Licenses

disobedient downloads each agent from its publisher and runs it unmodified. opencode (MIT) and Codex (Apache-2.0) are open source. Claude Code is Anthropic's software, not included in disobedient's downloads, and Anthropic's [terms](https://code.claude.com/docs/en/legal-and-compliance) apply when you use it. Licenses and details are in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

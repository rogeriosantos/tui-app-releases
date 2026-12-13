# TUI App

A terminal coding assistant for OpenAI-compatible models. Work in a project directory, track progress, verify changes and resume saved tasks. Each download is a single executable with its own runtime. The application source is private. Installers, documentation and binaries are available without signing in.

[User guide](GUIDE.md) · [Release history](CHANGELOG.md) · [Download files](https://github.com/rogeriosantos/tui-app-releases/releases/latest) · [Third-party notices](THIRD_PARTY_NOTICES.md)

## macOS and Linux

```sh
curl -fsSL https://github.com/rogeriosantos/tui-app-releases/releases/latest/download/install.sh | sh
```

The installer selects your CPU and places the executable in `~/.local/bin/tui-app`. If your shell cannot find it, add the following line to your shell profile and open a new terminal.

```sh
export PATH="$HOME/.local/bin:$PATH"
```

## Windows x64

Run this in PowerShell.

```powershell
irm https://github.com/rogeriosantos/tui-app-releases/releases/latest/download/install.ps1 | iex
```

The installer adds `%LOCALAPPDATA%\Programs\tui-app\bin` to your user PATH. Open a new PowerShell window if your current terminal has an older PATH. No administrator account is required.

## First run

```text
tui-app --version
tui-app --self-test
cd path/to/your/project
tui-app
```

Type `/config` to add an OpenAI-compatible base URL, API key and model. Select a model that supports function calls for coding tasks. Without a key you can try the interface in offline demo mode. Type `/` to see commands. Try `/run Add a regression test for the failing case and run it` on a test project. Use `/exit` or `/quit` to close the app.

Node.js, Bun, npm and the development checkout are unnecessary to launch the downloaded app. Your project's own tools, dependencies and model provider are separate. Automatic shell execution and registered command checks require Linux with Bubblewrap, user namespaces and temporary overlay support. macOS and Windows support chat, file tools and session management. Shell tools need a compatible POSIX shell such as Git Bash on Windows. The app does not silently run isolated commands on the host if isolation is unavailable.

## Portable downloads

Choose one file from the [latest release](https://github.com/rogeriosantos/tui-app-releases/releases/latest).

| Platform | Executable |
| --- | --- |
| Linux x86-64, glibc | [tui-app-linux-x64](https://github.com/rogeriosantos/tui-app-releases/releases/latest/download/tui-app-linux-x64) |
| Linux ARM64, glibc | [tui-app-linux-arm64](https://github.com/rogeriosantos/tui-app-releases/releases/latest/download/tui-app-linux-arm64) |
| macOS Intel | [tui-app-macos-x64](https://github.com/rogeriosantos/tui-app-releases/releases/latest/download/tui-app-macos-x64) |
| macOS Apple Silicon | [tui-app-macos-arm64](https://github.com/rogeriosantos/tui-app-releases/releases/latest/download/tui-app-macos-arm64) |
| Windows x64 | [tui-app-windows-x64.exe](https://github.com/rogeriosantos/tui-app-releases/releases/latest/download/tui-app-windows-x64.exe) |

On macOS or Linux, give the file executable permission with `chmod +x FILE`. Rename it to `tui-app` or `tui-app.exe` for convenience. You can run it from any project by using its full path.

## Integrity and privacy

Piping a script to a shell runs it immediately. To inspect the installers first, open [install.sh](https://github.com/rogeriosantos/tui-app-releases/blob/main/install.sh) or [install.ps1](https://github.com/rogeriosantos/tui-app-releases/blob/main/install.ps1). Both download the binary and the checksum list from the same versioned release, compare SHA-256, then run a local self-test before replacing the old version. For manual downloads compare the result of `sha256sum FILE` on Linux, `shasum -a 256 FILE` on macOS, or `Get-FileHash FILE -Algorithm SHA256` in PowerShell with [SHA256SUMS](https://github.com/rogeriosantos/tui-app-releases/releases/latest/download/SHA256SUMS).

These checks detect download corruption. The binaries are not signed with a commercial Windows certificate or notarized by Apple. Follow your operating system's trust policy. Configuration, prompts, tool receipts and session data may contain sensitive information. Keep these files private and choose a trusted model provider. Model requests can include project excerpts. See the [guide](GUIDE.md) before enabling automatic approvals.

## Updates, rollback and removal

- On Linux and macOS, if the running app is v0.2.2 or newer, repeat the install command in a second terminal using the same install directory. Then type `/reload` in the open session. Check the version in the reload notice.
- On Windows or when upgrading from v0.2.1 or earlier, save the session ID, use `/exit`, run the installer, then use `tui-app --resume <id>`.
- The installer keeps the previous binary alongside the executable with a `.previous` suffix. To use a custom folder set `TUI_APP_BIN_DIR` before installation.
- To roll back, close the app and rename the previous binary to its original name. Alternatively, download an older release and run that version's installer. A versioned installer always fetches its own release.
- `/reload` restarts the installed code and reopens the current chat. It does not download new versions. `tui-app --resume` reopens your latest saved chat after a new launch.
- To uninstall, delete the installed binary and its optional backup. On Windows also remove its directory from your user PATH. Configuration and conversations are retained under `~/.config/tui-app` by default, including on Windows under the user profile. Back them up before deleting them. `XDG_CONFIG_HOME` and `TUI_APP_CONFIG` can change this location.

# Release history

## v0.2.2

Use `/reload` to pick up a replacement at the original executable path and see the loaded version. A missing or invalid installation leaves the chat open for retry. The command keeps the current session, model, permissions and auto-continue limit and resumes eligible tasks.

For this first upgrade from v0.2.1 or earlier, use `/exit` and reopen with `tui-app --resume <id>`. Starting with v0.2.2 on Linux and macOS, install future updates in another terminal, then use `/reload`. Close the app before replacing the Windows executable.

## v0.2.1

Keep the right edge of chat, prompts, shortcut hints and settings visible when an SSH scrollbar covers the last column. The layout reserves one column on startup and after resizing. For wider scrollbars, run `TUI_APP_RIGHT_MARGIN=2 tui-app`.

## v0.2.0

First portable release for Linux, macOS and Windows.

- Distribute one executable per platform with the JavaScript runtime and terminal libraries embedded. Remove the dependency on a sibling source checkout.
- Install or update without an account. Check SHA-256 and run an offline self-test before replacing the executable.
- Keep prompt history, keyboard shortcuts, conversation scrolling, slash completion and session recovery in the terminal.
- Reload the current application and resume eligible work with `/reload`. Keep the model, permission mode and automatic continuation limit during the reload.
- Record evidence for each check and review open tasks individually when the worker forgets checklist updates.
- Show task timings, AI and computer activity, progress details and the reason for a stop. Enable up to 100 progress-gated budget renewals with `/auto-continue 100`.

Command isolation requires Linux and compatible Bubblewrap. Windows x64 is the supported Windows build. The self-test checks offline rendering, input parsing, file search and session storage. It does not contact a model or test a project's toolchain.

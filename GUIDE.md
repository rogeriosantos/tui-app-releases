# TUI App user guide

[Install and update](https://github.com/rogeriosantos/tui-app-releases#readme)

## Command reference

| Command | Use |
| --- | --- |
| `/config` | Edit connections, general settings, shortcuts and themes |
| `/models` | List models for the current connection |
| `/run <goal>` | Start a task and require evidence before success |
| `/continue [details]` | Resume unfinished work or add missing information |
| `/auto-continue [on/off/status/1–100]` | Control progress-based budget renewals |
| `/reload` | Reopen this session with updated local code |
| `/resume [id]` | Browse saved chats or open a session by ID |
| `/new` | Start an empty chat in this project |
| `/undo-run` | Review a rollback of eligible direct edits |
| `/yolo` | Enable tool permission bypass. Use Shift+Tab to change modes |
| `/exit`, `/quit` | Save and leave the app |

Use `tui-app --help` for launch flags. From a project folder, try an ordinary question first, then an explicit task such as `/run Add a usage example to README.md and verify the example is present`. Review the proposed changes and evidence in the task report. Use `/continue` for unfinished work after resolving a blocker.

## Platform requirements

The downloaded app includes its JavaScript runtime. Your repository still needs its own build and test dependencies. Automatic shell execution and executable verification checks require a supported Linux environment with Bubblewrap. On macOS and Windows, chat, file operations and session management work without Bubblewrap. Use a POSIX shell on PATH for manually approved shell tools. For end-to-end isolated verification on Windows, run the Linux build inside a Linux environment that supports user namespaces and Bubblewrap.


## Connect an LLM (OpenAI-compatible)
The app talks to any OpenAI-format endpoint (OpenAI, Ollama `/v1`, LM Studio, vLLM,
OpenRouter, …) with an **API key** + **base URL** + **model**.

### In the TUI
- **`/config`** opens a full settings page. Use `↑/↓` in the sidebar to preview a section,
  then `Enter` or `→` to open it. `Tab` switches focus between sections and settings.
  You can also click a section, scroll with the wheel, and click a selected row to edit.
  `Esc` steps back from editing to the list, then to sections, then to chat.
  Below 76 columns, sections appear above the settings and collapse while editing.
  - **Connections** — `n` adds a connection, `Enter` edits, `D` sets the default,
    `m` changes the model and `d` followed by `y` deletes. In a form, use `Tab` or
    `Shift+Tab` to move between fields and `Enter` to save.
  - **Theme** — move through presets to preview them. `Enter` applies a preset and
    clears custom colours. On a colour row, `Enter` edits the hex value and `x` resets it.
  - **General** — choose **Full** (default) for all stored tool arguments and results,
    or **Compact** for a one-line preview per call and result. Press `Enter` to apply
    a level or turn message timestamps on or off. Prompts, answers, and task reports
    stay visible in both modes. **Show task progress** controls the timeline
    independently of tool detail. These preferences affect display only.
  - **Shortcuts** — select one of 13 chat and prompt actions, press `Enter`, then
    press the new key. Use a free Ctrl+letter combination, Shift+Tab, PageUp,
    PageDown, Home or End. Conflicts stay in the editor. `Esc` cancels capture
    and `r` restores the selected action's default. Settings save across restarts.
    Prompt arrows, Enter, Esc and Ctrl+C stay fixed. A terminal or tmux may
    intercept some key combinations before they reach the app.
- **`/models`** — reads the **active provider's models** from `<baseUrl>/models` and
  shows each model's **context size** (when reported by the provider).
  `Enter` makes the selected model the connection's default. Without a saved connection the selection applies only to this run. `r` refreshes.

### On the command line
```sh
tui-app --save --save-only --connection openai \
  --apiKey sk-… --baseUrl https://api.openai.com/v1 --model gpt-4o-mini
```

### Config file
`~/.config/tui-app/config.json` (override with `TUI_APP_CONFIG`; legacy single-connection
files are migrated automatically):
```json
{ "default": "openai",
  "connections": { "openai": { "apiKey": "sk-…", "baseUrl": "https://api.openai.com/v1", "model": "gpt-4o-mini" } } }
```
To specify a known window in tokens, add a model map such as
`"contextWindows": { "my-model": 200000 }` to its connection. The model
ID must match exactly. Changing providers keeps their settings separate.
Session overlays: `OPENAI_API_KEY`, `OPENAI_BASE_URL`, `TUI_APP_MODEL` (and `--apiKey`
`--baseUrl` `--model` flags) override the default connection for that run only.
Without a key the app runs in demo mode (canned replies); failed calls render as a red
`✗ error` line (e.g. `LLM HTTP 401: Incorrect API key provided`).


## Keyboard
- Type **/** at the start of the prompt to list all commands. Keep typing to
  filter by name. **↑/↓** select, **Tab** fills in the command, and **Enter**
  uses it. Selecting **/run** leaves room to describe the task. While idle,
  **Esc** dismisses suggestions and keeps the draft. A space ends filtering
  so you can type arguments. **Shift+Tab** still changes permission mode.
- type + **Enter** submit · **Backspace** delete · **Esc** clears the draft
- replies **stream** in as the model writes them; **Esc** while one is being written stops
  it (the text so far is kept, marked "stopped") · ordinary prompts wait until the reply ends. You can use /reload, /auto-continue, /exit or /quit during a run
- **←/→** move the cursor, **Ctrl+A/E** jump to the beginning/end, **Ctrl+U** clears
  the draft, and **Ctrl+K** deletes from the cursor to the end
- **↑/↓** or **Ctrl+P / Ctrl+N** browse submitted prompts from all saved sessions.
  Press ↓ past the newest prompt to restore your unsent draft and cursor.
- **Mouse wheel** scrolls the conversation while keeping the draft intact.
  **PgUp/PgDn** move by a page. **Home** jumps to the first message and **End**
  follows the newest reply. Hold **Shift** while dragging to select text in most terminals.
- **Ctrl+T** shows or hides task progress at any time in chat, even during a run.
  This updates the saved General setting. Change the key in Shortcuts.
- **Ctrl+O** expands or folds all tool details for this chat view. Click the
  header of a single tool call or result to toggle that entry. Opening another
  session restores the saved level. The shortcuts listed here are defaults.
- `/config` (connections, theme, general settings and shortcuts) · `/models` (pick the connection's default model)
- **Shift+Tab** cycles permission mode (default → accept-edits → plan → auto → YOLO)
- **↑/↓ + Enter** choose a permission response. **Deny** is selected initially.
  **Esc** denies and **PgUp/PgDn** page through long arguments.
- **/exit** or **/quit** closes the app. An active reply or task stops first and the
  session is saved. **Ctrl+C** leaves the app, draft and running task untouched.
- **/new** starts a fresh session. **/resume** opens the picker. Use `/resume <id>`
  or `tui-app --resume [id]` to restore messages and tasks.
- **/reload** loads the latest local TUI code in the same terminal. It saves
  the current chat, keeps the project, model, permission mode and auto-continue
  limit, and reopens that exact session. A running task pauses first. Interrupted
  and budget-exhausted tasks resume through `/continue` when the connection
  is available and no host operation needs reconciliation. Verified, blocked
  and manually cancelled tasks stay idle. An ordinary chat reply stops without
  resending your prompt. A save conflict leaves the current app open.

### Picking up an installed update

On Linux and macOS, starting with a running copy of v0.2.2, run the installer
in a second terminal and then type `/reload` in the original chat. The app
checks the executable at its original location, reopens the conversation and
shows the version it loaded. If that check fails, the chat stays open. Finish
the installation at the same path and retry `/reload`. The command does not
download updates or search for a different copy on your PATH.

On Windows or when the running copy is v0.2.1 or older, note the session ID,
use `/exit`, update, then run `tui-app --resume <id>`. A fresh launch uses
the default permission mode and automatic continuation settings.

Prompt history is built from all saved conversations in the active config directory
at startup. It keeps repeated prompts in submission order, including prompts from
resumed sessions. Switching conversations leaves history intact. Only the current
conversation goes to the model unless you submit a recalled prompt. Slash commands
and unsent drafts are excluded.

## Reading comparisons

Markdown tables in replies wrap each column independently. Single-line column
headings stay visible while scrolling through long tables. When the columns no
longer fit, each record becomes a list of labeled values. The display keeps
✅, ❌ and ⚠️ intact and reserves two terminal cells for each.

TUI App leaves the rightmost column empty for SSH clients that draw a scrollbar
over the terminal. If your client covers a wider strip, start the app with
`TUI_APP_RIGHT_MARGIN=2 tui-app` to leave two columns empty.

Over SSH or in tmux, chat and prompts use your terminal's own background.
This avoids painting over the second cell of an emoji on some clients.
The cursor underlines wide characters. A dark terminal background works
best with the built-in themes. To force this behavior on any terminal,
run `TUI_APP_BACKGROUND=terminal npm start`. To restore the tinted background,
use `TUI_APP_BACKGROUND=theme npm start`.

## Autonomous coding tasks

Use a model that supports OpenAI-style tool calls. Common action requests such
as "Fix the calculation in answer.js", "Do a complete review of the web app"
and "Good, start the implementation"
enter the task loop automatically. Use
`/run <goal>` to explicitly start a task when the wording is ambiguous. Ordinary
questions can still finish with a single response. Asking how `/run` works
allows read-only inspection and a direct answer without a verification plan.

```text
/run Fix the failing calculation and add a regression test
/continue The fixture is in examples/input.json
/undo-run
```

### Automatic continuation

Use `/auto-continue` to toggle automatic resumes for this TUI process. It
starts off. You can change it while a task is running. The status bar shows
the number used and the limit, for example **Auto-continue 1/3**.

| Command | Effect |
| --- | --- |
| `/auto-continue on` | Enable up to three resumes per request, or keep the current limit if already on |
| `/auto-continue 100` | Set a limit from 1 to 100 and enable it |
| `/auto-continue status` | Show the current setting |
| `/auto-continue off` | Prevent further automatic resumes and let the current allowance finish |

After a model, tool or time limit, the controller can renew the allowance for
the same task if it made fresh progress. A first plan, five distinct inspections,
completed checklist items, new edits or newly passing checks qualify. Each
milestone counts once per request. Repeating a passing check after unrelated
workspace changes does not earn another renewal. The limit counts additional
allowances, so 100 can incur substantial model usage.
The task report totals all allowances, and the original permission mode still
applies. Esc cancels the entire request.

A blocker, denial, unresolved operation, repeated failure or missing input
requires attention. Automatic continuation never starts a saved chat by itself.
For an already stopped run, enable the option and use `/continue` once.
A fresh launch switches automatic continuation off. `/reload` keeps the live setting.

### Following a task in chat

The live line above the checklist shows **🤖 AI** during a model request and
**💻 Computer** while a tool runs, including searches, builds and tests. The
emoji blinks about once a second. The label stays visible as you scroll back
through chat. The line disappears during questions and permission prompts,
and clears when work ends.

Task progress is on by default. Hiding it keeps the live indicator. Each
completed stage gets a ✅, a failed action or check gets a ❌, and a ⚠️ or 🔄
marks a problem or continued work. The timeline follows actual execution order.
Repository indexing can finish before the model supplies its plan.

The model provides a short objective, success criteria and ordered steps in
PlanWork. If the objective is missing, **Requested objective** shows your
original request. Tool cards show actions and results. Verification includes
the command or file and can show the exit code and an assertion mismatch.
Only a successful completion gate can produce **Report success**.

When a checklist is present, **Tasks 2/7 · Total 00:01:30** shows the completed
count and the sum of the row timers. Each timer runs while its task is in
progress, freezes on completion and pauses between runs. `/continue` restarts
paused work. The total counts simultaneous tasks separately and excludes time
spent outside the checklist, so it can differ from the run duration. Older
sessions use recorded checklist timestamps where available.

Progress is saved as display metadata alongside the original messages. Hiding
it also hides earlier steps, while tool cards and the final task report stay
available. Showing it again restores recorded steps. Older conversations
without this metadata keep their original layout.

### Step journals and restarts

After restarting the TUI in the same project, type `/continue` in an empty
chat to resume its latest task if unfinished. To pick an earlier task, use
`/resume <id>` followed by `/continue`. Submitting the original request again
starts a new run.

Each planned run has an index and numbered Markdown files under
`~/.config/tui-app/sessions/<session-id>/run-<starting-message>/` by default.
They follow the session directory if you override the config path.
Each step lists its instruction, original request, checklist status, recorded
notes, verification checks and references to tool results. The saved JSON
transcript retains the original results. The TUI rebuilds these private
Markdown files from the checkpoint, so manual edits can be replaced. Use
`/continue <details>` for instructions that should guide the model.

### How verification works

- **Planning.** The model sees project context, including a bounded excerpt from
  a root AGENTS.md if present. It can search and read files. PlanWork records
  ordered steps and a check for each outcome. The current plan and checklist
  stay visible to the model after compaction. Reworded checks for the same
  literal in the same file share one assertion. New checks can be added during
  a correction or when the user updates the request. Before a plan is accepted,
  the model can inspect files. A rejected edit, shell request or plan, or four
  calls without a plan, focuses the next request on registering checks.
  For implementation follow-ups, the controller includes a bounded copy of
  the previous verified plan when it can identify the file in the project.
- **Implementation tasks.** A plan with executable checks keeps its accepted
  checklist across steps. The model updates items by ID and can append new
  work. Optional `dependsOn` lists contain prerequisite task IDs. A blocked
  item leaves its dependents waiting while independent tasks continue. The
  controller rejects cycles and unknown IDs. Reopening a prerequisite also
  reopens its dependents. The controller advances to a ready item and carries forward
  the plan, notes, recent tool exchanges, changed paths and check results.
  After edits, it runs a project check and relevant file assertions at a
  handoff, after four more model calls or as the allowance runs low. Six
  turns without an edit or a completed item trigger a focused retry. The
  full transcript remains available through `RecallOutput`. Closing the
  list starts verification. Every check must pass for the current workspace
  and a separate read-only review must cover each one.
- **Scope and evidence.** The controller tracks numbered and bulleted requests
  and, for whole-plan starts, the approved plan's Markdown checkboxes and
  subheadings under numbered phases, stages, steps or milestones. Each recorded
  requirement needs a link to a check before approval. The model can use
  `AddChecks` to append evidence or supply `covers` IDs on existing checks.
  A file check such as `{"file":"labels.json","jsonPath":"menu.refresh","outcome":"Refresh label","covers":[2]}`
  verifies a populated scalar. Add `"equals":"Refresh"` to require the
  precise value and type. Booleans and numbers are also supported. A path
  that already had a populated value provides weak evidence for a change.
  A task-specific `ReportBlocker` can defer one item while independent work
  continues. Deferred work stays open until it is addressed.
- **Recovering an old implementation.** On `/continue`, the controller can
  use successful tool receipts to restore a longer checklist that was
  replaced before any item was finished. For an unverified, unsteered
  follow-up with an approved input plan and a second accepted plan, it can
  set aside a later invented assertion on that input or an undeclared
  test runner added alongside an existing project suite. The original
  checks remain required. Recovery records the reasons for final review.
  An incomplete implementation with saved edits and open items runs the
  outstanding checks before the next model call on a bare `/continue`,
  subject to normal permissions. Repeating the same implementation request
  after a stop can recover the verified plan across the failed attempts.
- **Subprojects.** The controller supplies available package script names from
  the root and up to two directory levels below it. A check can specify
  `{"outcome":"Lint passes","directory":"frontend","command":"npm run lint"}`.
  The equivalent `cd frontend && npm run lint` works too. Each check must
  stay inside the project and run a single supported command. Pipes, redirects
  and fallbacks can hide the exit status and are rejected. The command still
  follows the selected permission mode. If work changes a checked subproject's
  `package.json` and it defines an aggregate `test` script, the final checks
  include that suite alongside the focused checks.
- **Reports.** Model-selected names such as `REVIEW.md`, `WEB_APP_REVIEW.md`,
  `WEB_APP_COMPLETE_REVIEW.md` and `PLAN.md` receive a project name, topic words, a UTC timestamp and
  a short unique ID. Each run gets a separate output path. Direct writes, checklist
  entries and checks use the same path across `/continue`. A filename given
  explicitly in the request is preserved. Shell commands are never rewritten.
  After sustained investigation without a draft or checklist progress, a
  report checkpoint asks the model to save supported findings and update the
  checklist. A draft still requires verification and final review.
- **Web reviews.** For a frontend and backend gap review with one automatically
  named Markdown report, the TUI creates a unique folder. Start at
  `overview.md`. It links to `frontend.md`, `backend.md` and `cross-cutting.md`.
  The model submits one draft with three Markdown sections. The TUI saves
  each section through the normal permission and undo flow, then writes the
  overview. Checks validate the links and populated files together. The final
  task report lists absolute paths once and labels checks that never ran as
  unchecked. Request a single file or specify a filename to keep one document.
- **Execution.** The TUI records intent before a direct edit or shell action.
  It keeps before-images of direct text edits and checks the file after each
  edit. Existing files must be read before a full replacement.
- **Verification.** A proposed final answer triggers the registered checks.
  Commands include common test, build and lint runners. Documentation can use
  a file and an expected literal string. A model-inferred report heading
  such as `## Gaps` can also match populated subsections such as
  `### Frontend gaps` and `### Backend gaps`. The report lists the matches.
  Explicit user literals remain exact. Source changes require a command.
  Source changes also require `npm test` if package.json had a test script
  when work started or has one at verification. A removed script fails the check.
  The TUI checks exit status and common zero-test, failure and skip messages.
  Failures go back to the model for diagnosis. A shell inspection that leaves
  the workspace fingerprint unchanged preserves the results. Workspace drift
  invalidates passes. When a registered test reports a missing dotenv file,
  the controller runs the remaining checks and records the missing path.
  It suppresses retries of that suite while the file is absent. If the
  remaining checks pass and work stalls, the report identifies the missing
  prerequisite. Configure the intended test environment and use `/continue`.
- **Environment files.** Tool output and reloaded tool receipts mask common
  secret assignments and dotenv key-value lines. Avoid printing secrets.
  Redaction cannot recognize arbitrary encodings or every output format.
  The controller checks for common environment-copy commands and destructive
  database cleanup added to tests. These checks also apply in YOLO mode.
  Use a disposable target for integration tests that write data.
- **Review.** A separate request to the configured model receives the goal,
  check results, changed paths and excerpts from direct edits. It can read
  files and must return a finding for every check. Rejections send findings
  back for repair. When only the final report-writing step is active and the
  output files have been created, the controller starts verification itself,
  including on `/continue` after a budget stop. The writing step stays open
  until the review approves that deliverable. If all checks pass but the
  worker proposes finishing with open tasks, the controller first asks for
  individual task updates. A repeated finish or a resumed checklist stall
  triggers a read-only review of the open IDs. Each needs its own explanation
  citing a passing check. Missing evidence, a rejected verdict, deferred work
  or changes during review keep the tasks open. Only current passes and an
  approving review produce **Verified**. The report lists checks, changes and usage.
  The other outcomes are **Blocked**, **Budget exhausted** and **Cancelled**.
- **Recovery.** Open a session with `/resume` and type `/continue` to restart
  unfinished work in its original project. Add missing details after the command.
  Opening a session alone never runs tools. Starting another task archives
  the previous checkpoint in its journal directory. Use `/resume <id>@<starting-message>`
  to open the archive as a new session. For example, `/resume 98dc90f0@0`
  recovers a first task starting at message zero if that archive exists.
  The original workspace is shared. Only the transcript and checkpoint fork.
  Competing writers must reopen the latest checkpoint before saving.
  Recovery retains the current permission mode and reruns verification.
- **Uncertain operations.** A cancelled disposable command can run again
  in a clean workspace. An interrupted host command may have changed an
  external system. Check the effect independently. If it completed, use
  `/continue --reconciled <operation-id>`. If another attempt is safe,
  use `/continue --retry <operation-id>`. The report supplies the ID.
  Unresolved operations prevent host execution and verification of the task.
  Resolutions go into the operation history. Normal permissions still apply.
  Replay protection compares normalized commands and recorded file edits.
  A differently written command can still repeat the same external effect.
- **Rollback.** `/undo-run` asks for confirmation before restoring the latest
  run's direct Write and Edit changes. It refuses to overwrite subsequent
  edits. Shell changes and external actions remain in place.

Parent, subagent, checks and review start with a shared allowance of 40 model
calls and 100 tool calls. Near the limit, a changed workspace can earn 20 more
model calls and 40 more tool calls. Five distinct file reads or successful
nonempty shell and search results also qualify for the first extension.
Repeated identical output counts once. Up to three ordinary extensions are
available. After discovery, each ordinary extension needs a new workspace
version with changes. An implementation can earn an additional extension
when more checklist items are complete, distinct direct edits are still on
disk and a command passes with no failures except missing test setup. Missing
setup still prevents final approval. Each milestone can be used once, up to
the larger of the initial checklist and requirement counts, capped at 12.
Each allowance is bounded at 340 model calls, 700 tool calls and 20
minutes, including time waiting for approvals. When the checklist is finished
and work is ready, the controller can start verification automatically to
reserve the last model call for review. Each model
call has a two-minute timeout. Esc cancels an active run outside a dialog.
Repeated identical results prompt a different strategy. Reaching the retry,
review, time, tool or model limit reports **Budget exhausted**. External
dependencies, provider errors or missing decisions can leave a run **Blocked**.
Identical questions with the same options reuse the answer within one run.
Tool permissions still use the selected permission mode.
A deliberate `/continue` renews an exhausted budget. The model's token window
and the controller's call allowance are independent. Configured models target
75% of their window for input, including allowances for tool schemas and
message framing. Without a local tokenizer, the controller starts at one
UTF-8 byte per token and adjusts conservatively within the run when the
provider returns prompt usage. This is an estimate. Other models retain
the 48,000-byte message budget. A size rejection can trigger two smaller
attempts. Final review never silently compacts evidence to fit.

Recent reads and tool calls stay intact when space permits. Earlier identical
reads can refer to the full result kept later in the same request. The saved
run records the last request size, compaction, and any reported prompt token
count in `lastContext`. Glob returns
up to 500 matches or about 16 KB per page and supplies the next offset.
RecallOutput can page through older tool results or current verification logs.

### Permissions and storage

**Shift+Tab** cycles modes. In **auto**, direct edits, task updates and
isolated Bash commands can run unattended. Registered checks and unattended
shells run in fresh Linux Bubblewrap environments with a writable temporary
overlay and private networking. This requires `/usr/bin/bwrap` with
`--tmp-overlay` support and working user namespaces. Setup failures prevent
execution. Automatic shells hide project dotenv, npm and netrc settings.
Use Edit or Write for persistent project changes. Each shell starts clean,
so keep dependent build steps together in a project script.

For Python checks, a project-level `.venv` takes precedence. Install pytest and the project dependencies into that environment before running checks. Each disposable shell starts clean. Installing packages inside one shell does not install them for later checks.

When a run creates a separate Python project under a Node workspace and
all planned checks target that new project, the controller keeps the local
suite separate from the automatic parent `npm test`. Explicit checks still
apply. Parent edits or commands with possible host changes keep the parent
suite in scope.

In auto and YOLO, the TUI collects a diagnostic baseline from the initial
commands before changes when time and tool budgets allow. Baseline results
cannot satisfy completion checks. A worker invoking a registered command
uses the verifier and can reuse current passing evidence. In auto, an
inaccessible dependency can trigger a separate host permission prompt.
YOLO never falls back to the host. A directly approved ordinary shell
command in a manual mode can still affect the host.

To test against a fresh PostgreSQL instance, a plan can register
`{"outcome":"Integration tests","command":"npm run test:integration","database":"postgres"}`.
This requires local PostgreSQL server tools under `/usr/lib/postgresql`.
Each command gets an empty cluster on private loopback. The harness checks
the server data directory and sets `DATABASE_URL`, `ENV_FILE` and libpq
variables. The project script must create its own schema and fixtures.
Database checks never retry on the host.

For an independent check, start the TUI with `TUI_APP_ACCEPTANCE` set to
an absolute path to a trusted, self-contained Node `.cjs` test outside
the project. The test can load the project via `process.cwd()`. The
controller pins its SHA-256 digest and mounts the tested bytes read-only
at `/tmp/acceptance.test.cjs` in the disposable workspace. Keep the same
test configured when resuming. Missing or changed tests prevent approval.
Its output may be sent to the configured provider.

Host Bash, Monitor, Agent, WebFetch and WebSearch require approval unless already
granted or bypassed. Child tools share the parent's restrictions. **Always allow**
applies to that tool for the session. `--yolo` and `/yolo` bypass tool approval
checks, including delegated tools and verification commands. The red **YOLO**
indicator stays on across `/continue`, `/resume` and `/new` until you change
mode with Shift+Tab or exit. A fresh process starts with normal permissions
unless launched with `--yolo`. Verification, cancellation and protection against
replaying interrupted commands still apply.
Host commands have the operating system permissions of the TUI process. Use
trusted working directories and providers. Tool results can go to the provider.
The plaintext session files include tool output, check logs and before-images.
New files use mode 0600 on Unix. Keep the config directory outside the project.

### Verification boundaries

Coverage depends on the chosen checks and on model review. A verified report
cannot guarantee that a requirement never represented by a check was met.
Review of a UI still needs real visual evidence. Project snapshots exclude Git
metadata, dependency directories and common caches. Git-ignored build trees
such as Rust `target/`, Xcode `build/` and `TestResults/`, and Next.js
`.next/` are skipped when the whole directory is ignored. Tracked files,
untracked source, direct edits and file-based checks remain covered.
Without Git the scanner walks the project using the standard exclusions.
There is no fixed file-count cutoff. Large trees can still take time and
increase session size. The scanner uses metadata for large files and after
64 MiB of source hashing. Direct edits support UTF-8 files up to 2 MiB.

If an older version stopped with “Workspace too large”, restart the TUI in
the original project with `--resume <id>`, then type `/continue`. A task
interrupted before its first snapshot will rebuild the index on resume.



## Troubleshooting

| Symptom | Action |
| --- | --- |
| Command not found | Restart the shell or run the installed binary by its full path. Check that the installer directory is on PATH. |
| Checksum mismatch | Keep the existing executable. Download the installer again and compare the file with the versioned SHA256SUMS. |
| Demo replies only | Open `/config`, save a connection and select its model. Check for environment overrides. |
| Provider rejects tools | Choose a model with OpenAI-compatible function calling. Check the provider base URL and model identifier. |
| No keyboard input | Start the app directly in an interactive terminal. Only the installer should be piped. |
| SSH emoji clipping | Test an emoji at the same shell prompt. If it is clipped there too, check the desktop font, terminal and tmux width settings. |
| Unavailable isolated checks | Use Linux with Bubblewrap and working user namespaces. A temporary package install disappears at the end of the command. |
| No progress after a budget stop | Read the failed checks, supply missing information with `/continue` and avoid repeatedly granting more calls to an unchanged failure. |
| Another writer updated the session | Return to the original project and reopen the saved ID with `/resume`. Do not run two workers against the same session. |

A packaged update replaces the executable only. To reset configuration, first back up the config and sessions directories. Never paste API keys or unredacted session files into a public issue.

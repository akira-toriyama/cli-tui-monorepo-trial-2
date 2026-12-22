# furrow

> An alternative to GitHub Projects / Issues — a clonable, git-native, plain-text task tracker you and your coding agent can both edit cleanly.

**furrow** keeps your tasks as plain text *in a git repo*: structured metadata in one deterministic JSON shard per task, long-form prose in per-task Markdown files. The case against Issues is simple. An issue can't be cloned — plain text can, so the tracker works offline and greps with your code. An agent can *read and write* it with ordinary file and CLI operations, no API client. And because the tracker lives in git next to the work, a task's lane never drifts from reality — the same push that changes the code can change the task. Writes are byte-stable, so `git diff` only ever shows what actually changed.

**When to reach for which.** GitHub Issues are the right tool for *intake from anyone* — a public inbox where a stranger can file a bug without write access to your repo. furrow is the opposite tool for the opposite job: *private, in-group* tasks for you and your agent. Its "you must be able to push to create a task" is **access control, not a defect** — the same permission boundary that guards your code guards your backlog.

**Local and instant, not a round-trip.** Much of this GitHub *can* do — but through the API: online-only, rate-limited, a network round-trip per call. furrow does it against plain files on disk: milliseconds, offline, no quota. Backlinks are the concrete example — `show --backlinks` answers "which tasks mention this one?" (the `[[id]]` links in their bodies) by scanning local files, where the GitHub equivalent is an online "mentioned in" panel behind an API call.

**Multi-person, honestly.** furrow is single-operator-first today, and that is the polished path. Several people *can* work one board — it is a git repo, so they clone, push, and `furrow sync` (per-task shards make concurrent edits a clean union). A person-directed `@mention` and a per-person task **assignee** do not exist today; they get decided when a second writer shows up ([built and not built](apps/cli/docs/non-goals.md#built-and-not-built)).

## Install

| Tool | What it is | Homebrew | Its README |
|---|---|---|---|
| `furrow` | The tracker, a command line for you and your agent | `brew install akira-toriyama/tap/furrow` | [apps/cli](apps/cli/README.md) |
| `ridge` | A keyboard-first kanban in the terminal. It runs `furrow`, so install both | `brew install akira-toriyama/tap/ridge` | [apps/tui](apps/tui/README.md) |
| `probe` | An empty line | none | [apps/probe](apps/probe/README.md) |

Each tool is released on its own, under the tags `apps/<directory>/vX.Y.Z` on the [releases page](../../releases). The [furrow README](apps/cli/README.md#install) has the other ways to install it and how to verify a download.

Start with the [Quickstart](apps/cli/README.md#quickstart).

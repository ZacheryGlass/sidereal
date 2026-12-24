# Sidereal: Git Graph, Log & Worktrees

A free Git graph, log and file history, modeled on TortoiseGit's log view, with worktrees and submodules built in. Use it in VS Code, as a standalone app for macOS, Windows and Linux, or as an MCP app in your AI agent's chat. No account, no ads, no telemetry.

![A branch label dragged onto main: the graph previews the rebase, a plan says no conflicts are expected, Rebase runs it, and the notice after it offers Undo](https://raw.githubusercontent.com/ZacheryGlass/sidereal/main/media/drag/rebase-branch.gif)

[Watch the film](https://zacheryglass.com/sidereal/) (under two minutes) or the [tutorials](https://zacheryglass.com/sidereal/tutorials/), one feature at a time.

[Download for macOS](https://github.com/ZacheryGlass/sidereal/releases/latest/download/Sidereal-universal.dmg) · [Windows](https://github.com/ZacheryGlass/sidereal/releases/latest/download/Sidereal-Setup.exe) · [Linux](https://github.com/ZacheryGlass/sidereal/releases/latest/download/Sidereal.AppImage) · [Install in VS Code](https://vscode.dev/redirect?url=vscode%3Aextension%2Fzglass.sidereal) · [Add the MCP app](#mcp-app-for-ai-agents) · [Report an issue](https://github.com/ZacheryGlass/sidereal/issues) · [Discussions](https://github.com/ZacheryGlass/sidereal/discussions) · [Changelog](https://github.com/ZacheryGlass/sidereal/blob/main/CHANGELOG.md)

## Install

**Desktop app** (macOS 13 or later, Windows 10 or later, Linux): [macOS](https://github.com/ZacheryGlass/sidereal/releases/latest/download/Sidereal-universal.dmg) (universal `.dmg`) · [Windows](https://github.com/ZacheryGlass/sidereal/releases/latest/download/Sidereal-Setup.exe) (installer for x64 and Arm) · [Linux](https://github.com/ZacheryGlass/sidereal/releases/latest/download/Sidereal.AppImage) (x64 `.AppImage`) · [all files](https://github.com/ZacheryGlass/sidereal/releases/latest). The builds are unsigned: see [first launch](#standalone-app).

**VS Code** (1.74 or later): [Install in VS Code](https://vscode.dev/redirect?url=vscode%3Aextension%2Fzglass.sidereal), or from the [Marketplace](https://marketplace.visualstudio.com/items?itemName=zglass.sidereal) or [Open VSX](https://open-vsx.org/extension/zglass/sidereal) (VSCodium, Cursor, Windsurf), or:

```bash
code --install-extension zglass.sidereal
```

**MCP app for AI agents** (server and plugin): [Add to Cursor](https://cursor.com/install-mcp?name=sidereal&config=eyJjb21tYW5kIjoibnB4IiwiYXJncyI6WyIteSIsInNpZGVyZWFsLW1jcCJdfQ%3D%3D), and Claude Desktop, Claude Code, the ChatGPT desktop app, Codex, Copilot CLI and others [below](#mcp-app-for-ai-agents).

The app and the extension need Git 2.33 or later.

## Why Sidereal

- **Free.** Every feature, for personal and business use. There is no paid tier.
- **No account.** Nothing to sign in to.
- **No ads, no telemetry.** Sidereal makes no network requests of its own: the only network traffic comes from the Git commands you start, such as fetch, pull and push, the AI agent you choose for **Resolve with AI**, **Write with AI** and **Rebuild commits with AI** (and the standalone app's check for updates).
- **Maintained.** Fixes and features ship regularly; the [changelog](https://github.com/ZacheryGlass/sidereal/blob/main/CHANGELOG.md) lists every release.
- **Built for large histories.** Commits stream in as `git log` runs and only the visible rows are drawn. On a 100,000-commit repository the first 5,000 commits show in about half a second ([benchmark](https://github.com/ZacheryGlass/sidereal/blob/main/media/benchmark.json)).

## Screenshots

The graph with the References side bar (dark and light themes):

![The commit graph beside the References side bar, which lists branches, worktrees and submodules](https://raw.githubusercontent.com/ZacheryGlass/sidereal/main/media/graph-dark.png)

![The same graph in the Light Modern theme](https://raw.githubusercontent.com/ZacheryGlass/sidereal/main/media/graph-light.png)

A commit's details and one of its files' diff:

![Commit details below the graph, with a diff open beside it](https://raw.githubusercontent.com/ZacheryGlass/sidereal/main/media/commit-details.png)

Worktrees: other worktrees' branches are marked in the graph, and each opens in a new window or its own Sidereal tab:

![A worktree branch's menu in the graph, with the Worktrees group in the side bar](https://raw.githubusercontent.com/ZacheryGlass/sidereal/main/media/worktrees.png)

A submodule pointer change opens the submodule's history for exactly that range:

![A commit that updates a submodule, beside the submodule's history filtered to the new commits](https://raw.githubusercontent.com/ZacheryGlass/sidereal/main/media/submodule.png)

Filters by path, author, message, date, revision range, SHA and refs:

![The graph filtered to the commits that touched src/render/ since September](https://raw.githubusercontent.com/ZacheryGlass/sidereal/main/media/filters.png)

## Features

- **Commit graph** in an editor tab per repository. Commits stream in as they load, the controls and the header row stay in view while scrolling, and runs of commits are collapsed by default.
- **Commit details** beside or below the list: changed files (as a list with each file's status, sortable by name, status or lines changed, or a tree of folders, with a filter), diffs, file history, blame, git notes and `git describe`.
- **Commit form** for the working tree changes, with untracked files listed apart from the changes to tracked ones: stage or unstage files one by one or all at once, write a summary and description, amend the last commit, then **Commit**, or **Commit & Push** with the **Push** switch on. Projects that ask for a Signed-off-by line can show **Add Signed-off-by** in the settings.
- **Plans before Git runs**: a rebase, merge, cherry-pick, revert or reset is laid out in the graph first, under a banner that says what it will do, and nothing changes until you confirm it. With Git 2.40 or later, a rebase is also tried ahead without touching your files, and the plan says whether it would stop on a conflict, and in which file. A planned rebase can be reordered, reworded or squashed, and commits dropped from it, before it runs. Pointing at one of these actions in a right-click menu previews it in the graph.
- **Drag and drop**: drag a branch label onto a commit or branch to rebase it there (or fast-forward it, when that commit is ahead of it) or reset it there, or onto the checked-out branch to merge it; drag commits onto the checked-out branch to cherry-pick them, or the checked-out branch's own commits into one of the lanes that show beside them: **New branch** to move them to a new branch, **Drop from branch** to delete them from this one, once you confirm ([see it](https://github.com/ZacheryGlass/sidereal/blob/main/docs/drag-and-drop.md)).
- **Pull and Push** say what they will do: when you have commits or edits of your own, Pull shows what comes in, from whom, and whether it conflicts with a file you are editing. Push lists the commits it sends, and says before Git does when the remote has commits you don't have yet.
- **Undo**: the toolbar's Undo lists the recent changes Sidereal made, such as a deleted branch, discarded changes, a reset or a merge, and puts each back. A rebase, pull or commit offers its own Undo once it is done.
- **Edit a commit's message** from the pencil on its row, for any commit you haven't pushed, also one with more commits on top.
- **More Git actions**: checkout, branch, tag, stash, notes, fetch and patches, with managers for branches and tags, and the reflog one menu away.
- **Resolve with AI**: when a merge, rebase or cherry-pick stops on conflicts, hand the files to Claude Code, Codex or GitHub Copilot CLI, whichever you have installed and signed in to. Each file it resolves is marked as resolved, and for a rebase it can continue through each later commit to the end. Settings shows the rules the agent is given, for you to change.
- **Write with AI**: the sparkle beside the commit form's summary writes the commit message of the staged changes with the agent you have installed, running it read-only, in the style of the repository's recent commits, or as you change its rules in Settings (such as "Use Conventional Commits.").
- **Rebuild commits with AI**: right-click a branch and say how its commits should be split, squashed or regrouped ("one commit per file", "squash everything into one commit"). The agent only plans: the graph shows the new commits before anything changes, the files end up exactly as they were, and **Undo** puts the old commits back.
- **Filters**: path, author, message, SHA, refs, date range and revision range, plus first-parent, no-merges, follow-renames and a compressed graph. The quick filter searches messages, authors, SHA and refs at once. Jump between merges.
- **Worktrees**: see which branches other worktrees have checked out, create a worktree from any branch or commit, open it in a new window, the current window or its own Sidereal tab, and move uncommitted changes between worktrees.
- **Submodules** nested under their parent repository. A pointer change shows its commit range and opens the submodule's history for it; out-of-date submodules have an inline **Update**.
- **Issue linking**: rules in settings, or the bugtraq settings from a TortoiseGit `.tgitconfig`, turn issue numbers in commit messages into links.
- Follows your color theme, and the repositories open in Source Control.

## MCP app for AI agents

Sidereal's MCP app shows your repository in the conversation with an AI agent: the graph, its branches, and each commit's details and diffs. The view plays each git operation as it happens, whoever ran it (a commit landing, a merge joining two branches, a rebase moving commits), and a bar along its bottom steps back and forth through the earlier ones. A second, smaller view shows only the branches the latest commands involved. Sidereal only reads: neither its view nor its tools change a repository.

![The view playing a commit: the commit rises out of the uncommitted changes as the branch's label moves onto it](https://raw.githubusercontent.com/ZacheryGlass/sidereal/main/media/mcp/commit.gif)

The view shows in Claude Desktop, in the ChatGPT desktop app's Codex chats and in VS Code's Copilot Chat (where MCP apps are experimental); other clients get the branch, status and latest commits as text. [Watch the tutorial](https://zacheryglass.com/sidereal/tutorials/#mcp). Needs Node 20 or later and Git.

**VS Code**: comes with the extension (VS Code 1.101 or later), nothing else to add.

**Claude Desktop**: Settings > Developer > Edit Config, put this in the file (or only its `"sidereal"` entry, in the `"mcpServers"` it has already), then restart the app:

```json
{ "mcpServers": { "sidereal": { "command": "npx", "args": ["-y", "sidereal-mcp"] } } }
```

**Claude Code**: the plugin, which has Claude show the graph after its git commands:

```bash
claude plugin install sidereal --marketplace ZacheryGlass/sidereal
```

The server: in the desktop app's Code tab, as for Claude Desktop. In a terminal, which shows no views, as text:

```bash
claude mcp add sidereal -- npx -y sidereal-mcp
```

**Cursor**: [Add to Cursor](https://cursor.com/install-mcp?name=sidereal&config=eyJjb21tYW5kIjoibnB4IiwiYXJncyI6WyIteSIsInNpZGVyZWFsLW1jcCJdfQ%3D%3D)

**GitHub Copilot CLI**: the plugin, which brings the server:

```bash
copilot plugin marketplace add ZacheryGlass/sidereal
```

```bash
copilot plugin install sidereal@sidereal
```

**ChatGPT desktop app (Codex) and Codex CLI**, which share their settings: the plugin, which brings the server, and has the agent show the graph after its git commands (Codex 0.175 or later):

```bash
codex plugin marketplace add ZacheryGlass/sidereal
```

```bash
codex plugin add sidereal@sidereal
```

Restart the app, and trust the plugin's hook when asked (`/hooks` in the CLI), again after each update of the plugin. Or the server alone, not both:

```bash
codex mcp add sidereal -- npx -y sidereal-mcp
```

Without the CLI, in `~/.codex/config.toml`:

```toml
[mcp_servers.sidereal]
command = "npx"
args = ["-y", "sidereal-mcp"]
```

**Any other client**: an MCP server with command `npx`, arguments `-y sidereal-mcp`.

## How it compares

As of December 2026, from each extension's Marketplace listing, issue tracker and pricing page:

| | Sidereal | [Git Graph](https://marketplace.visualstudio.com/items?itemName=mhutchie.git-graph) | [GitLens](https://marketplace.visualstudio.com/items?itemName=eamodio.gitlens) |
|---|---|---|---|
| Price | Free | Free | Commit Graph and worktrees free for public and local repositories ([pricing](https://www.gitkraken.com/gitlens/pricing)) |
| Last release | December 2026 | April 2021 | December 2026 |

Git Graph's open feature requests that Sidereal already covers:

| Request | Upvotes | Sidereal |
|---|---|---|
| [Filter the graph by file or folder (#70)](https://github.com/mhutchie/vscode-git-graph/issues/70) | 79 | **Paths** in the filter panel |
| [Keep the header visible while scrolling (#132)](https://github.com/mhutchie/vscode-git-graph/issues/132) | 33 | The controls and the header row stay in view |
| [Display git notes (#475)](https://github.com/mhutchie/vscode-git-graph/issues/475) | 19 | Notes in the commit details, and a filter that searches them |
| [Create and apply patches (#538)](https://github.com/mhutchie/vscode-git-graph/issues/538) | 17 | **Generate Patches** and **Apply Patches...** |

VS Code's built-in Source Control Graph shows commits, branches, and incoming or outgoing work. Sidereal adds the commit details, filters, worktrees and submodules around that history.

## Coming from Git Graph

- Open the graph with **Sidereal: Open Sidereal View**, the Sidereal button in Source Control's title bar, or the Sidereal icon in the activity bar.
- The Repo and Branches dropdowns, the commit details view and the right-click menus work the way you expect; filters live behind **More Filters...** in the filter field's search menu.
- Requests that stayed open in Git Graph's tracker are here: filtering by path, notes, patches and a pinned header row.

## Coming from TortoiseGit

- The graph is TortoiseGit's Show Log: the same Graph, Actions, Message, Author and Date columns, the same reference label colors, and the **All Branches**, **Show Whole Project**, **Walk Behavior** and **View** controls below the list.
- Your `.tgitconfig` bugtraq settings link issues in commit messages, once you allow them for the repository.
- Branch, merge, rebase, cherry-pick, revert, reset, stash, tag, patch and reflog actions are in the same right-click menus.

## Coming from Git Extensions

- **Pull**, **Fetch**, **Push**, **Commit** and **Stash** are next to the Branches dropdown. The arrow beside Pull has **Pull - merge**, **Pull - rebase** and **Set default Pull button action**; the arrow beside Fetch has **Fetch**, **Fetch all**, **Fetch and prune all** and **Set default Fetch button action**.
- The same shortcuts: Ctrl+Space commits, Ctrl+Up pushes, Ctrl+Down pulls, Ctrl+Shift+Down fetches, Ctrl+Alt+Up and Ctrl+Alt+Down stash and pop. macOS keeps three of those keys, so there Cmd+Enter commits and Ctrl+Cmd+Up / Down push and pull. The standalone app lets you change them in **Settings > Keyboard shortcuts**.
- Git Extensions runs only on Windows. Sidereal also runs on macOS and Linux, as an app or in VS Code.

## FAQ

**Is there a maintained alternative to Git Graph for VS Code?**
Sidereal is a free Git graph that ships regular updates, with a public [issue tracker](https://github.com/ZacheryGlass/sidereal/issues).

**How do I see a Git graph in VS Code?**
Install Sidereal and run **Sidereal: Open Sidereal View** from the Command Palette, or click the Sidereal icon in the activity bar.

**Does Sidereal need a GitKraken, GitHub or Microsoft account?**
No. There is nothing to sign in to.

**Does Sidereal collect telemetry?**
No. It makes no network requests of its own, besides the standalone app's check for updates.

**Is Sidereal free for commercial use?**
Yes. The license allows personal and internal business use at no cost.

**Is Sidereal open source?**
No. The source is private; [issues](https://github.com/ZacheryGlass/sidereal/issues) and [discussions](https://github.com/ZacheryGlass/sidereal/discussions) are public.

**How do I see Git worktrees in VS Code?**
Sidereal's References side bar lists every worktree, and the graph marks the branches and commits other worktrees have checked out. Worktrees open in a new window, the current window or their own Sidereal tab.

**How do I see a submodule's history in VS Code?**
Submodules are nested under their parent repository. Clicking a submodule pointer change in a commit's details opens the submodule's history for that range in its own tab.

**How do I filter Git history by folder or file?**
Open the filter panel (**More Filters...** at the end of the filter field's search menu) and enter paths such as `src/` or `README.md`. **View File History** on a file in the Explorer does the same for one file. The commit your checked out version comes from is labelled **Current version**.

**Which versions does Sidereal need?**
VS Code 1.74 or later and Git 2.33 or later.

**Does Sidereal run without VS Code?**
Yes. The [standalone app](#standalone-app) runs on macOS, Windows and Linux.

**Does Sidereal have an MCP app?**
Yes: its [MCP app](#mcp-app-for-ai-agents) shows the graph in your AI agent's chat, as Sidereal's view in Claude Desktop, the ChatGPT desktop app's Codex chats and VS Code's Copilot Chat, as text elsewhere.

**Does Sidereal work in VSCodium?**
Yes. Install it from [Open VSX](https://open-vsx.org/extension/zglass/sidereal), where VSCodium finds its extensions. Each release is checked in VSCodium: the graph, commit details and diffs, filters, the context menus, worktrees and submodules.

## Getting started

Run **Sidereal: Open Sidereal View** from the Command Palette, or click a branch in the Sidereal side bar, which lists branches, remotes, tags, stashes, worktrees and submodules. The graph opens in an editor tab.

### Tabs and repositories

- Each repository gets one tab: opening a repository that has a tab reveals it. **Open in New Tab** is on each repository in the Repo dropdown, on repository nodes in the side bar, and in the Command Palette (**Sidereal: Open Repository in New Tab**).
- Picking a repository in a tab's Repo dropdown switches that tab, unless another tab already shows it: that tab is revealed instead.
- Side bar actions (show a branch, file history, fetch) go to the tab showing their repository, else the most recently used tab.
- Tabs are titled by how their repository relates to the workspace: `app`, `app › lib` (submodule), `app [feature]` (linked worktree), `tool (external)`. They reopen after a restart.
- The Repo dropdown groups repositories by workspace folder, then external ones, with submodules and worktrees nested under their repository.
- **Add Git Repository...** accepts any folder in a Git repository, also outside the workspace; it stays listed until removed.

## Settings

| Setting | Default | Description |
|---|---|---|
| `sidereal.graph.branchColors` | theme colors | Colors of the graph's branch lines. |
| `sidereal.graph.colorRows` | `false` | Tint each commit row faintly with its graph color. |
| `sidereal.graph.authorInitials` | `false` | Show commit authors as their initials at any width, not only where names don't fit. |
| `sidereal.graph.emailAndAgeOnHover` | `true` | Show the author's email and how long ago the commit was made (with `dateFormat` `Relative`, its date) on the row under the pointer. |
| `sidereal.graph.dateFormat` | `Default` | How dates are written in the commit, branch and tag lists: `Default`, `ISO`, `Day/Month/Year`, `Month/Day/Year` or `Relative`. |
| `sidereal.animations` | `true` | Play the graph's motion when the repository changes (commits landing, labels moving, rewritten commits rippling) and the view's other animations. Off, it changes at once. |
| `sidereal.referenceLabels.showAheadBehind` | `true` | Show how far each branch is ahead of or behind its upstream. |
| `sidereal.commitDetails.describe` | `Disabled` | Which references describe a commit in its details (`git describe`), or `Disabled` not to. |
| `sidereal.documents.editorGroup` | `Active` | Editor group for files and diffs opened from Sidereal. |
| `sidereal.issueLinking.rules` | none | Rules that turn text in commit messages into links. |
| `sidereal.issueLinking.tortoiseGitSettings` | `Ask` | Whether a repository's TortoiseGit bugtraq settings apply. |
| `sidereal.repository.searchDepth` | `0` | Subfolder depth searched for repositories when VS Code's Git extension is off. |

## Standalone app

Sidereal also runs without VS Code, as an app for macOS 13 or later (Apple silicon and Intel), Windows 10 or later (x64 and Arm) and Linux (x64). Download it for [macOS](https://github.com/ZacheryGlass/sidereal/releases/latest/download/Sidereal-universal.dmg) (a `.dmg`), [Windows](https://github.com/ZacheryGlass/sidereal/releases/latest/download/Sidereal-Setup.exe) (an installer) or [Linux](https://github.com/ZacheryGlass/sidereal/releases/latest/download/Sidereal.AppImage) (an `.AppImage`), or pick a file from the [latest release](https://github.com/ZacheryGlass/sidereal/releases/latest). It needs Git 2.33 or later installed.

- Each repository opens in a tab: from **File > Open Repository**, the **New Tab** page (the **+** button, with your recent repositories and pinned favorites), a folder dropped on the window or the app's icon, a submodule or worktree in the graph, or `sidereal [folder]` in a terminal (**File > Install sidereal Command**).
- **Clone Repository** (in the **File** menu and on the start screen) clones a repository from a URL or a folder, with the options of `git clone` as switches, and opens it in a tab.
- Drag a tab out of the window to give it a window of its own, or onto another window to move it there; **File > New Window** opens an empty one. The windows open again where they were when the app next starts.
- Right-click a file or folder for **Sidereal > Show Log** or **Fetch**, and a folder for **Clone...**, as in TortoiseGit: in Explorer (added by the installer), the Finder (**File > Install Finder Quick Actions**) or Files and Dolphin on Linux (**File > Install File Manager Menu**). In a terminal, `sidereal --log <path>...`, `sidereal --fetch <path>...` and `sidereal --clone <folder>` do the same.
- A file's changes show in the app's diff pane, where you can also stage, unstage or revert one hunk at a time and resolve conflicts one by one. **Open in Diff Tool** opens your diff tool instead, and conflicts can open in your merge tool: Git's, or the one chosen in **Settings** (Beyond Compare, FileMerge, Meld and more). With none set, the app asks which of the installed ones to use. Blame and browsing a revision's files are only in the extension.
- At start, the app asks GitHub whether there is a newer version, and nothing else; **Settings** turns that off. The Windows app and the AppImage update themselves; the macOS app says when a new version is out.
- An unsigned build is blocked on first launch. On macOS 15 or later, open the app, then choose **Open Anyway** in **System Settings > Privacy & Security**; on earlier versions, right-click the app in Finder and choose **Open**. On Windows, choose **More info > Run anyway**. On Linux, make the AppImage executable first (`chmod +x Sidereal*.AppImage`).

### Extension vs. standalone app

| Feature | VS Code | Standalone | Notes |
|---|:-:|:-:|---|
| **Graph and views** | | | |
| Commit graph: streaming load, controls and header row stay in view, collapsed runs | ✅ | ✅ | |
| A tab per repository | ✅ | ✅ | |
| Repos dropdown | ✅ | ✅ | |
| Filters: path, author, message, SHA, refs, dates, ranges | ✅ | ✅ | |
| Side bar with branches, remotes, tags, stashes, worktrees, submodules | ✅ | ❌ | The app shows these only in the graph |
| **Commit details** | | | |
| Changed files, git notes, `git describe` | ✅ | ✅ | |
| A file's history ("Show history") | ✅ | ✅ | |
| File diffs | ✅ | ✅ | The app shows them in a diff pane of its own, or opens your external diff tool |
| Stage, unstage or revert one hunk | ❌ | ✅ | In the app's diff pane |
| Open a file at a revision | ✅ | ✅ | The app opens a temporary copy in the file's default app |
| Conflicted files | ✅ | ✅ | The app steps through their conflicts in its diff pane, or opens your merge tool |
| Resolve conflicts with an AI agent (Claude Code, Codex, GitHub Copilot CLI) | ✅ | ✅ | Runs the agent you have installed, with your own account |
| Write commit messages with an AI agent (Claude Code, Codex, GitHub Copilot CLI) | ✅ | ✅ | Runs the agent you have installed, read-only |
| External directory diff, with tool setup | ✅ | ✅ | The app saves the tool in its own settings, not Git's config |
| Blame | ✅ | ❌ | |
| Browse a revision's files | ✅ | ❌ | |
| Unified diff of a commit (patch view) | ✅ | ❌ | |
| **Actions** | | | |
| Commit form | ✅ | ✅ | |
| Checkout, branch, merge, rebase (incl. interactive), cherry-pick, revert, reset, tag, stash, notes, push, pull, fetch | ✅ | ✅ | The app asks for input inside the page instead of VS Code's prompts |
| Plans in the graph, conflict forecast, drag and drop, Undo | ✅ | ✅ | |
| Create and apply patches | ✅ | ✅ | |
| Create worktrees, open one in a Sidereal tab | ✅ | ✅ | |
| Open a worktree in a new or the current VS Code window | ✅ | ❌ | The app opens it in a tab instead |
| Move uncommitted changes between worktrees | ✅ | ❌ | Needs VS Code's Git extension |
| Submodules nested under their parent, with **Update** | ✅ | ✅ | |
| Issue linking | ✅ | ✅ | |
| Open in terminal | ✅ | ✅ | The app opens the system terminal |
| **Integration** | | | |
| Picks up the repositories open in Source Control | ✅ | ❌ | |
| Command Palette, Explorer's **Open Git Log**, **Open Source Control View** | ✅ | ❌ | |
| Open by dropping a folder, `sidereal [folder]`, or a start screen with recent repositories | ❌ | ✅ | |
| Follows the theme | ✅ | ✅ | The app follows system light/dark, or the theme set in Settings |
| Settings | ✅ | ✅ | The app has its own Settings dialog, with a search |
| Automatic updates | ✅ | ✅ | The Windows app and the AppImage update themselves from GitHub releases; the macOS app says when one is out |
| Linux | ✅ | ✅ | The app is an x64 AppImage |

## About this repository

This repository holds Sidereal's [issue tracker](https://github.com/ZacheryGlass/sidereal/issues), [discussions](https://github.com/ZacheryGlass/sidereal/discussions), [changelog](CHANGELOG.md), [releases](https://github.com/ZacheryGlass/sidereal/releases) (the extension's VSIX and the standalone app's downloads), images, and the plugin for AI agents (`plugins/sidereal`, in a marketplace of its own: see [MCP app for AI agents](#mcp-app-for-ai-agents)). Sidereal's source code is private.

## License

Free for personal and internal business use. Proprietary; see LICENSE.txt and ThirdPartyNotices.txt in the extension's folder, or **Help > License** and **Help > Third-Party Notices** in the standalone app.

# sidereal-mcp

[Sidereal](https://github.com/ZacheryGlass/sidereal)'s Git graph in an AI agent's conversation: an MCP server whose tools open the graph as an MCP App, and play each git operation (a commit landing, a merge joining two branches, a rebase moving commits) as an animation.

| Tool | Shows |
|---|---|
| `show_graph {repo?}` | The whole graph, live, with the branch, status and latest commits as text for the model |
| `show_git_activity {repo?, command?}` | A small view of the branches the latest git operations involve, playing them |

Read-only: nothing it does changes a repository. Everything stays on your computer.

Needs Node 20+ and Git. Clients without MCP Apps get the text alone.

## Add it

**VS Code**: install the [Sidereal extension](https://marketplace.visualstudio.com/items?itemName=zglass.sidereal) ([one click](https://vscode.dev/redirect?url=vscode%3Aextension%2Fzglass.sidereal)), which brings the server.

**Claude Desktop**: Settings > Developer > Edit Config, put this in the file (or only its `"sidereal"` entry, in the `"mcpServers"` it has already), then restart the app:

```json
{ "mcpServers": { "sidereal": { "command": "npx", "args": ["-y", "sidereal-mcp"] } } }
```

**Claude Code**: the plugin, which has Claude show the graph after its git commands:

```bash
claude plugin install sidereal --marketplace ZacheryGlass/sidereal
```

The server: in the desktop app's Code tab, as for Claude Desktop above. In a terminal, which shows no views, as text:

```bash
claude mcp add sidereal -- npx -y sidereal-mcp
```

**Cursor**: [![Add to Cursor](https://cursor.com/deeplink/mcp-install-dark.svg)](https://cursor.com/install-mcp?name=sidereal&config=eyJjb21tYW5kIjoibnB4IiwiYXJncyI6WyIteSIsInNpZGVyZWFsLW1jcCJdfQ%3D%3D)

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

**Any other client**: an MCP server with command `npx`, arguments `-y sidereal-mcp`. Clients of [Agent Plugins](https://agent-plugins.org) can install the plugin from `ZacheryGlass/sidereal` (marketplace `sidereal`), which brings the server.

---
name: git-graph
description: Show a Git repository to the person in the conversation with Sidereal (commit graph, branches, tags, working tree). Use after git commands that change a repository (commit, merge, rebase, cherry-pick, revert, reset, stash, pull, push, branch or tag changes), for questions about history or branches, and when asked to show the Git graph or Sidereal.
---

# Show the Git graph

1. Call Sidereal's `show_graph` tool. It is a tool of the Sidereal MCP server, and clients put a prefix before its name (`mcp__sidereal__show_graph`, `mcp_sidereal_show_graph`): search your tools for `show_graph` if it is not loaded.
2. Pass `repo`, the absolute path of a folder in the repository, unless the repository is the current project's.
3. The answer holds the branch, the status and the latest commits as text. The person sees the graph itself, so say what changed in a sentence instead of listing the commits.
4. Leave it at one view while that view is in sight: it follows the repository by itself, and plays each git operation as an animation. Call the tool again after later git changes, once the conversation has moved on.
5. Right after a single git command, `show_git_activity` is the smaller view: it plays what the command did, on the branches involved alone. Pass it `command`, the command you ran (it is only searched for branch and tag names).

Both tools read only. If there is no such tool, Sidereal's MCP server is not connected: say so, and answer from `git log --graph --oneline` instead.

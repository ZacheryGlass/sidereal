#!/bin/sh
# An agent's hook, run after a tool call (PostToolUse): when the call ran a git command that changes a repository, it
# tells the agent to show what it did with Sidereal, unless a Sidereal view of the repository is on screen already. The call comes as JSON on the input, and what is printed
# (after-git.json, which the build writes beside this file in the shape the client reads) is added to what the model
# reads of the call's result. The clients differ in the JSON they give (Claude Code, Codex, VS Code, the Copilot CLI) and none
# promises a program that reads JSON, so the call is matched as text. Not every client can keep the hook to its shell
# tool, so it runs after any tool's call and prints nothing for most.
#
# after-git.ps1 does the same on Windows: keep the two alike (mcp/test/agent.test.ts runs both on the same calls).
dir=$(dirname "$0")
# The call alone, on one line: what the tool answered is cut off, as git's own hints name commands ("git commit -a").
call=$(tr '\n\r' '  ' | sed -E 's/"(tool_response|tool_result|toolResult)"[[:space:]]*:.*$//')
# A shell tool's call has a command: its text is what follows the key, up to the call's next key (a call may also
# describe itself in words, "Show the git commit history"). The keys' quotes are escaped where the call is a string.
printf '%s' "$call" | grep -Eq 'command\\?"[[:space:]]*:[[:space:]]*\\?"' || exit 0
cmd=$(printf '%s' "$call" | sed -E 's/^.*command\\?"[[:space:]]*:[[:space:]]*\\?"//; s/\\?"[[:space:]]*,[[:space:]]*\\?"[[:alnum:]_]+\\?"[[:space:]]*:.*$//')

# git as a word of its own (also after a line break written "\n"), its own options (-C <folder>, -c <setting>,
# --no-pager), then a command that changes a repository, or `branch` or `tag` with a name or an option that changes one.
before='(^|[^[:alnum:]_.-]|\\[nrt])'
git='git(\.exe)?(\\*")?'
# (An option's value may be quoted, whole or in part: "/w/my repo", user.name="A B".)
value="([^[:space:]\"']|\"[^\"]*\"|'[^']*')+"
options="([[:space:]]+((-[Cc]|--git-dir|--work-tree|--namespace)[[:space:]]+${value}|--?[[:alnum:]-]+(=${value})?))*"
changes='(commit|merge|rebase|cherry-pick|revert|reset|stash|pull|push|checkout|switch|am)([^[:alnum:]_-]|$)'
refs='branch[[:space:]]+(-[dDmMcCf]|--delete|--move|--copy|[[:alnum:]_./])|tag[[:space:]]+(-[adfsm]|--delete|--annotate|[[:alnum:]_./])'
# Left out first: where the output goes ("2>/dev/null" is no branch's name), and what changes nothing: listing the
# stashes, showing one, and a dry run.
cmd=$(printf '%s' "$cmd" | sed -E \
	-e 's#[0-9&]?>>?[[:space:]]*(&[0-9-]|[^[:space:];&|\\"]+)# #g' \
	-e "s#${before}${git}${options}[[:space:]]+stash[[:space:]]+(list|show)#\\1 #g" \
	-e "s#${before}${git}${options}[[:space:]]+(push|commit)[^;&|\"']*[[:space:]]--dry-run#\\1 #g" \
	-e "s#${before}${git}${options}[[:space:]]+push[[:space:]]+-n([[:space:]]|\$)#\\1 #g")
printf '%s' "$cmd" | grep -Eq "${before}${git}${options}[[:space:]]+(${changes}|${refs})" || exit 0

# Silent while a Sidereal view of the repository is on screen: it plays the operation by itself, which the model has no
# way to know. The server notes which repositories have one (mcp/onScreen.ts: a file per server in its data folder, of
# lines `<seconds since the epoch><TAB><repository>`); a line a few seconds old counts. Anything amiss here (no folder,
# no git, a line that is no line) and the hook speaks up, as it did before there was a note.
data=${SIDEREAL_MCP_DATA:-}
if [ -z "$data" ]; then
	case "$(uname -s 2>/dev/null)" in
		Darwin) data="$HOME/Library/Application Support/Sidereal MCP" ;;
		MINGW* | MSYS* | CYGWIN*) data="${APPDATA:-$HOME/AppData/Roaming}/Sidereal MCP" ;;
		*) data="${XDG_CONFIG_HOME:-$HOME/.config}/sidereal-mcp" ;;
	esac
fi
if [ -d "$data/onscreen" ]; then
	repo=$(git rev-parse --show-toplevel 2>/dev/null) || repo=$(pwd)
	now=$(date +%s)
	tab=$(printf '\t')
	for file in "$data/onscreen"/*; do
		[ -f "$file" ] || continue
		seen=$(while IFS="$tab" read -r at shown; do
			# (The pattern's opening parenthesis: without it an old bash ends the substitution at the closing one.)
			case "$at" in ('' | *[!0-9]*) continue ;; esac
			[ "$shown" = "$repo" ] && [ $((now - at)) -le 6 ] && [ $((now - at)) -ge -2 ] && echo yes
		done <"$file" 2>/dev/null)
		[ -n "$seen" ] && exit 0
	done
fi
cat "$dir/after-git.json"

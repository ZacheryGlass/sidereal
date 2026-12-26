# after-git.sh for Windows, where a client runs a hook with PowerShell: see that file, and keep the two alike.
$call = [Console]::In.ReadToEnd() -replace '[\r\n]', ' ' -replace '"(tool_response|tool_result|toolResult)"\s*:.*$', ''
if ($call -notmatch '^.*command\\?"\s*:\s*\\?"(.*)$') { exit 0 }
$cmd = $Matches[1] -replace '\\?"\s*,\s*\\?"[A-Za-z0-9_]+\\?"\s*:.*$', ''

$before = '(^|[^A-Za-z0-9_.-]|\\[nrt])'
$git = 'git(\.exe)?(\\*")?'
$value = '([^\s"'']|"[^"]*"|''[^'']*'')+'
$options = "(\s+((-[Cc]|--git-dir|--work-tree|--namespace)\s+$value|--?[A-Za-z0-9-]+(=$value)?))*"
$changes = '(commit|merge|rebase|cherry-pick|revert|reset|stash|pull|push|checkout|switch|am)([^A-Za-z0-9_-]|$)'
$refs = 'branch\s+(-[dDmMcCf]|--delete|--move|--copy|[A-Za-z0-9_./])|tag\s+(-[adfsm]|--delete|--annotate|[A-Za-z0-9_./])'
$cmd = $cmd -creplace '[0-9&]?>>?\s*(&[0-9-]|[^\s;&|\\"]+)', ' '
$cmd = $cmd -creplace "$before$git$options\s+stash\s+(list|show)", '$1 '
$cmd = $cmd -creplace "$before$git$options\s+(push|commit)[^;&|`"']*\s--dry-run", '$1 '
$cmd = $cmd -creplace "$before$git$options\s+push\s+-n(\s|`$)", '$1 '
if ($cmd -cnotmatch "$before$git$options\s+($changes|$refs)") { exit 0 }

# Silent while a Sidereal view of the repository is on screen (see after-git.sh); anything amiss, and the hook speaks up.
# (Git and the server write UTF-8, which Windows PowerShell doesn't read unless told.)
try { [Console]::OutputEncoding = [Text.Encoding]::UTF8 } catch {}
try {
	$data = $env:SIDEREAL_MCP_DATA
	if (-not $data) {
		if ($IsMacOS) { $data = Join-Path $HOME 'Library/Application Support/Sidereal MCP' }
		elseif ($IsLinux) { $data = Join-Path $(if ($env:XDG_CONFIG_HOME) { $env:XDG_CONFIG_HOME } else { Join-Path $HOME '.config' }) 'sidereal-mcp' }
		else { $data = Join-Path $(if ($env:APPDATA) { $env:APPDATA } else { Join-Path $HOME 'AppData/Roaming' }) 'Sidereal MCP' }
	}
	$folder = Join-Path $data 'onscreen'
	if (Test-Path -LiteralPath $folder) {
		$repo = & git rev-parse --show-toplevel 2>$null
		if (-not $repo) { $repo = (Get-Location).Path }
		$now = [DateTimeOffset]::UtcNow.ToUnixTimeSeconds()
		foreach ($file in Get-ChildItem -LiteralPath $folder -File) {
			foreach ($line in Get-Content -Encoding UTF8 -LiteralPath $file.FullName) {
				$at, $shown = $line -split "`t", 2
				if ($at -cmatch '^[0-9]+$' -and $shown -eq $repo -and ($now - [long]$at) -le 6 -and ($now - [long]$at) -ge -2) { exit 0 }
			}
		}
	}
} catch {}
Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot 'after-git.json')

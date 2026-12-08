<#
.SYNOPSIS
  Install the asql Claude Code skills (Windows / PowerShell).

.DESCRIPTION
  Copies skills\asql and skills\asql-exec into your Claude skills directory
  ($env:CLAUDE_CONFIG_DIR\skills, or %USERPROFILE%\.claude\skills by default).
  Any existing copy is backed up to skill-backups\<name>-<timestamp>, beside the
  skills directory rather than inside it (Claude Code would load a backup as a
  second skill). Backups left inside it by older installers are moved there too.

.EXAMPLE
  .\install-skills.ps1                 # install into the default location
  .\install-skills.ps1 C:\path\skills  # install into a specific directory
  .\install-skills.ps1 -Uninstall      # remove the installed asql skills
#>
param(
	[string]$Dest,
	[switch]$Uninstall
)
$ErrorActionPreference = 'Stop'

$here   = Split-Path -Parent $MyInvocation.MyCommand.Path
$src    = Join-Path $here 'skills'
$skills = @('asql', 'asql-exec')

if (-not $Dest) {
	$config = if ($env:CLAUDE_CONFIG_DIR) { $env:CLAUDE_CONFIG_DIR } else { Join-Path $env:USERPROFILE '.claude' }
	$Dest = Join-Path $config 'skills'
}

if ($Uninstall) {
	foreach ($s in $skills) {
		$p = Join-Path $Dest $s
		if (Test-Path $p) { Remove-Item -Recurse -Force $p; "removed $p" }
		else { "not installed: $p" }
	}
	return
}

foreach ($s in $skills) {
	if (-not (Test-Path (Join-Path $src $s))) {
		throw "skills\ not found next to this script ($src)"
	}
}

New-Item -ItemType Directory -Force -Path $Dest | Out-Null
$stamp   = Get-Date -Format 'yyyyMMddHHmmss'
$backups = Join-Path (Split-Path -Parent (Resolve-Path $Dest)) 'skill-backups'

foreach ($s in $skills) {
	$target = Join-Path $Dest $s
	foreach ($old in Get-ChildItem -Directory -Path $Dest -Filter "$s.bak-*") {
		New-Item -ItemType Directory -Force -Path $backups | Out-Null
		$to = Join-Path $backups ("$s-" + ($old.Name -replace '^.*\.bak-', ''))
		Move-Item $old.FullName $to
		"moved old backup $($old.FullName) -> $to"
	}
	if (Test-Path $target) {
		New-Item -ItemType Directory -Force -Path $backups | Out-Null
		Move-Item $target (Join-Path $backups "$s-$stamp")
		"backed up existing $s -> $(Join-Path $backups "$s-$stamp")"
	}
	Copy-Item -Recurse (Join-Path $src $s) $target
	"installed $s -> $target"
}

""
"Done. Restart Claude Code (or run /doctor) so it picks up the new skills."

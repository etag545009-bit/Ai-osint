<#
.SYNOPSIS
    Install Unknown Skill into an agent's skills directory.

.DESCRIPTION
    Copies (or junction-links) this skill folder into a target directory that an
    AI agent reads skills from. Defaults to Claude Code's user skills path.

.PARAMETER Target
    Directory that will contain the skill folder.

.PARAMETER Name
    Folder name to create inside Target. Defaults to "unknown-skill".

.PARAMETER Link
    Create a directory junction instead of copying, so `git pull` updates apply.

.PARAMETER Force
    Replace an existing installation.

.EXAMPLE
    .\install.ps1
    .\install.ps1 -Target "$env:USERPROFILE\.claude\skills" -Link
    .\install.ps1 -Target "D:\projects\acme\.cursor\skills" -Name osint
#>
[CmdletBinding()]
param(
    [string]$Target = (Join-Path $env:USERPROFILE ".claude\skills"),
    [string]$Name   = "unknown-skill",
    [switch]$Link,
    [switch]$Force
)

$ErrorActionPreference = "Stop"

$Source = $PSScriptRoot
if (-not $Source) { $Source = (Get-Location).Path }

# Sanity check: are we actually in the skill root?
$marker = Join-Path $Source "SKILL.md"
if (-not (Test-Path $marker)) {
    throw "SKILL.md not found in '$Source'. Run this script from the skill root."
}

$Dest = Join-Path $Target $Name

Write-Host "Unknown Skill installer" -ForegroundColor Cyan
Write-Host "  source: $Source"
Write-Host "  target: $Dest"
Write-Host ""

if (Test-Path $Dest) {
    if (-not $Force) {
        throw "Destination already exists. Re-run with -Force to replace it: $Dest"
    }
    Write-Host "Removing existing installation..." -ForegroundColor Yellow
    # Only remove if it is a link or looks like a previous install
    $item = Get-Item $Dest -Force
    if ($item.Attributes -band [System.IO.FileAttributes]::ReparsePoint) {
        cmd /c rmdir "$Dest"
    } else {
        Remove-Item -Recurse -Force $Dest
    }
}

if (-not (Test-Path $Target)) {
    New-Item -ItemType Directory -Path $Target -Force | Out-Null
}

if ($Link) {
    Write-Host "Creating junction..." -ForegroundColor Green
    cmd /c mklink /J "$Dest" "$Source" | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "mklink failed (needs no admin for /J, check the path)" }
} else {
    Write-Host "Copying files..." -ForegroundColor Green
    Copy-Item -Recurse -Force $Source $Dest
    # Do not ship VCS metadata
    $git = Join-Path $Dest ".git"
    if (Test-Path $git) { Remove-Item -Recurse -Force $git }
}

# ---- post-install verification ------------------------------------------------
$checks = @(
    @{ Path = "SKILL.md";                        Label = "SKILL.md" },
    @{ Path = "system-prompt.md";                Label = "system-prompt.md" },
    @{ Path = "knowledge\pivot-playbooks";       Label = "pivot playbooks" },
    @{ Path = "templates\reports";               Label = "report templates" },
    @{ Path = "tools\free-tools.yaml";           Label = "free tool registry" },
    @{ Path = "ethics\legal-frameworks.md";      Label = "ethics" },
    @{ Path = "skills\investigate-anything";     Label = "router skill" }
)

Write-Host ""
Write-Host "Verifying installation:" -ForegroundColor Cyan
$failed = 0
foreach ($c in $checks) {
    $p = Join-Path $Dest $c.Path
    if (Test-Path $p) {
        Write-Host ("  [ok]   " + $c.Label)
    } else {
        Write-Host ("  [MISS] " + $c.Label) -ForegroundColor Red
        $failed++
    }
}

Write-Host ""
if ($failed -eq 0) {
    Write-Host "Installed to: $Dest" -ForegroundColor Green
    Write-Host ""
    Write-Host "Next:"
    Write-Host "  1. Restart your agent."
    Write-Host "  2. Optional: bash scripts/diagnose.sh   (what tooling do I have?)"
    Write-Host "  3. Ask: ""Investigate example.com using unknown-skill methodology, passive only."""
} else {
    Write-Warning "$failed verification check(s) failed. The install may be incomplete."
    exit 1
}
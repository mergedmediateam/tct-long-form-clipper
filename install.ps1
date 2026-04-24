# TCT Long-Form Clipper — one-command installer (Windows PowerShell)
#
# Usage (from PowerShell):
#   iwr -useb https://raw.githubusercontent.com/mergedmediateam/tct-long-form-clipper/main/install.ps1 | iex

$ErrorActionPreference = "Stop"

$RepoUrl      = "https://github.com/mergedmediateam/tct-long-form-clipper"
$SkillName    = "tct-long-form-clipper"
$RelatedSkills = @("viral-reel-pipeline", "video-analyzer", "script", "publish")

# Skills directory
if ($env:CLAUDE_SKILLS_DIR) {
    $SkillsDir = $env:CLAUDE_SKILLS_DIR
} else {
    $SkillsDir = Join-Path $env:USERPROFILE ".claude\skills"
}

Write-Host "-> Skills directory: $SkillsDir"
New-Item -ItemType Directory -Force -Path $SkillsDir | Out-Null

# Temp clone
$TempDir = Join-Path $env:TEMP ("tct-clipper-" + [guid]::NewGuid())
New-Item -ItemType Directory -Force -Path $TempDir | Out-Null

try {
    if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
        Write-Host "ERROR: git is required. Install git (https://git-scm.com) and re-run." -ForegroundColor Red
        exit 1
    }

    Write-Host "-> Cloning $RepoUrl"
    git clone --depth 1 "$RepoUrl.git" (Join-Path $TempDir "repo") 2>&1 | Out-Null

    # Main skill
    $Dest = Join-Path $SkillsDir $SkillName
    Write-Host "-> Installing skill: $SkillName"
    if (Test-Path $Dest) { Remove-Item -Recurse -Force $Dest }
    Copy-Item -Recurse (Join-Path $TempDir "repo") $Dest
    $GitDir = Join-Path $Dest ".git"
    if (Test-Path $GitDir) { Remove-Item -Recurse -Force $GitDir }

    # Related skills
    $RelDir = Join-Path $Dest "related-skills"
    if (Test-Path $RelDir) {
        foreach ($rs in $RelatedSkills) {
            $Src = Join-Path $RelDir $rs
            if (Test-Path $Src) {
                Write-Host "-> Installing related skill: $rs"
                $RsDest = Join-Path $SkillsDir $rs
                if (Test-Path $RsDest) { Remove-Item -Recurse -Force $RsDest }
                Copy-Item -Recurse $Src $RsDest
            }
        }
    }
} finally {
    Remove-Item -Recurse -Force $TempDir -ErrorAction SilentlyContinue
}

Write-Host ""
Write-Host "[OK] Installed at $(Join-Path $SkillsDir $SkillName)" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps - ALL REQUIRE HUMAN ACTION (the installer cannot do these for you):"
Write-Host "  1. Restart Claude Code so the new skill is loaded."
Write-Host "  2. Connect the Notion and Chrome MCPs in Claude Code settings."
Write-Host "  3. Install and authenticate rclone (see SETUP.md)."
Write-Host "  4. Log into Opus.pro, Hyperframes, Higgsfield, and Envato/Artlist in your Chrome profile."
Write-Host "  5. Install the Inter font: https://fonts.google.com/specimen/Inter"
Write-Host "  6. Confirm Google Drive access to the TCT Drive tree (README.md -> ACCESS REQUIREMENTS)."
Write-Host ""
Write-Host "Open $(Join-Path $SkillsDir $SkillName)\SETUP.md for the full checklist."

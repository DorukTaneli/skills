$ErrorActionPreference = "Stop"

$skillsDir = Join-Path $PSScriptRoot "skills"
$targets = @(
  (Join-Path $HOME ".gemini\config\skills"),
  (Join-Path $HOME ".claude\skills"),
  (Join-Path $HOME ".codex\skills")
)

$skills = Get-ChildItem -Path $skillsDir -Directory | Where-Object {
  Test-Path (Join-Path $_.FullName "SKILL.md")
}

foreach ($targetRoot in $targets) {
  New-Item -ItemType Directory -Force -Path $targetRoot | Out-Null
  foreach ($skill in $skills) {
    $dst = Join-Path $targetRoot $skill.Name
    if (Test-Path $dst) {
      $item = Get-Item $dst -Force
      if ($item.PSIsContainer -and ($item.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
        [IO.Directory]::Delete($dst)
      } else {
        Write-Warning "Skipping $dst (existing non-junction entry; remove manually if you want to link it)"
        continue
      }
    }
    New-Item -ItemType Junction -Path $dst -Target $skill.FullName | Out-Null
    Write-Output "Linked $dst -> $($skill.FullName)"
  }
}

$instructions = Join-Path $PSScriptRoot "AGENTS.md"
$instructionTargets = @(
  (Join-Path $HOME ".codex\AGENTS.md"),
  (Join-Path $HOME ".claude\CLAUDE.md"),
  (Join-Path $HOME ".gemini\AGENTS.md")
)

foreach ($dst in $instructionTargets) {
  $item = Get-Item -LiteralPath $dst -Force -ErrorAction SilentlyContinue
  if ($item) {
    if ($item.LinkType -eq "SymbolicLink" -and $item.Target -contains $instructions) {
      continue
    }
    Write-Warning "Skipping $dst (review and move it aside before linking)"
    continue
  }
  try {
    New-Item -ItemType SymbolicLink -Path $dst -Target $instructions | Out-Null
    Write-Output "Linked $dst -> $instructions"
  } catch {
    Write-Warning "Could not link $dst. File symlinks may require Developer Mode or an elevated PowerShell. $($_.Exception.Message)"
  }
}

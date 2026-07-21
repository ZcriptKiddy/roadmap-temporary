$ErrorActionPreference = "Stop"

$Owner = "ZcriptKiddy"
$Repo = "roadmap-temporary"
$Branch = "main"
$Url = "https://$($Owner.ToLower()).github.io/$Repo/"

gh auth status | Out-Null

if (-not (Test-Path -LiteralPath ".git")) {
  git init -b $Branch
  git config user.name "Hugo Gomez"
  git config user.email "hugo@example.local"
}

git add index.html README.md .nojekyll
git commit -m "Publicar roadmap TEQUI" 2>$null

if (-not (git remote | Select-String -SimpleMatch "origin")) {
  git remote add origin "https://github.com/$Owner/$Repo.git"
}

git push -u origin $Branch

try {
  gh api --method POST "repos/$Owner/$Repo/pages" -F "source[branch]=$Branch" -F "source[path]=/" | Out-Null
} catch {
  gh api --method PUT "repos/$Owner/$Repo/pages" -F "source[branch]=$Branch" -F "source[path]=/" | Out-Null
}

Write-Host "Publicado en: $Url"

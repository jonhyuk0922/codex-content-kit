# codex-content-kit bootstrap (Windows / PowerShell)
# 사용법: 사람이 PowerShell에서 직접 실행한다 (Codex 없이).
#   powershell -ExecutionPolicy Bypass -File .\bootstrap.ps1

$ErrorActionPreference = "Stop"
# ← 원격 설치 시에만 필요: 본인 GitHub repo 주소로 교체.
#   보통은 이 repo 폴더에서 직접 실행하면 로컬 skills를 그대로 복사한다(원격 불필요).
$RepoUrl = "https://github.com/jonhyuk0922/codex-content-kit.git"

function Install-Tool($id, $cmd) {
  if (Get-Command $cmd -ErrorAction SilentlyContinue) {
    Write-Host "[skip] $cmd 이미 설치됨"
    return
  }
  Write-Host "[install] $cmd ..."
  # 1차: 일반 설치 (관리자 권한이면 머신 범위)
  winget install --id $id -e --accept-source-agreements --accept-package-agreements 2>$null
  if (-not (Get-Command $cmd -ErrorAction SilentlyContinue)) {
    # 2차: 관리자 권한 없음 / UAC 차단 시 사용자 범위 재시도
    Write-Host "[retry] $cmd --scope user ..."
    winget install --id $id -e --scope user --accept-source-agreements --accept-package-agreements 2>$null
  }
}

# --- winget 확인 ---
if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
  Write-Warning "winget이 없습니다. Microsoft Store에서 '앱 설치 관리자'를 업데이트하거나 git/node를 수동 설치하세요."
}

# --- 도구 설치 ---
Install-Tool "Git.Git"          "git"
Install-Tool "OpenJS.NodeJS.LTS" "node"
# python은 이 워크숍 동선에서는 미사용 → 기본 설치하지 않음(선택).
# 필요할 때만 아래 주석을 해제한다.
# Install-Tool "Python.Python.3.12" "python"

# --- 현재 세션 PATH 갱신 ---
$machine = [System.Environment]::GetEnvironmentVariable("Path","Machine")
$user    = [System.Environment]::GetEnvironmentVariable("Path","User")
$env:Path = "$machine;$user"

# --- 스킬 설치 위치 ---
$SkillsDir = Join-Path $env:USERPROFILE ".codex\skills"
New-Item -ItemType Directory -Force -Path $SkillsDir | Out-Null

# --- 스킬 소스: 로컬(repo에서 실행) 우선, 없으면 clone ---
$LocalSkills = Join-Path $PSScriptRoot "skills"
$SourceRoot  = $PSScriptRoot
if (Test-Path $LocalSkills) {
  Write-Host "[skills] 로컬 skills 복사 -> $SkillsDir"
  Copy-Item (Join-Path $LocalSkills "*") $SkillsDir -Recurse -Force
} else {
  $Tmp = Join-Path $env:TEMP "codex-content-kit"
  if (Test-Path $Tmp) { Remove-Item $Tmp -Recurse -Force }
  Write-Host "[skills] clone $RepoUrl"
  git clone --depth 1 $RepoUrl $Tmp
  Copy-Item (Join-Path $Tmp "skills\*") $SkillsDir -Recurse -Force
  $SourceRoot = $Tmp
}

# --- 샘플 브리프를 바탕화면 workshop 폴더로 복사 (Codex 작업 폴더) ---
$WorkshopDir = Join-Path $HOME "Desktop\workshop"
New-Item -ItemType Directory -Force -Path $WorkshopDir | Out-Null
$BriefSrc = Join-Path $SourceRoot "sample\product-brief.md"
if (Test-Path $BriefSrc) {
  Copy-Item $BriefSrc $WorkshopDir -Force
  Write-Host "[workshop] product-brief.md -> $WorkshopDir"
} else {
  Write-Host "[workshop] product-brief.md 원본을 찾지 못했습니다. sample 폴더를 확인하세요." -ForegroundColor Yellow
}

# --- 확인 ---
Write-Host ""
Write-Host "설치된 도구:" -ForegroundColor Cyan
foreach ($c in @("git","node")) {
  if (Get-Command $c -ErrorAction SilentlyContinue) { Write-Host ("  OK  " + (& $c --version)) }
  else { Write-Host "  --  $c 미설치 (INSTALL.md의 대체 명령 참고)" -ForegroundColor Yellow }
}
Write-Host ""
Write-Host "완료. Codex를 재시작한 뒤 /skills 로 확인하세요." -ForegroundColor Green
Write-Host "보이면 정상: brand-voice, team-webpage, product-page (3종)"
Write-Host "작업 폴더: $WorkshopDir (여기서 Codex를 실행하세요. product-brief.md 복사됨)"

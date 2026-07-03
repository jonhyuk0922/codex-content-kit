# codex-content-kit bootstrap (Windows / PowerShell)
# 사용법: 사람이 PowerShell에서 직접 실행한다 (Codex 없이).
#   powershell -ExecutionPolicy Bypass -File .\bootstrap.ps1
#
# 이 스크립트는 "자기가 놓인 폴더"(= 여러분의 workshop 폴더)를 기준으로 동작한다.
# 권장 순서:  git clone -> 폴더 이름을 workshop 으로 바꾸기 -> cd workshop -> 이 파일 실행.

$ErrorActionPreference = "Stop"

function Install-Tool($id, $cmd) {
  if (Get-Command $cmd -ErrorAction SilentlyContinue) {
    Write-Host "[skip] $cmd 이미 설치됨"
    return
  }
  if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
    Write-Host "[warn] winget 이 없어 $cmd 자동설치를 건너뜁니다 — INSTALL.md의 수동 설치를 따르세요. (스킬 복사는 계속 진행)" -ForegroundColor Yellow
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

# --- 1층: 도구 설치 ---
Install-Tool "Git.Git"           "git"
Install-Tool "OpenJS.NodeJS.LTS" "node"
# python은 이 워크숍 동선에서 미사용 → 기본 설치하지 않음(선택).
# Install-Tool "Python.Python.3.12" "python"

# --- 현재 세션 PATH 갱신 ---
$machine  = [System.Environment]::GetEnvironmentVariable("Path","Machine")
$user     = [System.Environment]::GetEnvironmentVariable("Path","User")
$env:Path = "$machine;$user"

# --- 2층: 스킬 설치 (SKILL.md 가 있는 폴더만 ~/.codex/skills 로 복사) ---
$SkillsDst = Join-Path $env:USERPROFILE ".codex\skills"
New-Item -ItemType Directory -Force -Path $SkillsDst | Out-Null

# 예전 버전이 남긴 잡폴더 청소(스킬이 아닌데 스킬 자리에 있던 것) — Codex 인식 오류·토큰 낭비 방지
$stale = Join-Path $SkillsDst "_shared"
if (Test-Path $stale) { Remove-Item $stale -Recurse -Force }

$SkillsSrc = Join-Path $PSScriptRoot "skills"
$installed = @()
if (Test-Path $SkillsSrc) {
  Get-ChildItem -Path $SkillsSrc -Directory | ForEach-Object {
    # SKILL.md 가 있어야 진짜 스킬 — 이것만 설치한다.
    if (Test-Path (Join-Path $_.FullName "SKILL.md")) {
      $target = Join-Path $SkillsDst $_.Name
      if (Test-Path $target) { Remove-Item $target -Recurse -Force }
      Copy-Item $_.FullName $target -Recurse -Force
      # macOS 잔재(.DS_Store) 등 잡파일 제거
      Get-ChildItem $target -Recurse -Force -Include ".DS_Store" -ErrorAction SilentlyContinue |
        Remove-Item -Force -ErrorAction SilentlyContinue
      $installed += $_.Name
    }
  }
} else {
  Write-Warning "skills 폴더를 못 찾았습니다. 이 스크립트를 키트(workshop) 폴더 안에서 실행했는지 확인하세요."
}
Write-Host ("[skills] 설치됨 -> {0} : {1}" -f $SkillsDst, ($installed -join ", "))

# --- workshop 작업 파일: 샘플 브리프를 이 폴더(workshop) 루트에 둔다 ---
# Codex 를 이 폴더에서 실행하므로 product-brief.md 가 루트에 있어야 바로 읽힌다.
$BriefSrc = Join-Path $PSScriptRoot "sample\product-brief.md"
$BriefDst = Join-Path $PSScriptRoot "product-brief.md"
if (Test-Path $BriefSrc) {
  Copy-Item $BriefSrc $BriefDst -Force
  Write-Host "[workshop] product-brief.md 준비됨 (workshop 루트)"
} else {
  Write-Host "[workshop] sample\product-brief.md 를 못 찾았습니다. sample 폴더를 확인하세요." -ForegroundColor Yellow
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
Write-Host ("작업 폴더: {0} (여기서 Codex를 실행하세요. product-brief.md 있음)" -f $PSScriptRoot)

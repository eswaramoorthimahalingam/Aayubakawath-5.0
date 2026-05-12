$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

function Invoke-External {
  param(
    [Parameter(Mandatory = $true)][string]$FilePath,
    [Parameter(ValueFromRemainingArguments = $true)][string[]]$Arguments
  )

  $displayArgs = if ($Arguments) { $Arguments -join ' ' } else { '' }
  Write-Host "==> $FilePath $displayArgs"

  & $FilePath @Arguments
  if ($LASTEXITCODE -ne 0) {
    throw "Command failed ($LASTEXITCODE): $FilePath $displayArgs"
  }
}

function Invoke-InDir {
  param(
    [Parameter(Mandatory = $true)][string]$Path,
    [Parameter(Mandatory = $true)][scriptblock]$Script
  )

  Push-Location $Path
  try {
    & $Script
  } finally {
    Pop-Location
  }
}

$root = Split-Path -Parent $MyInvocation.MyCommand.Path

$backend = Join-Path $root 'Aayubakwath-Backend-main\Aayubakwath-Backend-main'
$frontend = Join-Path $root 'Aayubakwath-Frontend-main\Aayubakwath-Frontend-main'
$admin = Join-Path $root 'Aayubakwath-Admin-main\Aayubakwath-Admin-main'

Invoke-InDir $backend {
  Invoke-External npm ci
  Invoke-External npm run db:generate
  Invoke-External npm run lint
  Invoke-External npm run typecheck
  Invoke-External npm test
  Invoke-External npm run build
}

Invoke-InDir $frontend {
  Invoke-External npm ci
  Invoke-External npm run lint
  Invoke-External npm run build
}

Invoke-InDir $admin {
  Invoke-External npm ci
  Invoke-External npm run lint
  Invoke-External npm run build
}

Write-Host "All checks passed."

# 이데아 온라인 모드 목록 새로고침
# mods 폴더를 바꾼 뒤(예: idea-economy.jar 교체) 이 파일을 우클릭 → "PowerShell에서 실행".
# index.toml과 pack.toml의 해시를 다시 계산해요. 그다음 GitHub에 올리면 끝.
$ErrorActionPreference = "Stop"
Set-Location -Path $PSScriptRoot
function Sha256($p) { (Get-FileHash -Algorithm SHA256 -LiteralPath $p).Hash.ToLower() }
$lines = @("hash-format = `"sha256`"", "")
Get-ChildItem -Path "mods" -File | Sort-Object Name | ForEach-Object {
    $rel = "mods/" + $_.Name
    $lines += "[[files]]"
    $lines += "file = `"$rel`""
    $lines += "hash = `"$(Sha256 $_.FullName)`""
    if ($_.Name.EndsWith(".pw.toml")) { $lines += "metafile = true" }
    $lines += ""
}
$utf8 = New-Object System.Text.UTF8Encoding($false)
[System.IO.File]::WriteAllText((Join-Path $PSScriptRoot "index.toml"), ($lines -join "`n"), $utf8)
$h = Sha256 (Join-Path $PSScriptRoot "index.toml")
$pack = [System.IO.File]::ReadAllText((Join-Path $PSScriptRoot "pack.toml"), $utf8)
$pack = [regex]::Replace($pack, '(?m)^hash = ".*"$', "hash = `"$h`"")
[System.IO.File]::WriteAllText((Join-Path $PSScriptRoot "pack.toml"), $pack, $utf8)
Write-Host "완료: index.toml, pack.toml 해시를 새로 적었어요. 이제 GitHub에 올리세요."
Read-Host "Enter를 누르면 닫혀요"

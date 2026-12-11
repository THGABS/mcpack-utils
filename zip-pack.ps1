# Zip a Minecraft pack
param (
  [Parameter(Position=0)]
  [string]$PackDir = (Get-Location).Path,

  [Parameter(Position=1)]
  [string]$OutputDir = $PackDir,

  [string]$PackName = (Split-Path -Path $PackDir -Leaf)
)

function Test-File {
  param (
    [Parameter(Position=0)]
    [string]$filename,
    
    [string]$dir = $PackDir
  )
  Join-Path -Path $dir -ChildPath $filename | Test-Path -PathType Leaf
}

$OutputEncoding = [Console]::OutputEncoding = [System.Text.Encoding]::UTF8

# Decide the edition of your pack
# Default
$extName = "zip"
$toZip = "*"
# Is Java
if (Test-File pack.mcmeta) {
  $toZip = "@$PSScriptRoot/listfile/java.txt"
}
# Is Bedrock
elseif (Test-File manifest.json) {
  $extName = "mcpack"
  $toZip = "@$PSScriptRoot/listfile/bedrock.txt"
}
# Not a pack
else {
  Read-Host -Prompt "This directory seems not to be a valid pack. Press Enter if you still want to zip it"
}

$initDir = (Get-Location).Path
$zipFile = Join-Path -Path $OutputDir -ChildPath "$PackName.$extName"
Set-Location $PackDir
7z a -tzip $zipFile $toZip -r -mx9 -uq0
Set-Location $initDir

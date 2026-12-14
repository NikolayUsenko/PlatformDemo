param(
    [Parameter(Mandatory)]
    [string] $Executable,

    [string] $Destination = (Join-Path $PSScriptRoot '../dist/windows')
)

$ErrorActionPreference = 'Stop'
$source = Get-Item -LiteralPath $Executable
if ($source.PSIsContainer -or $source.Extension -ne '.exe') {
    throw 'Укажите путь к собранному EXE.'
}
$deploy = Get-Command windeployqt.exe -ErrorAction Stop
$directory = New-Item -ItemType Directory -Force -Path $Destination
$target = Join-Path $directory.FullName $source.Name
if ($source.FullName -ne $target) {
    Copy-Item -LiteralPath $source.FullName -Destination $target -Force
}
& $deploy.Source --release --compiler-runtime --dir $directory.FullName $target
if ($LASTEXITCODE -ne 0) {
    throw "windeployqt завершился с кодом $LASTEXITCODE."
}
Write-Output $target

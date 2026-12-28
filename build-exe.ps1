# ============================================================================
# PharmaQMS - Offline Self-Contained Windows x64 EXE Publisher
# ============================================================================
$ErrorActionPreference = "Stop"

Write-Host "Publishing PharmaQMS single-file Windows EXE..." -ForegroundColor Green

dotnet publish src/PharmaQMS.Desktop/PharmaQMS.Desktop.csproj `
    -c Release `
    -r win-x64 `
    --self-contained true `
    -p:PublishSingleFile=true `
    -p:IncludeNativeLibrariesForSelfExtract=true `
    -p:EnableCompressionInSingleFile=true `
    -o dist/win-x64

Write-Host "Build completed: dist/win-x64/PharmaQMS.exe" -ForegroundColor Cyan

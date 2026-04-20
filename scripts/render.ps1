$ErrorActionPreference = "Stop"

# Change to the root directory of the project
$scriptPath = $MyInvocation.MyCommand.Path
$scriptDir = Split-Path $scriptPath
Set-Location -Path "$scriptDir\.."

Write-Host "Rendering .scad files using local OpenSCAD..."

# Find all scad files and render them
Get-ChildItem -Path . -Filter "*.scad" -Recurse | ForEach-Object {
    $file = $_.FullName
    $outFile = [System.IO.Path]::ChangeExtension($file, ".png")
    Write-Host "Rendering $file..."
    
    # Use absolute path to OpenSCAD
    $openScadPath = "C:\Program Files\OpenSCAD\openscad.exe"
    if (Test-Path $openScadPath) {
        & $openScadPath -o "$outFile" "$file" --colorscheme=Tomorrow
    } else {
        Write-Error "Could not find openscad.exe at $openScadPath"
    }
}

Write-Host "Done!"

# Math Documentation System - Build Script
# Builds HTML, PDF (Quarto), and Typst PDF versions

param(
    [switch]$Html = $false,
    [switch]$Pdf = $false,
    [switch]$Typst = $false,
    [switch]$All = $false,
    [switch]$Clean = $false,
    [switch]$Help = $false
)

function Write-Title {
    param([string]$Text)
    Write-Host "`n========================================" -ForegroundColor Cyan
    Write-Host " $Text" -ForegroundColor Cyan
    Write-Host "========================================" -ForegroundColor Cyan
}

function Write-Step {
    param([string]$Text)
    Write-Host ">> $Text" -ForegroundColor Yellow
}

function Write-Success {
    param([string]$Text)
    Write-Host "[OK] $Text" -ForegroundColor Green
}

function Write-Error {
    param([string]$Text)
    Write-Host "[FAIL] $Text" -ForegroundColor Red
}

# Show help
if ($Help) {
    Write-Host @"
Math Documentation System - Build Script

Usage: .\build.ps1 [options]

Options:
  -Html     Build HTML version only
  -Pdf      Build PDF version only
  -Typst    Build Typst PDF versions (from examples/)
  -All      Build all formats (HTML + PDF + Typst)
  -Clean    Remove build output directory
  -Help     Show this help

If no option is specified, HTML is built by default.
"@ -ForegroundColor White
    exit 0
}

# Default to HTML if no target specified
if (-not $Html -and -not $Pdf -and -not $Typst -and -not $All -and -not $Clean) {
    $Html = $true
}

$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $projectRoot

Write-Title "Math Documentation System - Build"

$success = $true

# Clean output
if ($Clean) {
    Write-Step "Cleaning build output..."
    if (Test-Path "_site") {
        Remove-Item -Recurse -Force "_site"
        Write-Success "Removed _site directory"
    }
    if (Test-Path "_book") {
        Remove-Item -Recurse -Force "_book"
        Write-Success "Removed _book directory"
    }
    Remove-Item -Recurse -Force "_html", "_pdf" -ErrorAction SilentlyContinue
    Write-Success "Clean complete"
    exit 0
}

# Quarto build (HTML, PDF, or All)
if ($Html -or $Pdf -or $All) {
    $quartoCmd = Get-Command quarto -ErrorAction SilentlyContinue
    if (-not $quartoCmd) {
        $quartoPaths = @(
            "$env:ProgramFiles\Quarto\bin\quarto.exe",
            "$env:LOCALAPPDATA\Programs\Quarto\bin\quarto.exe",
            "C:\Program Files\Quarto\bin\quarto.exe"
        )
        foreach ($p in $quartoPaths) {
            if (Test-Path $p) {
                $quartoCmd = $p
                break
            }
        }
    }
    if (-not $quartoCmd) {
        Write-Error "Quarto is not installed. Install it from: https://quarto.org/docs/get-started/"
        Write-Host "  Or use winget: winget install quarto"
        $success = $false
    } else {
        Write-Success "Quarto found"
    }
}

if ($Html -or $All) {
    Write-Step "Building HTML..."
    $output = & $quartoCmd render --to html 2>&1 | Out-String
    if ($LASTEXITCODE -eq 0) {
        Write-Success "HTML build complete"
    } else {
        Write-Error "HTML build failed"
        Write-Host $output -ForegroundColor Red
        $success = $false
    }
}

if ($Pdf -or $All) {
    Write-Step "Building PDF..."
    $output = & $quartoCmd render --to pdf 2>&1 | Out-String
    if ($LASTEXITCODE -eq 0) {
        Write-Success "PDF build complete"
    } else {
        Write-Error "PDF build failed (might need LaTeX: tinytex::install_tinytex())"
        Write-Host $output -ForegroundColor Red
        $success = $false
    }
}

# Typst build
if ($Typst -or $All) {
    Write-Step "Building Typst PDFs..."

    # Find Typst (check common paths)
    $typstCmd = Get-Command typst -ErrorAction SilentlyContinue
    if (-not $typstCmd) {
        $typstPaths = @(
            "$env:LOCALAPPDATA\Programs\typst\typst-x86_64-pc-windows-msvc\typst.exe",
            "$env:ProgramFiles\typst\typst.exe",
            "$env:USERPROFILE\.cargo\bin\typst.exe"
        )
        foreach ($p in $typstPaths) {
            if (Test-Path $p) {
                $typstCmd = $p
                break
            }
        }
    }
    if (-not $typstCmd) {
        Write-Error "Typst is not installed. Install it from: https://github.com/typst/typst/releases"
        Write-Host "  Or download: https://github.com/typst/typst/releases/latest" -ForegroundColor Gray
        $success = $false
    } else {
        # Collect all .typ files in examples/
        $typFiles = Get-ChildItem -Path "$projectRoot\examples" -Filter "*.typ" -Recurse
        if ($typFiles.Count -eq 0) {
            Write-Step "  No .typ files found in examples/"
        }
        foreach ($file in $typFiles) {
            $relativePath = $file.FullName.Substring($projectRoot.Length + 1)
            Write-Step "  Compiling $relativePath ..."
            $output = & $typstCmd compile "$($file.FullName)" --root "$projectRoot" 2>&1 | Out-String
            if ($LASTEXITCODE -eq 0) {
                Write-Success "  $relativePath -> PDF"
            } else {
                Write-Error "  $relativePath -> FAILED"
                Write-Host $output -ForegroundColor Red
                $success = $false
            }
        }
    }
}

# Summary
Write-Title "Build Summary"
if ($success) {
    Write-Success "Build completed successfully!"
    $sitePath = Join-Path $projectRoot "_site"
    if (Test-Path $sitePath) {
        Write-Host "  Output: $sitePath" -ForegroundColor Gray
    }
} else {
    Write-Error "Build completed with errors. Check output above."
}

Write-Host "`n"

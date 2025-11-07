# PowerShell setup script for LearnSphere scaffold (Windows)
Write-Host "LearnSphere setup script — verifying environment and building scaffold..."

function Check-Command($cmd, $name) {
    $found = Get-Command $cmd -ErrorAction SilentlyContinue
    if (-not $found) {
        Write-Warning "$name not found in PATH. Some steps will be skipped."
        return $false
    }
    Write-Host "$name detected: $($found.Source)"
    return $true
}

$hasJava = Check-Command -cmd java -name "Java"
$hasMvn = Check-Command -cmd mvn -name "Maven"
$hasNode = Check-Command -cmd node -name "Node.js"
$hasNpm = Check-Command -cmd npm -name "npm"

# Build backend if Maven is available
if ($hasMvn) {
    Write-Host "Building backend (learnsphere-platform)..."
    Push-Location .\backend\learnsphere-platform
    try {
        mvn -B -DskipTests package
    } catch {
        Write-Warning "Maven build failed or not installed. Skipping backend build."
    }
    Pop-Location
} else {
    Write-Host "Skipping backend build. Install Maven to enable this step."
}

# Install frontend deps if npm is available
if ($hasNpm) {
    if (Test-Path .\frontend\learnsphere-web) {
        Write-Host "Installing frontend dependencies..."
        Push-Location .\frontend\learnsphere-web
        try {
            npm install
        } catch {
            Write-Warning "npm install failed. Ensure Node and npm are installed and try again."
        }
        Pop-Location
    } else {
        Write-Host "Frontend scaffold not present yet; skipping npm install."
    }
} else {
    Write-Host "Skipping frontend install. Install Node/npm to enable this step."
}

Write-Host "Setup script finished. See docs/SETUP_GUIDE.md for manual steps and troubleshooting."

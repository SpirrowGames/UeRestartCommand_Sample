# Wait for Unreal Editor to become available
# This script polls ue-python list until the Editor is ready to accept connections

Write-Host 'Waiting for Unreal Editor to start...' -ForegroundColor Cyan

$maxAttempts = 60
$attempt = 0

while ($attempt -lt $maxAttempts) {
    # Try to connect to the Editor via ue-python list
    $result = uvx --from git+https://github.com/self-taught-code-tokushima/ue-python-cli ue-python list 2>&1

    if ($LASTEXITCODE -eq 0) {
        Start-Sleep -Seconds 5 # Wait a bit more to finish splash screen
        Write-Host 'Editor is ready and accepting connections!' -ForegroundColor Green
        exit 0
    }

    $attempt++
    Write-Host "Waiting... (attempt $attempt/$maxAttempts)" -ForegroundColor Yellow
    Start-Sleep -Seconds 5
}

Write-Host 'Timeout: Editor did not start within 5 minutes' -ForegroundColor Red
exit 1

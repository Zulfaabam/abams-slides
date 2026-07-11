$url = "https://github.com/zarazhangrui/frontend-slides/archive/refs/heads/main.zip"
$zipFile = "frontend-slides-main.zip"
$extractPath = ".\"

Write-Host "Downloading frontend-slides repository as a ZIP..."
Invoke-WebRequest -Uri $url -OutFile $zipFile

Write-Host "Extracting contents..."
Expand-Archive -Path $zipFile -DestinationPath $extractPath -Force

Write-Host "Cleaning up ZIP file..."
Remove-Item $zipFile

Write-Host "Download and extraction complete!"

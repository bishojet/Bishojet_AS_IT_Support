function Start-Bishojet_AS_IT_Support {
    $ErrorActionPreference = "Stop"
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12

    $fileName = "Bishojet_AS_IT_Support.bat"
    $url = "https://bishojet.live" + $fileName
    $dest = Join-Path ([IO.Path]::GetTempPath()) $fileName

    Write-Host "Downloading $fileName..." -ForegroundColor Cyan
    Invoke-WebRequest -Uri $url -OutFile $dest -UseBasicParsing

    Write-Host "Launching Bishojet IT Support Toolkit..." -ForegroundColor Green
    Start-Process -FilePath "cmd.exe" -ArgumentList "/c `"$dest`"" -Verb RunAs
}

Start-Bishojet_AS_IT_Support

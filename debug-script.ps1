$acrobat = "C:\Program Files\Adobe\Acrobat DC\Acrobat\Acrobat.exe"
$printer = "NUL-Printer"

Get-ChildItem -Filter "*.pdf" -File | ForEach-Object {
    Write-Host "Printing $($_.Name)"

    $process = Start-Process -PassThru `
        -FilePath $acrobat `
        -ArgumentList "/t `"$($_.FullName)`" `"$printer`""

    Start-Sleep -Seconds 5

    if (!$process.HasExited) {
        $process | Stop-Process -Force
    }
}
$downloads = Join-Path $HOME "Downloads"
$sorter = Join-Path $HOME "Documents\DownloadOrganizer\Organize-Downloads.ps1"

$watcher = [System.IO.FileSystemWatcher]::new($downloads)
$watcher.IncludeSubdirectories = $false
$watcher.NotifyFilter = [System.IO.NotifyFilters]::FileName
$watcher.EnableRaisingEvents = $true

$action = {
    $path = $Event.SourceEventArgs.FullPath
    $sorterPath = $Event.MessageData

    for ($i = 0; $i -lt 30; $i++) {
        Start-Sleep -Seconds 1
        if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { return }

        try {
            $stream = [System.IO.File]::Open(
                $path,
                [System.IO.FileMode]::Open,
                [System.IO.FileAccess]::ReadWrite,
                [System.IO.FileShare]::None
            )
            $stream.Close()
            & $sorterPath
            return
        } catch {}
    }
}

Register-ObjectEvent $watcher Created -MessageData $sorter -Action $action | Out-Null
Register-ObjectEvent $watcher Renamed -MessageData $sorter -Action $action | Out-Null

Write-Host "Watching $downloads for new files. Press Ctrl+C to stop."
while ($true) { Wait-Event -Timeout 60 | Out-Null }
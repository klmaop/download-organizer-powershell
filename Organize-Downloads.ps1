$downloads = Join-Path $HOME "Downloads"

$folders = @{
    Documents = @(".pdf", ".doc", ".docx", ".txt", ".ppt", ".pptx", ".xls", ".xlsx")
    Images    = @(".jpg", ".jpeg", ".png", ".gif", ".bmp", ".webp")
    Videos    = @(".mp4", ".mov", ".avi", ".mkv")
    Audio     = @(".mp3", ".wav", ".m4a")
    Archives  = @(".zip", ".7z", ".rar", ".tar", ".gz")
}

Get-ChildItem -LiteralPath $downloads -File | ForEach-Object {
    $file = $_
    $category = "Other"

    foreach ($name in $folders.Keys) {
        if ($file.Extension.ToLowerInvariant() -in $folders[$name]) {
            $category = $name
            break
        }
    }

   $destinationFolder = Join-Path $downloads $category
New-Item -ItemType Directory -Path $destinationFolder -Force | Out-Null
Move-Item -LiteralPath $file.FullName -Destination (Join-Path $destinationFolder $file.Name) 
    }

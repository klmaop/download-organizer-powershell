# Download Organizer for PowerShell

A PowerShell project that sorts files in your Windows Downloads folder by file type.

## Categories

| Folder | File extensions |
|---|---|
| Documents | `.pdf`, `.doc`, `.docx`, `.txt`, `.ppt`, `.pptx`, `.xls`, `.xlsx` |
| Images | `.jpg`, `.jpeg`, `.png`, `.gif`, `.bmp`, `.webp` |
| Videos | `.mp4`, `.mov`, `.avi`, `.mkv` |
| Audio | `.mp3`, `.wav`, `.m4a` |
| Archives | `.zip`, `.7z`, `.rar`, `.tar`, `.gz` |
| Other | Extensions not listed above, including `.exe` |

The organizer sorts files directly inside Downloads. It doesn’t scan files inside subfolders.

## Files

- `Organize-Downloads.ps1` sorts files in Downloads.
- `Watch-Downloads.ps1` watches Downloads and runs the organizer when a new file appears.

## Automatic sorting at sign-in

Windows Task Scheduler starts the watcher in the background when you sign in. You don’t need to open a PowerShell window and leave it running.

### Task settings

Create a task named **Organize Downloads** in Task Scheduler.

#### General

- Choose **Run only when user is logged on**.
- The task runs as your Windows account.

#### Trigger

1. Open the **Triggers** tab and click **New…**.
2. Set **Begin the task** to **At log on**.
3. Select **Any user** or your Windows account.
4. Leave the trigger enabled, then click **OK**.

This starts the watcher each time the selected user signs in.

#### Action

1. Open the **Actions** tab and click **New…**.
2. Set **Action** to **Start a program**.
3. Set **Program/script** to:
   ```text
   powershell.exe
   ```
4. Set Add arguments to:
   ```text 
   -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File "C:\Users\Admin\Documents\DownloadOrganizer\W

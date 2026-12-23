# Opens Blender with the Blender Lab MCP server running, for this session only (see docs/WINDOWS_SETUP.md).
# While it is open, any program on this PC can run code in Blender through 127.0.0.1:9876. Close Blender when done.
# --online-mode is needed by the add-on; it does not change the saved preference.
# Keep this file in plain ASCII: Windows PowerShell 5.1 misreads other characters.
param([string]$File)

$Blender = 'C:\Program Files\Blender Foundation\Blender 5.3\blender.exe'
if (-not (Test-Path $Blender)) { Write-Host "Blender was not found: $Blender" -ForegroundColor Red; exit 1 }
if (Get-NetTCPConnection -State Listen -LocalPort 9876 -ErrorAction SilentlyContinue) {
    Write-Host 'Port 9876 is already in use: another Blender may be open with the server running.' -ForegroundColor Yellow; exit 1
}
$Arguments = @('--online-mode')
if ($File) { $Arguments += '"' + (Resolve-Path $File).Path + '"' }
$Arguments += '--python-expr "import bpy; bpy.ops.blmcp.server_start()"'
Start-Process $Blender -ArgumentList $Arguments

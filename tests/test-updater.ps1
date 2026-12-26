# Installs a package over an "older" copy with the real Updater.exe and checks the result.
param(
  [Parameter(Mandatory)] [string] $PackageFolder,  # the folder that was zipped
  [Parameter(Mandatory)] [string] $Zip
)
$ErrorActionPreference = "Stop"

$work = Join-Path ([IO.Path]::GetTempPath()) "updater-test"
$install = Join-Path $work "My Dolphin"   # with a space, like many real folders
Remove-Item $work -Recurse -Force -ErrorAction Ignore
New-Item $work -ItemType Directory | Out-Null
Copy-Item $PackageFolder $install -Recurse

function Add-Junk($path) { [IO.File]::AppendAllText($path, "old") }
function Get-ListLine($name) {
  $hash = (Get-FileHash (Join-Path $install $name) -Algorithm SHA256).Hash.ToLower().Substring(0, 32)
  "$name`t$hash"
}

# Files that differ in the older version, one that the user edited as well, and one that is not in
# the new version any more.
$changed = "Dolphin.exe", "Updater.exe", "Sys/GameSettings/GZL.ini"
$changed | ForEach-Object { Add-Junk (Join-Path $install $_) }
$edited = "Sys/GameSettings/GZ2.ini"
$lines_edited = "$edited`t" + "0" * 32
Add-Junk (Join-Path $install $edited)
Set-Content (Join-Path $install "Sys/removed.txt") "no longer used"
$listPath = Join-Path $install "installed-files.txt"
$lines = Get-Content $listPath | Where-Object { $_.Split("`t")[0] -notin ($changed + $edited) }
$lines += ($changed + "Sys/removed.txt") | ForEach-Object { Get-ListLine $_ }
$lines += $lines_edited
[IO.File]::WriteAllText($listPath, ($lines -join "`n") + "`n")

# Things that belong to the user and must survive.
New-Item (Join-Path $install "User/Config") -ItemType Directory -Force | Out-Null
Set-Content (Join-Path $install "User/Config/Dolphin.ini") "my settings"
$kept = "Sys\GameSettings\GAL.ini"   # edited by the user, but the same in both versions
Add-Junk (Join-Path $install $kept)

$zipFile = Get-Item $Zip
$sha = (Get-FileHash $zipFile -Algorithm SHA256).Hash.ToLower()
$server = Start-Process python -PassThru -WindowStyle Hidden -ArgumentList `
  "-m", "http.server", "8765", "--bind", "127.0.0.1", "--directory", "`"$($zipFile.DirectoryName)`""
# Stands in for Dolphin, which the updater has to wait for.
$parent = Start-Process powershell -PassThru -WindowStyle Hidden -ArgumentList "-Command", "Start-Sleep 8"
try {
  Start-Sleep 3
  $log = Join-Path $work "Updater.log"
  $updater = Start-Process (Join-Path $install "Updater.exe") -PassThru -ArgumentList `
    "`"--package-url=http://127.0.0.1:8765/$($zipFile.Name)`"", "`"--package-sha256=$sha`"",
    "`"--install-base-path=$install`"", "`"--log-file=$log`"", "`"--parent-pid=$($parent.Id)`""
  $null = $updater.Handle   # keeps the exit code available
  if (!$updater.WaitForExit(180000)) { $updater.Kill(); Get-Content $log; throw "The updater did not finish" }
  Get-Content $log
  if ($updater.ExitCode -ne 0) { throw "The updater failed with $($updater.ExitCode)" }
  if (!$parent.HasExited) { throw "The updater did not wait for Dolphin" }
} finally {
  Stop-Process $server.Id -ErrorAction Ignore
}

$root = (Get-Item $PackageFolder).FullName
foreach ($file in Get-ChildItem $root -Recurse -File) {
  $name = $file.FullName.Substring($root.Length + 1)
  if ($name -eq $kept) { continue }
  if ((Get-FileHash $file).Hash -ne (Get-FileHash (Join-Path $install $name)).Hash) { throw "$name was not updated" }
}
if (Test-Path (Join-Path $install "Sys/removed.txt")) { throw "The removed file is still there" }
if ((Get-Content (Join-Path $install "User/Config/Dolphin.ini")) -ne "my settings") { throw "The user's settings changed" }
if ((Get-FileHash (Join-Path $install $kept)).Hash -eq (Get-FileHash (Join-Path $root $kept)).Hash) { throw "The user's edit was lost" }
if (!(Test-Path (Join-Path $install "$edited.bak"))) { throw "The user's edited file was not backed up" }
Write-Host "The updater works."
Remove-Item $work -Recurse -Force -ErrorAction Ignore

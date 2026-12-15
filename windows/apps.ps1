# Install essential apps/programs for windows quickly

$apps = @(
  'Mozilla.Firefox'
  'VideoLAN.VLC'
  'Valve.Steam'
)

foreach ($id in $apps) {
  Install-WinGetPackage -Id $id -Mode Silent
}

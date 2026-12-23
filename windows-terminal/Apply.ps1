[CmdletBinding(SupportsShouldProcess)]
param(
    [string]$SettingsPath = "$env:LOCALAPPDATA\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState\settings.json",
    [string]$Distribution = "Ubuntu-24.04",
    [Parameter(Mandatory)][string]$LinuxHome
)
$ErrorActionPreference = "Stop"
$settings = Get-Content -LiteralPath $SettingsPath -Raw -Encoding UTF8 | ConvertFrom-Json
$preset = Get-Content -LiteralPath "$PSScriptRoot\lovelace.json" -Raw -Encoding UTF8 | ConvertFrom-Json
$profile = @($settings.profiles.list | Where-Object { $_.name -eq $Distribution -and $_.source -eq 'Microsoft.WSL' })
if ($profile.Count -ne 1) { throw "Expected a single WSL profile for $Distribution" }
if (!$LinuxHome.StartsWith('/')) { throw 'Use an absolute Linux home path' }
$start = "\\wsl.localhost\$Distribution" + $LinuxHome.TrimEnd('/').Replace('/','\') + '\projects'
$profile[0] | Add-Member -NotePropertyName startingDirectory -NotePropertyValue $start -Force
$settings.defaultProfile = $profile[0].guid
$settings.schemes = @($settings.schemes | Where-Object name -ne $preset.scheme.name) + @($preset.scheme)
foreach ($field in 'colorScheme','font') {
    $settings.profiles.defaults | Add-Member -NotePropertyName $field -NotePropertyValue $preset.$field -Force
}
$json = $settings | ConvertTo-Json -Depth 100
if ($PSCmdlet.ShouldProcess($SettingsPath, 'Back up and apply Lovelace and WSL defaults')) {
    $backup = "$SettingsPath.bak-$(Get-Date -Format yyyyMMddHHmmssfff)"
    [IO.File]::Copy($SettingsPath, $backup)
    [IO.File]::WriteAllText($SettingsPath, $json, [Text.UTF8Encoding]::new($false))
}

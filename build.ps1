param(
    [Parameter(Mandatory)][string]$BeatSaberDir,
    [Parameter(Mandatory)][ValidateSet('1.42.0','1.42.1','1.42.2','1.42.3','1.43.0','1.44.0','1.44.1','1.44.2','1.44.3','1.45.0','1.45.1','1.45.2','1.45.3','1.46.0','1.47.0')][string]$GameVersion
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $BeatSaberDir).Path
$project = Join-Path $PSScriptRoot 'PlaylistManager'
$manifest = Get-Content "$project/manifest.json" -Raw | ConvertFrom-Json
$manifest.gameVersion = $GameVersion
if ([version]$GameVersion -ge [version]'1.44.2') {
    $manifest.dependsOn.BeatSaberPlaylistsLib = '^1.7.3'
}
if ([version]$GameVersion -ge [version]'1.46.0') {
    $manifest.dependsOn.SongCore = '^3.17.0'
}
$null = New-Item -ItemType Directory -Force "$project/obj/$GameVersion"
$path = "obj/$GameVersion/manifest.json"
[IO.File]::WriteAllText("$project/$path", ($manifest | ConvertTo-Json -Depth 10))
dotnet build "$project/PlaylistManager.csproj" -c Release --no-incremental "-p:BeatSaberDir=$root" "-p:ManifestPath=$path" -p:DisableCopyToGame=true
if ($LASTEXITCODE) { throw "Build failed for $GameVersion" }

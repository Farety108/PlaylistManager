<img src="https://github.com/rithik-b/PlaylistManager/blob/master/PlaylistManager/Icons/Logo.png?raw=true" alt="Logo created by Interz" width="256" height="256">

# PlaylistManager
Load, Create, Edit, Organize Playlists and Download their Songs in Beat Saber.

## Features
- View Playlists
	- View songs
	- View metadata such as title, author, description and cover image
	- View suggested difficulties
- Edit Playlists
	- Add custom songs and OST songs to playlists (along with specific difficulties)
	- Remove songs from playlists
	- Edit the title, author and cover image
- Manage Playlists
	- Create playlists
	- Delete playlists
	- Create folders to store playlists in
	- Delete folders
- Download missing songs in playlists
- Sync some playlists with the internet (example map pools)

## Beat Saber for PC

Choose your game version on the [v1.7.4 release page](https://github.com/Farety108/PlaylistManager/releases/tag/v1.7.4). Extract one ZIP into the game directory. Install compatible builds of BSIPA, SongCore, BSML, SiraUtil, BeatSaverSharp, System.IO.Compression and System.IO.Compression.FileSystem separately.

The dependency bundles include SixLabors.ImageSharp and BeatSaberPlaylistsLib. Versions 1.42.0–1.44.1 use BeatSaberPlaylistsLib 1.7.2. Later builds use [the 1.7.3 port](https://github.com/Vortex85190/BeatSaberPlaylistsLib-bs147/tree/3984222c60970e545e57626ca91a4c86129f1e40) compiled against each game API. For 1.45.0–1.45.2, PlaylistLevel uses _beatmapBasicDatas instead of _gameplayTypeBeatmapBasicDatas. Version 1.45.3 needs a separate library build even though the plugin itself is shared across 1.45.x.

## Build

Run the following command in PowerShell with the .NET SDK installed. Use your modded game directory with matching dependencies and specify the corresponding game version.

```powershell
./build.ps1 -BeatSaberDir "C:\Games\Beat Saber" -GameVersion 1.47.0
```

The build writes PlaylistManager.dll to PlaylistManager/bin/Release/net48 without installing it.
## Usage instructions
To view instructions on how to access all the features of the mod, [click here.](https://github.com/rithik-b/PlaylistManager/blob/master/Guides/GettingStarted.md)

## Issues and Support
If you encounter any issues with this mod, DM me on Discord PixelBoom#0001 or file an Issue on GitHub and I'll fix it as soon as I can For support with the mod, DM me or ask a question on the #pc-help channel on the BSMG discord

## Contribution
If you're a developer and would like to contribute to this mod, your contributions are welcome! Just submit a PR and I will take a look at it.

## Special Thanks
Huge thanks for both Auros and Zingabopp for their co-operation as well as their contribution to this mod.
Auros helped me do a full plugin rewrite with Zenject, allowing for a more optimized mod and Zingabopp created the BeatSaberPlaylistsLib library, which is what I depend on with this mod.

![Screenshot](https://github.com/rithik-b/PlaylistManager/blob/master/img/screenshot.png?raw=true)
